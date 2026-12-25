  ;; Function 10000
  ;; Public source: SkSL::ScalarType::numberKind() const | src/sksl/ir/SkSLType.cpp | match: exact
  ;; Initial table slot: 2377
  (func $fn_10000 (type 1) (param i32) (result i32)
    local.get 0
    i32.load8_s offset=29)
  ;; Function 10001
  ;; Public source: SkSL::ScalarType::isAllowedInUniform(SkSL::Position*) const | src/sksl/ir/SkSLType.cpp | match: exact
  ;; Initial table slot: 2376
  (func $fn_10001 (type 3) (param i32 i32) (result i32)
    local.get 0
    i32.load8_u offset=29
    i32.const 3
    i32.ne)
  ;; Function 10002
  ;; Public source: SkSL::ScalarType::isAllowedInES2() const | src/sksl/ir/SkSLType.cpp | match: exact
  ;; Initial table slot: 2375
  (func $fn_10002 (type 1) (param i32) (result i32)
    local.get 0
    i32.load8_u offset=29
    i32.const 2
    i32.ne)
  ;; Function 10003
  ;; Initial table slot: 2414
  (func $fn_10003 (type 1) (param i32) (result i32)
    local.get 0
    i32.load8_s offset=39)
  ;; Function 10004
  ;; Initial table slot: 2413
  (func $fn_10004 (type 1) (param i32) (result i32)
    local.get 0
    i32.load8_u offset=38)
  ;; Function 10005
  ;; Initial table slot: 2411
  (func $fn_10005 (type 1) (param i32) (result i32)
    local.get 0
    i32.load8_u offset=36)
  ;; Function 10006
  ;; Public source: SkSL::SamplerType::textureAccess() const | src/sksl/ir/SkSLType.cpp | match: exact
  ;; Initial table slot: 2373
  (func $fn_10006 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=32
    i32.load8_s offset=39)
  ;; Function 10007
  ;; Public source: SkSL::SamplerType::isMultisampled() const | src/sksl/ir/SkSLType.cpp | match: exact
  ;; Initial table slot: 2372
  (func $fn_10007 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=32
    i32.load8_u offset=38)
  ;; Function 10008
  ;; Public source: SkSL::SamplerType::isArrayedTexture() const | src/sksl/ir/SkSLType.cpp | match: exact
  ;; Initial table slot: 2371
  (func $fn_10008 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=32
    i32.load8_u offset=37)
  ;; Function 10009
  ;; Public source: SkSL::SamplerType::isDepth() const | src/sksl/ir/SkSLType.cpp | match: exact
  ;; Initial table slot: 2370
  (func $fn_10009 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=32
    i32.load8_u offset=36)
  ;; Function 10010
  ;; Public source: SkSL::SamplerType::dimensions() const | src/sksl/ir/SkSLType.cpp | match: exact
  ;; Initial table slot: 2369
  (func $fn_10010 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=32
    i32.load offset=32)
  ;; Function 10011
  ;; Public source: SkSL::ScalarType::bitWidth() const | src/sksl/ir/SkSLType.cpp | match: exact
  ;; Initial table slot: 2386
  (func $fn_10011 (type 1) (param i32) (result i32)
    local.get 0
    i32.load8_s offset=31)
  ;; Function 10012
  ;; Public source: SkSL::MatrixType::slotCount() const | src/sksl/ir/SkSLType.cpp | match: exact
  ;; Initial table slot: 2362
  (func $fn_10012 (type 1) (param i32) (result i32)
    local.get 0
    i32.load8_s offset=37
    local.get 0
    i32.load8_s offset=36
    i32.mul)
  ;; Function 10013
  ;; Public source: SkSL::MatrixType::rows() const | src/sksl/ir/SkSLType.cpp | match: exact
  ;; Initial table slot: 2361
  (func $fn_10013 (type 1) (param i32) (result i32)
    local.get 0
    i32.load8_s offset=37)
  ;; Function 10014
  ;; Public source: SkSL::MatrixType::isAllowedInES2() const | src/sksl/ir/SkSLType.cpp | match: exact
  ;; Initial table slot: 2358
  (func $fn_10014 (type 1) (param i32) (result i32)
    local.get 0
    i32.load8_u offset=36
    local.get 0
    i32.load8_u offset=37
    i32.eq)
  ;; Function 10015
  ;; Public source: SkSL::LiteralType::isOrContainsBool() const | src/sksl/ir/SkSLType.cpp | match: exact
  ;; Initial table slot: 2356
  (func $fn_10015 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=32
    local.tee 0
    local.get 0
    i32.load
    i32.load offset=32
    call_indirect (type 1)
    i32.const 3
    i32.eq)
  ;; Function 10016
  ;; Public source: SkSL::LiteralType::maximumValue() const | src/sksl/ir/SkSLType.cpp | match: exact
  ;; Initial table slot: 2349
  (func $fn_10016 (type 28) (param i32) (result f64)
    local.get 0
    i32.load offset=32
    local.tee 0
    local.get 0
    i32.load
    i32.load offset=60
    call_indirect (type 28))
  ;; Function 10017
  ;; Public source: SkSL::LiteralType::minimumValue() const | src/sksl/ir/SkSLType.cpp | match: exact
  ;; Initial table slot: 2348
  (func $fn_10017 (type 28) (param i32) (result f64)
    local.get 0
    i32.load offset=32
    local.tee 0
    local.get 0
    i32.load
    i32.load offset=56
    call_indirect (type 28))
  ;; Function 10018
  ;; Public source: SkSL::GenericType::coercibleTypes() const | src/sksl/ir/SkSLType.cpp | match: exact
  ;; Initial table slot: 2342
  (func $fn_10018 (type 2) (param i32 i32)
    local.get 0
    local.get 1
    i32.load offset=72
    i32.store offset=4
    local.get 0
    local.get 1
    i32.const 32
    i32.add
    i32.store)
  ;; Function 10019
  ;; Public source: SkSL::GenericType::slotType(unsigned long) const | src/sksl/ir/SkSLType.cpp | match: exact
  ;; Initial table slot: 2341
  (func $fn_10019 (type 3) (param i32 i32) (result i32)
    local.get 0
    i32.load offset=68)
  ;; Function 10020
  ;; Public source: SkSL::ArrayType::isOrContainsUnsizedArray() const | src/sksl/ir/SkSLType.cpp | match: exact
  ;; Initial table slot: 2337
  (func $fn_10020 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=36
    i32.const -1
    i32.eq
    if  ;; label = @1
      i32.const 1
      return
    end
    local.get 0
    i32.load offset=32
    local.tee 0
    local.get 0
    i32.load
    i32.load offset=144
    call_indirect (type 1))
  ;; Function 10021
  ;; Initial table slot: 2334
  (func $fn_10021 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=36
    i32.const -1
    i32.eq)
  ;; Function 10022
  ;; Public source: SkSL::ArrayType::slotType(unsigned long) const | src/sksl/ir/SkSLType.cpp | match: exact
  ;; Initial table slot: 2332
  (func $fn_10022 (type 3) (param i32 i32) (result i32)
    local.get 0
    i32.load offset=32
    local.tee 0
    local.get 1
    local.get 0
    local.get 0
    i32.load
    i32.load offset=64
    call_indirect (type 1)
    i32.rem_u
    local.get 0
    i32.load
    i32.load offset=68
    call_indirect (type 3))
  ;; Function 10023
  ;; Initial table slot: 2331
  (func $fn_10023 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=36
    local.get 0
    i32.load offset=32
    local.tee 0
    local.get 0
    i32.load
    i32.load offset=64
    call_indirect (type 1)
    i32.mul)
  ;; Function 10024
  ;; Initial table slot: 2330
  (func $fn_10024 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=36)
  ;; Function 10025
  ;; Public source: SkSL::ArrayType::matches(SkSL::Type const&) const | src/sksl/ir/SkSLType.cpp | match: exact
  ;; Initial table slot: 2328
  (func $fn_10025 (type 3) (param i32 i32) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=24
      call_indirect (type 1)
      local.tee 1
      local.get 1
      i32.load
      i32.load offset=112
      call_indirect (type 1)
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=36
      local.get 1
      local.get 1
      i32.load
      i32.load offset=48
      call_indirect (type 1)
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=32
      local.tee 0
      local.get 1
      local.get 1
      i32.load
      i32.load offset=40
      call_indirect (type 1)
      local.get 0
      i32.load
      i32.load offset=28
      call_indirect (type 3)
      local.set 2
    end
    local.get 2)
  ;; Function 10026
  ;; Initial table slot: 2327
  (func $fn_10026 (type 3) (param i32 i32) (result i32)
    local.get 0
    i32.load offset=32
    local.tee 0
    local.get 1
    local.get 0
    i32.load
    i32.load offset=20
    call_indirect (type 3))
  ;; Function 10027
  ;; Initial table slot: 2325
  (func $fn_10027 (type 1) (param i32) (result i32)
    local.get 0
    i32.load8_u offset=40)
  ;; Function 10028
  ;; Public source: SkSL::AliasType::textureAccess() const | src/sksl/ir/SkSLType.cpp | match: exact
  ;; Initial table slot: 2320
  (func $fn_10028 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=32
    local.tee 0
    local.get 0
    i32.load
    i32.load offset=132
    call_indirect (type 1))
  ;; Function 10029
  ;; Public source: SkSL::AliasType::isMultisampled() const | src/sksl/ir/SkSLType.cpp | match: exact
  ;; Initial table slot: 2319
  (func $fn_10029 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=32
    local.tee 0
    local.get 0
    i32.load
    i32.load offset=128
    call_indirect (type 1))
  ;; Function 10030
  ;; Public source: SkSL::AliasType::isInterfaceBlock() const | src/sksl/ir/SkSLType.cpp | match: exact
  ;; Initial table slot: 2318
  (func $fn_10030 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=32
    local.tee 0
    local.get 0
    i32.load
    i32.load offset=124
    call_indirect (type 1))
  ;; Function 10031
  ;; Public source: SkSL::AliasType::isStruct() const | src/sksl/ir/SkSLType.cpp | match: exact
  ;; Initial table slot: 2317
  (func $fn_10031 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=32
    local.tee 0
    local.get 0
    i32.load
    i32.load offset=120
    call_indirect (type 1))
  ;; Function 10032
  ;; Public source: SkSL::AliasType::isUnsizedArray() const | src/sksl/ir/SkSLType.cpp | match: exact
  ;; Initial table slot: 2316
  (func $fn_10032 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=32
    local.tee 0
    local.get 0
    i32.load
    i32.load offset=116
    call_indirect (type 1))
  ;; Function 10033
  ;; Public source: SkSL::AliasType::isArray() const | src/sksl/ir/SkSLType.cpp | match: exact
  ;; Initial table slot: 2315
  (func $fn_10033 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=32
    local.tee 0
    local.get 0
    i32.load
    i32.load offset=112
    call_indirect (type 1))
  ;; Function 10034
  ;; Public source: SkSL::AliasType::isMatrix() const | src/sksl/ir/SkSLType.cpp | match: exact
  ;; Initial table slot: 2314
  (func $fn_10034 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=32
    local.tee 0
    local.get 0
    i32.load
    i32.load offset=108
    call_indirect (type 1))
  ;; Function 10035
  ;; Public source: SkSL::AliasType::isVector() const | src/sksl/ir/SkSLType.cpp | match: exact
  ;; Initial table slot: 2313
  (func $fn_10035 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=32
    local.tee 0
    local.get 0
    i32.load
    i32.load offset=104
    call_indirect (type 1))
  ;; Function 10036
  ;; Public source: SkSL::AliasType::isLiteral() const | src/sksl/ir/SkSLType.cpp | match: exact
  ;; Initial table slot: 2312
  (func $fn_10036 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=32
    local.tee 0
    local.get 0
    i32.load
    i32.load offset=96
    call_indirect (type 1))
  ;; Function 10037
  ;; Public source: SkSL::AliasType::isScalar() const | src/sksl/ir/SkSLType.cpp | match: exact
  ;; Initial table slot: 2311
  (func $fn_10037 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=32
    local.tee 0
    local.get 0
    i32.load
    i32.load offset=92
    call_indirect (type 1))
  ;; Function 10038
  ;; Public source: SkSL::AliasType::isArrayedTexture() const | src/sksl/ir/SkSLType.cpp | match: exact
  ;; Initial table slot: 2310
  (func $fn_10038 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=32
    local.tee 0
    local.get 0
    i32.load
    i32.load offset=88
    call_indirect (type 1))
  ;; Function 10039
  ;; Public source: SkSL::AliasType::isDepth() const | src/sksl/ir/SkSLType.cpp | match: exact
  ;; Initial table slot: 2309
  (func $fn_10039 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=32
    local.tee 0
    local.get 0
    i32.load
    i32.load offset=84
    call_indirect (type 1))
  ;; Function 10040
  ;; Public source: SkSL::AliasType::dimensions() const | src/sksl/ir/SkSLType.cpp | match: exact
  ;; Initial table slot: 2308
  (func $fn_10040 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=32
    local.tee 0
    local.get 0
    i32.load
    i32.load offset=80
    call_indirect (type 1))
  ;; Function 10041
  ;; Public source: SkSL::AliasType::coercibleTypes() const | src/sksl/ir/SkSLType.cpp | match: exact
  ;; Initial table slot: 2307
  (func $fn_10041 (type 2) (param i32 i32)
    local.get 0
    local.get 1
    i32.load offset=32
    local.tee 0
    local.get 0
    i32.load
    i32.load offset=76
    call_indirect (type 2))
  ;; Function 10042
  ;; Public source: SkSL::AliasType::slotType(unsigned long) const | src/sksl/ir/SkSLType.cpp | match: exact
  ;; Initial table slot: 2306
  (func $fn_10042 (type 3) (param i32 i32) (result i32)
    local.get 0
    i32.load offset=32
    local.tee 0
    local.get 1
    local.get 0
    i32.load
    i32.load offset=68
    call_indirect (type 3))
  ;; Function 10043
  ;; Public source: SkSL::AliasType::slotCount() const | src/sksl/ir/SkSLType.cpp | match: exact
  ;; Initial table slot: 2305
  (func $fn_10043 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=32
    local.tee 0
    local.get 0
    i32.load
    i32.load offset=64
    call_indirect (type 1))
  ;; Function 10044
  ;; Public source: SkSL::AliasType::rows() const | src/sksl/ir/SkSLType.cpp | match: exact
  ;; Initial table slot: 2304
  (func $fn_10044 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=32
    local.tee 0
    local.get 0
    i32.load
    i32.load offset=52
    call_indirect (type 1))
  ;; Function 10045
  ;; Public source: SkSL::AliasType::columns() const | src/sksl/ir/SkSLType.cpp | match: exact
  ;; Initial table slot: 2303
  (func $fn_10045 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=32
    local.tee 0
    local.get 0
    i32.load
    i32.load offset=48
    call_indirect (type 1))
  ;; Function 10046
  ;; Public source: SkSL::AliasType::componentType() const | src/sksl/ir/SkSLType.cpp | match: exact
  ;; Initial table slot: 2302
  (func $fn_10046 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=32
    local.tee 0
    local.get 0
    i32.load
    i32.load offset=40
    call_indirect (type 1))
  ;; Function 10047
  ;; Public source: SkSL::AliasType::priority() const | src/sksl/ir/SkSLType.cpp | match: exact
  ;; Initial table slot: 2301
  (func $fn_10047 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=32
    local.tee 0
    local.get 0
    i32.load
    i32.load offset=36
    call_indirect (type 1))
  ;; Function 10048
  ;; Public source: SkSL::Type::fields() const | src/sksl/ir/SkSLType.cpp | match: likely
  ;; Initial table slot: 2275
  (func $fn_10048 (type 2) (param i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    i32.const 497
    i32.store offset=4
    local.get 0
    i32.const 56933
    i32.store
    i32.const 121252
    local.get 0
    call $fn_231
    unreachable)
  ;; Function 10049
  ;; Public source: SkSL::Type::maximumValue() const | src/sksl/ir/SkSLType.cpp | match: exact
  ;; Initial table slot: 2272
  (func $fn_10049 (type 28) (param i32) (result f64)
    f64.const inf (;=inf;))
  ;; Function 10050
  ;; Public source: SkSL::Type::minimumValue() const | src/sksl/ir/SkSLType.cpp | match: exact
  ;; Initial table slot: 2271
  (func $fn_10050 (type 28) (param i32) (result f64)
    f64.const -inf (;=-inf;))
  ;; Function 10051
  ;; Public source: SkSL::Type::matches(SkSL::Type const&) const | src/sksl/ir/SkSLType.cpp | match: exact
  ;; Initial table slot: 2264
  (func $fn_10051 (type 3) (param i32 i32) (result i32)
    local.get 0
    local.get 0
    i32.load
    i32.load offset=24
    call_indirect (type 1)
    local.get 1
    local.get 1
    i32.load
    i32.load offset=24
    call_indirect (type 1)
    i32.eq)
  ;; Function 10052
  ;; Public source: SkSL::Type::isAllowedInUniform(SkSL::Position*) const | src/sksl/ir/SkSLType.cpp | match: exact
  ;; Initial table slot: 2262
  (func $fn_10052 (type 3) (param i32 i32) (result i32)
    local.get 0
    i32.load8_u offset=28
    local.tee 0
    i32.const 15
    i32.gt_u
    i32.const 6973
    local.get 0
    i32.shr_u
    i32.or
    i32.const 1
    i32.and)
  ;; Function 10053
  ;; Public source: SkSL::FunctionReference::description(SkSL::OperatorPrecedence) const | src/sksl/ir/SkSLSymbol.cpp | match: likely
  ;; Initial table slot: 2257
  (func $fn_10053 (type 4) (param i32 i32 i32)
    local.get 0
    i32.const 2560
    i32.store16 offset=10
    local.get 0
    i32.const 80171
    i64.load align=1
    i64.store align=1
    local.get 0
    i32.const 80179
    i32.load16_u align=1
    i32.store16 offset=8 align=1)
  ;; Function 10054
  ;; Public source: SkSL::FunctionReference::clone(SkSL::Position) const | src/sksl/ir/SkSLSymbol.cpp | match: exact
  ;; Initial table slot: 2256
  (func $fn_10054 (type 3) (param i32 i32) (result i32)
    (local i32 i64)
    i32.const 20
    call $fn_245
    local.set 2
    local.get 1
    i32.load
    local.set 1
    local.get 0
    i64.load offset=12 align=4
    local.set 3
    local.get 2
    i32.const 38
    i32.store offset=8
    local.get 2
    local.get 3
    i64.store offset=12 align=4
    local.get 2
    i32.const 931720
    i32.store
    local.get 2
    local.get 1
    i32.store offset=4
    local.get 2)
  ;; Function 10055
  ;; Public source: SkSL::Expression::getConstantValue(int) const | src/sksl/SkSLInliner.cpp (shared by several files) | match: exact
  ;; Initial table slot: 2161
  (func $fn_10055 (type 4) (param i32 i32 i32)
    local.get 0
    i32.const 0
    i32.store8 offset=8
    local.get 0
    i32.const 0
    i32.store8)
  ;; Function 10056
  ;; Public source: SkSL::TypeReference::clone(SkSL::Position) const | src/sksl/ir/SkSLTypeReference.cpp | match: exact
  ;; Initial table slot: 2253
  (func $fn_10056 (type 3) (param i32 i32) (result i32)
    (local i32 i64)
    i32.const 20
    call $fn_245
    local.set 2
    local.get 1
    i32.load
    local.set 1
    local.get 0
    i64.load offset=12 align=4
    local.set 3
    local.get 2
    i32.const 49
    i32.store offset=8
    local.get 2
    local.get 3
    i64.store offset=12 align=4
    local.get 2
    i32.const 931680
    i32.store
    local.get 2
    local.get 1
    i32.store offset=4
    local.get 2)
  ;; Function 10057
  ;; Public source: SkSL::MethodReference::description(SkSL::OperatorPrecedence) const | src/sksl/ir/SkSLFieldAccess.cpp | match: exact
  ;; Initial table slot: 2251
  (func $fn_10057 (type 4) (param i32 i32 i32)
    local.get 0
    i32.const 0
    i32.store8 offset=8
    local.get 0
    i64.const 4495840822442683708
    i64.store align=4
    local.get 0
    i32.const 8
    i32.store8 offset=11)
  ;; Function 10058
  ;; Public source: SkSL::MethodReference::clone(SkSL::Position) const | src/sksl/ir/SkSLFieldAccess.cpp | match: exact
  ;; Initial table slot: 2250
  (func $fn_10058 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    i32.const 24
    call $fn_245
    local.set 2
    local.get 1
    i32.load
    local.set 5
    local.get 3
    local.get 0
    i32.load offset=16
    local.tee 1
    i32.load offset=4
    local.tee 4
    i32.store offset=12
    local.get 1
    i32.load
    i32.load offset=24
    local.set 6
    local.get 3
    local.get 4
    i32.store offset=8
    local.get 1
    local.get 3
    i32.const 8
    i32.add
    local.get 6
    call_indirect (type 3)
    local.set 1
    local.get 0
    i32.load offset=20
    local.set 4
    local.get 2
    local.get 0
    i32.load offset=12
    i32.store offset=12
    local.get 2
    i32.const 42
    i32.store offset=8
    local.get 2
    local.get 5
    i32.store offset=4
    local.get 2
    local.get 4
    i32.store offset=20
    local.get 2
    local.get 1
    i32.store offset=16
    local.get 2
    i32.const 931640
    i32.store
    local.get 3
    i32.const 16
    i32.add
    global.set 0
    local.get 2)
  ;; Function 10059
  ;; Public source: SkSL::FieldAccess::clone(SkSL::Position) const | src/sksl/ir/SkSLFieldAccess.cpp | match: exact
  ;; Initial table slot: 2246
  (func $fn_10059 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    local.get 0
    i32.load offset=24
    local.tee 3
    i32.load offset=4
    local.tee 4
    i32.store offset=8
    local.get 3
    i32.load
    i32.load offset=24
    local.set 5
    local.get 2
    local.get 4
    i32.store offset=4
    local.get 3
    local.get 2
    i32.const 4
    i32.add
    local.get 5
    call_indirect (type 3)
    local.set 4
    local.get 0
    i32.load8_u offset=20
    local.set 5
    local.get 0
    i32.load offset=16
    local.set 3
    i32.const 28
    call $fn_245
    local.set 0
    local.get 1
    i32.load
    local.set 1
    local.get 2
    i32.const 8
    i32.add
    local.get 4
    i32.load offset=12
    local.tee 6
    local.get 6
    i32.load
    i32.load offset=72
    call_indirect (type 2)
    local.get 2
    i32.load offset=12
    local.get 3
    i32.le_u
    if  ;; label = @1
      unreachable
    end
    local.get 0
    local.get 2
    i32.load offset=8
    local.get 3
    i32.const 72
    i32.mul
    i32.add
    i32.load offset=68
    i32.store offset=12
    local.get 0
    i32.const 37
    i32.store offset=8
    local.get 0
    local.get 1
    i32.store offset=4
    local.get 0
    local.get 4
    i32.store offset=24
    local.get 0
    local.get 5
    i32.store8 offset=20
    local.get 0
    local.get 3
    i32.store offset=16
    local.get 0
    i32.const 931600
    i32.store
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    local.get 0)
  ;; Function 10060
  ;; Public source: SkSL::simplify_componentwise(SkSL::Context const&, SkSL::Position, SkSL::Expression const&, SkSL::Operator, SkSL::Expression const&)::$_3::__invoke(double, double) | src/sksl/SkSLConstantFolder.cpp | match: exact
  ;; Initial table slot: 2243
  (func $fn_10060 (type 62) (param f64 f64) (result f64)
    local.get 0
    local.get 1
    f64.div)
  ;; Function 10061
  ;; Public source: SkSL::simplify_componentwise(SkSL::Context const&, SkSL::Position, SkSL::Expression const&, SkSL::Operator, SkSL::Expression const&)::$_2::__invoke(double, double) | src/sksl/SkSLConstantFolder.cpp | match: exact
  ;; Initial table slot: 2242
  (func $fn_10061 (type 62) (param f64 f64) (result f64)
    local.get 0
    local.get 1
    f64.mul)
  ;; Function 10062
  ;; Public source: SkSL::simplify_componentwise(SkSL::Context const&, SkSL::Position, SkSL::Expression const&, SkSL::Operator, SkSL::Expression const&)::$_1::__invoke(double, double) | src/sksl/SkSLConstantFolder.cpp | match: exact
  ;; Initial table slot: 2241
  (func $fn_10062 (type 62) (param f64 f64) (result f64)
    local.get 0
    local.get 1
    f64.sub)
  ;; Function 10063
  ;; Public source: SkSL::simplify_componentwise(SkSL::Context const&, SkSL::Position, SkSL::Expression const&, SkSL::Operator, SkSL::Expression const&)::$_0::__invoke(double, double) | src/sksl/SkSLConstantFolder.cpp | match: exact
  ;; Initial table slot: 2240
  (func $fn_10063 (type 62) (param f64 f64) (result f64)
    local.get 0
    local.get 1
    f64.add)
  ;; Function 10064
  ;; Public source: SkSL::PrefixExpression::clone(SkSL::Position) const | src/sksl/ir/SkSLPrefixExpression.cpp | match: exact
  ;; Initial table slot: 2238
  (func $fn_10064 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    i32.load8_u offset=16
    local.set 4
    local.get 2
    local.get 0
    i32.load offset=20
    local.tee 0
    i32.load offset=4
    local.tee 3
    i32.store offset=12
    local.get 0
    i32.load
    i32.load offset=24
    local.set 5
    local.get 2
    local.get 3
    i32.store offset=8
    local.get 0
    local.get 2
    i32.const 8
    i32.add
    local.get 5
    call_indirect (type 3)
    local.set 3
    i32.const 24
    call $fn_245
    local.set 0
    local.get 1
    i32.load
    local.set 1
    local.get 0
    local.get 3
    i32.load offset=12
    i32.store offset=12
    local.get 0
    i32.const 45
    i32.store offset=8
    local.get 0
    local.get 1
    i32.store offset=4
    local.get 0
    local.get 3
    i32.store offset=20
    local.get 0
    local.get 4
    i32.store8 offset=16
    local.get 0
    i32.const 931544
    i32.store
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    local.get 0)
  ;; Function 10065
  ;; Public source: SkSL::PrefixExpression::~PrefixExpression() | match: likely
  ;; Initial table slot: 2237
  (func $fn_10065 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.load offset=20
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=20
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0
    call $fn_606)
  ;; Function 10066
  ;; Public source: SkSL::PrefixExpression::~PrefixExpression() | src/sksl/ir/SkSLPrefixExpression.cpp | match: exact
  ;; Initial table slot: 2236
  (func $fn_10066 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=20
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=20
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0)
  ;; Function 10067
  ;; Public source: SkSL::PrefixExpression::description(SkSL::OperatorPrecedence) const | src/sksl/ir/SkSLPrefixExpression.cpp | match: exact
  ;; Initial table slot: 2239
  (func $fn_10067 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 96
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    local.get 2
    i32.const 4
    i32.lt_u
    local.tee 5
    i32.store8 offset=63
    block  ;; label = @1
      local.get 2
      i32.const 3
      i32.gt_u
      br_if 0 (;@1;)
      local.get 5
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.const 52
      i32.add
      i32.const 111612
      local.get 5
      memory.copy
    end
    local.get 3
    i32.const 52
    i32.add
    local.get 5
    i32.or
    i32.const 0
    i32.store8
    local.get 3
    local.get 1
    i32.load8_u offset=16
    i32.store8 offset=31
    local.get 3
    i32.const 32
    i32.add
    local.get 3
    i32.const 31
    i32.add
    call $fn_722
    local.get 3
    i32.load offset=36
    local.tee 4
    i32.const 2147483640
    i32.lt_u
    if  ;; label = @1
      local.get 3
      i32.load offset=32
      local.set 7
      block  ;; label = @2
        block  ;; label = @3
          local.get 4
          i32.const 11
          i32.ge_u
          if  ;; label = @4
            local.get 4
            i32.const 7
            i32.or
            local.tee 8
            i32.const 1
            i32.add
            call $allocate_or_abort_207
            local.set 6
            local.get 3
            local.get 8
            i32.const 2147483647
            i32.sub
            i32.store offset=48
            local.get 3
            local.get 6
            i32.store offset=40
            local.get 3
            local.get 4
            i32.store offset=44
            br 1 (;@3;)
          end
          local.get 3
          local.get 4
          i32.store8 offset=51
          local.get 3
          i32.const 40
          i32.add
          local.set 6
          local.get 4
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 6
        local.get 7
        local.get 4
        memory.copy
      end
      local.get 4
      local.get 6
      i32.add
      i32.const 0
      i32.store8
      local.get 3
      local.get 3
      i32.const 52
      i32.add
      local.get 3
      i32.load offset=40
      local.get 3
      i32.const 40
      i32.add
      local.get 3
      i32.load8_s offset=51
      local.tee 4
      i32.const 0
      i32.lt_s
      local.tee 6
      select
      local.get 3
      i32.load offset=44
      local.get 4
      local.get 6
      select
      call $fn_212
      local.tee 4
      i32.load offset=8
      i32.store offset=72
      local.get 3
      local.get 4
      i64.load align=4
      i64.store offset=64
      local.get 4
      i64.const 0
      i64.store align=4
      local.get 4
      i32.const 0
      i32.store offset=8
      local.get 3
      i32.const 16
      i32.add
      local.tee 4
      local.get 1
      i32.load offset=20
      local.tee 1
      i32.const 3
      local.get 1
      i32.load
      i32.load offset=28
      call_indirect (type 4)
      local.get 3
      local.get 3
      i32.const -64
      i32.sub
      local.get 3
      i32.load offset=16
      local.get 4
      local.get 3
      i32.load8_s offset=27
      local.tee 1
      i32.const 0
      i32.lt_s
      local.tee 4
      select
      local.get 3
      i32.load offset=20
      local.get 1
      local.get 4
      select
      call $fn_212
      local.tee 1
      i32.load offset=8
      i32.store offset=88
      local.get 3
      local.get 1
      i64.load align=4
      i64.store offset=80
      local.get 1
      i64.const 0
      i64.store align=4
      local.get 1
      i32.const 0
      i32.store offset=8
      local.get 3
      local.get 5
      i32.store8 offset=15
      i32.const 0
      local.set 1
      local.get 2
      i32.const 3
      i32.le_u
      if  ;; label = @2
        local.get 5
        if  ;; label = @3
          local.get 3
          i32.const 4
          i32.add
          i32.const 111313
          local.get 5
          memory.copy
        end
        local.get 3
        i32.load8_u offset=15
        local.set 1
      end
      local.get 3
      i32.const 4
      i32.add
      local.tee 2
      local.get 5
      i32.or
      i32.const 0
      i32.store8
      local.get 0
      local.get 3
      i32.const 80
      i32.add
      local.get 3
      i32.load offset=4
      local.get 2
      local.get 1
      i32.extend8_s
      i32.const 0
      i32.lt_s
      local.tee 2
      select
      local.get 3
      i32.load offset=8
      local.get 1
      local.get 2
      select
      call $fn_212
      local.tee 1
      i64.load align=4
      i64.store align=4
      local.get 0
      local.get 1
      i32.load offset=8
      i32.store offset=8
      local.get 1
      i64.const 0
      i64.store align=4
      local.get 1
      i32.const 0
      i32.store offset=8
      local.get 3
      i32.load8_s offset=15
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 3
        i32.load offset=12
        drop
        local.get 3
        i32.load offset=4
        call $free
      end
      local.get 3
      i32.load8_s offset=91
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 3
        i32.load offset=88
        drop
        local.get 3
        i32.load offset=80
        call $free
      end
      local.get 3
      i32.load8_s offset=27
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 3
        i32.load offset=24
        drop
        local.get 3
        i32.load offset=16
        call $free
      end
      local.get 3
      i32.load8_s offset=75
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 3
        i32.load offset=72
        drop
        local.get 3
        i32.load offset=64
        call $free
      end
      local.get 3
      i32.load8_s offset=51
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 3
        i32.load offset=48
        drop
        local.get 3
        i32.load offset=40
        call $free
      end
      local.get 3
      i32.load8_s offset=63
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 3
        i32.load offset=60
        drop
        local.get 3
        i32.load offset=52
        call $free
      end
      local.get 3
      i32.const 96
      i32.add
      global.set 0
      return
    end
    call $fn_225
    unreachable)
  ;; Function 10068
  ;; Public source: SkSL::ConstructorArray::clone(SkSL::Position) const | src/sksl/ir/SkSLConstructorArray.cpp | match: exact
  ;; Initial table slot: 2235
  (func $fn_10068 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    i32.load offset=12
    local.set 3
    local.get 2
    i32.const 12
    i32.add
    local.tee 4
    local.get 0
    i32.const 16
    i32.add
    call $fn_2061
    local.get 1
    local.get 3
    local.get 4
    call $fn_2058
    local.get 2
    i32.load offset=24
    local.tee 1
    if  ;; label = @1
      local.get 2
      i32.load offset=20
      local.tee 0
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      local.set 4
      loop  ;; label = @2
        local.get 0
        i32.load
        local.set 1
        local.get 0
        i32.const 0
        i32.store
        local.get 1
        if  ;; label = @3
          local.get 1
          local.get 1
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        local.get 0
        i32.const 4
        i32.add
        local.tee 0
        local.get 4
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 2
    i32.load8_u offset=28
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 2
      i32.load offset=20
      call $free_if_nonzero_208
    end
    local.get 2
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 10069
  ;; Public source: SkSL::ConstructorArrayCast::clone(SkSL::Position) const | src/sksl/ir/SkSLConstructorArrayCast.cpp | match: exact
  ;; Initial table slot: 2233
  (func $fn_10069 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    i32.load offset=12
    local.set 4
    local.get 2
    local.get 0
    i32.load offset=16
    local.tee 0
    i32.load offset=4
    local.tee 3
    i32.store offset=12
    local.get 0
    i32.load
    i32.load offset=24
    local.set 5
    local.get 2
    local.get 3
    i32.store offset=8
    local.get 0
    local.get 2
    i32.const 8
    i32.add
    local.get 5
    call_indirect (type 3)
    local.set 3
    i32.const 20
    call $fn_245
    local.set 0
    local.get 1
    i32.load
    local.set 1
    local.get 0
    local.get 3
    i32.store offset=16
    local.get 0
    local.get 4
    i32.store offset=12
    local.get 0
    i32.const 28
    i32.store offset=8
    local.get 0
    local.get 1
    i32.store offset=4
    local.get 0
    i32.const 931448
    i32.store
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    local.get 0)
  ;; Function 10070
  ;; Public source: SkSL::ConstructorCompoundCast::clone(SkSL::Position) const | src/sksl/ir/SkSLConstructorCompoundCast.cpp | match: exact
  ;; Initial table slot: 2231
  (func $fn_10070 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    i32.load offset=12
    local.set 4
    local.get 2
    local.get 0
    i32.load offset=16
    local.tee 0
    i32.load offset=4
    local.tee 3
    i32.store offset=12
    local.get 0
    i32.load
    i32.load offset=24
    local.set 5
    local.get 2
    local.get 3
    i32.store offset=8
    local.get 0
    local.get 2
    i32.const 8
    i32.add
    local.get 5
    call_indirect (type 3)
    local.set 3
    i32.const 20
    call $fn_245
    local.set 0
    local.get 1
    i32.load
    local.set 1
    local.get 0
    local.get 3
    i32.store offset=16
    local.get 0
    local.get 4
    i32.store offset=12
    local.get 0
    i32.const 30
    i32.store offset=8
    local.get 0
    local.get 1
    i32.store offset=4
    local.get 0
    i32.const 931400
    i32.store
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    local.get 0)
  ;; Function 10071
  ;; Public source: SkSL::ConstructorDiagonalMatrix::clone(SkSL::Position) const | src/sksl/ir/SkSLConstructorDiagonalMatrix.cpp | match: exact
  ;; Initial table slot: 2229
  (func $fn_10071 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    i32.load offset=12
    local.set 4
    local.get 2
    local.get 0
    i32.load offset=16
    local.tee 0
    i32.load offset=4
    local.tee 3
    i32.store offset=12
    local.get 0
    i32.load
    i32.load offset=24
    local.set 5
    local.get 2
    local.get 3
    i32.store offset=8
    local.get 0
    local.get 2
    i32.const 8
    i32.add
    local.get 5
    call_indirect (type 3)
    local.set 3
    i32.const 20
    call $fn_245
    local.set 0
    local.get 1
    i32.load
    local.set 1
    local.get 0
    local.get 3
    i32.store offset=16
    local.get 0
    local.get 4
    i32.store offset=12
    local.get 0
    i32.const 31
    i32.store offset=8
    local.get 0
    local.get 1
    i32.store offset=4
    local.get 0
    i32.const 931352
    i32.store
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    local.get 0)
  ;; Function 10072
  ;; Public source: SkSL::ConstructorDiagonalMatrix::getConstantValue(int) const | src/sksl/ir/SkSLConstructorDiagonalMatrix.cpp | match: exact
  ;; Initial table slot: 2228
  (func $fn_10072 (type 4) (param i32 i32 i32)
    (local i32 i32)
    local.get 2
    local.get 1
    i32.load offset=12
    local.tee 3
    local.get 3
    i32.load
    i32.load offset=52
    call_indirect (type 1)
    local.tee 3
    i32.div_s
    local.tee 4
    local.get 2
    local.get 3
    local.get 4
    i32.mul
    i32.sub
    i32.eq
    if  ;; label = @1
      local.get 0
      local.get 1
      i32.load offset=16
      local.tee 0
      i32.const 0
      local.get 0
      i32.load
      i32.load offset=20
      call_indirect (type 4)
      return
    end
    local.get 0
    i32.const 1
    i32.store8 offset=8
    local.get 0
    i64.const 0
    i64.store)
  ;; Function 10073
  ;; Public source: SkSL::ConstructorCompound::clone(SkSL::Position) const | src/sksl/codegen/SkSLSPIRVCodeGenerator.cpp (shared by several files) | match: exact
  ;; Initial table slot: 2222
  (func $fn_10073 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    i32.load offset=12
    local.set 3
    local.get 2
    i32.const 12
    i32.add
    local.tee 4
    local.get 0
    i32.const 16
    i32.add
    call $fn_2061
    local.get 1
    local.get 3
    local.get 4
    call $fn_5463
    local.get 2
    i32.load offset=24
    local.tee 1
    if  ;; label = @1
      local.get 2
      i32.load offset=20
      local.tee 0
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      local.set 4
      loop  ;; label = @2
        local.get 0
        i32.load
        local.set 1
        local.get 0
        i32.const 0
        i32.store
        local.get 1
        if  ;; label = @3
          local.get 1
          local.get 1
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        local.get 0
        i32.const 4
        i32.add
        local.tee 0
        local.get 4
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 2
    i32.load8_u offset=28
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 2
      i32.load offset=20
      call $free_if_nonzero_208
    end
    local.get 2
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 10074
  ;; Public source: SkSL::MultiArgumentConstructor::~MultiArgumentConstructor() | src/sksl/codegen/SkSLSPIRVCodeGenerator.cpp (shared by several files) | match: exact
  ;; Initial table slot: 2218
  (func $fn_10074 (type 1) (param i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    i32.const 931304
    i32.store
    local.get 0
    i32.load offset=28
    local.tee 1
    if  ;; label = @1
      local.get 0
      i32.load offset=24
      local.tee 2
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      local.set 3
      loop  ;; label = @2
        local.get 2
        i32.load
        local.set 1
        local.get 2
        i32.const 0
        i32.store
        local.get 1
        if  ;; label = @3
          local.get 1
          local.get 1
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        local.get 2
        i32.const 4
        i32.add
        local.tee 2
        local.get 3
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load8_u offset=32
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=24
      call $free_if_nonzero_208
    end
    local.get 0)
  ;; Function 10075
  ;; Public source: SkSL::ConstructorSplat::clone(SkSL::Position) const | src/sksl/ir/SkSLConstructorSplat.cpp | match: exact
  ;; Initial table slot: 2214
  (func $fn_10075 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    i32.load offset=12
    local.set 4
    local.get 2
    local.get 0
    i32.load offset=16
    local.tee 0
    i32.load offset=4
    local.tee 3
    i32.store offset=12
    local.get 0
    i32.load
    i32.load offset=24
    local.set 5
    local.get 2
    local.get 3
    i32.store offset=8
    local.get 0
    local.get 2
    i32.const 8
    i32.add
    local.get 5
    call_indirect (type 3)
    local.set 3
    i32.const 20
    call $fn_245
    local.set 0
    local.get 1
    i32.load
    local.set 1
    local.get 0
    local.get 3
    i32.store offset=16
    local.get 0
    local.get 4
    i32.store offset=12
    local.get 0
    i32.const 34
    i32.store offset=8
    local.get 0
    local.get 1
    i32.store offset=4
    local.get 0
    i32.const 931208
    i32.store
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    local.get 0)
  ;; Function 10076
  ;; Public source: SkSL::ConstructorSplat::getConstantValue(int) const | src/sksl/ir/SkSLConstructorSplat.cpp | match: exact
  ;; Initial table slot: 2213
  (func $fn_10076 (type 4) (param i32 i32 i32)
    local.get 0
    local.get 1
    i32.load offset=16
    local.tee 0
    i32.const 0
    local.get 0
    i32.load
    i32.load offset=20
    call_indirect (type 4))
  ;; Function 10077
  ;; Public source: SkSL::BinaryExpression::~BinaryExpression() | match: likely
  ;; Initial table slot: 2206
  (func $fn_10077 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.load offset=24
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=24
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0
    i32.load offset=16
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=16
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0
    call $fn_606)
  ;; Function 10078
  ;; Public source: SkSL::BinaryExpression::~BinaryExpression() | src/sksl/ir/SkSLBinaryExpression.cpp | match: exact
  ;; Initial table slot: 2205
  (func $fn_10078 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=24
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=24
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0
    i32.load offset=16
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=16
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0)
  ;; Function 10079
  ;; Public source: SkSL::BinaryExpression::description(SkSL::OperatorPrecedence) const | src/sksl/ir/SkSLBinaryExpression.cpp | match: exact
  ;; Initial table slot: 2208
  (func $fn_10079 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 112
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    local.get 1
    i32.load8_u offset=20
    i32.store8 offset=96
    local.get 3
    local.get 3
    i32.const 96
    i32.add
    call $fn_3425
    local.tee 5
    local.get 2
    i32.ge_u
    local.tee 4
    i32.store8 offset=63
    block  ;; label = @1
      local.get 2
      local.get 5
      i32.gt_u
      local.tee 7
      br_if 0 (;@1;)
      local.get 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.const 52
      i32.add
      i32.const 111612
      local.get 4
      memory.copy
    end
    local.get 3
    i32.const 52
    i32.add
    local.tee 2
    local.get 4
    i32.or
    i32.const 0
    i32.store8
    local.get 3
    i32.const 40
    i32.add
    local.tee 6
    local.get 1
    i32.load offset=16
    local.tee 8
    local.get 5
    local.get 8
    i32.load
    i32.load offset=28
    call_indirect (type 4)
    local.get 3
    local.get 2
    local.get 3
    i32.load offset=40
    local.get 6
    local.get 3
    i32.load8_s offset=51
    local.tee 2
    i32.const 0
    i32.lt_s
    local.tee 6
    select
    local.get 3
    i32.load offset=44
    local.get 2
    local.get 6
    select
    call $fn_212
    local.tee 2
    i32.load offset=8
    i32.store offset=72
    local.get 3
    local.get 2
    i64.load align=4
    i64.store offset=64
    local.get 2
    i64.const 0
    i64.store align=4
    local.get 2
    i32.const 0
    i32.store offset=8
    local.get 3
    local.get 1
    i32.load8_u offset=20
    i32.store8 offset=39
    local.get 3
    i32.load8_u offset=39
    local.tee 2
    i32.const 35
    i32.ge_u
    if  ;; label = @1
      unreachable
    end
    local.get 3
    local.get 3
    i32.const -64
    i32.sub
    local.get 2
    i32.const 2
    i32.shl
    i32.const 930984
    i32.add
    i32.load
    local.tee 2
    local.get 2
    call $fn_218
    call $fn_212
    local.tee 2
    i32.load offset=8
    i32.store offset=88
    local.get 3
    local.get 2
    i64.load align=4
    i64.store offset=80
    local.get 2
    i64.const 0
    i64.store align=4
    local.get 2
    i32.const 0
    i32.store offset=8
    local.get 3
    i32.const 24
    i32.add
    local.tee 2
    local.get 1
    i32.load offset=24
    local.tee 1
    local.get 5
    local.get 1
    i32.load
    i32.load offset=28
    call_indirect (type 4)
    local.get 3
    local.get 3
    i32.const 80
    i32.add
    local.get 3
    i32.load offset=24
    local.get 2
    local.get 3
    i32.load8_s offset=35
    local.tee 1
    i32.const 0
    i32.lt_s
    local.tee 2
    select
    local.get 3
    i32.load offset=28
    local.get 1
    local.get 2
    select
    call $fn_212
    local.tee 1
    i32.const 8
    i32.add
    local.tee 2
    i32.load
    i32.store offset=104
    local.get 3
    local.get 1
    i64.load align=4
    i64.store offset=96
    local.get 1
    i64.const 0
    i64.store align=4
    local.get 2
    i32.const 0
    i32.store
    local.get 3
    local.get 4
    i32.store8 offset=23
    i32.const 0
    local.set 1
    local.get 7
    i32.eqz
    if  ;; label = @1
      local.get 4
      if  ;; label = @2
        local.get 3
        i32.const 12
        i32.add
        i32.const 111313
        local.get 4
        memory.copy
      end
      local.get 3
      i32.load offset=16
      local.set 2
      local.get 3
      i32.load8_u offset=23
      local.set 1
    end
    local.get 4
    local.get 3
    i32.const 12
    i32.add
    local.tee 5
    i32.or
    i32.const 0
    i32.store8
    local.get 0
    local.get 3
    i32.const 96
    i32.add
    local.get 3
    i32.load offset=12
    local.get 5
    local.get 1
    i32.extend8_s
    i32.const 0
    i32.lt_s
    local.tee 4
    select
    local.get 2
    local.get 1
    i32.const 255
    i32.and
    local.get 4
    select
    call $fn_212
    local.tee 1
    i64.load align=4
    i64.store align=4
    local.get 0
    local.get 1
    i32.load offset=8
    i32.store offset=8
    local.get 1
    i64.const 0
    i64.store align=4
    local.get 1
    i32.const 0
    i32.store offset=8
    local.get 3
    i32.load8_s offset=23
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 3
      i32.load offset=20
      drop
      local.get 3
      i32.load offset=12
      call $free
    end
    local.get 3
    i32.load8_s offset=107
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 3
      i32.load offset=104
      drop
      local.get 3
      i32.load offset=96
      call $free
    end
    local.get 3
    i32.load8_s offset=35
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 3
      i32.load offset=32
      drop
      local.get 3
      i32.load offset=24
      call $free
    end
    local.get 3
    i32.load8_s offset=91
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 3
      i32.load offset=88
      drop
      local.get 3
      i32.load offset=80
      call $free
    end
    local.get 3
    i32.load8_s offset=75
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 3
      i32.load offset=72
      drop
      local.get 3
      i32.load offset=64
      call $free
    end
    local.get 3
    i32.load8_s offset=51
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 3
      i32.load offset=48
      drop
      local.get 3
      i32.load offset=40
      call $free
    end
    local.get 3
    i32.load8_s offset=63
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 3
      i32.load offset=60
      drop
      local.get 3
      i32.load offset=52
      call $free
    end
    local.get 3
    i32.const 112
    i32.add
    global.set 0)
  ;; Function 10080
  ;; Public source: SkSL::BinaryExpression::clone(SkSL::Position) const | src/sksl/ir/SkSLBinaryExpression.cpp | match: exact
  ;; Initial table slot: 2207
  (func $fn_10080 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    local.get 0
    i32.load offset=16
    local.tee 3
    i32.load offset=4
    local.tee 4
    i32.store offset=12
    local.get 3
    i32.load
    i32.load offset=24
    local.set 5
    local.get 2
    local.get 4
    i32.store offset=8
    local.get 3
    local.get 2
    i32.const 8
    i32.add
    local.get 5
    call_indirect (type 3)
    local.set 4
    local.get 0
    i32.load8_u offset=20
    local.set 5
    local.get 2
    local.get 0
    i32.load offset=24
    local.tee 3
    i32.load offset=4
    local.tee 6
    i32.store offset=12
    local.get 3
    i32.load
    i32.load offset=24
    local.set 7
    local.get 2
    local.get 6
    i32.store offset=4
    local.get 3
    local.get 2
    i32.const 4
    i32.add
    local.get 7
    call_indirect (type 3)
    local.set 3
    local.get 0
    i32.load offset=12
    local.set 6
    i32.const 28
    call $fn_245
    local.set 0
    local.get 1
    i32.load
    local.set 1
    local.get 0
    local.get 6
    i32.store offset=12
    local.get 0
    i32.const 25
    i32.store offset=8
    local.get 0
    local.get 1
    i32.store offset=4
    local.get 0
    local.get 3
    i32.store offset=24
    local.get 0
    local.get 5
    i32.store8 offset=20
    local.get 0
    local.get 4
    i32.store offset=16
    local.get 0
    i32.const 931168
    i32.store
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    local.get 0)
  ;; Function 10081
  ;; Public source: SkSL::Analysis::HasSideEffects(SkSL::Expression const&)::HasSideEffectsVisitor::visitExpression(SkSL::Expression const&) | src/sksl/analysis/SkSLHasSideEffects.cpp | match: exact
  ;; Initial table slot: 2204
  (func $fn_10081 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    i32.const 1
    local.set 3
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 1
              i32.load offset=8
              i32.const 25
              i32.sub
              br_table 2 (;@3;) 3 (;@2;) 3 (;@2;) 3 (;@2;) 3 (;@2;) 3 (;@2;) 3 (;@2;) 3 (;@2;) 3 (;@2;) 3 (;@2;) 3 (;@2;) 3 (;@2;) 3 (;@2;) 3 (;@2;) 0 (;@5;) 3 (;@2;) 3 (;@2;) 3 (;@2;) 3 (;@2;) 4 (;@1;) 1 (;@4;) 3 (;@2;)
            end
            local.get 1
            i32.load offset=16
            i32.load8_u offset=50
            i32.const 1
            i32.and
            br_if 2 (;@2;)
            br 3 (;@1;)
          end
          local.get 1
          i32.load8_u offset=16
          i32.const 254
          i32.and
          i32.const 32
          i32.ne
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 2
        local.get 1
        i32.load8_u offset=20
        i32.store8 offset=15
        local.get 2
        i32.load8_u offset=15
        local.tee 4
        i32.const 32
        i32.lt_u
        i32.const -4161536
        local.get 4
        i32.shr_u
        i32.and
        br_if 1 (;@1;)
      end
      local.get 0
      local.get 1
      call $fn_585
      local.set 3
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    local.get 3)
  ;; Function 10082
  ;; Public source: SkSL::ExtendedVariable::detachDeadInterfaceBlock() | src/sksl/ir/SkSLVariable.cpp | match: exact
  ;; Initial table slot: 2201
  (func $fn_10082 (type 0) (param i32)
    local.get 0
    i32.const 0
    i32.store offset=40)
  ;; Function 10083
  ;; Public source: SkSL::ExtendedVariable::setInterfaceBlock(SkSL::InterfaceBlock*) | src/sksl/ir/SkSLVariable.cpp | match: exact
  ;; Initial table slot: 2200
  (func $fn_10083 (type 2) (param i32 i32)
    local.get 0
    local.get 1
    i32.store offset=40)
  ;; Function 10084
  ;; Public source: SkSL::ExtendedVariable::interfaceBlock() const | src/sksl/ir/SkSLVariable.cpp | match: likely
  ;; Initial table slot: 2199
  (func $fn_10084 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=40)
  ;; Function 10085
  ;; Public source: SkSL::ExtendedVariable::layout() const | src/sksl/ir/SkSLVariable.cpp | match: likely
  ;; Initial table slot: 2198
  (func $fn_10085 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 44
    i32.add)
  ;; Function 10086
  ;; Public source: SkSL::Variable::mangledName() const | src/sksl/ir/SkSLVariable.cpp | match: exact
  ;; Initial table slot: 2195
  (func $fn_10086 (type 2) (param i32 i32)
    local.get 0
    local.get 1
    i64.load offset=12 align=4
    i64.store align=4)
  ;; Function 10087
  ;; Public source: SkSL::Variable::setInterfaceBlock(SkSL::InterfaceBlock*) | src/sksl/ir/SkSLVariable.cpp | match: exact
  ;; Initial table slot: 2193
  (func $fn_10087 (type 2) (param i32 i32)
    unreachable)
  ;; Function 10088
  ;; Public source: SkSL::Variable::description() const | src/sksl/ir/SkSLVariable.cpp | match: exact
  ;; Initial table slot: 2190
  (func $fn_10088 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i64 i64)
    global.get 0
    i32.const 112
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i32.const 52
    i32.add
    local.tee 3
    local.get 1
    local.get 1
    i32.load
    i32.load offset=12
    call_indirect (type 1)
    call $fn_1532
    local.get 2
    local.get 1
    i32.load offset=28
    i32.store offset=36
    local.get 2
    i32.const 40
    i32.add
    local.tee 4
    local.get 2
    i32.const 36
    i32.add
    call $fn_2062
    local.get 2
    local.get 3
    local.get 2
    i32.load offset=40
    local.get 4
    local.get 2
    i32.load8_s offset=51
    local.tee 3
    i32.const 0
    i32.lt_s
    local.tee 4
    select
    local.get 2
    i32.load offset=44
    local.get 3
    local.get 4
    select
    call $fn_212
    local.tee 3
    i32.load offset=8
    i32.store offset=72
    local.get 2
    local.get 3
    i64.load align=4
    i64.store offset=64
    local.get 3
    i64.const 0
    i64.store align=4
    local.get 3
    i32.const 0
    i32.store offset=8
    block  ;; label = @1
      local.get 1
      i32.load offset=20
      local.tee 3
      local.get 3
      i32.load
      i32.load offset=100
      call_indirect (type 1)
      i64.load offset=12 align=4
      local.tee 6
      i64.const 9223372002495037440
      i64.ge_u
      br_if 0 (;@1;)
      local.get 6
      i64.const 32
      i64.shr_u
      local.tee 7
      i32.wrap_i64
      local.set 3
      block  ;; label = @2
        block  ;; label = @3
          local.get 6
          i64.const 47244640256
          i64.ge_u
          if  ;; label = @4
            local.get 3
            i32.const 7
            i32.or
            local.tee 5
            i32.const 1
            i32.add
            call $allocate_or_abort_207
            local.set 4
            local.get 2
            local.get 5
            i32.const 2147483647
            i32.sub
            i32.store offset=32
            local.get 2
            local.get 4
            i32.store offset=24
            local.get 2
            local.get 3
            i32.store offset=28
            br 1 (;@3;)
          end
          local.get 2
          local.get 7
          i64.store8 offset=35
          local.get 2
          i32.const 24
          i32.add
          local.set 4
          local.get 6
          i64.const 4294967296
          i64.lt_u
          br_if 1 (;@2;)
        end
        local.get 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        local.get 6
        i32.wrap_i64
        local.get 3
        memory.copy
      end
      local.get 3
      local.get 4
      i32.add
      i32.const 0
      i32.store8
      local.get 2
      local.get 2
      i32.const -64
      i32.sub
      local.get 2
      i32.load offset=24
      local.get 2
      i32.const 24
      i32.add
      local.get 2
      i32.load8_s offset=35
      local.tee 3
      i32.const 0
      i32.lt_s
      local.tee 4
      select
      local.get 2
      i32.load offset=28
      local.get 3
      local.get 4
      select
      call $fn_212
      local.tee 3
      i32.load offset=8
      i32.store offset=88
      local.get 2
      local.get 3
      i64.load align=4
      i64.store offset=80
      local.get 3
      i64.const 0
      i64.store align=4
      local.get 3
      i32.const 0
      i32.store offset=8
      local.get 2
      local.get 2
      i32.const 80
      i32.add
      i32.const 115968
      i32.const 1
      call $fn_212
      local.tee 3
      i32.load offset=8
      i32.store offset=104
      local.get 2
      local.get 3
      i64.load align=4
      i64.store offset=96
      local.get 3
      i64.const 0
      i64.store align=4
      local.get 3
      i32.const 0
      i32.store offset=8
      local.get 1
      i64.load offset=12 align=4
      local.tee 6
      i64.const 9223372002495037440
      i64.ge_u
      br_if 0 (;@1;)
      local.get 6
      i64.const 32
      i64.shr_u
      local.tee 7
      i32.wrap_i64
      local.set 1
      block  ;; label = @2
        block  ;; label = @3
          local.get 6
          i64.const 47244640256
          i64.ge_u
          if  ;; label = @4
            local.get 1
            i32.const 7
            i32.or
            local.tee 4
            i32.const 1
            i32.add
            call $allocate_or_abort_207
            local.set 3
            local.get 2
            local.get 4
            i32.const 2147483647
            i32.sub
            i32.store offset=20
            local.get 2
            local.get 3
            i32.store offset=12
            local.get 2
            local.get 1
            i32.store offset=16
            br 1 (;@3;)
          end
          local.get 2
          local.get 7
          i64.store8 offset=23
          local.get 2
          i32.const 12
          i32.add
          local.set 3
          local.get 6
          i64.const 4294967296
          i64.lt_u
          br_if 1 (;@2;)
        end
        local.get 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        local.get 6
        i32.wrap_i64
        local.get 1
        memory.copy
      end
      local.get 1
      local.get 3
      i32.add
      i32.const 0
      i32.store8
      local.get 0
      local.get 2
      i32.const 96
      i32.add
      local.get 2
      i32.load offset=12
      local.get 2
      i32.const 12
      i32.add
      local.get 2
      i32.load8_s offset=23
      local.tee 1
      i32.const 0
      i32.lt_s
      local.tee 3
      select
      local.get 2
      i32.load offset=16
      local.get 1
      local.get 3
      select
      call $fn_212
      local.tee 1
      i64.load align=4
      i64.store align=4
      local.get 0
      local.get 1
      i32.load offset=8
      i32.store offset=8
      local.get 1
      i64.const 0
      i64.store align=4
      local.get 1
      i32.const 0
      i32.store offset=8
      local.get 2
      i32.load8_s offset=23
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 2
        i32.load offset=20
        drop
        local.get 2
        i32.load offset=12
        call $free
      end
      local.get 2
      i32.load8_s offset=107
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 2
        i32.load offset=104
        drop
        local.get 2
        i32.load offset=96
        call $free
      end
      local.get 2
      i32.load8_s offset=91
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 2
        i32.load offset=88
        drop
        local.get 2
        i32.load offset=80
        call $free
      end
      local.get 2
      i32.load8_s offset=35
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 2
        i32.load offset=32
        drop
        local.get 2
        i32.load offset=24
        call $free
      end
      local.get 2
      i32.load8_s offset=75
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 2
        i32.load offset=72
        drop
        local.get 2
        i32.load offset=64
        call $free
      end
      local.get 2
      i32.load8_s offset=51
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 2
        i32.load offset=48
        drop
        local.get 2
        i32.load offset=40
        call $free
      end
      local.get 2
      i32.load8_s offset=63
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 2
        i32.load offset=60
        drop
        local.get 2
        i32.load offset=52
        call $free
      end
      local.get 2
      i32.const 112
      i32.add
      global.set 0
      return
    end
    call $fn_225
    unreachable)
  ;; Function 10089
  ;; Public source: SkSL::ExtendedVariable::mangledName() const | src/sksl/ir/SkSLVariable.cpp | match: exact
  ;; Initial table slot: 2202
  (func $fn_10089 (type 2) (param i32 i32)
    (local i32 i32 i32)
    local.get 1
    i32.load offset=100
    local.get 1
    i32.load8_s offset=107
    local.tee 2
    local.get 2
    i32.const 0
    i32.lt_s
    local.tee 2
    select
    local.tee 3
    i32.eqz
    if  ;; label = @1
      local.get 0
      local.get 1
      i64.load offset=12 align=4
      i64.store align=4
      return
    end
    local.get 1
    i32.load offset=96
    local.set 4
    local.get 0
    local.get 3
    i32.store offset=4
    local.get 0
    local.get 4
    local.get 1
    i32.const 96
    i32.add
    local.get 2
    select
    i32.store)
  ;; Function 10090
  ;; Public source: SkSL::Variable::layout() const | src/sksl/ir/SkSLVariable.cpp | match: exact
  ;; Initial table slot: 2191
  (func $fn_10090 (type 1) (param i32) (result i32)
    i32.const 316448)
  ;; Function 10091
  ;; Public source: SkSL::ExtendedVariable::~ExtendedVariable() | match: likely
  ;; Initial table slot: 2197
  (func $fn_10091 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.load offset=40
    local.tee 1
    if  ;; label = @1
      local.get 1
      i32.const 0
      i32.store offset=12
    end
    local.get 0
    i32.load8_s offset=107
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 0
      i32.load offset=104
      drop
      local.get 0
      i32.load offset=96
      call $free
    end
    local.get 0
    i32.const 930912
    i32.store
    block  ;; label = @1
      local.get 0
      i32.load offset=24
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=8
      i32.const 3
      i32.eq
      if  ;; label = @2
        local.get 1
        i32.load offset=12
        local.tee 1
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 1
      i32.const 0
      i32.store offset=12
    end
    local.get 0
    call $fn_606)
  ;; Function 10092
  ;; Public source: SkSL::ExtendedVariable::~ExtendedVariable() | src/sksl/ir/SkSLVariable.cpp | match: exact
  ;; Initial table slot: 2196
  (func $fn_10092 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=40
    local.tee 1
    if  ;; label = @1
      local.get 1
      i32.const 0
      i32.store offset=12
    end
    local.get 0
    i32.load8_s offset=107
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 0
      i32.load offset=104
      drop
      local.get 0
      i32.load offset=96
      call $free
    end
    local.get 0
    i32.const 930912
    i32.store
    block  ;; label = @1
      local.get 0
      i32.load offset=24
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=8
      i32.const 3
      i32.eq
      if  ;; label = @2
        local.get 1
        i32.load offset=12
        local.tee 1
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 1
      i32.const 0
      i32.store offset=12
    end
    local.get 0)
  ;; Function 10093
  ;; Public source: SkSL::Variable::~Variable() | match: likely
  ;; Initial table slot: 2189
  (func $fn_10093 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.const 930912
    i32.store
    block  ;; label = @1
      local.get 0
      i32.load offset=24
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=8
      i32.const 3
      i32.eq
      if  ;; label = @2
        local.get 1
        i32.load offset=12
        local.tee 1
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 1
      i32.const 0
      i32.store offset=12
    end
    local.get 0
    call $fn_606)
  ;; Function 10094
  ;; Public source: SkSL::Variable::~Variable() | src/sksl/ir/SkSLVariable.cpp | match: exact
  ;; Initial table slot: 2188
  (func $fn_10094 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 930912
    i32.store
    block  ;; label = @1
      local.get 0
      i32.load offset=24
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=8
      i32.const 3
      i32.eq
      if  ;; label = @2
        local.get 1
        i32.load offset=12
        local.tee 1
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 1
      i32.const 0
      i32.store offset=12
    end
    local.get 0)
  ;; Function 10095
  ;; Public source: SkSL::VarDeclaration::~VarDeclaration() | match: likely
  ;; Initial table slot: 2185
  (func $fn_10095 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.load offset=12
    local.tee 1
    if  ;; label = @1
      local.get 1
      i32.const 0
      i32.store offset=24
    end
    local.get 0
    i32.load offset=24
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=24
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0
    call $fn_606)
  ;; Function 10096
  ;; Public source: SkSL::VarDeclaration::~VarDeclaration() | src/sksl/ir/SkSLVarDeclarations.cpp | match: exact
  ;; Initial table slot: 2184
  (func $fn_10096 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=12
    local.tee 1
    if  ;; label = @1
      local.get 1
      i32.const 0
      i32.store offset=24
    end
    local.get 0
    i32.load offset=24
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=24
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0)
  ;; Function 10097
  ;; Public source: SkSL::VarDeclaration::description() const | src/sksl/ir/SkSLVarDeclarations.cpp | match: exact
  ;; Initial table slot: 2186
  (func $fn_10097 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i64 i64)
    global.get 0
    i32.const 112
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i32.const 52
    i32.add
    local.tee 3
    local.get 1
    i32.load offset=12
    local.tee 4
    local.get 4
    i32.load
    i32.load offset=12
    call_indirect (type 1)
    call $fn_1532
    local.get 2
    local.get 1
    i32.load offset=12
    i32.load offset=28
    i32.store offset=36
    local.get 2
    i32.const 40
    i32.add
    local.tee 4
    local.get 2
    i32.const 36
    i32.add
    call $fn_2062
    local.get 2
    local.get 3
    local.get 2
    i32.load offset=40
    local.get 4
    local.get 2
    i32.load8_s offset=51
    local.tee 3
    i32.const 0
    i32.lt_s
    local.tee 4
    select
    local.get 2
    i32.load offset=44
    local.get 3
    local.get 4
    select
    call $fn_212
    local.tee 3
    i32.load offset=8
    i32.store offset=72
    local.get 2
    local.get 3
    i64.load align=4
    i64.store offset=64
    local.get 3
    i64.const 0
    i64.store align=4
    local.get 3
    i32.const 0
    i32.store offset=8
    local.get 2
    i32.const 24
    i32.add
    local.tee 3
    local.get 1
    i32.load offset=16
    local.tee 4
    local.get 4
    i32.load
    i32.load offset=8
    call_indirect (type 2)
    local.get 2
    local.get 2
    i32.const -64
    i32.sub
    local.get 2
    i32.load offset=24
    local.get 3
    local.get 2
    i32.load8_s offset=35
    local.tee 3
    i32.const 0
    i32.lt_s
    local.tee 4
    select
    local.get 2
    i32.load offset=28
    local.get 3
    local.get 4
    select
    call $fn_212
    local.tee 3
    i32.load offset=8
    i32.store offset=88
    local.get 2
    local.get 3
    i64.load align=4
    i64.store offset=80
    local.get 3
    i64.const 0
    i64.store align=4
    local.get 3
    i32.const 0
    i32.store offset=8
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block (result i32)  ;; label = @6
                local.get 2
                i32.load8_s offset=91
                local.tee 4
                i32.const 0
                i32.ge_s
                if  ;; label = @7
                  i32.const 10
                  local.set 3
                  local.get 4
                  i32.const 10
                  i32.ne
                  br_if 4 (;@3;)
                  local.get 2
                  i32.const 80
                  i32.add
                  local.set 6
                  i32.const 24
                  br 1 (;@6;)
                end
                local.get 2
                i32.load offset=84
                local.tee 3
                local.get 2
                i32.load offset=88
                i32.const 2147483647
                i32.and
                local.tee 7
                i32.const 1
                i32.sub
                local.tee 4
                i32.ne
                if  ;; label = @7
                  local.get 2
                  i32.load offset=80
                  local.set 5
                  br 3 (;@4;)
                end
                local.get 7
                i32.const 2147483640
                i32.eq
                br_if 5 (;@1;)
                i32.const 2147483639
                local.set 8
                local.get 2
                i32.load offset=80
                local.set 6
                local.get 4
                i32.const 1073741810
                i32.gt_u
                if  ;; label = @7
                  local.get 4
                  local.set 3
                  br 2 (;@5;)
                end
                local.get 4
                i32.eqz
                if  ;; label = @7
                  i32.const 0
                  local.set 3
                  i32.const 11
                  br 1 (;@6;)
                end
                i32.const 11
                local.get 4
                local.tee 3
                i32.const 1
                i32.shl
                i32.const 7
                i32.or
                i32.const 1
                i32.add
                local.get 3
                i32.const 6
                i32.lt_u
                select
              end
              local.set 8
              local.get 3
              i32.const 1
              i32.add
              local.set 7
            end
            local.get 8
            call $allocate_or_abort_207
            local.set 5
            block  ;; label = @5
              local.get 3
              i32.eqz
              local.tee 4
              br_if 0 (;@5;)
              local.get 4
              br_if 0 (;@5;)
              local.get 5
              local.get 6
              local.get 3
              memory.copy
            end
            local.get 7
            i32.const 11
            i32.ne
            if  ;; label = @5
              local.get 6
              call $free
            end
            local.get 2
            local.get 5
            i32.store offset=80
            local.get 2
            local.get 8
            i32.const -2147483648
            i32.or
            i32.store offset=88
          end
          local.get 2
          local.get 3
          i32.const 1
          i32.add
          i32.store offset=84
          br 1 (;@2;)
        end
        local.get 2
        local.get 4
        i32.const 1
        i32.add
        i32.const 127
        i32.and
        i32.store8 offset=91
        local.get 2
        i32.const 80
        i32.add
        local.set 5
        local.get 4
        local.set 3
      end
      local.get 3
      local.get 5
      i32.add
      i32.const 32
      i32.store16 align=1
      local.get 2
      local.get 2
      i32.load offset=88
      i32.store offset=104
      local.get 2
      i32.const 0
      i32.store offset=88
      local.get 2
      local.get 2
      i64.load offset=80
      i64.store offset=96
      local.get 2
      i64.const 0
      i64.store offset=80
      local.get 1
      i32.load offset=12
      i64.load offset=12 align=4
      local.tee 9
      i64.const 9223372002495037440
      i64.ge_u
      br_if 0 (;@1;)
      local.get 9
      i64.const 32
      i64.shr_u
      local.tee 10
      i32.wrap_i64
      local.set 3
      block  ;; label = @2
        block  ;; label = @3
          local.get 9
          i64.const 47244640256
          i64.ge_u
          if  ;; label = @4
            local.get 3
            i32.const 7
            i32.or
            local.tee 4
            i32.const 1
            i32.add
            call $allocate_or_abort_207
            local.set 5
            local.get 2
            local.get 4
            i32.const 2147483647
            i32.sub
            i32.store offset=20
            local.get 2
            local.get 5
            i32.store offset=12
            local.get 2
            local.get 3
            i32.store offset=16
            br 1 (;@3;)
          end
          local.get 2
          local.get 10
          i64.store8 offset=23
          local.get 2
          i32.const 12
          i32.add
          local.set 5
          local.get 9
          i64.const 4294967296
          i64.lt_u
          br_if 1 (;@2;)
        end
        local.get 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        local.get 9
        i32.wrap_i64
        local.get 3
        memory.copy
      end
      local.get 3
      local.get 5
      i32.add
      i32.const 0
      i32.store8
      local.get 0
      local.get 2
      i32.const 96
      i32.add
      local.get 2
      i32.load offset=12
      local.get 2
      i32.const 12
      i32.add
      local.get 2
      i32.load8_s offset=23
      local.tee 3
      i32.const 0
      i32.lt_s
      local.tee 4
      select
      local.get 2
      i32.load offset=16
      local.get 3
      local.get 4
      select
      call $fn_212
      local.tee 3
      i64.load align=4
      i64.store align=4
      local.get 0
      local.get 3
      i32.load offset=8
      i32.store offset=8
      local.get 3
      i64.const 0
      i64.store align=4
      local.get 3
      i32.const 0
      i32.store offset=8
      local.get 2
      i32.load8_s offset=23
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 2
        i32.load offset=20
        drop
        local.get 2
        i32.load offset=12
        call $free
      end
      local.get 2
      i32.load8_s offset=107
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 2
        i32.load offset=104
        drop
        local.get 2
        i32.load offset=96
        call $free
      end
      local.get 2
      i32.load8_s offset=91
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 2
        i32.load offset=88
        drop
        local.get 2
        i32.load offset=80
        call $free
      end
      local.get 2
      i32.load8_s offset=35
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 2
        i32.load offset=32
        drop
        local.get 2
        i32.load offset=24
        call $free
      end
      local.get 2
      i32.load8_s offset=75
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 2
        i32.load offset=72
        drop
        local.get 2
        i32.load offset=64
        call $free
      end
      local.get 2
      i32.load8_s offset=51
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 2
        i32.load offset=48
        drop
        local.get 2
        i32.load offset=40
        call $free
      end
      local.get 2
      i32.load8_s offset=63
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 2
        i32.load offset=60
        drop
        local.get 2
        i32.load offset=52
        call $free
      end
      local.get 1
      i32.load offset=20
      local.tee 3
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        local.get 2
        local.get 3
        i32.store
        local.get 0
        i32.const 70264
        local.get 2
        call $fn_1770
      end
      block  ;; label = @2
        local.get 1
        i32.load offset=24
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.const 80
        i32.add
        local.tee 3
        local.get 1
        i32.const 17
        local.get 1
        i32.load
        i32.load offset=28
        call_indirect (type 4)
        local.get 2
        local.get 3
        i32.const 115490
        i32.const 3
        call $fn_260
        local.tee 1
        i32.load offset=8
        i32.store offset=104
        local.get 2
        local.get 1
        i64.load align=4
        i64.store offset=96
        local.get 1
        i64.const 0
        i64.store align=4
        local.get 1
        i32.const 0
        i32.store offset=8
        local.get 0
        local.get 2
        i32.load offset=96
        local.get 2
        i32.const 96
        i32.add
        local.get 2
        i32.load8_s offset=107
        local.tee 1
        i32.const 0
        i32.lt_s
        local.tee 3
        select
        local.get 2
        i32.load offset=100
        local.get 1
        local.get 3
        select
        call $fn_212
        drop
        local.get 2
        i32.load8_s offset=107
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 2
          i32.load offset=104
          drop
          local.get 2
          i32.load offset=96
          call $free
        end
        local.get 2
        i32.load8_s offset=91
        i32.const 0
        i32.ge_s
        br_if 0 (;@2;)
        local.get 2
        i32.load offset=88
        drop
        local.get 2
        i32.load offset=80
        call $free
      end
      local.get 0
      i32.const 104767
      i32.const 1
      call $fn_212
      drop
      local.get 2
      i32.const 112
      i32.add
      global.set 0
      return
    end
    call $fn_225
    unreachable)
  ;; Function 10098
  ;; Public source: SkSL::(anonymous namespace)::ES2IndexingVisitor::visitStatement(SkSL::Statement const&) | src/sksl/analysis/SkSLIsConstantExpression.cpp | match: exact
  ;; Initial table slot: 2183
  (func $fn_10098 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 12
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.load offset=8
      i32.const 18
      i32.eq
      if  ;; label = @2
        local.get 12
        local.get 1
        i32.load offset=28
        i32.load offset=12
        local.tee 5
        i32.store offset=12
        local.get 0
        i32.const 8
        i32.add
        local.set 6
        local.get 0
        i32.load offset=12
        local.tee 2
        i32.const 3
        i32.mul
        local.get 0
        i32.load offset=8
        i32.const 2
        i32.shl
        i32.le_s
        if  ;; label = @3
          local.get 6
          i32.const 4
          local.get 2
          i32.const 1
          i32.shl
          local.get 2
          i32.const 0
          i32.le_s
          select
          call $fn_2060
          local.get 0
          i32.load offset=12
          local.set 2
        end
        block  ;; label = @3
          local.get 2
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          i32.const 1
          local.get 5
          i32.const 16
          i32.shr_u
          local.get 5
          i32.xor
          i32.const -2048144789
          i32.mul
          local.tee 3
          i32.const 13
          i32.shr_u
          local.get 3
          i32.xor
          i32.const -1028477387
          i32.mul
          local.tee 3
          i32.const 16
          i32.shr_u
          local.get 3
          i32.xor
          local.tee 3
          local.get 3
          i32.const 1
          i32.le_u
          select
          local.tee 8
          local.get 2
          i32.const 1
          i32.sub
          i32.and
          local.set 10
          local.get 0
          i32.load offset=16
          local.set 11
          loop  ;; label = @4
            local.get 11
            local.get 10
            i32.const 3
            i32.shl
            i32.add
            local.tee 7
            i32.load
            local.tee 3
            i32.eqz
            if  ;; label = @5
              local.get 7
              local.get 8
              i32.store
              local.get 7
              local.get 5
              i32.store offset=4
              local.get 6
              local.get 6
              i32.load
              i32.const 1
              i32.add
              i32.store
              br 2 (;@3;)
            end
            block  ;; label = @5
              local.get 3
              local.get 8
              i32.ne
              br_if 0 (;@5;)
              local.get 7
              i32.load offset=4
              local.get 5
              i32.ne
              br_if 0 (;@5;)
              local.get 7
              local.get 8
              i32.store
              br 2 (;@3;)
            end
            local.get 10
            local.get 2
            i32.const 0
            local.get 10
            i32.const 0
            i32.le_s
            select
            i32.add
            i32.const 1
            i32.sub
            local.set 10
            local.get 9
            i32.const 1
            i32.add
            local.tee 9
            local.get 2
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 0
        local.get 1
        i32.load offset=40
        local.get 0
        i32.load
        i32.load offset=12
        call_indirect (type 3)
        local.set 10
        i32.const 0
        local.set 5
        block  ;; label = @3
          local.get 6
          local.tee 9
          i32.load offset=4
          local.tee 4
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          i32.const 1
          local.get 12
          i32.load offset=12
          local.tee 3
          i32.const 16
          i32.shr_u
          local.get 3
          i32.xor
          i32.const -2048144789
          i32.mul
          local.tee 0
          i32.const 13
          i32.shr_u
          local.get 0
          i32.xor
          i32.const -1028477387
          i32.mul
          local.tee 0
          i32.const 16
          i32.shr_u
          local.get 0
          i32.xor
          local.tee 0
          local.get 0
          i32.const 1
          i32.le_u
          select
          local.tee 6
          local.get 4
          i32.const 1
          i32.sub
          i32.and
          local.set 0
          local.get 9
          i32.load offset=8
          local.set 7
          loop  ;; label = @4
            local.get 7
            local.get 0
            i32.const 3
            i32.shl
            i32.add
            local.tee 2
            i32.load
            local.tee 1
            i32.eqz
            br_if 1 (;@3;)
            block  ;; label = @5
              block  ;; label = @6
                local.get 1
                local.get 6
                i32.ne
                br_if 0 (;@6;)
                local.get 2
                i32.load offset=4
                local.get 3
                i32.ne
                br_if 0 (;@6;)
                local.get 9
                local.get 9
                i32.load
                i32.const 1
                i32.sub
                i32.store
                local.get 7
                local.get 0
                local.get 4
                i32.const 0
                local.get 0
                i32.const 0
                i32.le_s
                select
                i32.add
                i32.const 1
                i32.sub
                local.tee 1
                i32.const 3
                i32.shl
                i32.add
                local.set 8
                loop  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 8
                      i32.load
                      local.tee 5
                      if  ;; label = @10
                        local.get 0
                        local.set 6
                        local.get 4
                        i32.const 1
                        i32.sub
                        local.set 3
                        local.get 1
                        local.set 0
                        loop  ;; label = @11
                          local.get 6
                          local.get 3
                          local.get 5
                          i32.and
                          local.tee 11
                          i32.gt_s
                          local.get 0
                          local.get 11
                          i32.le_s
                          local.tee 1
                          i32.and
                          i32.eqz
                          if  ;; label = @12
                            local.get 0
                            local.get 6
                            i32.le_s
                            br_if 3 (;@9;)
                            local.get 6
                            local.get 11
                            i32.gt_s
                            local.get 1
                            i32.or
                            i32.eqz
                            br_if 3 (;@9;)
                          end
                          local.get 7
                          local.get 0
                          local.get 4
                          i32.const 0
                          local.get 0
                          i32.const 0
                          i32.le_s
                          select
                          i32.add
                          i32.const 1
                          i32.sub
                          local.tee 0
                          i32.const 3
                          i32.shl
                          i32.add
                          local.tee 8
                          i32.load
                          local.tee 5
                          br_if 0 (;@11;)
                        end
                      end
                      local.get 2
                      i32.load
                      if  ;; label = @10
                        local.get 2
                        i32.const 0
                        i32.store
                      end
                      local.get 4
                      i32.const 5
                      i32.ge_s
                      br_if 1 (;@8;)
                      br 6 (;@3;)
                    end
                    local.get 0
                    local.get 6
                    i32.ne
                    if  ;; label = @9
                      block  ;; label = @10
                        local.get 2
                        i32.load
                        if  ;; label = @11
                          local.get 2
                          local.get 8
                          i32.load offset=4
                          i32.store offset=4
                          local.get 9
                          i32.load offset=8
                          local.set 7
                          br 1 (;@10;)
                        end
                        local.get 2
                        local.get 8
                        i32.load offset=4
                        i32.store offset=4
                      end
                      local.get 2
                      local.get 5
                      i32.store
                      local.get 9
                      i32.load offset=4
                      local.set 4
                    end
                    local.get 7
                    local.get 0
                    i32.const 3
                    i32.shl
                    i32.add
                    local.set 2
                    local.get 7
                    local.get 0
                    local.get 4
                    i32.const 0
                    local.get 0
                    i32.const 0
                    i32.le_s
                    select
                    i32.add
                    i32.const 1
                    i32.sub
                    local.tee 1
                    i32.const 3
                    i32.shl
                    i32.add
                    local.set 8
                    br 1 (;@7;)
                  end
                end
                local.get 9
                i32.load
                i32.const 2
                i32.shl
                local.get 4
                i32.gt_s
                br_if 1 (;@5;)
                local.get 9
                local.get 4
                i32.const 1
                i32.shr_u
                call $fn_2060
                br 3 (;@3;)
              end
              local.get 0
              local.get 4
              i32.const 0
              local.get 0
              i32.const 0
              i32.le_s
              select
              i32.add
              i32.const 1
              i32.sub
              local.set 0
              local.get 5
              i32.const 1
              i32.add
              local.tee 5
              local.get 4
              i32.ne
              br_if 1 (;@4;)
            end
          end
        end
        br 1 (;@1;)
      end
      local.get 0
      local.get 1
      call $fn_451
      local.set 10
    end
    local.get 12
    i32.const 16
    i32.add
    global.set 0
    local.get 10)
  ;; Function 10099
  ;; Public source: SkSL::(anonymous namespace)::ES2IndexingVisitor::visitExpression(SkSL::Expression const&) | src/sksl/analysis/SkSLIsConstantExpression.cpp | match: exact
  ;; Initial table slot: 2182
  (func $fn_10099 (type 3) (param i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load offset=8
        i32.const 40
        i32.ne
        br_if 0 (;@2;)
        local.get 2
        local.get 0
        i32.const 8
        i32.add
        i32.store offset=28
        local.get 2
        i32.const 930816
        i32.store offset=24
        local.get 2
        i32.const 24
        i32.add
        local.get 1
        i32.load offset=20
        call $fn_3427
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=4
        local.get 1
        i32.load offset=4
        local.set 1
        local.get 2
        i32.const 33
        i32.store offset=16
        local.get 2
        i32.const 30077
        i32.store offset=12
        local.get 2
        local.get 1
        i32.store offset=20
        local.get 2
        local.get 1
        i32.store offset=8
        local.get 2
        local.get 2
        i64.load offset=12 align=4
        i64.store
        local.get 2
        i32.const 8
        i32.add
        local.get 2
        call $fn_233
        i32.const 1
        br 1 (;@1;)
      end
      local.get 0
      local.get 1
      call $fn_585
    end
    local.get 2
    i32.const 32
    i32.add
    global.set 0)
