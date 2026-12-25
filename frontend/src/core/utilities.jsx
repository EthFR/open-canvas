import {
  $Dt,
  AD,
  Aw,
  BD,
  Bi,
  DD,
  DOt,
  EC,
  ED,
  FD,
  GD,
  HD,
  ID,
  Ib,
  KD,
  LD,
  MD,
  ND,
  Oe,
  PD,
  QDt,
  Qx,
  RD,
  T6,
  TOt,
  VD,
  Vi,
  XDt,
  Y,
  ZDt,
  _Ot,
  aOt,
  aWe,
  ab,
  bD,
  bOt,
  hOt,
  jD,
  jw,
  kD,
  mOt,
  oOt,
  pOt,
  qD,
  qft,
  sOt,
  u5,
  v6,
  vOt,
  xD,
  xOt,
  yD,
  yOt,
  zD,
} from "../runtime.js";

function OOt(arg1, arg2) {
  var name = arg2.key.name,
    value = arg1[name],
    text = `true`;
  arg2.type === `MethodDefinition` &&
    (arg2.kind === `get` || arg2.kind === `set`) &&
    (text = (arg2.static ? `s` : `i`) + arg2.kind);
  return (value === `iget` && text === `iset`) ||
    (value === `iset` && text === `iget`) ||
    (value === `sget` && text === `sset`) ||
    (value === `sset` && text === `sget`)
    ? ((arg1[name] = `true`), false)
    : value
      ? true
      : ((arg1[name] = text), false);
}

function JD(arg1, arg2) {
  var computed = arg1.computed,
    key = arg1.key;
  return (
    !computed &&
    ((key.type === `Identifier` && key.name === arg2) || (key.type === `Literal` && key.value === arg2))
  );
}

((KD.parseExportAllDeclaration = function (arg1, arg2) {
  this.options.ecmaVersion >= 11 &&
    (this.eatContextual(`as`)
      ? ((arg1.exported = this.parseModuleExportName()),
        this.checkExport(arg2, arg1.exported, this.lastTokStart))
      : (arg1.exported = null));
  this.expectContextual(`from`);
  this.type !== Y.string && this.unexpected();
  arg1.source = this.parseExprAtom();
  this.options.ecmaVersion >= 16 && (arg1.attributes = this.parseWithClause());
  this.semicolon();
  return this.finishNode(arg1, `ExportAllDeclaration`);
}),
  (KD.parseExport = function (arg1, arg2) {
    if ((this.next(), this.eat(Y.star))) return this.parseExportAllDeclaration(arg1, arg2);
    if (this.eat(Y._default))
      return (
        this.checkExport(arg2, `default`, this.lastTokStart),
        (arg1.declaration = this.parseExportDefaultDeclaration()),
        this.finishNode(arg1, `ExportDefaultDeclaration`)
      );
    if (this.shouldParseExportStatement())
      ((arg1.declaration = this.parseExportDeclaration(arg1)),
        arg1.declaration.type === `VariableDeclaration`
          ? this.checkVariableExport(arg2, arg1.declaration.declarations)
          : this.checkExport(arg2, arg1.declaration.id, arg1.declaration.id.start),
        (arg1.specifiers = []),
        (arg1.source = null),
        this.options.ecmaVersion >= 16 && (arg1.attributes = []));
    else {
      if (
        ((arg1.declaration = null),
        (arg1.specifiers = this.parseExportSpecifiers(arg2)),
        this.eatContextual(`from`))
      )
        (this.type !== Y.string && this.unexpected(),
          (arg1.source = this.parseExprAtom()),
          this.options.ecmaVersion >= 16 && (arg1.attributes = this.parseWithClause()));
      else {
        for (var number = 0, specifiers = arg1.specifiers; number < specifiers.length; number += 1) {
          var value = specifiers[number];
          this.checkUnreserved(value.local);
          this.checkLocalExport(value.local);
          value.local.type === `Literal` &&
            this.raise(
              value.local.start,
              "A string literal cannot be used as an exported binding without `from`.",
            );
        }
        arg1.source = null;
        this.options.ecmaVersion >= 16 && (arg1.attributes = []);
      }
      this.semicolon();
    }
    return this.finishNode(arg1, `ExportNamedDeclaration`);
  }),
  (KD.parseExportDeclaration = function (arg1) {
    return this.parseStatement(null);
  }),
  (KD.parseExportDefaultDeclaration = function () {
    var value;
    if (this.type === Y._function || (value = this.isAsyncFunction())) {
      var result = this.startNode();
      this.next();
      value && this.next();
      return this.parseFunction(result, qD | DOt, false, value);
    }
    if (this.type === Y._class) {
      var result2 = this.startNode();
      return this.parseClass(result2, `nullableID`);
    }
    var result3 = this.parseMaybeAssign();
    this.semicolon();
    return result3;
  }),
  (KD.checkExport = function (arg1, arg2, arg3) {
    arg1 &&
      (typeof arg2 != `string` && (arg2 = arg2.type === `Identifier` ? arg2.name : arg2.value),
      kD(arg1, arg2) && this.raiseRecoverable(arg3, `Duplicate export '` + arg2 + `'`),
      (arg1[arg2] = true));
  }),
  (KD.checkPatternExport = function (arg1, arg2) {
    var type = arg2.type;
    if (type === `Identifier`) this.checkExport(arg1, arg2, arg2.start);
    else if (type === `ObjectPattern`)
      for (var number = 0, properties = arg2.properties; number < properties.length; number += 1) {
        var value = properties[number];
        this.checkPatternExport(arg1, value);
      }
    else if (type === `ArrayPattern`)
      for (var number2 = 0, elements = arg2.elements; number2 < elements.length; number2 += 1) {
        var value2 = elements[number2];
        value2 && this.checkPatternExport(arg1, value2);
      }
    else
      type === `Property`
        ? this.checkPatternExport(arg1, arg2.value)
        : type === `AssignmentPattern`
          ? this.checkPatternExport(arg1, arg2.left)
          : type === `RestElement` && this.checkPatternExport(arg1, arg2.argument);
  }),
  (KD.checkVariableExport = function (arg1, arg2) {
    if (arg1)
      for (var number = 0, value = arg2; number < value.length; number += 1) {
        var value2 = value[number];
        this.checkPatternExport(arg1, value2.id);
      }
  }),
  (KD.shouldParseExportStatement = function () {
    return (
      this.type.keyword === `var` ||
      this.type.keyword === `const` ||
      this.type.keyword === `class` ||
      this.type.keyword === `function` ||
      this.isLet() ||
      this.isAsyncFunction()
    );
  }),
  (KD.parseExportSpecifier = function (arg1) {
    var result = this.startNode();
    result.local = this.parseModuleExportName();
    result.exported = this.eatContextual(`as`) ? this.parseModuleExportName() : result.local;
    this.checkExport(arg1, result.exported, result.exported.start);
    return this.finishNode(result, `ExportSpecifier`);
  }),
  (KD.parseExportSpecifiers = function (arg1) {
    var items = [],
      value = true;
    for (this.expect(Y.braceL); !this.eat(Y.braceR); ) {
      if (value) value = false;
      else if ((this.expect(Y.comma), this.afterTrailingComma(Y.braceR))) break;
      items.push(this.parseExportSpecifier(arg1));
    }
    return items;
  }),
  (KD.parseImport = function (arg1) {
    this.next();
    this.type === Y.string
      ? ((arg1.specifiers = TOt), (arg1.source = this.parseExprAtom()))
      : ((arg1.specifiers = this.parseImportSpecifiers()),
        this.expectContextual(`from`),
        (arg1.source = this.type === Y.string ? this.parseExprAtom() : this.unexpected()));
    this.options.ecmaVersion >= 16 && (arg1.attributes = this.parseWithClause());
    this.semicolon();
    return this.finishNode(arg1, `ImportDeclaration`);
  }),
  (KD.parseImportSpecifier = function () {
    var result = this.startNode();
    result.imported = this.parseModuleExportName();
    this.eatContextual(`as`)
      ? (result.local = this.parseIdent())
      : (this.checkUnreserved(result.imported), (result.local = result.imported));
    this.checkLValSimple(result.local, VD);
    return this.finishNode(result, `ImportSpecifier`);
  }),
  (KD.parseImportDefaultSpecifier = function () {
    var result = this.startNode();
    result.local = this.parseIdent();
    this.checkLValSimple(result.local, VD);
    return this.finishNode(result, `ImportDefaultSpecifier`);
  }),
  (KD.parseImportNamespaceSpecifier = function () {
    var result = this.startNode();
    this.next();
    this.expectContextual(`as`);
    result.local = this.parseIdent();
    this.checkLValSimple(result.local, VD);
    return this.finishNode(result, `ImportNamespaceSpecifier`);
  }),
  (KD.parseImportSpecifiers = function () {
    var items = [],
      value = true;
    if (this.type === Y.name && (items.push(this.parseImportDefaultSpecifier()), !this.eat(Y.comma)))
      return items;
    if (this.type === Y.star) return (items.push(this.parseImportNamespaceSpecifier()), items);
    for (this.expect(Y.braceL); !this.eat(Y.braceR); ) {
      if (value) value = false;
      else if ((this.expect(Y.comma), this.afterTrailingComma(Y.braceR))) break;
      items.push(this.parseImportSpecifier());
    }
    return items;
  }),
  (KD.parseWithClause = function () {
    var items = [];
    if (!this.eat(Y._with)) return items;
    this.expect(Y.braceL);
    for (var options = {}, value = true; !this.eat(Y.braceR); ) {
      if (value) value = false;
      else if ((this.expect(Y.comma), this.afterTrailingComma(Y.braceR))) break;
      var result = this.parseImportAttribute(),
        value2 = result.key.type === `Identifier` ? result.key.name : result.key.value;
      kD(options, value2) &&
        this.raiseRecoverable(result.key.start, `Duplicate attribute key '` + value2 + `'`);
      options[value2] = true;
      items.push(result);
    }
    return items;
  }),
  (KD.parseImportAttribute = function () {
    var result = this.startNode();
    result.key =
      this.type === Y.string
        ? this.parseExprAtom()
        : this.parseIdent(this.options.allowReserved !== `never`);
    this.expect(Y.colon);
    this.type !== Y.string && this.unexpected();
    result.value = this.parseExprAtom();
    return this.finishNode(result, `ImportAttribute`);
  }),
  (KD.parseModuleExportName = function () {
    if (this.options.ecmaVersion >= 13 && this.type === Y.string) {
      var result = this.parseLiteral(this.value);
      aOt.test(result.value) &&
        this.raise(result.start, `An export name cannot include a lone surrogate.`);
      return result;
    }
    return this.parseIdent(true);
  }),
  (KD.adaptDirectivePrologue = function (arg1) {
    for (var number = 0; number < arg1.length && this.isDirectiveCandidate(arg1[number]); ++number)
      arg1[number].directive = arg1[number].expression.raw.slice(1, -1);
  }),
  (KD.isDirectiveCandidate = function (arg1) {
    return (
      this.options.ecmaVersion >= 5 &&
      arg1.type === `ExpressionStatement` &&
      arg1.expression.type === `Literal` &&
      typeof arg1.expression.value == `string` &&
      (this.input[arg1.start] === `"` || this.input[arg1.start] === `'`)
    );
  }));
var YD = HD.prototype;
((YD.toAssignable = function (arg1, arg2, arg3) {
  if (this.options.ecmaVersion >= 6 && arg1)
    switch (arg1.type) {
      case `Identifier`:
        this.inAsync &&
          arg1.name === `await` &&
          this.raise(arg1.start, `Cannot use 'await' as identifier inside an async function`);
        break;
      case `ObjectPattern`:
      case `ArrayPattern`:
      case `AssignmentPattern`:
      case `RestElement`:
        break;
      case `ObjectExpression`:
        ((arg1.type = `ObjectPattern`), arg3 && this.checkPatternErrors(arg3, true));
        for (var number = 0, properties = arg1.properties; number < properties.length; number += 1) {
          var value = properties[number];
          this.toAssignable(value, arg2);
          value.type === `RestElement` &&
            (value.argument.type === `ArrayPattern` || value.argument.type === `ObjectPattern`) &&
            this.raise(value.argument.start, `Unexpected token`);
        }
        break;
      case `Property`:
        (arg1.kind !== `init` &&
          this.raise(arg1.key.start, `Object pattern can't contain getter or setter`),
          this.toAssignable(arg1.value, arg2));
        break;
      case `ArrayExpression`:
        ((arg1.type = `ArrayPattern`),
          arg3 && this.checkPatternErrors(arg3, true),
          this.toAssignableList(arg1.elements, arg2));
        break;
      case `SpreadElement`:
        ((arg1.type = `RestElement`),
          this.toAssignable(arg1.argument, arg2),
          arg1.argument.type === `AssignmentPattern` &&
            this.raise(arg1.argument.start, `Rest elements cannot have a default value`));
        break;
      case `AssignmentExpression`:
        (arg1.operator !== `=` &&
          this.raise(arg1.left.end, `Only '=' operator can be used for specifying default value.`),
          (arg1.type = `AssignmentPattern`),
          delete arg1.operator,
          this.toAssignable(arg1.left, arg2));
        break;
      case `ParenthesizedExpression`:
        this.toAssignable(arg1.expression, arg2, arg3);
        break;
      case `ChainExpression`:
        this.raiseRecoverable(arg1.start, `Optional chaining cannot appear in left-hand side`);
        break;
      case `MemberExpression`:
        if (!arg2) break;
      default:
        this.raise(arg1.start, `Assigning to rvalue`);
    }
  else arg3 && this.checkPatternErrors(arg3, true);
  return arg1;
}),
  (YD.toAssignableList = function (arg1, arg2) {
    for (var value = arg1.length, number = 0; number < value; number++) {
      var value2 = arg1[number];
      value2 && this.toAssignable(value2, arg2);
    }
    if (value) {
      var value3 = arg1[value - 1];
      this.options.ecmaVersion === 6 &&
        arg2 &&
        value3 &&
        value3.type === `RestElement` &&
        value3.argument.type !== `Identifier` &&
        this.unexpected(value3.argument.start);
    }
    return arg1;
  }),
  (YD.parseSpread = function (arg1) {
    var result = this.startNode();
    this.next();
    result.argument = this.parseMaybeAssign(false, arg1);
    return this.finishNode(result, `SpreadElement`);
  }),
  (YD.parseRestBinding = function () {
    var result = this.startNode();
    this.next();
    this.options.ecmaVersion === 6 && this.type !== Y.name && this.unexpected();
    result.argument = this.parseBindingAtom();
    return this.finishNode(result, `RestElement`);
  }),
  (YD.parseBindingAtom = function () {
    if (this.options.ecmaVersion >= 6)
      switch (this.type) {
        case Y.bracketL:
          var result = this.startNode();
          return (
            this.next(),
            (result.elements = this.parseBindingList(Y.bracketR, true, true)),
            this.finishNode(result, `ArrayPattern`)
          );
        case Y.braceL:
          return this.parseObj(true);
      }
    return this.parseIdent();
  }),
  (YD.parseBindingList = function (arg1, arg2, arg3, arg4) {
    for (var items = [], value = true; !this.eat(arg1); )
      if ((value ? (value = false) : this.expect(Y.comma), arg2 && this.type === Y.comma))
        items.push(null);
      else if (arg3 && this.afterTrailingComma(arg1)) break;
      else if (this.type === Y.ellipsis) {
        var result = this.parseRestBinding();
        this.parseBindingListItem(result);
        items.push(result);
        this.type === Y.comma &&
          this.raiseRecoverable(this.start, `Comma is not permitted after the rest element`);
        this.expect(arg1);
        break;
      } else items.push(this.parseAssignableListItem(arg4));
    return items;
  }),
  (YD.parseAssignableListItem = function (arg1) {
    var result = this.parseMaybeDefault(this.start, this.startLoc);
    this.parseBindingListItem(result);
    return result;
  }),
  (YD.parseBindingListItem = function (arg1) {
    return arg1;
  }),
  (YD.parseMaybeDefault = function (arg1, arg2, arg3) {
    if (((arg3 ||= this.parseBindingAtom()), this.options.ecmaVersion < 6 || !this.eat(Y.eq)))
      return arg3;
    var result = this.startNodeAt(arg1, arg2);
    result.left = arg3;
    result.right = this.parseMaybeAssign();
    return this.finishNode(result, `AssignmentPattern`);
  }),
  (YD.checkLValSimple = function (arg1, arg2, arg3) {
    arg2 === void 0 && (arg2 = BD);
    var value = arg2 !== BD;
    switch (arg1.type) {
      case `Identifier`:
        (this.strict &&
          this.reservedWordsStrictBind.test(arg1.name) &&
          this.raiseRecoverable(
            arg1.start,
            (value ? `Binding ` : `Assigning to `) + arg1.name + ` in strict mode`,
          ),
          value &&
            (arg2 === VD &&
              arg1.name === `let` &&
              this.raiseRecoverable(arg1.start, `let is disallowed as a lexically bound name`),
            arg3 &&
              (kD(arg3, arg1.name) && this.raiseRecoverable(arg1.start, `Argument name clash`),
              (arg3[arg1.name] = true)),
            arg2 !== xOt && this.declareName(arg1.name, arg2, arg1.start)));
        break;
      case `ChainExpression`:
        this.raiseRecoverable(arg1.start, `Optional chaining cannot appear in left-hand side`);
        break;
      case `MemberExpression`:
        value && this.raiseRecoverable(arg1.start, `Binding member expression`);
        break;
      case `ParenthesizedExpression`:
        return (
          value && this.raiseRecoverable(arg1.start, `Binding parenthesized expression`),
          this.checkLValSimple(arg1.expression, arg2, arg3)
        );
      default:
        this.raise(arg1.start, (value ? `Binding` : `Assigning to`) + ` rvalue`);
    }
  }),
  (YD.checkLValPattern = function (arg1, arg2, arg3) {
    switch ((arg2 === void 0 && (arg2 = BD), arg1.type)) {
      case `ObjectPattern`:
        for (var number = 0, properties = arg1.properties; number < properties.length; number += 1) {
          var value = properties[number];
          this.checkLValInnerPattern(value, arg2, arg3);
        }
        break;
      case `ArrayPattern`:
        for (var number2 = 0, elements = arg1.elements; number2 < elements.length; number2 += 1) {
          var value2 = elements[number2];
          value2 && this.checkLValInnerPattern(value2, arg2, arg3);
        }
        break;
      default:
        this.checkLValSimple(arg1, arg2, arg3);
    }
  }),
  (YD.checkLValInnerPattern = function (arg1, arg2, arg3) {
    switch ((arg2 === void 0 && (arg2 = BD), arg1.type)) {
      case `Property`:
        this.checkLValInnerPattern(arg1.value, arg2, arg3);
        break;
      case `AssignmentPattern`:
        this.checkLValPattern(arg1.left, arg2, arg3);
        break;
      case `RestElement`:
        this.checkLValPattern(arg1.argument, arg2, arg3);
        break;
      default:
        this.checkLValPattern(arg1, arg2, arg3);
    }
  }));
var XD = function (arg1, arg2, arg3, arg4, arg5) {
  this.token = arg1;
  this.isExpr = !!arg2;
  this.preserveSpace = !!arg3;
  this.override = arg4;
  this.generator = !!arg5;
};
var ZD = {
  b_stat: new XD(`{`, false),
  b_expr: new XD(`{`, true),
  b_tmpl: new XD("${", false),
  p_stat: new XD(`(`, false),
  p_expr: new XD(`(`, true),
  q_tmpl: new XD("`", true, true, function (arg1) {
    return arg1.tryReadTemplateToken();
  }),
  f_stat: new XD(`function`, false),
  f_expr: new XD(`function`, true),
  f_expr_gen: new XD(`function`, true, false, null, true),
  f_gen: new XD(`function`, false, false, null, true),
};
var QD = HD.prototype;
((QD.initialContext = function () {
  return [ZD.b_stat];
}),
  (QD.curContext = function () {
    return this.context[this.context.length - 1];
  }),
  (QD.braceIsBlock = function (arg1) {
    var result = this.curContext();
    return result === ZD.f_expr || result === ZD.f_stat
      ? true
      : arg1 === Y.colon && (result === ZD.b_stat || result === ZD.b_expr)
        ? !result.isExpr
        : arg1 === Y._return || (arg1 === Y.name && this.exprAllowed)
          ? ED.test(this.input.slice(this.lastTokEnd, this.start))
          : arg1 === Y._else ||
              arg1 === Y.semi ||
              arg1 === Y.eof ||
              arg1 === Y.parenR ||
              arg1 === Y.arrow
            ? true
            : arg1 === Y.braceL
              ? result === ZD.b_stat
              : arg1 === Y._var || arg1 === Y._const || arg1 === Y.name
                ? false
                : !this.exprAllowed;
  }),
  (QD.inGeneratorContext = function () {
    for (var value = this.context.length - 1; value >= 1; value--) {
      var value2 = this.context[value];
      if (value2.token === `function`) return value2.generator;
    }
    return false;
  }),
  (QD.updateContext = function (arg1) {
    var value,
      type = this.type;
    type.keyword && arg1 === Y.dot
      ? (this.exprAllowed = false)
      : (value = type.updateContext)
        ? value.call(this, arg1)
        : (this.exprAllowed = type.beforeExpr);
  }),
  (QD.overrideContext = function (arg1) {
    this.curContext() !== arg1 && (this.context[this.context.length - 1] = arg1);
  }),
  (Y.parenR.updateContext = Y.braceR.updateContext =
    function () {
      if (this.context.length === 1) this.exprAllowed = true;
      else {
        var result = this.context.pop();
        result === ZD.b_stat && this.curContext().token === `function` && (result = this.context.pop());
        this.exprAllowed = !result.isExpr;
      }
    }),
  (Y.braceL.updateContext = function (arg1) {
    this.context.push(this.braceIsBlock(arg1) ? ZD.b_stat : ZD.b_expr);
    this.exprAllowed = true;
  }),
  (Y.dollarBraceL.updateContext = function () {
    this.context.push(ZD.b_tmpl);
    this.exprAllowed = true;
  }),
  (Y.parenL.updateContext = function (arg1) {
    var value = arg1 === Y._if || arg1 === Y._for || arg1 === Y._with || arg1 === Y._while;
    this.context.push(value ? ZD.p_stat : ZD.p_expr);
    this.exprAllowed = true;
  }),
  (Y.incDec.updateContext = function () {}),
  (Y._function.updateContext = Y._class.updateContext =
    function (arg1) {
      arg1.beforeExpr &&
      arg1 !== Y._else &&
      (arg1 !== Y.semi || this.curContext() === ZD.p_stat) &&
      !(arg1 === Y._return && ED.test(this.input.slice(this.lastTokEnd, this.start))) &&
      ((arg1 !== Y.colon && arg1 !== Y.braceL) || this.curContext() !== ZD.b_stat)
        ? this.context.push(ZD.f_expr)
        : this.context.push(ZD.f_stat);
      this.exprAllowed = false;
    }),
  (Y.colon.updateContext = function () {
    this.curContext().token === `function` && this.context.pop();
    this.exprAllowed = true;
  }),
  (Y.backQuote.updateContext = function () {
    this.curContext() === ZD.q_tmpl ? this.context.pop() : this.context.push(ZD.q_tmpl);
    this.exprAllowed = false;
  }),
  (Y.star.updateContext = function (arg1) {
    if (arg1 === Y._function) {
      var value = this.context.length - 1;
      this.context[value] === ZD.f_expr
        ? (this.context[value] = ZD.f_expr_gen)
        : (this.context[value] = ZD.f_gen);
    }
    this.exprAllowed = true;
  }),
  (Y.name.updateContext = function (arg1) {
    var value = false;
    this.options.ecmaVersion >= 6 &&
      arg1 !== Y.dot &&
      ((this.value === `of` && !this.exprAllowed) ||
        (this.value === `yield` && this.inGeneratorContext())) &&
      (value = true);
    this.exprAllowed = value;
  }));
var $D = HD.prototype;
(($D.checkPropClash = function (arg1, arg2, arg3) {
  if (
    !(this.options.ecmaVersion >= 9 && arg1.type === `SpreadElement`) &&
    !(this.options.ecmaVersion >= 6 && (arg1.computed || arg1.method || arg1.shorthand))
  ) {
    var key = arg1.key,
      value;
    switch (key.type) {
      case `Identifier`:
        value = key.name;
        break;
      case `Literal`:
        value = String(key.value);
        break;
      default:
        return;
    }
    var kind = arg1.kind;
    if (this.options.ecmaVersion >= 6)
      value === `__proto__` &&
        kind === `init` &&
        (arg2.proto &&
          (arg3
            ? arg3.doubleProto < 0 && (arg3.doubleProto = key.start)
            : this.raiseRecoverable(key.start, `Redefinition of __proto__ property`)),
        (arg2.proto = true));
    else {
      value = `$` + value;
      var value2 = arg2[value];
      value2
        ? (kind === `init`
            ? (this.strict && value2.init) || value2.get || value2.set
            : value2.init || value2[kind]) &&
          this.raiseRecoverable(key.start, `Redefinition of property`)
        : (value2 = arg2[value] =
            {
              init: false,
              get: false,
              set: false,
            });
      value2[kind] = true;
    }
  }
}),
  ($D.parseExpression = function (arg1, arg2) {
    var value = this;
    return this.catchStackOverflow(function () {
      var start = value.start,
        startLoc = value.startLoc,
        result = value.parseMaybeAssign(arg1, arg2);
      if (value.type === Y.comma) {
        var result2 = value.startNodeAt(start, startLoc);
        for (result2.expressions = [result]; value.eat(Y.comma); )
          result2.expressions.push(value.parseMaybeAssign(arg1, arg2));
        return value.finishNode(result2, `SequenceExpression`);
      }
      return result;
    });
  }),
  ($D.parseMaybeAssign = function (arg1, arg2, arg3) {
    if (this.isContextual(`yield`)) {
      if (this.inGenerator) return this.parseYield(arg1);
      this.exprAllowed = false;
    }
    var value = false,
      value2 = -1,
      value3 = -1,
      value4 = -1;
    arg2
      ? ((value2 = arg2.parenthesizedAssign),
        (value3 = arg2.trailingComma),
        (value4 = arg2.doubleProto),
        (arg2.parenthesizedAssign = arg2.trailingComma = -1))
      : ((arg2 = new GD()), (value = true));
    var start = this.start,
      startLoc = this.startLoc;
    (this.type === Y.parenL || this.type === Y.name) &&
      ((this.potentialArrowAt = this.start), (this.potentialArrowInForAwait = arg1 === `await`));
    var result = this.parseMaybeConditional(arg1, arg2);
    if ((arg3 && (result = arg3.call(this, result, start, startLoc)), this.type.isAssign)) {
      var result2 = this.startNodeAt(start, startLoc);
      result2.operator = this.value;
      this.type === Y.eq && (result = this.toAssignable(result, false, arg2));
      value || (arg2.parenthesizedAssign = arg2.trailingComma = arg2.doubleProto = -1);
      arg2.shorthandAssign >= result.start && (arg2.shorthandAssign = -1);
      this.type === Y.eq ? this.checkLValPattern(result) : this.checkLValSimple(result);
      result2.left = result;
      this.next();
      result2.right = this.parseMaybeAssign(arg1);
      value4 > -1 && (arg2.doubleProto = value4);
      return this.finishNode(result2, `AssignmentExpression`);
    }
    value && this.checkExpressionErrors(arg2, true);
    value2 > -1 && (arg2.parenthesizedAssign = value2);
    value3 > -1 && (arg2.trailingComma = value3);
    return result;
  }),
  ($D.parseMaybeConditional = function (arg1, arg2) {
    var start = this.start,
      startLoc = this.startLoc,
      result = this.parseExprOps(arg1, arg2);
    if (this.checkExpressionErrors(arg2)) return result;
    if ((result.type !== `ArrowFunctionExpression` || result.start !== start) && this.eat(Y.question)) {
      var result2 = this.startNodeAt(start, startLoc);
      result2.test = result;
      result2.consequent = this.parseMaybeAssign();
      this.expect(Y.colon);
      result2.alternate = this.parseMaybeAssign(arg1);
      return this.finishNode(result2, `ConditionalExpression`);
    }
    return result;
  }),
  ($D.parseExprOps = function (arg1, arg2) {
    var start = this.start,
      startLoc = this.startLoc,
      result = this.parseMaybeUnary(arg2, false, false, arg1);
    return this.checkExpressionErrors(arg2) ||
      (result.start === start && result.type === `ArrowFunctionExpression`)
      ? result
      : this.parseExprOp(result, start, startLoc, -1, arg1);
  }),
  ($D.parseExprOp = function (arg1, arg2, arg3, arg4, arg5) {
    var binop = this.type.binop;
    if (binop != null && (!arg5 || this.type !== Y._in) && binop > arg4) {
      var value = this.type === Y.logicalOR || this.type === Y.logicalAND,
        value2 = this.type === Y.coalesce;
      value2 && (binop = Y.logicalAND.binop);
      var value3 = this.value;
      this.next();
      var start = this.start,
        startLoc = this.startLoc,
        result = this.parseExprOp(
          this.parseMaybeUnary(null, false, false, arg5),
          start,
          startLoc,
          binop,
          arg5,
        ),
        result2 = this.buildBinary(arg2, arg3, arg1, result, value3, value || value2);
      ((value && this.type === Y.coalesce) ||
        (value2 && (this.type === Y.logicalOR || this.type === Y.logicalAND))) &&
        this.raiseRecoverable(
          this.start,
          `Logical expressions and coalesce expressions cannot be mixed. Wrap either by parentheses`,
        );
      return this.parseExprOp(result2, arg2, arg3, arg4, arg5);
    }
    return arg1;
  }),
  ($D.buildBinary = function (arg1, arg2, arg3, arg4, arg5, arg6) {
    arg4.type === `PrivateIdentifier` &&
      this.raise(arg4.start, `Private identifier can only be left side of binary expression`);
    var result = this.startNodeAt(arg1, arg2);
    result.left = arg3;
    result.operator = arg5;
    result.right = arg4;
    return this.finishNode(result, arg6 ? `LogicalExpression` : `BinaryExpression`);
  }),
  ($D.parseMaybeUnary = function (arg1, arg2, arg3, arg4) {
    var start = this.start,
      startLoc = this.startLoc,
      value;
    if (this.isContextual(`await`) && this.canAwait) ((value = this.parseAwait(arg4)), (arg2 = true));
    else if (this.type.prefix) {
      var result = this.startNode(),
        value2 = this.type === Y.incDec;
      result.operator = this.value;
      result.prefix = true;
      this.next();
      result.argument = this.parseMaybeUnary(null, true, value2, arg4);
      this.checkExpressionErrors(arg1, true);
      value2
        ? this.checkLValSimple(result.argument)
        : this.strict && result.operator === `delete` && kOt(result.argument)
          ? this.raiseRecoverable(result.start, `Deleting local variable in strict mode`)
          : result.operator === `delete` && AOt(result.argument)
            ? this.raiseRecoverable(result.start, `Private fields can not be deleted`)
            : (arg2 = true);
      value = this.finishNode(result, value2 ? `UpdateExpression` : `UnaryExpression`);
    } else if (!arg2 && this.type === Y.privateId)
      ((arg4 || this.privateNameStack.length === 0) &&
        this.options.checkPrivateFields &&
        this.unexpected(),
        (value = this.parsePrivateIdent()),
        this.type !== Y._in && this.unexpected());
    else {
      if (((value = this.parseExprSubscripts(arg1, arg4)), this.checkExpressionErrors(arg1)))
        return value;
      for (; this.type.postfix && !this.canInsertSemicolon(); ) {
        var result2 = this.startNodeAt(start, startLoc);
        result2.operator = this.value;
        result2.prefix = false;
        result2.argument = value;
        this.checkLValSimple(value);
        this.next();
        value = this.finishNode(result2, `UpdateExpression`);
      }
    }
    if (
      !arg3 &&
      (value.type !== `ArrowFunctionExpression` || value.start !== start) &&
      this.eat(Y.starstar)
    ) {
      if (arg2) this.unexpected(this.lastTokStart);
      else
        return this.buildBinary(
          start,
          startLoc,
          value,
          this.parseMaybeUnary(null, false, false, arg4),
          `**`,
          false,
        );
    } else return value;
  }));
function kOt(arg1) {
  return arg1.type === `Identifier` || (arg1.type === `ParenthesizedExpression` && kOt(arg1.expression));
}

function AOt(arg1) {
  return (
    (arg1.type === `MemberExpression` && arg1.property.type === `PrivateIdentifier`) ||
    (arg1.type === `ChainExpression` && AOt(arg1.expression)) ||
    (arg1.type === `ParenthesizedExpression` && AOt(arg1.expression))
  );
}

(($D.parseExprSubscripts = function (arg1, arg2) {
  var start = this.start,
    startLoc = this.startLoc,
    result = this.parseExprAtom(arg1, arg2);
  if (
    result.type === `ArrowFunctionExpression` &&
    this.input.slice(this.lastTokStart, this.lastTokEnd) !== `)`
  )
    return result;
  var result2 = this.parseSubscripts(result, start, startLoc, false, arg2);
  arg1 &&
    result2.type === `MemberExpression` &&
    (arg1.parenthesizedAssign >= result2.start && (arg1.parenthesizedAssign = -1),
    arg1.parenthesizedBind >= result2.start && (arg1.parenthesizedBind = -1),
    arg1.trailingComma >= result2.start && (arg1.trailingComma = -1));
  return result2;
}),
  ($D.parseSubscripts = function (arg1, arg2, arg3, arg4, arg5) {
    for (
      var value =
          this.options.ecmaVersion >= 8 &&
          arg1.type === `Identifier` &&
          arg1.name === `async` &&
          this.lastTokEnd === arg1.end &&
          !this.canInsertSemicolon() &&
          arg1.end - arg1.start === 5 &&
          this.potentialArrowAt === arg1.start,
        value2 = false;
      ;

    ) {
      var result = this.parseSubscript(arg1, arg2, arg3, arg4, value, value2, arg5);
      if (
        (result.optional && (value2 = true),
        result === arg1 || result.type === `ArrowFunctionExpression`)
      ) {
        if (value2) {
          var result2 = this.startNodeAt(arg2, arg3);
          result2.expression = result;
          result = this.finishNode(result2, `ChainExpression`);
        }
        return result;
      }
      arg1 = result;
    }
  }),
  ($D.shouldParseAsyncArrow = function () {
    return !this.canInsertSemicolon() && this.eat(Y.arrow);
  }),
  ($D.parseSubscriptAsyncArrow = function (arg1, arg2, arg3, arg4) {
    return this.parseArrowExpression(this.startNodeAt(arg1, arg2), arg3, true, arg4);
  }),
  ($D.parseSubscript = function (arg1, arg2, arg3, arg4, arg5, arg6, arg7) {
    var value = this.options.ecmaVersion >= 11,
      value2 = value && this.eat(Y.questionDot);
    arg4 &&
      value2 &&
      this.raise(this.lastTokStart, `Optional chaining cannot appear in the callee of new expressions`);
    var result = this.eat(Y.bracketL);
    if (result || (value2 && this.type !== Y.parenL && this.type !== Y.backQuote) || this.eat(Y.dot)) {
      var result2 = this.startNodeAt(arg2, arg3);
      result2.object = arg1;
      result
        ? ((result2.property = this.parseExpression()), this.expect(Y.bracketR))
        : (result2.property =
            this.type === Y.privateId && arg1.type !== `Super`
              ? this.parsePrivateIdent()
              : this.parseIdent(this.options.allowReserved !== `never`));
      result2.computed = !!result;
      value && (result2.optional = value2);
      arg1 = this.finishNode(result2, `MemberExpression`);
    } else if (!arg4 && this.eat(Y.parenL)) {
      var value3 = new GD(),
        yieldPos = this.yieldPos,
        awaitPos = this.awaitPos,
        awaitIdentPos = this.awaitIdentPos;
      this.yieldPos = 0;
      this.awaitPos = 0;
      this.awaitIdentPos = 0;
      var result3 = this.parseExprList(Y.parenR, this.options.ecmaVersion >= 8, false, value3);
      if (arg5 && !value2 && this.shouldParseAsyncArrow())
        return (
          this.checkPatternErrors(value3, false),
          this.checkYieldAwaitInDefaultParams(),
          this.awaitIdentPos > 0 &&
            this.raise(this.awaitIdentPos, `Cannot use 'await' as identifier inside an async function`),
          (this.yieldPos = yieldPos),
          (this.awaitPos = awaitPos),
          (this.awaitIdentPos = awaitIdentPos),
          this.parseSubscriptAsyncArrow(arg2, arg3, result3, arg7)
        );
      this.checkExpressionErrors(value3, true);
      this.yieldPos = yieldPos || this.yieldPos;
      this.awaitPos = awaitPos || this.awaitPos;
      this.awaitIdentPos = awaitIdentPos || this.awaitIdentPos;
      var result4 = this.startNodeAt(arg2, arg3);
      result4.callee = arg1;
      result4.arguments = result3;
      value && (result4.optional = value2);
      arg1 = this.finishNode(result4, `CallExpression`);
    } else if (this.type === Y.backQuote) {
      (value2 || arg6) &&
        this.raise(
          this.start,
          `Optional chaining cannot appear in the tag of tagged template expressions`,
        );
      var result5 = this.startNodeAt(arg2, arg3);
      result5.tag = arg1;
      result5.quasi = this.parseTemplate({
        isTagged: true,
      });
      arg1 = this.finishNode(result5, `TaggedTemplateExpression`);
    }
    return arg1;
  }),
  ($D.parseExprAtom = function (arg1, arg2, arg3) {
    this.type === Y.slash && this.readRegexp();
    var value,
      value2 = this.potentialArrowAt === this.start;
    switch (this.type) {
      case Y._super:
        return (
          this.allowSuper || this.raise(this.start, `'super' keyword outside a method`),
          (value = this.startNode()),
          this.next(),
          this.type === Y.parenL &&
            !this.allowDirectSuper &&
            this.raise(value.start, `super() call outside constructor of a subclass`),
          this.type !== Y.dot && this.type !== Y.bracketL && this.type !== Y.parenL && this.unexpected(),
          this.finishNode(value, `Super`)
        );
      case Y._this:
        return ((value = this.startNode()), this.next(), this.finishNode(value, `ThisExpression`));
      case Y.name:
        var start = this.start,
          startLoc = this.startLoc,
          containsEsc = this.containsEsc,
          result = this.parseIdent(false);
        if (
          this.options.ecmaVersion >= 8 &&
          !containsEsc &&
          result.name === `async` &&
          !this.canInsertSemicolon() &&
          this.eat(Y._function)
        )
          return (
            this.overrideContext(ZD.f_expr),
            this.parseFunction(this.startNodeAt(start, startLoc), 0, false, true, arg2)
          );
        if (value2 && !this.canInsertSemicolon()) {
          if (this.eat(Y.arrow))
            return this.parseArrowExpression(this.startNodeAt(start, startLoc), [result], false, arg2);
          if (
            this.options.ecmaVersion >= 8 &&
            result.name === `async` &&
            this.type === Y.name &&
            !containsEsc &&
            (!this.potentialArrowInForAwait || this.value !== `of` || this.containsEsc)
          )
            return (
              (result = this.parseIdent(false)),
              (this.canInsertSemicolon() || !this.eat(Y.arrow)) && this.unexpected(),
              this.parseArrowExpression(this.startNodeAt(start, startLoc), [result], true, arg2)
            );
        }
        return result;
      case Y.regexp:
        var value3 = this.value;
        return (
          (value = this.parseLiteral(value3.value)),
          (value.regex = {
            pattern: value3.pattern,
            flags: value3.flags,
          }),
          value
        );
      case Y.num:
      case Y.string:
        return this.parseLiteral(this.value);
      case Y._null:
      case Y._true:
      case Y._false:
        return (
          (value = this.startNode()),
          (value.value = this.type === Y._null ? null : this.type === Y._true),
          (value.raw = this.type.keyword),
          this.next(),
          this.finishNode(value, `Literal`)
        );
      case Y.parenL:
        var start2 = this.start,
          result2 = this.parseParenAndDistinguishExpression(value2, arg2);
        return (
          arg1 &&
            (arg1.parenthesizedAssign < 0 &&
              !this.isSimpleAssignTarget(result2) &&
              (arg1.parenthesizedAssign = start2),
            arg1.parenthesizedBind < 0 && (arg1.parenthesizedBind = start2)),
          result2
        );
      case Y.bracketL:
        return (
          (value = this.startNode()),
          this.next(),
          (value.elements = this.parseExprList(Y.bracketR, true, true, arg1)),
          this.finishNode(value, `ArrayExpression`)
        );
      case Y.braceL:
        return (this.overrideContext(ZD.b_expr), this.parseObj(false, arg1));
      case Y._function:
        return ((value = this.startNode()), this.next(), this.parseFunction(value, 0));
      case Y._class:
        return this.parseClass(this.startNode(), false);
      case Y._new:
        return this.parseNew();
      case Y.backQuote:
        return this.parseTemplate();
      case Y._import:
        return this.options.ecmaVersion >= 11 ? this.parseExprImport(arg3) : this.unexpected();
      default:
        return this.parseExprAtomDefault();
    }
  }),
  ($D.parseExprAtomDefault = function () {
    this.unexpected();
  }),
  ($D.parseExprImport = function (arg1) {
    var result = this.startNode();
    if (
      (this.containsEsc && this.raiseRecoverable(this.start, `Escape sequence in keyword import`),
      this.next(),
      this.type === Y.parenL && !arg1)
    )
      return this.parseDynamicImport(result);
    if (this.type === Y.dot) {
      var result2 = this.startNodeAt(result.start, result.loc && result.loc.start);
      result2.name = `import`;
      result.meta = this.finishNode(result2, `Identifier`);
      return this.parseImportMeta(result);
    }
    this.unexpected();
  }),
  ($D.parseDynamicImport = function (arg1) {
    if ((this.next(), (arg1.source = this.parseMaybeAssign()), this.options.ecmaVersion >= 16))
      this.eat(Y.parenR)
        ? (arg1.options = null)
        : (this.expect(Y.comma),
          this.afterTrailingComma(Y.parenR)
            ? (arg1.options = null)
            : ((arg1.options = this.parseMaybeAssign()),
              this.eat(Y.parenR) ||
                (this.expect(Y.comma), this.afterTrailingComma(Y.parenR) || this.unexpected())));
    else if (!this.eat(Y.parenR)) {
      var start = this.start;
      this.eat(Y.comma) && this.eat(Y.parenR)
        ? this.raiseRecoverable(start, `Trailing comma is not allowed in import()`)
        : this.unexpected(start);
    }
    return this.finishNode(arg1, `ImportExpression`);
  }),
  ($D.parseImportMeta = function (arg1) {
    this.next();
    var containsEsc = this.containsEsc;
    arg1.property = this.parseIdent(true);
    arg1.property.name !== `meta` &&
      this.raiseRecoverable(
        arg1.property.start,
        `The only valid meta property for import is 'import.meta'`,
      );
    containsEsc &&
      this.raiseRecoverable(arg1.start, `'import.meta' must not contain escaped characters`);
    this.options.sourceType !== `module` &&
      !this.options.allowImportExportEverywhere &&
      this.raiseRecoverable(arg1.start, `Cannot use 'import.meta' outside a module`);
    return this.finishNode(arg1, `MetaProperty`);
  }),
  ($D.parseLiteral = function (arg1) {
    var result = this.startNode();
    result.value = arg1;
    result.raw = this.input.slice(this.start, this.end);
    result.raw.charCodeAt(result.raw.length - 1) === 110 &&
      (result.bigint =
        result.value == null ? result.raw.slice(0, -1).replace(/_/g, ``) : result.value.toString());
    this.next();
    return this.finishNode(result, `Literal`);
  }),
  ($D.parseParenExpression = function () {
    this.expect(Y.parenL);
    var result = this.parseExpression();
    this.expect(Y.parenR);
    return result;
  }),
  ($D.shouldParseArrow = function (arg1) {
    return !this.canInsertSemicolon();
  }),
  ($D.parseParenAndDistinguishExpression = function (arg1, arg2) {
    var start = this.start,
      startLoc = this.startLoc,
      value,
      value2 = this.options.ecmaVersion >= 8;
    if (this.options.ecmaVersion >= 6) {
      this.next();
      var start2 = this.start,
        startLoc2 = this.startLoc,
        items = [],
        value3 = true,
        value4 = false,
        value5 = new GD(),
        yieldPos = this.yieldPos,
        awaitPos = this.awaitPos,
        value6;
      for (this.yieldPos = 0, this.awaitPos = 0; this.type !== Y.parenR; ) {
        if (
          (value3 ? (value3 = false) : this.expect(Y.comma),
          value2 && this.afterTrailingComma(Y.parenR, true))
        ) {
          value4 = true;
          break;
        }
        if (this.type === Y.ellipsis) {
          value6 = this.start;
          items.push(this.parseParenItem(this.parseRestBinding()));
          this.type === Y.comma &&
            this.raiseRecoverable(this.start, `Comma is not permitted after the rest element`);
          break;
        }
        items.push(this.parseMaybeAssign(false, value5, this.parseParenItem));
      }
      var lastTokEnd = this.lastTokEnd,
        lastTokEndLoc = this.lastTokEndLoc;
      if ((this.expect(Y.parenR), arg1 && this.shouldParseArrow(items) && this.eat(Y.arrow)))
        return (
          this.checkPatternErrors(value5, false),
          this.checkYieldAwaitInDefaultParams(),
          (this.yieldPos = yieldPos),
          (this.awaitPos = awaitPos),
          this.parseParenArrowList(start, startLoc, items, arg2)
        );
      (!items.length || value4) && this.unexpected(this.lastTokStart);
      value6 && this.unexpected(value6);
      this.checkExpressionErrors(value5, true);
      this.yieldPos = yieldPos || this.yieldPos;
      this.awaitPos = awaitPos || this.awaitPos;
      items.length > 1
        ? ((value = this.startNodeAt(start2, startLoc2)),
          (value.expressions = items),
          this.finishNodeAt(value, `SequenceExpression`, lastTokEnd, lastTokEndLoc))
        : (value = items[0]);
    } else value = this.parseParenExpression();
    if (this.options.preserveParens) {
      var result = this.startNodeAt(start, startLoc);
      result.expression = value;
      return this.finishNode(result, `ParenthesizedExpression`);
    }
    return value;
  }),
  ($D.parseParenItem = function (arg1) {
    return arg1;
  }),
  ($D.parseParenArrowList = function (arg1, arg2, arg3, arg4) {
    return this.parseArrowExpression(this.startNodeAt(arg1, arg2), arg3, false, arg4);
  }));
var jOt = [];
(($D.parseNew = function () {
  this.containsEsc && this.raiseRecoverable(this.start, `Escape sequence in keyword new`);
  var result = this.startNode();
  if ((this.next(), this.options.ecmaVersion >= 6 && this.type === Y.dot)) {
    var result2 = this.startNodeAt(result.start, result.loc && result.loc.start);
    result2.name = `new`;
    result.meta = this.finishNode(result2, `Identifier`);
    this.next();
    var containsEsc = this.containsEsc;
    result.property = this.parseIdent(true);
    result.property.name !== `target` &&
      this.raiseRecoverable(
        result.property.start,
        `The only valid meta property for new is 'new.target'`,
      );
    containsEsc &&
      this.raiseRecoverable(result.start, `'new.target' must not contain escaped characters`);
    this.allowNewDotTarget ||
      this.raiseRecoverable(
        result.start,
        `'new.target' can only be used in functions and class static block`,
      );
    return this.finishNode(result, `MetaProperty`);
  }
  var start = this.start,
    startLoc = this.startLoc;
  result.callee = this.parseSubscripts(
    this.parseExprAtom(null, false, true),
    start,
    startLoc,
    true,
    false,
  );
  result.callee.type === `Super` && this.raiseRecoverable(start, `Invalid use of 'super'`);
  result.arguments = this.eat(Y.parenL)
    ? this.parseExprList(Y.parenR, this.options.ecmaVersion >= 8, false)
    : jOt;
  return this.finishNode(result, `NewExpression`);
}),
  ($D.parseTemplateElement = function (arg1) {
    var isTagged = arg1.isTagged,
      result = this.startNode();
    this.type === Y.invalidTemplate
      ? (isTagged ||
          this.raiseRecoverable(this.start, `Bad escape sequence in untagged template literal`),
        (result.value = {
          raw: this.value.replace(
            /\r\n?/g,
            `
`,
          ),
          cooked: null,
        }))
      : (result.value = {
          raw: this.input.slice(this.start, this.end).replace(
            /\r\n?/g,
            `
`,
          ),
          cooked: this.value,
        });
    this.next();
    result.tail = this.type === Y.backQuote;
    return this.finishNode(result, `TemplateElement`);
  }),
  ($D.parseTemplate = function (arg1) {
    arg1 === void 0 && (arg1 = {});
    var isTagged = arg1.isTagged;
    isTagged === void 0 && (isTagged = false);
    var result = this.startNode();
    this.next();
    result.expressions = [];
    var result2 = this.parseTemplateElement({
      isTagged,
    });
    for (result.quasis = [result2]; !result2.tail; )
      (this.type === Y.eof && this.raise(this.pos, `Unterminated template literal`),
        this.expect(Y.dollarBraceL),
        result.expressions.push(this.parseExpression()),
        this.expect(Y.braceR),
        result.quasis.push(
          (result2 = this.parseTemplateElement({
            isTagged,
          })),
        ));
    this.next();
    return this.finishNode(result, `TemplateLiteral`);
  }),
  ($D.isAsyncProp = function (arg1) {
    return (
      !arg1.computed &&
      arg1.key.type === `Identifier` &&
      arg1.key.name === `async` &&
      (this.type === Y.name ||
        this.type === Y.num ||
        this.type === Y.string ||
        this.type === Y.bracketL ||
        this.type.keyword ||
        (this.options.ecmaVersion >= 9 && this.type === Y.star)) &&
      !ED.test(this.input.slice(this.lastTokEnd, this.start))
    );
  }),
  ($D.parseObj = function (arg1, arg2) {
    var result = this.startNode(),
      value = true,
      options = {};
    for (result.properties = [], this.next(); !this.eat(Y.braceR); ) {
      if (value) value = false;
      else if (
        (this.expect(Y.comma), this.options.ecmaVersion >= 5 && this.afterTrailingComma(Y.braceR))
      )
        break;
      var result2 = this.parseProperty(arg1, arg2);
      arg1 || this.checkPropClash(result2, options, arg2);
      result.properties.push(result2);
    }
    return this.finishNode(result, arg1 ? `ObjectPattern` : `ObjectExpression`);
  }),
  ($D.parseProperty = function (arg1, arg2) {
    var result = this.startNode(),
      value,
      value2,
      value3,
      value4;
    if (this.options.ecmaVersion >= 9 && this.eat(Y.ellipsis))
      return arg1
        ? ((result.argument = this.parseIdent(false)),
          this.type === Y.comma &&
            this.raiseRecoverable(this.start, `Comma is not permitted after the rest element`),
          this.finishNode(result, `RestElement`))
        : ((result.argument = this.parseMaybeAssign(false, arg2)),
          this.type === Y.comma && arg2 && arg2.trailingComma < 0 && (arg2.trailingComma = this.start),
          this.finishNode(result, `SpreadElement`));
    this.options.ecmaVersion >= 6 &&
      ((result.method = false),
      (result.shorthand = false),
      (arg1 || arg2) && ((value3 = this.start), (value4 = this.startLoc)),
      arg1 || (value = this.eat(Y.star)));
    var containsEsc = this.containsEsc;
    this.parsePropertyName(result);
    !arg1 && !containsEsc && this.options.ecmaVersion >= 8 && !value && this.isAsyncProp(result)
      ? ((value2 = true),
        (value = this.options.ecmaVersion >= 9 && this.eat(Y.star)),
        this.parsePropertyName(result))
      : (value2 = false);
    this.parsePropertyValue(result, arg1, value, value2, value3, value4, arg2, containsEsc);
    return this.finishNode(result, `Property`);
  }),
  ($D.parseGetterSetter = function (arg1) {
    var name = arg1.key.name;
    this.parsePropertyName(arg1);
    arg1.value = this.parseMethod(false);
    arg1.kind = name;
    var value = arg1.kind === `get` ? 0 : 1;
    if (arg1.value.params.length !== value) {
      var start = arg1.value.start;
      arg1.kind === `get`
        ? this.raiseRecoverable(start, `getter should have no params`)
        : this.raiseRecoverable(start, `setter should have exactly one param`);
    } else
      arg1.kind === `set` &&
        arg1.value.params[0].type === `RestElement` &&
        this.raiseRecoverable(arg1.value.params[0].start, `Setter cannot use rest params`);
  }),
  ($D.parsePropertyValue = function (arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8) {
    (arg3 || arg4) && this.type === Y.colon && this.unexpected();
    this.eat(Y.colon)
      ? ((arg1.value = arg2
          ? this.parseMaybeDefault(this.start, this.startLoc)
          : this.parseMaybeAssign(false, arg7)),
        (arg1.kind = `init`))
      : this.options.ecmaVersion >= 6 && this.type === Y.parenL
        ? (arg2 && this.unexpected(),
          (arg1.method = true),
          (arg1.value = this.parseMethod(arg3, arg4)),
          (arg1.kind = `init`))
        : !arg2 &&
            !arg8 &&
            this.options.ecmaVersion >= 5 &&
            !arg1.computed &&
            arg1.key.type === `Identifier` &&
            (arg1.key.name === `get` || arg1.key.name === `set`) &&
            this.type !== Y.comma &&
            this.type !== Y.braceR &&
            this.type !== Y.eq
          ? ((arg3 || arg4) && this.unexpected(), this.parseGetterSetter(arg1))
          : this.options.ecmaVersion >= 6 && !arg1.computed && arg1.key.type === `Identifier`
            ? ((arg3 || arg4) && this.unexpected(),
              this.checkUnreserved(arg1.key),
              arg1.key.name === `await` && !this.awaitIdentPos && (this.awaitIdentPos = arg5),
              arg2
                ? (arg1.value = this.parseMaybeDefault(arg5, arg6, this.copyNode(arg1.key)))
                : this.type === Y.eq && arg7
                  ? (arg7.shorthandAssign < 0 && (arg7.shorthandAssign = this.start),
                    (arg1.value = this.parseMaybeDefault(arg5, arg6, this.copyNode(arg1.key))))
                  : (arg1.value = this.copyNode(arg1.key)),
              (arg1.kind = `init`),
              (arg1.shorthand = true))
            : this.unexpected();
  }),
  ($D.parsePropertyName = function (arg1) {
    if (this.options.ecmaVersion >= 6) {
      if (this.eat(Y.bracketL))
        return (
          (arg1.computed = true),
          (arg1.key = this.parseMaybeAssign()),
          this.expect(Y.bracketR),
          arg1.key
        );
      arg1.computed = false;
    }
    return (arg1.key =
      this.type === Y.num || this.type === Y.string
        ? this.parseExprAtom()
        : this.parseIdent(this.options.allowReserved !== `never`));
  }),
  ($D.initFunction = function (arg1) {
    arg1.id = null;
    this.options.ecmaVersion >= 6 && (arg1.generator = arg1.expression = false);
    this.options.ecmaVersion >= 8 && (arg1.async = false);
  }),
  ($D.parseMethod = function (arg1, arg2, arg3) {
    var result = this.startNode(),
      yieldPos = this.yieldPos,
      awaitPos = this.awaitPos,
      awaitIdentPos = this.awaitIdentPos;
    this.initFunction(result);
    this.options.ecmaVersion >= 6 && (result.generator = arg1);
    this.options.ecmaVersion >= 8 && (result.async = !!arg2);
    this.yieldPos = 0;
    this.awaitPos = 0;
    this.awaitIdentPos = 0;
    this.enterScope(_Ot(arg2, result.generator) | ID | (arg3 ? hOt : 0));
    this.expect(Y.parenL);
    result.params = this.parseBindingList(Y.parenR, false, this.options.ecmaVersion >= 8);
    this.checkYieldAwaitInDefaultParams();
    this.parseFunctionBody(result, false, true, false);
    this.yieldPos = yieldPos;
    this.awaitPos = awaitPos;
    this.awaitIdentPos = awaitIdentPos;
    return this.finishNode(result, `FunctionExpression`);
  }),
  ($D.parseArrowExpression = function (arg1, arg2, arg3, arg4) {
    var yieldPos = this.yieldPos,
      awaitPos = this.awaitPos,
      awaitIdentPos = this.awaitIdentPos;
    this.enterScope(_Ot(arg3, false) | pOt);
    this.initFunction(arg1);
    this.options.ecmaVersion >= 8 && (arg1.async = !!arg3);
    this.yieldPos = 0;
    this.awaitPos = 0;
    this.awaitIdentPos = 0;
    arg1.params = this.toAssignableList(arg2, true);
    this.parseFunctionBody(arg1, true, false, arg4);
    this.yieldPos = yieldPos;
    this.awaitPos = awaitPos;
    this.awaitIdentPos = awaitIdentPos;
    return this.finishNode(arg1, `ArrowFunctionExpression`);
  }),
  ($D.parseFunctionBody = function (arg1, arg2, arg3, arg4) {
    var value = arg2 && this.type !== Y.braceL,
      strict = this.strict,
      value2 = false;
    if (value)
      ((arg1.body = this.parseMaybeAssign(arg4)),
        (arg1.expression = true),
        this.checkParams(arg1, false));
    else {
      var value3 = this.options.ecmaVersion >= 7 && !this.isSimpleParamList(arg1.params);
      (!strict || value3) &&
        ((value2 = this.strictDirective(this.end)),
        value2 &&
          value3 &&
          this.raiseRecoverable(
            arg1.start,
            `Illegal 'use strict' directive in function with non-simple parameter list`,
          ));
      var labels = this.labels;
      this.labels = [];
      value2 && (this.strict = true);
      this.checkParams(
        arg1,
        !strict && !value2 && !arg2 && !arg3 && this.isSimpleParamList(arg1.params),
      );
      this.strict && arg1.id && this.checkLValSimple(arg1.id, xOt);
      arg1.body = this.parseBlock(false, void 0, value2 && !strict);
      arg1.expression = false;
      this.adaptDirectivePrologue(arg1.body.body);
      this.labels = labels;
    }
    this.exitScope();
  }),
  ($D.isSimpleParamList = function (arg1) {
    for (var number = 0, value = arg1; number < value.length; number += 1)
      if (value[number].type !== `Identifier`) return false;
    return true;
  }),
  ($D.checkParams = function (arg1, arg2) {
    for (
      var result = Object.create(null), number = 0, params = arg1.params;
      number < params.length;
      number += 1
    ) {
      var value = params[number];
      this.checkLValInnerPattern(value, vOt, arg2 ? null : result);
    }
  }),
  ($D.parseExprList = function (arg1, arg2, arg3, arg4) {
    for (var items = [], value = true; !this.eat(arg1); ) {
      if (value) value = false;
      else if ((this.expect(Y.comma), arg2 && this.afterTrailingComma(arg1))) break;
      var value2 = void 0;
      arg3 && this.type === Y.comma
        ? (value2 = null)
        : this.type === Y.ellipsis
          ? ((value2 = this.parseSpread(arg4)),
            arg4 && this.type === Y.comma && arg4.trailingComma < 0 && (arg4.trailingComma = this.start))
          : (value2 = this.parseMaybeAssign(false, arg4));
      items.push(value2);
    }
    return items;
  }),
  ($D.checkUnreserved = function (arg1) {
    var start = arg1.start,
      end = arg1.end,
      name = arg1.name;
    this.inGenerator &&
      name === `yield` &&
      this.raiseRecoverable(start, `Cannot use 'yield' as identifier inside a generator`);
    this.inAsync &&
      name === `await` &&
      this.raiseRecoverable(start, `Cannot use 'await' as identifier inside an async function`);
    !(this.currentThisScope().flags & zD) &&
      name === `arguments` &&
      this.raiseRecoverable(start, `Cannot use 'arguments' in class field initializer`);
    this.inClassStaticBlock &&
      (name === `arguments` || name === `await`) &&
      this.raise(start, `Cannot use ` + name + ` in class static initialization block`);
    this.keywords.test(name) && this.raise(start, `Unexpected keyword '` + name + `'`);
    (this.options.ecmaVersion < 6 && this.input.slice(start, end).indexOf(`\\`) !== -1) ||
      ((this.strict ? this.reservedWordsStrict : this.reservedWords).test(name) &&
        (!this.inAsync &&
          name === `await` &&
          this.raiseRecoverable(start, `Cannot use keyword 'await' outside an async function`),
        this.raiseRecoverable(start, `The keyword '` + name + `' is reserved`)));
  }),
  ($D.parseIdent = function (arg1) {
    var result = this.parseIdentNode();
    this.next(!!arg1);
    this.finishNode(result, `Identifier`);
    arg1 ||
      (this.checkUnreserved(result),
      result.name === `await` && !this.awaitIdentPos && (this.awaitIdentPos = result.start));
    return result;
  }),
  ($D.parseIdentNode = function () {
    var result = this.startNode();
    this.type === Y.name
      ? (result.name = this.value)
      : this.type.keyword
        ? ((result.name = this.type.keyword),
          (result.name !== `class` && result.name !== `function`) ||
            (this.lastTokEnd === this.lastTokStart + 1 &&
              this.input.charCodeAt(this.lastTokStart) === 46) ||
            this.context.pop(),
          (this.type = Y.name))
        : this.unexpected();
    return result;
  }),
  ($D.parsePrivateIdent = function () {
    var result = this.startNode();
    this.type === Y.privateId ? (result.name = this.value) : this.unexpected();
    this.next();
    this.finishNode(result, `PrivateIdentifier`);
    this.options.checkPrivateFields &&
      (this.privateNameStack.length === 0
        ? this.raise(
            result.start,
            `Private field '#` + result.name + `' must be declared in an enclosing class`,
          )
        : this.privateNameStack[this.privateNameStack.length - 1].used.push(result));
    return result;
  }),
  ($D.parseYield = function (arg1) {
    this.yieldPos ||= this.start;
    var result = this.startNode();
    this.next();
    this.type === Y.semi || this.canInsertSemicolon() || (this.type !== Y.star && !this.type.startsExpr)
      ? ((result.delegate = false), (result.argument = null))
      : ((result.delegate = this.eat(Y.star)), (result.argument = this.parseMaybeAssign(arg1)));
    return this.finishNode(result, `YieldExpression`);
  }),
  ($D.parseAwait = function (arg1) {
    this.awaitPos ||= this.start;
    var result = this.startNode();
    this.next();
    result.argument = this.parseMaybeUnary(null, true, false, arg1);
    return this.finishNode(result, `AwaitExpression`);
  }));
var eO = HD.prototype;
((eO.raise = function (arg1, arg2) {
  var result = oOt(this.input, arg1);
  arg2 += ` (` + result.line + `:` + result.column + `)`;
  this.sourceFile && (arg2 += ` in ` + this.sourceFile);
  var result2 = SyntaxError(arg2);
  throw ((result2.pos = arg1), (result2.loc = result), (result2.raisedAt = this.pos), result2);
}),
  (eO.raiseRecoverable = eO.raise),
  (eO.curPosition = function () {
    if (this.options.locations) return new MD(this.curLine, this.pos - this.lineStart);
  }));
var tO = HD.prototype;
var MOt = function (arg1) {
  this.flags = arg1;
  this.var = [];
  this.lexical = [];
  this.functions = [];
};
((tO.enterScope = function (arg1) {
  this.scopeStack.push(new MOt(arg1));
}),
  (tO.exitScope = function () {
    this.scopeStack.pop();
  }),
  (tO.treatFunctionsAsVarInScope = function (arg1) {
    return arg1.flags & FD || (!this.inModule && arg1.flags & PD);
  }),
  (tO.declareName = function (arg1, arg2, arg3) {
    var value = false;
    if (arg2 === VD) {
      var result = this.currentScope();
      value =
        result.lexical.indexOf(arg1) > -1 ||
        result.functions.indexOf(arg1) > -1 ||
        result.var.indexOf(arg1) > -1;
      result.lexical.push(arg1);
      this.inModule && result.flags & PD && delete this.undefinedExports[arg1];
    } else if (arg2 === bOt) this.currentScope().lexical.push(arg1);
    else if (arg2 === yOt) {
      var result2 = this.currentScope();
      value = this.treatFunctionsAsVar
        ? result2.lexical.indexOf(arg1) > -1
        : result2.lexical.indexOf(arg1) > -1 || result2.var.indexOf(arg1) > -1;
      result2.functions.push(arg1);
    } else
      for (var value2 = this.scopeStack.length - 1; value2 >= 0; --value2) {
        var value3 = this.scopeStack[value2];
        if (
          (value3.lexical.indexOf(arg1) > -1 && !(value3.flags & mOt && value3.lexical[0] === arg1)) ||
          (!this.treatFunctionsAsVarInScope(value3) && value3.functions.indexOf(arg1) > -1)
        ) {
          value = true;
          break;
        }
        if (
          (value3.var.push(arg1),
          this.inModule && value3.flags & PD && delete this.undefinedExports[arg1],
          value3.flags & zD)
        )
          break;
      }
    value && this.raiseRecoverable(arg3, `Identifier '` + arg1 + `' has already been declared`);
  }),
  (tO.checkLocalExport = function (arg1) {
    this.scopeStack[0].lexical.indexOf(arg1.name) === -1 &&
      this.scopeStack[0].var.indexOf(arg1.name) === -1 &&
      (this.undefinedExports[arg1.name] = arg1);
  }),
  (tO.currentScope = function () {
    return this.scopeStack[this.scopeStack.length - 1];
  }),
  (tO.currentVarScope = function () {
    for (var value = this.scopeStack.length - 1; ; value--) {
      var value2 = this.scopeStack[value];
      if (value2.flags & (zD | RD | LD)) return value2;
    }
  }),
  (tO.currentThisScope = function () {
    for (var value = this.scopeStack.length - 1; ; value--) {
      var value2 = this.scopeStack[value];
      if (value2.flags & (zD | RD | LD) && !(value2.flags & pOt)) return value2;
    }
  }));
var nO = function (arg1, arg2, arg3) {
  this.type = ``;
  this.start = arg2;
  this.end = 0;
  arg1.options.locations && (this.loc = new ND(arg1, arg3));
  arg1.options.directSourceFile && (this.sourceFile = arg1.options.directSourceFile);
  arg1.options.ranges && (this.range = [arg2, 0]);
};
var rO = HD.prototype;
((rO.startNode = function () {
  return new nO(this, this.start, this.startLoc);
}),
  (rO.startNodeAt = function (arg1, arg2) {
    return new nO(this, arg1, arg2);
  }));
function NOt(arg1, arg2, arg3, arg4) {
  arg1.type = arg2;
  arg1.end = arg3;
  this.options.locations && (arg1.loc.end = arg4);
  this.options.ranges && (arg1.range[1] = arg3);
  return arg1;
}

((rO.finishNode = function (arg1, arg2) {
  return NOt.call(this, arg1, arg2, this.lastTokEnd, this.lastTokEndLoc);
}),
  (rO.finishNodeAt = function (arg1, arg2, arg3, arg4) {
    return NOt.call(this, arg1, arg2, arg3, arg4);
  }),
  (rO.copyNode = function (arg1) {
    var value = new nO(this, arg1.start, this.startLoc);
    for (var value2 in arg1) value[value2] = arg1[value2];
    return value;
  }));
var POt = `Berf Beria_Erfe Gara Garay Gukh Gurung_Khema Hrkt Katakana_Or_Hiragana Kawi Kirat_Rai Krai Nag_Mundari Nagm Ol_Onal Onao Sidetic Sidt Sunu Sunuwar Tai_Yo Tayo Todhri Todr Tolong_Siki Tols Tulu_Tigalari Tutg Unknown Zzzz`;
var FOt = `ASCII ASCII_Hex_Digit AHex Alphabetic Alpha Any Assigned Bidi_Control Bidi_C Bidi_Mirrored Bidi_M Case_Ignorable CI Cased Changes_When_Casefolded CWCF Changes_When_Casemapped CWCM Changes_When_Lowercased CWL Changes_When_NFKC_Casefolded CWKCF Changes_When_Titlecased CWT Changes_When_Uppercased CWU Dash Default_Ignorable_Code_Point DI Deprecated Dep Diacritic Dia Emoji Emoji_Component Emoji_Modifier Emoji_Modifier_Base Emoji_Presentation Extender Ext Grapheme_Base Gr_Base Grapheme_Extend Gr_Ext Hex_Digit Hex IDS_Binary_Operator IDSB IDS_Trinary_Operator IDST ID_Continue IDC ID_Start IDS Ideographic Ideo Join_Control Join_C Logical_Order_Exception LOE Lowercase Lower Math Noncharacter_Code_Point NChar Pattern_Syntax Pat_Syn Pattern_White_Space Pat_WS Quotation_Mark QMark Radical Regional_Indicator RI Sentence_Terminal STerm Soft_Dotted SD Terminal_Punctuation Term Unified_Ideograph UIdeo Uppercase Upper Variation_Selector VS White_Space space XID_Continue XIDC XID_Start XIDS`;
var IOt = FOt + ` Extended_Pictographic`;
var LOt = IOt;
var ROt = LOt + ` EBase EComp EMod EPres ExtPict`;
var zOt = ROt;
var BOt = {
  9: FOt,
  10: IOt,
  11: LOt,
  12: ROt,
  13: zOt,
  14: zOt,
};
var VOt = {
  9: ``,
  10: ``,
  11: ``,
  12: ``,
  13: ``,
  14: `Basic_Emoji Emoji_Keycap_Sequence RGI_Emoji_Modifier_Sequence RGI_Emoji_Flag_Sequence RGI_Emoji_Tag_Sequence RGI_Emoji_ZWJ_Sequence RGI_Emoji`,
};
var HOt = `Cased_Letter LC Close_Punctuation Pe Connector_Punctuation Pc Control Cc cntrl Currency_Symbol Sc Dash_Punctuation Pd Decimal_Number Nd digit Enclosing_Mark Me Final_Punctuation Pf Format Cf Initial_Punctuation Pi Letter L Letter_Number Nl Line_Separator Zl Lowercase_Letter Ll Mark M Combining_Mark Math_Symbol Sm Modifier_Letter Lm Modifier_Symbol Sk Nonspacing_Mark Mn Number N Open_Punctuation Ps Other C Other_Letter Lo Other_Number No Other_Punctuation Po Other_Symbol So Paragraph_Separator Zp Private_Use Co Punctuation P punct Separator Z Space_Separator Zs Spacing_Mark Mc Surrogate Cs Symbol S Titlecase_Letter Lt Unassigned Cn Uppercase_Letter Lu`;
var UOt = `Adlam Adlm Ahom Anatolian_Hieroglyphs Hluw Arabic Arab Armenian Armn Avestan Avst Balinese Bali Bamum Bamu Bassa_Vah Bass Batak Batk Bengali Beng Bhaiksuki Bhks Bopomofo Bopo Brahmi Brah Braille Brai Buginese Bugi Buhid Buhd Canadian_Aboriginal Cans Carian Cari Caucasian_Albanian Aghb Chakma Cakm Cham Cham Cherokee Cher Common Zyyy Coptic Copt Qaac Cuneiform Xsux Cypriot Cprt Cyrillic Cyrl Deseret Dsrt Devanagari Deva Duployan Dupl Egyptian_Hieroglyphs Egyp Elbasan Elba Ethiopic Ethi Georgian Geor Glagolitic Glag Gothic Goth Grantha Gran Greek Grek Gujarati Gujr Gurmukhi Guru Han Hani Hangul Hang Hanunoo Hano Hatran Hatr Hebrew Hebr Hiragana Hira Imperial_Aramaic Armi Inherited Zinh Qaai Inscriptional_Pahlavi Phli Inscriptional_Parthian Prti Javanese Java Kaithi Kthi Kannada Knda Katakana Kana Kayah_Li Kali Kharoshthi Khar Khmer Khmr Khojki Khoj Khudawadi Sind Lao Laoo Latin Latn Lepcha Lepc Limbu Limb Linear_A Lina Linear_B Linb Lisu Lisu Lycian Lyci Lydian Lydi Mahajani Mahj Malayalam Mlym Mandaic Mand Manichaean Mani Marchen Marc Masaram_Gondi Gonm Meetei_Mayek Mtei Mende_Kikakui Mend Meroitic_Cursive Merc Meroitic_Hieroglyphs Mero Miao Plrd Modi Mongolian Mong Mro Mroo Multani Mult Myanmar Mymr Nabataean Nbat New_Tai_Lue Talu Newa Newa Nko Nkoo Nushu Nshu Ogham Ogam Ol_Chiki Olck Old_Hungarian Hung Old_Italic Ital Old_North_Arabian Narb Old_Permic Perm Old_Persian Xpeo Old_South_Arabian Sarb Old_Turkic Orkh Oriya Orya Osage Osge Osmanya Osma Pahawh_Hmong Hmng Palmyrene Palm Pau_Cin_Hau Pauc Phags_Pa Phag Phoenician Phnx Psalter_Pahlavi Phlp Rejang Rjng Runic Runr Samaritan Samr Saurashtra Saur Sharada Shrd Shavian Shaw Siddham Sidd SignWriting Sgnw Sinhala Sinh Sora_Sompeng Sora Soyombo Soyo Sundanese Sund Syloti_Nagri Sylo Syriac Syrc Tagalog Tglg Tagbanwa Tagb Tai_Le Tale Tai_Tham Lana Tai_Viet Tavt Takri Takr Tamil Taml Tangut Tang Telugu Telu Thaana Thaa Thai Thai Tibetan Tibt Tifinagh Tfng Tirhuta Tirh Ugaritic Ugar Vai Vaii Warang_Citi Wara Yi Yiii Zanabazar_Square Zanb`;
var WOt =
  UOt +
  ` Dogra Dogr Gunjala_Gondi Gong Hanifi_Rohingya Rohg Makasar Maka Medefaidrin Medf Old_Sogdian Sogo Sogdian Sogd`;
var GOt = WOt + ` Elymaic Elym Nandinagari Nand Nyiakeng_Puachue_Hmong Hmnp Wancho Wcho`;
var KOt = GOt + ` Chorasmian Chrs Diak Dives_Akuru Khitan_Small_Script Kits Yezi Yezidi`;
var qOt = KOt + ` Cypro_Minoan Cpmn Old_Uyghur Ougr Tangsa Tnsa Toto Vithkuqi Vith`;
var JOt = {
  9: UOt,
  10: WOt,
  11: GOt,
  12: KOt,
  13: qOt,
  14: qOt + ` ` + POt,
};
var YOt = {};
function XOt(arg1) {
  var value = (YOt[arg1] = {
    binary: AD(BOt[arg1] + ` ` + HOt),
    binaryOfStrings: AD(VOt[arg1]),
    nonBinary: {
      General_Category: AD(HOt),
      Script: AD(JOt[arg1]),
    },
  });
  value.nonBinary.Script_Extensions = value.nonBinary.Script;
  value.nonBinary.gc = value.nonBinary.General_Category;
  value.nonBinary.sc = value.nonBinary.Script;
  value.nonBinary.scx = value.nonBinary.Script_Extensions;
}

for (var ZOt = 0, QOt = [9, 10, 11, 12, 13, 14]; ZOt < QOt.length; ZOt += 1) XOt(QOt[ZOt]);
var iO = HD.prototype;
var aO = function (arg1, arg2) {
  this.parent = arg1;
  this.base = arg2 || this;
};
((aO.prototype.separatedFrom = function (arg1) {
  for (var value = this; value; value = value.parent)
    for (var value2 = arg1; value2; value2 = value2.parent)
      if (value.base === value2.base && value !== value2) return true;
  return false;
}),
  (aO.prototype.sibling = function () {
    return new aO(this.parent, this.base);
  }));
var oO = function (arg1) {
  this.parser = arg1;
  this.validFlags =
    `gim` +
    (arg1.options.ecmaVersion >= 6 ? `uy` : ``) +
    (arg1.options.ecmaVersion >= 9 ? `s` : ``) +
    (arg1.options.ecmaVersion >= 13 ? `d` : ``) +
    (arg1.options.ecmaVersion >= 15 ? `v` : ``);
  this.unicodeProperties = YOt[arg1.options.ecmaVersion >= 14 ? 14 : arg1.options.ecmaVersion];
  this.source = ``;
  this.flags = ``;
  this.start = 0;
  this.switchU = false;
  this.switchV = false;
  this.switchN = false;
  this.pos = 0;
  this.lastIntValue = 0;
  this.lastStringValue = ``;
  this.lastAssertionIsQuantifiable = false;
  this.numCapturingParens = 0;
  this.maxBackReference = 0;
  this.groupNames = Object.create(null);
  this.backReferenceNames = [];
  this.branchID = null;
};
((oO.prototype.reset = function (arg1, arg2, arg3) {
  var value = arg3.indexOf(`v`) !== -1,
    value2 = arg3.indexOf(`u`) !== -1;
  this.start = arg1 | 0;
  this.source = arg2 + ``;
  this.flags = arg3;
  value && this.parser.options.ecmaVersion >= 15
    ? ((this.switchU = true), (this.switchV = true), (this.switchN = true))
    : ((this.switchU = value2 && this.parser.options.ecmaVersion >= 6),
      (this.switchV = false),
      (this.switchN = value2 && this.parser.options.ecmaVersion >= 9));
}),
  (oO.prototype.raise = function (arg1) {
    this.parser.raiseRecoverable(
      this.start,
      `Invalid regular expression: /` + this.source + `/: ` + arg1,
    );
  }),
  (oO.prototype.at = function (arg1, arg2) {
    arg2 === void 0 && (arg2 = false);
    var source = this.source,
      value = source.length;
    if (arg1 >= value) return -1;
    var result = source.charCodeAt(arg1);
    if (!(arg2 || this.switchU) || result <= 55295 || result >= 57344 || arg1 + 1 >= value)
      return result;
    var result2 = source.charCodeAt(arg1 + 1);
    return result2 >= 56320 && result2 <= 57343 ? (result << 10) + result2 - 56613888 : result;
  }),
  (oO.prototype.nextIndex = function (arg1, arg2) {
    arg2 === void 0 && (arg2 = false);
    var source = this.source,
      value = source.length;
    if (arg1 >= value) return value;
    var result = source.charCodeAt(arg1),
      value2;
    return !(arg2 || this.switchU) ||
      result <= 55295 ||
      result >= 57344 ||
      arg1 + 1 >= value ||
      (value2 = source.charCodeAt(arg1 + 1)) < 56320 ||
      value2 > 57343
      ? arg1 + 1
      : arg1 + 2;
  }),
  (oO.prototype.current = function (arg1) {
    arg1 === void 0 && (arg1 = false);
    return this.at(this.pos, arg1);
  }),
  (oO.prototype.lookahead = function (arg1) {
    arg1 === void 0 && (arg1 = false);
    return this.at(this.nextIndex(this.pos, arg1), arg1);
  }),
  (oO.prototype.advance = function (arg1) {
    arg1 === void 0 && (arg1 = false);
    this.pos = this.nextIndex(this.pos, arg1);
  }),
  (oO.prototype.eat = function (arg1, arg2) {
    arg2 === void 0 && (arg2 = false);
    return this.current(arg2) === arg1 && (this.advance(arg2), true);
  }),
  (oO.prototype.eatChars = function (arg1, arg2) {
    arg2 === void 0 && (arg2 = false);
    for (var pos = this.pos, number = 0, value = arg1; number < value.length; number += 1) {
      var value2 = value[number],
        result = this.at(pos, arg2);
      if (result === -1 || result !== value2) return false;
      pos = this.nextIndex(pos, arg2);
    }
    this.pos = pos;
    return true;
  }),
  (iO.validateRegExpFlags = function (arg1) {
    for (
      var validFlags = arg1.validFlags, flags = arg1.flags, value = false, value2 = false, number = 0;
      number < flags.length;
      number++
    ) {
      var result = flags.charAt(number);
      validFlags.indexOf(result) === -1 && this.raise(arg1.start, `Invalid regular expression flag`);
      flags.indexOf(result, number + 1) > -1 &&
        this.raise(arg1.start, `Duplicate regular expression flag`);
      result === `u` && (value = true);
      result === `v` && (value2 = true);
    }
    this.options.ecmaVersion >= 15 &&
      value &&
      value2 &&
      this.raise(arg1.start, `Invalid regular expression flag`);
  }));
function $Ot(arg1) {
  for (var value in arg1) return true;
  return false;
}

((iO.validateRegExpPattern = function (arg1) {
  this.regexp_pattern(arg1);
  !arg1.switchN &&
    this.options.ecmaVersion >= 9 &&
    $Ot(arg1.groupNames) &&
    ((arg1.switchN = true), this.regexp_pattern(arg1));
}),
  (iO.regexp_pattern = function (arg1) {
    arg1.pos = 0;
    arg1.lastIntValue = 0;
    arg1.lastStringValue = ``;
    arg1.lastAssertionIsQuantifiable = false;
    arg1.numCapturingParens = 0;
    arg1.maxBackReference = 0;
    arg1.groupNames = Object.create(null);
    arg1.backReferenceNames.length = 0;
    arg1.branchID = null;
    this.regexp_disjunction(arg1);
    arg1.pos !== arg1.source.length &&
      (arg1.eat(41) && arg1.raise(`Unmatched ')'`),
      (arg1.eat(93) || arg1.eat(125)) && arg1.raise(`Lone quantifier brackets`));
    arg1.maxBackReference > arg1.numCapturingParens && arg1.raise(`Invalid escape`);
    for (
      var number = 0, backReferenceNames = arg1.backReferenceNames;
      number < backReferenceNames.length;
      number += 1
    ) {
      var value = backReferenceNames[number];
      arg1.groupNames[value] || arg1.raise(`Invalid named capture referenced`);
    }
  }),
  (iO.regexp_disjunction = function (arg1) {
    var value = this.options.ecmaVersion >= 16;
    for (
      value && (arg1.branchID = new aO(arg1.branchID, null)), this.regexp_alternative(arg1);
      arg1.eat(124);

    )
      (value && (arg1.branchID = arg1.branchID.sibling()), this.regexp_alternative(arg1));
    value && (arg1.branchID = arg1.branchID.parent);
    this.regexp_eatQuantifier(arg1, true) && arg1.raise(`Nothing to repeat`);
    arg1.eat(123) && arg1.raise(`Lone quantifier brackets`);
  }),
  (iO.regexp_alternative = function (arg1) {
    for (; arg1.pos < arg1.source.length && this.regexp_eatTerm(arg1); );
  }),
  (iO.regexp_eatTerm = function (arg1) {
    return this.regexp_eatAssertion(arg1)
      ? (arg1.lastAssertionIsQuantifiable &&
          this.regexp_eatQuantifier(arg1) &&
          arg1.switchU &&
          arg1.raise(`Invalid quantifier`),
        true)
      : (arg1.switchU ? this.regexp_eatAtom(arg1) : this.regexp_eatExtendedAtom(arg1))
        ? (this.regexp_eatQuantifier(arg1), true)
        : false;
  }),
  (iO.regexp_eatAssertion = function (arg1) {
    var pos = arg1.pos;
    if (((arg1.lastAssertionIsQuantifiable = false), arg1.eat(94) || arg1.eat(36))) return true;
    if (arg1.eat(92)) {
      if (arg1.eat(66) || arg1.eat(98)) return true;
      arg1.pos = pos;
    }
    if (arg1.eat(40) && arg1.eat(63)) {
      var value = false;
      if ((this.options.ecmaVersion >= 9 && (value = arg1.eat(60)), arg1.eat(61) || arg1.eat(33)))
        return (
          this.regexp_disjunction(arg1),
          arg1.eat(41) || arg1.raise(`Unterminated group`),
          (arg1.lastAssertionIsQuantifiable = !value),
          true
        );
    }
    arg1.pos = pos;
    return false;
  }),
  (iO.regexp_eatQuantifier = function (arg1, arg2) {
    arg2 === void 0 && (arg2 = false);
    return this.regexp_eatQuantifierPrefix(arg1, arg2) ? (arg1.eat(63), true) : false;
  }),
  (iO.regexp_eatQuantifierPrefix = function (arg1, arg2) {
    return arg1.eat(42) || arg1.eat(43) || arg1.eat(63) || this.regexp_eatBracedQuantifier(arg1, arg2);
  }),
  (iO.regexp_eatBracedQuantifier = function (arg1, arg2) {
    var pos = arg1.pos;
    if (arg1.eat(123)) {
      var number = 0,
        value = -1;
      if (
        this.regexp_eatDecimalDigits(arg1) &&
        ((number = arg1.lastIntValue),
        arg1.eat(44) && this.regexp_eatDecimalDigits(arg1) && (value = arg1.lastIntValue),
        arg1.eat(125))
      )
        return (
          value !== -1 && value < number && !arg2 && arg1.raise(`numbers out of order in {} quantifier`),
          true
        );
      arg1.switchU && !arg2 && arg1.raise(`Incomplete quantifier`);
      arg1.pos = pos;
    }
    return false;
  }),
  (iO.regexp_eatAtom = function (arg1) {
    return (
      this.regexp_eatPatternCharacters(arg1) ||
      arg1.eat(46) ||
      this.regexp_eatReverseSolidusAtomEscape(arg1) ||
      this.regexp_eatCharacterClass(arg1) ||
      this.regexp_eatUncapturingGroup(arg1) ||
      this.regexp_eatCapturingGroup(arg1)
    );
  }),
  (iO.regexp_eatReverseSolidusAtomEscape = function (arg1) {
    var pos = arg1.pos;
    if (arg1.eat(92)) {
      if (this.regexp_eatAtomEscape(arg1)) return true;
      arg1.pos = pos;
    }
    return false;
  }),
  (iO.regexp_eatUncapturingGroup = function (arg1) {
    var pos = arg1.pos;
    if (arg1.eat(40)) {
      if (arg1.eat(63)) {
        if (this.options.ecmaVersion >= 16) {
          var result = this.regexp_eatModifiers(arg1),
            result2 = arg1.eat(45);
          if (result || result2) {
            for (var number = 0; number < result.length; number++) {
              var result3 = result.charAt(number);
              result.indexOf(result3, number + 1) > -1 &&
                arg1.raise(`Duplicate regular expression modifiers`);
            }
            if (result2) {
              var result4 = this.regexp_eatModifiers(arg1);
              !result &&
                !result4 &&
                arg1.current() === 58 &&
                arg1.raise(`Invalid regular expression modifiers`);
              for (var number2 = 0; number2 < result4.length; number2++) {
                var result5 = result4.charAt(number2);
                (result4.indexOf(result5, number2 + 1) > -1 || result.indexOf(result5) > -1) &&
                  arg1.raise(`Duplicate regular expression modifiers`);
              }
            }
          }
        }
        if (arg1.eat(58)) {
          if ((this.regexp_disjunction(arg1), arg1.eat(41))) return true;
          arg1.raise(`Unterminated group`);
        }
      }
      arg1.pos = pos;
    }
    return false;
  }),
  (iO.regexp_eatCapturingGroup = function (arg1) {
    if (arg1.eat(40)) {
      if (
        (this.options.ecmaVersion >= 9
          ? this.regexp_groupSpecifier(arg1)
          : arg1.current() === 63 && arg1.raise(`Invalid group`),
        this.regexp_disjunction(arg1),
        arg1.eat(41))
      )
        return ((arg1.numCapturingParens += 1), true);
      arg1.raise(`Unterminated group`);
    }
    return false;
  }),
  (iO.regexp_eatModifiers = function (arg1) {
    for (var text = ``, number = 0; (number = arg1.current()) !== -1 && ekt(number); )
      ((text += jD(number)), arg1.advance());
    return text;
  }));
function ekt(arg1) {
  return arg1 === 105 || arg1 === 109 || arg1 === 115;
}

((iO.regexp_eatExtendedAtom = function (arg1) {
  return (
    arg1.eat(46) ||
    this.regexp_eatReverseSolidusAtomEscape(arg1) ||
    this.regexp_eatCharacterClass(arg1) ||
    this.regexp_eatUncapturingGroup(arg1) ||
    this.regexp_eatCapturingGroup(arg1) ||
    this.regexp_eatInvalidBracedQuantifier(arg1) ||
    this.regexp_eatExtendedPatternCharacter(arg1)
  );
}),
  (iO.regexp_eatInvalidBracedQuantifier = function (arg1) {
    this.regexp_eatBracedQuantifier(arg1, true) && arg1.raise(`Nothing to repeat`);
    return false;
  }),
  (iO.regexp_eatSyntaxCharacter = function (arg1) {
    var result = arg1.current();
    return tkt(result) ? ((arg1.lastIntValue = result), arg1.advance(), true) : false;
  }));
function tkt(arg1) {
  return (
    arg1 === 36 ||
    (arg1 >= 40 && arg1 <= 43) ||
    arg1 === 46 ||
    arg1 === 63 ||
    (arg1 >= 91 && arg1 <= 94) ||
    (arg1 >= 123 && arg1 <= 125)
  );
}

((iO.regexp_eatPatternCharacters = function (arg1) {
  for (var pos = arg1.pos, number = 0; (number = arg1.current()) !== -1 && !tkt(number); )
    arg1.advance();
  return arg1.pos !== pos;
}),
  (iO.regexp_eatExtendedPatternCharacter = function (arg1) {
    var result = arg1.current();
    return (
      result !== -1 &&
      result !== 36 &&
      !(result >= 40 && result <= 43) &&
      result !== 46 &&
      result !== 63 &&
      result !== 91 &&
      result !== 94 &&
      result !== 124 &&
      (arg1.advance(), true)
    );
  }),
  (iO.regexp_groupSpecifier = function (arg1) {
    if (arg1.eat(63)) {
      this.regexp_eatGroupName(arg1) || arg1.raise(`Invalid group`);
      var value = this.options.ecmaVersion >= 16,
        value2 = arg1.groupNames[arg1.lastStringValue];
      if (value2) {
        if (value)
          for (var number = 0, value3 = value2; number < value3.length; number += 1)
            value3[number].separatedFrom(arg1.branchID) || arg1.raise(`Duplicate capture group name`);
        else arg1.raise(`Duplicate capture group name`);
      }
      value
        ? (value2 || (arg1.groupNames[arg1.lastStringValue] = [])).push(arg1.branchID)
        : (arg1.groupNames[arg1.lastStringValue] = true);
    }
  }),
  (iO.regexp_eatGroupName = function (arg1) {
    if (((arg1.lastStringValue = ``), arg1.eat(60))) {
      if (this.regexp_eatRegExpIdentifierName(arg1) && arg1.eat(62)) return true;
      arg1.raise(`Invalid capture group name`);
    }
    return false;
  }),
  (iO.regexp_eatRegExpIdentifierName = function (arg1) {
    if (((arg1.lastStringValue = ``), this.regexp_eatRegExpIdentifierStart(arg1))) {
      for (arg1.lastStringValue += jD(arg1.lastIntValue); this.regexp_eatRegExpIdentifierPart(arg1); )
        arg1.lastStringValue += jD(arg1.lastIntValue);
      return true;
    }
    return false;
  }),
  (iO.regexp_eatRegExpIdentifierStart = function (arg1) {
    var pos = arg1.pos,
      value = this.options.ecmaVersion >= 11,
      result = arg1.current(value);
    arg1.advance(value);
    result === 92 &&
      this.regexp_eatRegExpUnicodeEscapeSequence(arg1, value) &&
      (result = arg1.lastIntValue);
    return nkt(result) ? ((arg1.lastIntValue = result), true) : ((arg1.pos = pos), false);
  }));
function nkt(arg1) {
  return yD(arg1, true) || arg1 === 36 || arg1 === 95;
}

iO.regexp_eatRegExpIdentifierPart = function (arg1) {
  var pos = arg1.pos,
    value = this.options.ecmaVersion >= 11,
    result = arg1.current(value);
  arg1.advance(value);
  result === 92 &&
    this.regexp_eatRegExpUnicodeEscapeSequence(arg1, value) &&
    (result = arg1.lastIntValue);
  return rkt(result) ? ((arg1.lastIntValue = result), true) : ((arg1.pos = pos), false);
};
function rkt(arg1) {
  return bD(arg1, true) || arg1 === 36 || arg1 === 95 || arg1 === 8204 || arg1 === 8205;
}

((iO.regexp_eatAtomEscape = function (arg1) {
  return this.regexp_eatBackReference(arg1) ||
    this.regexp_eatCharacterClassEscape(arg1) ||
    this.regexp_eatCharacterEscape(arg1) ||
    (arg1.switchN && this.regexp_eatKGroupName(arg1))
    ? true
    : (arg1.switchU &&
        (arg1.current() === 99 && arg1.raise(`Invalid unicode escape`), arg1.raise(`Invalid escape`)),
      false);
}),
  (iO.regexp_eatBackReference = function (arg1) {
    var pos = arg1.pos;
    if (this.regexp_eatDecimalEscape(arg1)) {
      var lastIntValue = arg1.lastIntValue;
      if (arg1.switchU)
        return (lastIntValue > arg1.maxBackReference && (arg1.maxBackReference = lastIntValue), true);
      if (lastIntValue <= arg1.numCapturingParens) return true;
      arg1.pos = pos;
    }
    return false;
  }),
  (iO.regexp_eatKGroupName = function (arg1) {
    if (arg1.eat(107)) {
      if (this.regexp_eatGroupName(arg1))
        return (arg1.backReferenceNames.push(arg1.lastStringValue), true);
      arg1.raise(`Invalid named reference`);
    }
    return false;
  }),
  (iO.regexp_eatCharacterEscape = function (arg1) {
    return (
      this.regexp_eatControlEscape(arg1) ||
      this.regexp_eatCControlLetter(arg1) ||
      this.regexp_eatZero(arg1) ||
      this.regexp_eatHexEscapeSequence(arg1) ||
      this.regexp_eatRegExpUnicodeEscapeSequence(arg1, false) ||
      (!arg1.switchU && this.regexp_eatLegacyOctalEscapeSequence(arg1)) ||
      this.regexp_eatIdentityEscape(arg1)
    );
  }),
  (iO.regexp_eatCControlLetter = function (arg1) {
    var pos = arg1.pos;
    if (arg1.eat(99)) {
      if (this.regexp_eatControlLetter(arg1)) return true;
      arg1.pos = pos;
    }
    return false;
  }),
  (iO.regexp_eatZero = function (arg1) {
    return (
      arg1.current() === 48 && !lO(arg1.lookahead()) && ((arg1.lastIntValue = 0), arg1.advance(), true)
    );
  }),
  (iO.regexp_eatControlEscape = function (arg1) {
    var result = arg1.current();
    return result === 116
      ? ((arg1.lastIntValue = 9), arg1.advance(), true)
      : result === 110
        ? ((arg1.lastIntValue = 10), arg1.advance(), true)
        : result === 118
          ? ((arg1.lastIntValue = 11), arg1.advance(), true)
          : result === 102
            ? ((arg1.lastIntValue = 12), arg1.advance(), true)
            : result === 114 && ((arg1.lastIntValue = 13), arg1.advance(), true);
  }),
  (iO.regexp_eatControlLetter = function (arg1) {
    var result = arg1.current();
    return ikt(result) ? ((arg1.lastIntValue = result % 32), arg1.advance(), true) : false;
  }));
function ikt(arg1) {
  return (arg1 >= 65 && arg1 <= 90) || (arg1 >= 97 && arg1 <= 122);
}

iO.regexp_eatRegExpUnicodeEscapeSequence = function (arg1, arg2) {
  arg2 === void 0 && (arg2 = false);
  var pos = arg1.pos,
    value = arg2 || arg1.switchU;
  if (arg1.eat(117)) {
    if (this.regexp_eatFixedHexDigits(arg1, 4)) {
      var lastIntValue = arg1.lastIntValue;
      if (value && lastIntValue >= 55296 && lastIntValue <= 56319) {
        var pos2 = arg1.pos;
        if (arg1.eat(92) && arg1.eat(117) && this.regexp_eatFixedHexDigits(arg1, 4)) {
          var lastIntValue2 = arg1.lastIntValue;
          if (lastIntValue2 >= 56320 && lastIntValue2 <= 57343)
            return (
              (arg1.lastIntValue = (lastIntValue - 55296) * 1024 + (lastIntValue2 - 56320) + 65536),
              true
            );
        }
        arg1.pos = pos2;
        arg1.lastIntValue = lastIntValue;
      }
      return true;
    }
    if (
      value &&
      arg1.eat(123) &&
      this.regexp_eatHexDigits(arg1) &&
      arg1.eat(125) &&
      akt(arg1.lastIntValue)
    )
      return true;
    value && arg1.raise(`Invalid unicode escape`);
    arg1.pos = pos;
  }
  return false;
};
function akt(arg1) {
  return arg1 >= 0 && arg1 <= 1114111;
}

((iO.regexp_eatIdentityEscape = function (arg1) {
  if (arg1.switchU)
    return this.regexp_eatSyntaxCharacter(arg1)
      ? true
      : arg1.eat(47)
        ? ((arg1.lastIntValue = 47), true)
        : false;
  var result = arg1.current();
  return (
    result !== 99 &&
    (!arg1.switchN || result !== 107) &&
    ((arg1.lastIntValue = result), arg1.advance(), true)
  );
}),
  (iO.regexp_eatDecimalEscape = function (arg1) {
    arg1.lastIntValue = 0;
    var result = arg1.current();
    if (result >= 49 && result <= 57) {
      do ((arg1.lastIntValue = 10 * arg1.lastIntValue + (result - 48)), arg1.advance());
      while ((result = arg1.current()) >= 48 && result <= 57);
      return true;
    }
    return false;
  }));
var okt = 0;
var sO = 1;
var cO = 2;
iO.regexp_eatCharacterClassEscape = function (arg1) {
  var result = arg1.current();
  if (skt(result)) return ((arg1.lastIntValue = -1), arg1.advance(), sO);
  var value = false;
  if (arg1.switchU && this.options.ecmaVersion >= 9 && ((value = result === 80) || result === 112)) {
    arg1.lastIntValue = -1;
    arg1.advance();
    var value2;
    if (arg1.eat(123) && (value2 = this.regexp_eatUnicodePropertyValueExpression(arg1)) && arg1.eat(125))
      return (value && value2 === cO && arg1.raise(`Invalid property name`), value2);
    arg1.raise(`Invalid property name`);
  }
  return okt;
};
function skt(arg1) {
  return arg1 === 100 || arg1 === 68 || arg1 === 115 || arg1 === 83 || arg1 === 119 || arg1 === 87;
}

((iO.regexp_eatUnicodePropertyValueExpression = function (arg1) {
  var pos = arg1.pos;
  if (this.regexp_eatUnicodePropertyName(arg1) && arg1.eat(61)) {
    var lastStringValue = arg1.lastStringValue;
    if (this.regexp_eatUnicodePropertyValue(arg1)) {
      var lastStringValue2 = arg1.lastStringValue;
      this.regexp_validateUnicodePropertyNameAndValue(arg1, lastStringValue, lastStringValue2);
      return sO;
    }
  }
  if (((arg1.pos = pos), this.regexp_eatLoneUnicodePropertyNameOrValue(arg1))) {
    var lastStringValue3 = arg1.lastStringValue;
    return this.regexp_validateUnicodePropertyNameOrValue(arg1, lastStringValue3);
  }
  return okt;
}),
  (iO.regexp_validateUnicodePropertyNameAndValue = function (arg1, arg2, arg3) {
    kD(arg1.unicodeProperties.nonBinary, arg2) || arg1.raise(`Invalid property name`);
    arg1.unicodeProperties.nonBinary[arg2].test(arg3) || arg1.raise(`Invalid property value`);
  }),
  (iO.regexp_validateUnicodePropertyNameOrValue = function (arg1, arg2) {
    if (arg1.unicodeProperties.binary.test(arg2)) return sO;
    if (arg1.switchV && arg1.unicodeProperties.binaryOfStrings.test(arg2)) return cO;
    arg1.raise(`Invalid property name`);
  }),
  (iO.regexp_eatUnicodePropertyName = function (arg1) {
    var number = 0;
    for (arg1.lastStringValue = ``; ckt((number = arg1.current())); )
      ((arg1.lastStringValue += jD(number)), arg1.advance());
    return arg1.lastStringValue !== ``;
  }));
function ckt(arg1) {
  return ikt(arg1) || arg1 === 95;
}

iO.regexp_eatUnicodePropertyValue = function (arg1) {
  var number = 0;
  for (arg1.lastStringValue = ``; lkt((number = arg1.current())); )
    ((arg1.lastStringValue += jD(number)), arg1.advance());
  return arg1.lastStringValue !== ``;
};
function lkt(arg1) {
  return ckt(arg1) || lO(arg1);
}

((iO.regexp_eatLoneUnicodePropertyNameOrValue = function (arg1) {
  return this.regexp_eatUnicodePropertyValue(arg1);
}),
  (iO.regexp_eatCharacterClass = function (arg1) {
    if (arg1.eat(91)) {
      var result = arg1.eat(94),
        result2 = this.regexp_classContents(arg1);
      arg1.eat(93) || arg1.raise(`Unterminated character class`);
      result && result2 === cO && arg1.raise(`Negated character class may contain strings`);
      return true;
    }
    return false;
  }),
  (iO.regexp_classContents = function (arg1) {
    return arg1.current() === 93
      ? sO
      : arg1.switchV
        ? this.regexp_classSetExpression(arg1)
        : (this.regexp_nonEmptyClassRanges(arg1), sO);
  }),
  (iO.regexp_nonEmptyClassRanges = function (arg1) {
    for (; this.regexp_eatClassAtom(arg1); ) {
      var lastIntValue = arg1.lastIntValue;
      if (arg1.eat(45) && this.regexp_eatClassAtom(arg1)) {
        var lastIntValue2 = arg1.lastIntValue;
        arg1.switchU &&
          (lastIntValue === -1 || lastIntValue2 === -1) &&
          arg1.raise(`Invalid character class`);
        lastIntValue !== -1 &&
          lastIntValue2 !== -1 &&
          lastIntValue > lastIntValue2 &&
          arg1.raise(`Range out of order in character class`);
      }
    }
  }),
  (iO.regexp_eatClassAtom = function (arg1) {
    var pos = arg1.pos;
    if (arg1.eat(92)) {
      if (this.regexp_eatClassEscape(arg1)) return true;
      if (arg1.switchU) {
        var result = arg1.current();
        (result === 99 || hkt(result)) && arg1.raise(`Invalid class escape`);
        arg1.raise(`Invalid escape`);
      }
      arg1.pos = pos;
    }
    var result2 = arg1.current();
    return result2 !== 93 && ((arg1.lastIntValue = result2), arg1.advance(), true);
  }),
  (iO.regexp_eatClassEscape = function (arg1) {
    var pos = arg1.pos;
    if (arg1.eat(98)) return ((arg1.lastIntValue = 8), true);
    if (arg1.switchU && arg1.eat(45)) return ((arg1.lastIntValue = 45), true);
    if (!arg1.switchU && arg1.eat(99)) {
      if (this.regexp_eatClassControlLetter(arg1)) return true;
      arg1.pos = pos;
    }
    return this.regexp_eatCharacterClassEscape(arg1) || this.regexp_eatCharacterEscape(arg1);
  }),
  (iO.regexp_classSetExpression = function (arg1) {
    var value = sO,
      value2;
    if (!this.regexp_eatClassSetRange(arg1)) {
      if ((value2 = this.regexp_eatClassSetOperand(arg1))) {
        value2 === cO && (value = cO);
        for (var pos = arg1.pos; arg1.eatChars([38, 38]); )
          arg1.current() !== 38 && (value2 = this.regexp_eatClassSetOperand(arg1))
            ? value2 !== cO && (value = sO)
            : arg1.raise(`Invalid character in character class`);
        if (pos !== arg1.pos) return value;
        for (; arg1.eatChars([45, 45]); )
          this.regexp_eatClassSetOperand(arg1) || arg1.raise(`Invalid character in character class`);
        if (pos !== arg1.pos) return value;
      } else arg1.raise(`Invalid character in character class`);
    }
    for (;;)
      if (!this.regexp_eatClassSetRange(arg1)) {
        if (((value2 = this.regexp_eatClassSetOperand(arg1)), !value2)) return value;
        value2 === cO && (value = cO);
      }
  }),
  (iO.regexp_eatClassSetRange = function (arg1) {
    var pos = arg1.pos;
    if (this.regexp_eatClassSetCharacter(arg1)) {
      var lastIntValue = arg1.lastIntValue;
      if (arg1.eat(45) && this.regexp_eatClassSetCharacter(arg1)) {
        var lastIntValue2 = arg1.lastIntValue;
        lastIntValue !== -1 &&
          lastIntValue2 !== -1 &&
          lastIntValue > lastIntValue2 &&
          arg1.raise(`Range out of order in character class`);
        return true;
      }
      arg1.pos = pos;
    }
    return false;
  }),
  (iO.regexp_eatClassSetOperand = function (arg1) {
    return this.regexp_eatClassSetCharacter(arg1)
      ? sO
      : this.regexp_eatClassStringDisjunction(arg1) || this.regexp_eatNestedClass(arg1);
  }),
  (iO.regexp_eatNestedClass = function (arg1) {
    var pos = arg1.pos;
    if (arg1.eat(91)) {
      var result = arg1.eat(94),
        result2 = this.regexp_classContents(arg1);
      if (arg1.eat(93))
        return (
          result && result2 === cO && arg1.raise(`Negated character class may contain strings`),
          result2
        );
      arg1.pos = pos;
    }
    if (arg1.eat(92)) {
      var result3 = this.regexp_eatCharacterClassEscape(arg1);
      if (result3) return result3;
      arg1.pos = pos;
    }
    return null;
  }),
  (iO.regexp_eatClassStringDisjunction = function (arg1) {
    var pos = arg1.pos;
    if (arg1.eatChars([92, 113])) {
      if (arg1.eat(123)) {
        var result = this.regexp_classStringDisjunctionContents(arg1);
        if (arg1.eat(125)) return result;
      } else arg1.raise(`Invalid escape`);
      arg1.pos = pos;
    }
    return null;
  }),
  (iO.regexp_classStringDisjunctionContents = function (arg1) {
    for (var result = this.regexp_classString(arg1); arg1.eat(124); )
      this.regexp_classString(arg1) === cO && (result = cO);
    return result;
  }),
  (iO.regexp_classString = function (arg1) {
    for (var number = 0; this.regexp_eatClassSetCharacter(arg1); ) number++;
    return number === 1 ? sO : cO;
  }),
  (iO.regexp_eatClassSetCharacter = function (arg1) {
    var pos = arg1.pos;
    if (arg1.eat(92))
      return this.regexp_eatCharacterEscape(arg1) || this.regexp_eatClassSetReservedPunctuator(arg1)
        ? true
        : arg1.eat(98)
          ? ((arg1.lastIntValue = 8), true)
          : ((arg1.pos = pos), false);
    var result = arg1.current();
    return result < 0 || (result === arg1.lookahead() && ukt(result)) || dkt(result)
      ? false
      : (arg1.advance(), (arg1.lastIntValue = result), true);
  }));
function ukt(arg1) {
  return (
    arg1 === 33 ||
    (arg1 >= 35 && arg1 <= 38) ||
    (arg1 >= 42 && arg1 <= 44) ||
    arg1 === 46 ||
    (arg1 >= 58 && arg1 <= 64) ||
    arg1 === 94 ||
    arg1 === 96 ||
    arg1 === 126
  );
}

function dkt(arg1) {
  return (
    arg1 === 40 ||
    arg1 === 41 ||
    arg1 === 45 ||
    arg1 === 47 ||
    (arg1 >= 91 && arg1 <= 93) ||
    (arg1 >= 123 && arg1 <= 125)
  );
}

iO.regexp_eatClassSetReservedPunctuator = function (arg1) {
  var result = arg1.current();
  return fkt(result) ? ((arg1.lastIntValue = result), arg1.advance(), true) : false;
};
function fkt(arg1) {
  return (
    arg1 === 33 ||
    arg1 === 35 ||
    arg1 === 37 ||
    arg1 === 38 ||
    arg1 === 44 ||
    arg1 === 45 ||
    (arg1 >= 58 && arg1 <= 62) ||
    arg1 === 64 ||
    arg1 === 96 ||
    arg1 === 126
  );
}

((iO.regexp_eatClassControlLetter = function (arg1) {
  var result = arg1.current();
  return lO(result) || result === 95 ? ((arg1.lastIntValue = result % 32), arg1.advance(), true) : false;
}),
  (iO.regexp_eatHexEscapeSequence = function (arg1) {
    var pos = arg1.pos;
    if (arg1.eat(120)) {
      if (this.regexp_eatFixedHexDigits(arg1, 2)) return true;
      arg1.switchU && arg1.raise(`Invalid escape`);
      arg1.pos = pos;
    }
    return false;
  }),
  (iO.regexp_eatDecimalDigits = function (arg1) {
    var pos = arg1.pos,
      number = 0;
    for (arg1.lastIntValue = 0; lO((number = arg1.current())); )
      ((arg1.lastIntValue = 10 * arg1.lastIntValue + (number - 48)), arg1.advance());
    return arg1.pos !== pos;
  }));
function lO(arg1) {
  return arg1 >= 48 && arg1 <= 57;
}

iO.regexp_eatHexDigits = function (arg1) {
  var pos = arg1.pos,
    number = 0;
  for (arg1.lastIntValue = 0; pkt((number = arg1.current())); )
    ((arg1.lastIntValue = 16 * arg1.lastIntValue + mkt(number)), arg1.advance());
  return arg1.pos !== pos;
};
function pkt(arg1) {
  return (arg1 >= 48 && arg1 <= 57) || (arg1 >= 65 && arg1 <= 70) || (arg1 >= 97 && arg1 <= 102);
}

function mkt(arg1) {
  return arg1 >= 65 && arg1 <= 70
    ? 10 + (arg1 - 65)
    : arg1 >= 97 && arg1 <= 102
      ? 10 + (arg1 - 97)
      : arg1 - 48;
}

((iO.regexp_eatLegacyOctalEscapeSequence = function (arg1) {
  if (this.regexp_eatOctalDigit(arg1)) {
    var lastIntValue = arg1.lastIntValue;
    if (this.regexp_eatOctalDigit(arg1)) {
      var lastIntValue2 = arg1.lastIntValue;
      arg1.lastIntValue =
        lastIntValue <= 3 && this.regexp_eatOctalDigit(arg1)
          ? lastIntValue * 64 + lastIntValue2 * 8 + arg1.lastIntValue
          : lastIntValue * 8 + lastIntValue2;
    } else arg1.lastIntValue = lastIntValue;
    return true;
  }
  return false;
}),
  (iO.regexp_eatOctalDigit = function (arg1) {
    var result = arg1.current();
    return hkt(result)
      ? ((arg1.lastIntValue = result - 48), arg1.advance(), true)
      : ((arg1.lastIntValue = 0), false);
  }));
function hkt(arg1) {
  return arg1 >= 48 && arg1 <= 55;
}

iO.regexp_eatFixedHexDigits = function (arg1, arg2) {
  var pos = arg1.pos;
  arg1.lastIntValue = 0;
  for (var number = 0; number < arg2; ++number) {
    var result = arg1.current();
    if (!pkt(result)) return ((arg1.pos = pos), false);
    arg1.lastIntValue = 16 * arg1.lastIntValue + mkt(result);
    arg1.advance();
  }
  return true;
};
var gkt = function (arg1) {
  this.type = arg1.type;
  this.value = arg1.value;
  this.start = arg1.start;
  this.end = arg1.end;
  arg1.options.locations && (this.loc = new ND(arg1, arg1.startLoc, arg1.endLoc));
  arg1.options.ranges && (this.range = [arg1.start, arg1.end]);
};
var uO = HD.prototype;
((uO.next = function (arg1) {
  !arg1 &&
    this.type.keyword &&
    this.containsEsc &&
    this.raiseRecoverable(this.start, `Escape sequence in keyword ` + this.type.keyword);
  this.options.onToken && this.options.onToken(new gkt(this));
  this.lastTokEnd = this.end;
  this.lastTokStart = this.start;
  this.lastTokEndLoc = this.endLoc;
  this.lastTokStartLoc = this.startLoc;
  this.nextToken();
}),
  (uO.getToken = function () {
    this.next();
    return new gkt(this);
  }),
  typeof Symbol < `u` &&
    (uO[Symbol.iterator] = function () {
      var value = this;
      return {
        next: function () {
          var token = value.getToken();
          return {
            done: token.type === Y.eof,
            value: token,
          };
        },
      };
    }),
  (uO.nextToken = function () {
    var result = this.curContext();
    if (
      ((result && result.preserveSpace) || this.skipSpace(),
      (this.start = this.pos),
      this.options.locations && (this.startLoc = this.curPosition()),
      this.pos >= this.input.length)
    )
      return this.finishToken(Y.eof);
    if (result.override) return result.override(this);
    this.readToken(this.fullCharCodeAtPos());
  }),
  (uO.readToken = function (arg1) {
    return yD(arg1, this.options.ecmaVersion >= 6) || arg1 === 92
      ? this.readWord()
      : this.getTokenFromCode(arg1);
  }),
  (uO.fullCharCodeAt = function (arg1) {
    var result = this.input.charCodeAt(arg1);
    if (result <= 55295 || result >= 56320) return result;
    var result2 = this.input.charCodeAt(arg1 + 1);
    return result2 <= 56319 || result2 >= 57344 ? result : (result << 10) + result2 - 56613888;
  }),
  (uO.fullCharCodeAtPos = function () {
    return this.fullCharCodeAt(this.pos);
  }),
  (uO.skipBlockComment = function () {
    var value = this.options.onComment && this.curPosition(),
      pos = this.pos,
      result = this.input.indexOf(`*/`, (this.pos += 2));
    if (
      (result === -1 && this.raise(this.pos - 2, `Unterminated comment`),
      (this.pos = result + 2),
      this.options.locations)
    )
      for (var value2 = void 0, value3 = pos; (value2 = QDt(this.input, value3, this.pos)) > -1; )
        (++this.curLine, (value3 = this.lineStart = value2));
    this.options.onComment &&
      this.options.onComment(
        true,
        this.input.slice(pos + 2, result),
        pos,
        this.pos,
        value,
        this.curPosition(),
      );
  }),
  (uO.skipLineComment = function (arg1) {
    for (
      var pos = this.pos,
        value = this.options.onComment && this.curPosition(),
        result = this.input.charCodeAt((this.pos += arg1));
      this.pos < this.input.length && !DD(result);

    )
      result = this.input.charCodeAt(++this.pos);
    this.options.onComment &&
      this.options.onComment(
        false,
        this.input.slice(pos + arg1, this.pos),
        pos,
        this.pos,
        value,
        this.curPosition(),
      );
  }),
  (uO.skipSpace = function () {
    e: for (; this.pos < this.input.length; ) {
      var result = this.input.charCodeAt(this.pos);
      switch (result) {
        case 32:
        case 160:
          ++this.pos;
          break;
        case 13:
          this.input.charCodeAt(this.pos + 1) === 10 && ++this.pos;
        case 10:
        case 8232:
        case 8233:
          (++this.pos, this.options.locations && (++this.curLine, (this.lineStart = this.pos)));
          break;
        case 47:
          switch (this.input.charCodeAt(this.pos + 1)) {
            case 42:
              this.skipBlockComment();
              break;
            case 47:
              this.skipLineComment(2);
              break;
            default:
              break e;
          }
          break;
        default:
          if ((result > 8 && result < 14) || (result >= 5760 && $Dt.test(String.fromCharCode(result))))
            ++this.pos;
          else break e;
      }
    }
  }),
  (uO.finishToken = function (arg1, arg2) {
    this.end = this.pos;
    this.options.locations && (this.endLoc = this.curPosition());
    var type = this.type;
    this.type = arg1;
    this.value = arg2;
    this.updateContext(type);
  }),
  (uO.readToken_dot = function () {
    var result = this.input.charCodeAt(this.pos + 1);
    if (result >= 48 && result <= 57) return this.readNumber(true);
    var result2 = this.input.charCodeAt(this.pos + 2);
    return this.options.ecmaVersion >= 6 && result === 46 && result2 === 46
      ? ((this.pos += 3), this.finishToken(Y.ellipsis))
      : (++this.pos, this.finishToken(Y.dot));
  }),
  (uO.readToken_slash = function () {
    var result = this.input.charCodeAt(this.pos + 1);
    return this.exprAllowed
      ? (++this.pos, this.readRegexp())
      : result === 61
        ? this.finishOp(Y.assign, 2)
        : this.finishOp(Y.slash, 1);
  }),
  (uO.readToken_mult_modulo_exp = function (arg1) {
    var result = this.input.charCodeAt(this.pos + 1),
      number = 1,
      value = arg1 === 42 ? Y.star : Y.modulo;
    this.options.ecmaVersion >= 7 &&
      arg1 === 42 &&
      result === 42 &&
      (++number, (value = Y.starstar), (result = this.input.charCodeAt(this.pos + 2)));
    return result === 61 ? this.finishOp(Y.assign, number + 1) : this.finishOp(value, number);
  }),
  (uO.readToken_pipe_amp = function (arg1) {
    var result = this.input.charCodeAt(this.pos + 1);
    return result === arg1
      ? this.options.ecmaVersion >= 12 && this.input.charCodeAt(this.pos + 2) === 61
        ? this.finishOp(Y.assign, 3)
        : this.finishOp(arg1 === 124 ? Y.logicalOR : Y.logicalAND, 2)
      : result === 61
        ? this.finishOp(Y.assign, 2)
        : this.finishOp(arg1 === 124 ? Y.bitwiseOR : Y.bitwiseAND, 1);
  }),
  (uO.readToken_caret = function () {
    return this.input.charCodeAt(this.pos + 1) === 61
      ? this.finishOp(Y.assign, 2)
      : this.finishOp(Y.bitwiseXOR, 1);
  }),
  (uO.readToken_plus_min = function (arg1) {
    var result = this.input.charCodeAt(this.pos + 1);
    return result === arg1
      ? result === 45 &&
        !this.inModule &&
        this.input.charCodeAt(this.pos + 2) === 62 &&
        (this.lastTokEnd === 0 || ED.test(this.input.slice(this.lastTokEnd, this.pos)))
        ? (this.skipLineComment(3), this.skipSpace(), this.nextToken())
        : this.finishOp(Y.incDec, 2)
      : result === 61
        ? this.finishOp(Y.assign, 2)
        : this.finishOp(Y.plusMin, 1);
  }),
  (uO.readToken_lt_gt = function (arg1) {
    var result = this.input.charCodeAt(this.pos + 1),
      number = 1;
    return result === arg1
      ? ((number = arg1 === 62 && this.input.charCodeAt(this.pos + 2) === 62 ? 3 : 2),
        this.input.charCodeAt(this.pos + number) === 61
          ? this.finishOp(Y.assign, number + 1)
          : this.finishOp(Y.bitShift, number))
      : result === 33 &&
          arg1 === 60 &&
          !this.inModule &&
          this.input.charCodeAt(this.pos + 2) === 45 &&
          this.input.charCodeAt(this.pos + 3) === 45
        ? (this.skipLineComment(4), this.skipSpace(), this.nextToken())
        : (result === 61 && (number = 2), this.finishOp(Y.relational, number));
  }),
  (uO.readToken_eq_excl = function (arg1) {
    var result = this.input.charCodeAt(this.pos + 1);
    return result === 61
      ? this.finishOp(Y.equality, this.input.charCodeAt(this.pos + 2) === 61 ? 3 : 2)
      : arg1 === 61 && result === 62 && this.options.ecmaVersion >= 6
        ? ((this.pos += 2), this.finishToken(Y.arrow))
        : this.finishOp(arg1 === 61 ? Y.eq : Y.prefix, 1);
  }),
  (uO.readToken_question = function () {
    var ecmaVersion = this.options.ecmaVersion;
    if (ecmaVersion >= 11) {
      var result = this.input.charCodeAt(this.pos + 1);
      if (result === 46) {
        var result2 = this.input.charCodeAt(this.pos + 2);
        if (result2 < 48 || result2 > 57) return this.finishOp(Y.questionDot, 2);
      }
      if (result === 63)
        return ecmaVersion >= 12 && this.input.charCodeAt(this.pos + 2) === 61
          ? this.finishOp(Y.assign, 3)
          : this.finishOp(Y.coalesce, 2);
    }
    return this.finishOp(Y.question, 1);
  }),
  (uO.readToken_numberSign = function () {
    var ecmaVersion = this.options.ecmaVersion,
      number = 35;
    if (
      ecmaVersion >= 13 &&
      (++this.pos, (number = this.fullCharCodeAtPos()), yD(number, true) || number === 92)
    )
      return this.finishToken(Y.privateId, this.readWord1());
    this.raise(this.pos, `Unexpected character '` + jD(number) + `'`);
  }),
  (uO.getTokenFromCode = function (arg1) {
    switch (arg1) {
      case 46:
        return this.readToken_dot();
      case 40:
        return (++this.pos, this.finishToken(Y.parenL));
      case 41:
        return (++this.pos, this.finishToken(Y.parenR));
      case 59:
        return (++this.pos, this.finishToken(Y.semi));
      case 44:
        return (++this.pos, this.finishToken(Y.comma));
      case 91:
        return (++this.pos, this.finishToken(Y.bracketL));
      case 93:
        return (++this.pos, this.finishToken(Y.bracketR));
      case 123:
        return (++this.pos, this.finishToken(Y.braceL));
      case 125:
        return (++this.pos, this.finishToken(Y.braceR));
      case 58:
        return (++this.pos, this.finishToken(Y.colon));
      case 96:
        if (this.options.ecmaVersion < 6) break;
        return (++this.pos, this.finishToken(Y.backQuote));
      case 48:
        var result = this.input.charCodeAt(this.pos + 1);
        if (result === 120 || result === 88) return this.readRadixNumber(16);
        if (this.options.ecmaVersion >= 6) {
          if (result === 111 || result === 79) return this.readRadixNumber(8);
          if (result === 98 || result === 66) return this.readRadixNumber(2);
        }
      case 49:
      case 50:
      case 51:
      case 52:
      case 53:
      case 54:
      case 55:
      case 56:
      case 57:
        return this.readNumber(false);
      case 34:
      case 39:
        return this.readString(arg1);
      case 47:
        return this.readToken_slash();
      case 37:
      case 42:
        return this.readToken_mult_modulo_exp(arg1);
      case 124:
      case 38:
        return this.readToken_pipe_amp(arg1);
      case 94:
        return this.readToken_caret();
      case 43:
      case 45:
        return this.readToken_plus_min(arg1);
      case 60:
      case 62:
        return this.readToken_lt_gt(arg1);
      case 61:
      case 33:
        return this.readToken_eq_excl(arg1);
      case 63:
        return this.readToken_question();
      case 126:
        return this.finishOp(Y.prefix, 1);
      case 35:
        return this.readToken_numberSign();
    }
    this.raise(this.pos, `Unexpected character '` + jD(arg1) + `'`);
  }),
  (uO.finishOp = function (arg1, arg2) {
    var result = this.input.slice(this.pos, this.pos + arg2);
    this.pos += arg2;
    return this.finishToken(arg1, result);
  }),
  (uO.readRegexp = function () {
    for (var value, value2, pos = this.pos; ; ) {
      this.pos >= this.input.length && this.raise(pos, `Unterminated regular expression`);
      var result = this.input.charAt(this.pos);
      if ((ED.test(result) && this.raise(pos, `Unterminated regular expression`), value)) value = false;
      else {
        if (result === `[`) value2 = true;
        else if (result === `]` && value2) value2 = false;
        else if (result === `/` && !value2) break;
        value = result === `\\`;
      }
      ++this.pos;
    }
    var result2 = this.input.slice(pos, this.pos);
    ++this.pos;
    var pos2 = this.pos,
      result3 = this.readWord1();
    this.containsEsc && this.unexpected(pos2);
    var value3 = (this.regexpState ||= new oO(this));
    value3.reset(pos, result2, result3);
    this.validateRegExpFlags(value3);
    this.validateRegExpPattern(value3);
    var value4 = null;
    try {
      value4 = new RegExp(result2, result3);
    } catch {}
    return this.finishToken(Y.regexp, {
      pattern: result2,
      flags: result3,
      value: value4,
    });
  }),
  (uO.readInt = function (arg1, arg2, arg3) {
    for (
      var value = this.options.ecmaVersion >= 12 && arg2 === void 0,
        value2 = arg3 && this.input.charCodeAt(this.pos) === 48,
        pos = this.pos,
        number = 0,
        number2 = 0,
        number3 = 0,
        value3 = arg2 ?? 1 / 0;
      number3 < value3;
      ++number3, ++this.pos
    ) {
      var result = this.input.charCodeAt(this.pos),
        value4 = void 0;
      if (value && result === 95)
        (value2 &&
          this.raiseRecoverable(
            this.pos,
            `Numeric separator is not allowed in legacy octal numeric literals`,
          ),
          number2 === 95 &&
            this.raiseRecoverable(this.pos, `Numeric separator must be exactly one underscore`),
          number3 === 0 &&
            this.raiseRecoverable(this.pos, `Numeric separator is not allowed at the first of digits`),
          (number2 = result));
      else {
        if (
          ((value4 =
            result >= 97
              ? result - 97 + 10
              : result >= 65
                ? result - 65 + 10
                : result >= 48 && result <= 57
                  ? result - 48
                  : 1 / 0),
          value4 >= arg1)
        )
          break;
        number2 = result;
        number = number * arg1 + value4;
      }
    }
    value &&
      number2 === 95 &&
      this.raiseRecoverable(this.pos - 1, `Numeric separator is not allowed at the last of digits`);
    return this.pos === pos || (arg2 != null && this.pos - pos !== arg2) ? null : number;
  }));
function _kt(arg1, arg2) {
  return arg2 ? parseInt(arg1, 8) : parseFloat(arg1.replace(/_/g, ``));
}

function vkt(arg1) {
  return typeof BigInt == `function` ? BigInt(arg1.replace(/_/g, ``)) : null;
}

((uO.readRadixNumber = function (arg1) {
  var pos = this.pos;
  this.pos += 2;
  var result = this.readInt(arg1);
  result ?? this.raise(this.start + 2, `Expected number in radix ` + arg1);
  this.options.ecmaVersion >= 11 && this.input.charCodeAt(this.pos) === 110
    ? ((result = vkt(this.input.slice(pos, this.pos))), ++this.pos)
    : yD(this.fullCharCodeAtPos()) && this.raise(this.pos, `Identifier directly after number`);
  return this.finishToken(Y.num, result);
}),
  (uO.readNumber = function (arg1) {
    var pos = this.pos;
    !arg1 && this.readInt(10, void 0, true) === null && this.raise(pos, `Invalid number`);
    var value = this.pos - pos >= 2 && this.input.charCodeAt(pos) === 48;
    value && this.strict && this.raise(pos, `Invalid number`);
    var result = this.input.charCodeAt(this.pos);
    if (!value && !arg1 && this.options.ecmaVersion >= 11 && result === 110) {
      var result2 = vkt(this.input.slice(pos, this.pos));
      ++this.pos;
      yD(this.fullCharCodeAtPos()) && this.raise(this.pos, `Identifier directly after number`);
      return this.finishToken(Y.num, result2);
    }
    value && /[89]/.test(this.input.slice(pos, this.pos)) && (value = false);
    result === 46 &&
      !value &&
      (++this.pos, this.readInt(10), (result = this.input.charCodeAt(this.pos)));
    (result !== 69 && result !== 101) ||
      value ||
      ((result = this.input.charCodeAt(++this.pos)),
      (result === 43 || result === 45) && ++this.pos,
      this.readInt(10) === null && this.raise(pos, `Invalid number`));
    yD(this.fullCharCodeAtPos()) && this.raise(this.pos, `Identifier directly after number`);
    var result3 = _kt(this.input.slice(pos, this.pos), value);
    return this.finishToken(Y.num, result3);
  }),
  (uO.readCodePoint = function () {
    var result = this.input.charCodeAt(this.pos),
      value;
    if (result === 123) {
      this.options.ecmaVersion < 6 && this.unexpected();
      var value2 = ++this.pos;
      value = this.readHexChar(this.input.indexOf(`}`, this.pos) - this.pos);
      ++this.pos;
      value > 1114111 && this.invalidStringToken(value2, `Code point out of bounds`);
    } else value = this.readHexChar(4);
    return value;
  }),
  (uO.readString = function (arg1) {
    for (var text = ``, value = ++this.pos; ; ) {
      this.pos >= this.input.length && this.raise(this.start, `Unterminated string constant`);
      var result = this.input.charCodeAt(this.pos);
      if (result === arg1) break;
      result === 92
        ? ((text += this.input.slice(value, this.pos)),
          (text += this.readEscapedChar(false)),
          (value = this.pos))
        : result === 8232 || result === 8233
          ? (this.options.ecmaVersion < 10 && this.raise(this.start, `Unterminated string constant`),
            ++this.pos,
            this.options.locations && (this.curLine++, (this.lineStart = this.pos)))
          : (DD(result) && this.raise(this.start, `Unterminated string constant`), ++this.pos);
    }
    text += this.input.slice(value, this.pos++);
    return this.finishToken(Y.string, text);
  }));
var ykt = {};
((uO.tryReadTemplateToken = function () {
  this.inTemplateElement = true;
  try {
    this.readTmplToken();
  } catch (error) {
    if (error === ykt) this.readInvalidTemplateToken();
    else throw error;
  }
  this.inTemplateElement = false;
}),
  (uO.invalidStringToken = function (arg1, arg2) {
    if (this.inTemplateElement && this.options.ecmaVersion >= 9) throw ykt;
    this.raise(arg1, arg2);
  }),
  (uO.readTmplToken = function () {
    for (var text = ``, pos = this.pos; ; ) {
      this.pos >= this.input.length && this.raise(this.start, `Unterminated template`);
      var result = this.input.charCodeAt(this.pos);
      if (result === 96 || (result === 36 && this.input.charCodeAt(this.pos + 1) === 123))
        return this.pos === this.start && (this.type === Y.template || this.type === Y.invalidTemplate)
          ? result === 36
            ? ((this.pos += 2), this.finishToken(Y.dollarBraceL))
            : (++this.pos, this.finishToken(Y.backQuote))
          : ((text += this.input.slice(pos, this.pos)), this.finishToken(Y.template, text));
      if (result === 92)
        ((text += this.input.slice(pos, this.pos)),
          (text += this.readEscapedChar(true)),
          (pos = this.pos));
      else if (DD(result)) {
        switch (((text += this.input.slice(pos, this.pos)), ++this.pos, result)) {
          case 13:
            this.input.charCodeAt(this.pos) === 10 && ++this.pos;
          case 10:
            text += `
`;
            break;
          default:
            text += String.fromCharCode(result);
        }
        this.options.locations && (++this.curLine, (this.lineStart = this.pos));
        pos = this.pos;
      } else ++this.pos;
    }
  }),
  (uO.readInvalidTemplateToken = function () {
    for (; this.pos < this.input.length; this.pos++)
      switch (this.input[this.pos]) {
        case `\\`:
          ++this.pos;
          break;
        case `$`:
          if (this.input[this.pos + 1] !== `{`) break;
        case "`":
          return this.finishToken(Y.invalidTemplate, this.input.slice(this.start, this.pos));
        case `\r`:
          this.input[this.pos + 1] ===
            `
` && ++this.pos;
        case `
`:
        case `\u2028`:
        case `\u2029`:
          (++this.curLine, (this.lineStart = this.pos + 1));
      }
    this.raise(this.start, `Unterminated template`);
  }),
  (uO.readEscapedChar = function (arg1) {
    var result = this.input.charCodeAt(++this.pos);
    switch ((++this.pos, result)) {
      case 110:
        return `
`;
      case 114:
        return `\r`;
      case 120:
        return String.fromCharCode(this.readHexChar(2));
      case 117:
        return jD(this.readCodePoint());
      case 116:
        return `	`;
      case 98:
        return `\b`;
      case 118:
        return `\v`;
      case 102:
        return `\f`;
      case 13:
        this.input.charCodeAt(this.pos) === 10 && ++this.pos;
      case 10:
        return (this.options.locations && ((this.lineStart = this.pos), ++this.curLine), ``);
      case 56:
      case 57:
        if ((this.strict && this.invalidStringToken(this.pos - 1, `Invalid escape sequence`), arg1)) {
          var value = this.pos - 1;
          this.invalidStringToken(value, `Invalid escape sequence in template string`);
        }
      default:
        if (result >= 48 && result <= 55) {
          var value2 = this.input.substr(this.pos - 1, 3).match(/^[0-7]+/)[0],
            result2 = parseInt(value2, 8);
          result2 > 255 && ((value2 = value2.slice(0, -1)), (result2 = parseInt(value2, 8)));
          this.pos += value2.length - 1;
          result = this.input.charCodeAt(this.pos);
          (value2 !== `0` || result === 56 || result === 57) &&
            (this.strict || arg1) &&
            this.invalidStringToken(
              this.pos - 1 - value2.length,
              arg1 ? `Octal literal in template string` : `Octal literal in strict mode`,
            );
          return String.fromCharCode(result2);
        }
        return DD(result)
          ? (this.options.locations && ((this.lineStart = this.pos), ++this.curLine), ``)
          : String.fromCharCode(result);
    }
  }),
  (uO.readHexChar = function (arg1) {
    var pos = this.pos,
      result = this.readInt(16, arg1);
    result === null && this.invalidStringToken(pos, `Bad character escape sequence`);
    return result;
  }),
  (uO.readWord1 = function () {
    this.containsEsc = false;
    for (
      var text = ``, value = true, pos = this.pos, value2 = this.options.ecmaVersion >= 6;
      this.pos < this.input.length;

    ) {
      var result = this.fullCharCodeAtPos();
      if (bD(result, value2)) this.pos += result <= 65535 ? 1 : 2;
      else if (result === 92) {
        this.containsEsc = true;
        text += this.input.slice(pos, this.pos);
        var pos2 = this.pos;
        this.input.charCodeAt(++this.pos) !== 117 &&
          this.invalidStringToken(this.pos, `Expecting Unicode escape sequence \\uXXXX`);
        ++this.pos;
        var result2 = this.readCodePoint();
        (value ? yD : bD)(result2, value2) || this.invalidStringToken(pos2, `Invalid Unicode escape`);
        text += jD(result2);
        pos = this.pos;
      } else break;
      value = false;
    }
    return text + this.input.slice(pos, this.pos);
  }),
  (uO.readWord = function () {
    var result = this.readWord1(),
      name = Y.name;
    this.keywords.test(result) && (name = XDt[result]);
    return this.finishToken(name, result);
  }),
  (HD.acorn = {
    Parser: HD,
    version: `8.18.0`,
    defaultOptions: sOt,
    Position: MD,
    SourceLocation: ND,
    getLineInfo: oOt,
    Node: nO,
    TokenType: xD,
    tokTypes: Y,
    keywordTypes: XDt,
    TokContext: XD,
    tokContexts: ZD,
    isIdentifierChar: bD,
    isIdentifierStart: yD,
    Token: gkt,
    isNewLine: DD,
    lineBreak: ED,
    lineBreakG: ZDt,
    nonASCIIwhitespace: $Dt,
  }));
var bkt = class {
  constructor() {
    this.buffer = ``;
  }
  write(arg1) {
    this.buffer += arg1;
  }
  read(value = false) {
    if (value) {
      let buffer = this.buffer;
      this.buffer = ``;
      return buffer;
    }
    let result = this.findSafeEnd(),
      result2 = this.buffer.substring(0, result);
    this.buffer = this.buffer.substring(result);
    return result2;
  }
  findSafeEnd() {
    let number = 0,
      value,
      number2 = 0,
      value2 = new xkt(
        () => number2++,
        (arg1) => {
          if (number2 !== 1 || value?.keyword?.startsWith(this.buffer.substring(arg1.start, arg1.end)))
            return;
          number = value?.end ?? number;
          value = void 0;
          let result = this.canBeExtended(arg1);
          result
            ? (value = {
                end: arg1.end,
                keyword: result.keyword,
              })
            : (number = arg1.end);
        },
        () => number2--,
        {
          ecmaVersion: `latest`,
          sourceType: `script`,
        },
        this.buffer,
      );
    try {
      value2.parse();
    } catch {}
    return number;
  }
  canBeExtended(arg1) {
    switch (arg1.type) {
      case `BlockStatement`:
      case `FunctionDeclaration`:
      case `ClassDeclaration`:
      case `WhileStatement`:
      case `ForStatement`:
      case `ForInStatement`:
      case `ForOfStatement`:
      case `SwitchStatement`:
      case `WithStatement`:
        return;
      case `IfStatement`: {
        let value = arg1;
        return value.alternate
          ? this.canBeExtended(value.alternate)
          : {
              keyword: `else`,
            };
      }
      case `TryStatement`:
        return arg1.finalizer
          ? void 0
          : {
              keyword: `finally`,
            };
      case `LabeledStatement`:
        return this.canBeExtended(arg1.body);
      default:
        return this.buffer[arg1.end - 1] === `;` ? void 0 : {};
    }
  }
};
var xkt = class extends HD {
  constructor(arg1, arg2, arg3, arg4, arg5, arg6) {
    super(arg4, arg5, arg6);
    this.beforeStatement = arg1;
    this.onStatement = arg2;
    this.afterStatement = arg3;
  }
  parseStatement(arg1) {
    this.beforeStatement();
    try {
      let result = super.parseStatement(arg1);
      this.onStatement(result);
      return result;
    } finally {
      this.afterStatement();
    }
  }
};
var Skt = [`png`, `jpeg`, `webp`, `pdf`, `svg`, `html-tailwind`, `html-css`];
var Ckt = {
  png: Ib.PNG,
  jpeg: Ib.JPEG,
  webp: Ib.WEBP,
  svg: Ib.SVG,
};
async function wkt({
  sceneManager,
  nodeIds,
  format,
  outputPath,
  scale = 2,
  quality,
  includeHtmlScaffold = true,
  includeLayerNames = true,
  includeLayerIds = false,
}) {
  let result = nodeIds.map((item) => {
      let nodeByPath = sceneManager.scenegraph.getNodeByPath(item);
      if (!nodeByPath) throw Error(`Failed to find a node with id ${item}`);
      return nodeByPath;
    }),
    items = [];
  for (let value of result) for (let value2 of Aw(value)) items.push(value2);
  if (format === `html-tailwind` || format === `html-css`) {
    let { code, warnings } = await u5(sceneManager, items, format, {
      includeHtmlScaffold,
      centerHtmlBodyContents: false,
      includeLayerNames,
      includeLayerIds,
      assetExportMode: `relative`,
    });
    return {
      files: [
        {
          path: outputPath,
          data: new TextEncoder().encode(code),
        },
      ],
      warnings,
    };
  }
  let result2 = outputPath.replace(/\/+$/, ``);
  if (format === `pdf`) {
    let data = (
      await jw(sceneManager, result, {
        type: Ib.PDF,
        scale: 1,
      })
    ).data;
    return {
      files: [
        {
          path: `${result2}/export.pdf`,
          data,
        },
      ],
      warnings: [],
    };
  }
  let items2 = [];
  for (let value of result) {
    let data = (
      await jw(sceneManager, Aw(value), {
        type: Ckt[format],
        scale,
        quality,
      })
    ).data;
    items2.push({
      path: `${result2}/${value.id}.${format}`,
      data,
    });
  }
  return {
    files: items2,
    warnings: [],
  };
}

function Tkt(arg1) {
  return {
    variables:
      ab([...arg1.variableManager.variables.values()].filter((item) => item.document.isValid())) ?? {},
    themes: aWe(arg1.variableManager.themes),
  };
}

function Ekt(arg1) {
  let parentSpaceBounds = arg1.getParentSpaceBounds(),
    options = {
      bounds: {
        x: parentSpaceBounds.x,
        y: parentSpaceBounds.y,
        width: parentSpaceBounds.width,
        height: parentSpaceBounds.height,
      },
    },
    parent = arg1.parent;
  if (parent && !arg1.isPage && !parent.isPage && arg1.properties.resolved.enabled) {
    let worldBounds = parent.getWorldBounds(),
      worldBounds2 = arg1.getWorldBounds(),
      number = 0.01;
    (worldBounds.minX - number <= worldBounds2.minX &&
      worldBounds.minY - number <= worldBounds2.minY &&
      worldBounds.maxX + number >= worldBounds2.maxX &&
      worldBounds.maxY + number >= worldBounds2.maxY) ||
      (options.problems = parent.overlapsNode(arg1) ? `partially clipped` : `fully clipped`);
  }
  return options;
}

function Dkt(arg1, arg2, arg3, arg4) {
  if (arg1.scenegraph.isReadonly)
    throw Error(
      `The document '${arg1.documentManager.document.uri && Bi(arg1.documentManager.document.uri)}' is read-only`,
    );
  if (arg4) {
    let value2 = new Set(Object.keys(arg3));
    for (let value3 of Array.from(arg1.variableManager.variables.values()))
      value3.document.id === void 0 &&
        (value2.has(value3.qualifiedName)
          ? arg2.setVariable(value3, [])
          : arg2.deleteVariable(value3.qualifiedName));
  }
  for (let [value2, value3] of Object.entries(arg3)) {
    let variable = arg1.variableManager.getVariable(value2);
    if (variable?.document.id)
      throw Error(
        `Cannot change '${value2}', because it's an imported variable from ${Bi(variable.document.uri, arg1.documentManager.document.uri)}`,
      );
    if (value2.includes(`:`)) throw Error(`Variable names cannot contain colons: '${value2}'`);
    if (!value3 || typeof value3 != `object`)
      throw Error(`Variable '${value2}' does not have a valid definition: ${JSON.stringify(value3)}`);
    if (!(`type` in value3)) throw Error(`Variable '${value2}' is missing its 'type' property`);
    if (
      typeof value3.type != `string` ||
      ![`boolean`, `color`, `string`, `number`].includes(value3.type)
    )
      throw Error(`Variable '${value2}' has an invalid 'type' property: ${JSON.stringify(value3.type)}`);
    if (!(`value` in value3)) throw Error(`Variable '${value2}' is missing its 'value' property`);
  }
  qft(
    arg2.rollback,
    arg3,
    arg1.variableManager,
    arg1.documentManager.document,
    (arg12) => arg12,
    (arg12) => arg12,
    (arg12, arg22) => {
      throw Error(`Variable '${arg12}' has an invalid value: ${arg22}`);
    },
    (arg12) => {
      throw Error(`Circular dependency on variable '${arg12}'`);
    },
    (arg12) => {
      throw Error(`Reference to non-existent variable '${arg12}'`);
    },
  );
  let value = new Map(
    Array.from(arg1.variableManager.themes.entries()).map(([value2, value3]) => [
      value2,
      {
        name: value3.name,
        document: value3.document,
        values: [...value3.values],
      },
    ]),
  );
  if (arg4) {
    let value2 = new Map();
    for (let value3 of arg1.variableManager.variables.values())
      for (let { theme } of value3.values)
        if (theme)
          for (let [value4, value5] of theme.entries()) {
            let result = value2.get(value4);
            result || ((result = new Set()), value2.set(value4, result));
            result.add(value5);
          }
    for (let [value3, value4] of Array.from(value.entries()))
      if (value4.document.id === void 0) {
        let result = value2.get(value3);
        result
          ? (value4.values = value4.values.filter((item) => result.has(item)))
          : value.delete(value3);
      }
    let handleAction = (arg12) => {
      arg12.properties.theme &&
        arg2.update(arg12, {
          theme: new Map(
            Array.from(arg12.properties.theme.entries()).filter(
              ([value3, value4]) =>
                value.get(value3)?.document.id !== void 0 || value2.get(value3)?.has(value4),
            ),
          ),
        });
      arg12.children.forEach(handleAction);
    };
    handleAction(arg1.documentManager.document.rootNode);
  }
  for (let value2 of arg1.variableManager.variables.values())
    for (let { theme } of value2.values)
      if (theme)
        for (let [value3, value4] of theme) {
          let result = value.get(value3);
          if (!result) {
            if (value3.includes(`:`)) throw Error(`Theme keys cannot contain colons: '${value3}'`);
            value.set(value3, {
              name: value3,
              document: arg1.documentManager.document,
              values: [value4],
            });
          } else if (!result.values.includes(value4)) {
            if (result.document.id !== void 0)
              throw Error(
                `Cannot add new value '${value4}' to theme '${value3}' imported from ${Bi(result.document.uri, arg1.documentManager.document.uri)}`,
              );
            result.values.push(value4);
          }
        }
  arg2.setThemes(Array.from(value.values()));
  for (let value2 of Object.keys(arg3)) {
    let variable = arg1.variableManager.getVariable(value2);
    if (variable.values.length > 1) {
      let value3 = new Map();
      for (let { theme } of variable.values)
        if (theme)
          for (let [value4, value5] of theme?.entries() ?? []) {
            let result2 = value3.get(value4);
            result2 || ((result2 = new Set()), value3.set(value4, result2));
            result2.add(value5);
          }
      let items = [];
      for (let [value4, value5] of value3.entries())
        items.push({
          axis: value4,
          values: Array.from(value5),
        });
      let result = Array(variable.values.length);
      result.fill(false);
      let handleAction = (value4 = 0, value5 = new Map()) => {
        if (value4 === items.length)
          for (let value6 = variable.values.length - 1; value6 >= 0; value6--) {
            let value7 = variable.values[value6];
            if (
              !value7.theme ||
              value7.theme.entries().every(([value8, value9]) => value5.get(value8) === value9)
            ) {
              result[value6] = true;
              break;
            }
          }
        else
          for (let value6 of items[value4].values)
            handleAction(value4 + 1, value5.set(items[value4].axis, value6));
      };
      handleAction();
      result.includes(false) &&
        arg2.setVariable(
          variable,
          variable.values.filter((item, index) => result[index]),
        );
    }
  }
}

var Okt = [`fills`, `strokeFills`];
async function kkt(arg1, arg2, arg3, arg4) {
  arg1.scenegraph.updateLayout();
  let result = Aw(arg2);
  if (result.length === 0) throw Error(`No nodes to screenshot`);
  arg2.isPage ||
    arg1.skiaRenderer.addFlash({
      nodes: [arg2],
      cursorAction: EC.Read,
      agentId: arg3,
      longHold: true,
    });
  let data = (
      await jw(arg1, result, {
        type: Ib.PNG,
        scale: 1,
        resolution: arg4,
      })
    ).data,
    items = [],
    uri = arg1.documentManager.document.uri,
    value = new Set(),
    handleAction = (arg12, arg22) => {
      let state = arg1.shaderManager.getAsset(arg22)?.state;
      state?.status === `error` &&
        state.error &&
        !value.has(arg22) &&
        (value.add(arg22),
        items.push(`Node '${arg12.path}', shader '${Vi(arg22, uri)}':\n${state.error}`));
    },
    handleAction2 = (arg12) => {
      let resolved = arg12.properties.resolved;
      if (resolved.enabled) {
        if (arg12 instanceof Qx && arg12.executionError) {
          let { title, description } = arg12.executionError;
          items.push(`Node '${arg12.path}': ${[title, description].filter(Boolean).join(`. `)}`);
        }
        for (let value2 of Okt)
          for (let value3 of resolved[value2] ?? [])
            value3.enabled &&
              (value3.type === T6.Shader
                ? handleAction(arg12, value3.url)
                : value3.type === T6.Image &&
                  arg1.assetManager.isUnavailable(value3.url) &&
                  items.push(
                    `Node '${arg12.path}': image '${Vi(value3.url, uri)}' could not be loaded.`,
                  ));
        for (let value2 of resolved.effects ?? [])
          value2.enabled && value2.type === v6.Shader && handleAction(arg12, value2.url);
        arg12.children.forEach(handleAction2);
      }
    };
  result.forEach(handleAction2);
  return {
    image: Oe(data),
    mimeType: `image/png`,
    problems:
      items.length === 0
        ? void 0
        : items.join(`
`),
  };
}

export { Dkt, Ekt, JD, OOt, Skt, Tkt, bkt, kkt, wkt };
