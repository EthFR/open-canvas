  ;; Function 10100
  ;; Public source: SkSL::(anonymous namespace)::ES2IndexingVisitor::~ES2IndexingVisitor() | match: likely
  ;; Initial table slot: 2181
  (func $fn_10100 (type 0) (param i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    local.get 0
    i32.load offset=16
    local.set 4
    local.get 0
    i32.const 0
    i32.store offset=16
    local.get 0
    i32.const 930852
    i32.store
    local.get 4
    if  ;; label = @1
      block  ;; label = @2
        local.get 4
        i32.const 4
        i32.sub
        local.tee 6
        i32.load
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        local.get 2
        i32.const 3
        i32.shl
        i32.add
        local.set 1
        local.get 2
        i32.const 1
        i32.sub
        i32.const 536870911
        i32.and
        local.tee 2
        i32.const 3
        i32.ge_u
        if  ;; label = @3
          local.get 1
          i32.const 32
          i32.sub
          local.set 7
          local.get 1
          i32.const 24
          i32.sub
          local.set 8
          local.get 1
          i32.const 16
          i32.sub
          local.set 9
          local.get 1
          i32.const 8
          i32.sub
          local.set 10
          local.get 1
          local.get 2
          i32.const 1
          i32.add
          local.tee 11
          i32.const 1073741820
          i32.and
          local.tee 5
          i32.const 3
          i32.shl
          i32.sub
          local.set 1
          i32.const 0
          local.set 2
          loop  ;; label = @4
            local.get 7
            local.get 2
            i32.const 3
            i32.shl
            local.tee 3
            i32.sub
            local.tee 12
            local.get 8
            local.get 3
            i32.sub
            local.tee 13
            local.get 9
            local.get 3
            i32.sub
            local.tee 14
            local.get 10
            local.get 3
            i32.sub
            local.tee 3
            v128.load32_zero
            v128.load32_lane 1
            v128.load32_lane 2
            v128.load32_lane 3
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            i32x4.ne
            local.tee 15
            i32x4.extract_lane 0
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 3
              i32.const 0
              i32.store
            end
            local.get 15
            i32x4.extract_lane 1
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 14
              i32.const 0
              i32.store
            end
            local.get 15
            i32x4.extract_lane 2
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 13
              i32.const 0
              i32.store
            end
            local.get 15
            i32x4.extract_lane 3
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 12
              i32.const 0
              i32.store
            end
            local.get 2
            i32.const 4
            i32.add
            local.tee 2
            local.get 5
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 5
          local.get 11
          i32.eq
          br_if 1 (;@2;)
        end
        loop  ;; label = @3
          local.get 1
          i32.const 8
          i32.sub
          local.tee 1
          i32.load
          if  ;; label = @4
            local.get 1
            i32.const 0
            i32.store
          end
          local.get 1
          local.get 4
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 6
      call $free
    end
    local.get 0
    call $free)
  ;; Function 10101
  ;; Public source: SkSL::(anonymous namespace)::ES2IndexingVisitor::~ES2IndexingVisitor() | src/sksl/analysis/SkSLIsConstantExpression.cpp | match: exact
  ;; Initial table slot: 2180
  (func $fn_10101 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    local.get 0
    i32.load offset=16
    local.set 4
    local.get 0
    i32.const 0
    i32.store offset=16
    local.get 0
    i32.const 930852
    i32.store
    local.get 4
    if  ;; label = @1
      block  ;; label = @2
        local.get 4
        i32.const 4
        i32.sub
        local.tee 6
        i32.load
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        local.get 2
        i32.const 3
        i32.shl
        i32.add
        local.set 1
        local.get 2
        i32.const 1
        i32.sub
        i32.const 536870911
        i32.and
        local.tee 2
        i32.const 3
        i32.ge_u
        if  ;; label = @3
          local.get 1
          i32.const 32
          i32.sub
          local.set 7
          local.get 1
          i32.const 24
          i32.sub
          local.set 8
          local.get 1
          i32.const 16
          i32.sub
          local.set 9
          local.get 1
          i32.const 8
          i32.sub
          local.set 10
          local.get 1
          local.get 2
          i32.const 1
          i32.add
          local.tee 11
          i32.const 1073741820
          i32.and
          local.tee 5
          i32.const 3
          i32.shl
          i32.sub
          local.set 1
          i32.const 0
          local.set 2
          loop  ;; label = @4
            local.get 7
            local.get 2
            i32.const 3
            i32.shl
            local.tee 3
            i32.sub
            local.tee 12
            local.get 8
            local.get 3
            i32.sub
            local.tee 13
            local.get 9
            local.get 3
            i32.sub
            local.tee 14
            local.get 10
            local.get 3
            i32.sub
            local.tee 3
            v128.load32_zero
            v128.load32_lane 1
            v128.load32_lane 2
            v128.load32_lane 3
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            i32x4.ne
            local.tee 15
            i32x4.extract_lane 0
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 3
              i32.const 0
              i32.store
            end
            local.get 15
            i32x4.extract_lane 1
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 14
              i32.const 0
              i32.store
            end
            local.get 15
            i32x4.extract_lane 2
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 13
              i32.const 0
              i32.store
            end
            local.get 15
            i32x4.extract_lane 3
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 12
              i32.const 0
              i32.store
            end
            local.get 2
            i32.const 4
            i32.add
            local.tee 2
            local.get 5
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 5
          local.get 11
          i32.eq
          br_if 1 (;@2;)
        end
        loop  ;; label = @3
          local.get 1
          i32.const 8
          i32.sub
          local.tee 1
          i32.load
          if  ;; label = @4
            local.get 1
            i32.const 0
            i32.store
          end
          local.get 1
          local.get 4
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 6
      call $free
    end
    local.get 0)
  ;; Function 10102
  ;; Public source: SkSL::Setting::description(SkSL::OperatorPrecedence) const | src/sksl/ir/SkSLSetting.cpp | match: close
  ;; Initial table slot: 2172
  (func $fn_10102 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    local.get 1
    local.set 4
    global.get 0
    i32.const 128
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      i32.const 1853600
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1853600
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.const 12
      i32.add
      local.tee 1
      i32.const 929080
      i32.const 96
      memory.copy
      local.get 3
      i32.const 8
      i32.store offset=112
      local.get 3
      local.get 1
      i32.store offset=108
      local.get 3
      local.get 3
      i64.load offset=108 align=4
      i64.store
      i32.const 1853588
      local.get 3
      i32.const 116
      i32.add
      local.get 3
      call $fn_2564
      local.tee 1
      call $fn_2563
      local.get 1
      call $fn_2562
      i32.const 1853600
      i32.const 257
      i32.store16 align=1
    end
    block  ;; label = @1
      block  ;; label = @2
        i32.const 1853592
        i32.load
        local.tee 5
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        i32.const 1853596
        i32.load
        local.set 7
        i32.const 0
        local.set 1
        loop  ;; label = @3
          local.get 7
          local.get 1
          i32.const 4
          i32.shl
          i32.add
          i32.load
          i32.eqz
          if  ;; label = @4
            local.get 1
            i32.const 1
            i32.add
            local.tee 1
            local.get 5
            i32.ne
            br_if 1 (;@3;)
            unreachable
          end
        end
        local.get 1
        local.get 5
        i32.ge_s
        br_if 0 (;@2;)
        i32.const 1853596
        i32.load
        local.set 7
        local.get 4
        i32.load offset=16
        local.set 4
        loop  ;; label = @3
          local.get 7
          local.get 1
          i32.const 4
          i32.shl
          i32.add
          local.tee 6
          i32.load offset=12
          local.get 4
          i32.eq
          br_if 2 (;@1;)
          local.get 5
          local.get 1
          i32.const 1
          i32.add
          local.tee 6
          local.get 5
          local.get 6
          i32.gt_s
          select
          i32.const 1
          i32.sub
          local.set 6
          loop  ;; label = @4
            local.get 1
            local.get 6
            i32.eq
            br_if 2 (;@2;)
            local.get 7
            local.get 1
            i32.const 1
            i32.add
            local.tee 1
            i32.const 4
            i32.shl
            i32.add
            i32.load
            i32.eqz
            br_if 0 (;@4;)
          end
          local.get 1
          local.get 5
          local.get 1
          local.get 5
          i32.lt_s
          local.tee 6
          select
          local.set 1
          local.get 6
          br_if 0 (;@3;)
        end
      end
      unreachable
    end
    local.get 2
    local.get 6
    i64.load offset=4 align=4
    i64.store offset=12 align=4
    local.get 3
    i32.const 128
    i32.add
    global.set 0
    local.get 2
    i32.load offset=16
    local.tee 1
    i32.const 2147483640
    i32.lt_u
    if  ;; label = @1
      local.get 2
      i32.load offset=12
      local.set 3
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.const 11
          i32.ge_u
          if  ;; label = @4
            local.get 1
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
            i32.store offset=28
            local.get 2
            local.get 4
            i32.store offset=20
            local.get 2
            local.get 1
            i32.store offset=24
            br 1 (;@3;)
          end
          local.get 2
          local.get 1
          i32.store8 offset=31
          local.get 2
          i32.const 20
          i32.add
          local.set 4
          local.get 1
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        local.get 3
        local.get 1
        memory.copy
      end
      local.get 1
      local.get 4
      i32.add
      i32.const 0
      i32.store8
      local.get 0
      local.get 2
      i32.const 20
      i32.add
      i32.const 107232
      i32.const 8
      call $fn_260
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
      i32.load8_s offset=31
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 2
        i32.load offset=28
        drop
        local.get 2
        i32.load offset=20
        call $free
      end
      local.get 2
      i32.const 32
      i32.add
      global.set 0
      return
    end
    call $fn_225
    unreachable)
  ;; Function 10103
  ;; Public source: SkSL::Setting::clone(SkSL::Position) const | src/sksl/ir/SkSLSetting.cpp | match: exact
  ;; Initial table slot: 2171
  (func $fn_10103 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.load offset=12
    local.set 3
    i32.const 20
    call $fn_245
    local.set 2
    local.get 0
    i32.load offset=16
    local.set 0
    local.get 1
    i32.load
    local.set 1
    local.get 2
    local.get 3
    i32.store offset=12
    local.get 2
    i32.const 46
    i32.store offset=8
    local.get 2
    local.get 1
    i32.store offset=4
    local.get 2
    local.get 0
    i32.store offset=16
    local.get 2
    i32.const 929184
    i32.store
    local.get 2)
  ;; Function 10104
  ;; Public source: SkSL::Literal::clone(SkSL::Position) const | src/sksl/ir/SkSLLiteral.cpp | match: exact
  ;; Initial table slot: 2168
  (func $fn_10104 (type 3) (param i32 i32) (result i32)
    (local f64 i32)
    local.get 0
    f64.load offset=16
    local.set 2
    local.get 0
    i32.load offset=12
    local.set 3
    i32.const 24
    call $fn_245
    local.set 0
    local.get 1
    i32.load
    local.set 1
    local.get 0
    local.get 3
    i32.store offset=12
    local.get 0
    i32.const 41
    i32.store offset=8
    local.get 0
    local.get 1
    i32.store offset=4
    local.get 0
    local.get 2
    f64.store offset=16
    local.get 0
    i32.const 929048
    i32.store
    local.get 0)
  ;; Function 10105
  ;; Public source: SkSL::Literal::getConstantValue(int) const | src/sksl/ir/SkSLLiteral.cpp | match: exact
  ;; Initial table slot: 2167
  (func $fn_10105 (type 4) (param i32 i32 i32)
    (local f64)
    local.get 1
    f64.load offset=16
    local.set 3
    local.get 0
    i32.const 1
    i32.store8 offset=8
    local.get 0
    local.get 3
    f64.store)
  ;; Function 10106
  ;; Public source: SkSL::Literal::compareConstant(SkSL::Expression const&) const | src/sksl/ir/SkSLLiteral.cpp | match: exact
  ;; Initial table slot: 2165
  (func $fn_10106 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    i32.const -1
    local.set 3
    block  ;; label = @1
      local.get 1
      i32.load offset=8
      i32.const 41
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=12
      local.tee 2
      local.get 2
      i32.load
      i32.load offset=32
      call_indirect (type 1)
      local.get 1
      i32.load offset=12
      local.tee 2
      local.get 2
      i32.load
      i32.load offset=32
      call_indirect (type 1)
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      f64.load offset=16
      local.get 1
      f64.load offset=16
      f64.eq
      local.set 3
    end
    local.get 3)
  ;; Function 10107
  ;; Public source: SkSL::Literal::description(SkSL::OperatorPrecedence) const | src/sksl/ir/SkSLLiteral.cpp | match: exact
  ;; Initial table slot: 2169
  (func $fn_10107 (type 4) (param i32 i32 i32)
    (local f64)
    local.get 1
    i32.load offset=12
    local.tee 2
    local.get 2
    i32.load
    i32.load offset=32
    call_indirect (type 1)
    i32.const 3
    i32.eq
    if  ;; label = @1
      local.get 0
      i32.const 4
      i32.const 5
      local.get 1
      f64.load offset=16
      f64.const 0x0p+0 (;=0;)
      f64.ne
      local.tee 2
      select
      local.tee 1
      i32.store8 offset=11
      local.get 1
      if  ;; label = @2
        local.get 0
        i32.const 58527
        i32.const 59127
        local.get 2
        select
        local.get 1
        memory.copy
      end
      local.get 0
      local.get 1
      i32.add
      i32.const 0
      i32.store8
      return
    end
    local.get 1
    i32.load offset=12
    local.tee 2
    local.get 2
    i32.load
    i32.load offset=32
    call_indirect (type 1)
    local.get 1
    f64.load offset=16
    local.set 3
    i32.const 1
    i32.sub
    i32.const 255
    i32.and
    i32.const 1
    i32.le_u
    if  ;; label = @1
      local.get 0
      local.get 3
      i64.trunc_sat_f64_s
      call $fn_1142
      return
    end
    local.get 0
    local.get 3
    f32.demote_f64
    call $fn_5480)
  ;; Function 10108
  ;; Public source: SkSL::VariableReference::clone(SkSL::Position) const | src/sksl/ir/SkSLVariableReference.cpp | match: exact
  ;; Initial table slot: 2162
  (func $fn_10108 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.load8_u offset=20
    local.set 3
    local.get 0
    i32.load offset=16
    local.set 2
    i32.const 24
    call $fn_245
    local.set 0
    local.get 1
    i32.load
    local.set 1
    local.get 0
    local.get 2
    i32.load offset=20
    i32.store offset=12
    local.get 0
    i32.const 50
    i32.store offset=8
    local.get 0
    local.get 1
    i32.store offset=4
    local.get 0
    local.get 3
    i32.store8 offset=20
    local.get 0
    local.get 2
    i32.store offset=16
    local.get 0
    i32.const 929008
    i32.store
    local.get 0)
  ;; Function 10109
  ;; Public source: SkSL::Expression::description() const | src/sksl/ir/SkSLExpression.cpp | match: exact
  ;; Initial table slot: 2158
  (func $fn_10109 (type 2) (param i32 i32)
    local.get 0
    local.get 1
    i32.const 17
    local.get 1
    i32.load
    i32.load offset=28
    call_indirect (type 4))
  ;; Function 10110
  ;; Initial table slot: 2149
  (func $fn_10110 (type 1) (param i32) (result i32)
    i32.const 4
    call $allocate_or_abort_207
    local.tee 0
    i32.const 928828
    i32.store
    local.get 0)
  ;; Function 10111
  ;; Initial table slot: 2147
  (func $fn_10111 (type 2) (param i32 i32)
    local.get 1
    call $fn_1375)
  ;; Function 10112
  ;; Public source: (anonymous namespace)::SkEmptyTypeface::onCharsToGlyphs(SkSpan<int const, 4294967295ul>, SkSpan<unsigned short, 4294967295ul>) const | src/core/SkTypeface.cpp | match: exact
  ;; Initial table slot: 2144
  (func $fn_10112 (type 4) (param i32 i32 i32)
    block  ;; label = @1
      local.get 2
      i32.load offset=4
      i32.const 1
      i32.shl
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.load
      i32.const 0
      local.get 0
      memory.fill
    end)
  ;; Function 10113
  ;; Initial table slot: 2143
  (func $fn_10113 (type 4) (param i32 i32 i32)
    local.get 1
    i32.const 1701672057
    i32.store offset=80
    local.get 2
    i32.const 0
    i32.store8)
  ;; Function 10114
  ;; Initial table slot: 2134
  (func $fn_10114 (type 5) (param i32 i32 i32) (result i32)
    local.get 0
    local.get 1
    local.get 2
    call $fn_5737)
  ;; Function 10115
  ;; Public source: SkWeakRefCnt::internal_dispose() const | src/core/SkTypeface.cpp (shared by several files) | match: likely
  ;; Initial table slot: 2082
  (func $fn_10115 (type 0) (param i32)
    local.get 0
    local.get 0
    i32.load
    i32.load offset=12
    call_indirect (type 0)
    local.get 0
    i32.const -1
    i32.atomic.rmw.add offset=8
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 0
      local.get 0
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end)
  ;; Function 10116
  ;; Initial table slot: 2108
  (func $fn_10116 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 288
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i32.const 268
    i32.add
    call $via_font_make_default_1372
    local.set 4
    local.get 0
    i32.const 1
    i32.atomic.rmw.add offset=4
    drop
    local.get 2
    local.get 0
    i32.store offset=264
    local.get 4
    local.get 2
    i32.const 264
    i32.add
    call $via_font_set_typeface_1537
    block  ;; label = @1
      local.get 2
      i32.load offset=264
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 3
      local.get 3
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 4
    f32.const 0x1p+11 (;=2048;)
    f32.store offset=4
    local.get 4
    local.get 4
    i32.load8_u offset=16
    i32.const 247
    i32.and
    i32.const 8
    i32.or
    i32.store8 offset=16
    local.get 2
    i32.const 0
    i32.store8 offset=259
    local.get 2
    i32.const 0
    i32.store8 offset=257
    local.get 2
    i32.const -16777216
    i32.store offset=248
    local.get 2
    i64.const 0
    i64.store offset=200 align=4
    local.get 2
    i32.const 76
    i32.add
    local.tee 3
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=4
    local.get 3
    i32.const 0
    i32.store offset=48
    local.get 3
    i64.const 4647714815446351872
    i64.store offset=40 align=4
    local.get 3
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=16 align=4
    local.get 3
    i64.const 4575657221408423936
    i64.store offset=32 align=4
    local.get 2
    i32.const 4
    i32.add
    local.tee 5
    i64.const 1056964608
    i64.store offset=8 align=4
    local.get 5
    i64.const 0
    i64.store align=4
    local.get 4
    local.get 3
    local.get 5
    i32.const 0
    i32.const 908636
    local.get 2
    i32.const 208
    i32.add
    local.tee 6
    local.get 2
    i32.const 200
    i32.add
    call $fn_5739
    local.get 3
    call $fn_249
    drop
    local.get 3
    i32.const 0
    i32.store
    local.get 2
    i64.const 0
    i64.store offset=68 align=4
    local.get 6
    local.get 2
    i32.const 68
    i32.add
    local.tee 6
    local.get 3
    call $fn_5738
    local.get 0
    local.get 6
    local.get 3
    i32.load
    local.get 0
    i32.load
    i32.load offset=28
    call_indirect (type 5)
    local.tee 0
    local.get 5
    local.get 0
    i32.load
    i32.load offset=24
    call_indirect (type 2)
    local.get 2
    i32.load offset=4
    i32.const 16
    i32.and
    local.tee 5
    i32.eqz
    if  ;; label = @1
      local.get 1
      local.get 2
      i32.const 20
      i32.add
      local.get 2
      i32.const 8
      i32.add
      local.get 2
      v128.load64_zero offset=36 align=4
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      i8x16.shuffle 0 1 2 3 0 1 2 3 4 5 6 7 0 1 2 3
      v128.load32_lane 1
      v128.load32_lane 3
      v128.const i32x4 0x3a000000 0x3a000000 0x3a000000 0x3a000000
      f32x4.mul
      v128.store align=4
    end
    local.get 0
    local.get 0
    i32.load
    i32.load offset=4
    call_indirect (type 0)
    local.get 3
    call $fn_1559
    drop
    block  ;; label = @1
      local.get 4
      i32.load
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 2
    i32.const 288
    i32.add
    global.set 0
    local.get 5
    i32.eqz)
  ;; Function 10117
  ;; Public source: SkTypeface::onOpenExistingStream(int*) const | src/core/SkTypeface.cpp | match: exact
  ;; Initial table slot: 2092
  (func $fn_10117 (type 3) (param i32 i32) (result i32)
    local.get 0
    local.get 1
    local.get 0
    i32.load
    i32.load offset=52
    call_indirect (type 3))
  ;; Function 10118
  ;; Public source: SkTypeface::onCreateScalerContextAsProxyTypeface(SkScalerContextEffects const&, SkDescriptor const*, SkTypeface*) const | src/core/SkTypeface.cpp | match: likely
  ;; Initial table slot: 2129
  (func $fn_10118 (type 8) (param i32 i32 i32 i32) (result i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    i32.const 362
    i32.store offset=4
    local.get 0
    i32.const 44920
    i32.store
    i32.const 125648
    local.get 0
    call $fn_231
    unreachable)
  ;; Function 10119
  ;; Initial table slot: 2131
  (func $fn_10119 (type 4) (param i32 i32 i32)
    (local i32)
    local.get 1
    local.get 2
    i32.const 0
    i32.const -1
    i32.const 0
    local.get 1
    i32.load
    i32.load offset=120
    call_indirect (type 10)
    local.tee 3
    if  ;; label = @1
      local.get 0
      i32.const 0
      local.get 3
      call $fn_395
      local.get 1
      local.get 2
      i32.const 0
      local.get 3
      local.get 0
      i32.load
      i32.load offset=12
      local.get 1
      i32.load
      i32.load offset=120
      call_indirect (type 10)
      drop
      return
    end
    local.get 0
    i32.const 0
    i32.store)
  ;; Function 10120
  ;; Public source: SkMatrix::Poly4Proc(SkPoint const*, SkMatrix*) | src/core/SkMatrix.cpp | match: exact
  ;; Initial table slot: 13
  (func $fn_10120 (type 3) (param i32 i32) (result i32)
    (local f32 f32 f32 f32 f32 f32 f32 f32 f32)
    local.get 0
    f32.load offset=20
    local.tee 4
    local.get 0
    f32.load offset=28
    f32.sub
    local.set 2
    local.get 4
    local.get 0
    f32.load offset=12
    f32.sub
    local.set 3
    local.get 0
    f32.load offset=16
    local.tee 6
    local.get 0
    f32.load offset=8
    f32.sub
    local.set 5
    local.get 4
    local.get 0
    f32.load offset=4
    f32.sub
    local.set 8
    local.get 6
    local.get 0
    f32.load
    local.tee 10
    f32.sub
    local.set 9
    block (result f32)  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 6
            local.get 0
            f32.load offset=24
            local.tee 7
            f32.sub
            local.tee 4
            f32.const 0x0p+0 (;=0;)
            f32.gt
            if  ;; label = @5
              local.get 2
              f32.const 0x0p+0 (;=0;)
              f32.gt
              i32.eqz
              br_if 1 (;@4;)
              local.get 2
              local.get 4
              f32.lt
              br_if 3 (;@2;)
              br 2 (;@3;)
            end
            local.get 2
            f32.const 0x0p+0 (;=0;)
            f32.gt
            if  ;; label = @5
              local.get 2
              local.get 4
              f32.neg
              f32.lt
              br_if 3 (;@2;)
              br 2 (;@3;)
            end
            local.get 2
            local.get 4
            f32.gt
            i32.eqz
            br_if 1 (;@3;)
            br 2 (;@2;)
          end
          local.get 4
          local.get 2
          f32.neg
          f32.gt
          br_if 1 (;@2;)
        end
        local.get 5
        local.get 3
        local.get 4
        f32.mul
        local.get 2
        f32.div
        f32.sub
        local.tee 6
        local.get 6
        f32.mul
        f32.const 0x0p+0 (;=0;)
        f32.eq
        if  ;; label = @3
          i32.const 0
          return
        end
        local.get 9
        local.get 5
        f32.sub
        local.get 8
        local.get 3
        f32.sub
        local.get 4
        f32.mul
        local.get 2
        f32.div
        f32.sub
        local.get 6
        f32.div
        br 1 (;@1;)
      end
      local.get 5
      local.get 2
      f32.mul
      local.get 4
      f32.div
      local.get 3
      f32.sub
      local.tee 6
      local.get 6
      f32.mul
      f32.const 0x0p+0 (;=0;)
      f32.eq
      if  ;; label = @2
        i32.const 0
        return
      end
      local.get 3
      local.get 9
      local.get 5
      f32.sub
      local.get 2
      f32.mul
      local.get 4
      f32.div
      local.get 8
      f32.sub
      f32.add
      local.get 6
      f32.div
    end
    local.set 6
    local.get 1
    local.get 7
    local.get 7
    block (result f32)  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 5
            f32.const 0x0p+0 (;=0;)
            f32.gt
            if  ;; label = @5
              local.get 3
              f32.const 0x0p+0 (;=0;)
              f32.gt
              i32.eqz
              br_if 1 (;@4;)
              local.get 3
              local.get 5
              f32.lt
              br_if 3 (;@2;)
              br 2 (;@3;)
            end
            local.get 3
            f32.const 0x0p+0 (;=0;)
            f32.gt
            if  ;; label = @5
              local.get 3
              local.get 5
              f32.neg
              f32.lt
              br_if 3 (;@2;)
              br 2 (;@3;)
            end
            local.get 3
            local.get 5
            f32.gt
            i32.eqz
            br_if 1 (;@3;)
            br 2 (;@2;)
          end
          local.get 5
          local.get 3
          f32.neg
          f32.gt
          br_if 1 (;@2;)
        end
        local.get 5
        local.get 2
        f32.mul
        local.get 3
        f32.div
        local.get 4
        f32.sub
        local.tee 7
        local.get 7
        f32.mul
        f32.const 0x0p+0 (;=0;)
        f32.eq
        if  ;; label = @3
          i32.const 0
          return
        end
        local.get 4
        local.get 5
        local.get 8
        local.get 2
        f32.sub
        f32.mul
        local.get 3
        f32.div
        local.get 9
        f32.sub
        f32.add
        local.get 7
        f32.div
        br 1 (;@1;)
      end
      local.get 2
      local.get 3
      local.get 4
      f32.mul
      local.get 5
      f32.div
      f32.sub
      local.tee 7
      local.get 7
      f32.mul
      f32.const 0x0p+0 (;=0;)
      f32.eq
      if  ;; label = @2
        i32.const 0
        return
      end
      local.get 8
      local.get 2
      f32.sub
      local.get 3
      local.get 9
      local.get 4
      f32.sub
      f32.mul
      local.get 5
      f32.div
      f32.sub
      local.get 7
      f32.div
    end
    local.tee 2
    f32.mul
    f32.add
    local.get 10
    f32.sub
    f32.store
    local.get 0
    f32.load offset=4
    local.set 5
    local.get 0
    f32.load offset=28
    local.set 3
    local.get 1
    local.get 2
    f32.store offset=24
    local.get 1
    local.get 3
    local.get 2
    local.get 3
    f32.mul
    f32.add
    local.get 5
    f32.sub
    f32.store offset=12
    local.get 1
    local.get 0
    f32.load offset=8
    local.tee 2
    local.get 6
    local.get 2
    f32.mul
    f32.add
    local.get 0
    f32.load
    f32.sub
    f32.store offset=4
    local.get 0
    f32.load offset=4
    local.set 3
    local.get 0
    f32.load offset=12
    local.set 2
    local.get 1
    local.get 6
    f32.store offset=28
    local.get 1
    local.get 2
    local.get 6
    local.get 2
    f32.mul
    f32.add
    local.get 3
    f32.sub
    f32.store offset=16
    local.get 1
    local.get 0
    f32.load
    f32.store offset=8
    local.get 0
    f32.load offset=4
    local.set 2
    local.get 1
    i64.const 550821167104
    i64.store offset=32 align=4
    local.get 1
    local.get 2
    f32.store offset=20
    i32.const 1)
  ;; Function 10121
  ;; Public source: SkOTUtils::LocalizedStrings_SingleName::next(SkTypeface::LocalizedString*) | src/ports/SkFontHost_FreeType.cpp | match: likely
  ;; Initial table slot: 2126
  (func $fn_10121 (type 3) (param i32 i32) (result i32)
    local.get 1
    local.get 0
    i32.const 4
    i32.add
    call $fn_550
    local.get 1
    i32.const 4
    i32.add
    local.get 0
    i32.const 8
    i32.add
    call $fn_550
    local.get 0
    i32.load8_u offset=12
    local.get 0
    i32.const 0
    i32.store8 offset=12)
  ;; Function 10122
  ;; Public source: SkOTUtils::LocalizedStrings_SingleName::~LocalizedStrings_SingleName() | match: likely
  ;; Initial table slot: 2125
  (func $fn_10122 (type 0) (param i32)
    local.get 0
    i32.const 928520
    i32.store
    local.get 0
    i32.const 8
    i32.add
    call $fn_209
    drop
    local.get 0
    i32.const 4
    i32.add
    call $fn_209
    drop
    local.get 0
    call $free)
  ;; Function 10123
  ;; Public source: SkOTUtils::LocalizedStrings_SingleName::~LocalizedStrings_SingleName() | src/ports/SkFontHost_FreeType.cpp | match: exact
  ;; Initial table slot: 2124
  (func $fn_10123 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 928520
    i32.store
    local.get 0
    i32.const 8
    i32.add
    call $fn_209
    drop
    local.get 0
    i32.const 4
    i32.add
    call $fn_209
    drop
    local.get 0)
  ;; Function 10124
  ;; Initial table slot: 2123
  (func $fn_10124 (type 1) (param i32) (result i32)
    i32.const 1718773093)
  ;; Function 10125
  ;; Public source: SkFontScanner_FreeType::scanFace(SkStreamAsset*, int, int*) const | src/ports/SkFontHost_FreeType.cpp | match: likely
  ;; Initial table slot: 2120
  (func $fn_10125 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 4
    global.set 0
    local.get 0
    i32.const 8
    i32.add
    local.set 6
    local.get 0
    i32.const 1
    i32.atomic.rmw.sub offset=8
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 6
      call $fn_253
    end
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=4
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.const -1
      i32.xor
      local.set 2
      local.get 4
      i32.const 0
      i32.store offset=76
      local.get 4
      i64.const 0
      i64.store offset=68 align=4
      local.get 4
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=52 align=4
      local.get 4
      block (result i32)  ;; label = @2
        local.get 1
        local.get 1
        i32.load
        i32.load offset=48
        call_indirect (type 1)
        local.tee 5
        if  ;; label = @3
          local.get 4
          local.get 5
          i32.store offset=52
          local.get 4
          local.get 1
          local.get 1
          i32.load
          i32.load offset=44
          call_indirect (type 1)
          i32.store offset=56
          i32.const 1
          br 1 (;@2;)
        end
        local.get 4
        i64.const 0
        i64.store offset=32
        local.get 4
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=16 align=8
        local.get 4
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store align=8
        local.get 1
        local.get 1
        i32.load
        i32.load offset=44
        call_indirect (type 1)
        local.set 5
        local.get 4
        i32.const 2067
        i32.store offset=24
        local.get 4
        i32.const 2068
        i32.store offset=20
        local.get 4
        local.get 1
        i32.store offset=12
        local.get 4
        local.get 5
        i32.store offset=4
        local.get 4
        local.get 4
        i32.store offset=64
        i32.const 2
      end
      i32.store offset=48
      local.get 0
      i32.load offset=4
      local.get 4
      i32.const 48
      i32.add
      local.get 2
      local.get 4
      i32.const 44
      i32.add
      i32.const 1
      call $fn_2095
      local.set 1
      i32.const 0
      local.get 4
      i32.load offset=44
      local.tee 0
      local.get 1
      select
      local.tee 1
      i32.const 0
      i32.ne
      local.set 5
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          local.get 0
          i32.load16_s offset=14
          i32.store
          br 1 (;@2;)
        end
        local.get 1
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 0
      call $fn_1553
    end
    local.get 6
    i32.const 1
    i32.atomic.rmw.add
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 6
      i32.const 1
      call $fn_255
    end
    local.get 4
    i32.const 80
    i32.add
    global.set 0
    local.get 5)
  ;; Function 10126
  ;; Public source: SkMatrix::Poly3Proc(SkPoint const*, SkMatrix*) | src/core/SkMatrix.cpp | match: exact
  ;; Initial table slot: 12
  (func $fn_10126 (type 3) (param i32 i32) (result i32)
    (local f32 f32)
    local.get 1
    local.get 0
    f32.load offset=16
    local.get 0
    f32.load
    f32.sub
    f32.store
    local.get 0
    f32.load offset=4
    local.set 2
    local.get 0
    f32.load offset=20
    local.set 3
    local.get 1
    i32.const 0
    i32.store offset=24
    local.get 1
    local.get 3
    local.get 2
    f32.sub
    f32.store offset=12
    local.get 1
    local.get 0
    f32.load offset=8
    local.get 0
    f32.load
    f32.sub
    f32.store offset=4
    local.get 0
    f32.load offset=4
    local.set 2
    local.get 0
    f32.load offset=12
    local.set 3
    local.get 1
    i32.const 0
    i32.store offset=28
    local.get 1
    local.get 3
    local.get 2
    f32.sub
    f32.store offset=16
    local.get 1
    local.get 0
    f32.load
    f32.store offset=8
    local.get 0
    f32.load offset=4
    local.set 2
    local.get 1
    i64.const 550821167104
    i64.store offset=32 align=4
    local.get 1
    local.get 2
    f32.store offset=20
    i32.const 1)
  ;; Function 10127
  ;; Public source: SkFontScanner_FreeType::scanFile(SkStreamAsset*, int*) const | src/ports/SkFontHost_FreeType.cpp | match: likely
  ;; Initial table slot: 2119
  (func $fn_10127 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    i32.const 8
    i32.add
    local.set 5
    local.get 0
    i32.const 1
    i32.atomic.rmw.sub offset=8
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 5
      call $fn_253
    end
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=4
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.const 0
      i32.store offset=76
      local.get 3
      i64.const 0
      i64.store offset=68 align=4
      local.get 3
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=52 align=4
      local.get 3
      block (result i32)  ;; label = @2
        local.get 1
        local.get 1
        i32.load
        i32.load offset=48
        call_indirect (type 1)
        local.tee 4
        if  ;; label = @3
          local.get 3
          local.get 4
          i32.store offset=52
          local.get 3
          local.get 1
          local.get 1
          i32.load
          i32.load offset=44
          call_indirect (type 1)
          i32.store offset=56
          i32.const 1
          br 1 (;@2;)
        end
        local.get 3
        i64.const 0
        i64.store offset=32
        local.get 3
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=16 align=8
        local.get 3
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store align=8
        local.get 1
        local.get 1
        i32.load
        i32.load offset=44
        call_indirect (type 1)
        local.set 4
        local.get 3
        i32.const 2067
        i32.store offset=24
        local.get 3
        i32.const 2068
        i32.store offset=20
        local.get 3
        local.get 1
        i32.store offset=12
        local.get 3
        local.get 4
        i32.store offset=4
        local.get 3
        local.get 3
        i32.store offset=64
        i32.const 2
      end
      i32.store offset=48
      local.get 0
      i32.load offset=4
      local.get 3
      i32.const 48
      i32.add
      i32.const -1
      local.get 3
      i32.const 44
      i32.add
      i32.const 1
      call $fn_2095
      local.set 1
      i32.const 0
      local.get 3
      i32.load offset=44
      local.tee 0
      local.get 1
      select
      local.tee 1
      i32.const 0
      i32.ne
      local.set 4
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          local.get 0
          i32.load
          i32.store
          br 1 (;@2;)
        end
        local.get 1
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 0
      call $fn_1553
    end
    local.get 5
    i32.const 1
    i32.atomic.rmw.add
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 5
      i32.const 1
      call $fn_255
    end
    local.get 3
    i32.const 80
    i32.add
    global.set 0
    local.get 4)
  ;; Function 10128
  ;; Public source: SkFontScanner_FreeType::~SkFontScanner_FreeType() | match: likely
  ;; Initial table slot: 2118
  (func $fn_10128 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.const 928248
    i32.store
    local.get 0
    i32.load offset=4
    local.tee 1
    if  ;; label = @1
      local.get 1
      call $fn_2617
    end
    local.get 0
    i32.const 8
    i32.add
    call $fn_339
    drop
    local.get 0
    call $free)
  ;; Function 10129
  ;; Public source: SkFontScanner_FreeType::~SkFontScanner_FreeType() | src/ports/SkFontHost_FreeType.cpp | match: exact
  ;; Initial table slot: 2117
  (func $fn_10129 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 928248
    i32.store
    local.get 0
    i32.load offset=4
    local.tee 1
    if  ;; label = @1
      local.get 1
      call $fn_2617
    end
    local.get 0
    i32.const 8
    i32.add
    call $fn_339
    drop
    local.get 0)
  ;; Function 10130
  ;; Public source: __cxx_global_array_dtor | match: likely
  ;; Initial table slot: 2069
  (func $fn_10130 (type 0) (param i32)
    i32.const 1853512
    i32.const 928248
    i32.store
    i32.const 1853516
    i32.load
    local.tee 0
    if  ;; label = @1
      local.get 0
      call $fn_2617
    end
    i32.const 1853520
    call $fn_339
    drop)
  ;; Function 10131
  ;; Public source: SkTypeface_FreeTypeStream::onGetFontDescriptor(SkFontDescriptor*, bool*) const | src/ports/SkFontHost_FreeType.cpp | match: exact
  ;; Initial table slot: 2114
  (func $fn_10131 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    local.get 1
    local.get 0
    i32.load offset=116
    i32.const 8
    i32.add
    call $fn_1775
    local.get 0
    local.get 0
    i32.load
    i32.load offset=20
    call_indirect (type 1)
    local.set 4
    local.get 1
    i32.const 1718773093
    i32.store offset=80
    local.get 1
    local.get 4
    i32.store offset=12
    local.get 1
    local.get 0
    i32.load offset=120
    local.tee 4
    i32.load offset=8
    i32.store offset=64
    local.get 1
    local.get 4
    i32.load offset=16
    local.tee 5
    i32.store offset=68
    local.get 5
    if (result i32)  ;; label = @1
      local.get 5
      i32.const 8
      call $fn_277
    else
      i32.const 0
    end
    local.set 0
    local.get 1
    i32.load offset=72
    local.set 3
    local.get 1
    local.get 0
    i32.store offset=72
    local.get 3
    if  ;; label = @1
      local.get 3
      call $free_if_nonzero_208
      local.get 1
      i32.load offset=72
      local.set 0
    end
    block  ;; label = @1
      local.get 5
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      i32.const 0
      local.set 1
      local.get 5
      i32.const 4
      i32.ge_u
      if  ;; label = @2
        local.get 5
        i32.const 2147483644
        i32.and
        local.set 7
        loop  ;; label = @3
          local.get 0
          local.get 1
          i32.const 3
          i32.shl
          local.tee 3
          i32.add
          local.get 4
          i32.load offset=40
          local.get 3
          i32.add
          i64.load align=4
          i64.store align=4
          local.get 0
          local.get 3
          i32.const 8
          i32.or
          local.tee 6
          i32.add
          local.get 4
          i32.load offset=40
          local.get 6
          i32.add
          i64.load align=4
          i64.store align=4
          local.get 0
          local.get 3
          i32.const 16
          i32.or
          local.tee 6
          i32.add
          local.get 4
          i32.load offset=40
          local.get 6
          i32.add
          i64.load align=4
          i64.store align=4
          local.get 0
          local.get 3
          i32.const 24
          i32.or
          local.tee 3
          i32.add
          local.get 4
          i32.load offset=40
          local.get 3
          i32.add
          i64.load align=4
          i64.store align=4
          local.get 1
          i32.const 4
          i32.add
          local.set 1
          local.get 8
          i32.const 4
          i32.add
          local.tee 8
          local.get 7
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 5
      i32.const 3
      i32.and
      local.tee 5
      i32.eqz
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 0
        local.get 1
        i32.const 3
        i32.shl
        local.tee 3
        i32.add
        local.get 4
        i32.load offset=40
        local.get 3
        i32.add
        i64.load align=4
        i64.store align=4
        local.get 1
        i32.const 1
        i32.add
        local.set 1
        local.get 9
        i32.const 1
        i32.add
        local.tee 9
        local.get 5
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 2
    i32.const 1
    i32.store8)
  ;; Function 10132
  ;; Initial table slot: 2112
  (func $fn_10132 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    local.get 6
    local.get 1
    local.get 1
    i32.load
    i32.load offset=20
    call_indirect (type 1)
    i32.store offset=8
    local.get 6
    i32.const 8
    i32.add
    local.set 8
    global.get 0
    i32.const 192
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      i32.const 1853540
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1853540
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 12
      call $allocate_or_abort_207
      local.tee 3
      i32.const 0
      i32.store offset=8
      local.get 3
      i32.const 0
      i32.store8 offset=4
      local.get 3
      i32.const 1
      i32.store
      i32.const 1853536
      local.get 3
      i32.store
      i32.const 1853540
      i32.const 257
      i32.store16 align=1
    end
    i32.const 1853536
    i32.load
    local.tee 3
    i32.const 1
    i32.atomic.rmw.sub
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 3
      call $fn_253
    end
    block  ;; label = @1
      local.get 1
      call $fn_830
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.load
      local.tee 7
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      i64.const 34359738368
      i64.store offset=184 align=4
      local.get 4
      local.get 4
      i32.const 100
      i32.add
      local.tee 3
      i32.store offset=180
      block  ;; label = @2
        local.get 7
        local.get 3
        call $fn_3441
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        block (result i32)  ;; label = @3
          local.get 4
          i32.load offset=184
          local.tee 3
          i32.const 5
          i32.ge_u
          if  ;; label = @4
            local.get 3
            i32.const 8
            call $fn_277
            br 1 (;@3;)
          end
          local.get 4
          i32.const 68
          i32.add
          i32.const 0
          local.get 3
          select
        end
        local.tee 5
        i32.store offset=64
        local.get 7
        local.get 5
        local.get 3
        call $fn_3440
        local.set 5
        local.get 4
        i32.const 60
        i32.add
        local.tee 7
        i32.const 1853300
        i32.store
        local.get 4
        block (result i32)  ;; label = @3
          local.get 3
          i32.const 5
          i32.ge_u
          if  ;; label = @4
            local.get 3
            i32.const 4
            call $fn_277
            br 1 (;@3;)
          end
          local.get 4
          i32.const 44
          i32.add
          i32.const 0
          local.get 3
          select
        end
        local.tee 9
        i32.store offset=40
        local.get 4
        local.get 3
        i32.const 0
        local.get 3
        local.get 5
        i32.eq
        local.tee 5
        select
        i32.store offset=36
        local.get 4
        local.get 4
        i32.load offset=64
        i32.const 0
        local.get 5
        select
        i32.store offset=32
        local.get 4
        local.get 2
        i64.load offset=4 align=4
        local.tee 13
        i64.store offset=24
        local.get 4
        local.get 13
        i64.store
        local.get 4
        local.get 4
        i64.load offset=32 align=4
        i64.store offset=8
        local.get 4
        i32.const 100
        i32.add
        local.get 4
        i32.const 8
        i32.add
        local.get 4
        local.get 9
        local.get 8
        call $fn_5505
        local.get 1
        local.get 4
        i32.const 20
        i32.add
        call $fn_2574
        local.set 8
        local.get 2
        i32.load offset=16
        local.set 9
        local.get 2
        i32.load offset=12
        local.set 10
        local.get 2
        i32.load offset=20
        local.set 2
        local.get 4
        i32.load offset=40
        local.set 11
        i32.const 76
        call $allocate_or_abort_207
        local.set 5
        local.get 4
        i32.load offset=20
        local.set 12
        local.get 5
        local.get 2
        i32.store offset=16
        local.get 5
        local.get 3
        i32.store offset=12
        local.get 5
        local.get 10
        i32.store offset=8
        local.get 5
        local.get 12
        i32.store offset=4
        local.get 5
        local.get 8
        i32.store
        local.get 5
        block (result i32)  ;; label = @3
          local.get 3
          i32.const 5
          i32.ge_u
          if  ;; label = @4
            local.get 3
            i32.const 4
            call $fn_277
            br 1 (;@3;)
          end
          local.get 5
          i32.const 24
          i32.add
          i32.const 0
          local.get 3
          select
        end
        i32.store offset=20
        block  ;; label = @3
          local.get 2
          i32.const 5
          i32.ge_u
          if  ;; label = @4
            local.get 2
            i32.const 8
            call $fn_277
            local.set 2
            local.get 5
            i32.load offset=12
            local.set 3
            br 1 (;@3;)
          end
          local.get 5
          i32.const 44
          i32.add
          i32.const 0
          local.get 2
          select
          local.set 2
        end
        local.get 5
        local.get 2
        i32.store offset=40
        local.get 3
        i32.const 0
        i32.gt_s
        if  ;; label = @3
          local.get 5
          i32.load offset=20
          local.set 2
          i32.const 0
          local.set 3
          loop  ;; label = @4
            local.get 2
            local.get 3
            i32.const 2
            i32.shl
            local.tee 8
            i32.add
            local.get 8
            local.get 11
            i32.add
            i32.load
            i32.store
            local.get 3
            i32.const 1
            i32.add
            local.tee 3
            local.get 5
            i32.load offset=12
            i32.lt_s
            br_if 0 (;@4;)
          end
        end
        i32.const 0
        local.set 3
        local.get 5
        i32.load offset=16
        i32.const 0
        i32.gt_s
        if  ;; label = @3
          loop  ;; label = @4
            local.get 3
            i32.const 3
            i32.shl
            local.tee 2
            local.get 5
            i32.load offset=40
            i32.add
            local.get 2
            local.get 9
            i32.add
            i64.load align=4
            i64.store align=4
            local.get 3
            i32.const 1
            i32.add
            local.tee 3
            local.get 5
            i32.load offset=16
            i32.lt_s
            br_if 0 (;@4;)
          end
        end
        local.get 4
        i32.load offset=40
        local.tee 2
        local.get 4
        i32.const 44
        i32.add
        i32.ne
        if  ;; label = @3
          local.get 2
          call $free_if_nonzero_208
        end
        local.get 7
        call $fn_209
        drop
        local.get 4
        i32.load offset=64
        local.tee 2
        local.get 4
        i32.const 68
        i32.add
        i32.eq
        br_if 0 (;@2;)
        local.get 2
        call $free_if_nonzero_208
      end
      local.get 4
      i32.load8_u offset=188
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      i32.load offset=180
      call $free_if_nonzero_208
    end
    block  ;; label = @1
      i32.const 1853540
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1853540
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 12
      call $allocate_or_abort_207
      local.tee 2
      i32.const 0
      i32.store offset=8
      local.get 2
      i32.const 0
      i32.store8 offset=4
      local.get 2
      i32.const 1
      i32.store
      i32.const 1853536
      local.get 2
      i32.store
      i32.const 1853540
      i32.const 257
      i32.store16 align=1
    end
    i32.const 1853536
    i32.load
    local.tee 2
    i32.const 1
    i32.atomic.rmw.add
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 2
      i32.const 1
      call $fn_255
    end
    local.get 4
    i32.const 192
    i32.add
    global.set 0
    block  ;; label = @1
      local.get 5
      i32.eqz
      if  ;; label = @2
        i32.const 0
        local.set 1
        br 1 (;@1;)
      end
      local.get 6
      i32.const 4
      i32.add
      local.tee 2
      i32.const 1853300
      i32.store
      local.get 1
      local.get 2
      local.get 1
      i32.load
      i32.load offset=100
      call_indirect (type 2)
      local.get 1
      local.get 1
      i32.load
      i32.load offset=24
      call_indirect (type 1)
      local.set 3
      i32.const 128
      call $allocate_or_abort_207
      local.get 6
      i32.const 12
      i32.add
      local.set 1
      block  ;; label = @2
        local.get 2
        i32.load
        local.tee 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        i32.const 1853300
        i32.eq
        br_if 0 (;@2;)
        local.get 4
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
      end
      local.get 1
      local.get 4
      i32.store
      local.get 1
      local.set 4
      local.get 6
      i32.const 8
      i32.add
      local.get 3
      call $fn_2575
      local.tee 1
      i32.const 0
      i32.store offset=40
      local.get 1
      i32.const 0
      i32.store8 offset=38
      local.get 1
      i32.const 927952
      i32.store
      local.get 1
      i64.const 0
      i64.store offset=44 align=4
      local.get 1
      i32.const 0
      i32.store offset=68
      local.get 1
      i64.const 0
      i64.store offset=56 align=4
      local.get 1
      i32.const 0
      i32.store8 offset=52
      local.get 1
      i32.const 0
      i32.store8 offset=64
      local.get 1
      i32.const 72
      i32.add
      call $fn_2577
      local.get 1
      i32.const 928100
      i32.store
      local.get 1
      i32.const 0
      i32.store8 offset=112
      block  ;; label = @2
        local.get 4
        i32.load
        local.tee 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        i32.const 1853300
        i32.eq
        br_if 0 (;@2;)
        local.get 3
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
      end
      local.get 1
      local.get 3
      i32.store offset=116
      local.get 1
      local.get 5
      i32.store offset=120
      local.get 4
      call $fn_209
      drop
      local.get 2
      call $fn_209
      drop
    end
    local.get 0
    local.get 1
    i32.store
    local.get 6
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 10133
  ;; Public source: SkTypeface_FreeTypeStream::onMakeFontData() const | src/ports/SkFontHost_FreeType.cpp | match: exact
  ;; Initial table slot: 2116
  (func $fn_10133 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 v128)
    local.get 0
    i32.load offset=120
    local.set 0
    i32.const 76
    call $allocate_or_abort_207
    local.tee 2
    local.get 0
    i32.load
    local.tee 1
    local.get 1
    i32.load
    i32.load offset=56
    call_indirect (type 1)
    i32.store
    local.get 2
    local.get 0
    v128.load offset=4 align=4
    local.tee 6
    v128.store offset=4 align=4
    block (result i32)  ;; label = @1
      local.get 6
      i32x4.extract_lane 2
      local.tee 1
      i32.const 5
      i32.ge_u
      if  ;; label = @2
        local.get 1
        i32.const 4
        call $fn_277
        local.set 3
        local.get 2
        i32.load offset=16
        br 1 (;@1;)
      end
      local.get 2
      i32.const 24
      i32.add
      i32.const 0
      local.get 1
      select
      local.set 3
      local.get 6
      i32x4.extract_lane 3
    end
    local.set 1
    local.get 2
    local.get 3
    i32.store offset=20
    local.get 2
    block (result i32)  ;; label = @1
      local.get 1
      i32.const 5
      i32.ge_u
      if  ;; label = @2
        local.get 1
        i32.const 8
        call $fn_277
        br 1 (;@1;)
      end
      local.get 2
      i32.const 44
      i32.add
      i32.const 0
      local.get 1
      select
    end
    i32.store offset=40
    local.get 2
    i32.load offset=12
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 2
      i32.load offset=20
      local.set 3
      local.get 0
      i32.load offset=20
      local.set 4
      i32.const 0
      local.set 1
      loop  ;; label = @2
        local.get 3
        local.get 1
        i32.const 2
        i32.shl
        local.tee 5
        i32.add
        local.get 4
        local.get 5
        i32.add
        i32.load
        i32.store
        local.get 1
        i32.const 1
        i32.add
        local.tee 1
        local.get 2
        i32.load offset=12
        i32.lt_s
        br_if 0 (;@2;)
      end
    end
    local.get 2
    i32.load offset=16
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      i32.const 0
      local.set 1
      loop  ;; label = @2
        local.get 1
        i32.const 3
        i32.shl
        local.tee 3
        local.get 2
        i32.load offset=40
        i32.add
        local.get 0
        i32.load offset=40
        local.get 3
        i32.add
        i64.load align=4
        i64.store align=4
        local.get 1
        i32.const 1
        i32.add
        local.tee 1
        local.get 2
        i32.load offset=16
        i32.lt_s
        br_if 0 (;@2;)
      end
    end
    local.get 2)
  ;; Function 10134
  ;; Public source: SkTypeface_FreeTypeStream::onOpenStream(int*) const | src/ports/SkFontHost_FreeType.cpp | match: exact
  ;; Initial table slot: 2113
  (func $fn_10134 (type 3) (param i32 i32) (result i32)
    local.get 1
    local.get 0
    i32.load offset=120
    local.tee 0
    i32.load offset=4
    i32.store
    local.get 0
    i32.load
    local.tee 0
    local.get 0
    i32.load
    i32.load offset=56
    call_indirect (type 1))
  ;; Function 10135
  ;; Public source: SkMatrix::Poly2Proc(SkPoint const*, SkMatrix*) | src/core/SkMatrix.cpp | match: exact
  ;; Initial table slot: 11
  (func $fn_10135 (type 3) (param i32 i32) (result i32)
    (local f32 f32)
    local.get 1
    local.get 0
    f32.load offset=12
    local.get 0
    f32.load offset=4
    f32.sub
    f32.store
    local.get 0
    f32.load offset=8
    local.set 2
    local.get 0
    f32.load
    local.set 3
    local.get 1
    i32.const 0
    i32.store offset=24
    local.get 1
    local.get 3
    local.get 2
    f32.sub
    f32.store offset=12
    local.get 1
    local.get 0
    f32.load offset=8
    local.get 0
    f32.load
    f32.sub
    f32.store offset=4
    local.get 0
    f32.load offset=4
    local.set 2
    local.get 0
    f32.load offset=12
    local.set 3
    local.get 1
    i32.const 0
    i32.store offset=28
    local.get 1
    local.get 3
    local.get 2
    f32.sub
    f32.store offset=16
    local.get 1
    local.get 0
    f32.load
    f32.store offset=8
    local.get 0
    f32.load offset=4
    local.set 2
    local.get 1
    i64.const 550821167104
    i64.store offset=32 align=4
    local.get 1
    local.get 2
    f32.store offset=20
    i32.const 1)
  ;; Function 10136
  ;; Public source: SkTypeface_FreeTypeStream::~SkTypeface_FreeTypeStream() | match: likely
  ;; Initial table slot: 2111
  (func $fn_10136 (type 0) (param i32)
    (local i32 i32)
    local.get 0
    i32.load offset=120
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=120
    local.get 0
    i32.const 928100
    i32.store
    local.get 1
    if  ;; label = @1
      local.get 1
      i32.load offset=40
      local.tee 2
      local.get 1
      i32.const 44
      i32.add
      i32.ne
      if  ;; label = @2
        local.get 2
        call $free_if_nonzero_208
      end
      local.get 1
      i32.load offset=20
      local.tee 2
      local.get 1
      i32.const 24
      i32.add
      i32.ne
      if  ;; label = @2
        local.get 2
        call $free_if_nonzero_208
      end
      local.get 1
      i32.load
      local.set 2
      local.get 1
      i32.const 0
      i32.store
      local.get 2
      if  ;; label = @2
        local.get 2
        local.get 2
        i32.load
        i32.load offset=4
        call_indirect (type 0)
      end
      local.get 1
      call $free
    end
    local.get 0
    i32.const 116
    i32.add
    call $fn_209
    drop
    local.get 0
    call $fn_2065
    call $free)
  ;; Function 10137
  ;; Public source: SkTypeface_FreeTypeStream::~SkTypeface_FreeTypeStream() | src/ports/SkFontHost_FreeType.cpp | match: exact
  ;; Initial table slot: 2110
  (func $fn_10137 (type 1) (param i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.load offset=120
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=120
    local.get 0
    i32.const 928100
    i32.store
    local.get 1
    if  ;; label = @1
      local.get 1
      i32.load offset=40
      local.tee 2
      local.get 1
      i32.const 44
      i32.add
      i32.ne
      if  ;; label = @2
        local.get 2
        call $free_if_nonzero_208
      end
      local.get 1
      i32.load offset=20
      local.tee 2
      local.get 1
      i32.const 24
      i32.add
      i32.ne
      if  ;; label = @2
        local.get 2
        call $free_if_nonzero_208
      end
      local.get 1
      i32.load
      local.set 2
      local.get 1
      i32.const 0
      i32.store
      local.get 2
      if  ;; label = @2
        local.get 2
        local.get 2
        i32.load
        i32.load offset=4
        call_indirect (type 0)
      end
      local.get 1
      call $free
    end
    local.get 0
    i32.const 116
    i32.add
    call $fn_209
    drop
    local.get 0
    call $fn_2065)
  ;; Function 10138
  ;; Initial table slot: 2107
  (func $fn_10138 (type 4) (param i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      i32.const 1853540
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1853540
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 12
      call $allocate_or_abort_207
      local.tee 3
      i32.const 0
      i32.store offset=8
      local.get 3
      i32.const 0
      i32.store8 offset=4
      local.get 3
      i32.const 1
      i32.store
      i32.const 1853536
      local.get 3
      i32.store
      i32.const 1853540
      i32.const 257
      i32.store16 align=1
    end
    i32.const 1853536
    i32.load
    local.tee 3
    i32.const 1
    i32.atomic.rmw.sub
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 3
      call $fn_253
    end
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        call $fn_830
        local.tee 1
        if  ;; label = @3
          local.get 1
          i32.load
          local.tee 1
          br_if 1 (;@2;)
        end
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      local.get 4
      i32.const 0
      i32.store offset=12
      local.get 1
      local.get 2
      i32.const 0
      i32.const 0
      local.get 4
      i32.const 12
      i32.add
      call $fn_2619
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      local.get 0
      i32.const 0
      local.get 4
      i32.load offset=12
      call $fn_395
      local.get 0
      i32.load
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      local.get 2
      i32.const 0
      local.get 3
      i32.load offset=12
      local.get 4
      i32.const 12
      i32.add
      call $fn_2619
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load
      local.set 1
      local.get 0
      i32.const 0
      i32.store
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=4
      local.tee 0
      if  ;; label = @2
        local.get 1
        i32.load offset=12
        local.get 1
        i32.load offset=8
        local.get 0
        call_indirect (type 2)
      end
      local.get 1
      call $free
    end
    block  ;; label = @1
      i32.const 1853540
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1853540
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 12
      call $allocate_or_abort_207
      local.tee 0
      i32.const 0
      i32.store offset=8
      local.get 0
      i32.const 0
      i32.store8 offset=4
      local.get 0
      i32.const 1
      i32.store
      i32.const 1853536
      local.get 0
      i32.store
      i32.const 1853540
      i32.const 257
      i32.store16 align=1
    end
    i32.const 1853536
    i32.load
    local.tee 0
    i32.const 1
    i32.atomic.rmw.add
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 0
      i32.const 1
      call $fn_255
    end
    local.get 4
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 10139
  ;; Public source: SkTypeface_FreeType::onGetTableData(unsigned int, unsigned long, unsigned long, void*) const | src/ports/SkFontHost_FreeType.cpp | match: likely
  ;; Initial table slot: 2106
  (func $fn_10139 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    block  ;; label = @1
      i32.const 1853540
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1853540
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 12
      call $allocate_or_abort_207
      local.tee 5
      i32.const 0
      i32.store offset=8
      local.get 5
      i32.const 0
      i32.store8 offset=4
      local.get 5
      i32.const 1
      i32.store
      i32.const 1853536
      local.get 5
      i32.store
      i32.const 1853540
      i32.const 257
      i32.store16 align=1
    end
    i32.const 0
    local.set 5
    i32.const 1853536
    i32.load
    local.tee 7
    i32.const 1
    i32.atomic.rmw.sub
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 7
      call $fn_253
    end
    block  ;; label = @1
      local.get 0
      call $fn_830
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 6
      i32.const 0
      i32.store offset=12
      local.get 0
      local.get 1
      i32.const 0
      i32.const 0
      local.get 6
      i32.const 12
      i32.add
      call $fn_2619
      br_if 0 (;@1;)
      local.get 6
      i32.load offset=12
      local.tee 7
      local.get 2
      i32.lt_u
      br_if 0 (;@1;)
      local.get 6
      local.get 7
      local.get 2
      i32.sub
      local.tee 5
      local.get 3
      local.get 3
      local.get 5
      i32.gt_u
      select
      local.tee 5
      i32.store offset=8
      local.get 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      local.get 2
      local.get 4
      local.get 6
      i32.const 8
      i32.add
      call $fn_2619
      local.set 0
      i32.const 0
      local.get 6
      i32.load offset=8
      local.get 0
      select
      local.set 5
    end
    block  ;; label = @1
      i32.const 1853540
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1853540
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 12
      call $allocate_or_abort_207
      local.tee 0
      i32.const 0
      i32.store offset=8
      local.get 0
      i32.const 0
      i32.store8 offset=4
      local.get 0
      i32.const 1
      i32.store
      i32.const 1853536
      local.get 0
      i32.store
      i32.const 1853540
      i32.const 257
      i32.store16 align=1
    end
    i32.const 1853536
    i32.load
    local.tee 0
    i32.const 1
    i32.atomic.rmw.add
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 0
      i32.const 1
      call $fn_255
    end
    local.get 6
    i32.const 16
    i32.add
    global.set 0
    local.get 5)
  ;; Function 10140
  ;; Public source: SkTypeface_FreeType::onGetTableTags(SkSpan<unsigned int, 4294967295ul>) const | src/ports/SkFontHost_FreeType.cpp | match: likely
  ;; Initial table slot: 2105
  (func $fn_10140 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      i32.const 1853540
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1853540
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 12
      call $allocate_or_abort_207
      local.tee 2
      i32.const 0
      i32.store offset=8
      local.get 2
      i32.const 0
      i32.store8 offset=4
      local.get 2
      i32.const 1
      i32.store
      i32.const 1853536
      local.get 2
      i32.store
      i32.const 1853540
      i32.const 257
      i32.store16 align=1
    end
    i32.const 0
    local.set 2
    i32.const 1853536
    i32.load
    local.tee 4
    i32.const 1
    i32.atomic.rmw.sub
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 4
      call $fn_253
    end
    block  ;; label = @1
      local.get 0
      call $fn_830
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.const 0
      i32.store offset=12
      local.get 0
      i32.const 0
      i32.const 0
      local.get 3
      i32.const 12
      i32.add
      call $fn_5709
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 1
        i32.load offset=4
        local.tee 2
        local.get 3
        i32.load offset=12
        local.tee 4
        local.get 2
        local.get 4
        i32.lt_u
        select
        local.tee 4
        if  ;; label = @3
          local.get 1
          i32.load
          local.set 1
          i32.const 0
          local.set 2
          loop  ;; label = @4
            local.get 0
            local.get 2
            local.get 3
            i32.const 8
            i32.add
            local.get 3
            i32.const 4
            i32.add
            call $fn_5709
            br_if 2 (;@2;)
            local.get 1
            local.get 2
            i32.const 2
            i32.shl
            i32.add
            local.get 3
            i32.load offset=8
            i32.store
            local.get 2
            i32.const 1
            i32.add
            local.tee 2
            local.get 4
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 3
        i32.load offset=12
        local.set 2
        br 1 (;@1;)
      end
      i32.const 0
      local.set 2
    end
    block  ;; label = @1
      i32.const 1853540
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1853540
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 12
      call $allocate_or_abort_207
      local.tee 0
      i32.const 0
      i32.store offset=8
      local.get 0
      i32.const 0
      i32.store8 offset=4
      local.get 0
      i32.const 1
      i32.store
      i32.const 1853536
      local.get 0
      i32.store
      i32.const 1853540
      i32.const 257
      i32.store16 align=1
    end
    i32.const 1853536
    i32.load
    local.tee 0
    i32.const 1
    i32.atomic.rmw.add
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 0
      i32.const 1
      call $fn_255
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0
    local.get 2)
  ;; Function 10141
  ;; Public source: SkTypeface_FreeType::onGetVariationDesignParameters(SkSpan<SkFontParameters::Variation::Axis, 4294967295ul>) const | src/ports/SkFontHost_FreeType.cpp | match: likely
  ;; Initial table slot: 2095
  (func $fn_10141 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      i32.const 1853540
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1853540
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 12
      call $allocate_or_abort_207
      local.tee 4
      i32.const 0
      i32.store offset=8
      local.get 4
      i32.const 0
      i32.store8 offset=4
      local.get 4
      i32.const 1
      i32.store
      i32.const 1853536
      local.get 4
      i32.store
      i32.const 1853540
      i32.const 257
      i32.store16 align=1
    end
    i32.const 1853536
    i32.load
    local.tee 4
    i32.const 1
    i32.atomic.rmw.sub
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 4
      call $fn_253
    end
    i32.const -1
    local.set 2
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        call $fn_830
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        i32.const 0
        local.set 2
        local.get 0
        i32.load8_u offset=9
        i32.const 1
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        i32.const 0
        i32.store offset=12
        i32.const -1
        local.set 2
        local.get 0
        local.get 3
        i32.const 12
        i32.add
        call $fn_3513
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 1
          i32.load offset=4
          local.tee 7
          local.get 3
          i32.load offset=12
          local.tee 4
          i32.load
          local.tee 2
          i32.lt_u
          br_if 0 (;@3;)
          local.get 2
          i32.eqz
          if  ;; label = @4
            i32.const 0
            local.set 2
            br 1 (;@3;)
          end
          local.get 1
          i32.load
          local.set 8
          local.get 4
          local.set 1
          i32.const 0
          local.set 0
          loop  ;; label = @4
            local.get 0
            local.get 7
            i32.eq
            br_if 3 (;@1;)
            local.get 8
            local.get 0
            i32.const 20
            i32.mul
            i32.add
            local.tee 2
            local.get 1
            i32.load offset=12
            local.get 0
            i32.const 24
            i32.mul
            i32.add
            local.tee 5
            i32.load offset=16
            i32.store
            local.get 2
            local.get 5
            i32.load offset=4
            f32.convert_i32_s
            f32.const 0x1p-16 (;=1.52588e-05;)
            f32.mul
            f32.store offset=4
            local.get 2
            local.get 5
            i32.load offset=8
            f32.convert_i32_s
            f32.const 0x1p-16 (;=1.52588e-05;)
            f32.mul
            f32.store offset=8
            local.get 2
            local.get 5
            i32.load offset=12
            f32.convert_i32_s
            f32.const 0x1p-16 (;=1.52588e-05;)
            f32.mul
            f32.store offset=12
            local.get 3
            i32.const 0
            i32.store offset=8
            local.get 3
            i32.const 8
            i32.add
            local.set 5
            i32.const 6
            local.set 6
            block  ;; label = @5
              local.get 1
              i32.eqz
              br_if 0 (;@5;)
              local.get 5
              i32.eqz
              br_if 0 (;@5;)
              local.get 0
              local.get 1
              i32.load
              i32.ge_u
              br_if 0 (;@5;)
              local.get 5
              local.get 1
              local.get 0
              i32.const 1
              i32.shl
              i32.add
              i32.load16_u offset=20
              i32.store
              i32.const 0
              local.set 6
            end
            local.get 2
            local.get 2
            i32.load16_u offset=16
            i32.const 65534
            i32.and
            local.get 3
            i32.load offset=8
            local.get 6
            i32.eqz
            i32.and
            i32.or
            i32.store16 offset=16
            local.get 0
            i32.const 1
            i32.add
            local.tee 0
            local.get 3
            i32.load offset=12
            local.tee 1
            i32.load
            local.tee 2
            i32.lt_u
            br_if 0 (;@4;)
          end
        end
        local.get 4
        call $free_if_nonzero_208
      end
      block  ;; label = @2
        i32.const 1853540
        i32.atomic.load8_u
        i32.const 1
        i32.and
        br_if 0 (;@2;)
        i32.const 1853540
        call $fn_215
        i32.eqz
        br_if 0 (;@2;)
        i32.const 12
        call $allocate_or_abort_207
        local.tee 0
        i32.const 0
        i32.store offset=8
        local.get 0
        i32.const 0
        i32.store8 offset=4
        local.get 0
        i32.const 1
        i32.store
        i32.const 1853536
        local.get 0
        i32.store
        i32.const 1853540
        i32.const 257
        i32.store16 align=1
      end
      i32.const 1853536
      i32.load
      local.tee 0
      i32.const 1
      i32.atomic.rmw.add
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 0
        i32.const 1
        call $fn_255
      end
      local.get 3
      i32.const 16
      i32.add
      global.set 0
      local.get 2
      return
    end
    unreachable)
  ;; Function 10142
  ;; Public source: SkTypeface_FreeType::onGetVariationDesignPosition(SkSpan<SkFontArguments::VariationPosition::Coordinate, 4294967295ul>) const | src/ports/SkFontHost_FreeType.cpp | match: likely
  ;; Initial table slot: 2094
  (func $fn_10142 (type 3) (param i32 i32) (result i32)
    (local i32)
    block  ;; label = @1
      i32.const 1853540
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1853540
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 12
      call $allocate_or_abort_207
      local.tee 2
      i32.const 0
      i32.store offset=8
      local.get 2
      i32.const 0
      i32.store8 offset=4
      local.get 2
      i32.const 1
      i32.store
      i32.const 1853536
      local.get 2
      i32.store
      i32.const 1853540
      i32.const 257
      i32.store16 align=1
    end
    i32.const 1853536
    i32.load
    local.tee 2
    i32.const 1
    i32.atomic.rmw.sub
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 2
      call $fn_253
    end
    i32.const -1
    local.set 2
    block  ;; label = @1
      local.get 0
      call $fn_830
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.load
      local.get 1
      i32.load offset=4
      call $fn_3440
      local.set 2
    end
    block  ;; label = @1
      i32.const 1853540
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1853540
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 12
      call $allocate_or_abort_207
      local.tee 0
      i32.const 0
      i32.store offset=8
      local.get 0
      i32.const 0
      i32.store8 offset=4
      local.get 0
      i32.const 1
      i32.store
      i32.const 1853536
      local.get 0
      i32.store
      i32.const 1853540
      i32.const 257
      i32.store16 align=1
    end
    i32.const 1853536
    i32.load
    local.tee 0
    i32.const 1
    i32.atomic.rmw.add
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 0
      i32.const 1
      call $fn_255
    end
    local.get 2)
  ;; Function 10143
  ;; Public source: SkTypeface_FreeType::onGlyphMaskNeedsCurrentColor() const | src/ports/SkFontHost_FreeType.cpp | match: likely
  ;; Initial table slot: 2093
  (func $fn_10143 (type 1) (param i32) (result i32)
    (local i32)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.atomic.load8_u offset=112
          br_table 0 (;@3;) 1 (;@2;) 2 (;@1;) 1 (;@2;)
        end
        local.get 0
        i32.const 0
        i32.const 1
        i32.atomic.rmw8.cmpxchg_u offset=112
        br_if 0 (;@2;)
        local.get 0
        local.get 0
        i32.const 1129270354
        i32.const 0
        i32.const -1
        i32.const 0
        local.get 0
        i32.load
        i32.load offset=120
        call_indirect (type 10)
        i32.const 0
        i32.ne
        i32.store8 offset=113
        local.get 0
        i32.const 1398163232
        i32.const 0
        i32.const -1
        i32.const 0
        local.get 0
        i32.load
        i32.load offset=120
        call_indirect (type 10)
        local.set 1
        local.get 0
        local.get 0
        i32.load8_u offset=113
        local.get 1
        i32.const 0
        i32.ne
        i32.or
        i32.store8 offset=113
        local.get 0
        i32.const 2
        i32.atomic.store8 offset=112
        local.get 0
        i32.load8_u offset=113
        return
      end
      loop  ;; label = @2
        local.get 0
        i32.atomic.load8_u offset=112
        i32.const 2
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load8_u offset=113)
  ;; Function 10144
  ;; Public source: SkTypeface_FreeType::onCreateFamilyNameIterator() const | src/ports/SkFontHost_FreeType.cpp | match: likely
  ;; Initial table slot: 2104
  (func $fn_10144 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    i32.const 12
    i32.add
    local.set 5
    block  ;; label = @1
      local.get 0
      i32.const 1851878757
      i32.const 0
      i32.const -1
      i32.const 0
      local.get 0
      i32.load
      i32.load offset=120
      call_indirect (type 10)
      local.tee 2
      i32.eqz
      if  ;; label = @2
        local.get 5
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      local.get 0
      i32.const 1851878757
      i32.const 0
      local.get 2
      local.get 2
      call $allocate_or_abort_207
      local.tee 3
      local.get 0
      i32.load
      i32.load offset=120
      call_indirect (type 10)
      local.get 2
      i32.eq
      if  ;; label = @2
        i32.const 36
        call $allocate_or_abort_207
        local.tee 1
        local.get 3
        i32.store offset=16
        local.get 1
        i64.const 3
        i64.store offset=8 align=4
        local.get 1
        i32.const 927864
        i32.store offset=4
        local.get 1
        i32.const 927880
        i32.store
        local.get 1
        i32.const 927864
        i32.load16_u
        i32.store offset=32
        local.get 1
        i32.const 0
        i32.store offset=28
        local.get 1
        local.get 2
        i32.store offset=24
        local.get 1
        local.get 3
        i32.store offset=20
        local.get 5
        local.get 1
        i32.store
        br 1 (;@1;)
      end
      local.get 5
      i32.const 0
      i32.store
      local.get 3
      call $free
    end
    local.get 4
    i32.load offset=12
    local.tee 2
    i32.eqz
    if  ;; label = @1
      local.get 4
      i32.const 4
      i32.add
      local.tee 1
      i32.const 1853300
      i32.store
      local.get 0
      local.get 1
      local.get 0
      i32.load
      i32.load offset=100
      call_indirect (type 2)
      local.get 4
      i32.const 64149
      call $fn_236
      local.set 6
      i32.const 16
      call $allocate_or_abort_207
      local.set 2
      block  ;; label = @2
        local.get 1
        i32.load
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.const 1853300
        i32.eq
        br_if 0 (;@2;)
        local.get 0
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
      end
      local.get 5
      local.get 0
      i32.store
      local.get 4
      i32.const 8
      i32.add
      local.set 0
      block  ;; label = @2
        local.get 6
        i32.load
        local.tee 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        i32.const 1853300
        i32.eq
        br_if 0 (;@2;)
        local.get 3
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
      end
      local.get 0
      local.get 3
      i32.store
      local.get 2
      i32.const 928520
      i32.store
      local.get 2
      i32.const 4
      i32.add
      local.get 5
      call $fn_234
      drop
      local.get 2
      i32.const 8
      i32.add
      local.get 0
      call $fn_234
      drop
      local.get 2
      i32.const 1
      i32.store8 offset=12
      local.get 0
      call $fn_209
      drop
      local.get 5
      call $fn_209
      drop
      local.get 6
      call $fn_209
      drop
      local.get 1
      call $fn_209
      drop
    end
    local.get 4
    i32.const 16
    i32.add
    global.set 0
    local.get 2)
  ;; Function 10145
  ;; Public source: SkTypeface_FreeType::onCountGlyphs() const | src/ports/SkFontHost_FreeType.cpp | match: likely
  ;; Initial table slot: 2099
  (func $fn_10145 (type 1) (param i32) (result i32)
    (local i32 i32)
    block  ;; label = @1
      i32.const 1853540
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1853540
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 12
      call $allocate_or_abort_207
      local.tee 1
      i32.const 0
      i32.store offset=8
      local.get 1
      i32.const 0
      i32.store8 offset=4
      local.get 1
      i32.const 1
      i32.store
      i32.const 1853536
      local.get 1
      i32.store
      i32.const 1853540
      i32.const 257
      i32.store16 align=1
    end
    i32.const 0
    local.set 1
    i32.const 1853536
    i32.load
    local.tee 2
    i32.const 1
    i32.atomic.rmw.sub
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 2
      call $fn_253
    end
    block  ;; label = @1
      local.get 0
      call $fn_830
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=16
      local.set 1
    end
    block  ;; label = @1
      i32.const 1853540
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1853540
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 12
      call $allocate_or_abort_207
      local.tee 0
      i32.const 0
      i32.store offset=8
      local.get 0
      i32.const 0
      i32.store8 offset=4
      local.get 0
      i32.const 1
      i32.store
      i32.const 1853536
      local.get 0
      i32.store
      i32.const 1853540
      i32.const 257
      i32.store16 align=1
    end
    i32.const 1853536
    i32.load
    local.tee 0
    i32.const 1
    i32.atomic.rmw.add
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 0
      i32.const 1
      call $fn_255
    end
    local.get 1)
  ;; Function 10146
  ;; Public source: SkTypeface_FreeType::onCharsToGlyphs(SkSpan<int const, 4294967295ul>, SkSpan<unsigned short, 4294967295ul>) const | src/ports/SkFontHost_FreeType.cpp | match: likely
  ;; Initial table slot: 2098
  (func $fn_10146 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 1
    i32.load offset=4
    local.set 7
    local.get 0
    i32.const 44
    i32.add
    local.tee 4
    i32.atomic.load
    local.tee 3
    local.get 4
    local.get 3
    local.get 3
    i32.const 1048576
    i32.const 1
    local.get 3
    i32.const 1047552
    i32.and
    select
    i32.add
    local.tee 3
    i32.atomic.rmw.cmpxchg
    local.tee 6
    i32.ne
    if  ;; label = @1
      loop  ;; label = @2
        local.get 6
        local.get 4
        local.get 6
        i32.const 1048576
        i32.const 1
        local.get 6
        i32.const 1047552
        i32.and
        select
        local.get 6
        i32.add
        local.tee 3
        i32.atomic.rmw.cmpxchg
        local.tee 6
        i32.ne
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      local.get 3
      i32.const 1047552
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      i32.const 1
      i32.atomic.rmw.sub offset=4
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      local.get 4
      i32.const 4
      i32.add
      call $fn_253
    end
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 7
              i32.eqz
              br_if 0 (;@5;)
              local.get 0
              i32.const 72
              i32.add
              local.set 8
              local.get 2
              i32.load
              local.set 9
              local.get 2
              i32.load offset=4
              local.set 10
              local.get 1
              i32.load
              local.set 6
              loop  ;; label = @6
                local.get 8
                local.get 6
                local.get 5
                i32.const 2
                i32.shl
                i32.add
                i32.load
                call $fn_5507
                local.tee 3
                i32.const 0
                i32.lt_s
                br_if 1 (;@5;)
                local.get 5
                local.get 10
                i32.eq
                br_if 2 (;@4;)
                local.get 9
                local.get 5
                i32.const 1
                i32.shl
                i32.add
                local.get 3
                i32.store16
                local.get 5
                i32.const 1
                i32.add
                local.tee 5
                local.get 7
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 4
              call $fn_5508
              return
            end
            local.get 4
            call $fn_5508
            local.get 5
            local.get 7
            i32.eq
            br_if 3 (;@1;)
            block  ;; label = @5
              local.get 4
              i32.const 1024
              i32.atomic.rmw.add
              i32.const 1048575
              i32.and
              i32.eqz
              br_if 0 (;@5;)
              local.get 4
              i32.const 1
              i32.atomic.rmw.sub offset=16
              i32.const 0
              i32.gt_s
              br_if 0 (;@5;)
              local.get 4
              i32.const 16
              i32.add
              call $fn_253
            end
            block  ;; label = @5
              i32.const 1853540
              i32.atomic.load8_u
              i32.const 1
              i32.and
              br_if 0 (;@5;)
              i32.const 1853540
              call $fn_215
              i32.eqz
              br_if 0 (;@5;)
              i32.const 12
              call $allocate_or_abort_207
              local.tee 3
              i32.const 0
              i32.store offset=8
              local.get 3
              i32.const 0
              i32.store8 offset=4
              local.get 3
              i32.const 1
              i32.store
              i32.const 1853536
              local.get 3
              i32.store
              i32.const 1853540
              i32.const 257
              i32.store16 align=1
            end
            i32.const 1853536
            i32.load
            local.tee 3
            i32.const 1
            i32.atomic.rmw.sub
            i32.const 0
            i32.le_s
            if  ;; label = @5
              local.get 3
              call $fn_253
            end
            local.get 0
            call $fn_830
            local.tee 3
            i32.eqz
            br_if 1 (;@3;)
            local.get 3
            i32.load
            local.tee 9
            i32.eqz
            br_if 1 (;@3;)
            local.get 5
            local.get 7
            i32.lt_u
            if  ;; label = @5
              local.get 5
              local.get 1
              i32.load offset=4
              local.tee 3
              local.get 3
              local.get 5
              i32.lt_u
              select
              local.set 10
              local.get 0
              i32.const 72
              i32.add
              local.set 3
              local.get 2
              i32.load
              local.set 12
              local.get 2
              i32.load offset=4
              local.set 13
              local.get 1
              i32.load
              local.set 6
              loop  ;; label = @6
                local.get 5
                local.get 10
                i32.eq
                br_if 2 (;@4;)
                block  ;; label = @7
                  local.get 3
                  local.get 6
                  local.get 5
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load
                  local.tee 8
                  call $fn_5507
                  local.tee 2
                  i32.const 0
                  i32.ge_s
                  if  ;; label = @8
                    local.get 5
                    local.get 13
                    i32.ge_u
                    br_if 4 (;@4;)
                    local.get 12
                    local.get 5
                    i32.const 1
                    i32.shl
                    i32.add
                    local.get 2
                    i32.store16
                    br 1 (;@7;)
                  end
                  local.get 9
                  local.get 8
                  call $fn_696
                  local.set 1
                  local.get 5
                  local.get 13
                  i32.ge_u
                  br_if 3 (;@4;)
                  local.get 12
                  local.get 5
                  i32.const 1
                  i32.shl
                  i32.add
                  local.get 1
                  i32.store16
                  local.get 3
                  local.get 2
                  i32.const -1
                  i32.xor
                  local.tee 11
                  i32.const 1
                  i32.const 0
                  call $fn_1581
                  local.get 8
                  i32.store
                  local.get 3
                  i32.const 16
                  i32.add
                  local.get 11
                  i32.const 1
                  i32.const 0
                  call $fn_1581
                  local.get 1
                  i32.store16
                  block  ;; label = @8
                    local.get 3
                    i32.load offset=12
                    local.tee 1
                    i32.const 4
                    i32.lt_s
                    br_if 0 (;@8;)
                    local.get 11
                    i32.const 1
                    i32.ne
                    local.get 11
                    local.get 1
                    i32.const 2
                    i32.sub
                    local.tee 2
                    i32.ne
                    i32.and
                    br_if 0 (;@8;)
                    local.get 3
                    f64.const 0x1p+0 (;=1;)
                    local.get 3
                    i32.load offset=4
                    local.tee 1
                    local.get 2
                    i32.const 2
                    i32.shl
                    i32.add
                    i32.load
                    f64.convert_i32_s
                    local.get 1
                    i32.load offset=4
                    f64.convert_i32_s
                    f64.sub
                    f64.div
                    f64.store offset=32
                  end
                end
                local.get 5
                i32.const 1
                i32.add
                local.tee 5
                local.get 7
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 0
            i32.load offset=84
            i32.const 513
            i32.lt_s
            br_if 2 (;@2;)
            local.get 0
            i32.const 72
            i32.add
            local.tee 1
            call $fn_838
            local.get 1
            i32.const 16
            i32.add
            local.tee 0
            call $fn_838
            local.get 1
            call $fn_238
            local.get 1
            i32.load offset=4
            local.get 1
            i32.load offset=12
            i32.const 2
            i32.shl
            i32.add
            i32.const 4
            i32.sub
            i32.const -2147483648
            i32.store
            local.get 0
            call $fn_238
            local.get 1
            i32.load offset=20
            local.get 1
            i32.load offset=28
            i32.const 1
            i32.shl
            i32.add
            i32.const 2
            i32.sub
            i32.const 0
            i32.store16
            local.get 1
            call $fn_238
            local.get 1
            i32.load offset=4
            local.get 1
            i32.load offset=12
            i32.const 2
            i32.shl
            i32.add
            i32.const 4
            i32.sub
            i32.const 2147483647
            i32.store
            local.get 0
            call $fn_238
            local.get 1
            i32.load offset=20
            local.get 1
            i32.load offset=28
            i32.const 1
            i32.shl
            i32.add
            i32.const 2
            i32.sub
            i32.const 0
            i32.store16
            local.get 1
            i64.const 0
            i64.store offset=32
            br 2 (;@2;)
          end
          unreachable
        end
        local.get 2
        i32.load offset=4
        i32.const 1
        i32.shl
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.load
        i32.const 0
        local.get 0
        memory.fill
      end
      block  ;; label = @2
        i32.const 1853540
        i32.atomic.load8_u
        i32.const 1
        i32.and
        br_if 0 (;@2;)
        i32.const 1853540
        call $fn_215
        i32.eqz
        br_if 0 (;@2;)
        i32.const 12
        call $allocate_or_abort_207
        local.tee 0
        i32.const 0
        i32.store offset=8
        local.get 0
        i32.const 0
        i32.store8 offset=4
        local.get 0
        i32.const 1
        i32.store
        i32.const 1853536
        local.get 0
        i32.store
        i32.const 1853540
        i32.const 257
        i32.store16 align=1
      end
      i32.const 1853536
      i32.load
      local.tee 0
      i32.const 1
      i32.atomic.rmw.add
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 0
        i32.const 1
        call $fn_255
      end
      local.get 4
      i32.atomic.load
      local.tee 1
      local.get 4
      local.get 1
      local.get 1
      i32.const 20
      i32.shr_u
      i32.const 1023
      i32.and
      local.tee 0
      local.get 1
      i32.const 1024
      i32.sub
      local.tee 2
      i32.const -1072693249
      i32.and
      i32.or
      local.get 2
      local.get 0
      select
      i32.atomic.rmw.cmpxchg
      local.tee 1
      i32.ne
      if  ;; label = @2
        loop  ;; label = @3
          local.get 1
          local.get 4
          local.get 1
          local.get 1
          i32.const 20
          i32.shr_u
          i32.const 1023
          i32.and
          local.tee 0
          local.get 1
          i32.const 1024
          i32.sub
          local.tee 2
          i32.const -1072693249
          i32.and
          i32.or
          local.get 2
          local.get 0
          select
          i32.atomic.rmw.cmpxchg
          local.tee 1
          i32.ne
          br_if 0 (;@3;)
        end
      end
      block  ;; label = @2
        local.get 0
        if  ;; label = @3
          local.get 4
          local.get 0
          i32.atomic.rmw.add offset=4
          local.tee 1
          i32.const 0
          i32.ge_s
          br_if 1 (;@2;)
          local.get 4
          i32.const 4
          i32.add
          local.get 0
          i32.const 0
          local.get 1
          i32.sub
          local.tee 1
          local.get 0
          local.get 1
          i32.lt_u
          select
          call $fn_255
          br 1 (;@2;)
        end
        local.get 2
        i32.const 1047552
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        i32.const 1
        i32.atomic.rmw.add offset=16
        i32.const 0
        i32.ge_s
        br_if 0 (;@2;)
        local.get 4
        i32.const 16
        i32.add
        i32.const 1
        call $fn_255
      end
    end)
  ;; Function 10147
  ;; Initial table slot: 2079
  (func $fn_10147 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 v128)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        i32.const 1853540
        i32.atomic.load8_u
        i32.const 1
        i32.and
        br_if 0 (;@2;)
        i32.const 1853540
        call $fn_215
        i32.eqz
        br_if 0 (;@2;)
        i32.const 12
        call $allocate_or_abort_207
        local.tee 2
        i32.const 0
        i32.store offset=8
        local.get 2
        i32.const 0
        i32.store8 offset=4
        local.get 2
        i32.const 1
        i32.store
        i32.const 1853536
        local.get 2
        i32.store
        i32.const 1853540
        i32.const 257
        i32.store16 align=1
      end
      i32.const 1853536
      i32.load
      local.tee 11
      i32.const 1
      i32.atomic.rmw.sub
      i32.const 0
      i32.le_s
      if  ;; label = @2
        local.get 11
        call $fn_253
      end
      block  ;; label = @2
        local.get 0
        call $fn_1771
        if  ;; label = @3
          local.get 1
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store align=1
          local.get 1
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=48 align=1
          local.get 1
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=32 align=1
          local.get 1
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=16 align=1
          br 1 (;@2;)
        end
        local.get 0
        i32.load offset=96
        local.set 2
        local.get 1
        i32.const 0
        i32.store
        block  ;; label = @3
          local.get 2
          i32.load16_u offset=68
          local.tee 3
          br_if 0 (;@3;)
          i32.const 0
          local.set 3
          local.get 2
          i32.const 0
          call $fn_1236
          local.tee 4
          i32.eqz
          br_if 0 (;@3;)
          local.get 4
          i32.load16_u offset=18
          local.set 3
        end
        local.get 3
        f32.convert_i32_u
        local.set 12
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block (result v128)  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block (result f32)  ;; label = @9
                      local.get 2
                      i32.const 2
                      call $fn_1236
                      local.tee 3
                      if  ;; label = @10
                        local.get 0
                        f32.load offset=176
                        local.set 13
                        local.get 3
                        i32.load16_s offset=88
                        local.set 10
                        local.get 3
                        i32.load16_s offset=28
                        local.get 3
                        i32.load16_s offset=2
                        local.set 7
                        local.get 3
                        i32.load16_s offset=26
                        local.get 1
                        local.get 1
                        i32.load
                        i32.const 12
                        i32.or
                        local.tee 4
                        i32.store
                        local.get 3
                        i32.load16_u
                        local.tee 9
                        i32.const 1
                        i32.add
                        i32.const 65535
                        i32.and
                        i32.const 3
                        i32.ge_u
                        if  ;; label = @11
                          local.get 13
                          local.get 3
                          i32.load16_s offset=90
                          f32.convert_i32_s
                          local.get 12
                          f32.div
                          f32.mul
                          local.set 15
                        end
                        f32.convert_i32_s
                        local.get 12
                        f32.div
                        local.set 27
                        f32.convert_i32_s
                        f32.neg
                        local.get 12
                        f32.div
                        local.set 28
                        local.get 13
                        local.get 10
                        f32.convert_i32_s
                        local.get 12
                        f32.div
                        f32.mul
                        local.set 19
                        local.get 2
                        i32.const 8
                        i32.add
                        local.set 10
                        local.get 7
                        f32.convert_i32_s
                        local.get 12
                        f32.div
                        local.tee 22
                        local.get 2
                        i32.load8_u offset=8
                        i32.const 1
                        i32.and
                        i32.eqz
                        br_if 1 (;@9;)
                        drop
                        local.get 9
                        i32.const 65535
                        i32.eq
                        br_if 3 (;@7;)
                        local.get 3
                        i32.load8_u offset=64
                        i32.const 128
                        i32.and
                        i32.eqz
                        br_if 3 (;@7;)
                        local.get 3
                        i32.load16_s offset=74
                        f32.convert_i32_s
                        local.set 13
                        local.get 3
                        v128.load32_zero offset=70 align=2
                        local.tee 29
                        i16x8.extract_lane_s 0
                        f32.convert_i32_s
                        f32x4.splat
                        local.get 29
                        i16x8.extract_lane_s 1
                        f32.convert_i32_s
                        f32x4.replace_lane 1
                        f32x4.neg
                        br 4 (;@6;)
                      end
                      local.get 2
                      i32.const 8
                      i32.add
                      local.set 10
                      local.get 2
                      i32.load8_u offset=8
                      i32.const 1
                      i32.and
                      br_if 1 (;@8;)
                      f32.const 0x0p+0 (;=0;)
                    end
                    local.set 22
                    local.get 0
                    i32.load offset=104
                    local.tee 3
                    i32.const -1
                    i32.eq
                    br_if 3 (;@5;)
                    local.get 2
                    i32.load offset=32
                    local.get 3
                    i32.const 4
                    i32.shl
                    i32.add
                    i32.load16_s offset=2
                    local.get 2
                    i32.load offset=88
                    local.tee 3
                    i32.load16_u offset=12
                    local.set 5
                    local.get 3
                    i32.load offset=28
                    local.set 7
                    local.get 3
                    i32.load offset=24
                    local.get 3
                    i32.load offset=32
                    local.set 9
                    local.get 3
                    i32.load16_u offset=14
                    local.set 3
                    local.get 1
                    local.get 1
                    i32.load
                    i32.const -20
                    i32.and
                    i32.const 16
                    i32.or
                    i32.store
                    f32.convert_i32_s
                    f32.neg
                    local.get 3
                    f32.convert_i32_u
                    f32.const 0x1p+6 (;=64;)
                    f32.mul
                    local.tee 14
                    f32.div
                    local.tee 13
                    local.get 9
                    f32.convert_i32_s
                    local.get 14
                    f32.div
                    f32.add
                    local.get 7
                    f32.convert_i32_s
                    f32.neg
                    local.get 14
                    f32.div
                    local.tee 14
                    f32.sub
                    local.set 23
                    f32.convert_i32_s
                    local.get 5
                    f32.convert_i32_u
                    f32.div
                    local.set 16
                    local.get 2
                    i32.const 5
                    call $fn_1236
                    local.tee 2
                    br_if 4 (;@4;)
                    local.get 14
                    local.set 17
                    local.get 13
                    local.set 18
                    br 5 (;@3;)
                  end
                  local.get 1
                  i32.load
                  local.set 4
                end
                local.get 2
                i32.load16_s offset=74
                local.get 2
                v128.load32_zero offset=70 align=2
                local.tee 29
                i16x8.extract_lane_s 1
                local.tee 3
                local.get 29
                i16x8.extract_lane_s 0
                local.tee 5
                i32.sub
                i32.add
                f32.convert_i32_s
                local.set 13
                local.get 5
                f32.convert_i32_s
                f32x4.splat
                local.get 3
                f32.convert_i32_s
                f32x4.replace_lane 1
                f32x4.neg
              end
              local.set 29
              local.get 2
              i32.load16_s offset=80
              local.get 2
              i32.load offset=56
              local.get 2
              i32.load offset=64
              local.get 2
              i32.load offset=52
              local.get 2
              i32.load offset=60
              local.get 2
              i32.load16_s offset=82
              local.set 2
              local.get 1
              local.get 4
              i32.const 3
              i32.or
              i32.store
              local.get 29
              f32x4.extract_lane 0
              local.set 14
              local.get 29
              f32x4.extract_lane 1
              local.set 17
              local.get 2
              f32.convert_i32_s
              local.set 18
              f32.convert_i32_s
              local.set 16
              f32.convert_i32_s
              local.set 20
              f32.convert_i32_s
              f32.neg
              local.set 21
              f32.convert_i32_s
              f32.neg
              local.set 24
              local.get 2
              i32.const 2
              i32.div_s
              i32.extend16_s
              i32.add
              f32.convert_i32_s
              f32.neg
              block  ;; label = @6
                local.get 19
                f32.const 0x0p+0 (;=0;)
                f32.ne
                br_if 0 (;@6;)
                local.get 0
                i32.load offset=96
                i32.const 120
                call $fn_696
                local.tee 2
                i32.eqz
                br_if 0 (;@6;)
                local.get 0
                local.get 2
                local.get 0
                i32.load offset=180
                call $fn_1228
                br_if 0 (;@6;)
                local.get 0
                i32.load offset=96
                local.tee 4
                i32.load offset=84
                local.tee 3
                i32.load offset=72
                i32.const 1869968492
                i32.ne
                br_if 0 (;@6;)
                local.get 0
                i32.load8_u offset=186
                if (result i32)  ;; label = @7
                  local.get 3
                else
                  local.get 0
                  local.get 4
                  local.get 3
                  local.get 2
                  i32.const 65535
                  i32.and
                  call $fn_2066
                  drop
                  local.get 0
                  i32.load offset=96
                  i32.load offset=84
                end
                i32.const 108
                i32.add
                local.get 6
                call $fn_1237
                local.get 6
                i32.load offset=12
                f32.convert_i32_s
                f32.const 0x1p-6 (;=0.015625;)
                f32.mul
                local.set 19
              end
              local.get 13
              local.get 12
              f32.div
              local.set 23
              local.get 14
              local.get 12
              f32.div
              local.set 13
              local.get 17
              local.get 12
              f32.div
              local.set 14
              local.get 18
              local.get 12
              f32.div
              local.set 26
              local.get 16
              local.get 12
              f32.div
              local.set 16
              local.get 20
              local.get 12
              f32.div
              local.set 20
              local.get 21
              local.get 12
              f32.div
              local.set 18
              local.get 24
              local.get 12
              f32.div
              local.set 17
              local.get 12
              f32.div
              local.set 21
              local.get 15
              f32.const 0x0p+0 (;=0;)
              f32.ne
              br_if 2 (;@3;)
              local.get 0
              i32.load offset=96
              i32.const 72
              call $fn_696
              local.tee 2
              i32.eqz
              br_if 2 (;@3;)
              local.get 0
              local.get 2
              local.get 0
              i32.load offset=180
              call $fn_1228
              br_if 2 (;@3;)
              local.get 0
              i32.load offset=96
              local.tee 4
              i32.load offset=84
              local.tee 3
              i32.load offset=72
              i32.const 1869968492
              i32.ne
              br_if 2 (;@3;)
              local.get 0
              i32.load8_u offset=186
              if (result i32)  ;; label = @6
                local.get 3
              else
                local.get 0
                local.get 4
                local.get 3
                local.get 2
                i32.const 65535
                i32.and
                call $fn_2066
                drop
                local.get 0
                i32.load offset=96
                i32.load offset=84
              end
              i32.const 108
              i32.add
              local.get 6
              call $fn_1237
              local.get 6
              i32.load offset=12
              f32.convert_i32_s
              f32.const 0x1p-6 (;=0.015625;)
              f32.mul
              local.set 15
              br 2 (;@3;)
            end
            local.get 1
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store align=1
            local.get 1
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=48 align=1
            local.get 1
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=32 align=1
            local.get 1
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=16 align=1
            br 2 (;@2;)
          end
          local.get 2
          i32.load16_s offset=8
          local.get 2
          i32.load16_s offset=10
          local.get 1
          local.get 1
          i32.load
          i32.const 3
          i32.or
          i32.store
          f32.convert_i32_s
          local.get 12
          f32.div
          local.set 26
          f32.convert_i32_s
          f32.neg
          local.get 12
          f32.div
          local.set 21
          local.get 14
          local.set 17
          local.get 13
          local.set 18
        end
        local.get 1
        local.get 16
        local.get 0
        f32.load offset=176
        local.tee 12
        f32.mul
        local.tee 24
        f32.store offset=36
        local.get 1
        local.get 20
        local.get 12
        f32.mul
        local.tee 25
        f32.store offset=32
        local.get 1
        local.get 17
        local.get 12
        f32.mul
        f32.store offset=16
        local.get 1
        local.get 14
        local.get 12
        f32.mul
        f32.store offset=12
        local.get 1
        local.get 13
        local.get 12
        f32.mul
        f32.store offset=8
        local.get 1
        local.get 18
        local.get 12
        f32.mul
        f32.store offset=4
        local.get 1
        local.get 28
        local.get 12
        f32.mul
        f32.store offset=60
        local.get 1
        local.get 27
        local.get 12
        f32.mul
        f32.store offset=56
        local.get 1
        local.get 21
        local.get 12
        f32.mul
        f32.store offset=52
        local.get 1
        local.get 26
        local.get 12
        f32.mul
        f32.store offset=48
        local.get 1
        local.get 12
        local.get 22
        local.get 16
        local.get 20
        f32.sub
        local.get 22
        f32.const 0x0p+0 (;=0;)
        f32.ne
        select
        f32.mul
        f32.store offset=24
        local.get 1
        local.get 12
        f32.const 0x0p+0 (;=0;)
        local.get 23
        local.get 23
        f32.const 0x0p+0 (;=0;)
        f32.lt
        select
        f32.mul
        f32.store offset=20
        local.get 1
        local.get 15
        local.get 12
        local.get 13
        f32.neg
        f32.mul
        local.tee 13
        local.get 15
        f32.const 0x0p+0 (;=0;)
        f32.ne
        select
        f32.store offset=44
        local.get 1
        local.get 19
        local.get 13
        local.get 19
        f32.const 0x0p+0 (;=0;)
        f32.ne
        select
        f32.store offset=40
        local.get 1
        local.get 24
        local.get 25
        f32.sub
        f32.store offset=28
        local.get 10
        i32.load16_u offset=1 align=1
        i32.const 257
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        local.get 1
        i32.load
        i32.const 16
        i32.or
        i32.store
      end
      local.get 11
      i32.const 1
      i32.atomic.rmw.add
      i32.const 0
      i32.ge_s
      br_if 0 (;@1;)
      local.get 11
      i32.const 1
      call $fn_255
    end
    local.get 6
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 10148
  ;; Initial table slot: 2077
  (func $fn_10148 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 432
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      i32.const 1853540
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1853540
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 12
      call $allocate_or_abort_207
      local.tee 4
      i32.const 0
      i32.store offset=8
      local.get 4
      i32.const 0
      i32.store8 offset=4
      local.get 4
      i32.const 1
      i32.store
      i32.const 1853536
      local.get 4
      i32.store
      i32.const 1853540
      i32.const 257
      i32.store16 align=1
    end
    i32.const 1853536
    i32.load
    local.tee 4
    i32.const 1
    i32.atomic.rmw.sub
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 4
      call $fn_253
    end
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load offset=96
        i32.load8_u offset=8
        i32.const 1
        i32.and
        if  ;; label = @3
          local.get 2
          i32.load offset=32
          local.set 2
          local.get 1
          call $fn_1771
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 0
        i32.const 0
        i32.store8 offset=12
        local.get 0
        i32.const 0
        i32.store8
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 1
        local.get 2
        i32.const 2
        i32.shr_u
        local.tee 2
        i32.const 65535
        i32.and
        local.get 1
        i32.load offset=180
        i32.const -13
        i32.and
        i32.const 8
        i32.or
        call $fn_1228
        i32.eqz
        if  ;; label = @3
          local.get 1
          i32.load offset=96
          local.tee 3
          i32.load offset=84
          local.tee 6
          i32.load offset=72
          i32.const 1869968492
          i32.eq
          br_if 1 (;@2;)
        end
        local.get 0
        i32.const 0
        i32.store8 offset=12
        local.get 0
        i32.const 0
        i32.store8
        br 1 (;@1;)
      end
      local.get 1
      i32.load8_u offset=186
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 5
        i32.const 24
        i32.add
        i32.const 0
        call $fn_524
        local.tee 1
        i32.const 0
        i32.store8 offset=8
        local.get 1
        i32.load
        local.set 2
        local.get 1
        i32.const 0
        i32.store
        local.get 0
        local.get 2
        i32.store
        local.get 0
        local.get 1
        i32.load16_u offset=4
        i32.store16 offset=4
        local.get 1
        i32.load8_u offset=8
        local.set 2
        local.get 0
        i32.const 1
        i32.store8 offset=12
        local.get 0
        local.get 2
        i32.store8 offset=8
        local.get 1
        call $fn_217
        drop
        br 1 (;@1;)
      end
      local.get 1
      local.get 3
      local.get 6
      local.get 2
      i32.const 65535
      i32.and
      call $fn_2066
      local.set 7
      local.get 5
      i32.const 24
      i32.add
      call $fn_399
      local.set 2
      local.get 1
      i32.load offset=96
      i32.const 0
      local.set 3
      global.get 0
      i32.const 16
      i32.sub
      local.tee 1
      global.set 0
      i32.load offset=84
      local.set 6
      local.get 1
      i64.const 0
      i64.store offset=8 align=4
      local.get 1
      i32.const 0
      i32.store8 offset=4
      local.get 1
      local.get 2
      i32.store
      block  ;; label = @2
        local.get 6
        i32.load offset=72
        i32.const 1869968492
        i32.ne
        br_if 0 (;@2;)
        local.get 6
        i32.const 108
        i32.add
        i32.const 925000
        local.get 1
        call $fn_2091
        br_if 0 (;@2;)
        local.get 2
        call $fn_725
        i32.const 1
        local.set 3
      end
      local.get 1
      i32.const 16
      i32.add
      global.set 0
      block  ;; label = @2
        local.get 3
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.const 0
          i32.store8 offset=12
          local.get 0
          i32.const 0
          i32.store8
          br 1 (;@2;)
        end
        local.get 5
        i32.const 12
        i32.add
        local.tee 1
        local.get 2
        i32.const 0
        call $fn_391
        local.get 5
        local.get 7
        i32.store8 offset=20
        local.get 1
        i32.load
        local.set 3
        local.get 1
        i32.const 0
        i32.store
        local.get 0
        local.get 3
        i32.store
        local.get 0
        local.get 1
        i32.load16_u offset=4
        i32.store16 offset=4
        local.get 5
        i32.load8_u offset=20
        local.set 3
        local.get 0
        i32.const 1
        i32.store8 offset=12
        local.get 0
        local.get 3
        i32.store8 offset=8
        local.get 1
        call $fn_217
        drop
      end
      local.get 2
      call $fn_345
      drop
    end
    local.get 4
    i32.const 1
    i32.atomic.rmw.add
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 4
      i32.const 1
      call $fn_255
    end
    local.get 5
    i32.const 432
    i32.add
    global.set 0)
  ;; Function 10149
  ;; Initial table slot: 2078
  (func $fn_10149 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 128
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      i32.const 1853540
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1853540
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 12
      call $allocate_or_abort_207
      local.tee 4
      i32.const 0
      i32.store offset=8
      local.get 4
      i32.const 0
      i32.store8 offset=4
      local.get 4
      i32.const 1
      i32.store
      i32.const 1853536
      local.get 4
      i32.store
      i32.const 1853540
      i32.const 257
      i32.store16 align=1
    end
    i32.const 1853536
    i32.load
    local.tee 6
    i32.const 1
    i32.atomic.rmw.sub
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 6
      call $fn_253
    end
    block  ;; label = @1
      local.get 1
      call $fn_1771
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      local.get 2
      i32.load16_u offset=30
      i32.const 1
      i32.sub
      i32.const 65535
      i32.and
      i32.const 2
      i32.le_u
      if  ;; label = @2
        local.get 1
        i32.load offset=92
        local.tee 4
        i32.load16_u offset=48
        local.set 7
        local.get 4
        i32.load offset=52
        local.set 8
        local.get 3
        i32.const 96
        i32.add
        call $via_picture_recorder_make_1746
        local.set 4
        local.get 3
        i32.const 52
        i32.add
        local.get 2
        call $fn_2649
        local.get 3
        local.get 3
        v128.load offset=56 align=4
        f32x4.convert_i32x4_s
        v128.store offset=80
        local.get 4
        local.get 3
        i32.const 80
        i32.add
        call $via_picture_recorder_begin_recording_2043
        local.set 9
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 2
                i32.load16_u offset=30
                i32.const 1
                i32.sub
                br_table 0 (;@6;) 1 (;@5;) 2 (;@4;) 3 (;@3;)
              end
              local.get 1
              i32.load offset=180
              local.set 5
              local.get 1
              i32.load offset=96
              local.set 10
              local.get 3
              local.get 7
              i32.store offset=48
              local.get 3
              local.get 8
              i32.store offset=44
              local.get 3
              local.get 3
              i64.load offset=44 align=4
              i64.store
              local.get 1
              i32.const 108
              i32.add
              local.get 10
              local.get 2
              local.get 5
              local.get 3
              local.get 9
              call $fn_5522
              br_if 2 (;@3;)
              local.get 0
              i32.const 0
              i32.store
              local.get 4
              call $via_picture_recorder_dispose_1117
              drop
              br 4 (;@1;)
            end
            local.get 1
            i32.load offset=180
            drop
            local.get 1
            i32.load offset=96
            local.set 5
            local.get 3
            local.get 7
            i32.store offset=40
            local.get 3
            local.get 8
            i32.store offset=36
            local.get 3
            local.get 3
            i64.load offset=36 align=4
            i64.store offset=8
            local.get 1
            i32.const 108
            i32.add
            local.get 5
            local.get 2
            local.get 3
            i32.const 8
            i32.add
            local.get 9
            call $fn_5524
            br_if 1 (;@3;)
            local.get 0
            i32.const 0
            i32.store
            local.get 4
            call $via_picture_recorder_dispose_1117
            drop
            br 3 (;@1;)
          end
          local.get 1
          local.get 2
          i32.load offset=32
          i32.const 2
          i32.shr_u
          i32.const 65535
          i32.and
          local.get 1
          i32.load offset=180
          call $fn_1228
          if  ;; label = @4
            local.get 0
            i32.const 0
            i32.store
            local.get 4
            call $via_picture_recorder_dispose_1117
            drop
            br 3 (;@1;)
          end
          local.get 1
          i32.load offset=180
          drop
          local.get 1
          i32.load offset=96
          local.set 5
          local.get 3
          local.get 7
          i32.store offset=32
          local.get 3
          local.get 8
          i32.store offset=28
          local.get 3
          local.get 3
          i64.load offset=28 align=4
          i64.store offset=16
          local.get 1
          i32.const 108
          i32.add
          local.get 5
          local.get 2
          local.get 3
          i32.const 16
          i32.add
          local.get 9
          call $fn_3447
          br_if 0 (;@3;)
          local.get 0
          i32.const 0
          i32.store
          local.get 4
          call $via_picture_recorder_dispose_1117
          drop
          br 2 (;@1;)
        end
        local.get 0
        local.get 4
        call $fn_5278
        local.get 4
        call $via_picture_recorder_dispose_1117
        drop
        br 1 (;@1;)
      end
      local.get 0
      i32.const 0
      i32.store
    end
    local.get 6
    i32.const 1
    i32.atomic.rmw.add
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 6
      i32.const 1
      call $fn_255
    end
    local.get 3
    i32.const 128
    i32.add
    global.set 0)
  ;; Function 10150
  ;; Initial table slot: 2076
  (func $fn_10150 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128 i64 i64 i64 i64 i64 i64 i64 i64 i64)
    global.get 0
    i32.const 2800
    i32.sub
    local.tee 14
    global.set 0
    block  ;; label = @1
      i32.const 1853540
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1853540
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 12
      call $allocate_or_abort_207
      local.tee 3
      i32.const 0
      i32.store offset=8
      local.get 3
      i32.const 0
      i32.store8 offset=4
      local.get 3
      i32.const 1
      i32.store
      i32.const 1853536
      local.get 3
      i32.store
      i32.const 1853540
      i32.const 257
      i32.store16 align=1
    end
    i32.const 1853536
    i32.load
    local.tee 22
    i32.const 1
    i32.atomic.rmw.sub
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 22
      call $fn_253
    end
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load8_u offset=186
        i32.eqz
        if  ;; label = @3
          local.get 0
          call $fn_1771
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 1
        call $fn_1052
        local.tee 0
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.eqz
        br_if 1 (;@1;)
        local.get 2
        i32.const 0
        local.get 0
        memory.fill
        br 1 (;@1;)
      end
      local.get 1
      i32.load16_u offset=30
      i32.const 1
      i32.sub
      i32.const 65535
      i32.and
      i32.const 2
      i32.le_u
      if  ;; label = @2
        local.get 14
        i32.const 2752
        i32.add
        local.tee 3
        i32.const 0
        i32.store offset=8
        local.get 3
        i64.const 0
        i64.store align=4
        local.get 3
        i64.const 0
        i64.store offset=16 align=4
        local.get 3
        i32.const 0
        i32.store offset=12
        local.get 3
        i64.const 0
        i64.store offset=24 align=4
        local.get 14
        i32.const 48
        i32.add
        local.tee 6
        local.get 1
        i32.load16_u
        local.get 1
        i32.load16_u offset=2
        i32.const 4
        i32.const 2
        call $via_image_encode_to_bytes_560
        local.get 3
        local.get 6
        local.get 2
        local.get 1
        call $fn_732
        i32.const 0
        i32.const 0
        call $fn_714
        drop
        local.get 6
        call $fn_211
        drop
        local.get 6
        local.get 3
        call $fn_2107
        local.set 2
        local.get 14
        i32.const 2784
        i32.add
        local.tee 6
        i32.const 0
        call $fn_537
        local.get 2
        local.get 6
        i32.const 1
        call $fn_907
        local.get 2
        i32.const 0
        local.get 1
        i32.load16_s offset=6
        i32.sub
        f32.convert_i32_s
        i32.const 0
        local.get 1
        i32.load16_s offset=4
        i32.sub
        f32.convert_i32_s
        call $fn_783
        local.get 0
        i32.load offset=92
        local.tee 4
        i32.load16_u offset=48
        local.set 6
        local.get 4
        i32.load offset=52
        local.set 4
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 1
                i32.load16_u offset=30
                i32.const 1
                i32.sub
                br_table 0 (;@6;) 1 (;@5;) 2 (;@4;) 3 (;@3;)
              end
              local.get 0
              i32.load offset=180
              local.set 5
              local.get 0
              i32.load offset=96
              local.set 16
              local.get 14
              local.get 6
              i32.store offset=44
              local.get 14
              local.get 4
              i32.store offset=40
              local.get 14
              local.get 14
              i64.load offset=40 align=4
              i64.store
              local.get 0
              i32.const 108
              i32.add
              local.get 16
              local.get 1
              local.get 5
              local.get 14
              local.get 2
              call $fn_5522
              drop
              br 2 (;@3;)
            end
            local.get 0
            i32.load offset=180
            drop
            local.get 0
            i32.load offset=96
            local.set 5
            local.get 14
            local.get 6
            i32.store offset=36
            local.get 14
            local.get 4
            i32.store offset=32
            local.get 14
            local.get 14
            i64.load offset=32 align=4
            i64.store offset=8
            local.get 0
            i32.const 108
            i32.add
            local.get 5
            local.get 1
            local.get 14
            i32.const 8
            i32.add
            local.get 2
            call $fn_5524
            drop
            br 1 (;@3;)
          end
          local.get 0
          local.get 1
          i32.load offset=32
          i32.const 2
          i32.shr_u
          i32.const 65535
          i32.and
          local.get 0
          i32.load offset=180
          call $fn_1228
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=180
          drop
          local.get 0
          i32.load offset=96
          local.set 5
          local.get 14
          local.get 6
          i32.store offset=28
          local.get 14
          local.get 4
          i32.store offset=24
          local.get 14
          local.get 14
          i64.load offset=24 align=4
          i64.store offset=16
          local.get 0
          i32.const 108
          i32.add
          local.get 5
          local.get 1
          local.get 14
          i32.const 16
          i32.add
          local.get 2
          call $fn_3447
          drop
        end
        local.get 2
        call $fn_542
        drop
        local.get 3
        call $fn_246
        br 1 (;@1;)
      end
      local.get 0
      local.get 1
      i32.load offset=32
      i32.const 2
      i32.shr_u
      i32.const 65535
      i32.and
      local.get 0
      i32.load offset=180
      call $fn_1228
      if  ;; label = @2
        local.get 1
        call $fn_1052
        local.tee 0
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.eqz
        br_if 1 (;@1;)
        local.get 2
        i32.const 0
        local.get 0
        memory.fill
        br 1 (;@1;)
      end
      local.get 0
      local.get 0
      i32.load offset=96
      local.tee 3
      local.get 3
      i32.load offset=84
      local.get 1
      i32.load offset=32
      i32.const 2
      i32.shr_u
      i32.const 65535
      i32.and
      call $fn_2066
      drop
      local.get 14
      i64.const 69784829952
      i64.store offset=80
      local.get 14
      v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
      v128.store offset=64
      local.get 14
      v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
      v128.store offset=48
      local.get 0
      local.get 1
      local.get 0
      i32.const 116
      i32.add
      local.tee 3
      call $fn_5502
      if  ;; label = @2
        local.get 14
        local.get 3
        i64.load offset=32 align=4
        i64.store offset=80
        local.get 14
        i32.const -64
        i32.sub
        local.get 3
        v128.load offset=16 align=4
        v128.store
        local.get 14
        local.get 3
        v128.load align=4
        v128.store offset=48
        local.get 14
        i32.const 48
        i32.add
        local.tee 3
        local.get 1
        i32.load offset=32
        local.tee 6
        i32.const 14
        i32.shl
        i32.const 49152
        i32.and
        f32.convert_i32_u
        f32.const 0x1p-16 (;=1.52588e-05;)
        f32.mul
        local.get 6
        i32.const 4
        i32.shr_u
        i32.const 49152
        i32.and
        f32.convert_i32_u
        f32.const 0x1p-16 (;=1.52588e-05;)
        f32.mul
        call $fn_397
      end
      local.get 0
      i32.load offset=96
      local.set 6
      local.get 1
      local.set 10
      local.get 2
      local.set 16
      global.get 0
      i32.const 2848
      i32.sub
      local.tee 7
      global.set 0
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 6
                    i32.load offset=84
                    local.tee 1
                    i32.load offset=72
                    local.tee 2
                    i32.const 1651078259
                    i32.ne
                    if  ;; label = @9
                      local.get 2
                      i32.const 1869968492
                      i32.ne
                      br_if 2 (;@7;)
                      i32.const 0
                      local.set 3
                      local.get 0
                      i32.load8_u offset=112
                      i32.const 16
                      i32.and
                      if  ;; label = @10
                        local.get 10
                        i32.load offset=32
                        local.tee 2
                        i32.const 4
                        i32.shl
                        i32.const 48
                        i32.and
                        local.set 3
                        i32.const 0
                        local.get 2
                        i32.const 14
                        i32.shr_u
                        i32.const 48
                        i32.and
                        i32.sub
                        local.set 5
                      end
                      local.get 10
                      call $fn_732
                      local.get 10
                      i32.load16_u offset=2
                      i32.mul
                      local.tee 2
                      if  ;; label = @10
                        local.get 16
                        i32.const 0
                        local.get 2
                        memory.fill
                      end
                      local.get 1
                      i32.const 108
                      i32.add
                      local.tee 4
                      i32.load16_u
                      i32.eqz
                      br_if 7 (;@2;)
                      local.get 1
                      i32.load16_u offset=110
                      i32.eqz
                      br_if 7 (;@2;)
                      local.get 4
                      local.get 7
                      i32.const 2756
                      i32.add
                      call $fn_1237
                      local.get 3
                      i64.extend_i32_u
                      local.tee 38
                      i64.const 2147483648
                      i64.or
                      local.tee 39
                      local.get 7
                      i32.load offset=2756
                      local.tee 2
                      i64.extend_i32_s
                      local.tee 41
                      i64.add
                      i64.const 4294967295
                      i64.gt_u
                      br_if 7 (;@2;)
                      local.get 39
                      local.get 7
                      i32.load offset=2764
                      local.tee 8
                      i64.extend_i32_s
                      local.tee 40
                      i64.add
                      i64.const 4294967295
                      i64.gt_u
                      br_if 7 (;@2;)
                      local.get 5
                      i64.extend_i32_s
                      local.tee 42
                      i64.const 2147483648
                      i64.add
                      local.tee 39
                      local.get 7
                      i32.load offset=2760
                      local.tee 9
                      i64.extend_i32_s
                      local.tee 43
                      i64.add
                      i64.const 4294967295
                      i64.gt_u
                      br_if 7 (;@2;)
                      local.get 39
                      local.get 7
                      i32.load offset=2768
                      local.tee 11
                      i64.extend_i32_s
                      local.tee 44
                      i64.add
                      i64.const 4294967295
                      i64.gt_u
                      br_if 7 (;@2;)
                      local.get 2
                      local.get 8
                      i32.ge_s
                      br_if 7 (;@2;)
                      local.get 9
                      local.get 11
                      i32.ge_s
                      br_if 7 (;@2;)
                      local.get 10
                      i32.load8_u offset=28
                      i32.const 4
                      i32.eq
                      if  ;; label = @10
                        local.get 0
                        i32.load offset=112
                        local.set 8
                        local.get 4
                        local.get 3
                        local.get 5
                        call $fn_669
                        i32.const 4
                        i32.const 3
                        local.get 8
                        i32.const 512
                        i32.and
                        local.tee 3
                        select
                        local.set 4
                        i32.const 6
                        local.set 2
                        block  ;; label = @11
                          local.get 6
                          i32.load offset=84
                          local.tee 1
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 1
                          i32.load offset=4
                          local.tee 5
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 5
                          i32.load offset=96
                          i32.load offset=4
                          local.get 1
                          local.get 4
                          call $fn_5717
                          local.set 2
                        end
                        local.get 2
                        br_if 8 (;@2;)
                        local.get 10
                        i32.load16_u
                        local.set 1
                        local.get 10
                        i32.load16_s offset=6
                        local.set 2
                        local.get 10
                        i32.load16_u offset=2
                        local.set 9
                        local.get 10
                        i32.load16_s offset=4
                        local.set 4
                        local.get 10
                        call $fn_732
                        local.set 5
                        local.get 7
                        local.get 10
                        i32.load8_u offset=28
                        i32.store8 offset=88
                        local.get 7
                        local.get 5
                        i32.store offset=84
                        local.get 7
                        local.get 4
                        local.get 9
                        i32.add
                        i32.store offset=80
                        local.get 7
                        local.get 1
                        local.get 2
                        i32.add
                        i32.store offset=76
                        local.get 7
                        local.get 4
                        i32.store offset=72
                        local.get 7
                        local.get 2
                        i32.store offset=68
                        local.get 6
                        i32.load offset=84
                        local.tee 1
                        i32.load offset=88
                        i32.eqz
                        br_if 8 (;@2;)
                        local.get 1
                        i32.load8_u offset=94
                        i32.const 6
                        i32.const 5
                        local.get 3
                        select
                        i32.ne
                        br_if 8 (;@2;)
                        local.get 1
                        i32.load offset=80
                        local.tee 6
                        local.get 6
                        i64.const 1
                        i64.const 3
                        local.get 3
                        select
                        local.tee 39
                        i32.wrap_i64
                        local.tee 9
                        i32.div_u
                        local.tee 6
                        local.get 9
                        i32.mul
                        i32.sub
                        br_if 8 (;@2;)
                        local.get 1
                        i32.load offset=76
                        local.tee 11
                        local.get 11
                        i64.const 3
                        i64.const 1
                        local.get 3
                        select
                        local.tee 41
                        i32.wrap_i64
                        local.tee 11
                        i32.div_u
                        local.tee 3
                        local.get 11
                        i32.mul
                        i32.sub
                        br_if 8 (;@2;)
                        local.get 1
                        i32.load offset=104
                        local.tee 12
                        i64.extend_i32_s
                        local.tee 40
                        i64.const 2147483647
                        i64.add
                        i64.const 4294967295
                        i64.gt_u
                        br_if 8 (;@2;)
                        local.get 3
                        local.get 6
                        i32.or
                        i32.const 0
                        i32.lt_s
                        br_if 8 (;@2;)
                        local.get 1
                        i32.load offset=100
                        local.tee 13
                        i64.extend_i32_s
                        local.get 6
                        i64.extend_i32_u
                        i64.add
                        local.tee 38
                        i64.const 2147483648
                        i64.add
                        i64.const 4294967295
                        i64.gt_u
                        br_if 8 (;@2;)
                        local.get 3
                        i64.extend_i32_u
                        local.tee 42
                        local.get 40
                        i64.sub
                        i64.const 2147483648
                        i64.add
                        i64.const 4294967295
                        i64.gt_u
                        br_if 8 (;@2;)
                        local.get 7
                        local.get 13
                        i32.store offset=2788
                        local.get 7
                        i32.const 0
                        local.get 12
                        i32.sub
                        local.tee 3
                        i32.store offset=2792
                        local.get 7
                        i64.const 2147483647
                        local.get 42
                        local.get 3
                        i64.extend_i32_s
                        i64.add
                        local.tee 40
                        local.get 40
                        i64.const 2147483647
                        i64.ge_s
                        select
                        i64.store32 offset=2800
                        local.get 7
                        i64.const -2147483647
                        i64.const 2147483647
                        local.get 38
                        local.get 38
                        i64.const 2147483647
                        i64.ge_s
                        select
                        local.tee 38
                        local.get 38
                        i64.const -2147483647
                        i64.le_s
                        select
                        i64.store32 offset=2796
                        local.get 7
                        local.get 7
                        v128.load offset=68 align=4
                        v128.store offset=8 align=8
                        local.get 7
                        i32.const 8
                        i32.add
                        local.tee 3
                        local.get 3
                        local.get 7
                        i32.const 2788
                        i32.add
                        call $fn_248
                        i32.eqz
                        br_if 8 (;@2;)
                        local.get 7
                        i32.load offset=2788
                        local.set 12
                        local.get 7
                        i32.load offset=8
                        local.set 3
                        local.get 7
                        i32.load offset=2792
                        local.set 13
                        local.get 7
                        i32.load offset=12
                        local.set 6
                        local.get 7
                        i32.const 2824
                        i32.add
                        local.get 1
                        i64.load offset=84 align=4
                        local.tee 38
                        i64.store
                        local.get 7
                        i32.const 2832
                        i32.add
                        local.get 1
                        i64.load offset=92 align=4
                        i64.store
                        local.get 7
                        local.get 1
                        i64.load offset=76 align=4
                        i64.store offset=2816
                        local.get 7
                        local.get 7
                        i32.load offset=20
                        local.get 6
                        i32.sub
                        local.get 11
                        i32.mul
                        i32.store offset=2816
                        local.get 7
                        local.get 7
                        i32.load offset=2828
                        local.get 38
                        local.get 41
                        local.get 6
                        local.get 13
                        i32.sub
                        i64.extend_i32_u
                        i64.mul
                        i64.mul
                        local.get 39
                        local.get 3
                        local.get 12
                        i32.sub
                        i64.extend_i32_u
                        i64.mul
                        i64.add
                        i32.wrap_i64
                        i32.add
                        i32.store offset=2828
                        local.get 7
                        local.get 16
                        local.get 6
                        local.get 4
                        i32.sub
                        local.get 5
                        i32.mul
                        i32.add
                        local.get 3
                        local.get 2
                        i32.sub
                        i32.const 1
                        i32.shl
                        i32.add
                        i32.store offset=64
                        local.get 7
                        local.get 7
                        i32.load offset=16
                        local.get 3
                        i32.sub
                        local.get 9
                        i32.mul
                        i32.store offset=2820
                        local.get 7
                        local.get 7
                        v128.load offset=8 align=8
                        v128.store offset=68 align=4
                        local.get 8
                        i32.const 10
                        i32.shr_u
                        i32.const 1
                        i32.and
                        local.set 12
                        local.get 0
                        i32.load offset=84
                        local.tee 13
                        i32.eqz
                        br_if 2 (;@8;)
                        local.get 0
                        i32.load offset=80
                        local.set 18
                        local.get 0
                        i32.load offset=88
                        local.set 17
                        local.get 7
                        i32.const -64
                        i32.sub
                        local.tee 1
                        i32.load offset=16
                        local.tee 15
                        local.get 1
                        i32.load offset=8
                        local.tee 19
                        i32.sub
                        local.set 3
                        local.get 1
                        i32.load offset=12
                        local.tee 6
                        local.get 1
                        i32.load offset=4
                        local.tee 5
                        i32.sub
                        local.set 9
                        local.get 1
                        i32.load offset=20
                        local.set 11
                        local.get 1
                        i32.load
                        local.set 8
                        local.get 7
                        i32.const 2816
                        i32.add
                        local.tee 2
                        i32.load offset=12
                        local.set 1
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                block  ;; label = @15
                                  local.get 2
                                  i32.load8_u offset=18
                                  i32.const 1
                                  i32.sub
                                  br_table 3 (;@12;) 2 (;@13;) 4 (;@11;) 4 (;@11;) 1 (;@14;) 0 (;@15;) 4 (;@11;)
                                end
                                local.get 3
                                i32.const 0
                                i32.le_s
                                br_if 3 (;@11;)
                                local.get 9
                                i32.const 0
                                i32.le_s
                                br_if 3 (;@11;)
                                local.get 2
                                i32.load offset=8
                                local.tee 19
                                i32.const 3
                                i32.mul
                                local.set 20
                                loop  ;; label = @15
                                  local.get 1
                                  local.get 1
                                  local.get 19
                                  i32.add
                                  local.tee 2
                                  local.get 19
                                  i32.add
                                  local.tee 4
                                  local.get 12
                                  select
                                  local.set 6
                                  local.get 4
                                  local.get 1
                                  local.get 12
                                  select
                                  local.set 5
                                  local.get 3
                                  i32.const 1
                                  i32.sub
                                  i32.const 0
                                  local.set 15
                                  loop  ;; label = @16
                                    local.get 8
                                    local.get 15
                                    i32.const 1
                                    i32.shl
                                    i32.add
                                    local.get 13
                                    local.get 2
                                    i32.load8_u
                                    i32.add
                                    i32.load8_u
                                    i32.const 3
                                    i32.shl
                                    i32.const 2016
                                    i32.and
                                    local.get 18
                                    local.get 5
                                    i32.load8_u
                                    i32.add
                                    i32.load8_u
                                    i32.const 8
                                    i32.shl
                                    i32.const 63488
                                    i32.and
                                    i32.or
                                    local.get 17
                                    local.get 6
                                    i32.load8_u
                                    i32.add
                                    i32.load8_u
                                    i32.const 3
                                    i32.shr_u
                                    i32.or
                                    i32.store16
                                    local.get 6
                                    i32.const 1
                                    i32.add
                                    local.set 6
                                    local.get 2
                                    i32.const 1
                                    i32.add
                                    local.set 2
                                    local.get 5
                                    i32.const 1
                                    i32.add
                                    local.set 5
                                    local.get 15
                                    i32.const 1
                                    i32.add
                                    local.tee 15
                                    local.get 9
                                    i32.ne
                                    br_if 0 (;@16;)
                                  end
                                  local.get 8
                                  local.get 11
                                  i32.add
                                  local.set 8
                                  local.get 1
                                  local.get 20
                                  i32.add
                                  local.set 1
                                  local.get 3
                                  i32.const 1
                                  i32.gt_u
                                  local.set 2
                                  local.set 3
                                  local.get 2
                                  br_if 0 (;@15;)
                                end
                                br 3 (;@11;)
                              end
                              local.get 3
                              i32.const 0
                              i32.le_s
                              br_if 2 (;@11;)
                              local.get 3
                              i32.const 1
                              i32.sub
                              local.set 5
                              local.get 2
                              i32.load offset=8
                              local.set 3
                              local.get 12
                              i32.eqz
                              if  ;; label = @14
                                local.get 9
                                i32.const 0
                                i32.le_s
                                br_if 3 (;@11;)
                                loop  ;; label = @15
                                  i32.const 0
                                  local.set 6
                                  local.get 1
                                  local.set 2
                                  loop  ;; label = @16
                                    local.get 8
                                    local.get 6
                                    i32.const 1
                                    i32.shl
                                    i32.add
                                    local.get 13
                                    local.get 2
                                    i32.load8_u offset=1
                                    i32.add
                                    i32.load8_u
                                    i32.const 3
                                    i32.shl
                                    i32.const 2016
                                    i32.and
                                    local.get 18
                                    local.get 2
                                    i32.load8_u
                                    i32.add
                                    i32.load8_u
                                    i32.const 8
                                    i32.shl
                                    i32.const 63488
                                    i32.and
                                    i32.or
                                    local.get 17
                                    local.get 2
                                    i32.load8_u offset=2
                                    i32.add
                                    i32.load8_u
                                    i32.const 3
                                    i32.shr_u
                                    i32.or
                                    i32.store16
                                    local.get 2
                                    i32.const 3
                                    i32.add
                                    local.set 2
                                    local.get 6
                                    i32.const 1
                                    i32.add
                                    local.tee 6
                                    local.get 9
                                    i32.ne
                                    br_if 0 (;@16;)
                                  end
                                  local.get 8
                                  local.get 11
                                  i32.add
                                  local.set 8
                                  local.get 1
                                  local.get 3
                                  i32.add
                                  local.set 1
                                  local.get 5
                                  i32.const 0
                                  i32.gt_s
                                  local.get 5
                                  i32.const 1
                                  i32.sub
                                  local.set 5
                                  br_if 0 (;@15;)
                                end
                                br 3 (;@11;)
                              end
                              local.get 9
                              i32.const 0
                              i32.le_s
                              br_if 2 (;@11;)
                              loop  ;; label = @14
                                i32.const 0
                                local.set 6
                                local.get 1
                                local.set 2
                                loop  ;; label = @15
                                  local.get 8
                                  local.get 6
                                  i32.const 1
                                  i32.shl
                                  i32.add
                                  local.get 13
                                  local.get 2
                                  i32.load8_u offset=1
                                  i32.add
                                  i32.load8_u
                                  i32.const 3
                                  i32.shl
                                  i32.const 2016
                                  i32.and
                                  local.get 18
                                  local.get 2
                                  i32.load8_u offset=2
                                  i32.add
                                  i32.load8_u
                                  i32.const 8
                                  i32.shl
                                  i32.const 63488
                                  i32.and
                                  i32.or
                                  local.get 17
                                  local.get 2
                                  i32.load8_u
                                  i32.add
                                  i32.load8_u
                                  i32.const 3
                                  i32.shr_u
                                  i32.or
                                  i32.store16
                                  local.get 2
                                  i32.const 3
                                  i32.add
                                  local.set 2
                                  local.get 6
                                  i32.const 1
                                  i32.add
                                  local.tee 6
                                  local.get 9
                                  i32.ne
                                  br_if 0 (;@15;)
                                end
                                local.get 8
                                local.get 11
                                i32.add
                                local.set 8
                                local.get 1
                                local.get 3
                                i32.add
                                local.set 1
                                local.get 5
                                i32.const 0
                                i32.gt_s
                                local.get 5
                                i32.const 1
                                i32.sub
                                local.set 5
                                br_if 0 (;@14;)
                              end
                              br 2 (;@11;)
                            end
                            local.get 3
                            i32.const 0
                            i32.le_s
                            br_if 1 (;@11;)
                            local.get 9
                            i32.const 0
                            i32.le_s
                            br_if 1 (;@11;)
                            local.get 9
                            i32.const 2147483640
                            i32.and
                            local.set 4
                            local.get 9
                            i32.const 1
                            i32.and
                            local.set 13
                            local.get 6
                            local.get 5
                            i32.const -1
                            i32.xor
                            i32.add
                            local.set 18
                            local.get 8
                            local.get 1
                            local.get 6
                            local.get 2
                            i32.load offset=8
                            local.tee 12
                            local.get 15
                            local.get 19
                            i32.const -1
                            i32.xor
                            i32.add
                            local.tee 2
                            i32.mul
                            i32.add
                            local.get 5
                            i32.sub
                            i32.add
                            i32.lt_u
                            if (result i32)  ;; label = @13
                              local.get 1
                              local.get 8
                              local.get 2
                              local.get 11
                              i32.mul
                              local.get 6
                              i32.const 1
                              i32.shl
                              i32.add
                              local.get 5
                              i32.const 1
                              i32.shl
                              i32.sub
                              i32.add
                              i32.lt_u
                            else
                              i32.const 0
                            end
                            local.get 11
                            local.get 12
                            i32.or
                            i32.const 0
                            i32.lt_s
                            i32.or
                            local.get 9
                            i32.const 8
                            i32.lt_u
                            i32.or
                            i32.const 1
                            i32.and
                            local.set 17
                            loop  ;; label = @13
                              local.get 3
                              local.set 5
                              i32.const 0
                              local.set 2
                              i32.const 0
                              local.set 6
                              block  ;; label = @14
                                local.get 17
                                i32.eqz
                                if  ;; label = @15
                                  loop  ;; label = @16
                                    local.get 8
                                    local.get 2
                                    i32.const 1
                                    i32.shl
                                    i32.add
                                    local.get 1
                                    local.get 2
                                    i32.add
                                    v128.load64_zero align=1
                                    local.tee 31
                                    i16x8.extend_low_i8x16_u
                                    i32x4.extend_low_i16x8_u
                                    local.tee 30
                                    i32.const 8
                                    i32x4.shl
                                    v128.const i32x4 0x0000f800 0x0000f800 0x0000f800 0x0000f800
                                    v128.and
                                    local.get 30
                                    i32.const 3
                                    i32x4.shr_u
                                    v128.or
                                    local.get 30
                                    i32.const 3
                                    i32x4.shl
                                    v128.const i32x4 0x000007e0 0x000007e0 0x000007e0 0x000007e0
                                    v128.and
                                    v128.or
                                    local.get 31
                                    local.get 30
                                    i8x16.shuffle 4 5 6 7 0 0 0 0 0 0 0 0 0 0 0 0
                                    i16x8.extend_low_i8x16_u
                                    i32x4.extend_low_i16x8_u
                                    local.tee 30
                                    i32.const 8
                                    i32x4.shl
                                    v128.const i32x4 0x0000f800 0x0000f800 0x0000f800 0x0000f800
                                    v128.and
                                    local.get 30
                                    i32.const 3
                                    i32x4.shr_u
                                    v128.or
                                    local.get 30
                                    i32.const 3
                                    i32x4.shl
                                    v128.const i32x4 0x000007e0 0x000007e0 0x000007e0 0x000007e0
                                    v128.and
                                    v128.or
                                    i16x8.narrow_i32x4_u
                                    v128.store align=2
                                    local.get 2
                                    i32.const 8
                                    i32.add
                                    local.tee 2
                                    local.get 4
                                    i32.ne
                                    br_if 0 (;@16;)
                                  end
                                  local.get 4
                                  local.tee 6
                                  local.get 9
                                  i32.eq
                                  br_if 1 (;@14;)
                                end
                                local.get 6
                                local.set 2
                                local.get 13
                                if  ;; label = @15
                                  local.get 8
                                  local.get 2
                                  i32.const 1
                                  i32.shl
                                  i32.add
                                  local.get 1
                                  local.get 2
                                  i32.add
                                  i32.load8_u
                                  local.tee 3
                                  i32.const 8
                                  i32.shl
                                  i32.const 63488
                                  i32.and
                                  local.get 3
                                  i32.const 3
                                  i32.shr_u
                                  i32.or
                                  local.get 3
                                  i32.const 3
                                  i32.shl
                                  i32.const 2016
                                  i32.and
                                  i32.or
                                  i32.store16
                                  local.get 2
                                  i32.const 1
                                  i32.or
                                  local.set 2
                                end
                                local.get 6
                                local.get 18
                                i32.eq
                                br_if 0 (;@14;)
                                loop  ;; label = @15
                                  local.get 8
                                  local.get 2
                                  i32.const 1
                                  i32.shl
                                  i32.add
                                  local.get 1
                                  local.get 2
                                  i32.add
                                  i32.load8_u
                                  local.tee 3
                                  i32.const 8
                                  i32.shl
                                  i32.const 63488
                                  i32.and
                                  local.get 3
                                  i32.const 3
                                  i32.shr_u
                                  i32.or
                                  local.get 3
                                  i32.const 3
                                  i32.shl
                                  i32.const 2016
                                  i32.and
                                  i32.or
                                  i32.store16
                                  local.get 8
                                  local.get 2
                                  i32.const 1
                                  i32.add
                                  local.tee 3
                                  i32.const 1
                                  i32.shl
                                  i32.add
                                  local.get 1
                                  local.get 3
                                  i32.add
                                  i32.load8_u
                                  local.tee 3
                                  i32.const 8
                                  i32.shl
                                  i32.const 63488
                                  i32.and
                                  local.get 3
                                  i32.const 3
                                  i32.shr_u
                                  i32.or
                                  local.get 3
                                  i32.const 3
                                  i32.shl
                                  i32.const 2016
                                  i32.and
                                  i32.or
                                  i32.store16
                                  local.get 2
                                  i32.const 2
                                  i32.add
                                  local.tee 2
                                  local.get 9
                                  i32.ne
                                  br_if 0 (;@15;)
                                end
                              end
                              local.get 5
                              i32.const 1
                              i32.sub
                              local.set 3
                              local.get 1
                              local.get 12
                              i32.add
                              local.set 1
                              local.get 8
                              local.get 11
                              i32.add
                              local.set 8
                              local.get 5
                              i32.const 1
                              i32.gt_u
                              br_if 0 (;@13;)
                            end
                            br 1 (;@11;)
                          end
                          local.get 3
                          i32.const 0
                          i32.le_s
                          br_if 0 (;@11;)
                          local.get 9
                          i32.const 0
                          i32.le_s
                          br_if 0 (;@11;)
                          local.get 2
                          i32.load offset=8
                          local.set 4
                          local.get 9
                          i32.const 2147483646
                          i32.and
                          local.set 12
                          local.get 9
                          i32.const 1
                          i32.and
                          local.set 9
                          local.get 6
                          local.get 5
                          i32.const 1
                          i32.add
                          i32.eq
                          local.set 5
                          loop  ;; label = @12
                            i32.const 0
                            local.set 2
                            local.get 5
                            i32.eqz
                            if  ;; label = @13
                              local.get 8
                              i32.const 2
                              i32.add
                              local.set 13
                              i32.const 0
                              local.set 6
                              loop  ;; label = @14
                                local.get 8
                                local.get 2
                                i32.const 1
                                i32.shl
                                local.tee 18
                                i32.add
                                i32.const 0
                                local.get 1
                                local.get 2
                                i32.const 3
                                i32.shr_u
                                i32.add
                                local.tee 17
                                i32.load8_u
                                local.get 2
                                i32.const 6
                                i32.and
                                local.tee 15
                                i32.const 7
                                i32.xor
                                i32.shr_u
                                i32.const 1
                                i32.and
                                i32.sub
                                i32.store16
                                local.get 13
                                local.get 18
                                i32.add
                                i32.const 0
                                local.get 17
                                i32.load8_u
                                local.get 15
                                i32.const 6
                                i32.xor
                                i32.shr_u
                                i32.const 1
                                i32.and
                                i32.sub
                                i32.store16
                                local.get 2
                                i32.const 2
                                i32.add
                                local.set 2
                                local.get 6
                                i32.const 2
                                i32.add
                                local.tee 6
                                local.get 12
                                i32.ne
                                br_if 0 (;@14;)
                              end
                            end
                            local.get 9
                            if  ;; label = @13
                              local.get 8
                              local.get 2
                              i32.const 1
                              i32.shl
                              i32.add
                              i32.const 0
                              local.get 1
                              local.get 2
                              i32.const 3
                              i32.shr_u
                              i32.add
                              i32.load8_u
                              local.get 2
                              i32.const -1
                              i32.xor
                              i32.const 7
                              i32.and
                              i32.shr_u
                              i32.const 1
                              i32.and
                              i32.sub
                              i32.store16
                            end
                            local.get 1
                            local.get 4
                            i32.add
                            local.set 1
                            local.get 8
                            local.get 11
                            i32.add
                            local.set 8
                            local.get 3
                            i32.const 1
                            i32.gt_u
                            local.get 3
                            i32.const 1
                            i32.sub
                            local.set 3
                            br_if 0 (;@12;)
                          end
                        end
                        br 7 (;@3;)
                      end
                      local.get 38
                      local.get 10
                      i64.load16_s offset=6
                      i64.const 6
                      i64.shl
                      i64.sub
                      local.tee 38
                      local.get 40
                      i64.add
                      local.tee 39
                      i64.const 0
                      i64.le_s
                      br_if 7 (;@2;)
                      local.get 38
                      local.get 41
                      i64.add
                      local.tee 41
                      local.get 10
                      i64.load16_u
                      i64.const 6
                      i64.shl
                      local.tee 45
                      i64.ge_s
                      br_if 7 (;@2;)
                      local.get 44
                      local.get 10
                      i64.load16_u offset=2
                      local.tee 46
                      local.get 10
                      i64.load16_s offset=4
                      i64.add
                      i64.const 6
                      i64.shl
                      local.get 42
                      i64.add
                      local.tee 40
                      i64.add
                      local.tee 42
                      i64.const 0
                      i64.le_s
                      br_if 7 (;@2;)
                      local.get 40
                      local.get 43
                      i64.add
                      local.tee 43
                      local.get 46
                      i64.const 6
                      i64.shl
                      local.tee 44
                      i64.ge_s
                      br_if 7 (;@2;)
                      local.get 41
                      i64.const -4194240
                      i64.lt_s
                      br_if 7 (;@2;)
                      local.get 39
                      i64.const 4194240
                      i64.gt_u
                      br_if 7 (;@2;)
                      local.get 43
                      i64.const -4194240
                      i64.lt_s
                      br_if 7 (;@2;)
                      local.get 42
                      i64.const 4194240
                      i64.gt_u
                      br_if 7 (;@2;)
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 41
                          i64.const 0
                          i64.lt_s
                          br_if 0 (;@11;)
                          local.get 43
                          i64.const 0
                          i64.lt_s
                          br_if 0 (;@11;)
                          local.get 39
                          local.get 45
                          i64.gt_u
                          br_if 0 (;@11;)
                          local.get 42
                          local.get 44
                          i64.le_u
                          br_if 1 (;@10;)
                        end
                        local.get 1
                        local.get 1
                        i32.load offset=124
                        i32.const -257
                        i32.and
                        i32.store offset=124
                      end
                      local.get 4
                      local.get 38
                      i32.wrap_i64
                      local.get 40
                      i32.wrap_i64
                      call $fn_669
                      local.get 7
                      local.get 10
                      i32.load16_u
                      i32.store offset=68
                      local.get 7
                      local.get 10
                      i32.load16_u offset=2
                      i32.store offset=64
                      local.get 10
                      call $fn_732
                      local.set 1
                      local.get 7
                      local.get 16
                      i32.store offset=76
                      local.get 7
                      local.get 1
                      i32.store offset=72
                      local.get 10
                      i32.load8_u offset=28
                      local.set 1
                      local.get 7
                      i32.const 256
                      i32.store16 offset=80
                      local.get 7
                      i32.const 2
                      i32.const 1
                      local.get 1
                      select
                      i32.store8 offset=82
                      local.get 6
                      i32.load offset=84
                      i32.load
                      local.set 11
                      i32.const 0
                      local.set 3
                      i32.const 0
                      local.set 6
                      global.get 0
                      i32.const 48
                      i32.sub
                      local.tee 9
                      global.set 0
                      local.get 7
                      i32.const -64
                      i32.sub
                      local.tee 1
                      if (result i32)  ;; label = @10
                        local.get 9
                        i32.const 0
                        i32.store offset=8
                        local.get 9
                        local.get 1
                        i32.store
                        block  ;; label = @11
                          local.get 1
                          i32.load8_u offset=18
                          local.tee 1
                          i32.const 6
                          i32.gt_u
                          br_if 0 (;@11;)
                          i32.const 1
                          local.get 1
                          i32.shl
                          i32.const 100
                          i32.and
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 9
                          i32.const 1
                          i32.store offset=8
                        end
                        block (result i32)  ;; label = @11
                          i32.const 0
                          local.set 2
                          i32.const 0
                          local.set 1
                          i32.const 33
                          local.get 11
                          i32.eqz
                          br_if 0 (;@11;)
                          drop
                          block  ;; label = @12
                            local.get 4
                            local.tee 8
                            i32.eqz
                            br_if 0 (;@12;)
                            i32.const 6
                            local.get 9
                            i32.eqz
                            br_if 1 (;@11;)
                            drop
                            block  ;; label = @13
                              local.get 4
                              i32.load16_u offset=2
                              local.tee 4
                              i32.eqz
                              br_if 0 (;@13;)
                              local.get 8
                              i32.load offset=4
                              local.tee 5
                              i32.load offset=4
                              local.set 2
                              local.get 5
                              i32.load
                              local.set 6
                              local.get 4
                              i32.const 1
                              i32.eq
                              if  ;; label = @14
                                local.get 2
                                local.set 3
                                local.get 6
                                local.set 1
                                br 1 (;@13;)
                              end
                              local.get 5
                              i32.const 8
                              i32.add
                              local.set 3
                              block  ;; label = @14
                                local.get 5
                                local.get 4
                                i32.const 3
                                i32.shl
                                i32.add
                                local.tee 12
                                local.get 5
                                i32.const 16
                                i32.add
                                local.tee 4
                                local.get 4
                                local.get 12
                                i32.lt_u
                                select
                                local.get 5
                                i32.sub
                                i32.const 9
                                i32.sub
                                local.tee 4
                                i32.const 24
                                i32.lt_u
                                if  ;; label = @15
                                  local.get 3
                                  local.set 4
                                  local.get 6
                                  local.set 1
                                  local.get 2
                                  local.set 3
                                  br 1 (;@14;)
                                end
                                local.get 5
                                local.get 4
                                i32.const 3
                                i32.shr_u
                                i32.const 1
                                i32.add
                                local.tee 18
                                i32.const 1073741820
                                i32.and
                                local.tee 13
                                i32.const 3
                                i32.shl
                                local.tee 4
                                i32.add
                                local.set 5
                                local.get 3
                                local.get 4
                                i32.add
                                local.set 4
                                local.get 6
                                i32x4.splat
                                local.tee 30
                                local.set 31
                                local.get 2
                                i32x4.splat
                                local.tee 33
                                local.set 32
                                loop  ;; label = @15
                                  local.get 3
                                  local.get 1
                                  i32.const 3
                                  i32.shl
                                  i32.add
                                  local.tee 2
                                  v128.load align=4
                                  local.tee 34
                                  local.get 2
                                  v128.load offset=16 align=4
                                  local.tee 35
                                  i8x16.shuffle 4 5 6 7 12 13 14 15 20 21 22 23 28 29 30 31
                                  local.tee 36
                                  local.get 32
                                  i32x4.max_s
                                  local.set 32
                                  local.get 36
                                  local.get 33
                                  i32x4.min_s
                                  local.set 33
                                  local.get 34
                                  local.get 35
                                  i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
                                  local.tee 34
                                  local.get 31
                                  i32x4.max_s
                                  local.set 31
                                  local.get 34
                                  local.get 30
                                  i32x4.min_s
                                  local.set 30
                                  local.get 1
                                  i32.const 4
                                  i32.add
                                  local.tee 1
                                  local.get 13
                                  i32.ne
                                  br_if 0 (;@15;)
                                end
                                local.get 32
                                local.get 32
                                local.get 30
                                i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
                                i32x4.max_s
                                local.tee 32
                                local.get 32
                                local.get 30
                                i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
                                i32x4.max_s
                                i32x4.extract_lane 0
                                local.set 3
                                local.get 31
                                local.get 31
                                local.get 30
                                i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
                                i32x4.max_s
                                local.tee 31
                                local.get 31
                                local.get 30
                                i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
                                i32x4.max_s
                                i32x4.extract_lane 0
                                local.set 1
                                local.get 33
                                local.get 33
                                local.get 30
                                i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
                                i32x4.min_s
                                local.tee 31
                                local.get 31
                                local.get 30
                                i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
                                i32x4.min_s
                                i32x4.extract_lane 0
                                local.set 2
                                local.get 30
                                local.get 30
                                local.get 30
                                i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
                                i32x4.min_s
                                local.tee 30
                                local.get 30
                                local.get 30
                                i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
                                i32x4.min_s
                                i32x4.extract_lane 0
                                local.set 6
                                local.get 13
                                local.get 18
                                i32.eq
                                br_if 1 (;@13;)
                              end
                              loop  ;; label = @14
                                local.get 5
                                i32.load offset=12
                                local.tee 5
                                local.get 3
                                local.get 3
                                local.get 5
                                i32.lt_s
                                select
                                local.set 3
                                local.get 5
                                local.get 2
                                local.get 2
                                local.get 5
                                i32.gt_s
                                select
                                local.set 2
                                local.get 4
                                i32.load
                                local.tee 5
                                local.get 1
                                local.get 1
                                local.get 5
                                i32.lt_s
                                select
                                local.set 1
                                local.get 5
                                local.get 6
                                local.get 5
                                local.get 6
                                i32.lt_s
                                select
                                local.set 6
                                local.get 4
                                local.tee 5
                                i32.const 8
                                i32.add
                                local.tee 4
                                local.get 12
                                i32.lt_u
                                br_if 0 (;@14;)
                              end
                            end
                            local.get 6
                            i32.const -16777216
                            i32.lt_s
                            br_if 0 (;@12;)
                            local.get 2
                            i32.const -16777216
                            i32.lt_s
                            br_if 0 (;@12;)
                            local.get 1
                            i32.const 16777216
                            i32.gt_s
                            br_if 0 (;@12;)
                            local.get 3
                            i32.const 16777216
                            i32.gt_s
                            br_if 0 (;@12;)
                            local.get 11
                            i32.load offset=148
                            local.set 5
                            local.get 11
                            i32.load offset=156
                            local.set 4
                            local.get 9
                            local.get 8
                            i32.store offset=4
                            local.get 9
                            i32.load offset=8
                            i32.const 6
                            i32.and
                            i32.const 2
                            i32.eq
                            if  ;; label = @13
                              local.get 9
                              local.get 6
                              i32x4.splat
                              local.get 2
                              i32x4.replace_lane 1
                              local.get 1
                              i32.const 63
                              i32.add
                              i32x4.replace_lane 2
                              local.get 3
                              i32.const 63
                              i32.add
                              i32x4.replace_lane 3
                              i32.const 6
                              i32x4.shr_s
                              v128.store offset=32 align=4
                            end
                            i32.const 19
                            local.get 4
                            i32.eqz
                            br_if 1 (;@11;)
                            drop
                            local.get 4
                            i32.load offset=52
                            local.get 9
                            local.get 4
                            i32.load offset=56
                            call_indirect (type 3)
                            local.tee 2
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 11
                            i32.const 148
                            i32.add
                            local.set 3
                            loop  ;; label = @13
                              local.get 2
                              i32.const 255
                              i32.and
                              i32.const 19
                              i32.ne
                              br_if 1 (;@12;)
                              local.get 5
                              i32.const 4
                              i32.add
                              local.get 3
                              local.get 5
                              select
                              i32.load
                              local.tee 5
                              i32.eqz
                              br_if 1 (;@12;)
                              block  ;; label = @14
                                loop  ;; label = @15
                                  local.get 5
                                  i32.load offset=8
                                  local.tee 1
                                  i32.load offset=16
                                  i32.const 1869968492
                                  i32.eq
                                  br_if 1 (;@14;)
                                  local.get 5
                                  i32.load offset=4
                                  local.tee 5
                                  br_if 0 (;@15;)
                                end
                                br 2 (;@12;)
                              end
                              local.get 1
                              i32.load offset=52
                              local.get 9
                              local.get 1
                              i32.load offset=56
                              call_indirect (type 3)
                              local.tee 2
                              br_if 0 (;@13;)
                            end
                          end
                          i32.const 0
                        end
                      else
                        i32.const 6
                      end
                      drop
                      local.get 9
                      i32.const 48
                      i32.add
                      global.set 0
                      br 6 (;@3;)
                    end
                    local.get 10
                    i32.load8_u offset=28
                    local.set 2
                    local.get 1
                    i32.load8_u offset=94
                    local.set 5
                    local.get 3
                    i32.load offset=36
                    local.tee 4
                    i32.const 128
                    i32.and
                    if  ;; label = @9
                      local.get 3
                      local.get 3
                      call $fn_252
                      local.tee 4
                      i32.store offset=36
                    end
                    local.get 4
                    i32.const 15
                    i32.and
                    i32.eqz
                    if  ;; label = @9
                      local.get 10
                      i32.load16_u
                      local.set 3
                      local.get 10
                      i32.load16_s offset=6
                      local.set 1
                      local.get 10
                      i32.load16_u offset=2
                      local.set 4
                      local.get 10
                      i32.load16_s offset=4
                      local.set 2
                      local.get 10
                      call $fn_732
                      local.set 5
                      local.get 7
                      local.get 10
                      i32.load8_u offset=28
                      i32.store8 offset=88
                      local.get 7
                      local.get 5
                      i32.store offset=84
                      local.get 7
                      local.get 2
                      local.get 4
                      i32.add
                      i32.store offset=80
                      local.get 7
                      local.get 1
                      local.get 3
                      i32.add
                      i32.store offset=76
                      local.get 7
                      local.get 2
                      i32.store offset=72
                      local.get 7
                      local.get 1
                      i32.store offset=68
                      local.get 7
                      local.get 16
                      i32.store offset=64
                      local.get 6
                      i32.load offset=84
                      i32.const 76
                      i32.add
                      local.get 7
                      i32.const -64
                      i32.sub
                      call $fn_5521
                      br 6 (;@3;)
                    end
                    local.get 7
                    i32.const 2816
                    i32.add
                    local.tee 9
                    i32.const 0
                    i32.store offset=8
                    local.get 9
                    i64.const 0
                    i64.store align=4
                    local.get 9
                    i64.const 0
                    i64.store offset=16 align=4
                    local.get 9
                    i32.const 0
                    i32.store offset=12
                    local.get 9
                    i64.const 0
                    i64.store offset=24 align=4
                    local.get 7
                    i32.const -64
                    i32.sub
                    local.tee 1
                    local.get 6
                    i32.load offset=84
                    local.tee 4
                    i32.load offset=80
                    local.get 4
                    i32.load offset=76
                    i32.const 4
                    i32.const 1
                    local.get 5
                    i32.const 7
                    i32.eq
                    select
                    i32.const 2
                    call $via_image_encode_to_bytes_560
                    i32.const 0
                    local.set 4
                    local.get 9
                    local.get 1
                    i32.const 0
                    call $fn_960
                    drop
                    local.get 1
                    call $fn_211
                    drop
                    local.get 9
                    call $fn_2468
                    i32.eqz
                    if  ;; label = @9
                      local.get 10
                      call $fn_732
                      local.get 10
                      i32.load16_u offset=2
                      i32.mul
                      local.tee 0
                      if  ;; label = @10
                        local.get 16
                        i32.const 0
                        local.get 0
                        memory.fill
                      end
                      local.get 9
                      call $fn_246
                      br 7 (;@2;)
                    end
                    local.get 9
                    i32.load offset=16
                    local.set 1
                    local.get 9
                    i32.load offset=4
                    local.set 5
                    local.get 9
                    i64.load offset=24 align=4
                    local.set 38
                    local.get 9
                    i32.load offset=8
                    local.set 8
                    local.get 7
                    i64.const 0
                    i64.store offset=2792 align=4
                    local.get 7
                    local.get 8
                    i32.store offset=2808
                    local.get 7
                    local.get 38
                    i64.store offset=2800 align=4
                    local.get 7
                    local.get 5
                    i32.store offset=2788
                    local.get 7
                    i32.const 3
                    i32.const 1
                    local.get 1
                    i32.const 4
                    i32.eq
                    select
                    i32.store8 offset=2812
                    local.get 6
                    i32.load offset=84
                    i32.const 76
                    i32.add
                    local.get 7
                    i32.const 2788
                    i32.add
                    call $fn_5521
                    local.get 2
                    i32.const 251
                    i32.and
                    if  ;; label = @9
                      local.get 10
                      call $fn_732
                      local.set 4
                    end
                    local.get 7
                    i32.const 2756
                    i32.add
                    local.tee 8
                    i32.const 0
                    i32.store offset=8
                    local.get 8
                    i64.const 0
                    i64.store align=4
                    local.get 8
                    i64.const 0
                    i64.store offset=16 align=4
                    local.get 8
                    i32.const 0
                    i32.store offset=12
                    local.get 8
                    i64.const 0
                    i64.store offset=24 align=4
                    local.get 7
                    i32.const -64
                    i32.sub
                    local.tee 1
                    local.get 10
                    i32.load16_u
                    local.get 10
                    i32.load16_u offset=2
                    i32.const 4
                    i32.const 1
                    local.get 2
                    i32.const 3
                    i32.eq
                    select
                    i32.const 2
                    call $via_image_encode_to_bytes_560
                    local.get 8
                    local.get 1
                    local.get 4
                    call $fn_960
                    drop
                    local.get 1
                    call $fn_211
                    drop
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 2
                          br_table 0 (;@11;) 1 (;@10;) 1 (;@10;) 1 (;@10;) 0 (;@11;) 1 (;@10;)
                        end
                        i32.const 0
                        local.set 4
                        local.get 8
                        call $fn_2468
                        br_if 1 (;@9;)
                        local.get 10
                        call $fn_732
                        local.get 10
                        i32.load16_u offset=2
                        i32.mul
                        local.tee 1
                        i32.eqz
                        br_if 6 (;@4;)
                        local.get 16
                        i32.const 0
                        local.get 1
                        memory.fill
                        br 6 (;@4;)
                      end
                      local.get 8
                      i32.const 12
                      i32.add
                      local.set 4
                      local.get 8
                      i32.const 4
                      i32.add
                      local.set 5
                      local.get 8
                      i32.load offset=8
                      local.set 1
                      block (result i32)  ;; label = @10
                        local.get 8
                        i32.load offset=16
                        i32.eqz
                        if  ;; label = @11
                          local.get 5
                          local.get 4
                          i32.const 0
                          local.get 1
                          call $fn_628
                          i32.const 0
                          br 1 (;@10;)
                        end
                        local.get 5
                        local.get 4
                        local.get 16
                        local.get 1
                        call $fn_628
                        i32.const 0
                        local.get 16
                        i32.eqz
                        br_if 0 (;@10;)
                        drop
                        local.get 8
                        i32.load offset=28
                        local.set 4
                        local.get 8
                        i32.load offset=24
                        local.set 5
                        i32.const 88
                        call $allocate_or_abort_207
                        local.get 5
                        local.get 4
                        local.get 16
                        local.get 1
                        call $fn_5113
                      end
                      local.set 4
                      local.get 8
                      i32.load
                      local.set 1
                      local.get 8
                      local.get 4
                      i32.store
                      block  ;; label = @10
                        local.get 1
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 1
                        i32.const -1
                        i32.atomic.rmw.add offset=4
                        i32.const 1
                        i32.ne
                        br_if 0 (;@10;)
                        local.get 1
                        local.get 1
                        i32.load
                        i32.load offset=8
                        call_indirect (type 0)
                      end
                    end
                    local.get 7
                    i32.const -64
                    i32.sub
                    local.get 8
                    call $fn_2107
                    local.set 18
                    local.get 7
                    i32.const 8
                    i32.add
                    local.tee 1
                    i32.const 0
                    call $fn_537
                    local.get 18
                    local.get 1
                    i32.const 1
                    call $fn_907
                    local.get 18
                    i32.const 0
                    local.get 10
                    i32.load16_s offset=6
                    i32.sub
                    f32.convert_i32_s
                    i32.const 0
                    local.get 10
                    i32.load16_s offset=4
                    i32.sub
                    f32.convert_i32_s
                    call $fn_783
                    local.get 18
                    local.get 3
                    call $canvas_concat_matrix_469
                    local.get 18
                    local.get 6
                    i32.load offset=84
                    local.tee 3
                    i32.load offset=100
                    f32.convert_i32_s
                    i32.const 0
                    local.get 3
                    i32.load offset=104
                    i32.sub
                    f32.convert_i32_s
                    call $fn_783
                    local.get 7
                    i64.const 4294967297
                    i64.store offset=56 align=4
                    local.get 7
                    i64.const 0
                    i64.store offset=48 align=4
                    local.get 7
                    i32.const 0
                    i32.store8 offset=44
                    local.get 7
                    i32.const 0
                    i32.store offset=40
                    local.get 1
                    local.get 9
                    call $fn_873
                    local.get 18
                    local.get 7
                    i32.load offset=8
                    f32.const 0x0p+0 (;=0;)
                    f32.const 0x0p+0 (;=0;)
                    local.get 7
                    i32.const 40
                    i32.add
                    i32.const 0
                    call $fn_624
                    block  ;; label = @9
                      local.get 7
                      i32.load offset=8
                      local.tee 1
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 1
                      i32.const -1
                      i32.atomic.rmw.add offset=4
                      i32.const 1
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 1
                      local.get 1
                      i32.load
                      i32.load offset=8
                      call_indirect (type 0)
                    end
                    block  ;; label = @9
                      local.get 2
                      br_table 3 (;@6;) 4 (;@5;) 4 (;@5;) 4 (;@5;) 0 (;@9;) 4 (;@5;)
                    end
                    local.get 8
                    i32.load offset=28
                    local.tee 1
                    i32.const 0
                    i32.le_s
                    br_if 3 (;@5;)
                    local.get 8
                    i32.load offset=4
                    local.set 6
                    local.get 16
                    local.set 3
                    loop  ;; label = @9
                      local.get 1
                      local.set 2
                      block  ;; label = @10
                        local.get 8
                        i32.load offset=24
                        local.tee 5
                        i32.const 0
                        i32.le_s
                        br_if 0 (;@10;)
                        i32.const 0
                        local.set 1
                        block  ;; label = @11
                          local.get 5
                          i32.const 8
                          i32.lt_u
                          br_if 0 (;@11;)
                          local.get 6
                          local.get 3
                          local.get 5
                          i32.const 1
                          i32.shl
                          i32.add
                          i32.lt_u
                          local.get 5
                          local.get 6
                          i32.add
                          local.get 3
                          i32.gt_u
                          i32.and
                          br_if 0 (;@11;)
                          local.get 5
                          i32.const 2147483640
                          i32.and
                          local.set 1
                          i32.const 0
                          local.set 4
                          loop  ;; label = @12
                            local.get 3
                            local.get 4
                            i32.const 1
                            i32.shl
                            i32.add
                            local.get 4
                            local.get 6
                            i32.add
                            v128.load64_zero align=1
                            local.tee 31
                            i16x8.extend_low_i8x16_u
                            i32x4.extend_low_i16x8_u
                            local.tee 30
                            i32.const 8
                            i32x4.shl
                            v128.const i32x4 0x0000f800 0x0000f800 0x0000f800 0x0000f800
                            v128.and
                            local.get 30
                            i32.const 3
                            i32x4.shr_u
                            v128.or
                            local.get 30
                            i32.const 3
                            i32x4.shl
                            v128.const i32x4 0x000007e0 0x000007e0 0x000007e0 0x000007e0
                            v128.and
                            v128.or
                            local.get 31
                            local.get 30
                            i8x16.shuffle 4 5 6 7 0 0 0 0 0 0 0 0 0 0 0 0
                            i16x8.extend_low_i8x16_u
                            i32x4.extend_low_i16x8_u
                            local.tee 30
                            i32.const 8
                            i32x4.shl
                            v128.const i32x4 0x0000f800 0x0000f800 0x0000f800 0x0000f800
                            v128.and
                            local.get 30
                            i32.const 3
                            i32x4.shr_u
                            v128.or
                            local.get 30
                            i32.const 3
                            i32x4.shl
                            v128.const i32x4 0x000007e0 0x000007e0 0x000007e0 0x000007e0
                            v128.and
                            v128.or
                            i16x8.narrow_i32x4_u
                            v128.store align=2
                            local.get 4
                            i32.const 8
                            i32.add
                            local.tee 4
                            local.get 1
                            i32.ne
                            br_if 0 (;@12;)
                          end
                          local.get 1
                          local.get 5
                          i32.eq
                          br_if 1 (;@10;)
                        end
                        local.get 1
                        i32.const 1
                        i32.or
                        local.set 4
                        local.get 5
                        i32.const 1
                        i32.and
                        if  ;; label = @11
                          local.get 3
                          local.get 1
                          i32.const 1
                          i32.shl
                          i32.add
                          local.get 1
                          local.get 6
                          i32.add
                          i32.load8_u
                          local.tee 1
                          i32.const 8
                          i32.shl
                          i32.const 63488
                          i32.and
                          local.get 1
                          i32.const 3
                          i32.shr_u
                          i32.or
                          local.get 1
                          i32.const 3
                          i32.shl
                          i32.const 2016
                          i32.and
                          i32.or
                          i32.store16
                          local.get 4
                          local.set 1
                        end
                        local.get 4
                        local.get 5
                        i32.eq
                        br_if 0 (;@10;)
                        loop  ;; label = @11
                          local.get 3
                          local.get 1
                          i32.const 1
                          i32.shl
                          i32.add
                          local.get 1
                          local.get 6
                          i32.add
                          i32.load8_u
                          local.tee 4
                          i32.const 8
                          i32.shl
                          i32.const 63488
                          i32.and
                          local.get 4
                          i32.const 3
                          i32.shr_u
                          i32.or
                          local.get 4
                          i32.const 3
                          i32.shl
                          i32.const 2016
                          i32.and
                          i32.or
                          i32.store16
                          local.get 3
                          local.get 1
                          i32.const 1
                          i32.add
                          local.tee 4
                          i32.const 1
                          i32.shl
                          i32.add
                          local.get 4
                          local.get 6
                          i32.add
                          i32.load8_u
                          local.tee 4
                          i32.const 8
                          i32.shl
                          i32.const 63488
                          i32.and
                          local.get 4
                          i32.const 3
                          i32.shr_u
                          i32.or
                          local.get 4
                          i32.const 3
                          i32.shl
                          i32.const 2016
                          i32.and
                          i32.or
                          i32.store16
                          local.get 1
                          i32.const 2
                          i32.add
                          local.tee 1
                          local.get 5
                          i32.ne
                          br_if 0 (;@11;)
                        end
                      end
                      local.get 2
                      i32.const 1
                      i32.sub
                      local.set 1
                      local.get 10
                      call $fn_732
                      local.get 3
                      i32.add
                      local.set 3
                      local.get 6
                      local.get 8
                      i32.load offset=8
                      i32.add
                      local.set 6
                      local.get 2
                      i32.const 1
                      i32.gt_u
                      br_if 0 (;@9;)
                    end
                    br 3 (;@5;)
                  end
                  local.get 7
                  i32.const 2816
                  i32.add
                  local.get 7
                  i32.const -64
                  i32.sub
                  local.get 12
                  call $fn_5520
                  br 4 (;@3;)
                end
                local.get 10
                call $fn_732
                local.get 10
                i32.load16_u offset=2
                i32.mul
                local.tee 0
                i32.eqz
                br_if 4 (;@2;)
                local.get 16
                i32.const 0
                local.get 0
                memory.fill
                br 4 (;@2;)
              end
              local.get 10
              i32.load16_u
              local.set 3
              local.get 10
              i32.load16_s offset=6
              local.set 1
              local.get 10
              i32.load16_u offset=2
              local.set 6
              local.get 10
              i32.load16_s offset=4
              local.set 2
              local.get 10
              call $fn_732
              local.set 4
              local.get 7
              local.get 10
              i32.load8_u offset=28
              i32.store8 offset=32
              local.get 7
              local.get 4
              i32.store offset=28
              local.get 7
              local.get 2
              local.get 6
              i32.add
              i32.store offset=24
              local.get 7
              local.get 1
              local.get 3
              i32.add
              i32.store offset=20
              local.get 7
              local.get 2
              i32.store offset=16
              local.get 7
              local.get 1
              i32.store offset=12
              local.get 7
              local.get 16
              i32.store offset=8
              local.get 8
              i32.load offset=4
              local.set 1
              local.get 8
              i32.load offset=8
              local.set 19
              i32.const 0
              local.set 4
              block  ;; label = @6
                local.get 7
                i32.load offset=24
                local.tee 2
                local.get 7
                i32.load offset=16
                local.tee 6
                i32.sub
                local.tee 20
                i32.const 0
                i32.le_s
                br_if 0 (;@6;)
                local.get 19
                local.get 7
                i32.load offset=20
                local.get 7
                i32.load offset=12
                i32.sub
                local.tee 17
                i32.sub
                local.set 21
                local.get 17
                i32.const 7
                i32.and
                local.set 11
                i32.const 0
                local.get 17
                i32.const 7
                i32.add
                i32.const 3
                i32.shr_s
                i32.sub
                local.set 23
                local.get 7
                i32.load offset=28
                local.set 24
                local.get 7
                i32.load offset=8
                local.set 3
                block  ;; label = @7
                  local.get 17
                  i32.const 3
                  i32.shr_s
                  local.tee 13
                  i32.const 0
                  i32.gt_s
                  if  ;; label = @8
                    local.get 11
                    br_if 1 (;@7;)
                    local.get 13
                    i32.const 2147483632
                    i32.and
                    local.tee 5
                    i32.const 3
                    i32.shl
                    local.set 11
                    local.get 13
                    i32.const 16
                    i32.lt_u
                    local.set 19
                    loop  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            local.get 19
                            br_if 0 (;@12;)
                            local.get 1
                            local.get 3
                            local.get 13
                            i32.add
                            i32.lt_u
                            local.get 1
                            local.get 17
                            i32.add
                            local.get 3
                            i32.gt_u
                            i32.and
                            br_if 0 (;@12;)
                            local.get 3
                            local.get 5
                            i32.add
                            local.set 4
                            local.get 1
                            local.get 11
                            i32.add
                            local.set 6
                            i32.const 0
                            local.set 12
                            loop  ;; label = @13
                              local.get 3
                              local.get 12
                              i32.add
                              v128.const i32x4 0x02020202 0x02020202 0x02020202 0x02020202
                              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                              local.get 1
                              local.get 12
                              i32.const 3
                              i32.shl
                              i32.add
                              local.tee 2
                              v128.load align=1
                              local.tee 30
                              local.get 2
                              v128.load offset=16 align=1
                              local.tee 31
                              i8x16.shuffle 0 8 16 24 0 0 0 0 0 0 0 0 0 0 0 0
                              local.get 2
                              v128.load offset=32 align=1
                              local.tee 33
                              local.get 2
                              v128.load offset=48 align=1
                              local.tee 32
                              i8x16.shuffle 0 0 0 0 0 8 16 24 0 0 0 0 0 0 0 0
                              i8x16.shuffle 0 1 2 3 20 21 22 23 0 0 0 0 0 0 0 0
                              local.get 2
                              v128.load offset=64 align=1
                              local.tee 34
                              local.get 2
                              v128.load offset=80 align=1
                              local.tee 35
                              i8x16.shuffle 0 0 0 0 0 0 0 0 0 8 16 24 0 0 0 0
                              local.get 2
                              v128.load offset=96 align=1
                              local.tee 36
                              local.get 2
                              v128.load offset=112 align=1
                              local.tee 37
                              i8x16.shuffle 0 0 0 0 0 0 0 0 0 0 0 0 0 8 16 24
                              i8x16.shuffle 0 0 0 0 0 0 0 0 8 9 10 11 28 29 30 31
                              i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
                              v128.const i32x4 0x3f3f3f3f 0x3f3f3f3f 0x3f3f3f3f 0x3f3f3f3f
                              i8x16.gt_u
                              v128.bitselect
                              local.get 30
                              local.get 31
                              i8x16.shuffle 1 9 17 25 0 0 0 0 0 0 0 0 0 0 0 0
                              local.get 33
                              local.get 32
                              i8x16.shuffle 0 0 0 0 1 9 17 25 0 0 0 0 0 0 0 0
                              i8x16.shuffle 0 1 2 3 20 21 22 23 0 0 0 0 0 0 0 0
                              local.get 34
                              local.get 35
                              i8x16.shuffle 0 0 0 0 0 0 0 0 1 9 17 25 0 0 0 0
                              local.get 36
                              local.get 37
                              i8x16.shuffle 0 0 0 0 0 0 0 0 0 0 0 0 1 9 17 25
                              i8x16.shuffle 0 0 0 0 0 0 0 0 8 9 10 11 28 29 30 31
                              i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
                              v128.const i32x4 0x3f3f3f3f 0x3f3f3f3f 0x3f3f3f3f 0x3f3f3f3f
                              i8x16.gt_u
                              i8x16.sub
                              i32.const 2
                              i8x16.shl
                              v128.const i32x4 0x02020202 0x02020202 0x02020202 0x02020202
                              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                              local.get 30
                              local.get 31
                              i8x16.shuffle 2 10 18 26 0 0 0 0 0 0 0 0 0 0 0 0
                              local.get 33
                              local.get 32
                              i8x16.shuffle 0 0 0 0 2 10 18 26 0 0 0 0 0 0 0 0
                              i8x16.shuffle 0 1 2 3 20 21 22 23 0 0 0 0 0 0 0 0
                              local.get 34
                              local.get 35
                              i8x16.shuffle 0 0 0 0 0 0 0 0 2 10 18 26 0 0 0 0
                              local.get 36
                              local.get 37
                              i8x16.shuffle 0 0 0 0 0 0 0 0 0 0 0 0 2 10 18 26
                              i8x16.shuffle 0 0 0 0 0 0 0 0 8 9 10 11 28 29 30 31
                              i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
                              v128.const i32x4 0x3f3f3f3f 0x3f3f3f3f 0x3f3f3f3f 0x3f3f3f3f
                              i8x16.gt_u
                              v128.bitselect
                              v128.or
                              local.get 30
                              local.get 31
                              i8x16.shuffle 3 11 19 27 0 0 0 0 0 0 0 0 0 0 0 0
                              local.get 33
                              local.get 32
                              i8x16.shuffle 0 0 0 0 3 11 19 27 0 0 0 0 0 0 0 0
                              i8x16.shuffle 0 1 2 3 20 21 22 23 0 0 0 0 0 0 0 0
                              local.get 34
                              local.get 35
                              i8x16.shuffle 0 0 0 0 0 0 0 0 3 11 19 27 0 0 0 0
                              local.get 36
                              local.get 37
                              i8x16.shuffle 0 0 0 0 0 0 0 0 0 0 0 0 3 11 19 27
                              i8x16.shuffle 0 0 0 0 0 0 0 0 8 9 10 11 28 29 30 31
                              i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
                              v128.const i32x4 0x3f3f3f3f 0x3f3f3f3f 0x3f3f3f3f 0x3f3f3f3f
                              i8x16.gt_u
                              i8x16.sub
                              i32.const 2
                              i8x16.shl
                              v128.const i32x4 0x02020202 0x02020202 0x02020202 0x02020202
                              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                              local.get 30
                              local.get 31
                              i8x16.shuffle 4 12 20 28 0 0 0 0 0 0 0 0 0 0 0 0
                              local.get 33
                              local.get 32
                              i8x16.shuffle 0 0 0 0 4 12 20 28 0 0 0 0 0 0 0 0
                              i8x16.shuffle 0 1 2 3 20 21 22 23 0 0 0 0 0 0 0 0
                              local.get 34
                              local.get 35
                              i8x16.shuffle 0 0 0 0 0 0 0 0 4 12 20 28 0 0 0 0
                              local.get 36
                              local.get 37
                              i8x16.shuffle 0 0 0 0 0 0 0 0 0 0 0 0 4 12 20 28
                              i8x16.shuffle 0 0 0 0 0 0 0 0 8 9 10 11 28 29 30 31
                              i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
                              v128.const i32x4 0x3f3f3f3f 0x3f3f3f3f 0x3f3f3f3f 0x3f3f3f3f
                              i8x16.gt_u
                              v128.bitselect
                              v128.or
                              local.get 30
                              local.get 31
                              i8x16.shuffle 5 13 21 29 0 0 0 0 0 0 0 0 0 0 0 0
                              local.get 33
                              local.get 32
                              i8x16.shuffle 0 0 0 0 5 13 21 29 0 0 0 0 0 0 0 0
                              i8x16.shuffle 0 1 2 3 20 21 22 23 0 0 0 0 0 0 0 0
                              local.get 34
                              local.get 35
                              i8x16.shuffle 0 0 0 0 0 0 0 0 5 13 21 29 0 0 0 0
                              local.get 36
                              local.get 37
                              i8x16.shuffle 0 0 0 0 0 0 0 0 0 0 0 0 5 13 21 29
                              i8x16.shuffle 0 0 0 0 0 0 0 0 8 9 10 11 28 29 30 31
                              i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
                              v128.const i32x4 0x3f3f3f3f 0x3f3f3f3f 0x3f3f3f3f 0x3f3f3f3f
                              i8x16.gt_u
                              i8x16.sub
                              i32.const 2
                              i8x16.shl
                              v128.const i32x4 0x02020202 0x02020202 0x02020202 0x02020202
                              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                              local.get 30
                              local.get 31
                              i8x16.shuffle 6 14 22 30 0 0 0 0 0 0 0 0 0 0 0 0
                              local.get 33
                              local.get 32
                              i8x16.shuffle 0 0 0 0 6 14 22 30 0 0 0 0 0 0 0 0
                              i8x16.shuffle 0 1 2 3 20 21 22 23 0 0 0 0 0 0 0 0
                              local.get 34
                              local.get 35
                              i8x16.shuffle 0 0 0 0 0 0 0 0 6 14 22 30 0 0 0 0
                              local.get 36
                              local.get 37
                              i8x16.shuffle 0 0 0 0 0 0 0 0 0 0 0 0 6 14 22 30
                              i8x16.shuffle 0 0 0 0 0 0 0 0 8 9 10 11 28 29 30 31
                              i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
                              v128.const i32x4 0x3f3f3f3f 0x3f3f3f3f 0x3f3f3f3f 0x3f3f3f3f
                              i8x16.gt_u
                              v128.bitselect
                              v128.or
                              local.get 30
                              local.get 31
                              i8x16.shuffle 7 15 23 31 0 0 0 0 0 0 0 0 0 0 0 0
                              local.get 33
                              local.get 32
                              i8x16.shuffle 0 0 0 0 7 15 23 31 0 0 0 0 0 0 0 0
                              i8x16.shuffle 0 1 2 3 20 21 22 23 0 0 0 0 0 0 0 0
                              local.get 34
                              local.get 35
                              i8x16.shuffle 0 0 0 0 0 0 0 0 7 15 23 31 0 0 0 0
                              local.get 36
                              local.get 37
                              i8x16.shuffle 0 0 0 0 0 0 0 0 0 0 0 0 7 15 23 31
                              i8x16.shuffle 0 0 0 0 0 0 0 0 8 9 10 11 28 29 30 31
                              i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
                              v128.const i32x4 0x3f3f3f3f 0x3f3f3f3f 0x3f3f3f3f 0x3f3f3f3f
                              i8x16.gt_u
                              i8x16.sub
                              v128.store align=1
                              local.get 12
                              i32.const 16
                              i32.add
                              local.tee 12
                              local.get 5
                              i32.ne
                              br_if 0 (;@13;)
                            end
                            local.get 5
                            local.tee 2
                            local.get 13
                            i32.eq
                            br_if 2 (;@10;)
                            br 1 (;@11;)
                          end
                          i32.const 0
                          local.set 2
                          local.get 1
                          local.set 6
                          local.get 3
                          local.set 4
                        end
                        loop  ;; label = @11
                          local.get 4
                          i32.const 2
                          i32.const 0
                          local.get 6
                          v128.load64_zero align=1
                          v128.const i32x4 0x3f3f3f3f 0x3f3f3f3f 0x3f3f3f3f 0x3f3f3f3f
                          i8x16.gt_u
                          local.tee 30
                          i16x8.extract_lane_u 0
                          i32.const 1
                          i32.and
                          select
                          local.get 30
                          i16x8.extend_low_i8x16_s
                          local.tee 30
                          i16x8.extract_lane_u 1
                          i32.const 1
                          i32.and
                          i32.or
                          i32.const 2
                          i32.shl
                          i32.const 2
                          i32.const 0
                          local.get 30
                          i16x8.extract_lane_u 2
                          i32.const 1
                          i32.and
                          select
                          i32.or
                          local.get 30
                          i16x8.extract_lane_u 3
                          i32.const 1
                          i32.and
                          i32.or
                          i32.const 2
                          i32.shl
                          i32.const 2
                          i32.const 0
                          local.get 30
                          i16x8.extract_lane_u 4
                          i32.const 1
                          i32.and
                          select
                          i32.or
                          local.get 30
                          i16x8.extract_lane_u 5
                          i32.const 1
                          i32.and
                          i32.or
                          i32.const 2
                          i32.shl
                          i32.const 2
                          i32.const 0
                          local.get 30
                          i16x8.extract_lane_u 6
                          i32.const 1
                          i32.and
                          select
                          i32.or
                          local.get 30
                          i16x8.extract_lane_u 7
                          i32.const 1
                          i32.and
                          i32.or
                          i32.store8
                          local.get 6
                          i32.const 8
                          i32.add
                          local.set 6
                          local.get 4
                          i32.const 1
                          i32.add
                          local.set 4
                          local.get 2
                          i32.const 1
                          i32.add
                          local.tee 2
                          local.get 13
                          i32.ne
                          br_if 0 (;@11;)
                        end
                      end
                      local.get 6
                      local.get 21
                      i32.add
                      local.set 1
                      local.get 4
                      local.get 23
                      i32.add
                      local.get 24
                      i32.add
                      local.set 3
                      local.get 15
                      i32.const 1
                      i32.add
                      local.tee 15
                      local.get 20
                      i32.ne
                      br_if 0 (;@9;)
                    end
                    br 2 (;@6;)
                  end
                  local.get 11
                  i32.eqz
                  br_if 1 (;@6;)
                  local.get 11
                  i32.const 1
                  i32.eq
                  local.set 2
                  local.get 11
                  i32.const 2
                  i32.eq
                  local.set 6
                  local.get 11
                  i32.const 3
                  i32.eq
                  local.set 5
                  local.get 11
                  i32.const 4
                  i32.eq
                  local.set 12
                  local.get 11
                  i32.const 5
                  i32.eq
                  local.set 13
                  local.get 11
                  i32.const 6
                  i32.eq
                  local.set 17
                  loop  ;; label = @8
                    local.get 3
                    block (result i32)  ;; label = @9
                      i32.const 128
                      i32.const 0
                      local.get 1
                      i32.load8_u
                      i32.const 63
                      i32.gt_u
                      select
                      local.tee 15
                      local.get 2
                      br_if 0 (;@9;)
                      drop
                      i32.const 64
                      i32.const 0
                      local.get 1
                      i32.load8_u offset=1
                      i32.const 63
                      i32.gt_u
                      select
                      local.get 15
                      i32.or
                      local.tee 15
                      local.get 6
                      br_if 0 (;@9;)
                      drop
                      i32.const 32
                      i32.const 0
                      local.get 1
                      i32.load8_u offset=2
                      i32.const 63
                      i32.gt_u
                      select
                      local.get 15
                      i32.or
                      local.tee 15
                      local.get 5
                      br_if 0 (;@9;)
                      drop
                      i32.const 16
                      i32.const 0
                      local.get 1
                      i32.load8_u offset=3
                      i32.const 63
                      i32.gt_u
                      select
                      local.get 15
                      i32.or
                      local.tee 15
                      local.get 12
                      br_if 0 (;@9;)
                      drop
                      i32.const 8
                      i32.const 0
                      local.get 1
                      i32.load8_u offset=4
                      i32.const 63
                      i32.gt_u
                      select
                      local.get 15
                      i32.or
                      local.tee 15
                      local.get 13
                      br_if 0 (;@9;)
                      drop
                      i32.const 4
                      i32.const 0
                      local.get 1
                      i32.load8_u offset=5
                      i32.const 63
                      i32.gt_u
                      select
                      local.get 15
                      i32.or
                      local.tee 15
                      local.get 17
                      br_if 0 (;@9;)
                      drop
                      i32.const 2
                      i32.const 0
                      local.get 1
                      i32.load8_u offset=6
                      i32.const 63
                      i32.gt_u
                      select
                      local.get 15
                      i32.or
                    end
                    i32.store8
                    local.get 1
                    local.get 11
                    i32.add
                    local.get 21
                    i32.add
                    local.set 1
                    local.get 3
                    local.get 23
                    i32.add
                    local.get 24
                    i32.add
                    i32.const 1
                    i32.add
                    local.set 3
                    local.get 4
                    i32.const 1
                    i32.add
                    local.tee 4
                    local.get 20
                    i32.ne
                    br_if 0 (;@8;)
                  end
                  br 1 (;@6;)
                end
                local.get 1
                local.get 19
                local.get 2
                local.get 6
                i32.const -1
                i32.xor
                i32.add
                i32.mul
                i32.add
                local.get 17
                i32.const -8
                i32.and
                i32.add
                local.set 21
                local.get 13
                i32.const 2147483632
                i32.and
                local.tee 17
                i32.const 3
                i32.shl
                local.set 25
                local.get 13
                i32.const 16
                i32.lt_u
                local.set 26
                local.get 11
                i32.const 4
                i32.eq
                local.set 27
                local.get 11
                i32.const 5
                i32.eq
                local.set 28
                local.get 11
                i32.const 6
                i32.eq
                local.set 29
                local.get 1
                local.set 5
                loop  ;; label = @7
                  block  ;; label = @8
                    block (result i32)  ;; label = @9
                      block  ;; label = @10
                        local.get 26
                        br_if 0 (;@10;)
                        local.get 3
                        local.get 21
                        i32.lt_u
                        local.get 1
                        local.get 3
                        local.get 13
                        i32.add
                        i32.lt_u
                        i32.and
                        br_if 0 (;@10;)
                        local.get 19
                        i32.const 0
                        i32.lt_s
                        br_if 0 (;@10;)
                        local.get 3
                        local.get 17
                        i32.add
                        local.set 2
                        local.get 5
                        local.get 25
                        i32.add
                        local.set 6
                        i32.const 0
                        local.set 12
                        loop  ;; label = @11
                          local.get 3
                          local.get 12
                          i32.add
                          v128.const i32x4 0x02020202 0x02020202 0x02020202 0x02020202
                          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                          local.get 5
                          local.get 12
                          i32.const 3
                          i32.shl
                          i32.add
                          local.tee 4
                          v128.load align=1
                          local.tee 30
                          local.get 4
                          v128.load offset=16 align=1
                          local.tee 31
                          i8x16.shuffle 0 8 16 24 0 0 0 0 0 0 0 0 0 0 0 0
                          local.get 4
                          v128.load offset=32 align=1
                          local.tee 33
                          local.get 4
                          v128.load offset=48 align=1
                          local.tee 32
                          i8x16.shuffle 0 0 0 0 0 8 16 24 0 0 0 0 0 0 0 0
                          i8x16.shuffle 0 1 2 3 20 21 22 23 0 0 0 0 0 0 0 0
                          local.get 4
                          v128.load offset=64 align=1
                          local.tee 34
                          local.get 4
                          v128.load offset=80 align=1
                          local.tee 35
                          i8x16.shuffle 0 0 0 0 0 0 0 0 0 8 16 24 0 0 0 0
                          local.get 4
                          v128.load offset=96 align=1
                          local.tee 36
                          local.get 4
                          v128.load offset=112 align=1
                          local.tee 37
                          i8x16.shuffle 0 0 0 0 0 0 0 0 0 0 0 0 0 8 16 24
                          i8x16.shuffle 0 0 0 0 0 0 0 0 8 9 10 11 28 29 30 31
                          i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
                          v128.const i32x4 0x3f3f3f3f 0x3f3f3f3f 0x3f3f3f3f 0x3f3f3f3f
                          i8x16.gt_u
                          v128.bitselect
                          local.get 30
                          local.get 31
                          i8x16.shuffle 1 9 17 25 0 0 0 0 0 0 0 0 0 0 0 0
                          local.get 33
                          local.get 32
                          i8x16.shuffle 0 0 0 0 1 9 17 25 0 0 0 0 0 0 0 0
                          i8x16.shuffle 0 1 2 3 20 21 22 23 0 0 0 0 0 0 0 0
                          local.get 34
                          local.get 35
                          i8x16.shuffle 0 0 0 0 0 0 0 0 1 9 17 25 0 0 0 0
                          local.get 36
                          local.get 37
                          i8x16.shuffle 0 0 0 0 0 0 0 0 0 0 0 0 1 9 17 25
                          i8x16.shuffle 0 0 0 0 0 0 0 0 8 9 10 11 28 29 30 31
                          i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
                          v128.const i32x4 0x3f3f3f3f 0x3f3f3f3f 0x3f3f3f3f 0x3f3f3f3f
                          i8x16.gt_u
                          i8x16.sub
                          i32.const 2
                          i8x16.shl
                          v128.const i32x4 0x02020202 0x02020202 0x02020202 0x02020202
                          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                          local.get 30
                          local.get 31
                          i8x16.shuffle 2 10 18 26 0 0 0 0 0 0 0 0 0 0 0 0
                          local.get 33
                          local.get 32
                          i8x16.shuffle 0 0 0 0 2 10 18 26 0 0 0 0 0 0 0 0
                          i8x16.shuffle 0 1 2 3 20 21 22 23 0 0 0 0 0 0 0 0
                          local.get 34
                          local.get 35
                          i8x16.shuffle 0 0 0 0 0 0 0 0 2 10 18 26 0 0 0 0
                          local.get 36
                          local.get 37
                          i8x16.shuffle 0 0 0 0 0 0 0 0 0 0 0 0 2 10 18 26
                          i8x16.shuffle 0 0 0 0 0 0 0 0 8 9 10 11 28 29 30 31
                          i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
                          v128.const i32x4 0x3f3f3f3f 0x3f3f3f3f 0x3f3f3f3f 0x3f3f3f3f
                          i8x16.gt_u
                          v128.bitselect
                          v128.or
                          local.get 30
                          local.get 31
                          i8x16.shuffle 3 11 19 27 0 0 0 0 0 0 0 0 0 0 0 0
                          local.get 33
                          local.get 32
                          i8x16.shuffle 0 0 0 0 3 11 19 27 0 0 0 0 0 0 0 0
                          i8x16.shuffle 0 1 2 3 20 21 22 23 0 0 0 0 0 0 0 0
                          local.get 34
                          local.get 35
                          i8x16.shuffle 0 0 0 0 0 0 0 0 3 11 19 27 0 0 0 0
                          local.get 36
                          local.get 37
                          i8x16.shuffle 0 0 0 0 0 0 0 0 0 0 0 0 3 11 19 27
                          i8x16.shuffle 0 0 0 0 0 0 0 0 8 9 10 11 28 29 30 31
                          i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
                          v128.const i32x4 0x3f3f3f3f 0x3f3f3f3f 0x3f3f3f3f 0x3f3f3f3f
                          i8x16.gt_u
                          i8x16.sub
                          i32.const 2
                          i8x16.shl
                          v128.const i32x4 0x02020202 0x02020202 0x02020202 0x02020202
                          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                          local.get 30
                          local.get 31
                          i8x16.shuffle 4 12 20 28 0 0 0 0 0 0 0 0 0 0 0 0
                          local.get 33
                          local.get 32
                          i8x16.shuffle 0 0 0 0 4 12 20 28 0 0 0 0 0 0 0 0
                          i8x16.shuffle 0 1 2 3 20 21 22 23 0 0 0 0 0 0 0 0
                          local.get 34
                          local.get 35
                          i8x16.shuffle 0 0 0 0 0 0 0 0 4 12 20 28 0 0 0 0
                          local.get 36
                          local.get 37
                          i8x16.shuffle 0 0 0 0 0 0 0 0 0 0 0 0 4 12 20 28
                          i8x16.shuffle 0 0 0 0 0 0 0 0 8 9 10 11 28 29 30 31
                          i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
                          v128.const i32x4 0x3f3f3f3f 0x3f3f3f3f 0x3f3f3f3f 0x3f3f3f3f
                          i8x16.gt_u
                          v128.bitselect
                          v128.or
                          local.get 30
                          local.get 31
                          i8x16.shuffle 5 13 21 29 0 0 0 0 0 0 0 0 0 0 0 0
                          local.get 33
                          local.get 32
                          i8x16.shuffle 0 0 0 0 5 13 21 29 0 0 0 0 0 0 0 0
                          i8x16.shuffle 0 1 2 3 20 21 22 23 0 0 0 0 0 0 0 0
                          local.get 34
                          local.get 35
                          i8x16.shuffle 0 0 0 0 0 0 0 0 5 13 21 29 0 0 0 0
                          local.get 36
                          local.get 37
                          i8x16.shuffle 0 0 0 0 0 0 0 0 0 0 0 0 5 13 21 29
                          i8x16.shuffle 0 0 0 0 0 0 0 0 8 9 10 11 28 29 30 31
                          i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
                          v128.const i32x4 0x3f3f3f3f 0x3f3f3f3f 0x3f3f3f3f 0x3f3f3f3f
                          i8x16.gt_u
                          i8x16.sub
                          i32.const 2
                          i8x16.shl
                          v128.const i32x4 0x02020202 0x02020202 0x02020202 0x02020202
                          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                          local.get 30
                          local.get 31
                          i8x16.shuffle 6 14 22 30 0 0 0 0 0 0 0 0 0 0 0 0
                          local.get 33
                          local.get 32
                          i8x16.shuffle 0 0 0 0 6 14 22 30 0 0 0 0 0 0 0 0
                          i8x16.shuffle 0 1 2 3 20 21 22 23 0 0 0 0 0 0 0 0
                          local.get 34
                          local.get 35
                          i8x16.shuffle 0 0 0 0 0 0 0 0 6 14 22 30 0 0 0 0
                          local.get 36
                          local.get 37
                          i8x16.shuffle 0 0 0 0 0 0 0 0 0 0 0 0 6 14 22 30
                          i8x16.shuffle 0 0 0 0 0 0 0 0 8 9 10 11 28 29 30 31
                          i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
                          v128.const i32x4 0x3f3f3f3f 0x3f3f3f3f 0x3f3f3f3f 0x3f3f3f3f
                          i8x16.gt_u
                          v128.bitselect
                          v128.or
                          local.get 30
                          local.get 31
                          i8x16.shuffle 7 15 23 31 0 0 0 0 0 0 0 0 0 0 0 0
                          local.get 33
                          local.get 32
                          i8x16.shuffle 0 0 0 0 7 15 23 31 0 0 0 0 0 0 0 0
                          i8x16.shuffle 0 1 2 3 20 21 22 23 0 0 0 0 0 0 0 0
                          local.get 34
                          local.get 35
                          i8x16.shuffle 0 0 0 0 0 0 0 0 7 15 23 31 0 0 0 0
                          local.get 36
                          local.get 37
                          i8x16.shuffle 0 0 0 0 0 0 0 0 0 0 0 0 7 15 23 31
                          i8x16.shuffle 0 0 0 0 0 0 0 0 8 9 10 11 28 29 30 31
                          i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
                          v128.const i32x4 0x3f3f3f3f 0x3f3f3f3f 0x3f3f3f3f 0x3f3f3f3f
                          i8x16.gt_u
                          i8x16.sub
                          v128.store align=1
                          local.get 12
                          i32.const 16
                          i32.add
                          local.tee 12
                          local.get 17
                          i32.ne
                          br_if 0 (;@11;)
                        end
                        local.get 17
                        local.get 13
                        local.get 17
                        i32.ne
                        br_if 1 (;@9;)
                        drop
                        local.get 2
                        i32.const 1
                        i32.sub
                        local.set 4
                        br 2 (;@8;)
                      end
                      local.get 5
                      local.set 6
                      local.get 3
                      local.set 2
                      i32.const 0
                    end
                    local.set 12
                    loop  ;; label = @9
                      local.get 2
                      local.tee 4
                      i32.const 2
                      i32.const 0
                      local.get 6
                      v128.load64_zero align=1
                      v128.const i32x4 0x3f3f3f3f 0x3f3f3f3f 0x3f3f3f3f 0x3f3f3f3f
                      i8x16.gt_u
                      local.tee 30
                      i16x8.extract_lane_u 0
                      i32.const 1
                      i32.and
                      select
                      local.get 30
                      i16x8.extend_low_i8x16_s
                      local.tee 30
                      i16x8.extract_lane_u 1
                      i32.const 1
                      i32.and
                      i32.or
                      i32.const 2
                      i32.shl
                      i32.const 2
                      i32.const 0
                      local.get 30
                      i16x8.extract_lane_u 2
                      i32.const 1
                      i32.and
                      select
                      i32.or
                      local.get 30
                      i16x8.extract_lane_u 3
                      i32.const 1
                      i32.and
                      i32.or
                      i32.const 2
                      i32.shl
                      i32.const 2
                      i32.const 0
                      local.get 30
                      i16x8.extract_lane_u 4
                      i32.const 1
                      i32.and
                      select
                      i32.or
                      local.get 30
                      i16x8.extract_lane_u 5
                      i32.const 1
                      i32.and
                      i32.or
                      i32.const 2
                      i32.shl
                      i32.const 2
                      i32.const 0
                      local.get 30
                      i16x8.extract_lane_u 6
                      i32.const 1
                      i32.and
                      select
                      i32.or
                      local.get 30
                      i16x8.extract_lane_u 7
                      i32.const 1
                      i32.and
                      i32.or
                      i32.store8
                      local.get 6
                      i32.const 8
                      i32.add
                      local.set 6
                      local.get 2
                      i32.const 1
                      i32.add
                      local.set 2
                      local.get 12
                      i32.const 1
                      i32.add
                      local.tee 12
                      local.get 13
                      i32.ne
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 2
                  block (result i32)  ;; label = @8
                    i32.const 128
                    i32.const 0
                    local.get 6
                    i32.load8_u
                    i32.const 63
                    i32.gt_u
                    select
                    local.tee 2
                    local.get 11
                    i32.const 1
                    i32.eq
                    br_if 0 (;@8;)
                    drop
                    i32.const 64
                    i32.const 0
                    local.get 6
                    i32.load8_u offset=1
                    i32.const 63
                    i32.gt_u
                    select
                    local.get 2
                    i32.or
                    local.tee 2
                    local.get 11
                    i32.const 2
                    i32.eq
                    br_if 0 (;@8;)
                    drop
                    i32.const 32
                    i32.const 0
                    local.get 6
                    i32.load8_u offset=2
                    i32.const 63
                    i32.gt_u
                    select
                    local.get 2
                    i32.or
                    local.tee 2
                    local.get 11
                    i32.const 3
                    i32.eq
                    br_if 0 (;@8;)
                    drop
                    i32.const 16
                    i32.const 0
                    local.get 6
                    i32.load8_u offset=3
                    i32.const 63
                    i32.gt_u
                    select
                    local.get 2
                    i32.or
                    local.tee 2
                    local.get 27
                    br_if 0 (;@8;)
                    drop
                    i32.const 8
                    i32.const 0
                    local.get 6
                    i32.load8_u offset=4
                    i32.const 63
                    i32.gt_u
                    select
                    local.get 2
                    i32.or
                    local.tee 2
                    local.get 28
                    br_if 0 (;@8;)
                    drop
                    i32.const 4
                    i32.const 0
                    local.get 6
                    i32.load8_u offset=5
                    i32.const 63
                    i32.gt_u
                    select
                    local.get 2
                    i32.or
                    local.tee 2
                    local.get 29
                    br_if 0 (;@8;)
                    drop
                    i32.const 2
                    i32.const 0
                    local.get 6
                    i32.load8_u offset=6
                    i32.const 63
                    i32.gt_u
                    select
                    local.get 2
                    i32.or
                  end
                  i32.store8
                  local.get 5
                  local.get 19
                  i32.add
                  local.set 5
                  local.get 4
                  local.get 23
                  i32.add
                  local.get 24
                  i32.add
                  i32.const 2
                  i32.add
                  local.set 3
                  local.get 15
                  i32.const 1
                  i32.add
                  local.tee 15
                  local.get 20
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
            end
            local.get 18
            call $fn_542
            drop
            i32.const 1
            local.set 4
          end
          local.get 8
          call $fn_246
          local.get 9
          call $fn_246
          local.get 4
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 10
        i32.load8_u offset=28
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=84
        i32.eqz
        br_if 0 (;@2;)
        local.get 10
        call $fn_732
        local.set 6
        local.get 10
        i32.load16_u offset=2
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        loop  ;; label = @3
          local.get 1
          local.set 2
          block  ;; label = @4
            local.get 10
            i32.load16_u
            local.tee 3
            i32.eqz
            br_if 0 (;@4;)
            i32.const 0
            local.set 4
            local.get 3
            local.tee 1
            i32.const 3
            i32.and
            local.tee 5
            if  ;; label = @5
              loop  ;; label = @6
                local.get 16
                local.get 1
                i32.const 1
                i32.sub
                local.tee 1
                i32.add
                local.tee 8
                local.get 0
                i32.load offset=84
                local.get 8
                i32.load8_u
                i32.add
                i32.load8_u
                i32.store8
                local.get 4
                i32.const 1
                i32.add
                local.tee 4
                local.get 5
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 3
            i32.const 4
            i32.lt_u
            br_if 0 (;@4;)
            local.get 16
            i32.const 2
            i32.sub
            local.set 3
            local.get 16
            i32.const 1
            i32.sub
            local.set 4
            loop  ;; label = @5
              local.get 1
              local.get 4
              i32.add
              local.tee 5
              local.get 0
              i32.load offset=84
              local.get 5
              i32.load8_u
              i32.add
              i32.load8_u
              i32.store8
              local.get 1
              local.get 3
              i32.add
              local.tee 5
              local.get 0
              i32.load offset=84
              local.get 5
              i32.load8_u
              i32.add
              i32.load8_u
              i32.store8
              local.get 16
              local.get 1
              i32.const 3
              i32.sub
              local.tee 5
              i32.add
              local.tee 8
              local.get 0
              i32.load offset=84
              local.get 8
              i32.load8_u
              i32.add
              i32.load8_u
              i32.store8
              local.get 16
              local.get 1
              i32.const 4
              i32.sub
              local.tee 1
              i32.add
              local.tee 8
              local.get 0
              i32.load offset=84
              local.get 8
              i32.load8_u
              i32.add
              i32.load8_u
              i32.store8
              local.get 5
              i32.const 1
              i32.gt_u
              br_if 0 (;@5;)
            end
          end
          local.get 2
          i32.const 1
          i32.sub
          local.set 1
          local.get 6
          local.get 16
          i32.add
          local.set 16
          local.get 2
          i32.const 1
          i32.gt_u
          br_if 0 (;@3;)
        end
      end
      local.get 7
      i32.const 2848
      i32.add
      global.set 0
    end
    local.get 22
    i32.const 1
    i32.atomic.rmw.add
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 22
      i32.const 1
      call $fn_255
    end
    local.get 14
    i32.const 2800
    i32.add
    global.set 0)
  ;; Function 10151
  ;; Initial table slot: 2075
  (func $fn_10151 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128 f32 f32 f32 f32 i64 i64 i64)
    global.get 0
    i32.const 128
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      i32.const 1853540
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1853540
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 12
      call $allocate_or_abort_207
      local.tee 4
      i32.const 0
      i32.store offset=8
      local.get 4
      i32.const 0
      i32.store8 offset=4
      local.get 4
      i32.const 1
      i32.store
      i32.const 1853536
      local.get 4
      i32.store
      i32.const 1853540
      i32.const 257
      i32.store16 align=1
    end
    i32.const 1853536
    i32.load
    local.tee 13
    i32.const 1
    i32.atomic.rmw.sub
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 13
      call $fn_253
    end
    local.get 2
    i32.load8_u offset=28
    local.set 4
    local.get 0
    i64.const 0
    i64.store offset=16 align=4
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=4
    local.get 0
    i32.const 0
    i32.store8 offset=44
    local.get 0
    i32.const 0
    i32.store8 offset=32
    local.get 0
    i32.const 0
    i32.store offset=26 align=2
    local.get 0
    local.get 4
    i32.store8 offset=24
    block  ;; label = @1
      local.get 1
      call $fn_1771
      br_if 0 (;@1;)
      i32.const 1
      local.set 4
      block  ;; label = @2
        local.get 1
        i32.load offset=96
        local.tee 5
        i32.load8_u offset=8
        i32.const 1
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=112
        local.get 3
        i32.const 316424
        i64.load
        i64.store offset=104
        block  ;; label = @3
          local.get 5
          local.get 2
          i32.load offset=32
          i32.const 2
          i32.shr_u
          i32.const 65535
          i32.and
          i32.const 0
          local.get 3
          i32.const 104
          i32.add
          call $fn_2616
          if  ;; label = @4
            local.get 0
            i32.const 2
            i32.store16 offset=26
            local.get 1
            i32.load8_u offset=186
            br_if 1 (;@3;)
            local.get 2
            i32.load offset=32
            i32.const 2
            i32.shr_u
            i32.const 65535
            i32.and
            local.set 6
            local.get 3
            i32.const 112
            i32.add
            local.set 7
            global.get 0
            i32.const 32
            i32.sub
            local.tee 5
            global.set 0
            block  ;; label = @5
              local.get 1
              i32.load offset=96
              local.get 6
              local.get 5
              call $fn_5707
              if  ;; label = @6
                i32.const 1
                local.set 17
                local.get 1
                i32.load8_u offset=187
                i32.const 1
                i32.eq
                if  ;; label = @7
                  local.get 5
                  local.get 1
                  i32.const 156
                  i32.add
                  local.tee 4
                  call $fn_1050
                  local.get 5
                  i32.const 8
                  i32.add
                  local.get 4
                  call $fn_1050
                  local.get 5
                  i32.const 16
                  i32.add
                  local.get 4
                  call $fn_1050
                  local.get 5
                  i32.const 24
                  i32.add
                  local.get 4
                  call $fn_1050
                end
                local.get 7
                local.get 5
                i64.load offset=24 align=4
                local.tee 29
                i32.wrap_i64
                local.tee 4
                local.get 5
                i64.load offset=16 align=4
                local.tee 30
                i32.wrap_i64
                local.tee 6
                local.get 5
                i64.load offset=8 align=4
                local.tee 31
                i32.wrap_i64
                local.tee 9
                local.get 5
                i32.load
                local.tee 10
                local.get 9
                local.get 10
                i32.lt_s
                local.tee 14
                select
                local.tee 7
                local.get 6
                local.get 7
                i32.lt_s
                select
                local.tee 7
                local.get 4
                local.get 7
                i32.lt_s
                select
                i32x4.splat
                local.get 5
                i32.load offset=4
                local.tee 11
                local.get 31
                i64.const 32
                i64.shr_u
                i32.wrap_i64
                local.tee 12
                local.get 11
                local.get 12
                i32.gt_s
                local.tee 15
                select
                local.tee 8
                local.get 30
                i64.const 32
                i64.shr_u
                i32.wrap_i64
                local.tee 7
                local.get 7
                local.get 8
                i32.lt_s
                select
                local.tee 16
                local.get 29
                i64.const 32
                i64.shr_u
                i32.wrap_i64
                local.tee 8
                local.get 8
                local.get 16
                i32.lt_s
                select
                i32x4.replace_lane 1
                local.get 10
                local.get 9
                local.get 14
                select
                local.tee 9
                local.get 6
                local.get 6
                local.get 9
                i32.lt_s
                select
                local.tee 6
                local.get 4
                local.get 4
                local.get 6
                i32.lt_s
                select
                i32x4.replace_lane 2
                local.get 8
                local.get 7
                local.get 12
                local.get 11
                local.get 15
                select
                local.tee 4
                local.get 4
                local.get 7
                i32.gt_s
                select
                local.tee 4
                local.get 4
                local.get 8
                i32.gt_s
                select
                i32x4.replace_lane 3
                f32x4.convert_i32x4_s
                v128.const i32x4 0x3c800000 0xbc800000 0x3c800000 0xbc800000
                f32x4.mul
                v128.store align=4
                br 1 (;@5;)
              end
              local.get 1
              i32.load offset=96
              local.set 8
              global.get 0
              i32.const 96
              i32.sub
              local.tee 4
              global.set 0
              local.get 4
              i64.const 69784829952
              i64.store offset=64
              local.get 4
              v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
              v128.store offset=48
              local.get 4
              v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
              v128.store offset=32
              local.get 7
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store align=4
              local.get 4
              i32.const 0
              i32.store offset=28
              local.get 4
              i64.const 0
              i64.store offset=20 align=4
              local.get 4
              i32.const 316048
              i64.load
              i64.store offset=88
              block  ;; label = @6
                local.get 8
                local.get 6
                i32.const 0
                local.get 4
                i32.const 88
                i32.add
                call $fn_2616
                i32.eqz
                br_if 0 (;@6;)
                local.get 4
                local.get 4
                i64.load offset=88
                local.tee 29
                i64.store offset=80
                local.get 4
                local.get 29
                i64.store offset=8
                local.get 4
                i32.const 32
                i32.add
                local.get 7
                local.get 8
                local.get 4
                i32.const 8
                i32.add
                local.get 4
                i32.const 20
                i32.add
                call $fn_1130
                local.set 11
                local.get 4
                i32.load offset=28
                local.set 8
                local.get 4
                i32.const 0
                i32.store offset=28
                local.get 8
                i32.eqz
                br_if 0 (;@6;)
                block  ;; label = @7
                  local.get 8
                  i32.const 4
                  i32.sub
                  local.tee 14
                  i32.load
                  local.tee 6
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 8
                  local.get 6
                  i32.const 12
                  i32.mul
                  local.tee 9
                  i32.add
                  local.set 6
                  local.get 9
                  i32.const 12
                  i32.sub
                  local.tee 9
                  i32.const 12
                  i32.div_u
                  local.set 10
                  local.get 9
                  i32.const 36
                  i32.ge_u
                  if  ;; label = @8
                    local.get 6
                    i32.const 48
                    i32.sub
                    local.set 15
                    local.get 6
                    i32.const 36
                    i32.sub
                    local.set 16
                    local.get 6
                    i32.const 24
                    i32.sub
                    local.set 18
                    local.get 6
                    i32.const 12
                    i32.sub
                    local.set 19
                    local.get 6
                    local.get 10
                    i32.const 1
                    i32.add
                    local.tee 20
                    i32.const 1073741820
                    i32.and
                    local.tee 12
                    i32.const -12
                    i32.mul
                    i32.add
                    local.set 6
                    i32.const 0
                    local.set 9
                    loop  ;; label = @9
                      local.get 15
                      local.get 9
                      i32.const -12
                      i32.mul
                      local.tee 10
                      i32.add
                      local.tee 21
                      local.get 10
                      local.get 16
                      i32.add
                      local.tee 22
                      local.get 10
                      local.get 18
                      i32.add
                      local.tee 23
                      local.get 10
                      local.get 19
                      i32.add
                      local.tee 10
                      v128.load32_zero
                      v128.load32_lane 1
                      v128.load32_lane 2
                      v128.load32_lane 3
                      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                      i32x4.ne
                      local.tee 24
                      i32x4.extract_lane 0
                      i32.const 1
                      i32.and
                      if  ;; label = @10
                        local.get 10
                        i32.const 0
                        i32.store
                      end
                      local.get 24
                      i32x4.extract_lane 1
                      i32.const 1
                      i32.and
                      if  ;; label = @10
                        local.get 23
                        i32.const 0
                        i32.store
                      end
                      local.get 24
                      i32x4.extract_lane 2
                      i32.const 1
                      i32.and
                      if  ;; label = @10
                        local.get 22
                        i32.const 0
                        i32.store
                      end
                      local.get 24
                      i32x4.extract_lane 3
                      i32.const 1
                      i32.and
                      if  ;; label = @10
                        local.get 21
                        i32.const 0
                        i32.store
                      end
                      local.get 9
                      i32.const 4
                      i32.add
                      local.tee 9
                      local.get 12
                      i32.ne
                      br_if 0 (;@9;)
                    end
                    local.get 12
                    local.get 20
                    i32.eq
                    br_if 1 (;@7;)
                  end
                  loop  ;; label = @8
                    local.get 6
                    i32.const 12
                    i32.sub
                    local.tee 6
                    i32.load
                    if  ;; label = @9
                      local.get 6
                      i32.const 0
                      i32.store
                    end
                    local.get 6
                    local.get 8
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                local.get 14
                call $free
              end
              local.get 4
              i32.const 96
              i32.add
              global.set 0
              local.get 11
              i32.eqz
              br_if 0 (;@5;)
              local.get 1
              call $fn_1771
              br_if 0 (;@5;)
              i32.const 1
              local.set 17
              local.get 1
              i32.load8_u offset=187
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 1
              i32.const 116
              i32.add
              local.get 7
              local.get 7
              call $fn_259
              drop
            end
            local.get 5
            i32.const 32
            i32.add
            global.set 0
            local.get 17
            br_if 1 (;@3;)
            br 3 (;@1;)
          end
          local.get 3
          i32.const 0
          i32.store offset=96
          local.get 3
          i64.const 0
          i64.store offset=88
          local.get 1
          i32.load offset=180
          local.get 1
          i32.load offset=96
          local.get 2
          i32.load offset=32
          i32.const 2
          i32.shr_u
          i32.const 65535
          i32.and
          local.get 3
          i32.const 84
          i32.add
          local.get 3
          i32.const 80
          i32.add
          local.get 3
          i32.const 88
          i32.add
          call $fn_2618
          i32.eqz
          br_if 1 (;@2;)
          i32.const -5242893
          i32.and
          i32.const 4194312
          i32.or
          local.set 5
          loop  ;; label = @4
            local.get 1
            local.get 3
            i32.load offset=84
            local.get 5
            call $fn_1228
            br_if 3 (;@1;)
            local.get 1
            i32.load offset=96
            local.set 4
            local.get 1
            i32.load8_u offset=186
            if (result i32)  ;; label = @5
              local.get 4
            else
              local.get 3
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=64 align=8
              block  ;; label = @6
                local.get 4
                i32.load offset=84
                local.tee 4
                i32.load offset=72
                i32.const 1869968492
                i32.ne
                br_if 0 (;@6;)
                local.get 4
                i32.load16_u offset=108
                i32.eqz
                br_if 0 (;@6;)
                local.get 4
                i32.const 108
                i32.add
                local.get 3
                i32.const 32
                i32.add
                call $fn_1237
                local.get 3
                i32.load offset=32
                local.tee 4
                local.get 3
                i32.load offset=40
                local.tee 6
                i32.ge_s
                br_if 0 (;@6;)
                local.get 3
                i32.load offset=36
                local.tee 7
                local.get 3
                i32.load offset=44
                local.tee 8
                i32.ge_s
                br_if 0 (;@6;)
                local.get 3
                local.get 7
                f32.convert_i32_s
                f32.const -0x1p-6 (;=-0.015625;)
                f32.mul
                f32.store offset=76
                local.get 3
                local.get 6
                f32.convert_i32_s
                f32.const 0x1p-6 (;=0.015625;)
                f32.mul
                f32.store offset=72
                local.get 3
                local.get 8
                f32.convert_i32_s
                f32.const -0x1p-6 (;=-0.015625;)
                f32.mul
                f32.store offset=68
                local.get 3
                local.get 4
                f32.convert_i32_s
                f32.const 0x1p-6 (;=0.015625;)
                f32.mul
                f32.store offset=64
                local.get 3
                i32.const 112
                i32.add
                local.get 3
                i32.const -64
                i32.sub
                call $fn_338
              end
              local.get 1
              i32.load offset=96
            end
            local.get 2
            i32.load offset=32
            i32.const 2
            i32.shr_u
            i32.const 65535
            i32.and
            local.get 3
            i32.const 84
            i32.add
            local.get 3
            i32.const 80
            i32.add
            local.get 3
            i32.const 88
            i32.add
            call $fn_2618
            br_if 0 (;@4;)
          end
          local.get 0
          i32.const 1
          i32.store16 offset=26
        end
        local.get 0
        i32.const 1
        i32.store8 offset=28
        local.get 0
        i32.const 3
        i32.store8 offset=24
        block  ;; label = @3
          local.get 1
          i32.load8_u offset=58
          i32.const 16
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          v128.load offset=112
          local.tee 24
          f32x4.extract_lane 0
          local.get 24
          f32x4.extract_lane 2
          f32.lt
          i32.eqz
          br_if 0 (;@3;)
          local.get 24
          f32x4.extract_lane 1
          local.get 24
          f32x4.extract_lane 3
          f32.lt
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          local.get 24
          local.get 2
          i32.load offset=32
          local.tee 4
          i32.const 14
          i32.shl
          i32x4.splat
          local.get 4
          i32.const 4
          i32.shr_u
          i32x4.replace_lane 1
          v128.const i32x4 0x0000c000 0x0000c000 0x0000c000 0x0000c000
          v128.and
          f32x4.convert_i32x4_u
          v128.const i32x4 0x37800000 0x37800000 0x37800000 0x37800000
          f32x4.mul
          local.get 24
          i8x16.shuffle 0 1 2 3 4 5 6 7 0 1 2 3 4 5 6 7
          f32x4.add
          v128.store offset=112
        end
        local.get 0
        local.get 3
        v128.load offset=112
        v128.store offset=8 align=4
        i32.const 0
        local.set 4
      end
      local.get 1
      local.get 2
      i32.load offset=32
      i32.const 2
      i32.shr_u
      i32.const 65535
      i32.and
      local.get 1
      i32.load offset=180
      i32.const 4194304
      i32.or
      call $fn_1228
      br_if 0 (;@1;)
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 4
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            i32.load8_u offset=186
            i32.eqz
            if  ;; label = @5
              local.get 1
              local.get 1
              i32.load offset=96
              local.tee 4
              local.get 4
              i32.load offset=84
              local.get 2
              i32.load offset=32
              i32.const 2
              i32.shr_u
              i32.const 65535
              i32.and
              call $fn_2066
              drop
            end
            local.get 1
            i32.load offset=96
            i32.load offset=84
            local.tee 4
            i32.load offset=72
            local.tee 5
            i32.const 1398163232
            i32.eq
            br_if 1 (;@3;)
            local.get 5
            i32.const 1651078259
            i32.ne
            if  ;; label = @5
              local.get 5
              i32.const 1869968492
              i32.ne
              br_if 4 (;@1;)
              local.get 1
              i32.load8_u offset=186
              br_if 4 (;@1;)
              local.get 0
              i32.const 8
              i32.add
              local.set 6
              global.get 0
              i32.const 16
              i32.sub
              local.tee 5
              global.set 0
              block  ;; label = @6
                local.get 4
                i32.load offset=72
                i32.const 1869968492
                i32.ne
                br_if 0 (;@6;)
                local.get 4
                i32.load16_u offset=108
                i32.eqz
                br_if 0 (;@6;)
                local.get 4
                i32.const 108
                i32.add
                local.get 5
                call $fn_1237
                local.get 5
                i32.load
                local.tee 4
                local.get 5
                i32.load offset=8
                local.tee 7
                i32.ge_s
                br_if 0 (;@6;)
                local.get 5
                i32.load offset=4
                local.tee 8
                local.get 5
                i32.load offset=12
                local.tee 9
                i32.ge_s
                br_if 0 (;@6;)
                local.get 6
                local.get 8
                f32.convert_i32_s
                f32.const -0x1p-6 (;=-0.015625;)
                f32.mul
                f32.store offset=12
                local.get 6
                local.get 7
                f32.convert_i32_s
                f32.const 0x1p-6 (;=0.015625;)
                f32.mul
                f32.store offset=8
                local.get 6
                local.get 9
                f32.convert_i32_s
                f32.const -0x1p-6 (;=-0.015625;)
                f32.mul
                f32.store offset=4
                local.get 6
                local.get 4
                f32.convert_i32_s
                f32.const 0x1p-6 (;=0.015625;)
                f32.mul
                f32.store
              end
              local.get 5
              i32.const 16
              i32.add
              global.set 0
              local.get 2
              local.get 6
              local.get 1
              i32.load16_u offset=58
              i32.const 16
              i32.and
              i32.const 4
              i32.shr_u
              call $fn_5503
              block  ;; label = @6
                local.get 0
                i32.load8_u offset=24
                i32.const 4
                i32.ne
                br_if 0 (;@6;)
                local.get 0
                f32.load offset=8
                local.tee 25
                local.get 0
                f32.load offset=16
                local.tee 26
                f32.lt
                i32.eqz
                br_if 0 (;@6;)
                local.get 0
                f32.load offset=12
                local.tee 27
                local.get 0
                f32.load offset=20
                local.tee 28
                f32.lt
                i32.eqz
                br_if 0 (;@6;)
                local.get 0
                local.get 28
                f32.ceil
                local.tee 28
                f32.store offset=20
                local.get 0
                local.get 26
                f32.ceil
                local.tee 26
                f32.store offset=16
                local.get 0
                local.get 27
                f32.floor
                local.tee 27
                f32.store offset=12
                local.get 0
                local.get 25
                f32.floor
                local.tee 25
                f32.store offset=8
                local.get 1
                i32.load8_u offset=185
                i32.const 1
                i32.eq
                if  ;; label = @7
                  local.get 0
                  local.get 27
                  f32.const -0x1p+0 (;=-1;)
                  f32.add
                  f32.store offset=12
                  local.get 0
                  local.get 28
                  f32.const 0x1p+0 (;=1;)
                  f32.add
                  f32.store offset=20
                  br 1 (;@6;)
                end
                local.get 0
                local.get 25
                f32.const -0x1p+0 (;=-1;)
                f32.add
                f32.store offset=8
                local.get 0
                local.get 26
                f32.const 0x1p+0 (;=1;)
                f32.add
                f32.store offset=16
              end
              br 1 (;@4;)
            end
            local.get 0
            i32.const 1
            i32.store8 offset=28
            local.get 4
            i32.load8_u offset=94
            i32.const 7
            i32.eq
            if  ;; label = @5
              local.get 0
              i32.const 3
              i32.store8 offset=24
            end
            local.get 1
            i32.load8_u offset=186
            br_if 3 (;@1;)
            local.get 4
            i32.load offset=80
            local.set 5
            local.get 4
            i32.load offset=76
            local.set 6
            local.get 4
            i32.load offset=104
            local.set 7
            local.get 0
            local.get 4
            i32.load offset=100
            f32.convert_i32_s
            local.tee 25
            f32.store offset=8
            local.get 0
            local.get 6
            f32.convert_i32_u
            local.get 7
            f32.convert_i32_s
            local.tee 26
            f32.sub
            f32.store offset=20
            local.get 0
            local.get 25
            local.get 5
            f32.convert_i32_u
            f32.add
            f32.store offset=16
            local.get 0
            local.get 26
            f32.neg
            f32.store offset=12
            local.get 1
            i32.const 116
            i32.add
            local.tee 5
            local.get 0
            i32.const 8
            i32.add
            local.tee 4
            local.get 4
            call $fn_259
            drop
            local.get 2
            local.get 4
            local.get 1
            local.get 2
            local.get 5
            call $fn_5502
            call $fn_5503
          end
          local.get 1
          i32.load8_u offset=186
          i32.eqz
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 0
        i32.const 1
        i32.store8 offset=28
        local.get 0
        i32.const 3
        i32.store8 offset=24
        local.get 0
        i32.const 3
        i32.store16 offset=26
        local.get 1
        i32.load8_u offset=186
        br_if 1 (;@1;)
        local.get 3
        i32.const 32
        i32.add
        call $via_picture_recorder_make_1746
        local.set 4
        local.get 3
        v128.const i32x4 0xff800000 0xff800000 0x7f800000 0x7f800000
        v128.store offset=112
        local.get 3
        i32.const 925140
        i32.store offset=88
        local.get 3
        i32.const -64
        i32.sub
        local.get 3
        i32.const 88
        i32.add
        call $fn_5509
        local.get 1
        i32.load offset=92
        local.tee 5
        i32.load16_u offset=48
        local.set 6
        local.get 5
        i32.load offset=52
        local.set 7
        local.get 3
        i32.load offset=64
        local.tee 5
        if  ;; label = @3
          local.get 5
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
        end
        local.get 3
        local.get 5
        i32.store offset=28
        local.get 4
        local.get 3
        i32.const 112
        i32.add
        local.get 3
        i32.const 28
        i32.add
        call $via_picture_recorder_begin_recording_5279
        local.set 8
        block  ;; label = @3
          local.get 3
          i32.load offset=28
          local.tee 5
          i32.eqz
          br_if 0 (;@3;)
          local.get 5
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 5
          local.get 5
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        local.get 1
        i32.load offset=180
        drop
        local.get 1
        i32.load offset=96
        local.set 5
        local.get 3
        local.get 6
        i32.store offset=24
        local.get 3
        local.get 7
        i32.store offset=20
        local.get 3
        local.get 3
        i64.load offset=20 align=4
        i64.store offset=8
        block  ;; label = @3
          local.get 1
          i32.const 108
          i32.add
          local.get 5
          local.get 2
          local.get 3
          i32.const 8
          i32.add
          local.get 8
          call $fn_3447
          local.tee 5
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          i32.const 88
          i32.add
          local.get 4
          call $via_picture_recorder_finish_2522
          local.get 0
          local.get 3
          i32.load offset=88
          local.tee 2
          v128.load offset=12 align=4
          v128.store offset=8 align=4
          local.get 2
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 2
          local.get 2
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        block  ;; label = @3
          local.get 3
          i32.load offset=64
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 2
          local.get 2
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        local.get 4
        call $via_picture_recorder_dispose_1117
        drop
        local.get 5
        i32.eqz
        br_if 1 (;@1;)
        local.get 1
        i32.load8_u offset=186
        i32.const 1
        i32.and
        br_if 1 (;@1;)
      end
      local.get 1
      i32.load offset=96
      i32.load offset=84
      local.set 2
      local.get 1
      i32.load8_u offset=184
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 0
        local.get 1
        f32.load offset=116
        local.get 2
        i32.load offset=56
        f32.convert_i32_s
        f32.const 0x1p-16 (;=1.52588e-05;)
        f32.mul
        local.tee 25
        f32.mul
        f32.store
        local.get 0
        local.get 25
        local.get 1
        f32.load offset=128
        f32.mul
        f32.store offset=4
        br 1 (;@1;)
      end
      local.get 0
      local.get 2
      i32.load offset=64
      f32.convert_i32_s
      f32.const 0x1p-6 (;=0.015625;)
      f32.mul
      f32.store
      local.get 0
      local.get 2
      i32.load offset=68
      f32.convert_i32_s
      f32.const -0x1p-6 (;=-0.015625;)
      f32.mul
      f32.store offset=4
    end
    local.get 13
    i32.const 1
    i32.atomic.rmw.add
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 13
      i32.const 1
      call $fn_255
    end
    local.get 3
    i32.const 128
    i32.add
    global.set 0)
  ;; Function 10152
  ;; Initial table slot: 2074
  (func $fn_10152 (type 0) (param i32)
    local.get 0
    call $fn_5504
    call $free)
  ;; Function 10153
  ;; Public source: SkTypeface_FreeType::onGetKerningPairAdjustments(SkSpan<unsigned short const, 4294967295ul>, SkSpan<int, 4294967295ul>) const | src/ports/SkFontHost_FreeType.cpp | match: likely
  ;; Initial table slot: 2101
  (func $fn_10153 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      i32.const 1853540
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1853540
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 12
      call $allocate_or_abort_207
      local.tee 3
      i32.const 0
      i32.store offset=8
      local.get 3
      i32.const 0
      i32.store8 offset=4
      local.get 3
      i32.const 1
      i32.store
      i32.const 1853536
      local.get 3
      i32.store
      i32.const 1853540
      i32.const 257
      i32.store16 align=1
    end
    i32.const 0
    local.set 3
    i32.const 1853536
    i32.load
    local.tee 4
    i32.const 1
    i32.atomic.rmw.sub
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 4
      call $fn_253
    end
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        call $fn_830
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load
        local.tee 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        i32.load8_u offset=8
        i32.const 64
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.load offset=4
        local.tee 8
        i32.eqz
        if  ;; label = @3
          i32.const 1
          local.set 3
          br 1 (;@2;)
        end
        local.get 1
        i32.load offset=4
        local.tee 7
        i32.const 1
        i32.sub
        local.tee 0
        i32.const 0
        local.get 0
        local.get 7
        i32.le_u
        select
        local.set 9
        local.get 2
        i32.load
        local.set 10
        local.get 1
        i32.load
        local.set 2
        block  ;; label = @3
          loop  ;; label = @4
            local.get 3
            local.get 7
            i32.eq
            br_if 3 (;@1;)
            local.get 3
            local.get 9
            i32.eq
            br_if 3 (;@1;)
            block (result i32)  ;; label = @5
              local.get 2
              local.get 3
              i32.const 1
              i32.shl
              i32.add
              i32.load16_u
              local.set 11
              local.get 2
              local.get 3
              i32.const 1
              i32.add
              local.tee 0
              i32.const 1
              i32.shl
              i32.add
              i32.load16_u
              local.set 12
              local.get 5
              i32.const 8
              i32.add
              local.set 1
              i32.const 35
              local.get 4
              i32.eqz
              br_if 0 (;@5;)
              drop
              i32.const 6
              local.get 1
              i32.eqz
              br_if 0 (;@5;)
              drop
              local.get 4
              i32.load offset=96
              local.set 6
              local.get 1
              i64.const 0
              i64.store align=4
              block (result i32)  ;; label = @6
                local.get 6
                i32.load offset=12
                i32.load offset=76
                local.tee 6
                if  ;; label = @7
                  local.get 4
                  local.get 11
                  local.get 12
                  local.get 1
                  local.get 6
                  call_indirect (type 8)
                  br 1 (;@6;)
                end
                i32.const 0
              end
            end
            br_if 1 (;@3;)
            local.get 10
            local.get 3
            i32.const 2
            i32.shl
            i32.add
            local.get 5
            i32.load offset=8
            i32.store
            local.get 0
            local.tee 3
            local.get 8
            i32.ne
            br_if 0 (;@4;)
          end
          i32.const 1
          local.set 3
          br 1 (;@2;)
        end
        i32.const 0
        local.set 3
      end
      block  ;; label = @2
        i32.const 1853540
        i32.atomic.load8_u
        i32.const 1
        i32.and
        br_if 0 (;@2;)
        i32.const 1853540
        call $fn_215
        i32.eqz
        br_if 0 (;@2;)
        i32.const 12
        call $allocate_or_abort_207
        local.tee 0
        i32.const 0
        i32.store offset=8
        local.get 0
        i32.const 0
        i32.store8 offset=4
        local.get 0
        i32.const 1
        i32.store
        i32.const 1853536
        local.get 0
        i32.store
        i32.const 1853540
        i32.const 257
        i32.store16 align=1
      end
      i32.const 1853536
      i32.load
      local.tee 0
      i32.const 1
      i32.atomic.rmw.add
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 0
        i32.const 1
        call $fn_255
      end
      local.get 5
      i32.const 16
      i32.add
      global.set 0
      local.get 3
      return
    end
    unreachable)
  ;; Function 10154
  ;; Public source: SkTypeface_FreeType::onGetUPEM() const | src/ports/SkFontHost_FreeType.cpp | match: likely
  ;; Initial table slot: 2100
  (func $fn_10154 (type 1) (param i32) (result i32)
    (local i32 i32)
    block  ;; label = @1
      i32.const 1853540
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1853540
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 12
      call $allocate_or_abort_207
      local.tee 1
      i32.const 0
      i32.store offset=8
      local.get 1
      i32.const 0
      i32.store8 offset=4
      local.get 1
      i32.const 1
      i32.store
      i32.const 1853536
      local.get 1
      i32.store
      i32.const 1853540
      i32.const 257
      i32.store16 align=1
    end
    i32.const 0
    local.set 1
    i32.const 1853536
    i32.load
    local.tee 2
    i32.const 1
    i32.atomic.rmw.sub
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 2
      call $fn_253
    end
    block  ;; label = @1
      local.get 0
      call $fn_830
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 0
        i32.load16_u offset=68
        local.tee 1
        br_if 0 (;@2;)
        i32.const 0
        local.set 1
        local.get 0
        i32.const 0
        call $fn_1236
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load16_u offset=18
        local.set 1
      end
    end
    block  ;; label = @1
      i32.const 1853540
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1853540
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 12
      call $allocate_or_abort_207
      local.tee 0
      i32.const 0
      i32.store offset=8
      local.get 0
      i32.const 0
      i32.store8 offset=4
      local.get 0
      i32.const 1
      i32.store
      i32.const 1853536
      local.get 0
      i32.store
      i32.const 1853540
      i32.const 257
      i32.store16 align=1
    end
    i32.const 1853536
    i32.load
    local.tee 0
    i32.const 1
    i32.atomic.rmw.add
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 0
      i32.const 1
      call $fn_255
    end
    local.get 1)
  ;; Function 10155
  ;; Public source: SkTypeface_FreeType::onFilterRec(SkScalerContextRec*) const | src/ports/SkFontHost_FreeType.cpp | match: likely
  ;; Initial table slot: 2088
  (func $fn_10155 (type 2) (param i32 i32)
    (local i32 i32 i32 f32 f32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 2
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.load16_u offset=54
      local.tee 0
      i32.const 8
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      i32.const 65527
      i32.and
      i32.store16 offset=54
      local.get 1
      f32.load offset=4
      i32.const 135676
      i32.const 135684
      i32.const 2
      call $fn_5745
      local.get 1
      f32.load offset=4
      f32.mul
      local.set 5
      local.get 1
      f32.load offset=32
      local.tee 6
      f32.const 0x0p+0 (;=0;)
      f32.ge
      if  ;; label = @2
        local.get 1
        local.get 6
        local.get 5
        f32.add
        f32.store offset=32
        br 1 (;@1;)
      end
      local.get 1
      local.get 5
      f32.store offset=32
      local.get 1
      local.get 1
      i32.load16_u offset=54
      i32.const 1
      i32.or
      i32.store16 offset=54
      local.get 2
      i32.const 12
      i32.add
      local.tee 0
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store align=4
      local.get 0
      i32.const 0
      i32.store offset=48
      local.get 0
      i64.const 4647714815446351872
      i64.store offset=40 align=4
      local.get 0
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=16 align=4
      local.get 0
      i64.const 4575657221408423936
      i64.store offset=32 align=4
      local.get 1
      local.get 0
      f32.load offset=44
      f32.store offset=36
      local.get 1
      local.get 0
      i32.load8_u offset=48
      local.tee 3
      i32.const 4
      i32.shr_u
      local.get 3
      i32.const 2
      i32.shl
      i32.or
      i32.const 51
      i32.and
      i32.store8 offset=53
      local.get 0
      call $fn_249
      drop
    end
    local.get 2
    i32.const -64
    i32.sub
    global.set 0
    local.get 1
    f32.load offset=4
    f32.const 0x1p+14 (;=16384;)
    f32.gt
    if  ;; label = @1
      local.get 1
      i32.const 1182793728
      i32.store offset=4
    end
    local.get 1
    i32.load16_u offset=54
    local.tee 2
    i32.const 7
    i32.shr_u
    i32.const 3
    i32.and
    local.tee 0
    i32.const 3
    i32.eq
    if  ;; label = @1
      i32.const 3
      i32.const 2
      local.get 1
      i32.load8_u offset=52
      i32.const 4
      i32.eq
      select
      local.set 0
    end
    block  ;; label = @1
      local.get 1
      f32.load offset=12
      f32.const 0x0p+0 (;=0;)
      f32.ne
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 1
        f32.load offset=20
        f32.const 0x0p+0 (;=0;)
        f32.eq
        if  ;; label = @3
          local.get 1
          f32.load offset=24
          f32.const 0x0p+0 (;=0;)
          f32.eq
          br_if 1 (;@2;)
        end
        local.get 1
        f32.load offset=16
        f32.const 0x0p+0 (;=0;)
        f32.eq
        local.get 1
        f32.load offset=28
        f32.const 0x0p+0 (;=0;)
        f32.eq
        i32.and
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 0
      i32.const 7
      i32.shl
      local.set 4
    end
    local.get 1
    local.get 4
    local.get 2
    i32.const 65151
    i32.and
    i32.or
    i32.store16 offset=54)
  ;; Function 10156
  ;; Public source: SkTypeface_FreeType::onCreateScalerContextAsProxyTypeface(SkScalerContextEffects const&, SkDescriptor const*, SkTypeface*) const | src/ports/SkFontHost_FreeType.cpp | match: likely
  ;; Initial table slot: 2087
  (func $fn_10156 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 f32 f32 i64 i64)
    i32.const 188
    call $allocate_or_abort_207
    local.set 5
    global.get 0
    i32.const 16
    i32.sub
    local.tee 9
    global.set 0
    block (result i32)  ;; label = @1
      local.get 5
      i32.const 916324
      i32.store
      local.get 5
      i32.const 4
      i32.add
      local.tee 6
      local.get 3
      local.get 0
      local.get 3
      select
      local.tee 3
      local.get 1
      local.tee 12
      local.get 2
      call $fn_5744
      local.get 5
      local.get 3
      i32.store offset=60
      local.get 1
      i32.load
      local.tee 1
      if  ;; label = @2
        local.get 1
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
      end
      local.get 5
      local.get 1
      i32.store offset=64
      local.get 12
      i32.load offset=4
      local.tee 3
      if  ;; label = @2
        local.get 3
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
        local.get 5
        i32.load offset=64
        local.set 1
      end
      local.get 5
      local.get 3
      i32.store offset=68
      local.get 5
      local.get 1
      i32.const 0
      i32.ne
      local.get 5
      f32.load offset=36
      f32.const 0x0p+0 (;=0;)
      f32.ge
      i32.or
      i32.store8 offset=72
      local.get 5
      i32.const 76
      i32.add
      local.set 1
      local.get 3
      if  ;; label = @2
        local.get 1
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store align=4
        local.get 5
        br 1 (;@1;)
      end
      local.get 1
      local.get 6
      call $fn_5743
      local.get 5
    end
    local.tee 1
    i32.const 0
    i32.store16 offset=186
    local.get 1
    i64.const 69784829952
    i64.store offset=148 align=4
    local.get 1
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store offset=132 align=4
    local.get 1
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store offset=116 align=4
    local.get 1
    i64.const -4294967296
    i64.store offset=100 align=4
    local.get 1
    i64.const 0
    i64.store offset=92 align=4
    local.get 1
    i32.const 927916
    i32.store
    block  ;; label = @1
      i32.const 1853540
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1853540
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 12
      call $allocate_or_abort_207
      local.tee 3
      i32.const 0
      i32.store offset=8
      local.get 3
      i32.const 0
      i32.store8 offset=4
      local.get 3
      i32.const 1
      i32.store
      i32.const 1853536
      local.get 3
      i32.store
      i32.const 1853540
      i32.const 257
      i32.store16 align=1
    end
    i32.const 1853536
    i32.load
    local.tee 10
    i32.const 1
    i32.atomic.rmw.sub
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 10
      call $fn_253
    end
    local.get 1
    local.get 0
    call $fn_830
    local.tee 6
    i32.store offset=92
    block  ;; label = @1
      local.get 6
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load16_u offset=58
      local.tee 3
      i32.const 512
      i32.and
      local.tee 7
      i32.const 9
      i32.shr_u
      i32.store8 offset=185
      local.get 3
      i32.const 4096
      i32.and
      local.set 5
      block  ;; label = @2
        local.get 1
        i32.load8_u offset=56
        local.tee 8
        i32.eqz
        if  ;; label = @3
          local.get 3
          i32.const 384
          i32.and
          local.tee 4
          i32.eqz
          local.get 5
          i32.const 0
          i32.ne
          i32.or
          local.set 5
          i32.const 131072
          i32.const 131074
          local.get 4
          select
          local.set 4
          br 1 (;@2;)
        end
        local.get 5
        i32.const 12
        i32.shr_u
        local.set 5
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 3
              i32.const 7
              i32.shr_u
              i32.const 3
              i32.and
              i32.const 1
              i32.sub
              br_table 1 (;@4;) 3 (;@2;) 2 (;@3;) 0 (;@5;)
            end
            i32.const 1
            local.set 5
            i32.const 2
            local.set 4
            br 2 (;@2;)
          end
          i32.const 1
          local.set 5
          i32.const 65536
          local.set 4
          br 1 (;@2;)
        end
        i32.const 262144
        i32.const 196608
        local.get 7
        select
        i32.const 0
        local.get 8
        i32.const 4
        i32.eq
        select
        local.set 4
      end
      local.get 1
      local.get 4
      local.get 3
      i32.const 32
      i32.and
      i32.or
      local.tee 4
      local.get 4
      i32.const 8
      i32.or
      local.get 3
      i32.const 4
      i32.and
      select
      i32.const 512
      i32.or
      i32.store offset=180
      local.get 6
      i32.load
      local.get 9
      i32.const 12
      i32.add
      call $fn_2624
      br_if 0 (;@1;)
      local.get 9
      i32.load offset=12
      local.tee 11
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 11
        call $fn_1552
        br_if 0 (;@2;)
        local.get 1
        i32.const 116
        i32.add
        local.tee 13
        local.set 6
        global.get 0
        i32.const 144
        i32.sub
        local.tee 3
        global.set 0
        global.get 0
        i32.const 96
        i32.sub
        local.tee 4
        global.set 0
        local.get 1
        f32.load offset=16
        local.set 17
        local.get 1
        f32.load offset=12
        local.set 19
        local.get 1
        f32.load offset=8
        local.set 18
        local.get 4
        i64.const 69784829952
        i64.store offset=80
        local.get 4
        v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
        v128.store offset=64
        local.get 4
        v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
        v128.store offset=48
        local.get 4
        i32.const 48
        i32.add
        local.tee 7
        local.get 18
        local.get 19
        f32.mul
        local.get 18
        call $fn_462
        local.get 17
        f32.const 0x0p+0 (;=0;)
        f32.ne
        if  ;; label = @3
          local.get 7
          local.get 17
          call $fn_3453
        end
        local.get 1
        i64.load offset=20 align=4
        local.set 21
        local.get 1
        i64.load offset=28 align=4
        local.set 22
        local.get 4
        i32.const 128
        i32.store offset=44
        local.get 4
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x3f800000
        v128.store offset=28 align=4
        local.get 4
        local.get 22
        i64.store offset=20 align=4
        local.get 4
        local.get 21
        i64.store offset=8 align=4
        local.get 4
        i32.const 0
        i32.store offset=16
        local.get 3
        local.get 4
        i32.const 48
        i32.add
        local.get 4
        i32.const 8
        i32.add
        call $fn_545
        local.tee 7
        v128.load align=4
        v128.store offset=104 align=4
        local.get 3
        local.get 7
        i64.load offset=32 align=4
        i64.store offset=136 align=4
        local.get 3
        local.get 7
        v128.load offset=16 align=4
        v128.store offset=120 align=4
        local.get 4
        i32.const 96
        i32.add
        global.set 0
        local.get 3
        i32.const 0
        i32.store offset=72
        local.get 3
        i64.const 1065353216
        i64.store offset=64 align=4
        block  ;; label = @3
          local.get 3
          f32.load offset=108
          f32.const 0x0p+0 (;=0;)
          f32.ne
          local.get 3
          f32.load offset=116
          f32.const 0x0p+0 (;=0;)
          f32.ne
          i32.or
          local.get 3
          f32.load offset=104
          f32.const 0x0p+0 (;=0;)
          f32.lt
          i32.or
          local.get 3
          f32.load offset=120
          f32.const 0x0p+0 (;=0;)
          f32.lt
          i32.or
          local.tee 7
          if  ;; label = @4
            local.get 3
            i32.load offset=140
            local.tee 4
            i32.const 192
            i32.and
            i32.const 128
            i32.eq
            if  ;; label = @5
              local.get 3
              i32.const 15
              i32.const 15
              i32.const 15
              i32.const 192
              local.get 3
              f32.load offset=136
              f32.const 0x1p+0 (;=1;)
              f32.ne
              select
              local.get 3
              f32.load offset=132
              f32.const 0x0p+0 (;=0;)
              f32.ne
              select
              local.get 3
              f32.load offset=128
              f32.const 0x0p+0 (;=0;)
              f32.ne
              select
              local.tee 4
              i32.store offset=140
            end
            block  ;; label = @5
              local.get 4
              i32.const 8
              i32.and
              if  ;; label = @6
                local.get 3
                i64.const 1065353216
                i64.store offset=8
                local.get 3
                i64.const 1065353216
                i64.store offset=16
                local.get 3
                i32.const 56
                i32.add
                local.get 3
                i32.const 104
                i32.add
                local.get 3
                i32.const 8
                i32.add
                call $fn_377
                br 1 (;@5;)
              end
              local.get 3
              local.get 3
              f32.load offset=112
              local.get 3
              f32.load offset=104
              local.get 3
              f32.load offset=108
              f32.const 0x0p+0 (;=0;)
              f32.mul
              f32.add
              f32.add
              f32.store offset=56
              local.get 3
              local.get 3
              f32.load offset=124
              local.get 3
              f32.load offset=116
              local.get 3
              f32.load offset=120
              f32.const 0x0p+0 (;=0;)
              f32.mul
              f32.add
              f32.add
              f32.store offset=60
            end
            local.get 3
            i64.const 69784829952
            i64.store offset=48
            local.get 3
            v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
            v128.store offset=32
            local.get 3
            v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
            v128.store offset=16
            local.get 3
            i32.const 16
            i32.add
            local.set 4
            local.get 3
            f32.load offset=56
            local.set 17
            block  ;; label = @5
              local.get 3
              f32.load offset=60
              local.tee 18
              f32.const 0x0p+0 (;=0;)
              f32.eq
              if  ;; label = @6
                local.get 4
                f32.const 0x0p+0 (;=0;)
                f32.const 0x1p+0 (;=1;)
                local.get 17
                f32.copysign
                call $fn_1773
                br 1 (;@5;)
              end
              local.get 17
              f32.const 0x0p+0 (;=0;)
              f32.eq
              if  ;; label = @6
                local.get 4
                f32.const 0x1p+0 (;=1;)
                local.get 18
                f32.neg
                f32.copysign
                f32.const 0x0p+0 (;=0;)
                call $fn_1773
                br 1 (;@5;)
              end
              local.get 18
              f32.abs
              local.get 17
              f32.abs
              f32.gt
              if  ;; label = @6
                local.get 4
                f32.const -0x1p+0 (;=-1;)
                local.get 17
                local.get 18
                f32.div
                local.tee 17
                local.get 17
                f32.mul
                f32.const 0x1p+0 (;=1;)
                f32.add
                f32.sqrt
                local.get 18
                f32.copysign
                f32.div
                local.tee 18
                local.get 17
                local.get 18
                f32.neg
                f32.mul
                call $fn_1773
                br 1 (;@5;)
              end
              local.get 4
              local.get 18
              local.get 17
              f32.div
              local.tee 18
              f32.const 0x1p+0 (;=1;)
              local.get 18
              local.get 18
              f32.mul
              f32.const 0x1p+0 (;=1;)
              f32.add
              f32.sqrt
              local.get 17
              f32.copysign
              f32.div
              local.tee 17
              f32.neg
              f32.mul
              local.get 17
              call $fn_1773
            end
            local.get 3
            local.get 3
            i64.load offset=48
            i64.store offset=96
            local.get 3
            local.get 3
            v128.load offset=32
            v128.store offset=80 align=8
            local.get 3
            local.get 3
            v128.load offset=16
            v128.store offset=64 align=8
            local.get 3
            i32.const -64
            i32.sub
            local.get 3
            i32.const 104
            i32.add
            call $via_picture_recorder_finish_589
            br 1 (;@3;)
          end
          local.get 3
          local.get 3
          i64.load offset=136 align=4
          i64.store offset=96
          local.get 3
          local.get 3
          v128.load offset=120 align=4
          v128.store offset=80 align=8
          local.get 3
          local.get 3
          v128.load offset=104 align=4
          v128.store offset=64 align=8
        end
        block (result i32)  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 3
              f32.load offset=64
              local.tee 17
              f32.abs
              local.tee 18
              f32.const 0x1p-12 (;=0.000244141;)
              f32.le
              br_if 0 (;@5;)
              local.get 3
              f32.load offset=80
              local.tee 19
              f32.abs
              local.tee 20
              f32.const 0x1p-12 (;=0.000244141;)
              f32.le
              br_if 0 (;@5;)
              local.get 3
              f32.load offset=96
              local.get 3
              f32.load offset=92
              local.get 3
              f32.load offset=88
              local.get 3
              f32.load offset=84
              local.get 19
              local.get 17
              local.get 17
              f32.sub
              local.get 3
              f32.load offset=68
              f32.mul
              local.get 3
              f32.load offset=72
              f32.mul
              local.get 3
              f32.load offset=76
              f32.mul
              f32.mul
              f32.mul
              f32.mul
              f32.mul
              f32.mul
              local.tee 17
              local.get 17
              f32.eq
              br_if 1 (;@4;)
            end
            local.get 1
            i64.const 4575657222473777152
            i64.store offset=172 align=4
            local.get 6
            f32.const 0x0p+0 (;=0;)
            f32.const 0x0p+0 (;=0;)
            call $fn_462
            i32.const 0
            br 1 (;@3;)
          end
          local.get 1
          local.get 20
          f32.store offset=176
          local.get 1
          local.get 18
          f32.store offset=172
          block  ;; label = @4
            local.get 7
            i32.eqz
            if  ;; label = @5
              local.get 6
              i64.const 69784829952
              i64.store offset=32 align=4
              local.get 6
              v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
              v128.store offset=16 align=4
              local.get 6
              v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
              v128.store align=4
              br 1 (;@4;)
            end
            local.get 6
            local.get 3
            v128.load offset=104 align=4
            v128.store align=4
            local.get 6
            local.get 3
            i64.load offset=136 align=4
            i64.store offset=32 align=4
            local.get 6
            local.get 3
            v128.load offset=120 align=4
            v128.store offset=16 align=4
            local.get 6
            f32.const 0x1p+0 (;=1;)
            local.get 1
            f32.load offset=172
            f32.div
            f32.const 0x1p+0 (;=1;)
            local.get 1
            f32.load offset=176
            f32.div
            call $fn_972
          end
          i32.const 1
        end
        local.get 3
        i32.const 144
        i32.add
        global.set 0
        local.set 14
        local.get 1
        f32.load offset=176
        local.tee 17
        f32.const 0x1p+6 (;=64;)
        f32.mul
        i32.trunc_sat_f32_s
        local.set 4
        block  ;; label = @3
          local.get 1
          f32.load offset=172
          local.tee 18
          f32.const 0x1p+6 (;=64;)
          f32.mul
          i32.trunc_sat_f32_s
          local.tee 6
          br_if 0 (;@3;)
          i32.const 0
          local.set 6
          local.get 18
          f32.const 0x0p+0 (;=0;)
          f32.gt
          i32.eqz
          br_if 0 (;@3;)
          i32.const 1
          local.set 6
        end
        block  ;; label = @3
          local.get 4
          br_if 0 (;@3;)
          i32.const 0
          local.set 4
          local.get 17
          f32.const 0x0p+0 (;=0;)
          f32.gt
          i32.eqz
          br_if 0 (;@3;)
          i32.const 1
          local.set 4
        end
        block  ;; label = @3
          block  ;; label = @4
            local.get 1
            block (result i32)  ;; label = @5
              local.get 1
              i32.load offset=92
              i32.load
              local.tee 8
              i32.load offset=8
              local.tee 3
              i32.const 1
              i32.and
              if  ;; label = @6
                local.get 8
                local.get 6
                local.get 4
                i32.const 72
                i32.const 72
                call $fn_3526
                br_if 4 (;@2;)
                local.get 1
                f32.load offset=172
                local.tee 17
                f32.const 0x1p+0 (;=1;)
                f32.lt
                local.get 1
                f32.load offset=176
                local.tee 18
                f32.const 0x1p+0 (;=1;)
                f32.lt
                i32.or
                if  ;; label = @7
                  local.get 13
                  local.get 17
                  local.get 1
                  i32.load offset=92
                  i32.load
                  local.tee 3
                  i32.load offset=88
                  local.tee 4
                  i32.load offset=16
                  f32.convert_i32_s
                  f32.const 0x1p-16 (;=1.52588e-05;)
                  f32.mul
                  local.get 3
                  i32.load16_u offset=68
                  f32.convert_i32_u
                  local.tee 17
                  f32.mul
                  f32.const 0x1p-6 (;=0.015625;)
                  f32.mul
                  f32.div
                  local.get 18
                  local.get 4
                  i32.load offset=20
                  f32.convert_i32_s
                  f32.const 0x1p-16 (;=1.52588e-05;)
                  f32.mul
                  local.get 17
                  f32.mul
                  f32.const 0x1p-6 (;=0.015625;)
                  f32.mul
                  f32.div
                  call $fn_972
                end
                call $fn_5728
                i32.eqz
                br_if 2 (;@4;)
                local.get 1
                i32.load offset=180
                br 1 (;@5;)
              end
              local.get 3
              i32.const 2
              i32.and
              i32.eqz
              br_if 3 (;@2;)
              local.get 8
              i32.load offset=28
              local.tee 15
              i32.const 0
              i32.le_s
              br_if 2 (;@3;)
              local.get 8
              i32.load offset=32
              local.set 16
              i32.const -1
              local.set 5
              i32.const 0
              local.set 3
              i32.const 0
              local.set 6
              block  ;; label = @6
                loop  ;; label = @7
                  local.get 4
                  local.get 16
                  local.get 3
                  i32.const 4
                  i32.shl
                  i32.add
                  i32.load offset=12
                  local.tee 7
                  i32.eq
                  if  ;; label = @8
                    local.get 1
                    local.get 3
                    i32.store offset=104
                    local.get 3
                    local.set 5
                    br 2 (;@6;)
                  end
                  block  ;; label = @8
                    local.get 4
                    local.get 6
                    i32.gt_s
                    if  ;; label = @9
                      local.get 3
                      local.get 5
                      local.get 6
                      local.get 7
                      i32.lt_s
                      select
                      local.set 5
                      local.get 6
                      local.get 7
                      local.get 6
                      local.get 7
                      i32.gt_s
                      select
                      local.set 6
                      br 1 (;@8;)
                    end
                    local.get 7
                    local.get 6
                    local.get 4
                    local.get 7
                    i32.lt_s
                    local.get 6
                    local.get 7
                    i32.gt_s
                    i32.and
                    local.tee 7
                    select
                    local.set 6
                    local.get 3
                    local.get 5
                    local.get 7
                    select
                    local.set 5
                  end
                  local.get 3
                  i32.const 1
                  i32.add
                  local.tee 3
                  local.get 15
                  i32.ne
                  br_if 0 (;@7;)
                end
                local.get 1
                local.get 5
                i32.store offset=104
                local.get 5
                i32.const -1
                i32.eq
                br_if 4 (;@2;)
              end
              local.get 8
              local.get 5
              call $fn_5712
              br_if 2 (;@3;)
              local.get 13
              local.get 1
              f32.load offset=172
              local.get 1
              i32.load offset=92
              i32.load
              i32.load offset=88
              local.tee 3
              i32.load16_u offset=12
              f32.convert_i32_u
              f32.div
              local.get 1
              f32.load offset=176
              local.get 3
              i32.load16_u offset=14
              f32.convert_i32_u
              f32.div
              call $fn_972
              i32.const 0
              local.set 5
              local.get 1
              i32.load offset=180
              i32.const -1048585
              i32.and
            end
            i32.const 1048576
            i32.or
            i32.store offset=180
          end
          local.get 1
          local.get 11
          i32.store offset=100
          local.get 1
          local.get 1
          f32.load offset=116
          f32.const 0x1p+16 (;=65536;)
          f32.mul
          local.tee 17
          f32.const 0x1.fffffep+30 (;=2.14748e+09;)
          local.get 17
          f32.const 0x1.fffffep+30 (;=2.14748e+09;)
          f32.lt
          select
          local.tee 17
          f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
          local.get 17
          f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
          f32.gt
          select
          i32.trunc_sat_f32_s
          local.tee 3
          i32.store offset=156
          local.get 1
          local.get 1
          f32.load offset=120
          f32.const -0x1p+16 (;=-65536;)
          f32.mul
          local.tee 17
          f32.const 0x1.fffffep+30 (;=2.14748e+09;)
          local.get 17
          f32.const 0x1.fffffep+30 (;=2.14748e+09;)
          f32.lt
          select
          local.tee 17
          f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
          local.get 17
          f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
          f32.gt
          select
          i32.trunc_sat_f32_s
          local.tee 4
          i32.store offset=160
          local.get 1
          local.get 1
          f32.load offset=128
          f32.const -0x1p+16 (;=-65536;)
          f32.mul
          local.tee 17
          f32.const 0x1.fffffep+30 (;=2.14748e+09;)
          local.get 17
          f32.const 0x1.fffffep+30 (;=2.14748e+09;)
          f32.lt
          select
          local.tee 17
          f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
          local.get 17
          f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
          f32.gt
          select
          i32.trunc_sat_f32_s
          local.tee 6
          i32.store offset=164
          local.get 1
          local.get 1
          f32.load offset=132
          f32.const 0x1p+16 (;=65536;)
          f32.mul
          local.tee 17
          f32.const 0x1.fffffep+30 (;=2.14748e+09;)
          local.get 17
          f32.const 0x1.fffffep+30 (;=2.14748e+09;)
          f32.lt
          select
          local.tee 17
          f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
          local.get 17
          f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
          f32.gt
          select
          i32.trunc_sat_f32_s
          local.tee 7
          i32.store offset=168
          local.get 1
          local.get 14
          i32.const 1
          i32.xor
          local.get 7
          i64.extend_i32_s
          local.get 3
          i64.extend_i32_s
          i64.mul
          local.get 6
          i64.extend_i32_s
          local.get 4
          i64.extend_i32_s
          i64.mul
          i64.eq
          i32.or
          i32.store8 offset=186
          local.get 1
          local.get 1
          i32.load offset=92
          i32.load
          i32.store offset=96
          local.get 1
          local.get 5
          i32.store8 offset=184
          local.get 1
          i32.load offset=44
          local.set 3
          local.get 1
          local.get 1
          i32.load16_u offset=58
          i32.store offset=112
          local.get 1
          local.get 3
          i32.store offset=108
          br 2 (;@1;)
        end
        local.get 1
        i32.const -1
        i32.store offset=104
      end
      local.get 11
      call $fn_2622
    end
    local.get 10
    i32.const 1
    i32.atomic.rmw.add
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 10
      i32.const 1
      call $fn_255
    end
    local.get 9
    i32.const 16
    i32.add
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.load offset=100
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=96
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      return
    end
    local.get 0
    local.get 12
    local.get 2
    call $fn_5737
    local.get 1
    local.get 1
    i32.load
    i32.load offset=4
    call_indirect (type 0))
  ;; Function 10157
  ;; Public source: SkTypeface_FreeType::onCreateScalerContext(SkScalerContextEffects const&, SkDescriptor const*) const | src/ports/SkFontHost_FreeType.cpp | match: exact
  ;; Initial table slot: 2086
  (func $fn_10157 (type 5) (param i32 i32 i32) (result i32)
    local.get 0
    local.get 1
    local.get 2
    i32.const 0
    local.get 0
    i32.load
    i32.load offset=32
    call_indirect (type 8))
  ;; Function 10158
  ;; Public source: SkTypeface_FreeType::onGetPostScriptName(SkString*) const | src/ports/SkFontHost_FreeType.cpp | match: likely
  ;; Initial table slot: 2102
  (func $fn_10158 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    block  ;; label = @1
      i32.const 1853540
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1853540
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 12
      call $allocate_or_abort_207
      local.tee 2
      i32.const 0
      i32.store offset=8
      local.get 2
      i32.const 0
      i32.store8 offset=4
      local.get 2
      i32.const 1
      i32.store
      i32.const 1853536
      local.get 2
      i32.store
      i32.const 1853540
      i32.const 257
      i32.store16 align=1
    end
    i32.const 0
    local.set 2
    i32.const 1853536
    i32.load
    local.tee 3
    i32.const 1
    i32.atomic.rmw.sub
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 3
      call $fn_253
    end
    block  ;; label = @1
      local.get 0
      call $fn_830
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      call $fn_5710
      local.tee 0
      i32.const 0
      i32.ne
      local.set 2
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      call $fn_382
      i32.const 1
      local.set 2
    end
    block  ;; label = @1
      i32.const 1853540
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1853540
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 12
      call $allocate_or_abort_207
      local.tee 0
      i32.const 0
      i32.store offset=8
      local.get 0
      i32.const 0
      i32.store8 offset=4
      local.get 0
      i32.const 1
      i32.store
      i32.const 1853536
      local.get 0
      i32.store
      i32.const 1853540
      i32.const 257
      i32.store16 align=1
    end
    i32.const 1853536
    i32.load
    local.tee 0
    i32.const 1
    i32.atomic.rmw.add
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 0
      i32.const 1
      call $fn_255
    end
    local.get 2)
  ;; Function 10159
  ;; Public source: SkTypeface_FreeType::getPostScriptGlyphNames(SkString*) const | src/ports/SkFontHost_FreeType.cpp | match: likely
  ;; Initial table slot: 2090
  (func $fn_10159 (type 2) (param i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 128
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      i32.const 1853540
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1853540
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 12
      call $allocate_or_abort_207
      local.tee 2
      i32.const 0
      i32.store offset=8
      local.get 2
      i32.const 0
      i32.store8 offset=4
      local.get 2
      i32.const 1
      i32.store
      i32.const 1853536
      local.get 2
      i32.store
      i32.const 1853540
      i32.const 257
      i32.store16 align=1
    end
    i32.const 1853536
    i32.load
    local.tee 2
    i32.const 1
    i32.atomic.rmw.sub
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 2
      call $fn_253
    end
    block  ;; label = @1
      local.get 0
      call $fn_830
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.load8_u offset=9
      i32.const 2
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=16
      local.tee 4
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      i32.const 0
      local.set 0
      loop  ;; label = @2
        local.get 2
        local.get 0
        local.get 3
        i32.const 128
        call $fn_5711
        drop
        local.get 1
        local.get 0
        i32.const 2
        i32.shl
        i32.add
        local.get 3
        call $fn_382
        local.get 0
        i32.const 1
        i32.add
        local.tee 0
        local.get 4
        i32.ne
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      i32.const 1853540
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1853540
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 12
      call $allocate_or_abort_207
      local.tee 0
      i32.const 0
      i32.store offset=8
      local.get 0
      i32.const 0
      i32.store8 offset=4
      local.get 0
      i32.const 1
      i32.store
      i32.const 1853536
      local.get 0
      i32.store
      i32.const 1853540
      i32.const 257
      i32.store16 align=1
    end
    i32.const 1853536
    i32.load
    local.tee 0
    i32.const 1
    i32.atomic.rmw.add
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 0
      i32.const 1
      call $fn_255
    end
    local.get 3
    i32.const 128
    i32.add
    global.set 0)
  ;; Function 10160
  ;; Public source: SkTypeface_FreeType::getGlyphToUnicodeMap(SkSpan<int, 4294967295ul>) const | src/ports/SkFontHost_FreeType.cpp | match: close
  ;; Initial table slot: 2091
  (func $fn_10160 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      i32.const 1853540
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1853540
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 12
      call $allocate_or_abort_207
      local.tee 2
      i32.const 0
      i32.store offset=8
      local.get 2
      i32.const 0
      i32.store8 offset=4
      local.get 2
      i32.const 1
      i32.store
      i32.const 1853536
      local.get 2
      i32.store
      i32.const 1853540
      i32.const 257
      i32.store16 align=1
    end
    i32.const 1853536
    i32.load
    local.tee 2
    i32.const 1
    i32.atomic.rmw.sub
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 2
      call $fn_253
    end
    block  ;; label = @1
      local.get 0
      call $fn_830
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=16
      local.tee 5
      local.get 1
      i32.load offset=4
      local.tee 0
      local.get 0
      local.get 5
      i32.gt_u
      select
      local.tee 7
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load
      local.set 5
      block  ;; label = @2
        local.get 0
        i32.const 2
        i32.shl
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        i32.const 0
        local.get 0
        memory.fill
      end
      local.get 4
      i32.const 12
      i32.add
      local.set 6
      i32.const 0
      local.set 0
      global.get 0
      i32.const 16
      i32.sub
      local.tee 1
      global.set 0
      block (result i32)  ;; label = @2
        i32.const 0
        local.get 2
        i32.eqz
        br_if 0 (;@2;)
        drop
        i32.const 0
        local.get 2
        i32.load offset=92
        local.tee 3
        i32.eqz
        br_if 0 (;@2;)
        drop
        i32.const 0
        local.get 2
        i32.load offset=16
        i32.eqz
        br_if 0 (;@2;)
        drop
        i32.const 0
        local.get 3
        i32.const 0
        local.get 3
        i32.load offset=12
        i32.load offset=12
        call_indirect (type 3)
        local.tee 0
        i32.const 0
        local.get 2
        i32.load offset=16
        local.tee 8
        local.get 0
        i32.gt_u
        select
        br_if 0 (;@2;)
        drop
        i32.const 0
        local.set 0
        i32.const 0
        local.get 2
        i32.load offset=92
        local.tee 3
        i32.eqz
        br_if 0 (;@2;)
        drop
        i32.const 0
        local.get 8
        i32.eqz
        br_if 0 (;@2;)
        drop
        local.get 1
        i32.const 0
        i32.store offset=12
        loop  ;; label = @3
          local.get 3
          local.get 1
          i32.const 12
          i32.add
          local.get 3
          i32.load offset=12
          i32.load offset=16
          call_indirect (type 3)
          local.tee 0
          local.get 2
          i32.load offset=16
          i32.ge_u
          br_if 0 (;@3;)
        end
        local.get 1
        i32.load offset=12
        i32.const 0
        local.get 0
        select
      end
      local.get 6
      if  ;; label = @2
        local.get 6
        local.get 0
        i32.store
      end
      local.get 1
      i32.const 16
      i32.add
      global.set 0
      local.set 1
      local.get 4
      i32.load offset=12
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      loop  ;; label = @2
        block  ;; label = @3
          local.get 0
          local.get 7
          i32.ge_u
          br_if 0 (;@3;)
          local.get 5
          local.get 0
          i32.const 2
          i32.shl
          i32.add
          local.tee 0
          i32.load
          br_if 0 (;@3;)
          local.get 0
          local.get 1
          i32.store
        end
        local.get 2
        local.get 1
        local.get 4
        i32.const 12
        i32.add
        call $fn_2093
        local.set 1
        local.get 4
        i32.load offset=12
        local.tee 0
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      i32.const 1853540
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1853540
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 12
      call $allocate_or_abort_207
      local.tee 0
      i32.const 0
      i32.store offset=8
      local.get 0
      i32.const 0
      i32.store8 offset=4
      local.get 0
      i32.const 1
      i32.store
      i32.const 1853536
      local.get 0
      i32.store
      i32.const 1853540
      i32.const 257
      i32.store16 align=1
    end
    i32.const 1853536
    i32.load
    local.tee 0
    i32.const 1
    i32.atomic.rmw.add
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 0
      i32.const 1
      call $fn_255
    end
    local.get 4
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 10161
  ;; Public source: SkTypeface_FreeType::onGetAdvancedMetrics() const | src/ports/SkFontHost_FreeType.cpp | match: likely
  ;; Initial table slot: 2089
  (func $fn_10161 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      i32.const 1853540
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1853540
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 12
      call $allocate_or_abort_207
      local.tee 1
      i32.const 0
      i32.store offset=8
      local.get 1
      i32.const 0
      i32.store8 offset=4
      local.get 1
      i32.const 1
      i32.store
      i32.const 1853536
      local.get 1
      i32.store
      i32.const 1853540
      i32.const 257
      i32.store16 align=1
    end
    i32.const 0
    local.set 1
    i32.const 1853536
    i32.load
    local.tee 2
    i32.const 1
    i32.atomic.rmw.sub
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 2
      call $fn_253
    end
    block  ;; label = @1
      local.get 0
      call $fn_830
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.load
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      i32.const 36
      call $allocate_or_abort_207
      local.tee 1
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store align=8
      local.get 1
      i32.const 0
      i32.store offset=32
      local.get 1
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=16 align=8
      local.get 1
      i32.const 1853300
      i32.store
      local.get 1
      i64.const 0
      i64.store offset=9 align=1
      local.get 1
      i32.const 4
      i32.store8 offset=8
      local.get 1
      i32.const 0
      i32.store offset=4
      local.get 1
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=17 align=1
      local.get 1
      i32.const 0
      i32.store offset=32 align=1
      local.get 1
      local.get 2
      call $fn_5710
      call $fn_1775
      local.get 2
      i32.load8_u offset=9
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 1
        local.get 1
        i32.load8_u offset=9
        i32.const 1
        i32.or
        i32.store8 offset=9
      end
      local.get 2
      call $fn_5531
      i32.const 514
      i32.and
      if  ;; label = @2
        local.get 1
        local.get 1
        i32.load8_u offset=9
        i32.const 2
        i32.or
        i32.store8 offset=9
      end
      local.get 2
      call $fn_5531
      i32.const 256
      i32.and
      if  ;; label = @2
        local.get 1
        local.get 1
        i32.load8_u offset=9
        i32.const 4
        i32.or
        i32.store8 offset=9
      end
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 1
            block (result i32)  ;; label = @5
              block  ;; label = @6
                local.get 2
                i32.eqz
                br_if 0 (;@6;)
                local.get 2
                i32.load offset=96
                local.tee 5
                i32.load
                i32.load offset=32
                local.tee 6
                i32.eqz
                br_if 0 (;@6;)
                local.get 5
                i32.const 32044
                local.get 6
                call_indirect (type 3)
                local.set 3
              end
              i32.const 928480
              local.get 3
              i32.const 106448
              call $fn_235
              i32.eqz
              br_if 0 (;@5;)
              drop
              i32.const 928488
              local.get 3
              i32.const 106444
              call $fn_235
              i32.eqz
              br_if 0 (;@5;)
              drop
              i32.const 928496
              local.get 3
              i32.const 78008
              call $fn_235
              i32.eqz
              br_if 0 (;@5;)
              drop
              local.get 3
              i32.const 60172
              call $fn_235
              br_if 1 (;@4;)
              i32.const 928504
            end
            i32.load8_u offset=4
            local.tee 3
            i32.store8 offset=8
            local.get 3
            i32.const 254
            i32.and
            i32.const 2
            i32.ne
            br_if 2 (;@2;)
            local.get 0
            i32.const 0
            call $fn_2574
            local.tee 0
            if  ;; label = @5
              block  ;; label = @6
                local.get 0
                local.get 4
                i32.const 4
                local.get 0
                i32.load
                i32.load offset=8
                call_indirect (type 5)
                i32.const 4
                i32.lt_u
                br_if 0 (;@6;)
                local.get 4
                i32.load8_s offset=3
                local.tee 3
                i32.const 24
                i32.shl
                local.get 4
                i32.load8_s offset=1
                i32.const 16
                i32.shl
                local.get 4
                i32.load8_u
                i32.const 24
                i32.shl
                i32.or
                local.get 4
                i32.load8_s offset=2
                i32.const 8
                i32.shl
                i32.or
                local.get 3
                i32.or
                local.tee 3
                i32.const 65280
                i32.and
                i32.const 8
                i32.shl
                i32.or
                local.get 3
                i32.const 8
                i32.shr_u
                i32.const 65280
                i32.and
                local.get 3
                i32.const 24
                i32.shr_u
                i32.or
                i32.or
                local.tee 3
                i32.const 1330926670
                i32.le_s
                if  ;; label = @7
                  local.get 3
                  i32.const 256
                  i32.eq
                  br_if 4 (;@3;)
                  local.get 3
                  i32.const 829454708
                  i32.ne
                  br_if 1 (;@6;)
                  br 4 (;@3;)
                end
                local.get 3
                i32.const 1330926671
                i32.eq
                br_if 3 (;@3;)
                local.get 3
                i32.const 1702195828
                i32.eq
                br_if 3 (;@3;)
                local.get 3
                i32.const 1717793908
                i32.eq
                br_if 3 (;@3;)
              end
              local.get 0
              local.get 0
              i32.load
              i32.load offset=4
              call_indirect (type 0)
            end
            local.get 1
            local.get 1
            i32.load8_u offset=9
            i32.const 8
            i32.or
            i32.store8 offset=9
            br 2 (;@2;)
          end
          local.get 1
          i32.const 4
          i32.store8 offset=8
          br 1 (;@2;)
        end
        local.get 0
        local.get 0
        i32.load
        i32.load offset=4
        call_indirect (type 0)
      end
      local.get 1
      local.get 2
      i32.load offset=8
      i32.const 2
      i32.shr_u
      i32.const 1
      i32.and
      local.tee 0
      i32.store offset=4
      local.get 2
      i32.load8_u offset=12
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 1
        local.get 0
        i32.const 64
        i32.or
        i32.store offset=4
      end
      local.get 1
      block (result i32)  ;; label = @2
        local.get 2
        local.get 4
        call $fn_5530
        i32.eqz
        if  ;; label = @3
          local.get 4
          i32.load offset=20
          br 1 (;@2;)
        end
        i32.const 0
        local.get 2
        i32.const 5
        call $fn_1236
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        drop
        local.get 0
        i32.load16_u offset=6
      end
      i32.store16 offset=10
      local.get 1
      local.get 2
      i32.load16_u offset=70
      i32.store16 offset=12
      local.get 1
      local.get 2
      i32.load16_u offset=72
      i32.store16 offset=14
      block  ;; label = @2
        local.get 2
        i32.const 6
        call $fn_1236
        local.tee 0
        if  ;; label = @3
          local.get 1
          local.get 0
          i32.load16_u offset=16
          i32.store16 offset=18
          local.get 0
          i32.load8_u offset=52
          i32.const 63
          i32.and
          local.tee 0
          i32.const 2
          i32.sub
          i32.const 4
          i32.le_u
          if  ;; label = @4
            local.get 1
            local.get 1
            i32.load offset=4
            i32.const 2
            i32.or
            i32.store offset=4
            br 2 (;@2;)
          end
          local.get 0
          i32.const 9
          i32.sub
          i32.const 3
          i32.gt_u
          br_if 1 (;@2;)
          local.get 1
          local.get 1
          i32.load offset=4
          i32.const 8
          i32.or
          i32.store offset=4
          br 1 (;@2;)
        end
        local.get 2
        i32.const 2
        call $fn_1236
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load16_u
        local.tee 3
        i32.const 2
        i32.lt_u
        br_if 0 (;@2;)
        local.get 3
        i32.const 65535
        i32.eq
        br_if 0 (;@2;)
        local.get 1
        local.get 0
        i32.load16_u offset=90
        i32.store16 offset=18
      end
      local.get 2
      i32.load offset=52
      local.set 0
      local.get 2
      i32.load offset=64
      local.set 3
      local.get 2
      i32.load offset=60
      local.set 5
      local.get 1
      local.get 2
      i32.load offset=56
      i32.store offset=32
      local.get 1
      local.get 5
      i32.store offset=28
      local.get 1
      local.get 3
      i32.store offset=24
      local.get 1
      local.get 0
      i32.store offset=20
    end
    block  ;; label = @1
      i32.const 1853540
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1853540
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 12
      call $allocate_or_abort_207
      local.tee 0
      i32.const 0
      i32.store offset=8
      local.get 0
      i32.const 0
      i32.store8 offset=4
      local.get 0
      i32.const 1
      i32.store
      i32.const 1853536
      local.get 0
      i32.store
      i32.const 1853540
      i32.const 257
      i32.store16 align=1
    end
    i32.const 1853536
    i32.load
    local.tee 0
    i32.const 1
    i32.atomic.rmw.add
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 0
      i32.const 1
      call $fn_255
    end
    local.get 4
    i32.const 32
    i32.add
    global.set 0
    local.get 1)
  ;; Function 10162
  ;; Public source: sk_ft_stream_io(FT_StreamRec_*, unsigned long, unsigned char*, unsigned long) | src/ports/SkFontHost_FreeType.cpp | match: exact
  ;; Initial table slot: 2068
  (func $fn_10162 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=12
      local.tee 0
      local.get 1
      local.get 0
      i32.load
      i32.load offset=32
      call_indirect (type 3)
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 2
      local.get 3
      local.get 0
      i32.load
      i32.load offset=8
      call_indirect (type 5)
      local.set 4
    end
    local.get 4)
  ;; Function 10163
  ;; Public source: sk_ft_realloc(FT_MemoryRec_*, long, long, void*) | src/ports/SkFontHost_FreeType.cpp | match: exact
  ;; Initial table slot: 2072
  (func $fn_10163 (type 8) (param i32 i32 i32 i32) (result i32)
    local.get 3
    local.get 2
    call $fn_588)
  ;; Function 10164
  ;; Public source: sk_ft_alloc(FT_MemoryRec_*, long) | src/ports/SkFontHost_FreeType.cpp | match: exact
  ;; Initial table slot: 2070
  (func $fn_10164 (type 3) (param i32 i32) (result i32)
    local.get 1
    i32.const 0
    call $fn_313)
  ;; Function 10165
  ;; Public source: SkOTUtils::LocalizedStrings_NameTable::~LocalizedStrings_NameTable() | match: likely
  ;; Initial table slot: 2065
  (func $fn_10165 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.load offset=16
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=16
    local.get 0
    i32.const 927880
    i32.store
    local.get 1
    if  ;; label = @1
      local.get 1
      call $free
    end
    local.get 0
    call $free)
  ;; Function 10166
  ;; Public source: SkOTUtils::LocalizedStrings_NameTable::~LocalizedStrings_NameTable() | src/sfnt/SkOTUtils.cpp | match: exact
  ;; Initial table slot: 2064
  (func $fn_10166 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=16
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=16
    local.get 0
    i32.const 927880
    i32.store
    local.get 1
    if  ;; label = @1
      local.get 1
      call $free
    end
    local.get 0)
  ;; Function 10167
  ;; Public source: SkOTUtils::LocalizedStrings_NameTable::next(SkTypeface::LocalizedString*) | src/sfnt/SkOTUtils.cpp | match: close
  ;; Initial table slot: 2066
  (func $fn_10167 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 15
    global.set 0
    local.get 1
    i32.const 4
    i32.add
    local.set 22
    local.get 0
    i32.const 20
    i32.add
    local.set 10
    local.get 15
    i32.const 8
    i32.add
    local.set 16
    loop  ;; label = @1
      local.get 15
      i32.const 4
      i32.add
      local.tee 9
      i32.const 1853300
      i32.store
      local.get 16
      i32.const 1853300
      i32.store
      block (result i32)  ;; label = @2
        i32.const 0
        local.set 18
        block  ;; label = @3
          local.get 10
          i32.load offset=4
          local.tee 6
          i32.const 6
          i32.lt_u
          br_if 0 (;@3;)
          local.get 6
          local.get 10
          i32.load
          local.tee 8
          i32.load16_u offset=4 align=1
          local.tee 2
          i32.const 8
          i32.shl
          local.get 2
          i32.const 8
          i32.shr_u
          i32.or
          i32.const 65535
          i32.and
          local.tee 11
          i32.lt_u
          br_if 0 (;@3;)
          local.get 8
          i32.const 6
          i32.add
          local.set 12
          local.get 8
          i32.load16_u align=1
          local.set 23
          local.get 6
          i32.const 6
          i32.sub
          local.tee 19
          i32.const 12
          i32.div_u
          local.tee 2
          local.get 8
          i32.load16_u offset=2 align=1
          local.tee 3
          i32.const 8
          i32.shl
          local.get 3
          i32.const 8
          i32.shr_u
          i32.or
          i32.const 65535
          i32.and
          local.tee 20
          local.get 2
          local.get 20
          i32.lt_u
          select
          local.set 2
          local.get 10
          i32.load offset=8
          local.set 3
          block  ;; label = @4
            local.get 10
            i32.load offset=12
            local.tee 4
            i32.const -1
            i32.ne
            if  ;; label = @5
              local.get 3
              local.get 2
              local.get 2
              local.get 3
              i32.lt_u
              select
              local.set 24
              loop  ;; label = @6
                local.get 3
                local.get 24
                i32.eq
                br_if 3 (;@3;)
                local.get 12
                local.get 3
                i32.const 12
                i32.mul
                i32.add
                local.tee 2
                i32.load16_u offset=10 align=1
                local.set 7
                local.get 2
                i32.load16_u offset=8 align=1
                local.set 13
                local.get 2
                i32.load16_u offset=4 align=1
                local.set 17
                local.get 2
                i32.load16_u offset=2 align=1
                local.set 5
                local.get 2
                i32.load16_u align=1
                local.set 14
                local.get 2
                i32.load16_u offset=6 align=1
                local.set 2
                local.get 10
                local.get 3
                i32.const 1
                i32.add
                local.tee 3
                i32.store offset=8
                local.get 2
                local.get 4
                i32.ne
                br_if 0 (;@6;)
              end
              br 1 (;@4;)
            end
            local.get 2
            local.get 3
            i32.le_u
            br_if 1 (;@3;)
            local.get 12
            local.get 3
            i32.const 12
            i32.mul
            i32.add
            local.tee 4
            i32.load16_u offset=10 align=1
            local.set 7
            local.get 4
            i32.load16_u offset=8 align=1
            local.set 13
            local.get 4
            i32.load16_u offset=6 align=1
            local.set 2
            local.get 4
            i32.load16_u offset=4 align=1
            local.set 17
            local.get 4
            i32.load16_u offset=2 align=1
            local.set 5
            local.get 4
            i32.load16_u align=1
            local.set 14
            local.get 10
            local.get 3
            i32.const 1
            i32.add
            i32.store offset=8
          end
          local.get 9
          local.get 2
          i32.store16 offset=8
          local.get 7
          i32.const 8
          i32.shl
          local.get 7
          i32.const 65280
          i32.and
          i32.const 8
          i32.shr_u
          i32.or
          i32.const 65535
          i32.and
          local.tee 3
          local.get 13
          i32.const 8
          i32.shl
          local.get 13
          i32.const 65280
          i32.and
          i32.const 8
          i32.shr_u
          i32.or
          i32.const 65535
          i32.and
          local.tee 2
          i32.add
          local.get 6
          local.get 11
          i32.sub
          i32.gt_u
          br_if 0 (;@3;)
          local.get 8
          local.get 11
          i32.add
          local.tee 13
          local.get 3
          i32.add
          local.set 4
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 14
                    i32.const 24
                    i32.rotl
                    br_table 1 (;@7;) 2 (;@6;) 1 (;@7;) 0 (;@8;) 3 (;@5;)
                  end
                  local.get 5
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 5
                  i32.const 256
                  i32.eq
                  br_if 0 (;@7;)
                  local.get 5
                  i32.const 2560
                  i32.ne
                  br_if 2 (;@5;)
                end
                local.get 9
                call $fn_1375
                loop  ;; label = @7
                  local.get 2
                  local.set 5
                  local.get 4
                  local.set 8
                  i32.const 65533
                  local.set 7
                  i32.const 0
                  local.set 2
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 5
                      br_table 5 (;@4;) 1 (;@8;) 0 (;@9;)
                    end
                    local.get 5
                    i32.const 2
                    i32.sub
                    local.set 3
                    local.get 8
                    i32.const 2
                    i32.add
                    local.set 4
                    local.get 8
                    i32.load16_u align=1
                    local.tee 6
                    i32.const 8
                    i32.shl
                    local.get 6
                    i32.const 8
                    i32.shr_u
                    i32.or
                    local.tee 6
                    i32.const 64512
                    i32.and
                    local.tee 14
                    i32.const 56320
                    i32.eq
                    if  ;; label = @9
                      local.get 3
                      local.set 2
                      local.get 9
                      i32.const 65533
                      call $fn_1531
                      br 2 (;@7;)
                    end
                    local.get 6
                    i32.const 65535
                    i32.and
                    local.set 6
                    local.get 14
                    i32.const 55296
                    i32.eq
                    if  ;; label = @9
                      local.get 3
                      i32.const 2
                      i32.lt_u
                      br_if 1 (;@8;)
                      local.get 3
                      local.set 2
                      local.get 4
                      i32.load16_u align=1
                      local.tee 3
                      i32.const 8
                      i32.shl
                      local.get 3
                      i32.const 8
                      i32.shr_u
                      i32.or
                      local.tee 3
                      i32.const 64512
                      i32.and
                      i32.const 56320
                      i32.ne
                      br_if 1 (;@8;)
                      local.get 5
                      i32.const 4
                      i32.sub
                      local.set 2
                      local.get 8
                      i32.const 4
                      i32.add
                      local.set 4
                      local.get 9
                      local.get 3
                      i32.const 65535
                      i32.and
                      local.get 6
                      i32.const 10
                      i32.shl
                      i32.add
                      i32.const 56613888
                      i32.sub
                      call $fn_1531
                      br 2 (;@7;)
                    end
                    local.get 3
                    local.set 2
                    local.get 6
                    local.set 7
                  end
                  local.get 9
                  local.get 7
                  call $fn_1531
                  br 0 (;@7;)
                end
                unreachable
              end
              local.get 5
              br_if 0 (;@5;)
              i32.const 0
              local.set 3
              local.get 9
              call $fn_1375
              local.get 2
              if  ;; label = @6
                loop  ;; label = @7
                  local.get 3
                  local.get 4
                  i32.add
                  i32.load8_s
                  local.tee 5
                  i32.const 255
                  i32.and
                  local.set 7
                  local.get 9
                  local.get 5
                  i32.const 0
                  i32.lt_s
                  if (result i32)  ;; label = @8
                    local.get 7
                    i32.const 1
                    i32.shl
                    i32.const 315912
                    i32.add
                    i32.load16_u
                  else
                    local.get 7
                  end
                  call $fn_1531
                  local.get 3
                  i32.const 1
                  i32.add
                  local.tee 3
                  local.get 2
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              br 1 (;@4;)
            end
            local.get 9
            call $fn_1375
          end
          local.get 17
          i32.const 8
          i32.shl
          local.get 17
          i32.const 65280
          i32.and
          i32.const 8
          i32.shr_u
          i32.or
          local.set 4
          block  ;; label = @4
            block  ;; label = @5
              local.get 23
              i32.const 256
              i32.ne
              br_if 0 (;@5;)
              local.get 4
              i32.extend16_s
              i32.const 0
              i32.ge_s
              br_if 0 (;@5;)
              local.get 19
              local.get 20
              i32.const 12
              i32.mul
              local.tee 2
              i32.lt_u
              br_if 2 (;@3;)
              local.get 19
              local.get 2
              i32.sub
              local.tee 3
              i32.const 2
              i32.lt_u
              br_if 2 (;@3;)
              local.get 4
              i32.const 32767
              i32.and
              local.tee 7
              local.get 2
              local.get 12
              i32.add
              local.tee 2
              i32.load16_u align=1
              local.tee 5
              i32.const 8
              i32.shl
              local.get 5
              i32.const 8
              i32.shr_u
              i32.or
              i32.const 65535
              i32.and
              i32.ge_u
              br_if 0 (;@5;)
              local.get 3
              i32.const 2
              i32.sub
              local.get 7
              i32.const 2
              i32.shl
              local.tee 3
              i32.const 4
              i32.add
              i32.lt_u
              br_if 2 (;@3;)
              local.get 10
              i32.load offset=4
              local.get 2
              i32.const 2
              i32.add
              local.get 3
              i32.add
              local.tee 2
              i32.load16_u align=1
              local.tee 3
              i32.const 8
              i32.shl
              local.get 3
              i32.const 8
              i32.shr_u
              i32.or
              i32.const 65535
              i32.and
              local.tee 3
              local.get 11
              i32.add
              local.get 2
              i32.load16_u offset=2 align=1
              local.tee 2
              i32.const 8
              i32.shl
              local.get 2
              i32.const 8
              i32.shr_u
              i32.or
              i32.const 65535
              i32.and
              local.tee 2
              i32.add
              i32.lt_u
              br_if 2 (;@3;)
              local.get 2
              local.get 13
              i32.add
              local.set 2
              local.get 9
              i32.const 4
              i32.add
              local.tee 11
              call $fn_1375
              loop  ;; label = @6
                block  ;; label = @7
                  local.get 3
                  local.set 5
                  local.get 2
                  local.set 8
                  i32.const 65533
                  local.set 7
                  i32.const 0
                  local.set 3
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 5
                      br_table 2 (;@7;) 1 (;@8;) 0 (;@9;)
                    end
                    local.get 5
                    i32.const 2
                    i32.sub
                    local.set 4
                    local.get 8
                    i32.const 2
                    i32.add
                    local.set 2
                    local.get 8
                    i32.load16_u align=1
                    local.tee 6
                    i32.const 8
                    i32.shl
                    local.get 6
                    i32.const 8
                    i32.shr_u
                    i32.or
                    local.tee 6
                    i32.const 64512
                    i32.and
                    local.tee 12
                    i32.const 56320
                    i32.eq
                    if  ;; label = @9
                      local.get 4
                      local.set 3
                      local.get 11
                      i32.const 65533
                      call $fn_1531
                      br 3 (;@6;)
                    end
                    local.get 6
                    i32.const 65535
                    i32.and
                    local.set 6
                    local.get 12
                    i32.const 55296
                    i32.eq
                    if  ;; label = @9
                      local.get 4
                      i32.const 2
                      i32.lt_u
                      br_if 1 (;@8;)
                      local.get 4
                      local.set 3
                      local.get 2
                      i32.load16_u align=1
                      local.tee 4
                      i32.const 8
                      i32.shl
                      local.get 4
                      i32.const 8
                      i32.shr_u
                      i32.or
                      local.tee 4
                      i32.const 64512
                      i32.and
                      i32.const 56320
                      i32.ne
                      br_if 1 (;@8;)
                      local.get 5
                      i32.const 4
                      i32.sub
                      local.set 3
                      local.get 8
                      i32.const 4
                      i32.add
                      local.set 2
                      local.get 11
                      local.get 4
                      i32.const 65535
                      i32.and
                      local.get 6
                      i32.const 10
                      i32.shl
                      i32.add
                      i32.const 56613888
                      i32.sub
                      call $fn_1531
                      br 3 (;@6;)
                    end
                    local.get 4
                    local.set 3
                    local.get 6
                    local.set 7
                  end
                  local.get 11
                  local.get 7
                  call $fn_1531
                  br 1 (;@6;)
                end
              end
              br 1 (;@4;)
            end
            i32.const 338
            local.set 3
            i32.const 0
            local.set 2
            local.get 4
            i32.const 65535
            i32.and
            local.set 5
            loop  ;; label = @5
              local.get 3
              local.get 2
              i32.sub
              i32.const 1
              i32.shr_s
              local.get 2
              i32.add
              local.tee 7
              i32.const 1
              i32.add
              local.get 2
              local.get 7
              i32.const 3
              i32.shl
              i32.const 925152
              i32.add
              i32.load16_u
              local.get 5
              i32.lt_u
              local.tee 8
              select
              local.tee 2
              local.get 3
              local.get 7
              local.get 8
              select
              local.tee 3
              i32.lt_s
              br_if 0 (;@5;)
            end
            i32.const -2
            local.get 3
            i32.sub
            local.get 3
            i32.const -1
            i32.const 0
            local.get 4
            i32.const 65535
            i32.and
            local.tee 2
            local.get 3
            i32.const 3
            i32.shl
            i32.const 925152
            i32.add
            i32.load16_u
            local.tee 4
            i32.lt_u
            select
            i32.xor
            local.get 2
            local.get 4
            i32.gt_u
            select
            local.tee 2
            i32.const 0
            i32.ge_s
            if  ;; label = @5
              local.get 9
              i32.const 4
              i32.add
              local.get 2
              i32.const 3
              i32.shl
              i32.const 925152
              i32.add
              i32.load offset=4
              call $fn_382
              br 1 (;@4;)
            end
            local.get 9
            i32.const 4
            i32.add
            i32.const 64149
            call $fn_382
          end
          i32.const 1
          local.set 18
        end
        local.get 18
        if  ;; label = @3
          local.get 1
          local.get 9
          call $fn_550
          local.get 22
          local.get 16
          call $fn_550
          i32.const 0
          local.set 2
          i32.const 1
          br 1 (;@2;)
        end
        i32.const 0
        local.set 2
        i32.const 0
        local.get 0
        i32.load offset=12
        i32.const 1
        i32.add
        local.tee 3
        local.get 0
        i32.load offset=8
        i32.eq
        br_if 0 (;@2;)
        drop
        local.get 0
        local.get 3
        i32.store offset=12
        i32.const 1
        local.set 2
        local.get 0
        local.get 0
        i32.load offset=4
        local.get 3
        i32.const 1
        i32.shl
        i32.add
        i32.load16_u
        i32.store offset=32
        local.get 0
        i32.const 0
        i32.store offset=28
        local.get 21
      end
      local.set 21
      local.get 16
      call $fn_209
      drop
      local.get 9
      call $fn_209
      drop
      local.get 2
      br_if 0 (;@1;)
    end
    local.get 15
    i32.const 16
    i32.add
    global.set 0
    local.get 21
    i32.const 1
    i32.and)
  ;; Function 10168
  ;; Public source: SkBBoxHierarchy::insert(SkRect const*, SkBBoxHierarchy::Metadata const*, int) | src/core/SkBBHFactory.cpp | match: exact
  ;; Initial table slot: 2058
  (func $fn_10168 (type 6) (param i32 i32 i32 i32)
    local.get 0
    local.get 1
    local.get 3
    local.get 0
    i32.load
    i32.load offset=12
    call_indirect (type 4))
  ;; Function 10169
  ;; Public source: SkRTree::~SkRTree() | match: likely
  ;; Initial table slot: 2056
  (func $fn_10169 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.const 925104
    i32.store
    local.get 0
    i32.load offset=32
    local.tee 1
    if  ;; label = @1
      local.get 0
      local.get 1
      i32.store offset=36
      local.get 0
      i32.load offset=40
      drop
      local.get 1
      call $free
    end
    local.get 0
    call $free)
  ;; Function 10170
  ;; Public source: SkRTree::~SkRTree() | src/core/SkRTree.cpp | match: exact
  ;; Initial table slot: 2055
  (func $fn_10170 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 925104
    i32.store
    local.get 0
    i32.load offset=32
    local.tee 1
    if  ;; label = @1
      local.get 0
      local.get 1
      i32.store offset=36
      local.get 0
      i32.load offset=40
      drop
      local.get 1
      call $free
    end
    local.get 0)
  ;; Function 10171
  ;; Public source: SkRTree::bytesUsed() const | src/core/SkRTree.cpp | match: exact
  ;; Initial table slot: 2060
  (func $fn_10171 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=40
    local.get 0
    i32.load offset=32
    i32.sub
    i32.const 44
    i32.add)
  ;; Function 10172
  ;; Public source: SkRTree::search(SkRect const&, std::__2::vector<int, std::__2::allocator<int>>*) const | src/core/SkRTree.cpp | match: exact
  ;; Initial table slot: 2059
  (func $fn_10172 (type 4) (param i32 i32 i32)
    (local v128)
    block  ;; label = @1
      local.get 0
      i32.load offset=8
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      v128.load64_zero offset=16 align=4
      local.get 1
      v128.load64_zero align=4
      f32x4.pmax
      local.get 0
      v128.load64_zero offset=24 align=4
      local.get 1
      v128.load64_zero offset=8 align=4
      f32x4.pmin
      f32x4.lt
      local.tee 3
      i64x2.extract_lane 0
      local.get 3
      i64x2.extend_low_i32x4_s
      i64x2.extract_lane 1
      i64.and
      i32.wrap_i64
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load offset=12
      local.get 1
      local.get 2
      call $fn_5510
    end)
  ;; Function 10173
  ;; Public source: SkRTree::insert(SkRect const*, int) | src/core/SkRTree.cpp | match: exact
  ;; Initial table slot: 2057
  (func $fn_10173 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    i32.const 0
    i32.store offset=28
    local.get 5
    i64.const 0
    i64.store offset=20 align=4
    block  ;; label = @1
      local.get 2
      if (result i32)  ;; label = @2
        local.get 2
        i32.const 214748365
        i32.ge_u
        br_if 1 (;@1;)
        local.get 5
        local.get 2
        i32.const 20
        i32.mul
        local.tee 3
        call $allocate_or_abort_207
        local.tee 4
        i32.store offset=24
        local.get 5
        local.get 4
        i32.store offset=20
        local.get 5
        local.get 3
        local.get 4
        i32.add
        i32.store offset=28
        i32.const 0
        local.set 3
        block  ;; label = @3
          loop  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 1
                local.get 3
                i32.const 4
                i32.shl
                i32.add
                local.tee 6
                f32.load
                local.get 6
                f32.load offset=8
                f32.lt
                i32.eqz
                br_if 0 (;@6;)
                local.get 6
                f32.load offset=4
                local.get 6
                f32.load offset=12
                f32.lt
                i32.eqz
                br_if 0 (;@6;)
                local.get 5
                local.get 6
                v128.load align=4
                v128.store align=8
                block  ;; label = @7
                  local.get 5
                  i32.load offset=28
                  local.tee 9
                  local.get 4
                  i32.gt_u
                  if  ;; label = @8
                    local.get 4
                    local.get 3
                    i32.store
                    local.get 4
                    local.get 5
                    v128.load align=8
                    v128.store offset=4 align=4
                    local.get 4
                    i32.const 20
                    i32.add
                    local.set 4
                    br 1 (;@7;)
                  end
                  local.get 4
                  local.get 5
                  i32.load offset=20
                  local.tee 7
                  i32.sub
                  local.tee 4
                  i32.const 20
                  i32.div_s
                  i32.const 1
                  i32.add
                  local.tee 8
                  i32.const 214748365
                  i32.ge_u
                  br_if 6 (;@1;)
                  local.get 4
                  i32.const 214748364
                  local.get 9
                  local.get 7
                  i32.sub
                  i32.const 20
                  i32.div_s
                  local.tee 9
                  i32.const 1
                  i32.shl
                  local.tee 10
                  local.get 8
                  local.get 8
                  local.get 10
                  i32.lt_u
                  select
                  local.get 9
                  i32.const 107374182
                  i32.ge_u
                  select
                  local.tee 8
                  if (result i32)  ;; label = @8
                    local.get 8
                    i32.const 214748365
                    i32.ge_u
                    br_if 3 (;@5;)
                    local.get 8
                    i32.const 20
                    i32.mul
                    call $allocate_or_abort_207
                  else
                    i32.const 0
                  end
                  local.tee 10
                  i32.add
                  local.tee 9
                  local.get 3
                  i32.store
                  local.get 9
                  local.get 6
                  v128.load align=4
                  v128.store offset=4 align=4
                  local.get 9
                  local.get 4
                  i32.const -20
                  i32.div_s
                  i32.const 20
                  i32.mul
                  i32.add
                  local.set 6
                  local.get 4
                  if  ;; label = @8
                    local.get 6
                    local.get 7
                    local.get 4
                    memory.copy
                  end
                  local.get 5
                  local.get 10
                  local.get 8
                  i32.const 20
                  i32.mul
                  i32.add
                  i32.store offset=28
                  local.get 5
                  local.get 6
                  i32.store offset=20
                  local.get 9
                  i32.const 20
                  i32.add
                  local.set 4
                  local.get 7
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 7
                  call $free
                end
                local.get 5
                local.get 4
                i32.store offset=24
              end
              local.get 2
              local.get 3
              i32.const 1
              i32.add
              local.tee 3
              i32.ne
              br_if 1 (;@4;)
              br 2 (;@3;)
            end
          end
          call $fn_237
          unreachable
        end
        local.get 5
        i32.load offset=20
      else
        i32.const 0
      end
      local.set 3
      local.get 0
      local.get 4
      local.get 3
      i32.sub
      i32.const 20
      i32.div_s
      local.tee 1
      i32.store offset=8
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 1
                br_table 2 (;@4;) 0 (;@6;) 1 (;@5;)
              end
              block  ;; label = @6
                local.get 0
                i32.load offset=40
                local.tee 6
                local.get 0
                i32.load offset=32
                local.tee 1
                i32.ne
                br_if 0 (;@6;)
                local.get 0
                i32.load offset=36
                local.set 2
                i32.const 224
                call $allocate_or_abort_207
                local.tee 7
                local.get 2
                local.get 1
                i32.sub
                local.tee 2
                i32.add
                local.tee 8
                local.get 2
                i32.const -224
                i32.div_s
                i32.const 224
                i32.mul
                i32.add
                local.set 4
                local.get 2
                if  ;; label = @7
                  local.get 4
                  local.get 1
                  local.get 2
                  memory.copy
                end
                local.get 0
                local.get 7
                i32.const 224
                i32.add
                i32.store offset=40
                local.get 0
                local.get 8
                i32.store offset=36
                local.get 0
                local.get 4
                i32.store offset=32
                local.get 6
                i32.eqz
                br_if 0 (;@6;)
                local.get 1
                call $free
              end
              local.get 0
              i32.const 0
              call $fn_5512
              local.tee 1
              i32.const 1
              i32.store16
              local.get 1
              local.get 3
              v128.load align=4
              v128.store offset=4 align=4
              local.get 1
              local.get 3
              i32.load offset=16
              i32.store offset=20
              local.get 0
              local.get 1
              i32.store offset=12
              local.get 0
              local.get 3
              v128.load offset=4 align=4
              v128.store offset=16 align=4
              br 2 (;@3;)
            end
            loop  ;; label = @5
              block  ;; label = @6
                i32.const 1
                local.set 2
                block  ;; label = @7
                  local.get 1
                  i32.const 0
                  i32.le_s
                  if  ;; label = @8
                    i32.const 0
                    local.set 2
                    br 1 (;@7;)
                  end
                  local.get 1
                  i32.const 1
                  i32.sub
                  local.tee 3
                  i32.const 10
                  local.get 1
                  i32.const 11
                  i32.rem_u
                  local.tee 4
                  i32.const 4
                  i32.add
                  local.get 4
                  i32.const 6
                  i32.sub
                  i32.const -5
                  i32.lt_u
                  select
                  local.tee 4
                  local.get 3
                  local.get 4
                  i32.lt_u
                  select
                  i32.const 1
                  i32.add
                  local.tee 3
                  local.get 1
                  i32.ge_u
                  br_if 1 (;@6;)
                  loop  ;; label = @8
                    local.get 2
                    i32.const 1
                    i32.add
                    local.set 2
                    i32.const 10
                    local.get 3
                    i32.const -1
                    i32.xor
                    local.get 1
                    local.get 3
                    i32.const 1
                    i32.add
                    local.tee 3
                    local.get 1
                    local.get 3
                    i32.gt_s
                    select
                    i32.add
                    local.tee 4
                    local.get 4
                    i32.const 10
                    i32.ge_u
                    select
                    local.get 3
                    i32.add
                    local.tee 3
                    local.get 1
                    i32.lt_s
                    br_if 0 (;@8;)
                  end
                end
                local.get 2
                local.get 11
                i32.add
                local.set 11
                local.get 2
                local.set 1
                br 1 (;@5;)
              end
            end
            block  ;; label = @5
              local.get 11
              i32.const 2
              i32.add
              local.tee 2
              local.get 0
              i32.load offset=40
              local.get 0
              i32.load offset=32
              local.tee 1
              i32.sub
              i32.const 224
              i32.div_s
              i32.le_u
              br_if 0 (;@5;)
              local.get 2
              i32.const 19173962
              i32.ge_u
              br_if 4 (;@1;)
              local.get 0
              i32.load offset=36
              local.set 3
              local.get 2
              i32.const 224
              i32.mul
              local.tee 4
              call $allocate_or_abort_207
              local.tee 6
              local.get 3
              local.get 1
              i32.sub
              local.tee 2
              i32.add
              local.tee 7
              local.get 2
              i32.const -224
              i32.div_s
              i32.const 224
              i32.mul
              i32.add
              local.set 3
              local.get 2
              if  ;; label = @6
                local.get 3
                local.get 1
                local.get 2
                memory.copy
              end
              local.get 0
              local.get 4
              local.get 6
              i32.add
              i32.store offset=40
              local.get 0
              local.get 7
              i32.store offset=36
              local.get 0
              local.get 3
              i32.store offset=32
              local.get 1
              i32.eqz
              br_if 0 (;@5;)
              local.get 1
              call $free
            end
            local.get 5
            local.get 0
            local.get 5
            i32.const 20
            i32.add
            i32.const 0
            call $fn_5511
            local.get 0
            local.get 5
            i32.load offset=16
            i32.store offset=28
            local.get 0
            local.get 5
            v128.load align=4
            v128.store offset=12 align=4
            local.get 5
            i32.load offset=20
            local.set 3
          end
          local.get 3
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 5
        local.get 3
        i32.store offset=24
        local.get 5
        i32.load offset=28
        drop
        local.get 3
        call $free
      end
      local.get 5
      i32.const 32
      i32.add
      global.set 0
      return
    end
    call $fn_225
    unreachable)
  ;; Function 10174
  ;; Public source: std::__2::__function::__func<(anonymous namespace)::colrv1_traverse_paint_bounds(SkMatrix*, SkRect*, FT_FaceRec_*, FT_Opaque_Paint_, skia_private::THashSet<FT_Opaque_Paint_, (anonymous namespace)::OpaquePaintHasher>*)::$_1, std::__2::allocator<(anonymous namespace)::colrv1_traverse_paint_bounds(SkMatrix*, SkRect*, FT_FaceRec_*, FT_Opaque_Paint_, skia_private::THashSet<FT_Opaque_Paint_, (anonymous namespace)::OpaquePaintHasher>*)::$_1>, void ()>::operator()() | src/ports/SkFontHost_FreeType_common.cpp | match: exact
  ;; Initial table slot: 2054
  (func $fn_10174 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.load offset=4
    i32.load
    local.tee 1
    local.get 0
    i32.load offset=8
    local.tee 0
    v128.load align=4
    v128.store align=4
    local.get 1
    local.get 0
    i64.load offset=32 align=4
    i64.store offset=32 align=4
    local.get 1
    local.get 0
    v128.load offset=16 align=4
    v128.store offset=16 align=4)
  ;; Function 10175
  ;; Initial table slot: 2051
  (func $fn_10175 (type 2) (param i32 i32)
    local.get 1
    i32.const 925068
    i32.store
    local.get 1
    local.get 0
    i64.load offset=4 align=4
    i64.store offset=4 align=4)
  ;; Function 10176
  ;; Public source: SkMatrix::Affine_vpts(SkMatrix const&, SkPoint*, SkPoint const*, int) | src/core/SkMatrix.cpp | match: exact
  ;; Initial table slot: 9
  (func $fn_10176 (type 6) (param i32 i32 i32 i32)
    (local v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=12
      local.set 17
      local.get 0
      f32.load offset=4
      local.set 19
      local.get 0
      f32.load offset=16
      local.set 18
      local.get 0
      f32.load
      local.set 20
      local.get 0
      f32.load offset=20
      local.set 21
      local.get 0
      f32.load offset=8
      local.set 22
      block  ;; label = @2
        local.get 3
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 1
          local.set 0
          local.get 2
          local.set 3
          br 1 (;@2;)
        end
        local.get 3
        i32.const 1
        i32.and
        local.get 3
        i32.const 1
        i32.shr_u
        local.set 29
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 3
              i32.const 8
              i32.lt_u
              br_if 0 (;@5;)
              local.get 2
              local.get 29
              i32.const 4
              i32.shl
              local.tee 0
              i32.add
              local.get 1
              i32.gt_u
              local.get 2
              local.get 0
              local.get 1
              i32.add
              i32.lt_u
              i32.and
              br_if 0 (;@5;)
              local.get 2
              local.get 29
              i32.const 1073741820
              i32.and
              local.tee 27
              i32.const 4
              i32.shl
              local.tee 0
              i32.add
              local.set 3
              local.get 0
              local.get 1
              i32.add
              local.set 0
              local.get 21
              f32x4.splat
              local.set 11
              local.get 22
              f32x4.splat
              local.set 12
              local.get 17
              f32x4.splat
              local.set 13
              local.get 19
              f32x4.splat
              local.set 14
              local.get 18
              f32x4.splat
              local.set 15
              local.get 20
              f32x4.splat
              local.set 16
              loop  ;; label = @6
                local.get 1
                local.get 30
                i32.const 4
                i32.shl
                local.tee 28
                i32.add
                local.tee 31
                local.get 12
                local.get 16
                local.get 2
                local.get 28
                i32.add
                local.tee 28
                v128.load align=1
                local.tee 5
                local.get 28
                v128.load offset=16 align=1
                local.tee 4
                i8x16.shuffle 0 1 2 3 16 17 18 19 0 1 2 3 0 1 2 3
                local.get 28
                v128.load offset=32 align=1
                local.tee 7
                local.get 28
                v128.load offset=48 align=1
                local.tee 8
                i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 16 17 18 19
                i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
                local.tee 6
                f32x4.mul
                local.get 14
                local.get 5
                local.get 4
                i8x16.shuffle 4 5 6 7 20 21 22 23 0 1 2 3 0 1 2 3
                local.get 7
                local.get 8
                i8x16.shuffle 0 1 2 3 0 1 2 3 4 5 6 7 20 21 22 23
                i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
                local.tee 9
                f32x4.mul
                f32x4.add
                f32x4.add
                local.tee 10
                local.get 11
                local.get 13
                local.get 6
                f32x4.mul
                local.get 15
                local.get 9
                f32x4.mul
                f32x4.add
                f32x4.add
                local.tee 6
                i8x16.shuffle 8 9 10 11 24 25 26 27 0 1 2 3 0 1 2 3
                local.get 12
                local.get 16
                local.get 5
                local.get 4
                i8x16.shuffle 8 9 10 11 24 25 26 27 0 1 2 3 0 1 2 3
                local.get 7
                local.get 8
                i8x16.shuffle 0 1 2 3 0 1 2 3 8 9 10 11 24 25 26 27
                i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
                local.tee 9
                f32x4.mul
                local.get 14
                local.get 5
                local.get 4
                i8x16.shuffle 12 13 14 15 28 29 30 31 0 1 2 3 0 1 2 3
                local.get 7
                local.get 8
                i8x16.shuffle 0 1 2 3 0 1 2 3 12 13 14 15 28 29 30 31
                i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
                local.tee 4
                f32x4.mul
                f32x4.add
                f32x4.add
                local.tee 5
                local.get 11
                local.get 13
                local.get 9
                f32x4.mul
                local.get 15
                local.get 4
                f32x4.mul
                f32x4.add
                f32x4.add
                local.tee 4
                i8x16.shuffle 0 1 2 3 0 1 2 3 8 9 10 11 24 25 26 27
                i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
                v128.store offset=32 align=1
                local.get 31
                local.get 10
                local.get 6
                i8x16.shuffle 12 13 14 15 28 29 30 31 0 1 2 3 0 1 2 3
                local.get 5
                local.get 4
                i8x16.shuffle 0 1 2 3 0 1 2 3 12 13 14 15 28 29 30 31
                i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
                v128.store offset=48 align=1
                local.get 31
                local.get 10
                local.get 6
                i8x16.shuffle 0 1 2 3 16 17 18 19 0 1 2 3 0 1 2 3
                local.get 5
                local.get 4
                i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 16 17 18 19
                i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
                v128.store align=1
                local.get 31
                local.get 10
                local.get 6
                i8x16.shuffle 4 5 6 7 20 21 22 23 0 1 2 3 0 1 2 3
                local.get 5
                local.get 4
                i8x16.shuffle 0 1 2 3 0 1 2 3 4 5 6 7 20 21 22 23
                i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
                v128.store offset=16 align=1
                local.get 30
                i32.const 4
                i32.add
                local.tee 30
                local.get 27
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 27
              local.get 29
              i32.eq
              br_if 2 (;@3;)
              br 1 (;@4;)
            end
            local.get 1
            local.set 0
            local.get 2
            local.set 3
          end
          loop  ;; label = @4
            local.get 3
            f32.load align=1
            local.set 23
            local.get 3
            f32.load offset=4 align=1
            local.set 24
            local.get 0
            local.get 21
            local.get 17
            local.get 3
            f32.load offset=8 align=1
            local.tee 25
            f32.mul
            local.get 18
            local.get 3
            f32.load offset=12 align=1
            local.tee 26
            f32.mul
            f32.add
            f32.add
            f32.store offset=12 align=1
            local.get 0
            local.get 22
            local.get 20
            local.get 25
            f32.mul
            local.get 19
            local.get 26
            f32.mul
            f32.add
            f32.add
            f32.store offset=8 align=1
            local.get 0
            local.get 21
            local.get 17
            local.get 23
            f32.mul
            local.get 18
            local.get 24
            f32.mul
            f32.add
            f32.add
            f32.store offset=4 align=1
            local.get 0
            local.get 22
            local.get 20
            local.get 23
            f32.mul
            local.get 19
            local.get 24
            f32.mul
            f32.add
            f32.add
            f32.store align=1
            local.get 0
            i32.const 16
            i32.add
            local.set 0
            local.get 3
            i32.const 16
            i32.add
            local.set 3
            local.get 27
            i32.const 1
            i32.add
            local.tee 27
            local.get 29
            i32.ne
            br_if 0 (;@4;)
          end
        end
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 0
      local.get 21
      local.get 17
      local.get 3
      f32.load align=1
      local.tee 17
      f32.mul
      local.get 18
      local.get 3
      f32.load offset=4 align=1
      local.tee 18
      f32.mul
      f32.add
      f32.add
      f32.store offset=4 align=1
      local.get 0
      local.get 22
      local.get 20
      local.get 17
      f32.mul
      local.get 19
      local.get 18
      f32.mul
      f32.add
      f32.add
      f32.store align=1
    end)
  ;; Function 10177
  ;; Initial table slot: 2050
  (func $fn_10177 (type 1) (param i32) (result i32)
    (local i32)
    i32.const 12
    call $allocate_or_abort_207
    local.tee 1
    i32.const 925068
    i32.store
    local.get 1
    local.get 0
    i64.load offset=4 align=4
    i64.store offset=4 align=4
    local.get 1)
  ;; Function 10178
  ;; Initial table slot: 2045
  (func $fn_10178 (type 2) (param i32 i32)
    local.get 1
    i32.const 925032
    i32.store
    local.get 1
    local.get 0
    i64.load offset=4 align=4
    i64.store offset=4 align=4)
  ;; Function 10179
  ;; Initial table slot: 2044
  (func $fn_10179 (type 1) (param i32) (result i32)
    (local i32)
    i32.const 12
    call $allocate_or_abort_207
    local.tee 1
    i32.const 925032
    i32.store
    local.get 1
    local.get 0
    i64.load offset=4 align=4
    i64.store offset=4 align=4
    local.get 1)
  ;; Function 10180
  ;; Public source: (anonymous namespace)::SkFTGeometrySink::Cubic(FT_Vector_ const*, FT_Vector_ const*, FT_Vector_ const*, void*) | src/ports/SkFontHost_FreeType_common.cpp | match: close
  ;; Initial table slot: 2042
  (func $fn_10180 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 4
    global.set 0
    local.get 3
    i32.load offset=12
    local.set 5
    block  ;; label = @1
      block  ;; label = @2
        local.get 3
        i32.load offset=8
        local.tee 6
        local.get 0
        i32.load
        i32.ne
        br_if 0 (;@2;)
        local.get 5
        local.get 0
        i32.load offset=4
        i32.ne
        br_if 0 (;@2;)
        local.get 6
        local.get 1
        i32.load
        i32.ne
        br_if 0 (;@2;)
        local.get 5
        local.get 1
        i32.load offset=4
        i32.ne
        br_if 0 (;@2;)
        local.get 6
        local.get 2
        i32.load
        i32.ne
        br_if 0 (;@2;)
        local.get 5
        local.get 2
        i32.load offset=4
        i32.eq
        br_if 1 (;@1;)
      end
      local.get 3
      i32.load8_u offset=4
      i32.eqz
      if  ;; label = @2
        local.get 3
        i32.const 1
        i32.store8 offset=4
        local.get 3
        i32.load
        local.get 4
        local.get 5
        f32.convert_i32_s
        f32.const -0x1p-6 (;=-0.015625;)
        f32.mul
        f32.store offset=60
        local.get 4
        local.get 6
        f32.convert_i32_s
        f32.const 0x1p-6 (;=0.015625;)
        f32.mul
        f32.store offset=56
        local.get 4
        local.get 4
        i64.load offset=56 align=4
        i64.store offset=32
        local.get 4
        i32.const 32
        i32.add
        call $fn_463
      end
      local.get 3
      local.get 2
      i64.load align=4
      i64.store offset=8 align=4
      local.get 3
      i32.load
      local.get 2
      i32.load
      local.set 5
      local.get 2
      i32.load offset=4
      local.set 2
      local.get 1
      i32.load
      local.set 6
      local.get 1
      i32.load offset=4
      local.set 1
      local.get 0
      i32.load
      local.set 7
      local.get 4
      local.get 0
      i32.load offset=4
      f32.convert_i32_s
      f32.const -0x1p-6 (;=-0.015625;)
      f32.mul
      f32.store offset=60
      local.get 4
      local.get 7
      f32.convert_i32_s
      f32.const 0x1p-6 (;=0.015625;)
      f32.mul
      f32.store offset=56
      local.get 4
      local.get 1
      f32.convert_i32_s
      f32.const -0x1p-6 (;=-0.015625;)
      f32.mul
      f32.store offset=52
      local.get 4
      local.get 6
      f32.convert_i32_s
      f32.const 0x1p-6 (;=0.015625;)
      f32.mul
      f32.store offset=48
      local.get 4
      local.get 2
      f32.convert_i32_s
      f32.const -0x1p-6 (;=-0.015625;)
      f32.mul
      f32.store offset=44
      local.get 4
      local.get 5
      f32.convert_i32_s
      f32.const 0x1p-6 (;=0.015625;)
      f32.mul
      f32.store offset=40
      local.get 4
      local.get 4
      i64.load offset=56 align=4
      i64.store offset=24
      local.get 4
      local.get 4
      i64.load offset=48 align=4
      i64.store offset=16
      local.get 4
      local.get 4
      i64.load offset=40 align=4
      i64.store offset=8
      local.get 4
      i32.const 24
      i32.add
      local.get 4
      i32.const 16
      i32.add
      local.get 4
      i32.const 8
      i32.add
      call $fn_870
    end
    local.get 4
    i32.const -64
    i32.sub
    global.set 0
    i32.const 0)
  ;; Function 10181
  ;; Public source: (anonymous namespace)::SkFTGeometrySink::Quad(FT_Vector_ const*, FT_Vector_ const*, void*) | src/ports/SkFontHost_FreeType_common.cpp | match: close
  ;; Initial table slot: 2041
  (func $fn_10181 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 3
    global.set 0
    local.get 2
    i32.load offset=12
    local.set 4
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.load offset=8
        local.tee 5
        local.get 0
        i32.load
        i32.ne
        br_if 0 (;@2;)
        local.get 4
        local.get 0
        i32.load offset=4
        i32.ne
        br_if 0 (;@2;)
        local.get 5
        local.get 1
        i32.load
        i32.ne
        br_if 0 (;@2;)
        local.get 4
        local.get 1
        i32.load offset=4
        i32.eq
        br_if 1 (;@1;)
      end
      local.get 2
      i32.load8_u offset=4
      i32.eqz
      if  ;; label = @2
        local.get 2
        i32.const 1
        i32.store8 offset=4
        local.get 2
        i32.load
        local.get 3
        local.get 4
        f32.convert_i32_s
        f32.const -0x1p-6 (;=-0.015625;)
        f32.mul
        f32.store offset=44
        local.get 3
        local.get 5
        f32.convert_i32_s
        f32.const 0x1p-6 (;=0.015625;)
        f32.mul
        f32.store offset=40
        local.get 3
        local.get 3
        i64.load offset=40 align=4
        i64.store offset=24
        local.get 3
        i32.const 24
        i32.add
        call $fn_463
      end
      local.get 2
      local.get 1
      i64.load align=4
      i64.store offset=8 align=4
      local.get 2
      i32.load
      local.get 1
      i32.load
      local.set 4
      local.get 1
      i32.load offset=4
      local.set 1
      local.get 0
      i32.load
      local.set 5
      local.get 3
      local.get 0
      i32.load offset=4
      f32.convert_i32_s
      f32.const -0x1p-6 (;=-0.015625;)
      f32.mul
      f32.store offset=44
      local.get 3
      local.get 5
      f32.convert_i32_s
      f32.const 0x1p-6 (;=0.015625;)
      f32.mul
      f32.store offset=40
      local.get 3
      local.get 1
      f32.convert_i32_s
      f32.const -0x1p-6 (;=-0.015625;)
      f32.mul
      f32.store offset=36
      local.get 3
      local.get 4
      f32.convert_i32_s
      f32.const 0x1p-6 (;=0.015625;)
      f32.mul
      f32.store offset=32
      local.get 3
      local.get 3
      i64.load offset=40 align=4
      i64.store offset=16
      local.get 3
      local.get 3
      i64.load offset=32 align=4
      i64.store offset=8
      local.get 3
      i32.const 16
      i32.add
      local.get 3
      i32.const 8
      i32.add
      call $fn_694
    end
    local.get 3
    i32.const 48
    i32.add
    global.set 0
    i32.const 0)
  ;; Function 10182
  ;; Public source: (anonymous namespace)::SkFTGeometrySink::Line(FT_Vector_ const*, void*) | src/ports/SkFontHost_FreeType_common.cpp | match: close
  ;; Initial table slot: 2040
  (func $fn_10182 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    local.get 1
    i32.load offset=12
    local.set 3
    block  ;; label = @1
      local.get 1
      i32.load offset=8
      local.tee 4
      local.get 0
      i32.load
      i32.eq
      if  ;; label = @2
        local.get 3
        local.get 0
        i32.load offset=4
        i32.eq
        br_if 1 (;@1;)
      end
      local.get 1
      i32.load8_u offset=4
      i32.eqz
      if  ;; label = @2
        local.get 1
        i32.const 1
        i32.store8 offset=4
        local.get 1
        i32.load
        local.get 2
        local.get 3
        f32.convert_i32_s
        f32.const -0x1p-6 (;=-0.015625;)
        f32.mul
        f32.store offset=28
        local.get 2
        local.get 4
        f32.convert_i32_s
        f32.const 0x1p-6 (;=0.015625;)
        f32.mul
        f32.store offset=24
        local.get 2
        local.get 2
        i64.load offset=24 align=4
        i64.store offset=16
        local.get 2
        i32.const 16
        i32.add
        call $fn_463
      end
      local.get 1
      local.get 0
      i64.load align=4
      i64.store offset=8 align=4
      local.get 1
      i32.load
      local.get 0
      i32.load
      local.set 3
      local.get 2
      local.get 0
      i32.load offset=4
      f32.convert_i32_s
      f32.const -0x1p-6 (;=-0.015625;)
      f32.mul
      f32.store offset=28
      local.get 2
      local.get 3
      f32.convert_i32_s
      f32.const 0x1p-6 (;=0.015625;)
      f32.mul
      f32.store offset=24
      local.get 2
      local.get 2
      i64.load offset=24 align=4
      i64.store offset=8
      local.get 2
      i32.const 8
      i32.add
      call $fn_325
      drop
    end
    local.get 2
    i32.const 32
    i32.add
    global.set 0
    i32.const 0)
  ;; Function 10183
  ;; Public source: (anonymous namespace)::SkFTGeometrySink::Move(FT_Vector_ const*, void*) | src/ports/SkFontHost_FreeType_common.cpp | match: likely
  ;; Initial table slot: 2039
  (func $fn_10183 (type 3) (param i32 i32) (result i32)
    local.get 1
    i32.load8_u offset=4
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 1
      i32.load
      call $fn_725
      local.get 1
      i32.const 0
      i32.store8 offset=4
    end
    local.get 1
    local.get 0
    i64.load align=4
    i64.store offset=8 align=4
    i32.const 0)
  ;; Function 10184
  ;; Public source: SkMatrix::Persp_pts(SkMatrix const&, SkPoint*, SkPoint const*, int) | src/core/SkMatrix.cpp | match: exact
  ;; Initial table slot: 10
  (func $fn_10184 (type 6) (param i32 i32 i32 i32)
    (local v128 v128 v128 v128 i32 i32 i32 i32 i32 i32 i32 f32 f32 f32 f32 f32 f32)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.const 4
          i32.lt_u
          br_if 0 (;@3;)
          local.get 1
          local.get 2
          local.get 3
          i32.const 3
          i32.shl
          local.tee 8
          i32.add
          i32.lt_u
          local.get 2
          local.get 1
          local.get 8
          i32.add
          local.tee 8
          i32.lt_u
          i32.and
          br_if 0 (;@3;)
          local.get 0
          local.get 8
          i32.lt_u
          local.get 1
          local.get 0
          i32.const 36
          i32.add
          i32.lt_u
          i32.and
          br_if 0 (;@3;)
          local.get 3
          i32.const 3
          i32.and
          local.set 10
          local.get 1
          local.get 3
          i32.const 2147483644
          i32.and
          local.tee 13
          i32.const 3
          i32.shl
          local.tee 9
          i32.add
          local.set 8
          local.get 2
          local.get 9
          i32.add
          local.set 9
          loop  ;; label = @4
            local.get 1
            local.get 11
            i32.const 3
            i32.shl
            local.tee 12
            i32.add
            local.tee 14
            local.get 0
            v128.load offset=8 align=4
            local.get 4
            i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
            local.get 2
            local.get 12
            i32.add
            local.tee 12
            v128.load align=4
            local.tee 6
            local.get 12
            v128.load offset=16 align=4
            local.tee 5
            i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
            local.tee 4
            local.get 0
            v128.load align=4
            local.get 4
            i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
            f32x4.mul
            local.get 6
            local.get 5
            i8x16.shuffle 4 5 6 7 12 13 14 15 20 21 22 23 28 29 30 31
            local.tee 6
            local.get 0
            v128.load offset=4 align=4
            local.get 4
            i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
            f32x4.mul
            f32x4.add
            f32x4.add
            v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
            local.get 0
            v128.load32_splat offset=32
            local.get 4
            local.get 0
            v128.load offset=24 align=4
            local.get 4
            i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
            f32x4.mul
            local.get 6
            local.get 0
            v128.load32_splat offset=28
            f32x4.mul
            f32x4.add
            f32x4.add
            local.tee 5
            f32x4.div
            local.get 5
            local.get 5
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            f32x4.ne
            v128.bitselect
            local.tee 5
            f32x4.mul
            local.tee 7
            local.get 0
            v128.load offset=20 align=4
            local.get 4
            i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
            local.get 4
            local.get 0
            v128.load offset=12 align=4
            local.get 4
            i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
            f32x4.mul
            local.get 6
            local.get 0
            v128.load offset=16 align=4
            local.get 4
            i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
            f32x4.mul
            f32x4.add
            f32x4.add
            local.get 5
            f32x4.mul
            local.tee 4
            i8x16.shuffle 8 9 10 11 24 25 26 27 12 13 14 15 28 29 30 31
            v128.store offset=16 align=4
            local.get 14
            local.get 7
            local.get 4
            i8x16.shuffle 0 1 2 3 16 17 18 19 4 5 6 7 20 21 22 23
            v128.store align=4
            local.get 11
            i32.const 4
            i32.add
            local.tee 11
            local.get 13
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 3
          local.get 13
          i32.eq
          br_if 2 (;@1;)
          br 1 (;@2;)
        end
        local.get 3
        local.set 10
        local.get 2
        local.set 9
        local.get 1
        local.set 8
      end
      loop  ;; label = @2
        local.get 0
        f32.load offset=20
        local.set 18
        local.get 0
        f32.load offset=12
        local.set 19
        local.get 0
        f32.load offset=16
        local.set 20
        local.get 8
        local.get 0
        f32.load offset=8
        local.get 9
        f32.load
        local.tee 16
        local.get 0
        f32.load
        f32.mul
        local.get 9
        f32.load offset=4
        local.tee 17
        local.get 0
        f32.load offset=4
        f32.mul
        f32.add
        f32.add
        f32.const 0x1p+0 (;=1;)
        local.get 0
        f32.load offset=32
        local.get 16
        local.get 0
        f32.load offset=24
        f32.mul
        local.get 17
        local.get 0
        f32.load offset=28
        f32.mul
        f32.add
        f32.add
        local.tee 15
        f32.div
        local.get 15
        local.get 15
        f32.const 0x0p+0 (;=0;)
        f32.ne
        select
        local.tee 15
        f32.mul
        f32.store
        local.get 8
        local.get 18
        local.get 16
        local.get 19
        f32.mul
        local.get 17
        local.get 20
        f32.mul
        f32.add
        f32.add
        local.get 15
        f32.mul
        f32.store offset=4
        local.get 8
        i32.const 8
        i32.add
        local.set 8
        local.get 9
        i32.const 8
        i32.add
        local.set 9
        local.get 10
        i32.const 1
        i32.sub
        local.tee 10
        br_if 0 (;@2;)
      end
    end)
  ;; Function 10185
  ;; Public source: std::__2::__function::__func<(anonymous namespace)::colrv1_traverse_paint(SkCanvas*, SkSpan<unsigned int, 4294967295ul> const&, unsigned int, FT_FaceRec_*, FT_Opaque_Paint_, skia_private::THashSet<FT_Opaque_Paint_, (anonymous namespace)::OpaquePaintHasher>*)::$_0, std::__2::allocator<(anonymous namespace)::colrv1_traverse_paint(SkCanvas*, SkSpan<unsigned int, 4294967295ul> const&, unsigned int, FT_FaceRec_*, FT_Opaque_Paint_, skia_private::THashSet<FT_Opaque_Paint_, (anonymous namespace)::OpaquePaintHasher>*)::$_0>, void ()>::__clone(std::__2::__function::__base<void ()>*) const | src/ports/SkFontHost_FreeType_common.cpp | match: exact
  ;; Initial table slot: 2035
  (func $fn_10185 (type 2) (param i32 i32)
    local.get 1
    i32.const 924972
    i32.store
    local.get 1
    local.get 0
    i64.load offset=4 align=4
    i64.store offset=4 align=4)
  ;; Function 10186
  ;; Public source: std::__2::__function::__func<(anonymous namespace)::colrv1_traverse_paint(SkCanvas*, SkSpan<unsigned int, 4294967295ul> const&, unsigned int, FT_FaceRec_*, FT_Opaque_Paint_, skia_private::THashSet<FT_Opaque_Paint_, (anonymous namespace)::OpaquePaintHasher>*)::$_0, std::__2::allocator<(anonymous namespace)::colrv1_traverse_paint(SkCanvas*, SkSpan<unsigned int, 4294967295ul> const&, unsigned int, FT_FaceRec_*, FT_Opaque_Paint_, skia_private::THashSet<FT_Opaque_Paint_, (anonymous namespace)::OpaquePaintHasher>*)::$_0>, void ()>::__clone() const | src/ports/SkFontHost_FreeType_common.cpp | match: exact
  ;; Initial table slot: 2034
  (func $fn_10186 (type 1) (param i32) (result i32)
    (local i32)
    i32.const 12
    call $allocate_or_abort_207
    local.tee 1
    i32.const 924972
    i32.store
    local.get 1
    local.get 0
    i64.load offset=4 align=4
    i64.store offset=4 align=4
    local.get 1)
  ;; Function 10187
  ;; Public source: SkMatrix::Scale_pts(SkMatrix const&, SkPoint*, SkPoint const*, int) | src/core/SkMatrix.cpp | match: exact
  ;; Initial table slot: 8
  (func $fn_10187 (type 6) (param i32 i32 i32 i32)
    (local v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 i32 i32 i32 i32 i32 f32 f32 f32)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      v128.load64_zero offset=16 align=4
      local.set 4
      local.get 0
      f32.load
      local.set 26
      local.get 0
      f32.load offset=8
      local.set 25
      local.get 3
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 2
        f32.load
        local.set 27
        local.get 1
        local.get 0
        f32.load offset=20
        local.get 0
        f32.load offset=16
        local.get 2
        f32.load offset=4
        f32.mul
        f32.add
        f32.store offset=4
        local.get 1
        local.get 25
        local.get 26
        local.get 27
        f32.mul
        f32.add
        f32.store
        local.get 2
        i32.const 8
        i32.add
        local.set 2
        local.get 1
        i32.const 8
        i32.add
        local.set 1
      end
      local.get 3
      i32.const 2
      i32.and
      if  ;; label = @2
        local.get 1
        local.get 4
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        i8x16.shuffle 0 1 2 3 4 5 6 7 0 1 2 3 4 5 6 7
        local.get 25
        f32x4.replace_lane 0
        local.get 25
        f32x4.replace_lane 2
        local.get 26
        f32x4.splat
        local.get 4
        i8x16.shuffle 0 1 2 3 16 17 18 19 0 1 2 3 16 17 18 19
        local.get 2
        v128.load align=1
        f32x4.mul
        f32x4.add
        v128.store align=1
        local.get 2
        i32.const 16
        i32.add
        local.set 2
        local.get 1
        i32.const 16
        i32.add
        local.set 1
      end
      local.get 3
      i32.const 4
      i32.lt_u
      br_if 0 (;@1;)
      local.get 3
      i32.const 2
      i32.shr_u
      local.set 23
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.const 16
          i32.lt_u
          br_if 0 (;@3;)
          local.get 2
          local.get 23
          i32.const 5
          i32.shl
          local.tee 0
          i32.add
          local.get 1
          i32.gt_u
          local.get 2
          local.get 0
          local.get 1
          i32.add
          i32.lt_u
          i32.and
          br_if 0 (;@3;)
          local.get 4
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          i8x16.shuffle 4 5 6 7 4 5 6 7 4 5 6 7 4 5 6 7
          local.set 6
          local.get 4
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
          local.set 11
          local.get 2
          local.get 23
          i32.const 536870908
          i32.and
          local.tee 22
          i32.const 5
          i32.shl
          local.tee 3
          i32.add
          local.set 0
          local.get 1
          local.get 3
          i32.add
          local.set 3
          local.get 25
          f32x4.splat
          local.set 12
          local.get 26
          f32x4.splat
          local.set 13
          loop  ;; label = @4
            local.get 2
            local.get 24
            i32.const 5
            i32.shl
            local.tee 20
            i32.add
            local.tee 21
            v128.load offset=48 align=1
            local.set 5
            local.get 21
            v128.load offset=16 align=1
            local.set 14
            local.get 21
            v128.load offset=112 align=1
            local.set 15
            local.get 21
            v128.load offset=80 align=1
            local.set 16
            local.get 1
            local.get 20
            i32.add
            local.tee 20
            local.get 12
            local.get 13
            local.get 21
            v128.load align=1
            local.tee 7
            local.get 21
            v128.load offset=32 align=1
            local.tee 8
            i8x16.shuffle 0 1 2 3 16 17 18 19 0 1 2 3 0 1 2 3
            local.get 21
            v128.load offset=64 align=1
            local.tee 9
            local.get 21
            v128.load offset=96 align=1
            local.tee 10
            i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 16 17 18 19
            i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
            f32x4.mul
            f32x4.add
            local.tee 17
            local.get 6
            local.get 11
            local.get 7
            local.get 8
            i8x16.shuffle 4 5 6 7 20 21 22 23 0 1 2 3 0 1 2 3
            local.get 9
            local.get 10
            i8x16.shuffle 0 1 2 3 0 1 2 3 4 5 6 7 20 21 22 23
            i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
            f32x4.mul
            f32x4.add
            local.tee 18
            i8x16.shuffle 12 13 14 15 28 29 30 31 0 1 2 3 0 1 2 3
            local.get 12
            local.get 13
            local.get 7
            local.get 8
            i8x16.shuffle 8 9 10 11 24 25 26 27 0 1 2 3 0 1 2 3
            local.get 9
            local.get 10
            i8x16.shuffle 0 1 2 3 0 1 2 3 8 9 10 11 24 25 26 27
            i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
            f32x4.mul
            f32x4.add
            local.tee 19
            local.get 6
            local.get 11
            local.get 7
            local.get 8
            i8x16.shuffle 12 13 14 15 28 29 30 31 0 1 2 3 0 1 2 3
            local.get 9
            local.get 10
            i8x16.shuffle 0 1 2 3 0 1 2 3 12 13 14 15 28 29 30 31
            i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
            f32x4.mul
            f32x4.add
            local.tee 7
            i8x16.shuffle 0 1 2 3 0 1 2 3 12 13 14 15 28 29 30 31
            i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
            v128.store offset=96 align=1
            local.get 20
            local.get 12
            local.get 13
            local.get 14
            local.get 5
            i8x16.shuffle 0 1 2 3 16 17 18 19 0 1 2 3 0 1 2 3
            local.get 16
            local.get 15
            i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 16 17 18 19
            i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
            f32x4.mul
            f32x4.add
            local.tee 8
            local.get 6
            local.get 11
            local.get 14
            local.get 5
            i8x16.shuffle 4 5 6 7 20 21 22 23 0 1 2 3 0 1 2 3
            local.get 16
            local.get 15
            i8x16.shuffle 0 1 2 3 0 1 2 3 4 5 6 7 20 21 22 23
            i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
            f32x4.mul
            f32x4.add
            local.tee 9
            i8x16.shuffle 12 13 14 15 28 29 30 31 0 1 2 3 0 1 2 3
            local.get 12
            local.get 13
            local.get 14
            local.get 5
            i8x16.shuffle 8 9 10 11 24 25 26 27 0 1 2 3 0 1 2 3
            local.get 16
            local.get 15
            i8x16.shuffle 0 1 2 3 0 1 2 3 8 9 10 11 24 25 26 27
            i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
            f32x4.mul
            f32x4.add
            local.tee 10
            local.get 6
            local.get 11
            local.get 14
            local.get 5
            i8x16.shuffle 12 13 14 15 28 29 30 31 0 1 2 3 0 1 2 3
            local.get 16
            local.get 15
            i8x16.shuffle 0 1 2 3 0 1 2 3 12 13 14 15 28 29 30 31
            i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
            f32x4.mul
            f32x4.add
            local.tee 5
            i8x16.shuffle 0 1 2 3 0 1 2 3 12 13 14 15 28 29 30 31
            i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
            v128.store offset=112 align=1
            local.get 20
            local.get 17
            local.get 18
            i8x16.shuffle 8 9 10 11 24 25 26 27 0 1 2 3 0 1 2 3
            local.get 19
            local.get 7
            i8x16.shuffle 0 1 2 3 0 1 2 3 8 9 10 11 24 25 26 27
            i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
            v128.store offset=64 align=1
            local.get 20
            local.get 8
            local.get 9
            i8x16.shuffle 8 9 10 11 24 25 26 27 0 1 2 3 0 1 2 3
            local.get 10
            local.get 5
            i8x16.shuffle 0 1 2 3 0 1 2 3 8 9 10 11 24 25 26 27
            i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
            v128.store offset=80 align=1
            local.get 20
            local.get 17
            local.get 18
            i8x16.shuffle 4 5 6 7 20 21 22 23 0 1 2 3 0 1 2 3
            local.get 19
            local.get 7
            i8x16.shuffle 0 1 2 3 0 1 2 3 4 5 6 7 20 21 22 23
            i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
            v128.store offset=32 align=1
            local.get 20
            local.get 8
            local.get 9
            i8x16.shuffle 4 5 6 7 20 21 22 23 0 1 2 3 0 1 2 3
            local.get 10
            local.get 5
            i8x16.shuffle 0 1 2 3 0 1 2 3 4 5 6 7 20 21 22 23
            i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
            v128.store offset=48 align=1
            local.get 20
            local.get 17
            local.get 18
            i8x16.shuffle 0 1 2 3 16 17 18 19 0 1 2 3 0 1 2 3
            local.get 19
            local.get 7
            i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 16 17 18 19
            i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
            v128.store align=1
            local.get 20
            local.get 8
            local.get 9
            i8x16.shuffle 0 1 2 3 16 17 18 19 0 1 2 3 0 1 2 3
            local.get 10
            local.get 5
            i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 16 17 18 19
            i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
            v128.store offset=16 align=1
            local.get 24
            i32.const 4
            i32.add
            local.tee 24
            local.get 22
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 22
          local.get 23
          i32.eq
          br_if 2 (;@1;)
          br 1 (;@2;)
        end
        local.get 1
        local.set 3
        local.get 2
        local.set 0
      end
      local.get 4
      local.get 26
      f32x4.splat
      local.get 4
      i8x16.shuffle 0 1 2 3 16 17 18 19 0 1 2 3 16 17 18 19
      local.tee 4
      i8x16.shuffle 0 1 2 3 4 5 6 7 0 1 2 3 4 5 6 7
      local.get 25
      f32x4.replace_lane 0
      local.get 25
      f32x4.replace_lane 2
      local.set 6
      loop  ;; label = @2
        local.get 3
        local.get 6
        local.get 4
        local.get 0
        v128.load align=1
        f32x4.mul
        f32x4.add
        v128.store align=1
        local.get 3
        local.get 6
        local.get 4
        local.get 0
        v128.load offset=16 align=1
        f32x4.mul
        f32x4.add
        v128.store offset=16 align=1
        local.get 3
        i32.const 32
        i32.add
        local.set 3
        local.get 0
        i32.const 32
        i32.add
        local.set 0
        local.get 22
        i32.const 1
        i32.add
        local.tee 22
        local.get 23
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 10188
  ;; Public source: SkMatrix::Trans_pts(SkMatrix const&, SkPoint*, SkPoint const*, int) | src/core/SkMatrix.cpp | match: exact
  ;; Initial table slot: 7
  (func $fn_10188 (type 6) (param i32 i32 i32 i32)
    (local f32 f32 v128)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=20
      local.set 4
      local.get 0
      f32.load offset=8
      local.set 5
      local.get 3
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 1
        local.get 5
        local.get 2
        f32.load
        f32.add
        f32.store
        local.get 1
        local.get 4
        local.get 2
        f32.load offset=4
        f32.add
        f32.store offset=4
        local.get 2
        i32.const 8
        i32.add
        local.set 2
        local.get 1
        i32.const 8
        i32.add
        local.set 1
      end
      local.get 3
      i32.const 2
      i32.and
      if  ;; label = @2
        local.get 1
        local.get 5
        f32x4.splat
        local.get 4
        f32x4.replace_lane 1
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        i8x16.shuffle 0 1 2 3 4 5 6 7 0 1 2 3 4 5 6 7
        local.get 2
        v128.load align=1
        f32x4.add
        v128.store align=1
        local.get 2
        i32.const 16
        i32.add
        local.set 2
        local.get 1
        i32.const 16
        i32.add
        local.set 1
      end
      local.get 3
      i32.const 4
      i32.lt_u
      br_if 0 (;@1;)
      local.get 3
      i32.const 2
      i32.shr_u
      local.set 0
      local.get 5
      f32x4.splat
      local.get 4
      f32x4.replace_lane 1
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      i8x16.shuffle 0 1 2 3 4 5 6 7 0 1 2 3 4 5 6 7
      local.set 6
      i32.const 0
      local.set 3
      loop  ;; label = @2
        local.get 1
        local.get 6
        local.get 2
        v128.load align=1
        f32x4.add
        v128.store align=1
        local.get 1
        local.get 6
        local.get 2
        v128.load offset=16 align=1
        f32x4.add
        v128.store offset=16 align=1
        local.get 1
        i32.const 32
        i32.add
        local.set 1
        local.get 2
        i32.const 32
        i32.add
        local.set 2
        local.get 3
        i32.const 1
        i32.add
        local.tee 3
        local.get 0
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 10189
  ;; Public source: SkConicalGradient::getTypeName() const | src/shaders/gradients/SkConicalGradient.cpp | match: exact
  ;; Initial table slot: 2027
  (func $fn_10189 (type 1) (param i32) (result i32)
    i32.const 30000)
  ;; Function 10190
  ;; Initial table slot: 2026
  (func $fn_10190 (type 1) (param i32) (result i32)
    i32.const 2024)
  ;; Function 10191
  ;; Initial table slot: 2031
  (func $fn_10191 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 f32 f32 f32 f32)
    global.get 0
    i32.const 144
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load offset=220
            br_table 0 (;@4;) 1 (;@3;) 2 (;@2;)
          end
          local.get 0
          f32.load offset=212
          local.set 9
          local.get 0
          f32.load offset=216
          local.set 10
          local.get 2
          i32.const 97
          i32.const 0
          call $via_image_encode_to_bytes_227
          local.get 0
          f32.load offset=216
          local.set 8
          local.get 0
          f32.load offset=212
          local.set 7
          local.get 4
          i64.const 69784829952
          i64.store offset=80
          local.get 4
          v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
          v128.store offset=64
          local.get 4
          v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
          v128.store offset=48
          local.get 4
          i32.const 48
          i32.add
          local.tee 0
          local.get 7
          f32.neg
          local.get 10
          local.get 9
          f32.sub
          local.tee 9
          f32.div
          f32.const 0x0p+0 (;=0;)
          call $fn_292
          local.get 4
          i64.const 69784829952
          i64.store offset=32
          local.get 4
          v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
          v128.store offset=16
          local.get 4
          v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
          v128.store
          local.get 4
          local.get 8
          local.get 7
          local.get 7
          local.get 8
          f32.lt
          select
          local.get 9
          f32.div
          f32.const 0x1p+0 (;=1;)
          call $fn_462
          local.get 4
          i64.const 69784829952
          i64.store offset=128
          local.get 4
          v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
          v128.store offset=112
          local.get 4
          v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
          v128.store offset=96
          local.get 4
          i32.const 96
          i32.add
          local.tee 3
          local.get 0
          local.get 4
          call $fn_406
          local.get 2
          local.get 1
          local.get 3
          call $fn_2696
          br 2 (;@1;)
        end
        i32.const 0
        local.get 1
        i32.load offset=4
        local.tee 5
        i32.sub
        i32.const 3
        i32.and
        local.tee 6
        i32.const 72
        i32.or
        local.get 1
        i32.load offset=8
        local.get 5
        i32.sub
        i32.gt_u
        if  ;; label = @3
          local.get 1
          i32.const 72
          i32.const 4
          call $fn_232
          i32.const 0
          local.get 1
          i32.load offset=4
          local.tee 5
          i32.sub
          i32.const 3
          i32.and
          local.set 6
        end
        local.get 1
        local.get 5
        local.get 6
        i32.add
        local.tee 1
        i32.const 72
        i32.add
        i32.store offset=4
        local.get 1
        local.get 0
        f32.load offset=212
        local.get 0
        f32.load offset=196
        local.get 0
        f32.load offset=204
        f32.sub
        local.get 0
        f32.load offset=200
        local.get 0
        f32.load offset=208
        f32.sub
        call $fn_330
        f32.div
        local.tee 7
        local.get 7
        f32.mul
        f32.store offset=64
        local.get 2
        i32.const 225
        local.get 1
        call $via_image_encode_to_bytes_227
        local.get 2
        i32.const 232
        local.get 1
        call $via_image_encode_to_bytes_227
        local.get 3
        i32.const 234
        local.get 1
        call $via_image_encode_to_bytes_227
        br 1 (;@1;)
      end
      i32.const 0
      local.get 1
      i32.load offset=4
      local.tee 5
      i32.sub
      i32.const 3
      i32.and
      local.tee 6
      i32.const 72
      i32.or
      local.get 1
      i32.load offset=8
      local.get 5
      i32.sub
      i32.gt_u
      if  ;; label = @2
        local.get 1
        i32.const 72
        i32.const 4
        call $fn_232
        i32.const 0
        local.get 1
        i32.load offset=4
        local.tee 5
        i32.sub
        i32.const 3
        i32.and
        local.set 6
      end
      local.get 1
      local.get 5
      local.get 6
      i32.add
      local.tee 1
      i32.const 72
      i32.add
      i32.store offset=4
      local.get 1
      f32.const 0x1p+0 (;=1;)
      local.get 0
      f32.load offset=224
      local.tee 7
      f32.div
      f32.store offset=64
      local.get 1
      local.get 0
      f32.load offset=228
      local.tee 8
      f32.store offset=68
      block  ;; label = @2
        f32.const 0x1p+0 (;=1;)
        local.get 7
        f32.sub
        f32.abs
        f32.const 0x1p-12 (;=0.000244141;)
        f32.le
        if  ;; label = @3
          local.get 2
          i32.const 226
          i32.const 0
          call $via_image_encode_to_bytes_227
          br 1 (;@2;)
        end
        local.get 7
        f32.const 0x1p+0 (;=1;)
        f32.gt
        if  ;; label = @3
          local.get 2
          i32.const 227
          local.get 1
          call $via_image_encode_to_bytes_227
          br 1 (;@2;)
        end
        local.get 0
        i32.load8_u offset=232
        local.get 8
        f32.const 0x1p+0 (;=1;)
        f32.gt
        i32.or
        if  ;; label = @3
          local.get 2
          i32.const 228
          local.get 1
          call $via_image_encode_to_bytes_227
          br 1 (;@2;)
        end
        local.get 2
        i32.const 229
        local.get 1
        call $via_image_encode_to_bytes_227
      end
      f32.const 0x1p+0 (;=1;)
      local.get 0
      f32.load offset=224
      local.tee 7
      f32.sub
      f32.abs
      f32.const 0x1p-12 (;=0.000244141;)
      f32.le
      i32.eqz
      local.get 7
      f32.const 0x1p+0 (;=1;)
      f32.gt
      i32.and
      i32.eqz
      if  ;; label = @2
        local.get 2
        i32.const 233
        local.get 1
        call $via_image_encode_to_bytes_227
      end
      local.get 0
      f32.load offset=228
      local.tee 7
      f32.const 0x1p+0 (;=1;)
      f32.gt
      if (result f32)  ;; label = @2
        local.get 2
        i32.const 203
        i32.const 0
        call $via_image_encode_to_bytes_227
        local.get 0
        f32.load offset=228
      else
        local.get 7
      end
      f32.abs
      f32.const 0x1p-12 (;=0.000244141;)
      f32.le
      i32.eqz
      if  ;; label = @2
        local.get 2
        i32.const 230
        local.get 1
        call $via_image_encode_to_bytes_227
      end
      local.get 0
      i32.load8_u offset=232
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 2
        i32.const 231
        i32.const 0
        call $via_image_encode_to_bytes_227
      end
      f32.const 0x1p+0 (;=1;)
      local.get 0
      f32.load offset=224
      local.tee 7
      f32.sub
      f32.abs
      f32.const 0x1p-12 (;=0.000244141;)
      f32.le
      i32.eqz
      local.get 7
      f32.const 0x1p+0 (;=1;)
      f32.gt
      i32.and
      br_if 0 (;@1;)
      local.get 3
      i32.const 234
      local.get 1
      call $via_image_encode_to_bytes_227
    end
    local.get 4
    i32.const 144
    i32.add
    global.set 0)
  ;; Function 10192
  ;; Public source: SkConicalGradient::flatten(SkWriteBuffer&) const | src/shaders/gradients/SkConicalGradient.cpp | match: exact
  ;; Initial table slot: 2028
  (func $fn_10192 (type 2) (param i32 i32)
    local.get 0
    local.get 1
    call $fn_2067
    local.get 1
    local.get 0
    i32.const 196
    i32.add
    local.get 1
    i32.load
    i32.load offset=64
    call_indirect (type 2)
    local.get 1
    local.get 0
    i32.const 204
    i32.add
    local.get 1
    i32.load
    i32.load offset=64
    call_indirect (type 2)
    local.get 1
    local.get 0
    f32.load offset=212
    local.get 1
    i32.load
    i32.load offset=20
    call_indirect (type 20)
    local.get 1
    local.get 0
    f32.load offset=216
    local.get 1
    i32.load
    i32.load offset=20
    call_indirect (type 20))
  ;; Function 10193
  ;; Initial table slot: 2024
  (func $fn_10193 (type 2) (param i32 i32)
    (local i32 i32 f32 f32 i64 i64)
    global.get 0
    i32.const 480
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i64.const 137438953472
    i64.store offset=396 align=4
    local.get 2
    i64.const 137438953472
    i64.store offset=472 align=4
    local.get 2
    local.get 2
    i32.const 404
    i32.add
    i32.store offset=468
    local.get 2
    local.get 2
    i32.const 136
    i32.add
    local.tee 3
    i32.store offset=392
    local.get 2
    i64.const 69784829952
    i64.store offset=128
    local.get 2
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store offset=112
    local.get 2
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store offset=96
    local.get 2
    i32.const -64
    i32.sub
    local.get 3
    local.get 1
    local.get 2
    i32.const 96
    i32.add
    call $fn_2585
    block  ;; label = @1
      local.get 2
      i32.load8_u offset=92
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      local.get 2
      i32.load offset=132
      local.tee 3
      i32.const 128
      i32.and
      if  ;; label = @2
        local.get 2
        local.get 2
        i32.const 96
        i32.add
        call $fn_252
        local.tee 3
        i32.store offset=132
      end
      local.get 1
      local.get 2
      i32.const 56
      i32.add
      call $fn_1109
      local.get 1
      local.get 2
      i32.const 48
      i32.add
      call $fn_1109
      local.get 1
      call $fn_293
      local.set 4
      local.get 1
      call $fn_293
      local.set 5
      local.get 0
      local.get 1
      i32.load8_u offset=97
      if (result i32)  ;; label = @2
        i32.const 0
      else
        local.get 2
        local.get 2
        i64.load offset=56
        local.tee 6
        i64.store offset=32
        local.get 2
        local.get 2
        i64.load offset=48
        local.tee 7
        i64.store offset=24
        local.get 2
        local.get 6
        i64.store offset=16
        local.get 2
        local.get 7
        i64.store offset=8
        local.get 2
        i32.const 44
        i32.add
        local.get 2
        i32.const 16
        i32.add
        local.get 4
        local.get 2
        i32.const 8
        i32.add
        local.get 5
        local.get 2
        i32.const -64
        i32.sub
        local.get 2
        i32.const 96
        i32.add
        i32.const 0
        local.get 3
        i32.const 15
        i32.and
        select
        call $via_shader_make_two_point_conical_gradient_3448
        local.get 2
        i32.load offset=44
      end
      i32.store
      local.get 2
      i32.load8_u offset=92
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=80
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      call $free
    end
    local.get 2
    i32.load8_u offset=476
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 2
      i32.load offset=468
      call $free_if_nonzero_208
    end
    local.get 2
    i32.load8_u offset=400
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 2
      i32.load offset=392
      call $free_if_nonzero_208
    end
    local.get 2
    i32.const 480
    i32.add
    global.set 0)
  ;; Function 10194
  ;; Public source: SkConicalGradient::asGradient(SkShaderBase::GradientInfo*, SkMatrix*) const | src/shaders/gradients/SkConicalGradient.cpp | match: exact
  ;; Initial table slot: 2030
  (func $fn_10194 (type 5) (param i32 i32 i32) (result i32)
    local.get 1
    if  ;; label = @1
      local.get 0
      local.get 1
      call $fn_2583
      local.get 1
      local.get 0
      i64.load offset=196 align=4
      i64.store offset=12 align=4
      local.get 1
      local.get 0
      i64.load offset=204 align=4
      i64.store offset=20 align=4
      local.get 1
      local.get 0
      f32.load offset=212
      f32.store offset=28
      local.get 1
      local.get 0
      f32.load offset=216
      f32.store offset=32
    end
    local.get 2
    if  ;; label = @1
      local.get 2
      i32.const 908636
      v128.load align=4
      v128.store align=4
      local.get 2
      i32.const 908668
      i64.load align=4
      i64.store offset=32 align=4
      local.get 2
      i32.const 908652
      v128.load align=4
      v128.store offset=16 align=4
    end
    i32.const 1)
  ;; Function 10195
  ;; Public source: SkRadialGradient::getTypeName() const | src/shaders/gradients/SkRadialGradient.cpp | match: exact
  ;; Initial table slot: 2020
  (func $fn_10195 (type 1) (param i32) (result i32)
    i32.const 29957)
  ;; Function 10196
  ;; Initial table slot: 2019
  (func $fn_10196 (type 1) (param i32) (result i32)
    i32.const 2017)
  ;; Function 10197
  ;; Public source: SkMatrix::Identity_pts(SkMatrix const&, SkPoint*, SkPoint const*, int) | src/core/SkMatrix.cpp | match: exact
  ;; Initial table slot: 6
  (func $fn_10197 (type 6) (param i32 i32 i32 i32)
    block  ;; label = @1
      local.get 1
      local.get 2
      i32.eq
      br_if 0 (;@1;)
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 3
      i32.const 3
      i32.shl
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      local.get 2
      local.get 0
      memory.copy
    end)
  ;; Function 10198
  ;; Initial table slot: 2023
  (func $fn_10198 (type 6) (param i32 i32 i32 i32)
    local.get 2
    i32.const 97
    i32.const 0
    call $via_image_encode_to_bytes_227)
  ;; Function 10199
  ;; Public source: SkRadialGradient::flatten(SkWriteBuffer&) const | src/shaders/gradients/SkRadialGradient.cpp | match: exact
  ;; Initial table slot: 2021
  (func $fn_10199 (type 2) (param i32 i32)
    local.get 0
    local.get 1
    call $fn_2067
    local.get 1
    local.get 0
    i32.const 196
    i32.add
    local.get 1
    i32.load
    i32.load offset=64
    call_indirect (type 2)
    local.get 1
    local.get 0
    f32.load offset=204
    local.get 1
    i32.load
    i32.load offset=20
    call_indirect (type 20))
