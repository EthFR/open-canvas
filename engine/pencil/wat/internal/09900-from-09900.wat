  ;; Function 9900
  ;; Public source: SkSL::Intrinsics::(anonymous namespace)::evaluate_cosh(double, double, double) | src/sksl/ir/SkSLFunctionCall.cpp | match: exact
  ;; Initial table slot: 2553
  (func $fn_9900 (type 26) (param f64 f64 f64) (result f64)
    (local i64)
    block (result f64)  ;; label = @1
      local.get 0
      f64.abs
      local.tee 0
      i64.reinterpret_f64
      local.tee 3
      i64.const 4604418530035630079
      i64.le_u
      if  ;; label = @2
        f64.const 0x1p+0 (;=1;)
        local.get 3
        i64.const 4490088828488384512
        i64.lt_u
        br_if 1 (;@1;)
        drop
        local.get 0
        call $fn_2150
        local.tee 0
        local.get 0
        f64.mul
        local.get 0
        f64.const 0x1p+0 (;=1;)
        f64.add
        local.tee 0
        local.get 0
        f64.add
        f64.div
        f64.const 0x1p+0 (;=1;)
        f64.add
        br 1 (;@1;)
      end
      local.get 3
      i64.const 4649454526309335039
      i64.le_u
      if  ;; label = @2
        local.get 0
        call $fn_2714
        local.tee 0
        f64.const 0x1p+0 (;=1;)
        local.get 0
        f64.div
        f64.add
        f64.const 0x1p-1 (;=0.5;)
        f64.mul
        br 1 (;@1;)
      end
      local.get 0
      f64.const 0x1p+0 (;=1;)
      call $fn_6018
    end)
  ;; Function 9901
  ;; Public source: SkSL::Intrinsics::(anonymous namespace)::evaluate_sinh(double, double, double) | src/sksl/ir/SkSLFunctionCall.cpp | match: exact
  ;; Initial table slot: 2552
  (func $fn_9901 (type 26) (param f64 f64 f64) (result f64)
    (local i64)
    block (result f64)  ;; label = @1
      f64.const 0x1p-1 (;=0.5;)
      local.get 0
      f64.copysign
      local.set 2
      block  ;; label = @2
        local.get 0
        f64.abs
        local.tee 1
        i64.reinterpret_f64
        local.tee 3
        i64.const 4649454526309335039
        i64.le_u
        if  ;; label = @3
          local.get 1
          call $fn_2150
          local.set 1
          local.get 3
          i64.const 4607182418800017407
          i64.le_u
          if  ;; label = @4
            local.get 3
            i64.const 4490088828488384512
            i64.lt_u
            br_if 2 (;@2;)
            local.get 2
            local.get 1
            local.get 1
            f64.add
            local.get 1
            local.get 1
            f64.mul
            local.get 1
            f64.const 0x1p+0 (;=1;)
            f64.add
            f64.div
            f64.sub
            f64.mul
            br 3 (;@1;)
          end
          local.get 2
          local.get 1
          local.get 1
          local.get 1
          f64.const 0x1p+0 (;=1;)
          f64.add
          f64.div
          f64.add
          f64.mul
          br 2 (;@1;)
        end
        local.get 1
        local.get 2
        local.get 2
        f64.add
        call $fn_6018
        local.set 0
      end
      local.get 0
    end)
  ;; Function 9902
  ;; Public source: SkSL::Intrinsics::(anonymous namespace)::evaluate_tan(double, double, double) | src/sksl/ir/SkSLFunctionCall.cpp | match: exact
  ;; Initial table slot: 2551
  (func $fn_9902 (type 26) (param f64 f64 f64) (result f64)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 0
      i64.reinterpret_f64
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      i32.const 2147483647
      i32.and
      local.tee 4
      i32.const 1072243195
      i32.le_u
      if  ;; label = @2
        local.get 4
        i32.const 1044381696
        i32.lt_u
        br_if 1 (;@1;)
        local.get 0
        f64.const 0x0p+0 (;=0;)
        i32.const 0
        call $fn_5998
        local.set 0
        br 1 (;@1;)
      end
      local.get 4
      i32.const 2146435072
      i32.ge_u
      if  ;; label = @2
        local.get 0
        local.get 0
        f64.sub
        local.set 0
        br 1 (;@1;)
      end
      local.get 0
      local.get 3
      call $fn_3664
      local.set 4
      local.get 3
      f64.load
      local.get 3
      f64.load offset=8
      local.get 4
      i32.const 1
      i32.and
      call $fn_5998
      local.set 0
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0
    local.get 0)
  ;; Function 9903
  ;; Initial table slot: 2550
  (func $fn_9903 (type 26) (param f64 f64 f64) (result f64)
    local.get 0
    call $fn_1577)
  ;; Function 9904
  ;; Public source: SkFILEStream::move(long) | src/core/SkStream.cpp | match: exact
  ;; Initial table slot: 25
  (func $fn_9904 (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 1
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.const -2147483648
        i32.ne
        if  ;; label = @3
          local.get 0
          local.get 0
          i32.load
          i32.load offset=28
          call_indirect (type 1)
          i32.const 0
          local.get 1
          i32.sub
          i32.gt_u
          br_if 1 (;@2;)
        end
        local.get 0
        local.get 0
        i32.load offset=16
        i32.store offset=20
        i32.const 1
        return
      end
      local.get 0
      local.get 0
      i32.load offset=20
      local.get 1
      i32.add
      i32.store offset=20
      i32.const 1
      return
    end
    local.get 0
    local.get 0
    i32.load offset=12
    local.tee 2
    i32.const -1
    local.get 1
    local.get 0
    i32.load offset=20
    local.tee 0
    i32.add
    local.tee 1
    local.get 0
    local.get 1
    i32.gt_u
    select
    local.tee 0
    local.get 0
    local.get 2
    i32.gt_u
    select
    i32.store offset=20
    i32.const 1)
  ;; Function 9905
  ;; Public source: SkSL::Intrinsics::(anonymous namespace)::evaluate_sin(double, double, double) | src/sksl/ir/SkSLFunctionCall.cpp | match: exact
  ;; Initial table slot: 2549
  (func $fn_9905 (type 26) (param f64 f64 f64) (result f64)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 0
      i64.reinterpret_f64
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      i32.const 2147483647
      i32.and
      local.tee 4
      i32.const 1072243195
      i32.le_u
      if  ;; label = @2
        local.get 4
        i32.const 1045430272
        i32.lt_u
        br_if 1 (;@1;)
        local.get 0
        f64.const 0x0p+0 (;=0;)
        i32.const 0
        call $fn_2151
        local.set 0
        br 1 (;@1;)
      end
      local.get 4
      i32.const 2146435072
      i32.ge_u
      if  ;; label = @2
        local.get 0
        local.get 0
        f64.sub
        local.set 0
        br 1 (;@1;)
      end
      local.get 0
      local.get 3
      call $fn_3664
      local.set 4
      local.get 3
      f64.load offset=8
      local.set 0
      local.get 3
      f64.load
      local.set 1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 4
              i32.const 3
              i32.and
              i32.const 1
              i32.sub
              br_table 1 (;@4;) 2 (;@3;) 3 (;@2;) 0 (;@5;)
            end
            local.get 1
            local.get 0
            i32.const 1
            call $fn_2151
            local.set 0
            br 3 (;@1;)
          end
          local.get 1
          local.get 0
          call $fn_2152
          local.set 0
          br 2 (;@1;)
        end
        local.get 1
        local.get 0
        i32.const 1
        call $fn_2151
        f64.neg
        local.set 0
        br 1 (;@1;)
      end
      local.get 1
      local.get 0
      call $fn_2152
      f64.neg
      local.set 0
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0
    local.get 0)
  ;; Function 9906
  ;; Initial table slot: 2548
  (func $fn_9906 (type 26) (param f64 f64 f64) (result f64)
    local.get 0
    f64.const 0x1.ca5dc1a47a9e3p+5 (;=57.2958;)
    f64.mul)
  ;; Function 9907
  ;; Public source: SkSL::FunctionCall::description(SkSL::OperatorPrecedence) const | src/sksl/ir/SkSLFunctionCall.cpp | match: close
  ;; Initial table slot: 2601
  (func $fn_9907 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i64 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    local.get 1
    i32.load offset=16
    i64.load offset=12 align=4
    local.tee 7
    i64.const 9223372002495037440
    i64.lt_u
    if  ;; label = @1
      local.get 7
      i64.const 32
      i64.shr_u
      local.tee 8
      i32.wrap_i64
      local.set 3
      block  ;; label = @2
        block  ;; label = @3
          local.get 7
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
            i32.store offset=16
            local.get 2
            local.get 5
            i32.store offset=8
            local.get 2
            local.get 3
            i32.store offset=12
            br 1 (;@3;)
          end
          local.get 2
          local.get 8
          i64.store8 offset=19
          local.get 2
          i32.const 8
          i32.add
          local.set 5
          local.get 7
          i64.const 4294967296
          i64.lt_u
          br_if 1 (;@2;)
        end
        local.get 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        local.get 7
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
      i32.const 8
      i32.add
      i32.const 111612
      i32.const 1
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
      i32.load8_s offset=19
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 2
        i32.load offset=16
        drop
        local.get 2
        i32.load offset=8
        call $free
      end
      block  ;; label = @2
        i32.const 1853644
        i32.atomic.load8_u
        i32.const 1
        i32.and
        br_if 0 (;@2;)
        i32.const 1853644
        call $fn_215
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.const 0
        i32.store offset=16
        local.get 2
        i64.const 0
        i64.store offset=8
        local.get 2
        i32.const 20
        i32.add
        i32.const 115773
        call $fn_862
        drop
        local.get 2
        i32.const 8
        i32.add
        local.tee 3
        call $fn_919
        local.get 3
        call $fn_918
        i32.const 1853644
        i32.const 257
        i32.store16 align=1
      end
      local.get 2
      i32.const 1
      i32.store8 offset=7
      block  ;; label = @2
        local.get 1
        i32.load offset=32
        local.tee 5
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=28
        local.set 1
        local.get 0
        i32.const 1853620
        i32.const 1853632
        local.get 2
        i32.load8_u offset=7
        i32.const 1
        i32.and
        local.tee 3
        select
        i32.load
        i32.const 1853620
        i32.const 1853632
        local.get 3
        select
        i32.const 1853631
        i32.const 1853643
        local.get 3
        select
        i32.load8_s
        local.tee 4
        i32.const 0
        i32.lt_s
        local.tee 6
        select
        i32.const 1853624
        i32.const 1853636
        local.get 3
        select
        i32.load
        local.get 4
        local.get 6
        select
        call $fn_212
        drop
        local.get 2
        i32.const 8
        i32.add
        local.tee 3
        local.get 1
        i32.load
        local.tee 4
        i32.const 17
        local.get 4
        i32.load
        i32.load offset=28
        call_indirect (type 4)
        local.get 0
        local.get 2
        i32.load offset=8
        local.get 3
        local.get 2
        i32.load8_s offset=19
        local.tee 3
        i32.const 0
        i32.lt_s
        local.tee 4
        select
        local.get 2
        i32.load offset=12
        local.get 3
        local.get 4
        select
        call $fn_212
        drop
        local.get 2
        i32.load8_s offset=19
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 2
          i32.load offset=16
          drop
          local.get 2
          i32.load offset=8
          call $free
        end
        local.get 5
        i32.const 1
        i32.eq
        br_if 0 (;@2;)
        local.get 1
        local.get 5
        i32.const 2
        i32.shl
        i32.add
        local.set 3
        local.get 1
        i32.const 4
        i32.add
        local.set 1
        loop  ;; label = @3
          local.get 0
          i32.const 1853632
          i32.load
          i32.const 1853632
          i32.const 1853643
          i32.load8_s
          local.tee 5
          i32.const 0
          i32.lt_s
          local.tee 4
          select
          i32.const 1853636
          i32.load
          local.get 5
          local.get 4
          select
          call $fn_212
          drop
          local.get 2
          i32.const 8
          i32.add
          local.tee 5
          local.get 1
          i32.load
          local.tee 4
          i32.const 17
          local.get 4
          i32.load
          i32.load offset=28
          call_indirect (type 4)
          local.get 0
          local.get 2
          i32.load offset=8
          local.get 5
          local.get 2
          i32.load8_s offset=19
          local.tee 5
          i32.const 0
          i32.lt_s
          local.tee 4
          select
          local.get 2
          i32.load offset=12
          local.get 5
          local.get 4
          select
          call $fn_212
          drop
          local.get 2
          i32.load8_s offset=19
          i32.const 0
          i32.lt_s
          if  ;; label = @4
            local.get 2
            i32.load offset=16
            drop
            local.get 2
            i32.load offset=8
            call $free
          end
          local.get 1
          i32.const 4
          i32.add
          local.tee 1
          local.get 3
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 0
      i32.const 111313
      i32.const 1
      call $fn_212
      drop
      local.get 2
      i32.const 32
      i32.add
      global.set 0
      return
    end
    call $fn_225
    unreachable)
  ;; Function 9908
  ;; Public source: SkSL::FunctionCall::clone(SkSL::Position) const | src/sksl/ir/SkSLFunctionCall.cpp | match: exact
  ;; Initial table slot: 2600
  (func $fn_9908 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i64)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    i64.load offset=12 align=4
    local.set 5
    local.get 2
    i32.const 8
    i32.add
    local.get 0
    i32.const 20
    i32.add
    call $fn_2061
    local.get 0
    i32.load offset=40
    local.set 0
    i32.const 44
    call $fn_245
    local.set 3
    local.get 1
    i32.load
    local.set 1
    local.get 2
    i64.const 17179869184
    i64.store offset=40 align=4
    local.get 2
    local.get 2
    i32.const 28
    i32.add
    i32.store offset=36
    local.get 2
    i32.const 36
    i32.add
    local.tee 4
    local.get 2
    i32.const 16
    i32.add
    call $fn_342
    local.get 3
    i32.const 39
    i32.store offset=8
    local.get 3
    local.get 1
    i32.store offset=4
    local.get 3
    local.get 3
    i32.const 20
    i32.add
    i32.store offset=28
    local.get 3
    local.get 5
    i64.store offset=12 align=4
    local.get 3
    i32.const 935104
    i32.store
    local.get 3
    i64.const 17179869184
    i64.store offset=32 align=4
    local.get 3
    i32.const 28
    i32.add
    local.get 4
    call $fn_342
    local.get 3
    local.get 0
    local.get 3
    local.get 0
    select
    i32.store offset=40
    local.get 2
    i32.load offset=40
    local.tee 1
    if  ;; label = @1
      local.get 2
      i32.load offset=36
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
    i32.load8_u offset=44
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 2
      i32.load offset=36
      call $free_if_nonzero_208
    end
    local.get 2
    i32.load offset=20
    local.tee 1
    if  ;; label = @1
      local.get 2
      i32.load offset=16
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
    i32.load8_u offset=24
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 2
      i32.load offset=16
      call $free_if_nonzero_208
    end
    local.get 2
    i32.const 48
    i32.add
    global.set 0
    local.get 3)
  ;; Function 9909
  ;; Public source: SkFILEStream::seek(unsigned long) | src/core/SkStream.cpp | match: exact
  ;; Initial table slot: 24
  (func $fn_9909 (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 0
    local.get 0
    i32.load offset=12
    local.tee 2
    i32.const -1
    local.get 0
    i32.load offset=16
    local.get 1
    i32.add
    local.tee 0
    local.get 0
    local.get 1
    i32.lt_u
    select
    local.tee 0
    local.get 0
    local.get 2
    i32.gt_u
    select
    i32.store offset=20
    i32.const 1)
  ;; Function 9910
  ;; Public source: SkSL::ChildCall::description(SkSL::OperatorPrecedence) const | src/sksl/ir/SkSLChildCall.cpp | match: close
  ;; Initial table slot: 2547
  (func $fn_9910 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i64 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    local.get 1
    i32.load offset=16
    i64.load offset=12 align=4
    local.tee 7
    i64.const 9223372002495037440
    i64.lt_u
    if  ;; label = @1
      local.get 7
      i64.const 32
      i64.shr_u
      local.tee 8
      i32.wrap_i64
      local.set 3
      block  ;; label = @2
        block  ;; label = @3
          local.get 7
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
            i32.store offset=16
            local.get 2
            local.get 5
            i32.store offset=8
            local.get 2
            local.get 3
            i32.store offset=12
            br 1 (;@3;)
          end
          local.get 2
          local.get 8
          i64.store8 offset=19
          local.get 2
          i32.const 8
          i32.add
          local.set 5
          local.get 7
          i64.const 4294967296
          i64.lt_u
          br_if 1 (;@2;)
        end
        local.get 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        local.get 7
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
      i32.const 8
      i32.add
      i32.const 111421
      i32.const 6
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
      i32.load8_s offset=19
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 2
        i32.load offset=16
        drop
        local.get 2
        i32.load offset=8
        call $free
      end
      block  ;; label = @2
        i32.const 1853644
        i32.atomic.load8_u
        i32.const 1
        i32.and
        br_if 0 (;@2;)
        i32.const 1853644
        call $fn_215
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.const 0
        i32.store offset=16
        local.get 2
        i64.const 0
        i64.store offset=8
        local.get 2
        i32.const 20
        i32.add
        i32.const 115773
        call $fn_862
        drop
        local.get 2
        i32.const 8
        i32.add
        local.tee 3
        call $fn_919
        local.get 3
        call $fn_918
        i32.const 1853644
        i32.const 257
        i32.store16 align=1
      end
      local.get 2
      i32.const 1
      i32.store8 offset=7
      block  ;; label = @2
        local.get 1
        i32.load offset=32
        local.tee 5
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=28
        local.set 1
        local.get 0
        i32.const 1853620
        i32.const 1853632
        local.get 2
        i32.load8_u offset=7
        i32.const 1
        i32.and
        local.tee 3
        select
        i32.load
        i32.const 1853620
        i32.const 1853632
        local.get 3
        select
        i32.const 1853631
        i32.const 1853643
        local.get 3
        select
        i32.load8_s
        local.tee 4
        i32.const 0
        i32.lt_s
        local.tee 6
        select
        i32.const 1853624
        i32.const 1853636
        local.get 3
        select
        i32.load
        local.get 4
        local.get 6
        select
        call $fn_212
        drop
        local.get 2
        i32.const 8
        i32.add
        local.tee 3
        local.get 1
        i32.load
        local.tee 4
        i32.const 17
        local.get 4
        i32.load
        i32.load offset=28
        call_indirect (type 4)
        local.get 0
        local.get 2
        i32.load offset=8
        local.get 3
        local.get 2
        i32.load8_s offset=19
        local.tee 3
        i32.const 0
        i32.lt_s
        local.tee 4
        select
        local.get 2
        i32.load offset=12
        local.get 3
        local.get 4
        select
        call $fn_212
        drop
        local.get 2
        i32.load8_s offset=19
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 2
          i32.load offset=16
          drop
          local.get 2
          i32.load offset=8
          call $free
        end
        local.get 5
        i32.const 1
        i32.eq
        br_if 0 (;@2;)
        local.get 1
        local.get 5
        i32.const 2
        i32.shl
        i32.add
        local.set 3
        local.get 1
        i32.const 4
        i32.add
        local.set 1
        loop  ;; label = @3
          local.get 0
          i32.const 1853632
          i32.load
          i32.const 1853632
          i32.const 1853643
          i32.load8_s
          local.tee 5
          i32.const 0
          i32.lt_s
          local.tee 4
          select
          i32.const 1853636
          i32.load
          local.get 5
          local.get 4
          select
          call $fn_212
          drop
          local.get 2
          i32.const 8
          i32.add
          local.tee 5
          local.get 1
          i32.load
          local.tee 4
          i32.const 17
          local.get 4
          i32.load
          i32.load offset=28
          call_indirect (type 4)
          local.get 0
          local.get 2
          i32.load offset=8
          local.get 5
          local.get 2
          i32.load8_s offset=19
          local.tee 5
          i32.const 0
          i32.lt_s
          local.tee 4
          select
          local.get 2
          i32.load offset=12
          local.get 5
          local.get 4
          select
          call $fn_212
          drop
          local.get 2
          i32.load8_s offset=19
          i32.const 0
          i32.lt_s
          if  ;; label = @4
            local.get 2
            i32.load offset=16
            drop
            local.get 2
            i32.load offset=8
            call $free
          end
          local.get 1
          i32.const 4
          i32.add
          local.tee 1
          local.get 3
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 0
      i32.const 111313
      i32.const 1
      call $fn_212
      drop
      local.get 2
      i32.const 32
      i32.add
      global.set 0
      return
    end
    call $fn_225
    unreachable)
  ;; Function 9911
  ;; Public source: SkSL::ChildCall::clone(SkSL::Position) const | src/sksl/ir/SkSLChildCall.cpp | match: exact
  ;; Initial table slot: 2546
  (func $fn_9911 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i64)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    i64.load offset=12 align=4
    local.set 5
    local.get 2
    i32.const 8
    i32.add
    local.get 0
    i32.const 20
    i32.add
    call $fn_2061
    i32.const 40
    call $fn_245
    local.set 3
    local.get 1
    i32.load
    local.set 0
    local.get 2
    i64.const 17179869184
    i64.store offset=40 align=4
    local.get 2
    local.get 2
    i32.const 28
    i32.add
    i32.store offset=36
    local.get 2
    i32.const 36
    i32.add
    local.tee 1
    local.get 2
    i32.const 16
    i32.add
    call $fn_342
    local.get 3
    i32.const 26
    i32.store offset=8
    local.get 3
    local.get 0
    i32.store offset=4
    local.get 3
    local.get 3
    i32.const 20
    i32.add
    i32.store offset=28
    local.get 3
    local.get 5
    i64.store offset=12 align=4
    local.get 3
    i32.const 935064
    i32.store
    local.get 3
    i64.const 17179869184
    i64.store offset=32 align=4
    local.get 3
    i32.const 28
    i32.add
    local.get 1
    call $fn_342
    local.get 2
    i32.load offset=40
    local.tee 1
    if  ;; label = @1
      local.get 2
      i32.load offset=36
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
    i32.load8_u offset=44
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 2
      i32.load offset=36
      call $free_if_nonzero_208
    end
    local.get 2
    i32.load offset=20
    local.tee 1
    if  ;; label = @1
      local.get 2
      i32.load offset=16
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
    i32.load8_u offset=24
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 2
      i32.load offset=16
      call $free_if_nonzero_208
    end
    local.get 2
    i32.const 48
    i32.add
    global.set 0
    local.get 3)
  ;; Function 9912
  ;; Public source: SkSL::PostfixExpression::clone(SkSL::Position) const | src/sksl/ir/SkSLPostfixExpression.cpp | match: exact
  ;; Initial table slot: 2542
  (func $fn_9912 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    local.get 0
    i32.load offset=16
    local.tee 2
    i32.load offset=4
    local.tee 4
    i32.store offset=12
    local.get 2
    i32.load
    i32.load offset=24
    local.set 5
    local.get 3
    local.get 4
    i32.store offset=8
    local.get 2
    local.get 3
    i32.const 8
    i32.add
    local.get 5
    call_indirect (type 3)
    local.set 2
    local.get 0
    i32.load8_u offset=20
    local.set 4
    i32.const 24
    call $fn_245
    local.set 0
    local.get 1
    i32.load
    local.set 1
    local.get 0
    local.get 2
    i32.load offset=12
    i32.store offset=12
    local.get 0
    i32.const 44
    i32.store offset=8
    local.get 0
    local.get 1
    i32.store offset=4
    local.get 0
    local.get 4
    i32.store8 offset=20
    local.get 0
    local.get 2
    i32.store offset=16
    local.get 0
    i32.const 935024
    i32.store
    local.get 3
    i32.const 16
    i32.add
    global.set 0
    local.get 0)
  ;; Function 9913
  ;; Public source: SkSL::PostfixExpression::description(SkSL::OperatorPrecedence) const | src/sksl/ir/SkSLPostfixExpression.cpp | match: exact
  ;; Initial table slot: 2543
  (func $fn_9913 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 96
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    local.get 2
    i32.const 3
    i32.lt_u
    local.tee 5
    i32.store8 offset=63
    block  ;; label = @1
      local.get 2
      i32.const 2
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
    local.tee 4
    local.get 5
    i32.or
    i32.const 0
    i32.store8
    local.get 3
    i32.const 40
    i32.add
    local.tee 6
    local.get 1
    i32.load offset=16
    local.tee 7
    i32.const 2
    local.get 7
    i32.load
    i32.load offset=28
    call_indirect (type 4)
    local.get 3
    local.get 4
    local.get 3
    i32.load offset=40
    local.get 6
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
    local.get 1
    i32.load8_u offset=20
    i32.store8 offset=19
    local.get 3
    i32.const 20
    i32.add
    local.get 3
    i32.const 19
    i32.add
    call $fn_722
    local.get 3
    i32.load offset=24
    local.tee 1
    i32.const 2147483640
    i32.lt_u
    if  ;; label = @1
      local.get 3
      i32.load offset=20
      local.set 6
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.const 11
          i32.ge_u
          if  ;; label = @4
            local.get 1
            i32.const 7
            i32.or
            local.tee 7
            i32.const 1
            i32.add
            call $allocate_or_abort_207
            local.set 4
            local.get 3
            local.get 7
            i32.const 2147483647
            i32.sub
            i32.store offset=36
            local.get 3
            local.get 4
            i32.store offset=28
            local.get 3
            local.get 1
            i32.store offset=32
            br 1 (;@3;)
          end
          local.get 3
          local.get 1
          i32.store8 offset=39
          local.get 3
          i32.const 28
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
        local.get 6
        local.get 1
        memory.copy
      end
      local.get 1
      local.get 4
      i32.add
      i32.const 0
      i32.store8
      local.get 3
      local.get 3
      i32.const -64
      i32.sub
      local.get 3
      i32.load offset=28
      local.get 3
      i32.const 28
      i32.add
      local.get 3
      i32.load8_s offset=39
      local.tee 1
      i32.const 0
      i32.lt_s
      local.tee 4
      select
      local.get 3
      i32.load offset=32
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
      i32.const 2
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
      i32.const 255
      i32.and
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
      i32.load8_s offset=39
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 3
        i32.load offset=36
        drop
        local.get 3
        i32.load offset=28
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
  ;; Function 9914
  ;; Public source: SkSL::IndexExpression::clone(SkSL::Position) const | src/sksl/ir/SkSLIndexExpression.cpp | match: exact
  ;; Initial table slot: 2538
  (func $fn_9914 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    i32.const 24
    call $fn_245
    local.set 3
    local.get 1
    i32.load
    local.set 6
    local.get 2
    local.get 0
    i32.load offset=16
    local.tee 1
    i32.load offset=4
    local.tee 4
    i32.store offset=12
    local.get 1
    i32.load
    i32.load offset=24
    local.set 5
    local.get 2
    local.get 4
    i32.store offset=8
    local.get 1
    local.get 2
    i32.const 8
    i32.add
    local.get 5
    call_indirect (type 3)
    local.set 4
    local.get 2
    local.get 0
    i32.load offset=20
    local.tee 1
    i32.load offset=4
    local.tee 5
    i32.store offset=12
    local.get 1
    i32.load
    i32.load offset=24
    local.set 7
    local.get 2
    local.get 5
    i32.store offset=4
    local.get 1
    local.get 2
    i32.const 4
    i32.add
    local.get 7
    call_indirect (type 3)
    local.set 1
    local.get 3
    local.get 0
    i32.load offset=12
    i32.store offset=12
    local.get 3
    i32.const 40
    i32.store offset=8
    local.get 3
    local.get 6
    i32.store offset=4
    local.get 3
    local.get 1
    i32.store offset=20
    local.get 3
    local.get 4
    i32.store offset=16
    local.get 3
    i32.const 934984
    i32.store
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    local.get 3)
  ;; Function 9915
  ;; Public source: SkSL::IndexExpression::~IndexExpression() | match: likely
  ;; Initial table slot: 2537
  (func $fn_9915 (type 0) (param i32)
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
  ;; Function 9916
  ;; Public source: SkSL::IndexExpression::~IndexExpression() | src/sksl/ir/SkSLIndexExpression.cpp | match: exact
  ;; Initial table slot: 2536
  (func $fn_9916 (type 1) (param i32) (result i32)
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
  ;; Function 9917
  ;; Initial table slot: 23
  (func $fn_9917 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=20
    local.get 0
    i32.load offset=16
    i32.sub)
  ;; Function 9918
  ;; Public source: SkSL::IndexExpression::description(SkSL::OperatorPrecedence) const | src/sksl/ir/SkSLIndexExpression.cpp | match: exact
  ;; Initial table slot: 2539
  (func $fn_9918 (type 4) (param i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 2
    global.set 0
    local.get 2
    i32.const 20
    i32.add
    local.tee 3
    local.get 1
    i32.load offset=16
    local.tee 4
    i32.const 2
    local.get 4
    i32.load
    i32.load offset=28
    call_indirect (type 4)
    local.get 2
    local.get 3
    i32.const 70310
    i32.const 1
    call $fn_212
    local.tee 3
    i32.load offset=8
    i32.store offset=40
    local.get 2
    local.get 3
    i64.load align=4
    i64.store offset=32
    local.get 3
    i64.const 0
    i64.store align=4
    local.get 3
    i32.const 0
    i32.store offset=8
    local.get 2
    i32.const 8
    i32.add
    local.tee 3
    local.get 1
    i32.load offset=20
    local.tee 1
    i32.const 17
    local.get 1
    i32.load
    i32.load offset=28
    call_indirect (type 4)
    local.get 2
    local.get 2
    i32.const 32
    i32.add
    local.get 2
    i32.load offset=8
    local.get 3
    local.get 2
    i32.load8_s offset=19
    local.tee 1
    i32.const 0
    i32.lt_s
    local.tee 3
    select
    local.get 2
    i32.load offset=12
    local.get 1
    local.get 3
    select
    call $fn_212
    local.tee 1
    i32.load offset=8
    i32.store offset=56
    local.get 2
    local.get 1
    i64.load align=4
    i64.store offset=48
    local.get 1
    i64.const 0
    i64.store align=4
    local.get 1
    i32.const 0
    i32.store offset=8
    local.get 0
    local.get 2
    i32.const 48
    i32.add
    i32.const 70302
    i32.const 1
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
    i32.load8_s offset=59
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 2
      i32.load offset=56
      drop
      local.get 2
      i32.load offset=48
      call $free
    end
    local.get 2
    i32.load8_s offset=19
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 2
      i32.load offset=16
      drop
      local.get 2
      i32.load offset=8
      call $free
    end
    local.get 2
    i32.load8_s offset=43
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 2
      i32.load offset=40
      drop
      local.get 2
      i32.load offset=32
      call $free
    end
    local.get 2
    i32.load8_s offset=31
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 2
      i32.load offset=28
      drop
      local.get 2
      i32.load offset=20
      call $free
    end
    local.get 2
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 9919
  ;; Public source: SkSL::TernaryExpression::clone(SkSL::Position) const | src/sksl/ir/SkSLTernaryExpression.cpp | match: exact
  ;; Initial table slot: 2534
  (func $fn_9919 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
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
    local.tee 5
    i32.store offset=12
    local.get 3
    i32.load
    i32.load offset=24
    local.set 4
    local.get 2
    local.get 5
    i32.store offset=8
    local.get 3
    local.get 2
    i32.const 8
    i32.add
    local.get 4
    call_indirect (type 3)
    local.set 5
    local.get 2
    local.get 0
    i32.load offset=20
    local.tee 3
    i32.load offset=4
    local.tee 4
    i32.store offset=12
    local.get 3
    i32.load
    i32.load offset=24
    local.set 6
    local.get 2
    local.get 4
    i32.store offset=4
    local.get 3
    local.get 2
    i32.const 4
    i32.add
    local.get 6
    call_indirect (type 3)
    local.set 3
    local.get 2
    local.get 0
    i32.load offset=24
    local.tee 0
    i32.load offset=4
    local.tee 4
    i32.store offset=12
    local.get 0
    i32.load
    i32.load offset=24
    local.set 6
    local.get 2
    local.get 4
    i32.store
    local.get 0
    local.get 2
    local.get 6
    call_indirect (type 3)
    local.set 4
    i32.const 28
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
    i32.const 48
    i32.store offset=8
    local.get 0
    local.get 1
    i32.store offset=4
    local.get 0
    local.get 4
    i32.store offset=24
    local.get 0
    local.get 3
    i32.store offset=20
    local.get 0
    local.get 5
    i32.store offset=16
    local.get 0
    i32.const 934944
    i32.store
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    local.get 0)
  ;; Function 9920
  ;; Public source: SkSL::TernaryExpression::~TernaryExpression() | match: likely
  ;; Initial table slot: 2533
  (func $fn_9920 (type 0) (param i32)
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
  ;; Function 9921
  ;; Public source: SkSL::TernaryExpression::~TernaryExpression() | src/sksl/ir/SkSLTernaryExpression.cpp | match: exact
  ;; Initial table slot: 2532
  (func $fn_9921 (type 1) (param i32) (result i32)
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
  ;; Function 9922
  ;; Public source: SkSL::TernaryExpression::description(SkSL::OperatorPrecedence) const | src/sksl/ir/SkSLTernaryExpression.cpp | match: exact
  ;; Initial table slot: 2535
  (func $fn_9922 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 144
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    local.get 2
    i32.const 16
    i32.lt_u
    local.tee 4
    i32.store8 offset=63
    block  ;; label = @1
      local.get 2
      i32.const 15
      i32.gt_u
      local.tee 6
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
    local.tee 5
    local.get 1
    i32.load offset=16
    local.tee 7
    i32.const 15
    local.get 7
    i32.load
    i32.load offset=28
    call_indirect (type 4)
    local.get 3
    local.get 2
    local.get 3
    i32.load offset=40
    local.get 5
    local.get 3
    i32.load8_s offset=51
    local.tee 2
    i32.const 0
    i32.lt_s
    local.tee 5
    select
    local.get 3
    i32.load offset=44
    local.get 2
    local.get 5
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
    local.get 3
    i32.const -64
    i32.sub
    i32.const 114960
    i32.const 3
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
    i32.const 28
    i32.add
    local.tee 2
    local.get 1
    i32.load offset=20
    local.tee 5
    i32.const 15
    local.get 5
    i32.load
    i32.load offset=28
    call_indirect (type 4)
    local.get 3
    local.get 3
    i32.const 80
    i32.add
    local.get 3
    i32.load offset=28
    local.get 2
    local.get 3
    i32.load8_s offset=39
    local.tee 2
    i32.const 0
    i32.lt_s
    local.tee 5
    select
    local.get 3
    i32.load offset=32
    local.get 2
    local.get 5
    select
    call $fn_212
    local.tee 2
    i32.load offset=8
    i32.store offset=104
    local.get 3
    local.get 2
    i64.load align=4
    i64.store offset=96
    local.get 2
    i64.const 0
    i64.store align=4
    local.get 2
    i32.const 0
    i32.store offset=8
    local.get 3
    local.get 3
    i32.const 96
    i32.add
    i32.const 115623
    i32.const 3
    call $fn_212
    local.tee 2
    i32.load offset=8
    i32.store offset=120
    local.get 3
    local.get 2
    i64.load align=4
    i64.store offset=112
    local.get 2
    i64.const 0
    i64.store align=4
    local.get 2
    i32.const 0
    i32.store offset=8
    local.get 3
    i32.const 16
    i32.add
    local.tee 2
    local.get 1
    i32.load offset=24
    local.tee 1
    i32.const 15
    local.get 1
    i32.load
    i32.load offset=28
    call_indirect (type 4)
    local.get 3
    local.get 3
    i32.const 112
    i32.add
    local.get 3
    i32.load offset=16
    local.get 2
    local.get 3
    i32.load8_s offset=27
    local.tee 1
    i32.const 0
    i32.lt_s
    local.tee 2
    select
    local.get 3
    i32.load offset=20
    local.get 1
    local.get 2
    select
    call $fn_212
    local.tee 1
    i32.const 8
    i32.add
    local.tee 2
    i32.load
    i32.store offset=136
    local.get 3
    local.get 1
    i64.load align=4
    i64.store offset=128
    local.get 1
    i64.const 0
    i64.store align=4
    local.get 2
    i32.const 0
    i32.store
    local.get 3
    local.get 4
    i32.store8 offset=15
    i32.const 0
    local.set 1
    local.get 6
    i32.eqz
    if  ;; label = @1
      local.get 4
      if  ;; label = @2
        local.get 3
        i32.const 4
        i32.add
        i32.const 111313
        local.get 4
        memory.copy
      end
      local.get 3
      i32.load offset=8
      local.set 2
      local.get 3
      i32.load8_u offset=15
      local.set 1
    end
    local.get 4
    local.get 3
    i32.const 4
    i32.add
    local.tee 6
    i32.or
    i32.const 0
    i32.store8
    local.get 0
    local.get 3
    i32.const 128
    i32.add
    local.get 3
    i32.load offset=4
    local.get 6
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
    i32.load8_s offset=15
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 3
      i32.load offset=12
      drop
      local.get 3
      i32.load offset=4
      call $free
    end
    local.get 3
    i32.load8_s offset=139
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 3
      i32.load offset=136
      drop
      local.get 3
      i32.load offset=128
      call $free
    end
    local.get 3
    i32.load8_s offset=27
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 3
      i32.load offset=24
      drop
      local.get 3
      i32.load offset=16
      call $free
    end
    local.get 3
    i32.load8_s offset=123
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 3
      i32.load offset=120
      drop
      local.get 3
      i32.load offset=112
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
    i32.load8_s offset=39
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 3
      i32.load offset=36
      drop
      local.get 3
      i32.load offset=28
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
    i32.const 144
    i32.add
    global.set 0)
  ;; Function 9923
  ;; Public source: SkSL::DiscardStatement::description() const | src/sksl/ir/SkSLDiscardStatement.cpp | match: exact
  ;; Initial table slot: 2531
  (func $fn_9923 (type 2) (param i32 i32)
    local.get 0
    i32.const 0
    i32.store8 offset=8
    local.get 0
    i64.const 4279671308514716004
    i64.store align=4
    local.get 0
    i32.const 8
    i32.store8 offset=11)
  ;; Function 9924
  ;; Public source: SkSL::remove_break_statements(std::__2::unique_ptr<SkSL::Statement, std::__2::default_delete<SkSL::Statement>>&)::RemoveBreaksWriter::visitStatementPtr(std::__2::unique_ptr<SkSL::Statement, std::__2::default_delete<SkSL::Statement>>&) | src/sksl/ir/SkSLSwitchStatement.cpp | match: exact
  ;; Initial table slot: 2529
  (func $fn_9924 (type 3) (param i32 i32) (result i32)
    (local i32)
    block (result i32)  ;; label = @1
      local.get 1
      i32.load
      local.tee 2
      i32.load offset=8
      i32.const 13
      i32.eq
      if  ;; label = @2
        i32.const 12
        call $fn_245
        local.tee 2
        i64.const 85916123135
        i64.store offset=4 align=4
        local.get 2
        i32.const 935440
        i32.store
        local.get 1
        i32.load
        local.set 0
        local.get 1
        local.get 2
        i32.store
        i32.const 0
        local.get 0
        i32.eqz
        br_if 1 (;@1;)
        drop
        local.get 0
        local.get 0
        i32.load
        i32.load offset=4
        call_indirect (type 0)
        i32.const 0
        return
      end
      local.get 0
      local.get 2
      local.get 0
      i32.load
      i32.load offset=12
      call_indirect (type 3)
    end)
  ;; Function 9925
  ;; Initial table slot: 30
  (func $fn_9925 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32)
    i32.const 24
    call $allocate_or_abort_207
    local.set 1
    local.get 0
    i32.load offset=4
    local.set 4
    local.get 0
    i32.load offset=8
    local.tee 2
    if  ;; label = @1
      local.get 2
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 0
    i32.load offset=16
    local.set 3
    local.get 1
    local.get 0
    i32.load offset=12
    local.tee 0
    i32.store offset=12
    local.get 1
    local.get 2
    i32.store offset=8
    local.get 1
    local.get 4
    i32.store offset=4
    local.get 1
    i32.const 908724
    i32.store
    local.get 1
    local.get 0
    local.get 3
    local.get 0
    local.get 3
    i32.lt_u
    select
    local.tee 0
    i32.store offset=20
    local.get 1
    local.get 0
    i32.store offset=16
    local.get 1)
  ;; Function 9926
  ;; Public source: SkSL::SwitchStatement::description() const | src/sksl/ir/SkSLSwitchStatement.cpp | match: exact
  ;; Initial table slot: 2525
  (func $fn_9926 (type 2) (param i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 2
    global.set 0
    local.get 2
    i32.const 20
    i32.add
    local.tee 3
    local.get 1
    i32.load offset=12
    local.tee 4
    i32.const 17
    local.get 4
    i32.load
    i32.load offset=28
    call_indirect (type 4)
    local.get 2
    local.get 3
    i32.const 111545
    i32.const 8
    call $fn_260
    local.tee 3
    i32.load offset=8
    i32.store offset=40
    local.get 2
    local.get 3
    i64.load align=4
    i64.store offset=32
    local.get 3
    i64.const 0
    i64.store align=4
    local.get 3
    i32.const 0
    i32.store offset=8
    local.get 2
    local.get 2
    i32.const 32
    i32.add
    i32.const 115947
    i32.const 2
    call $fn_212
    local.tee 3
    i32.load offset=8
    i32.store offset=56
    local.get 2
    local.get 3
    i64.load align=4
    i64.store offset=48
    local.get 3
    i64.const 0
    i64.store align=4
    local.get 3
    i32.const 0
    i32.store offset=8
    local.get 2
    i32.const 8
    i32.add
    local.tee 3
    local.get 1
    i32.load offset=16
    local.tee 1
    local.get 1
    i32.load
    i32.load offset=8
    call_indirect (type 2)
    local.get 0
    local.get 2
    i32.const 48
    i32.add
    local.get 2
    i32.load offset=8
    local.get 3
    local.get 2
    i32.load8_s offset=19
    local.tee 1
    i32.const 0
    i32.lt_s
    local.tee 3
    select
    local.get 2
    i32.load offset=12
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
    i32.load8_s offset=19
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 2
      i32.load offset=16
      drop
      local.get 2
      i32.load offset=8
      call $free
    end
    local.get 2
    i32.load8_s offset=59
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 2
      i32.load offset=56
      drop
      local.get 2
      i32.load offset=48
      call $free
    end
    local.get 2
    i32.load8_s offset=43
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 2
      i32.load offset=40
      drop
      local.get 2
      i32.load offset=32
      call $free
    end
    local.get 2
    i32.load8_s offset=31
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 2
      i32.load offset=28
      drop
      local.get 2
      i32.load offset=20
      call $free
    end
    local.get 2
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 9927
  ;; Public source: SkSL::Transform::HoistSwitchVarDeclarationsAtTopLevel(SkSL::Context const&, skia_private::STArray<2, std::__2::unique_ptr<SkSL::Statement, std::__2::default_delete<SkSL::Statement>>, true>&, SkSL::SymbolTable&, SkSL::Position)::HoistSwitchVarDeclsVisitor::~HoistSwitchVarDeclsVisitor() | match: likely
  ;; Initial table slot: 2517
  (func $fn_9927 (type 0) (param i32)
    local.get 0
    i32.const 934788
    i32.store
    local.get 0
    i32.load8_u offset=16
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=8
      call $free_if_nonzero_208
    end
    local.get 0
    call $free)
  ;; Function 9928
  ;; Public source: SkSL::Transform::HoistSwitchVarDeclarationsAtTopLevel(SkSL::Context const&, skia_private::STArray<2, std::__2::unique_ptr<SkSL::Statement, std::__2::default_delete<SkSL::Statement>>, true>&, SkSL::SymbolTable&, SkSL::Position)::HoistSwitchVarDeclsVisitor::~HoistSwitchVarDeclsVisitor() | src/sksl/transform/SkSLHoistSwitchVarDeclarationsAtTopLevel.cpp | match: exact
  ;; Initial table slot: 2516
  (func $fn_9928 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 934788
    i32.store
    local.get 0
    i32.load8_u offset=16
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=8
      call $free_if_nonzero_208
    end
    local.get 0)
  ;; Function 9929
  ;; Public source: SkSL::Transform::HoistSwitchVarDeclarationsAtTopLevel(SkSL::Context const&, skia_private::STArray<2, std::__2::unique_ptr<SkSL::Statement, std::__2::default_delete<SkSL::Statement>>, true>&, SkSL::SymbolTable&, SkSL::Position)::HoistSwitchVarDeclsVisitor::visitStatementPtr(std::__2::unique_ptr<SkSL::Statement, std::__2::default_delete<SkSL::Statement>>&) | src/sksl/transform/SkSLHoistSwitchVarDeclarationsAtTopLevel.cpp | match: exact
  ;; Initial table slot: 2519
  (func $fn_9929 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.load
            local.tee 4
            i32.load offset=8
            i32.const 12
            i32.sub
            br_table 1 (;@3;) 3 (;@1;) 3 (;@1;) 3 (;@1;) 3 (;@1;) 3 (;@1;) 3 (;@1;) 3 (;@1;) 3 (;@1;) 3 (;@1;) 3 (;@1;) 0 (;@4;) 2 (;@2;) 3 (;@1;)
          end
          local.get 0
          local.get 4
          local.get 0
          i32.load
          i32.load offset=12
          call_indirect (type 3)
          local.set 3
          br 2 (;@1;)
        end
        local.get 4
        i32.load offset=36
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        local.get 0
        local.get 4
        local.get 0
        i32.load
        i32.load offset=12
        call_indirect (type 3)
        local.set 3
        br 1 (;@1;)
      end
      local.get 2
      local.get 1
      i32.store offset=12
      local.get 0
      i32.const 8
      i32.add
      local.get 2
      i32.const 12
      i32.add
      call $fn_403
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    local.get 3)
  ;; Function 9930
  ;; Public source: SkSL::SwitchCase::description() const | src/sksl/ir/SkSLSwitchCase.cpp | match: exact
  ;; Initial table slot: 2515
  (func $fn_9930 (type 2) (param i32 i32)
    (local i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 2
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.load8_u offset=12
      i32.eqz
      if  ;; label = @2
        local.get 2
        i32.const 20
        i32.add
        local.tee 3
        local.get 1
        i64.load offset=16
        call $fn_1142
        local.get 2
        local.get 3
        i32.const 114702
        i32.const 5
        call $fn_260
        local.tee 3
        i32.load offset=8
        i32.store offset=40
        local.get 2
        local.get 3
        i64.load align=4
        i64.store offset=32
        local.get 3
        i64.const 0
        i64.store align=4
        local.get 3
        i32.const 0
        i32.store offset=8
        local.get 2
        local.get 2
        i32.const 32
        i32.add
        i32.const 126286
        i32.const 3
        call $fn_212
        local.tee 3
        i32.load offset=8
        i32.store offset=56
        local.get 2
        local.get 3
        i64.load align=4
        i64.store offset=48
        local.get 3
        i64.const 0
        i64.store align=4
        local.get 3
        i32.const 0
        i32.store offset=8
        local.get 2
        i32.const 8
        i32.add
        local.tee 3
        local.get 1
        i32.load offset=24
        local.tee 1
        local.get 1
        i32.load
        i32.load offset=8
        call_indirect (type 2)
        local.get 0
        local.get 2
        i32.const 48
        i32.add
        local.get 2
        i32.load offset=8
        local.get 3
        local.get 2
        i32.load8_s offset=19
        local.tee 1
        i32.const 0
        i32.lt_s
        local.tee 3
        select
        local.get 2
        i32.load offset=12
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
        i32.load8_s offset=19
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 2
          i32.load offset=16
          drop
          local.get 2
          i32.load offset=8
          call $free
        end
        local.get 2
        i32.load8_s offset=59
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 2
          i32.load offset=56
          drop
          local.get 2
          i32.load offset=48
          call $free
        end
        local.get 2
        i32.load8_s offset=43
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 2
          i32.load offset=40
          drop
          local.get 2
          i32.load offset=32
          call $free
        end
        local.get 2
        i32.load8_s offset=31
        i32.const 0
        i32.ge_s
        br_if 1 (;@1;)
        local.get 2
        i32.load offset=28
        drop
        local.get 2
        i32.load offset=20
        call $free
        br 1 (;@1;)
      end
      local.get 2
      i32.const 48
      i32.add
      local.tee 3
      local.get 1
      i32.load offset=24
      local.tee 1
      local.get 1
      i32.load
      i32.load offset=8
      call_indirect (type 2)
      local.get 0
      local.get 3
      i32.const 126279
      i32.const 10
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
      i32.load8_s offset=59
      i32.const 0
      i32.ge_s
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=56
      drop
      local.get 2
      i32.load offset=48
      call $free
    end
    local.get 2
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 9931
  ;; Initial table slot: 21
  (func $fn_9931 (type 1) (param i32) (result i32)
    local.get 0
    local.get 0
    i32.load offset=16
    i32.store offset=20
    i32.const 1)
  ;; Function 9932
  ;; Public source: SkSL::DoStatement::description() const | src/sksl/ir/SkSLDoStatement.cpp | match: exact
  ;; Initial table slot: 2512
  (func $fn_9932 (type 2) (param i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i32.const 20
    i32.add
    local.tee 3
    local.get 1
    i32.load offset=12
    local.tee 4
    local.get 4
    i32.load
    i32.load offset=8
    call_indirect (type 2)
    local.get 2
    local.get 3
    i32.const 114346
    i32.const 3
    call $fn_260
    local.tee 3
    i32.load offset=8
    i32.store offset=40
    local.get 2
    local.get 3
    i64.load align=4
    i64.store offset=32
    local.get 3
    i64.const 0
    i64.store align=4
    local.get 3
    i32.const 0
    i32.store offset=8
    local.get 2
    local.get 2
    i32.const 32
    i32.add
    i32.const 111559
    i32.const 8
    call $fn_212
    local.tee 3
    i32.load offset=8
    i32.store offset=56
    local.get 2
    local.get 3
    i64.load align=4
    i64.store offset=48
    local.get 3
    i64.const 0
    i64.store align=4
    local.get 3
    i32.const 0
    i32.store offset=8
    local.get 2
    i32.const 8
    i32.add
    local.tee 3
    local.get 1
    i32.load offset=16
    local.tee 1
    i32.const 17
    local.get 1
    i32.load
    i32.load offset=28
    call_indirect (type 4)
    local.get 2
    local.get 2
    i32.const 48
    i32.add
    local.get 2
    i32.load offset=8
    local.get 3
    local.get 2
    i32.load8_s offset=19
    local.tee 1
    i32.const 0
    i32.lt_s
    local.tee 3
    select
    local.get 2
    i32.load offset=12
    local.get 1
    local.get 3
    select
    call $fn_212
    local.tee 1
    i32.load offset=8
    i32.store offset=72
    local.get 2
    local.get 1
    i64.load align=4
    i64.store offset=64
    local.get 1
    i64.const 0
    i64.store align=4
    local.get 1
    i32.const 0
    i32.store offset=8
    local.get 0
    local.get 2
    i32.const -64
    i32.sub
    i32.const 104737
    i32.const 2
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
    i32.load8_s offset=75
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 2
      i32.load offset=72
      drop
      local.get 2
      i32.load offset=64
      call $free
    end
    local.get 2
    i32.load8_s offset=19
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 2
      i32.load offset=16
      drop
      local.get 2
      i32.load offset=8
      call $free
    end
    local.get 2
    i32.load8_s offset=59
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 2
      i32.load offset=56
      drop
      local.get 2
      i32.load offset=48
      call $free
    end
    local.get 2
    i32.load8_s offset=43
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 2
      i32.load offset=40
      drop
      local.get 2
      i32.load offset=32
      call $free
    end
    local.get 2
    i32.load8_s offset=31
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 2
      i32.load offset=28
      drop
      local.get 2
      i32.load offset=20
      call $free
    end
    local.get 2
    i32.const 80
    i32.add
    global.set 0)
  ;; Function 9933
  ;; Public source: SkSL::hoist_vardecl_symbols_into_outer_scope(SkSL::Context const&, SkSL::Block const&, SkSL::SymbolTable*, SkSL::SymbolTable*)::SymbolHoister::visitStatement(SkSL::Statement const&) | src/sksl/ir/SkSLForStatement.cpp | match: exact
  ;; Initial table slot: 2509
  (func $fn_9933 (type 3) (param i32 i32) (result i32)
    local.get 1
    i32.load offset=8
    i32.const 24
    i32.eq
    if  ;; label = @1
      local.get 0
      i32.load offset=8
      local.get 0
      i32.load offset=12
      local.get 1
      i32.load offset=12
      local.get 0
      i32.load offset=4
      call $fn_3414
      i32.const 0
      return
    end
    local.get 0
    local.get 1
    call $fn_451)
  ;; Function 9934
  ;; Public source: SkSL::ForStatement::~ForStatement() | match: likely
  ;; Initial table slot: 2505
  (func $fn_9934 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.load offset=44
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=44
    local.get 1
    if  ;; label = @1
      local.get 1
      call $free
    end
    local.get 0
    i32.load offset=40
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=40
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0
    i32.load offset=36
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=36
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0
    i32.load offset=32
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=32
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0
    i32.load offset=28
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=28
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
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
      call $fn_646
      call $free
    end
    local.get 0
    call $fn_606)
  ;; Function 9935
  ;; Public source: SkSL::ForStatement::~ForStatement() | src/sksl/ir/SkSLForStatement.cpp | match: exact
  ;; Initial table slot: 2504
  (func $fn_9935 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=44
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=44
    local.get 1
    if  ;; label = @1
      local.get 1
      call $free
    end
    local.get 0
    i32.load offset=40
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=40
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0
    i32.load offset=36
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=36
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0
    i32.load offset=32
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=32
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0
    i32.load offset=28
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=28
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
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
      call $fn_646
      call $free
    end
    local.get 0)
  ;; Function 9936
  ;; Public source: SkSL::ForStatement::description() const | src/sksl/ir/SkSLForStatement.cpp | match: exact
  ;; Initial table slot: 2506
  (func $fn_9936 (type 2) (param i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    i32.const 5
    i32.store8 offset=11
    local.get 0
    i32.const 0
    i32.store8 offset=5
    local.get 0
    i32.const 111539
    i32.load align=1
    i32.store align=1
    local.get 0
    i32.const 111543
    i32.load8_u
    i32.store8 offset=4
    block  ;; label = @1
      local.get 1
      i32.load offset=28
      local.tee 3
      if  ;; label = @2
        local.get 2
        i32.const 16
        i32.add
        local.tee 4
        local.get 3
        local.get 3
        i32.load
        i32.load offset=8
        call_indirect (type 2)
        local.get 0
        local.get 2
        i32.load offset=16
        local.get 4
        local.get 2
        i32.load8_s offset=27
        local.tee 3
        i32.const 0
        i32.lt_s
        local.tee 4
        select
        local.get 2
        i32.load offset=20
        local.get 3
        local.get 4
        select
        call $fn_212
        drop
        local.get 2
        i32.load8_s offset=27
        i32.const 0
        i32.ge_s
        br_if 1 (;@1;)
        local.get 2
        i32.load offset=24
        drop
        local.get 2
        i32.load offset=16
        call $free
        br 1 (;@1;)
      end
      local.get 0
      i32.const 104767
      i32.const 1
      call $fn_212
      drop
    end
    local.get 0
    i32.const 115968
    i32.const 1
    call $fn_212
    drop
    block  ;; label = @1
      local.get 1
      i32.load offset=32
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.const 16
      i32.add
      local.tee 4
      local.get 3
      i32.const 17
      local.get 3
      i32.load
      i32.load offset=28
      call_indirect (type 4)
      local.get 0
      local.get 2
      i32.load offset=16
      local.get 4
      local.get 2
      i32.load8_s offset=27
      local.tee 3
      i32.const 0
      i32.lt_s
      local.tee 4
      select
      local.get 2
      i32.load offset=20
      local.get 3
      local.get 4
      select
      call $fn_212
      drop
      local.get 2
      i32.load8_s offset=27
      i32.const 0
      i32.ge_s
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=24
      drop
      local.get 2
      i32.load offset=16
      call $free
    end
    local.get 0
    i32.const 115514
    i32.const 2
    call $fn_212
    drop
    block  ;; label = @1
      local.get 1
      i32.load offset=36
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.const 16
      i32.add
      local.tee 4
      local.get 3
      i32.const 17
      local.get 3
      i32.load
      i32.load offset=28
      call_indirect (type 4)
      local.get 0
      local.get 2
      i32.load offset=16
      local.get 4
      local.get 2
      i32.load8_s offset=27
      local.tee 3
      i32.const 0
      i32.lt_s
      local.tee 4
      select
      local.get 2
      i32.load offset=20
      local.get 3
      local.get 4
      select
      call $fn_212
      drop
      local.get 2
      i32.load8_s offset=27
      i32.const 0
      i32.ge_s
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=24
      drop
      local.get 2
      i32.load offset=16
      call $free
    end
    local.get 2
    i32.const 4
    i32.add
    local.tee 3
    local.get 1
    i32.load offset=40
    local.tee 1
    local.get 1
    i32.load
    i32.load offset=8
    call_indirect (type 2)
    local.get 2
    local.get 3
    i32.const 115947
    i32.const 2
    call $fn_260
    local.tee 1
    i32.load offset=8
    i32.store offset=24
    local.get 2
    local.get 1
    i64.load align=4
    i64.store offset=16
    local.get 1
    i64.const 0
    i64.store align=4
    local.get 1
    i32.const 0
    i32.store offset=8
    local.get 0
    local.get 2
    i32.load offset=16
    local.get 2
    i32.const 16
    i32.add
    local.get 2
    i32.load8_s offset=27
    local.tee 0
    i32.const 0
    i32.lt_s
    local.tee 1
    select
    local.get 2
    i32.load offset=20
    local.get 0
    local.get 1
    select
    call $fn_212
    drop
    local.get 2
    i32.load8_s offset=27
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 2
      i32.load offset=24
      drop
      local.get 2
      i32.load offset=16
      call $free
    end
    local.get 2
    i32.load8_s offset=15
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 2
      i32.load offset=12
      drop
      local.get 2
      i32.load offset=4
      call $free
    end
    local.get 2
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 9937
  ;; Public source: SkFILEStream::isAtEnd() const | src/core/SkStream.cpp | match: exact
  ;; Initial table slot: 20
  (func $fn_9937 (type 1) (param i32) (result i32)
    (local i32 i32)
    i32.const 1
    local.set 1
    local.get 0
    i32.load offset=20
    local.tee 2
    local.get 0
    i32.load offset=12
    i32.ne
    if (result i32)  ;; label = @1
      local.get 0
      i32.load offset=4
      call $fn_5432
      local.get 2
      i32.le_u
    else
      i32.const 1
    end)
  ;; Function 9938
  ;; Public source: SkSL::IfStatement::~IfStatement() | match: likely
  ;; Initial table slot: 2502
  (func $fn_9938 (type 0) (param i32)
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
    i32.load offset=12
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=12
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
  ;; Function 9939
  ;; Public source: SkSL::IfStatement::~IfStatement() | src/sksl/ir/SkSLIfStatement.cpp | match: exact
  ;; Initial table slot: 2501
  (func $fn_9939 (type 1) (param i32) (result i32)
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
    i32.load offset=12
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=12
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0)
  ;; Function 9940
  ;; Public source: SkSL::IfStatement::description() const | src/sksl/ir/SkSLIfStatement.cpp | match: exact
  ;; Initial table slot: 2503
  (func $fn_9940 (type 2) (param i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    i64.const 0
    i64.store align=4
    local.get 0
    i32.const 0
    i32.store offset=8
    local.get 2
    i32.const 20
    i32.add
    local.tee 3
    local.get 1
    i32.load offset=12
    local.tee 4
    i32.const 17
    local.get 4
    i32.load
    i32.load offset=28
    call_indirect (type 4)
    local.get 2
    local.get 3
    i32.const 111554
    i32.const 4
    call $fn_260
    local.tee 3
    i32.load offset=8
    i32.store offset=40
    local.get 2
    local.get 3
    i64.load align=4
    i64.store offset=32
    local.get 3
    i64.const 0
    i64.store align=4
    local.get 3
    i32.const 0
    i32.store offset=8
    local.get 2
    local.get 2
    i32.const 32
    i32.add
    i32.const 115947
    i32.const 2
    call $fn_212
    local.tee 3
    i32.load offset=8
    i32.store offset=56
    local.get 2
    local.get 3
    i64.load align=4
    i64.store offset=48
    local.get 3
    i64.const 0
    i64.store align=4
    local.get 3
    i32.const 0
    i32.store offset=8
    local.get 2
    i32.const 8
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
    i32.const 48
    i32.add
    local.get 2
    i32.load offset=8
    local.get 3
    local.get 2
    i32.load8_s offset=19
    local.tee 3
    i32.const 0
    i32.lt_s
    local.tee 4
    select
    local.get 2
    i32.load offset=12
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
    local.get 0
    local.get 2
    i32.load offset=64
    local.get 2
    i32.const -64
    i32.sub
    local.get 2
    i32.load8_s offset=75
    local.tee 3
    i32.const 0
    i32.lt_s
    local.tee 4
    select
    local.get 2
    i32.load offset=68
    local.get 3
    local.get 4
    select
    call $fn_212
    drop
    local.get 2
    i32.load8_s offset=75
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 2
      i32.load offset=72
      drop
      local.get 2
      i32.load offset=64
      call $free
    end
    local.get 2
    i32.load8_s offset=19
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 2
      i32.load offset=16
      drop
      local.get 2
      i32.load offset=8
      call $free
    end
    local.get 2
    i32.load8_s offset=59
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 2
      i32.load offset=56
      drop
      local.get 2
      i32.load offset=48
      call $free
    end
    local.get 2
    i32.load8_s offset=43
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 2
      i32.load offset=40
      drop
      local.get 2
      i32.load offset=32
      call $free
    end
    local.get 2
    i32.load8_s offset=31
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 2
      i32.load offset=28
      drop
      local.get 2
      i32.load offset=20
      call $free
    end
    block  ;; label = @1
      local.get 1
      i32.load offset=20
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.const 48
      i32.add
      local.tee 3
      local.get 1
      local.get 1
      i32.load
      i32.load offset=8
      call_indirect (type 2)
      local.get 2
      local.get 3
      i32.const 114695
      i32.const 6
      call $fn_260
      local.tee 1
      i32.load offset=8
      i32.store offset=72
      local.get 2
      local.get 1
      i64.load align=4
      i64.store offset=64
      local.get 1
      i64.const 0
      i64.store align=4
      local.get 1
      i32.const 0
      i32.store offset=8
      local.get 0
      local.get 2
      i32.load offset=64
      local.get 2
      i32.const -64
      i32.sub
      local.get 2
      i32.load8_s offset=75
      local.tee 0
      i32.const 0
      i32.lt_s
      local.tee 1
      select
      local.get 2
      i32.load offset=68
      local.get 0
      local.get 1
      select
      call $fn_212
      drop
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
      i32.load8_s offset=59
      i32.const 0
      i32.ge_s
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=56
      drop
      local.get 2
      i32.load offset=48
      call $free
    end
    local.get 2
    i32.const 80
    i32.add
    global.set 0)
  ;; Function 9941
  ;; Public source: SkSL::StructDefinition::description() const | src/sksl/ir/SkSLStructDefinition.cpp | match: exact
  ;; Initial table slot: 2500
  (func $fn_9941 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    i32.const 7
    i32.store8 offset=11
    local.get 0
    i32.const 0
    i32.store8 offset=7
    local.get 0
    i32.const 114199
    i32.load align=1
    i32.store align=1
    local.get 0
    i32.const 114202
    i32.load align=1
    i32.store offset=3 align=1
    local.get 0
    local.get 1
    i32.load offset=12
    i64.load offset=12 align=4
    local.tee 6
    i32.wrap_i64
    local.get 6
    i64.const 32
    i64.shr_u
    i32.wrap_i64
    call $fn_212
    drop
    local.get 0
    i32.const 114076
    i32.const 3
    call $fn_212
    drop
    local.get 2
    i32.const 24
    i32.add
    local.get 1
    i32.load offset=12
    local.tee 1
    local.get 1
    i32.load
    i32.load offset=72
    call_indirect (type 2)
    local.get 2
    i32.load offset=28
    local.tee 5
    if  ;; label = @1
      local.get 2
      i32.load offset=24
      local.tee 1
      local.get 5
      i32.const 72
      i32.mul
      i32.add
      local.set 5
      loop  ;; label = @2
        local.get 2
        i32.const 12
        i32.add
        local.tee 3
        local.get 1
        i32.const 4
        i32.add
        call $fn_5472
        local.get 0
        local.get 2
        i32.load offset=12
        local.get 3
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
        drop
        local.get 2
        i32.load8_s offset=23
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 2
          i32.load offset=20
          drop
          local.get 2
          i32.load offset=12
          call $free
        end
        local.get 2
        i32.const 12
        i32.add
        local.tee 3
        local.get 1
        i32.const 56
        i32.add
        call $fn_1533
        local.get 0
        local.get 2
        i32.load offset=12
        local.get 3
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
        drop
        local.get 2
        i32.load8_s offset=23
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 2
          i32.load offset=20
          drop
          local.get 2
          i32.load offset=12
          call $free
        end
        local.get 0
        i32.const 32
        call $fn_442
        local.get 2
        i32.const 12
        i32.add
        local.tee 3
        local.get 1
        i32.load offset=68
        local.tee 4
        local.get 4
        i32.load
        i32.load offset=8
        call_indirect (type 2)
        local.get 0
        local.get 2
        i32.load offset=12
        local.get 3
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
        drop
        local.get 2
        i32.load8_s offset=23
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 2
          i32.load offset=20
          drop
          local.get 2
          i32.load offset=12
          call $free
        end
        local.get 0
        i32.const 32
        call $fn_442
        local.get 0
        local.get 1
        i64.load offset=60 align=4
        local.tee 6
        i32.wrap_i64
        local.get 6
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        call $fn_212
        drop
        local.get 0
        i32.const 115514
        i32.const 2
        call $fn_212
        drop
        local.get 1
        i32.const 72
        i32.add
        local.tee 1
        local.get 5
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.const 80439
    i32.const 2
    call $fn_212
    drop
    local.get 2
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 9942
  ;; Public source: SkSL::Block::~Block() | match: likely
  ;; Initial table slot: 2496
  (func $fn_9942 (type 0) (param i32)
    (local i32 i32 i32)
    local.get 0
    i32.load offset=28
    local.tee 2
    if  ;; label = @1
      local.get 0
      i32.load offset=24
      local.tee 1
      local.get 2
      i32.const 2
      i32.shl
      i32.add
      local.set 3
      loop  ;; label = @2
        local.get 1
        i32.load
        local.set 2
        local.get 1
        i32.const 0
        i32.store
        local.get 2
        if  ;; label = @3
          local.get 2
          local.get 2
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        local.get 1
        i32.const 4
        i32.add
        local.tee 1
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
    local.get 0
    i32.load offset=12
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=12
    local.get 1
    if  ;; label = @1
      local.get 1
      call $fn_646
      call $free
    end
    local.get 0
    call $fn_606)
  ;; Function 9943
  ;; Public source: SkSL::Block::~Block() | src/sksl/ir/SkSLBlock.cpp | match: exact
  ;; Initial table slot: 2495
  (func $fn_9943 (type 1) (param i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    i32.load offset=28
    local.tee 2
    if  ;; label = @1
      local.get 0
      i32.load offset=24
      local.tee 1
      local.get 2
      i32.const 2
      i32.shl
      i32.add
      local.set 3
      loop  ;; label = @2
        local.get 1
        i32.load
        local.set 2
        local.get 1
        i32.const 0
        i32.store
        local.get 2
        if  ;; label = @3
          local.get 2
          local.get 2
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        local.get 1
        i32.const 4
        i32.add
        local.tee 1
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
    local.get 0
    i32.load offset=12
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=12
    local.get 1
    if  ;; label = @1
      local.get 1
      call $fn_646
      call $free
    end
    local.get 0)
  ;; Function 9944
  ;; Public source: SkSL::Block::isEmpty() const | src/sksl/ir/SkSLBlock.cpp | match: exact
  ;; Initial table slot: 2498
  (func $fn_9944 (type 1) (param i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.load offset=28
    local.tee 1
    i32.eqz
    if  ;; label = @1
      i32.const 1
      return
    end
    local.get 0
    i32.load offset=24
    local.tee 0
    local.get 1
    i32.const 2
    i32.shl
    i32.add
    local.set 1
    loop  ;; label = @1
      local.get 0
      i32.load
      local.tee 2
      local.get 2
      i32.load
      i32.load offset=12
      call_indirect (type 1)
      local.tee 2
      if  ;; label = @2
        local.get 0
        i32.const 4
        i32.add
        local.tee 0
        local.get 1
        i32.ne
        br_if 1 (;@1;)
      end
    end
    local.get 2)
  ;; Function 9945
  ;; Public source: SkSL::Block::description() const | src/sksl/ir/SkSLBlock.cpp | match: exact
  ;; Initial table slot: 2497
  (func $fn_9945 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    i64.const 0
    i64.store align=4
    local.get 0
    i32.const 0
    i32.store offset=8
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load offset=36
        i32.const 1
        i32.eq
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=28
        local.tee 5
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=24
        local.tee 3
        local.get 5
        i32.const 2
        i32.shl
        i32.add
        local.set 5
        loop  ;; label = @3
          local.get 3
          i32.load
          local.tee 4
          local.get 4
          i32.load
          i32.load offset=12
          call_indirect (type 1)
          if  ;; label = @4
            local.get 5
            local.get 3
            i32.const 4
            i32.add
            local.tee 3
            i32.ne
            br_if 1 (;@3;)
            br 2 (;@2;)
          end
        end
        i32.const 126299
        br 1 (;@1;)
      end
      local.get 0
      i32.const 24235
      i32.const 1
      call $fn_212
      drop
      i32.const 116094
    end
    local.set 5
    local.get 1
    i32.load offset=28
    local.tee 4
    if  ;; label = @1
      local.get 1
      i32.load offset=24
      local.tee 3
      local.get 4
      i32.const 2
      i32.shl
      i32.add
      local.set 1
      loop  ;; label = @2
        local.get 0
        i32.const 126299
        i32.const 1
        call $fn_212
        drop
        local.get 2
        i32.const 4
        i32.add
        local.tee 4
        local.get 3
        i32.load
        local.tee 6
        local.get 6
        i32.load
        i32.load offset=8
        call_indirect (type 2)
        local.get 0
        local.get 2
        i32.load offset=4
        local.get 4
        local.get 2
        i32.load8_s offset=15
        local.tee 4
        i32.const 0
        i32.lt_s
        local.tee 6
        select
        local.get 2
        i32.load offset=8
        local.get 4
        local.get 6
        select
        call $fn_212
        drop
        local.get 2
        i32.load8_s offset=15
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 2
          i32.load offset=12
          drop
          local.get 2
          i32.load offset=4
          call $free
        end
        local.get 3
        i32.const 4
        i32.add
        local.tee 3
        local.get 1
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 0
    local.get 5
    local.get 5
    call $fn_218
    call $fn_212
    drop
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 9946
  ;; Initial table slot: 18
  (func $fn_9946 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32)
    local.get 2
    local.get 0
    i32.load offset=12
    local.get 0
    i32.load offset=20
    local.tee 5
    i32.sub
    local.tee 3
    local.get 2
    local.get 3
    i32.lt_u
    select
    local.set 2
    local.get 1
    if  ;; label = @1
      local.get 0
      i32.load offset=4
      i32.load offset=60
      local.tee 4
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        i32.const 1870720
        i32.const 8
        i32.store
        i32.const -1
        local.set 4
      end
      local.get 4
      i32.const 0
      i32.lt_s
      if (result i32)  ;; label = @2
        i32.const -1
      else
        global.get 0
        i32.const 16
        i32.sub
        local.tee 3
        global.set 0
        local.get 3
        local.get 2
        i32.store offset=12
        local.get 3
        local.get 1
        i32.store offset=8
        local.get 4
        local.get 3
        i32.const 8
        i32.add
        i32.const 1
        local.get 5
        i64.extend_i32_u
        local.get 3
        i32.const 4
        i32.add
        call $host_Xa
        local.tee 1
        if (result i32)  ;; label = @3
          i32.const 1870720
          local.get 1
          i32.store
          i32.const -1
        else
          i32.const 0
        end
        local.set 1
        local.get 3
        i32.load offset=4
        local.set 2
        local.get 3
        i32.const 16
        i32.add
        global.set 0
        i32.const -1
        i32.const -1
        local.get 2
        local.get 1
        select
        local.tee 1
        local.get 1
        i32.const 0
        i32.lt_s
        select
      end
      local.set 2
    end
    local.get 2
    i32.const -1
    i32.eq
    if  ;; label = @1
      i32.const 0
      return
    end
    local.get 0
    local.get 0
    i32.load offset=20
    local.get 2
    i32.add
    i32.store offset=20
    local.get 2)
  ;; Function 9947
  ;; Public source: SkSL::FunctionDefinition::description() const | src/sksl/ir/SkSLFunctionDefinition.cpp | match: exact
  ;; Initial table slot: 2494
  (func $fn_9947 (type 2) (param i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i32.const 20
    i32.add
    local.tee 3
    local.get 1
    i32.load offset=12
    call $fn_461
    local.get 2
    local.get 3
    i32.const 115968
    i32.const 1
    call $fn_212
    local.tee 3
    i32.load offset=8
    i32.store offset=40
    local.get 2
    local.get 3
    i64.load align=4
    i64.store offset=32
    local.get 3
    i64.const 0
    i64.store align=4
    local.get 3
    i32.const 0
    i32.store offset=8
    local.get 2
    i32.const 8
    i32.add
    local.tee 3
    local.get 1
    i32.load offset=16
    local.tee 1
    local.get 1
    i32.load
    i32.load offset=8
    call_indirect (type 2)
    local.get 0
    local.get 2
    i32.const 32
    i32.add
    local.get 2
    i32.load offset=8
    local.get 3
    local.get 2
    i32.load8_s offset=19
    local.tee 1
    i32.const 0
    i32.lt_s
    local.tee 3
    select
    local.get 2
    i32.load offset=12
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
    i32.load8_s offset=19
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 2
      i32.load offset=16
      drop
      local.get 2
      i32.load offset=8
      call $free
    end
    local.get 2
    i32.load8_s offset=43
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 2
      i32.load offset=40
      drop
      local.get 2
      i32.load offset=32
      call $free
    end
    local.get 2
    i32.load8_s offset=31
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 2
      i32.load offset=28
      drop
      local.get 2
      i32.load offset=20
      call $free
    end
    local.get 2
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 9948
  ;; Public source: SkSL::FunctionDefinition::Convert(SkSL::Context const&, SkSL::Position, SkSL::FunctionDeclaration const&, std::__2::unique_ptr<SkSL::Statement, std::__2::default_delete<SkSL::Statement>>)::Finalizer::~Finalizer() | match: likely
  ;; Initial table slot: 2486
  (func $fn_9948 (type 0) (param i32)
    (local i32 i32)
    local.get 0
    i32.const 934556
    i32.store
    local.get 0
    i32.load offset=20
    local.tee 1
    if  ;; label = @1
      loop  ;; label = @2
        local.get 1
        i32.load
        local.get 1
        call $free
        local.tee 1
        br_if 0 (;@2;)
      end
    end
    local.get 0
    call $free)
  ;; Function 9949
  ;; Public source: SkSL::FunctionDefinition::Convert(SkSL::Context const&, SkSL::Position, SkSL::FunctionDeclaration const&, std::__2::unique_ptr<SkSL::Statement, std::__2::default_delete<SkSL::Statement>>)::Finalizer::~Finalizer() | src/sksl/ir/SkSLFunctionDefinition.cpp | match: exact
  ;; Initial table slot: 2485
  (func $fn_9949 (type 1) (param i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.const 934556
    i32.store
    local.get 0
    i32.load offset=20
    local.tee 1
    if  ;; label = @1
      loop  ;; label = @2
        local.get 1
        i32.load
        local.get 1
        call $free
        local.tee 1
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.const 0
    i32.store offset=20
    local.get 0)
  ;; Function 9950
  ;; Public source: SkSL::ExpressionStatement::description() const | src/sksl/ir/SkSLExpressionStatement.cpp | match: exact
  ;; Initial table slot: 2484
  (func $fn_9950 (type 2) (param i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i32.const 4
    i32.add
    local.tee 3
    local.get 1
    i32.load offset=12
    local.tee 1
    i32.const 18
    local.get 1
    i32.load
    i32.load offset=28
    call_indirect (type 4)
    local.get 0
    local.get 3
    i32.const 104767
    i32.const 1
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
    i32.load8_s offset=15
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 2
      i32.load offset=12
      drop
      local.get 2
      i32.load offset=4
      call $free
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 9951
  ;; Initial table slot: 17
  (func $fn_9951 (type 0) (param i32)
    (local i32 i32)
    local.get 0
    i32.load offset=8
    local.set 1
    local.get 0
    i64.const 0
    i64.store offset=4 align=4
    local.get 0
    i32.const 908724
    i32.store
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.eqz
      if  ;; label = @2
        local.get 1
        local.get 1
        i32.load
        i32.load offset=8
        call_indirect (type 0)
        block  ;; label = @3
          local.get 1
          i32.load offset=8
          local.tee 2
          if  ;; label = @4
            local.get 1
            local.get 2
            i32.const 1
            i32.sub
            i32.store offset=8
            local.get 2
            br_if 1 (;@3;)
          end
          local.get 1
          local.get 1
          i32.load
          i32.load offset=16
          call_indirect (type 0)
        end
      end
      local.get 0
      i32.const 0
      i32.store offset=20
      local.get 0
      i64.const 0
      i64.store offset=12 align=4
      local.get 0
      i32.load offset=8
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const -1
      i32.atomic.rmw.add offset=4
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load
      i32.load offset=8
      call_indirect (type 0)
      block  ;; label = @2
        local.get 1
        i32.load offset=8
        local.tee 2
        if  ;; label = @3
          local.get 1
          local.get 2
          i32.const 1
          i32.sub
          i32.store offset=8
          local.get 2
          br_if 1 (;@2;)
        end
        local.get 1
        local.get 1
        i32.load
        i32.load offset=16
        call_indirect (type 0)
      end
    end
    local.get 0
    call $free)
  ;; Function 9952
  ;; Public source: SkSL::Swizzle::clone(SkSL::Position) const | src/sksl/ir/SkSLSwizzle.cpp | match: exact
  ;; Initial table slot: 2480
  (func $fn_9952 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    i32.const 28
    call $fn_245
    local.set 2
    local.get 1
    i32.load
    local.set 4
    local.get 0
    i32.load offset=12
    local.set 5
    local.get 3
    local.get 0
    i32.load offset=16
    local.tee 1
    i32.load offset=4
    local.tee 6
    i32.store offset=12
    local.get 1
    i32.load
    i32.load offset=24
    local.set 7
    local.get 3
    local.get 6
    i32.store offset=8
    local.get 1
    local.get 3
    i32.const 8
    i32.add
    local.get 7
    call_indirect (type 3)
    local.set 1
    local.get 2
    local.get 5
    i32.store offset=12
    local.get 2
    i32.const 47
    i32.store offset=8
    local.get 2
    local.get 4
    i32.store offset=4
    local.get 2
    i32.const 0
    i32.store8 offset=24
    local.get 2
    local.get 1
    i32.store offset=16
    local.get 2
    i32.const 934492
    i32.store
    local.get 2
    local.get 0
    i32.load8_u offset=24
    local.tee 1
    i32.store8 offset=24
    local.get 1
    if  ;; label = @1
      local.get 2
      i32.const 20
      i32.add
      local.get 0
      i32.const 20
      i32.add
      local.get 1
      memory.copy
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0
    local.get 2)
  ;; Function 9953
  ;; Public source: SkSL::Swizzle::description(SkSL::OperatorPrecedence) const | src/sksl/ir/SkSLSwizzle.cpp | match: close
  ;; Initial table slot: 2481
  (func $fn_9953 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i32.const 20
    i32.add
    local.tee 2
    local.get 1
    i32.load offset=16
    local.tee 4
    i32.const 2
    local.get 4
    i32.load
    i32.load offset=28
    call_indirect (type 4)
    local.get 3
    local.get 2
    i32.const 108403
    i32.const 1
    call $fn_212
    local.tee 2
    i32.load offset=8
    i32.store offset=40
    local.get 3
    local.get 2
    i64.load align=4
    i64.store offset=32
    local.get 2
    i64.const 0
    i64.store align=4
    local.get 2
    i32.const 0
    i32.store offset=8
    local.get 3
    i32.const 0
    i32.store offset=16
    local.get 3
    i64.const 0
    i64.store offset=8
    block (result i32)  ;; label = @1
      local.get 1
      i32.load8_u offset=24
      local.tee 2
      i32.eqz
      if  ;; label = @2
        i32.const 0
        local.set 4
        i32.const 0
        br 1 (;@1;)
      end
      local.get 1
      i32.const 20
      i32.add
      local.tee 5
      local.get 2
      i32.add
      local.set 9
      loop  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 5
              i32.load8_u
              local.tee 1
              i32.const 18
              i32.lt_u
              if  ;; label = @6
                local.get 1
                i32.const 358644
                i32.add
                i32.load8_u
                local.set 10
                block  ;; label = @7
                  block  ;; label = @8
                    block (result i32)  ;; label = @9
                      local.get 3
                      i32.load8_s offset=19
                      local.tee 2
                      i32.const 0
                      i32.ge_s
                      if  ;; label = @10
                        i32.const 10
                        local.set 1
                        local.get 2
                        i32.const 10
                        i32.ne
                        br_if 6 (;@4;)
                        local.get 3
                        i32.const 8
                        i32.add
                        local.set 7
                        i32.const 24
                        br 1 (;@9;)
                      end
                      local.get 3
                      i32.load offset=12
                      local.tee 1
                      local.get 3
                      i32.load offset=16
                      i32.const 2147483647
                      i32.and
                      local.tee 4
                      i32.const 1
                      i32.sub
                      local.tee 2
                      i32.ne
                      if  ;; label = @10
                        local.get 3
                        i32.load offset=8
                        local.set 6
                        br 3 (;@7;)
                      end
                      local.get 4
                      i32.const 2147483640
                      i32.eq
                      br_if 4 (;@5;)
                      i32.const 2147483639
                      local.set 8
                      local.get 3
                      i32.load offset=8
                      local.set 7
                      local.get 2
                      i32.const 1073741810
                      i32.gt_u
                      if  ;; label = @10
                        local.get 2
                        local.set 1
                        br 2 (;@8;)
                      end
                      local.get 2
                      i32.eqz
                      if  ;; label = @10
                        i32.const 0
                        local.set 1
                        i32.const 11
                        br 1 (;@9;)
                      end
                      i32.const 11
                      local.get 2
                      local.tee 1
                      i32.const 1
                      i32.shl
                      i32.const 7
                      i32.or
                      i32.const 1
                      i32.add
                      local.get 1
                      i32.const 6
                      i32.lt_u
                      select
                    end
                    local.set 8
                    local.get 1
                    i32.const 1
                    i32.add
                    local.set 4
                  end
                  local.get 8
                  call $allocate_or_abort_207
                  local.set 6
                  block  ;; label = @8
                    local.get 1
                    i32.eqz
                    local.tee 2
                    br_if 0 (;@8;)
                    local.get 2
                    br_if 0 (;@8;)
                    local.get 6
                    local.get 7
                    local.get 1
                    memory.copy
                  end
                  local.get 4
                  i32.const 11
                  i32.ne
                  if  ;; label = @8
                    local.get 7
                    call $free
                  end
                  local.get 3
                  local.get 6
                  i32.store offset=8
                  local.get 3
                  local.get 8
                  i32.const -2147483648
                  i32.or
                  i32.store offset=16
                end
                local.get 3
                local.get 1
                i32.const 1
                i32.add
                i32.store offset=12
                br 3 (;@3;)
              end
              unreachable
            end
            call $fn_225
            unreachable
          end
          local.get 3
          local.get 2
          i32.const 1
          i32.add
          i32.const 127
          i32.and
          i32.store8 offset=19
          local.get 3
          i32.const 8
          i32.add
          local.set 6
          local.get 2
          local.set 1
        end
        local.get 1
        local.get 6
        i32.add
        local.tee 1
        i32.const 0
        i32.store8 offset=1
        local.get 1
        local.get 10
        i32.store8
        local.get 5
        i32.const 1
        i32.add
        local.tee 5
        local.get 9
        i32.ne
        br_if 0 (;@2;)
      end
      local.get 3
      i32.load offset=12
      local.set 4
      local.get 3
      i32.load offset=8
      local.set 5
      local.get 3
      i32.load8_u offset=19
    end
    local.set 1
    local.get 0
    local.get 3
    i32.const 32
    i32.add
    local.get 5
    local.get 3
    i32.const 8
    i32.add
    local.get 1
    i32.extend8_s
    i32.const 0
    i32.lt_s
    local.tee 2
    select
    local.get 4
    local.get 1
    i32.const 255
    i32.and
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
    i32.load8_s offset=19
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 3
      i32.load offset=16
      drop
      local.get 3
      i32.load offset=8
      call $free
    end
    local.get 3
    i32.load8_s offset=43
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 3
      i32.load offset=40
      drop
      local.get 3
      i32.load offset=32
      call $free
    end
    local.get 3
    i32.load8_s offset=31
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 3
      i32.load offset=28
      drop
      local.get 3
      i32.load offset=20
      call $free
    end
    local.get 3
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 9954
  ;; Initial table slot: 16
  (func $fn_9954 (type 1) (param i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.load offset=8
    local.set 1
    local.get 0
    i64.const 0
    i64.store offset=4 align=4
    local.get 0
    i32.const 908724
    i32.store
    local.get 1
    i32.eqz
    if  ;; label = @1
      local.get 0
      i32.const 0
      i32.store offset=20
      local.get 0
      i64.const 0
      i64.store offset=12 align=4
      local.get 0
      return
    end
    local.get 1
    i32.const -1
    i32.atomic.rmw.add offset=4
    i32.eqz
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=8
      call_indirect (type 0)
      block  ;; label = @2
        local.get 1
        i32.load offset=8
        local.tee 2
        if  ;; label = @3
          local.get 1
          local.get 2
          i32.const 1
          i32.sub
          i32.store offset=8
          local.get 2
          br_if 1 (;@2;)
        end
        local.get 1
        local.get 1
        i32.load
        i32.load offset=16
        call_indirect (type 0)
      end
    end
    local.get 0
    i32.const 0
    i32.store offset=20
    local.get 0
    i64.const 0
    i64.store offset=12 align=4
    block  ;; label = @1
      local.get 0
      i32.load offset=8
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const -1
      i32.atomic.rmw.add offset=4
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load
      i32.load offset=8
      call_indirect (type 0)
      block  ;; label = @2
        local.get 1
        i32.load offset=8
        local.tee 2
        if  ;; label = @3
          local.get 1
          local.get 2
          i32.const 1
          i32.sub
          i32.store offset=8
          local.get 2
          br_if 1 (;@2;)
        end
        local.get 1
        local.get 1
        i32.load
        i32.load offset=16
        call_indirect (type 0)
      end
    end
    local.get 0)
  ;; Function 9955
  ;; Public source: SkSL::FieldSymbol::description() const | src/sksl/codegen/SkSLSPIRVCodeGenerator.cpp (shared by several files) | match: exact
  ;; Initial table slot: 2471
  (func $fn_9955 (type 2) (param i32 i32)
    (local i32 i32 i32 i64 i64)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load offset=24
        local.tee 3
        i64.load offset=12 align=4
        i64.const 4294967295
        i64.le_u
        if  ;; label = @3
          local.get 1
          i64.load offset=12 align=4
          local.tee 5
          i64.const 9223372002495037440
          i64.ge_u
          br_if 2 (;@1;)
          local.get 5
          i64.const 32
          i64.shr_u
          local.tee 6
          i32.wrap_i64
          local.set 3
          block  ;; label = @4
            block  ;; label = @5
              local.get 5
              i64.const 47244640256
              i64.ge_u
              if  ;; label = @6
                local.get 3
                i32.const 7
                i32.or
                local.tee 4
                i32.const 1
                i32.add
                call $allocate_or_abort_207
                local.set 1
                local.get 0
                local.get 4
                i32.const 2147483647
                i32.sub
                i32.store offset=8
                local.get 0
                local.get 1
                i32.store
                local.get 0
                local.get 3
                i32.store offset=4
                local.get 1
                local.set 0
                br 1 (;@5;)
              end
              local.get 0
              local.get 6
              i64.store8 offset=11
              local.get 5
              i64.const 4294967296
              i64.lt_u
              br_if 1 (;@4;)
            end
            local.get 3
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            local.get 5
            i32.wrap_i64
            local.get 3
            memory.copy
          end
          local.get 0
          local.get 3
          i32.add
          i32.const 0
          i32.store8
          br 1 (;@2;)
        end
        local.get 2
        i32.const 20
        i32.add
        local.tee 4
        local.get 3
        local.get 3
        i32.load
        i32.load offset=8
        call_indirect (type 2)
        local.get 2
        local.get 4
        i32.const 108403
        i32.const 1
        call $fn_212
        local.tee 3
        i32.load offset=8
        i32.store offset=40
        local.get 2
        local.get 3
        i64.load align=4
        i64.store offset=32
        local.get 3
        i64.const 0
        i64.store align=4
        local.get 3
        i32.const 0
        i32.store offset=8
        local.get 1
        i64.load offset=12 align=4
        local.tee 5
        i64.const 9223372002495037440
        i64.ge_u
        br_if 1 (;@1;)
        local.get 5
        i64.const 32
        i64.shr_u
        local.tee 6
        i32.wrap_i64
        local.set 1
        block  ;; label = @3
          block  ;; label = @4
            local.get 5
            i64.const 47244640256
            i64.ge_u
            if  ;; label = @5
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
              i32.store offset=16
              local.get 2
              local.get 3
              i32.store offset=8
              local.get 2
              local.get 1
              i32.store offset=12
              br 1 (;@4;)
            end
            local.get 2
            local.get 6
            i64.store8 offset=19
            local.get 2
            i32.const 8
            i32.add
            local.set 3
            local.get 5
            i64.const 4294967296
            i64.lt_u
            br_if 1 (;@3;)
          end
          local.get 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          local.get 5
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
        i32.const 32
        i32.add
        local.get 2
        i32.load offset=8
        local.get 2
        i32.const 8
        i32.add
        local.get 2
        i32.load8_s offset=19
        local.tee 1
        i32.const 0
        i32.lt_s
        local.tee 3
        select
        local.get 2
        i32.load offset=12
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
        i32.load8_s offset=19
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 2
          i32.load offset=16
          drop
          local.get 2
          i32.load offset=8
          call $free
        end
        local.get 2
        i32.load8_s offset=43
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 2
          i32.load offset=40
          drop
          local.get 2
          i32.load offset=32
          call $free
        end
        local.get 2
        i32.load8_s offset=31
        i32.const 0
        i32.ge_s
        br_if 0 (;@2;)
        local.get 2
        i32.load offset=28
        drop
        local.get 2
        i32.load offset=20
        call $free
      end
      local.get 2
      i32.const 48
      i32.add
      global.set 0
      return
    end
    call $fn_225
    unreachable)
  ;; Function 9956
  ;; Public source: SkSL::InterfaceBlock::description() const | src/sksl/ir/SkSLInterfaceBlock.cpp | match: exact
  ;; Initial table slot: 2469
  (func $fn_9956 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64)
    global.get 0
    i32.const 112
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i32.const 36
    i32.add
    local.tee 2
    local.get 1
    i32.load offset=12
    local.tee 5
    local.get 5
    i32.load
    i32.load offset=12
    call_indirect (type 1)
    call $fn_5472
    local.get 3
    local.get 1
    i32.load offset=12
    i32.load offset=28
    i32.store offset=20
    local.get 3
    i32.const 24
    i32.add
    local.tee 5
    local.get 3
    i32.const 20
    i32.add
    call $fn_1533
    local.get 3
    local.get 2
    local.get 3
    i32.load offset=24
    local.get 5
    local.get 3
    i32.load8_s offset=35
    local.tee 2
    i32.const 0
    i32.lt_s
    local.tee 5
    select
    local.get 3
    i32.load offset=28
    local.get 2
    local.get 5
    select
    call $fn_212
    local.tee 2
    i32.load offset=8
    i32.store offset=56
    local.get 3
    local.get 2
    i64.load align=4
    i64.store offset=48
    local.get 2
    i64.const 0
    i64.store align=4
    local.get 2
    i32.const 0
    i32.store offset=8
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block (result i32)  ;; label = @6
                local.get 3
                i32.load8_s offset=59
                local.tee 5
                i32.const 0
                i32.ge_s
                if  ;; label = @7
                  i32.const 10
                  local.set 2
                  local.get 5
                  i32.const 10
                  i32.ne
                  br_if 4 (;@3;)
                  local.get 3
                  i32.const 48
                  i32.add
                  local.set 6
                  i32.const 24
                  br 1 (;@6;)
                end
                local.get 3
                i32.load offset=52
                local.tee 2
                local.get 3
                i32.load offset=56
                i32.const 2147483647
                i32.and
                local.tee 8
                i32.const 1
                i32.sub
                local.tee 5
                i32.ne
                if  ;; label = @7
                  local.get 3
                  i32.load offset=48
                  local.set 4
                  br 3 (;@4;)
                end
                local.get 8
                i32.const 2147483640
                i32.eq
                br_if 5 (;@1;)
                i32.const 2147483639
                local.set 7
                local.get 3
                i32.load offset=48
                local.set 6
                local.get 5
                i32.const 1073741810
                i32.gt_u
                if  ;; label = @7
                  local.get 5
                  local.set 2
                  br 2 (;@5;)
                end
                local.get 5
                i32.eqz
                if  ;; label = @7
                  i32.const 0
                  local.set 2
                  i32.const 11
                  br 1 (;@6;)
                end
                i32.const 11
                local.get 5
                local.tee 2
                i32.const 1
                i32.shl
                i32.const 7
                i32.or
                i32.const 1
                i32.add
                local.get 2
                i32.const 6
                i32.lt_u
                select
              end
              local.set 7
              local.get 2
              i32.const 1
              i32.add
              local.set 8
            end
            local.get 7
            call $allocate_or_abort_207
            local.set 4
            block  ;; label = @5
              local.get 2
              i32.eqz
              local.tee 5
              br_if 0 (;@5;)
              local.get 5
              br_if 0 (;@5;)
              local.get 4
              local.get 6
              local.get 2
              memory.copy
            end
            local.get 8
            i32.const 11
            i32.ne
            if  ;; label = @5
              local.get 6
              call $free
            end
            local.get 3
            local.get 4
            i32.store offset=48
            local.get 3
            local.get 7
            i32.const -2147483648
            i32.or
            i32.store offset=56
          end
          local.get 3
          local.get 2
          i32.const 1
          i32.add
          i32.store offset=52
          br 1 (;@2;)
        end
        local.get 3
        local.get 5
        i32.const 1
        i32.add
        i32.const 127
        i32.and
        i32.store8 offset=59
        local.get 3
        i32.const 48
        i32.add
        local.set 4
        local.get 5
        local.set 2
      end
      local.get 2
      local.get 4
      i32.add
      i32.const 32
      i32.store16 align=1
      local.get 3
      local.get 3
      i32.load offset=56
      i32.store offset=72
      local.get 3
      i32.const 0
      i32.store offset=56
      local.get 3
      local.get 3
      i64.load offset=48
      i64.store offset=64
      local.get 3
      i64.const 0
      i64.store offset=48
      local.get 1
      i32.load offset=12
      i32.load offset=20
      local.tee 2
      local.get 2
      i32.load
      i32.load offset=40
      call_indirect (type 1)
      i64.load offset=12 align=4
      local.tee 13
      i64.const 9223372002495037440
      i64.ge_u
      br_if 0 (;@1;)
      local.get 13
      i64.const 32
      i64.shr_u
      local.tee 14
      i32.wrap_i64
      local.set 2
      block  ;; label = @2
        block  ;; label = @3
          local.get 13
          i64.const 47244640256
          i64.ge_u
          if  ;; label = @4
            local.get 2
            i32.const 7
            i32.or
            local.tee 5
            i32.const 1
            i32.add
            call $allocate_or_abort_207
            local.set 4
            local.get 3
            local.get 5
            i32.const 2147483647
            i32.sub
            i32.store offset=16
            local.get 3
            local.get 4
            i32.store offset=8
            local.get 3
            local.get 2
            i32.store offset=12
            br 1 (;@3;)
          end
          local.get 3
          local.get 14
          i64.store8 offset=19
          local.get 3
          i32.const 8
          i32.add
          local.set 4
          local.get 13
          i64.const 4294967296
          i64.lt_u
          br_if 1 (;@2;)
        end
        local.get 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        local.get 13
        i32.wrap_i64
        local.get 2
        memory.copy
      end
      local.get 2
      local.get 4
      i32.add
      i32.const 0
      i32.store8
      local.get 3
      local.get 3
      i32.const -64
      i32.sub
      local.get 3
      i32.load offset=8
      local.get 3
      i32.const 8
      i32.add
      local.get 3
      i32.load8_s offset=19
      local.tee 2
      i32.const 0
      i32.lt_s
      local.tee 5
      select
      local.get 3
      i32.load offset=12
      local.get 2
      local.get 5
      select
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
      local.get 3
      i32.const 80
      i32.add
      i32.const 116186
      i32.const 3
      call $fn_212
      local.tee 2
      i32.load offset=8
      i32.store offset=104
      local.get 3
      local.get 2
      i64.load align=4
      i64.store offset=96
      local.get 2
      i64.const 0
      i64.store align=4
      local.get 2
      i32.const 0
      i32.store offset=8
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
      i32.load8_s offset=19
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 3
        i32.load offset=16
        drop
        local.get 3
        i32.load offset=8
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
      i32.load8_s offset=59
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 3
        i32.load offset=56
        drop
        local.get 3
        i32.load offset=48
        call $free
      end
      local.get 3
      i32.load8_s offset=35
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 3
        i32.load offset=32
        drop
        local.get 3
        i32.load offset=24
        call $free
      end
      local.get 3
      i32.load8_s offset=47
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 3
        i32.load offset=44
        drop
        local.get 3
        i32.load offset=36
        call $free
      end
      local.get 1
      i32.load offset=12
      i32.load offset=20
      local.tee 2
      local.get 2
      i32.load
      i32.load offset=112
      call_indirect (type 1)
      if  ;; label = @2
        local.get 2
        local.get 2
        i32.load
        i32.load offset=40
        call_indirect (type 1)
        local.set 2
      end
      local.get 3
      i32.const 48
      i32.add
      local.get 2
      local.get 2
      i32.load
      i32.load offset=72
      call_indirect (type 2)
      local.get 3
      i32.load offset=52
      local.tee 5
      if  ;; label = @2
        local.get 3
        i32.load offset=48
        local.tee 2
        local.get 5
        i32.const 72
        i32.mul
        i32.add
        local.set 12
        loop  ;; label = @3
          local.get 3
          i32.const -64
          i32.sub
          local.set 11
          global.get 0
          i32.const 112
          i32.sub
          local.tee 4
          global.set 0
          local.get 4
          i32.const 36
          i32.add
          local.tee 5
          local.get 2
          local.tee 8
          i32.const 4
          i32.add
          call $fn_1532
          local.get 4
          i32.const 24
          i32.add
          local.tee 2
          local.get 8
          i32.const 56
          i32.add
          call $fn_2062
          local.get 4
          local.get 5
          local.get 4
          i32.load offset=24
          local.get 2
          local.get 4
          i32.load8_s offset=35
          local.tee 2
          i32.const 0
          i32.lt_s
          local.tee 5
          select
          local.get 4
          i32.load offset=28
          local.get 2
          local.get 5
          select
          call $fn_212
          local.tee 2
          i32.load offset=8
          i32.store offset=56
          local.get 4
          local.get 2
          i64.load align=4
          i64.store offset=48
          local.get 2
          i64.const 0
          i64.store align=4
          local.get 2
          i32.const 0
          i32.store offset=8
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 8
                i32.load offset=68
                local.tee 2
                local.get 2
                i32.load
                i32.load offset=100
                call_indirect (type 1)
                i64.load offset=12 align=4
                local.tee 13
                i64.const 9223372002495037440
                i64.ge_u
                br_if 0 (;@6;)
                local.get 13
                i64.const 32
                i64.shr_u
                local.tee 14
                i32.wrap_i64
                local.set 2
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 13
                    i64.const 47244640256
                    i64.ge_u
                    if  ;; label = @9
                      local.get 2
                      i32.const 7
                      i32.or
                      local.tee 5
                      i32.const 1
                      i32.add
                      call $allocate_or_abort_207
                      local.set 6
                      local.get 4
                      local.get 5
                      i32.const 2147483647
                      i32.sub
                      i32.store offset=20
                      local.get 4
                      local.get 6
                      i32.store offset=12
                      local.get 4
                      local.get 2
                      i32.store offset=16
                      br 1 (;@8;)
                    end
                    local.get 4
                    local.get 14
                    i64.store8 offset=23
                    local.get 4
                    i32.const 12
                    i32.add
                    local.set 6
                    local.get 13
                    i64.const 4294967296
                    i64.lt_u
                    br_if 1 (;@7;)
                  end
                  local.get 2
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 6
                  local.get 13
                  i32.wrap_i64
                  local.get 2
                  memory.copy
                end
                local.get 2
                local.get 6
                i32.add
                i32.const 0
                i32.store8
                local.get 4
                local.get 4
                i32.const 48
                i32.add
                local.get 4
                i32.load offset=12
                local.get 4
                i32.const 12
                i32.add
                local.get 4
                i32.load8_s offset=23
                local.tee 2
                i32.const 0
                i32.lt_s
                local.tee 5
                select
                local.get 4
                i32.load offset=16
                local.get 2
                local.get 5
                select
                call $fn_212
                local.tee 2
                i32.load offset=8
                i32.store offset=72
                local.get 4
                local.get 2
                i64.load align=4
                i64.store offset=64
                local.get 2
                i64.const 0
                i64.store align=4
                local.get 2
                i32.const 0
                i32.store offset=8
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block (result i32)  ;; label = @11
                          local.get 4
                          i32.load8_s offset=75
                          local.tee 5
                          i32.const 0
                          i32.ge_s
                          if  ;; label = @12
                            i32.const 10
                            local.set 2
                            local.get 5
                            i32.const 10
                            i32.ne
                            br_if 4 (;@8;)
                            local.get 4
                            i32.const -64
                            i32.sub
                            local.set 10
                            i32.const 24
                            br 1 (;@11;)
                          end
                          local.get 4
                          i32.load offset=68
                          local.tee 2
                          local.get 4
                          i32.load offset=72
                          i32.const 2147483647
                          i32.and
                          local.tee 7
                          i32.const 1
                          i32.sub
                          local.tee 5
                          i32.ne
                          if  ;; label = @12
                            local.get 4
                            i32.load offset=64
                            local.set 6
                            br 3 (;@9;)
                          end
                          local.get 7
                          i32.const 2147483640
                          i32.eq
                          br_if 5 (;@6;)
                          i32.const 2147483639
                          local.set 9
                          local.get 4
                          i32.load offset=64
                          local.set 10
                          local.get 5
                          i32.const 1073741810
                          i32.gt_u
                          if  ;; label = @12
                            local.get 5
                            local.set 2
                            br 2 (;@10;)
                          end
                          local.get 5
                          i32.eqz
                          if  ;; label = @12
                            i32.const 0
                            local.set 2
                            i32.const 11
                            br 1 (;@11;)
                          end
                          i32.const 11
                          local.get 5
                          local.tee 2
                          i32.const 1
                          i32.shl
                          i32.const 7
                          i32.or
                          i32.const 1
                          i32.add
                          local.get 2
                          i32.const 6
                          i32.lt_u
                          select
                        end
                        local.set 9
                        local.get 2
                        i32.const 1
                        i32.add
                        local.set 7
                      end
                      local.get 9
                      call $allocate_or_abort_207
                      local.set 6
                      block  ;; label = @10
                        local.get 2
                        i32.eqz
                        local.tee 5
                        br_if 0 (;@10;)
                        local.get 5
                        br_if 0 (;@10;)
                        local.get 6
                        local.get 10
                        local.get 2
                        memory.copy
                      end
                      local.get 7
                      i32.const 11
                      i32.ne
                      if  ;; label = @10
                        local.get 10
                        call $free
                      end
                      local.get 4
                      local.get 6
                      i32.store offset=64
                      local.get 4
                      local.get 9
                      i32.const -2147483648
                      i32.or
                      i32.store offset=72
                    end
                    local.get 4
                    local.get 2
                    i32.const 1
                    i32.add
                    i32.store offset=68
                    br 1 (;@7;)
                  end
                  local.get 4
                  local.get 5
                  i32.const 1
                  i32.add
                  i32.const 127
                  i32.and
                  i32.store8 offset=75
                  local.get 4
                  i32.const -64
                  i32.sub
                  local.set 6
                  local.get 5
                  local.set 2
                end
                local.get 2
                local.get 6
                i32.add
                i32.const 32
                i32.store16 align=1
                local.get 4
                local.get 4
                i32.load offset=72
                i32.store offset=88
                local.get 4
                i32.const 0
                i32.store offset=72
                local.get 4
                local.get 4
                i64.load offset=64
                i64.store offset=80
                local.get 4
                i64.const 0
                i64.store offset=64
                local.get 8
                i32.load offset=64
                local.tee 2
                i32.const 2147483640
                i32.ge_u
                br_if 0 (;@6;)
                local.get 8
                i32.load offset=60
                local.set 6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 2
                    i32.const 11
                    i32.ge_u
                    if  ;; label = @9
                      local.get 2
                      i32.const 7
                      i32.or
                      local.tee 7
                      i32.const 1
                      i32.add
                      call $allocate_or_abort_207
                      local.set 5
                      local.get 4
                      local.get 7
                      i32.const 2147483647
                      i32.sub
                      i32.store offset=8
                      local.get 4
                      local.get 5
                      i32.store
                      local.get 4
                      local.get 2
                      i32.store offset=4
                      br 1 (;@8;)
                    end
                    local.get 4
                    local.get 2
                    i32.store8 offset=11
                    local.get 4
                    local.set 5
                    local.get 2
                    i32.eqz
                    br_if 1 (;@7;)
                  end
                  local.get 2
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 5
                  local.get 6
                  local.get 2
                  memory.copy
                end
                local.get 2
                local.get 5
                i32.add
                i32.const 0
                i32.store8
                local.get 4
                local.get 4
                i32.const 80
                i32.add
                local.get 4
                i32.load
                local.get 4
                local.get 4
                i32.load8_s offset=11
                local.tee 2
                i32.const 0
                i32.lt_s
                local.tee 5
                select
                local.get 4
                i32.load offset=4
                local.get 2
                local.get 5
                select
                call $fn_212
                local.tee 2
                i32.load offset=8
                i32.store offset=104
                local.get 4
                local.get 2
                i64.load align=4
                i64.store offset=96
                local.get 2
                i64.const 0
                i64.store align=4
                local.get 2
                i32.const 0
                i32.store offset=8
                block  ;; label = @7
                  block  ;; label = @8
                    block (result i32)  ;; label = @9
                      local.get 4
                      i32.load8_s offset=107
                      local.tee 6
                      i32.const 0
                      i32.ge_s
                      if  ;; label = @10
                        i32.const 10
                        local.set 2
                        local.get 6
                        i32.const 10
                        i32.ne
                        br_if 5 (;@5;)
                        local.get 4
                        i32.const 96
                        i32.add
                        local.set 9
                        i32.const 24
                        br 1 (;@9;)
                      end
                      local.get 4
                      i32.load offset=100
                      local.tee 2
                      local.get 4
                      i32.load offset=104
                      i32.const 2147483647
                      i32.and
                      local.tee 6
                      i32.const 1
                      i32.sub
                      local.tee 5
                      i32.ne
                      if  ;; label = @10
                        local.get 4
                        i32.load offset=96
                        local.set 5
                        br 3 (;@7;)
                      end
                      local.get 6
                      i32.const 2147483640
                      i32.eq
                      br_if 3 (;@6;)
                      i32.const 2147483639
                      local.set 7
                      local.get 4
                      i32.load offset=96
                      local.set 9
                      local.get 5
                      i32.const 1073741810
                      i32.gt_u
                      if  ;; label = @10
                        local.get 5
                        local.set 2
                        br 2 (;@8;)
                      end
                      local.get 5
                      i32.eqz
                      if  ;; label = @10
                        i32.const 0
                        local.set 2
                        i32.const 11
                        br 1 (;@9;)
                      end
                      i32.const 11
                      local.get 5
                      local.tee 2
                      i32.const 1
                      i32.shl
                      i32.const 7
                      i32.or
                      i32.const 1
                      i32.add
                      local.get 2
                      i32.const 6
                      i32.lt_u
                      select
                    end
                    local.set 7
                    local.get 2
                    i32.const 1
                    i32.add
                    local.set 6
                  end
                  local.get 7
                  call $allocate_or_abort_207
                  local.set 5
                  block  ;; label = @8
                    local.get 2
                    i32.eqz
                    local.tee 10
                    br_if 0 (;@8;)
                    local.get 10
                    br_if 0 (;@8;)
                    local.get 5
                    local.get 9
                    local.get 2
                    memory.copy
                  end
                  local.get 6
                  i32.const 11
                  i32.ne
                  if  ;; label = @8
                    local.get 9
                    call $free
                  end
                  local.get 4
                  local.get 5
                  i32.store offset=96
                  local.get 4
                  local.get 7
                  i32.const -2147483648
                  i32.or
                  i32.store offset=104
                end
                local.get 4
                local.get 2
                i32.const 1
                i32.add
                i32.store offset=100
                br 2 (;@4;)
              end
              call $fn_225
              unreachable
            end
            local.get 4
            local.get 6
            i32.const 1
            i32.add
            i32.const 127
            i32.and
            i32.store8 offset=107
            local.get 4
            i32.const 96
            i32.add
            local.set 5
            local.get 6
            local.set 2
          end
          local.get 2
          local.get 5
          i32.add
          i32.const 59
          i32.store16 align=1
          local.get 11
          local.get 4
          i32.load offset=104
          i32.store offset=8
          local.get 11
          local.get 4
          i64.load offset=96
          i64.store align=4
          local.get 4
          i32.const 0
          i32.store offset=104
          local.get 4
          i64.const 0
          i64.store offset=96
          local.get 4
          i32.load8_s offset=11
          i32.const 0
          i32.lt_s
          if  ;; label = @4
            local.get 4
            i32.load offset=8
            drop
            local.get 4
            i32.load
            call $free
          end
          local.get 4
          i32.load8_s offset=91
          i32.const 0
          i32.lt_s
          if  ;; label = @4
            local.get 4
            i32.load offset=88
            drop
            local.get 4
            i32.load offset=80
            call $free
          end
          local.get 4
          i32.load8_s offset=75
          i32.const 0
          i32.lt_s
          if  ;; label = @4
            local.get 4
            i32.load offset=72
            drop
            local.get 4
            i32.load offset=64
            call $free
          end
          local.get 4
          i32.load8_s offset=23
          i32.const 0
          i32.lt_s
          if  ;; label = @4
            local.get 4
            i32.load offset=20
            drop
            local.get 4
            i32.load offset=12
            call $free
          end
          local.get 4
          i32.load8_s offset=59
          i32.const 0
          i32.lt_s
          if  ;; label = @4
            local.get 4
            i32.load offset=56
            drop
            local.get 4
            i32.load offset=48
            call $free
          end
          local.get 4
          i32.load8_s offset=35
          i32.const 0
          i32.lt_s
          if  ;; label = @4
            local.get 4
            i32.load offset=32
            drop
            local.get 4
            i32.load offset=24
            call $free
          end
          local.get 4
          i32.load8_s offset=47
          i32.const 0
          i32.lt_s
          if  ;; label = @4
            local.get 4
            i32.load offset=44
            drop
            local.get 4
            i32.load offset=36
            call $free
          end
          local.get 4
          i32.const 112
          i32.add
          global.set 0
          local.get 3
          local.get 11
          i32.const 126299
          i32.const 1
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
          i32.const 96
          i32.add
          local.get 3
          i32.load offset=80
          local.get 3
          i32.const 80
          i32.add
          local.get 3
          i32.load8_s offset=91
          local.tee 2
          i32.const 0
          i32.lt_s
          local.tee 5
          select
          local.get 3
          i32.load offset=84
          local.get 2
          local.get 5
          select
          call $fn_212
          drop
          local.get 3
          i32.load8_s offset=91
          i32.const 0
          i32.lt_s
          if  ;; label = @4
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
          if  ;; label = @4
            local.get 3
            i32.load offset=72
            drop
            local.get 3
            i32.load offset=64
            call $free
          end
          local.get 8
          i32.const 72
          i32.add
          local.tee 2
          local.get 12
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 3
      i32.const 96
      i32.add
      i32.const 23794
      i32.const 1
      call $fn_212
      drop
      block  ;; label = @2
        local.get 1
        i32.load offset=12
        i64.load offset=12 align=4
        local.tee 13
        i64.const 4294967296
        i64.lt_u
        br_if 0 (;@2;)
        local.get 13
        i64.const 9223372002495037440
        i64.ge_u
        br_if 1 (;@1;)
        local.get 13
        i64.const 32
        i64.shr_u
        local.tee 14
        i32.wrap_i64
        local.set 2
        block  ;; label = @3
          local.get 13
          i64.const 47244640256
          i64.ge_u
          if  ;; label = @4
            local.get 2
            i32.const 7
            i32.or
            local.tee 5
            i32.const 1
            i32.add
            call $allocate_or_abort_207
            local.set 4
            local.get 3
            local.get 5
            i32.const 2147483647
            i32.sub
            i32.store offset=72
            local.get 3
            local.get 4
            i32.store offset=64
            local.get 3
            local.get 2
            i32.store offset=68
            br 1 (;@3;)
          end
          local.get 3
          local.get 14
          i64.store8 offset=75
          local.get 3
          i32.const -64
          i32.sub
          local.set 4
        end
        local.get 2
        if  ;; label = @3
          local.get 4
          local.get 13
          i32.wrap_i64
          local.get 2
          memory.copy
        end
        local.get 2
        local.get 4
        i32.add
        i32.const 0
        i32.store8
        local.get 3
        local.get 3
        i32.const -64
        i32.sub
        i32.const 115968
        i32.const 1
        call $fn_260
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
        i32.const 96
        i32.add
        local.get 3
        i32.load offset=80
        local.get 3
        i32.const 80
        i32.add
        local.get 3
        i32.load8_s offset=91
        local.tee 2
        i32.const 0
        i32.lt_s
        local.tee 5
        select
        local.get 3
        i32.load offset=84
        local.get 2
        local.get 5
        select
        call $fn_212
        drop
        local.get 3
        i32.load8_s offset=91
        i32.const 0
        i32.lt_s
        if  ;; label = @3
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
        if  ;; label = @3
          local.get 3
          i32.load offset=72
          drop
          local.get 3
          i32.load offset=64
          call $free
        end
        local.get 1
        i32.load offset=12
        i32.load offset=20
        local.tee 2
        local.get 2
        i32.load
        i32.load offset=112
        call_indirect (type 1)
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=12
        i32.load offset=20
        local.tee 2
        local.get 2
        i32.load
        i32.load offset=48
        call_indirect (type 1)
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 3
        local.get 1
        i32.load offset=12
        i32.load offset=20
        local.tee 2
        local.get 2
        i32.load
        i32.load offset=112
        call_indirect (type 1)
        if (result i32)  ;; label = @3
          local.get 1
          i32.load offset=12
          i32.load offset=20
          local.tee 1
          local.get 1
          i32.load
          i32.load offset=48
          call_indirect (type 1)
        else
          i32.const 0
        end
        i32.store
        local.get 3
        i32.const 96
        i32.add
        i32.const 70264
        local.get 3
        call $fn_1770
      end
      local.get 3
      i32.load offset=100
      local.get 3
      i32.load8_s offset=107
      local.tee 4
      local.get 4
      i32.const 0
      i32.lt_s
      select
      local.tee 2
      i32.const 1
      i32.add
      local.tee 5
      i32.const 2147483640
      i32.ge_u
      br_if 0 (;@1;)
      block  ;; label = @2
        block  ;; label = @3
          local.get 5
          i32.const 11
          i32.ge_u
          if  ;; label = @4
            local.get 5
            i32.const 7
            i32.or
            local.tee 6
            i32.const 1
            i32.add
            call $allocate_or_abort_207
            local.set 1
            local.get 0
            local.get 5
            i32.store offset=4
            local.get 0
            local.get 1
            i32.store
            local.get 0
            local.get 6
            i32.const 2147483647
            i32.sub
            i32.store offset=8
            local.get 1
            local.set 0
            br 1 (;@3;)
          end
          local.get 0
          i32.const 0
          i32.store offset=8
          local.get 0
          i64.const 0
          i64.store align=4
          local.get 0
          local.get 5
          i32.store8 offset=11
          local.get 2
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        local.get 3
        i32.load offset=96
        local.get 3
        i32.const 96
        i32.add
        local.get 4
        i32.const 0
        i32.lt_s
        select
        local.get 2
        memory.copy
      end
      local.get 0
      local.get 2
      i32.add
      i32.const 59
      i32.store16 align=1
      local.get 4
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 3
        i32.load offset=104
        drop
        local.get 3
        i32.load offset=96
        call $free
      end
      local.get 3
      i32.const 112
      i32.add
      global.set 0
      return
    end
    call $fn_225
    unreachable)
  ;; Function 9957
  ;; Public source: SkSL::InterfaceBlock::~InterfaceBlock() | match: likely
  ;; Initial table slot: 2468
  (func $fn_9957 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.load offset=12
    local.tee 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=24
      call_indirect (type 0)
    end
    local.get 0
    call $fn_606)
  ;; Function 9958
  ;; Initial table slot: 2467
  (func $fn_9958 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=12
    local.tee 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=24
      call_indirect (type 0)
    end
    local.get 0)
  ;; Function 9959
  ;; Public source: SkSL::ModifiersDeclaration::description() const | src/sksl/ir/SkSLModifiersDeclaration.cpp | match: exact
  ;; Initial table slot: 2466
  (func $fn_9959 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i32.const 20
    i32.add
    local.tee 3
    local.get 1
    i32.const 12
    i32.add
    call $fn_1532
    local.get 2
    i32.const 8
    i32.add
    local.tee 4
    local.get 1
    i32.const -64
    i32.sub
    call $fn_1533
    local.get 2
    local.get 3
    local.get 2
    i32.load offset=8
    local.get 4
    local.get 2
    i32.load8_s offset=19
    local.tee 1
    i32.const 0
    i32.lt_s
    local.tee 3
    select
    local.get 2
    i32.load offset=12
    local.get 1
    local.get 3
    select
    call $fn_212
    local.tee 1
    i32.load offset=8
    i32.store offset=40
    local.get 2
    local.get 1
    i64.load align=4
    i64.store offset=32
    local.get 1
    i64.const 0
    i64.store align=4
    local.get 1
    i32.const 0
    i32.store offset=8
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block (result i32)  ;; label = @6
                local.get 2
                i32.load8_s offset=43
                local.tee 3
                i32.const 0
                i32.ge_s
                if  ;; label = @7
                  i32.const 10
                  local.set 1
                  local.get 3
                  i32.const 10
                  i32.ne
                  br_if 5 (;@2;)
                  local.get 2
                  i32.const 32
                  i32.add
                  local.set 5
                  i32.const 24
                  br 1 (;@6;)
                end
                local.get 2
                i32.load offset=36
                local.tee 1
                local.get 2
                i32.load offset=40
                i32.const 2147483647
                i32.and
                local.tee 6
                i32.const 1
                i32.sub
                local.tee 3
                i32.ne
                if  ;; label = @7
                  local.get 2
                  i32.load offset=32
                  local.set 4
                  br 3 (;@4;)
                end
                local.get 6
                i32.const 2147483640
                i32.eq
                br_if 3 (;@3;)
                i32.const 2147483639
                local.set 7
                local.get 2
                i32.load offset=32
                local.set 5
                local.get 3
                i32.const 1073741810
                i32.gt_u
                if  ;; label = @7
                  local.get 3
                  local.set 1
                  br 2 (;@5;)
                end
                local.get 3
                i32.eqz
                if  ;; label = @7
                  i32.const 0
                  local.set 1
                  i32.const 11
                  br 1 (;@6;)
                end
                i32.const 11
                local.get 3
                local.tee 1
                i32.const 1
                i32.shl
                i32.const 7
                i32.or
                i32.const 1
                i32.add
                local.get 1
                i32.const 6
                i32.lt_u
                select
              end
              local.set 7
              local.get 1
              i32.const 1
              i32.add
              local.set 6
            end
            local.get 7
            call $allocate_or_abort_207
            local.set 4
            block  ;; label = @5
              local.get 1
              i32.eqz
              local.tee 3
              br_if 0 (;@5;)
              local.get 3
              br_if 0 (;@5;)
              local.get 4
              local.get 5
              local.get 1
              memory.copy
            end
            local.get 6
            i32.const 11
            i32.ne
            if  ;; label = @5
              local.get 5
              call $free
            end
            local.get 2
            local.get 4
            i32.store offset=32
            local.get 2
            local.get 7
            i32.const -2147483648
            i32.or
            i32.store offset=40
          end
          local.get 2
          local.get 1
          i32.const 1
          i32.add
          i32.store offset=36
          br 2 (;@1;)
        end
        call $fn_225
        unreachable
      end
      local.get 2
      local.get 3
      i32.const 1
      i32.add
      i32.const 127
      i32.and
      i32.store8 offset=43
      local.get 2
      i32.const 32
      i32.add
      local.set 4
      local.get 3
      local.set 1
    end
    local.get 1
    local.get 4
    i32.add
    i32.const 59
    i32.store16 align=1
    local.get 0
    local.get 2
    i32.load offset=40
    i32.store offset=8
    local.get 0
    local.get 2
    i64.load offset=32
    i64.store align=4
    local.get 2
    i32.const 0
    i32.store offset=40
    local.get 2
    i64.const 0
    i64.store offset=32
    local.get 2
    i32.load8_s offset=19
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 2
      i32.load offset=16
      drop
      local.get 2
      i32.load offset=8
      call $free
    end
    local.get 2
    i32.load8_s offset=31
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 2
      i32.load offset=28
      drop
      local.get 2
      i32.load offset=20
      call $free
    end
    local.get 2
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 9960
  ;; Public source: SkSL::Extension::description() const | src/sksl/ir/SkSLExtension.cpp | match: exact
  ;; Initial table slot: 2464
  (func $fn_9960 (type 2) (param i32 i32)
    (local i32 i32 i32 i64 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    local.get 1
    i64.load offset=12 align=4
    local.tee 5
    i64.const 9223372002495037440
    i64.lt_u
    if  ;; label = @1
      local.get 5
      i64.const 32
      i64.shr_u
      local.tee 6
      i32.wrap_i64
      local.set 1
      block  ;; label = @2
        block  ;; label = @3
          local.get 5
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
            i32.store offset=12
            local.get 2
            local.get 3
            i32.store offset=4
            local.get 2
            local.get 1
            i32.store offset=8
            br 1 (;@3;)
          end
          local.get 2
          local.get 6
          i64.store8 offset=15
          local.get 2
          i32.const 4
          i32.add
          local.set 3
          local.get 5
          i64.const 4294967296
          i64.lt_u
          br_if 1 (;@2;)
        end
        local.get 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        local.get 5
        i32.wrap_i64
        local.get 1
        memory.copy
      end
      local.get 1
      local.get 3
      i32.add
      i32.const 0
      i32.store8
      local.get 2
      local.get 2
      i32.const 4
      i32.add
      i32.const 114364
      i32.const 11
      call $fn_260
      local.tee 1
      i32.load offset=8
      i32.store offset=24
      local.get 2
      local.get 1
      i64.load align=4
      i64.store offset=16
      local.get 1
      i64.const 0
      i64.store align=4
      local.get 1
      i32.const 0
      i32.store offset=8
      local.get 0
      local.get 2
      i32.const 16
      i32.add
      i32.const 61340
      i32.const 9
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
      i32.load8_s offset=27
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 2
        i32.load offset=24
        drop
        local.get 2
        i32.load offset=16
        call $free
      end
      local.get 2
      i32.load8_s offset=15
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 2
        i32.load offset=12
        drop
        local.get 2
        i32.load offset=4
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
  ;; Function 9961
  ;; Public source: SkSL::(anonymous namespace)::VariableWriteVisitor::visitExpression(SkSL::Expression const&) | src/sksl/SkSLAnalysis.cpp | match: exact
  ;; Initial table slot: 2459
  (func $fn_9961 (type 3) (param i32 i32) (result i32)
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load offset=8
        i32.const 50
        i32.ne
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=16
        local.get 0
        i32.load offset=4
        i32.ne
        br_if 0 (;@2;)
        i32.const 1
        local.get 1
        i32.load8_u offset=20
        i32.const 1
        i32.sub
        i32.const 255
        i32.and
        i32.const 3
        i32.lt_u
        br_if 1 (;@1;)
        drop
      end
      local.get 0
      local.get 1
      call $fn_585
    end)
  ;; Function 9962
  ;; Public source: SkSL::(anonymous namespace)::NodeCountVisitor::visitProgramElement(SkSL::ProgramElement const&) | src/sksl/SkSLAnalysis.cpp | match: exact
  ;; Initial table slot: 2457
  (func $fn_9962 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    local.get 0
    local.get 0
    i32.load offset=4
    i32.const 1
    i32.add
    local.tee 2
    i32.store offset=4
    block  ;; label = @1
      block (result i32)  ;; label = @2
        i32.const 1
        local.get 2
        local.get 0
        i32.load offset=8
        i32.ge_s
        br_if 0 (;@2;)
        drop
        local.get 1
        i32.load offset=8
        local.tee 2
        i32.const 6
        i32.gt_u
        br_if 1 (;@1;)
        i32.const 0
        i32.const 1
        local.get 2
        i32.shl
        i32.const 117
        i32.and
        br_if 0 (;@2;)
        drop
        i32.const 16
        local.set 3
        local.get 0
        i32.const 12
        i32.const 16
        local.get 2
        i32.const 1
        i32.ne
        select
        local.get 1
        i32.add
        local.get 0
        i32.load
        i32.load offset=24
        call_indirect (type 3)
      end
      return
    end
    unreachable)
  ;; Function 9963
  ;; Public source: SkSL::(anonymous namespace)::NodeCountVisitor::visitStatement(SkSL::Statement const&) | src/sksl/SkSLAnalysis.cpp | match: exact
  ;; Initial table slot: 2456
  (func $fn_9963 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    i32.const 1
    local.set 2
    local.get 0
    local.get 0
    i32.load offset=4
    i32.const 1
    i32.add
    local.tee 3
    i32.store offset=4
    local.get 0
    i32.load offset=8
    local.get 3
    i32.gt_s
    if (result i32)  ;; label = @1
      local.get 0
      local.get 1
      call $fn_451
    else
      i32.const 1
    end)
  ;; Function 9964
  ;; Public source: SkSL::(anonymous namespace)::NodeCountVisitor::visitExpression(SkSL::Expression const&) | src/sksl/SkSLAnalysis.cpp | match: exact
  ;; Initial table slot: 2455
  (func $fn_9964 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    i32.const 1
    local.set 2
    local.get 0
    local.get 0
    i32.load offset=4
    i32.const 1
    i32.add
    local.tee 3
    i32.store offset=4
    local.get 0
    i32.load offset=8
    local.get 3
    i32.gt_s
    if (result i32)  ;; label = @1
      local.get 0
      local.get 1
      call $fn_585
    else
      i32.const 1
    end)
  ;; Function 9965
  ;; Public source: SkSL::(anonymous namespace)::ReturnsNonOpaqueColorVisitor::visitStatement(SkSL::Statement const&) | src/sksl/SkSLAnalysis.cpp | match: exact
  ;; Initial table slot: 2447
  (func $fn_9965 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.load offset=8
      i32.const 21
      i32.eq
      if  ;; label = @2
        i32.const 1
        local.set 0
        local.get 1
        i32.load offset=12
        local.tee 1
        i32.eqz
        br_if 1 (;@1;)
        local.get 1
        i32.load offset=12
        local.tee 3
        local.get 3
        i32.load
        i32.load offset=64
        call_indirect (type 1)
        i32.const 4
        i32.ne
        br_if 1 (;@1;)
        local.get 2
        local.get 1
        call $fn_690
        local.tee 0
        i32.const 3
        local.get 0
        i32.load
        i32.load offset=20
        call_indirect (type 4)
        local.get 2
        i32.load8_u offset=8
        i32.const 1
        i32.xor
        local.get 2
        f64.load
        f64.const 0x1p+0 (;=1;)
        f64.ne
        i32.or
        local.set 0
        br 1 (;@1;)
      end
      local.get 0
      local.get 1
      call $fn_451
      local.set 0
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    local.get 0
    i32.const 1
    i32.and)
  ;; Function 9966
  ;; Public source: SkSL::(anonymous namespace)::SampleOutsideMainVisitor::visitProgramElement(SkSL::ProgramElement const&) | src/sksl/SkSLAnalysis.cpp | match: exact
  ;; Initial table slot: 2444
  (func $fn_9966 (type 3) (param i32 i32) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 1
      i32.load offset=8
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=12
      i32.load8_u offset=54
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.const 16
      i32.add
      local.get 0
      i32.load
      i32.load offset=24
      call_indirect (type 3)
      local.set 2
    end
    local.get 2)
  ;; Function 9967
  ;; Public source: SkSL::(anonymous namespace)::SampleOutsideMainVisitor::visitExpression(SkSL::Expression const&) | src/sksl/SkSLAnalysis.cpp | match: exact
  ;; Initial table slot: 2443
  (func $fn_9967 (type 3) (param i32 i32) (result i32)
    (local i32)
    i32.const 1
    local.set 2
    local.get 1
    i32.load offset=8
    i32.const 26
    i32.ne
    if (result i32)  ;; label = @1
      local.get 0
      local.get 1
      call $fn_585
    else
      i32.const 1
    end)
  ;; Function 9968
  ;; Public source: SkSL::(anonymous namespace)::MergeSampleUsageVisitor::visitProgramElement(SkSL::ProgramElement const&) | src/sksl/SkSLAnalysis.cpp | match: exact
  ;; Initial table slot: 2441
  (func $fn_9968 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.load offset=8
          local.tee 3
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 0
            local.get 1
            i32.load offset=12
            local.tee 3
            i32.load8_u offset=55
            i32.const 1
            i32.eq
            if (result i32)  ;; label = @5
              local.get 3
              i32.load offset=36
              i32.const 0
              i32.le_s
              br_if 4 (;@1;)
              local.get 3
              i32.load offset=32
              i32.load
            else
              i32.const 0
            end
            i32.store offset=12
            i32.const 16
            local.set 2
            br 1 (;@3;)
          end
          local.get 0
          i32.const 0
          i32.store offset=12
          local.get 3
          i32.const 6
          i32.gt_u
          br_if 2 (;@1;)
          i32.const 1
          local.get 3
          i32.shl
          i32.const 117
          i32.and
          br_if 1 (;@2;)
          i32.const 12
          local.set 2
          local.get 3
          i32.const 3
          i32.ne
          br_if 2 (;@1;)
        end
        local.get 0
        local.get 1
        local.get 2
        i32.add
        local.get 0
        i32.load
        i32.load offset=24
        call_indirect (type 3)
        local.set 2
      end
      local.get 2
      return
    end
    unreachable)
  ;; Function 9969
  ;; Public source: SkSL::(anonymous namespace)::MergeSampleUsageVisitor::visitExpression(SkSL::Expression const&) | src/sksl/SkSLAnalysis.cpp | match: exact
  ;; Initial table slot: 2440
  (func $fn_9969 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.load offset=8
            i32.const 26
            i32.sub
            br_table 0 (;@4;) 2 (;@2;) 2 (;@2;) 2 (;@2;) 2 (;@2;) 2 (;@2;) 2 (;@2;) 2 (;@2;) 2 (;@2;) 2 (;@2;) 2 (;@2;) 2 (;@2;) 2 (;@2;) 1 (;@3;) 2 (;@2;)
          end
          local.get 1
          i32.load offset=16
          local.get 0
          i32.load offset=8
          i32.ne
          br_if 1 (;@2;)
          local.get 1
          i32.load offset=32
          i32.const 0
          i32.le_s
          br_if 2 (;@1;)
          local.get 1
          i32.load offset=28
          i32.load
          local.tee 3
          i32.load offset=12
          local.tee 4
          local.get 0
          i32.load offset=4
          i32.load
          i32.load offset=4
          local.get 4
          i32.load
          i32.load offset=28
          call_indirect (type 3)
          if  ;; label = @4
            block  ;; label = @5
              local.get 0
              i32.load8_u offset=16
              br_if 0 (;@5;)
              local.get 3
              i32.load offset=8
              i32.const 50
              i32.ne
              br_if 0 (;@5;)
              local.get 3
              i32.load offset=16
              local.get 0
              i32.load offset=12
              i32.ne
              br_if 0 (;@5;)
              local.get 2
              i32.const 0
              i32.store8 offset=12
              local.get 2
              i32.const 1
              i32.store offset=8
              local.get 0
              local.get 0
              i32.load offset=20
              local.tee 3
              local.get 2
              i32.load offset=8
              local.tee 4
              local.get 3
              local.get 4
              i32.gt_s
              select
              i32.store offset=20
              local.get 2
              local.get 0
              i64.load offset=20 align=4
              i64.store align=4
              local.get 0
              local.get 0
              i32.load offset=28
              i32.const 1
              i32.add
              i32.store offset=28
              br 3 (;@2;)
            end
            local.get 2
            i32.const 0
            i32.store8 offset=12
            local.get 2
            i32.const 4
            i32.store offset=8
            local.get 0
            local.get 0
            i32.load offset=20
            local.tee 3
            local.get 2
            i32.load offset=8
            local.tee 4
            local.get 3
            local.get 4
            i32.gt_s
            select
            i32.store offset=20
            local.get 2
            local.get 0
            i64.load offset=20 align=4
            i64.store align=4
            br 2 (;@2;)
          end
          local.get 2
          i32.const 0
          i32.store8 offset=12
          local.get 2
          i32.const 1
          i32.store offset=8
          local.get 0
          local.get 0
          i32.load offset=20
          local.tee 3
          local.get 2
          i32.load offset=8
          local.tee 4
          local.get 3
          local.get 4
          i32.gt_s
          select
          i32.store offset=20
          local.get 2
          local.get 0
          i64.load offset=20 align=4
          i64.store align=4
          br 1 (;@2;)
        end
        local.get 1
        i32.load offset=32
        local.tee 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=28
        local.tee 3
        local.get 4
        i32.const 2
        i32.shl
        i32.add
        local.set 4
        local.get 0
        i32.load offset=8
        local.set 5
        loop  ;; label = @3
          block  ;; label = @4
            local.get 3
            i32.load
            local.tee 6
            i32.load offset=8
            i32.const 50
            i32.ne
            br_if 0 (;@4;)
            local.get 6
            i32.load offset=16
            local.get 5
            i32.ne
            br_if 0 (;@4;)
            local.get 2
            i32.const 0
            i32.store8 offset=12
            local.get 2
            i32.const 4
            i32.store offset=8
            local.get 0
            local.get 0
            i32.load offset=20
            local.tee 3
            local.get 2
            i32.load offset=8
            local.tee 4
            local.get 3
            local.get 4
            i32.gt_s
            select
            i32.store offset=20
            local.get 2
            local.get 0
            i64.load offset=20 align=4
            i64.store align=4
            br 2 (;@2;)
          end
          local.get 3
          i32.const 4
          i32.add
          local.tee 3
          local.get 4
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 0
      local.get 1
      call $fn_585
      local.get 2
      i32.const 16
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 9970
  ;; Public source: SkSL::Analysis::IsCompileTimeConstant(SkSL::Expression const&)::IsCompileTimeConstantVisitor::visitExpression(SkSL::Expression const&) | src/sksl/SkSLAnalysis.cpp | match: exact
  ;; Initial table slot: 2453
  (func $fn_9970 (type 3) (param i32 i32) (result i32)
    (local i32)
    block  ;; label = @1
      block (result i32)  ;; label = @2
        local.get 1
        i32.load offset=8
        i32.const 27
        i32.sub
        local.tee 2
        i32.const 14
        i32.le_u
        if  ;; label = @3
          i32.const 1
          local.get 2
          i32.shl
          i32.const 437
          i32.and
          br_if 2 (;@1;)
          i32.const 0
          local.get 2
          i32.const 14
          i32.eq
          br_if 1 (;@2;)
          drop
        end
        local.get 0
        i32.const 0
        i32.store8 offset=4
        i32.const 1
      end
      return
    end
    local.get 0
    local.get 1
    call $fn_585)
  ;; Function 9971
  ;; Public source: SkSL::Analysis::ContainsVariable(SkSL::Expression const&, SkSL::Variable const&)::ContainsVariableVisitor::visitExpression(SkSL::Expression const&) | src/sksl/SkSLAnalysis.cpp | match: exact
  ;; Initial table slot: 2451
  (func $fn_9971 (type 3) (param i32 i32) (result i32)
    block  ;; label = @1
      local.get 1
      i32.load offset=8
      i32.const 50
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=16
      local.get 0
      i32.load offset=4
      i32.ne
      br_if 0 (;@1;)
      i32.const 1
      return
    end
    local.get 0
    local.get 1
    call $fn_585)
  ;; Function 9972
  ;; Public source: SkSL::Analysis::ContainsRTAdjust(SkSL::Expression const&)::ContainsRTAdjustVisitor::visitExpression(SkSL::Expression const&) | src/sksl/SkSLAnalysis.cpp | match: exact
  ;; Initial table slot: 2449
  (func $fn_9972 (type 3) (param i32 i32) (result i32)
    (local i64)
    block  ;; label = @1
      local.get 1
      i32.load offset=8
      i32.const 50
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=16
      i64.load offset=12 align=4
      local.tee 2
      i64.const -4294967296
      i64.and
      i64.const 47244640256
      i64.ne
      br_if 0 (;@1;)
      local.get 2
      i32.wrap_i64
      i32.const 316572
      i32.const 11
      call $fn_219
      br_if 0 (;@1;)
      i32.const 1
      return
    end
    local.get 0
    local.get 1
    call $fn_585)
  ;; Function 9973
  ;; Public source: SkSL::TProgramVisitor<SkSL::ProgramWriterTypes>::visitExpression(SkSL::Expression&) | src/sksl/SkSLAnalysis.cpp | match: exact
  ;; Initial table slot: 2487
  (func $fn_9973 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 1
                              i32.load offset=8
                              i32.const 25
                              i32.sub
                              br_table 0 (;@13;) 1 (;@12;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 12 (;@1;) 3 (;@10;) 12 (;@1;) 4 (;@9;) 5 (;@8;) 12 (;@1;) 12 (;@1;) 12 (;@1;) 6 (;@7;) 7 (;@6;) 12 (;@1;) 8 (;@5;) 9 (;@4;) 12 (;@1;) 12 (;@1;) 10 (;@3;)
                            end
                            block  ;; label = @13
                              local.get 1
                              i32.load offset=16
                              i32.eqz
                              br_if 0 (;@13;)
                              local.get 0
                              local.get 1
                              i32.const 16
                              i32.add
                              local.get 0
                              i32.load
                              i32.load offset=20
                              call_indirect (type 3)
                              i32.eqz
                              br_if 0 (;@13;)
                              i32.const 1
                              local.set 2
                              br 12 (;@1;)
                            end
                            local.get 1
                            i32.load offset=24
                            i32.eqz
                            br_if 11 (;@1;)
                            local.get 0
                            local.get 1
                            i32.const 24
                            i32.add
                            local.get 0
                            i32.load
                            i32.load offset=20
                            call_indirect (type 3)
                            local.set 2
                            br 11 (;@1;)
                          end
                          local.get 1
                          i32.load offset=32
                          local.tee 2
                          i32.eqz
                          br_if 9 (;@2;)
                          local.get 1
                          i32.load offset=28
                          local.tee 1
                          local.get 2
                          i32.const 2
                          i32.shl
                          i32.add
                          local.set 2
                          loop  ;; label = @12
                            block  ;; label = @13
                              local.get 1
                              i32.load
                              i32.eqz
                              br_if 0 (;@13;)
                              local.get 0
                              local.get 1
                              local.get 0
                              i32.load
                              i32.load offset=20
                              call_indirect (type 3)
                              i32.eqz
                              br_if 0 (;@13;)
                              i32.const 1
                              local.set 2
                              br 12 (;@1;)
                            end
                            local.get 1
                            i32.const 4
                            i32.add
                            local.tee 1
                            local.get 2
                            i32.ne
                            br_if 0 (;@12;)
                          end
                          br 9 (;@2;)
                        end
                        local.get 3
                        i32.const 8
                        i32.add
                        local.get 1
                        local.get 1
                        i32.load
                        i32.load offset=32
                        call_indirect (type 2)
                        local.get 3
                        i32.load offset=12
                        local.tee 2
                        i32.eqz
                        br_if 8 (;@2;)
                        local.get 3
                        i32.load offset=8
                        local.tee 1
                        local.get 2
                        i32.const 2
                        i32.shl
                        i32.add
                        local.set 2
                        loop  ;; label = @11
                          local.get 0
                          local.get 1
                          local.get 0
                          i32.load
                          i32.load offset=20
                          call_indirect (type 3)
                          i32.eqz
                          if  ;; label = @12
                            local.get 2
                            local.get 1
                            i32.const 4
                            i32.add
                            local.tee 1
                            i32.ne
                            br_if 1 (;@11;)
                            br 10 (;@2;)
                          end
                        end
                        i32.const 1
                        local.set 2
                        br 9 (;@1;)
                      end
                      local.get 0
                      local.get 1
                      i32.const 24
                      i32.add
                      local.get 0
                      i32.load
                      i32.load offset=20
                      call_indirect (type 3)
                      local.set 2
                      br 8 (;@1;)
                    end
                    local.get 1
                    i32.load offset=32
                    local.tee 2
                    i32.eqz
                    br_if 6 (;@2;)
                    local.get 1
                    i32.load offset=28
                    local.tee 1
                    local.get 2
                    i32.const 2
                    i32.shl
                    i32.add
                    local.set 2
                    loop  ;; label = @9
                      block  ;; label = @10
                        local.get 1
                        i32.load
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 0
                        local.get 1
                        local.get 0
                        i32.load
                        i32.load offset=20
                        call_indirect (type 3)
                        i32.eqz
                        br_if 0 (;@10;)
                        i32.const 1
                        local.set 2
                        br 9 (;@1;)
                      end
                      local.get 2
                      local.get 1
                      i32.const 4
                      i32.add
                      local.tee 1
                      i32.ne
                      br_if 0 (;@9;)
                    end
                    br 6 (;@2;)
                  end
                  local.get 0
                  local.get 1
                  i32.const 16
                  i32.add
                  local.get 0
                  i32.load
                  i32.load offset=20
                  call_indirect (type 3)
                  if  ;; label = @8
                    i32.const 1
                    local.set 2
                    br 7 (;@1;)
                  end
                  local.get 0
                  local.get 1
                  i32.const 20
                  i32.add
                  local.get 0
                  i32.load
                  i32.load offset=20
                  call_indirect (type 3)
                  local.set 2
                  br 6 (;@1;)
                end
                local.get 0
                local.get 1
                i32.const 16
                i32.add
                local.get 0
                i32.load
                i32.load offset=20
                call_indirect (type 3)
                local.set 2
                br 5 (;@1;)
              end
              local.get 0
              local.get 1
              i32.const 20
              i32.add
              local.get 0
              i32.load
              i32.load offset=20
              call_indirect (type 3)
              local.set 2
              br 4 (;@1;)
            end
            local.get 1
            i32.load offset=16
            i32.eqz
            br_if 3 (;@1;)
            local.get 0
            local.get 1
            i32.const 16
            i32.add
            local.get 0
            i32.load
            i32.load offset=20
            call_indirect (type 3)
            local.set 2
            br 3 (;@1;)
          end
          i32.const 1
          local.set 2
          local.get 0
          local.get 1
          i32.const 16
          i32.add
          local.get 0
          i32.load
          i32.load offset=20
          call_indirect (type 3)
          br_if 2 (;@1;)
          local.get 1
          i32.load offset=20
          if  ;; label = @4
            local.get 0
            local.get 1
            i32.const 20
            i32.add
            local.get 0
            i32.load
            i32.load offset=20
            call_indirect (type 3)
            br_if 3 (;@1;)
          end
          i32.const 0
          local.set 2
          local.get 1
          i32.load offset=24
          i32.eqz
          br_if 2 (;@1;)
          local.get 0
          local.get 1
          i32.const 24
          i32.add
          local.get 0
          i32.load
          i32.load offset=20
          call_indirect (type 3)
          local.set 2
          br 2 (;@1;)
        end
        unreachable
      end
      i32.const 0
      local.set 2
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0
    local.get 2)
  ;; Function 9974
  ;; Public source: SkSL::(anonymous namespace)::ProgramUsageVisitor::visitStatement(SkSL::Statement const&) | src/sksl/analysis/SkSLProgramUsage.cpp | match: exact
  ;; Initial table slot: 2437
  (func $fn_9974 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 1
    i32.load offset=8
    i32.const 24
    i32.eq
    if  ;; label = @1
      local.get 2
      local.get 1
      i32.load offset=12
      i32.store offset=12
      local.get 0
      i32.load offset=4
      i32.const 24
      i32.add
      local.get 2
      i32.const 12
      i32.add
      call $fn_1761
      local.tee 3
      local.get 0
      i32.load offset=8
      local.tee 4
      local.get 3
      i32.load
      i32.add
      i32.store
      local.get 1
      i32.load offset=24
      if  ;; label = @2
        local.get 3
        local.get 3
        i32.load offset=8
        local.get 4
        i32.add
        i32.store offset=8
      end
      local.get 0
      local.get 2
      i32.load offset=12
      i32.load offset=20
      call $fn_1037
    end
    local.get 0
    local.get 1
    call $fn_451
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 9975
  ;; Public source: SkSL::AnyConstructor::description(SkSL::OperatorPrecedence) const | src/sksl/ir/SkSLConstructor.cpp | match: close
  ;; Initial table slot: 2215
  (func $fn_9975 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i32.const 24
    i32.add
    local.tee 3
    local.get 1
    i32.load offset=12
    local.tee 5
    local.get 5
    i32.load
    i32.load offset=8
    call_indirect (type 2)
    local.get 0
    local.get 3
    i32.const 111612
    i32.const 1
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
    i32.load8_s offset=35
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 2
      i32.load offset=32
      drop
      local.get 2
      i32.load offset=24
      call $free
    end
    block  ;; label = @1
      i32.const 1853644
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1853644
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.const 0
      i32.store offset=32
      local.get 2
      i64.const 0
      i64.store offset=24
      local.get 2
      i32.const 36
      i32.add
      i32.const 115773
      call $fn_862
      drop
      local.get 2
      i32.const 24
      i32.add
      local.tee 3
      call $fn_919
      local.get 3
      call $fn_918
      i32.const 1853644
      i32.const 257
      i32.store16 align=1
    end
    local.get 2
    i32.const 1
    i32.store8 offset=23
    local.get 2
    i32.const 12
    i32.add
    local.get 1
    local.get 1
    i32.load
    i32.load offset=36
    call_indirect (type 2)
    block  ;; label = @1
      local.get 2
      i32.load offset=16
      local.tee 5
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=12
      local.set 1
      local.get 0
      i32.const 1853620
      i32.const 1853632
      local.get 2
      i32.load8_u offset=23
      i32.const 1
      i32.and
      local.tee 3
      select
      i32.load
      i32.const 1853620
      i32.const 1853632
      local.get 3
      select
      i32.const 1853631
      i32.const 1853643
      local.get 3
      select
      i32.load8_s
      local.tee 4
      i32.const 0
      i32.lt_s
      local.tee 6
      select
      i32.const 1853624
      i32.const 1853636
      local.get 3
      select
      i32.load
      local.get 4
      local.get 6
      select
      call $fn_212
      drop
      local.get 2
      i32.const 24
      i32.add
      local.tee 3
      local.get 1
      i32.load
      local.tee 4
      i32.const 17
      local.get 4
      i32.load
      i32.load offset=28
      call_indirect (type 4)
      local.get 0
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
      drop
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
      local.get 5
      i32.const 1
      i32.eq
      br_if 0 (;@1;)
      local.get 1
      local.get 5
      i32.const 2
      i32.shl
      i32.add
      local.set 3
      local.get 1
      i32.const 4
      i32.add
      local.set 1
      loop  ;; label = @2
        local.get 0
        i32.const 1853632
        i32.load
        i32.const 1853632
        i32.const 1853643
        i32.load8_s
        local.tee 5
        i32.const 0
        i32.lt_s
        local.tee 4
        select
        i32.const 1853636
        i32.load
        local.get 5
        local.get 4
        select
        call $fn_212
        drop
        local.get 2
        i32.const 24
        i32.add
        local.tee 5
        local.get 1
        i32.load
        local.tee 4
        i32.const 17
        local.get 4
        i32.load
        i32.load offset=28
        call_indirect (type 4)
        local.get 0
        local.get 2
        i32.load offset=24
        local.get 5
        local.get 2
        i32.load8_s offset=35
        local.tee 5
        i32.const 0
        i32.lt_s
        local.tee 4
        select
        local.get 2
        i32.load offset=28
        local.get 5
        local.get 4
        select
        call $fn_212
        drop
        local.get 2
        i32.load8_s offset=35
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 2
          i32.load offset=32
          drop
          local.get 2
          i32.load offset=24
          call $free
        end
        local.get 1
        i32.const 4
        i32.add
        local.tee 1
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.const 41
    call $fn_442
    local.get 2
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 9976
  ;; Public source: SkSL::AnyConstructor::compareConstant(SkSL::Expression const&) const | src/sksl/ir/SkSLConstructor.cpp | match: exact
  ;; Initial table slot: 2211
  (func $fn_9976 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    block (result i32)  ;; label = @1
      i32.const -1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=16
      call_indirect (type 1)
      i32.eqz
      br_if 0 (;@1;)
      drop
      i32.const 1
      local.get 0
      i32.load offset=12
      local.tee 3
      local.get 3
      i32.load
      i32.load offset=64
      call_indirect (type 1)
      local.tee 4
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      drop
      i32.const 0
      local.set 3
      block  ;; label = @2
        loop  ;; label = @3
          local.get 2
          i32.const 16
          i32.add
          local.get 0
          local.get 3
          local.get 0
          i32.load
          i32.load offset=20
          call_indirect (type 4)
          local.get 2
          i32.load8_u offset=24
          i32.const 1
          i32.ne
          br_if 1 (;@2;)
          local.get 2
          local.get 1
          local.get 3
          local.get 1
          i32.load
          i32.load offset=20
          call_indirect (type 4)
          local.get 2
          i32.load8_u offset=8
          i32.eqz
          br_if 1 (;@2;)
          local.get 2
          f64.load offset=16
          local.get 2
          f64.load
          f64.eq
          if  ;; label = @4
            i32.const 1
            local.get 3
            i32.const 1
            i32.add
            local.tee 3
            local.get 4
            i32.eq
            br_if 3 (;@1;)
            drop
            br 1 (;@3;)
          end
        end
        i32.const 0
        br 1 (;@1;)
      end
      i32.const -1
    end
    local.get 2
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 9977
  ;; Public source: SkSL::AnyConstructor::getConstantValue(int) const | src/sksl/ir/SkSLConstructor.cpp | match: exact
  ;; Initial table slot: 2221
  (func $fn_9977 (type 4) (param i32 i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i32.const 8
    i32.add
    local.get 1
    local.get 1
    i32.load
    i32.load offset=36
    call_indirect (type 2)
    block  ;; label = @1
      block  ;; label = @2
        local.get 3
        i32.load offset=12
        local.tee 4
        if  ;; label = @3
          local.get 3
          i32.load offset=8
          local.tee 1
          local.get 4
          i32.const 2
          i32.shl
          i32.add
          local.set 4
          loop  ;; label = @4
            local.get 2
            local.get 1
            i32.load
            i32.load offset=12
            local.tee 5
            local.get 5
            i32.load
            i32.load offset=64
            call_indirect (type 1)
            local.tee 5
            i32.lt_s
            br_if 2 (;@2;)
            local.get 2
            local.get 5
            i32.sub
            local.set 2
            local.get 1
            i32.const 4
            i32.add
            local.tee 1
            local.get 4
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 0
        i32.const 0
        i32.store8 offset=8
        local.get 0
        i32.const 0
        i32.store8
        br 1 (;@1;)
      end
      local.get 0
      local.get 1
      i32.load
      local.tee 0
      local.get 2
      local.get 0
      i32.load
      i32.load offset=20
      call_indirect (type 4)
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 9978
  ;; Public source: SkSL::ConstructorStruct::clone(SkSL::Position) const | src/sksl/ir/SkSLConstructorStruct.cpp | match: exact
  ;; Initial table slot: 2434
  (func $fn_9978 (type 3) (param i32 i32) (result i32)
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
    call $fn_3406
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
  ;; Function 9979
  ;; Public source: SkSL::ConstructorMatrixResize::clone(SkSL::Position) const | src/sksl/ir/SkSLConstructorMatrixResize.cpp | match: exact
  ;; Initial table slot: 2432
  (func $fn_9979 (type 3) (param i32 i32) (result i32)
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
    i32.const 32
    i32.store offset=8
    local.get 0
    local.get 1
    i32.store offset=4
    local.get 0
    i32.const 933872
    i32.store
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    local.get 0)
  ;; Function 9980
  ;; Public source: SkSL::ConstructorMatrixResize::getConstantValue(int) const | src/sksl/ir/SkSLConstructorMatrixResize.cpp | match: exact
  ;; Initial table slot: 2431
  (func $fn_9980 (type 4) (param i32 i32 i32)
    (local i32 i32)
    local.get 2
    local.get 2
    local.get 1
    i32.load offset=12
    local.tee 2
    local.get 2
    i32.load
    i32.load offset=52
    call_indirect (type 1)
    local.tee 4
    i32.div_s
    local.tee 2
    local.get 4
    i32.mul
    i32.sub
    local.set 4
    block  ;; label = @1
      local.get 1
      i32.load offset=16
      i32.load offset=12
      local.tee 3
      local.get 3
      i32.load
      i32.load offset=48
      call_indirect (type 1)
      local.get 2
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=16
      i32.load offset=12
      local.tee 3
      local.get 3
      i32.load
      i32.load offset=52
      call_indirect (type 1)
      local.get 4
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=16
      i32.load offset=12
      local.tee 3
      local.get 3
      i32.load
      i32.load offset=52
      call_indirect (type 1)
      local.set 3
      local.get 0
      local.get 1
      i32.load offset=16
      local.tee 0
      local.get 2
      local.get 3
      i32.mul
      local.get 4
      i32.add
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
    f64.const 0x1p+0 (;=1;)
    f64.const 0x0p+0 (;=0;)
    local.get 2
    local.get 4
    i32.eq
    select
    f64.store)
  ;; Function 9981
  ;; Public source: SkSL::ConstructorScalarCast::clone(SkSL::Position) const | src/sksl/ir/SkSLConstructorScalarCast.cpp | match: exact
  ;; Initial table slot: 2427
  (func $fn_9981 (type 3) (param i32 i32) (result i32)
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
    i32.const 33
    i32.store offset=8
    local.get 0
    local.get 1
    i32.store offset=4
    local.get 0
    i32.const 933776
    i32.store
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    local.get 0)
  ;; Function 9982
  ;; Public source: SkSL::SingleArgumentConstructor::~SingleArgumentConstructor() | src/sksl/ir/SkSLConstructorArrayCast.cpp (shared by several files) | match: exact
  ;; Initial table slot: 2209
  (func $fn_9982 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=16
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=16
    local.get 0
    i32.const 933824
    i32.store
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0)
  ;; Function 9983
  ;; Public source: SkSL::VectorType::isOrContainsBool() const | src/sksl/ir/SkSLType.cpp | match: exact
  ;; Initial table slot: 2425
  (func $fn_9983 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=32
    i32.load8_u offset=29
    i32.const 3
    i32.eq)
  ;; Function 9984
  ;; Public source: SkSL::VectorType::isAllowedInUniform(SkSL::Position*) const | src/sksl/ir/SkSLType.cpp | match: exact
  ;; Initial table slot: 2417
  (func $fn_9984 (type 3) (param i32 i32) (result i32)
    local.get 0
    i32.load offset=32
    i32.load8_u offset=29
    i32.const 3
    i32.ne)
  ;; Function 9985
  ;; Public source: SkSL::VectorType::isAllowedInES2() const | src/sksl/ir/SkSLType.cpp | match: exact
  ;; Initial table slot: 2416
  (func $fn_9985 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=32
    i32.load8_u offset=29
    i32.const 2
    i32.ne)
  ;; Function 9986
  ;; Public source: SkSL::StructType::isOrContainsBool() const | src/sksl/ir/SkSLType.cpp | match: exact
  ;; Initial table slot: 2406
  (func $fn_9986 (type 1) (param i32) (result i32)
    local.get 0
    i32.load8_u offset=60)
  ;; Function 9987
  ;; Public source: SkSL::StructType::isOrContainsAtomic() const | src/sksl/ir/SkSLType.cpp | match: exact
  ;; Initial table slot: 2405
  (func $fn_9987 (type 1) (param i32) (result i32)
    local.get 0
    i32.load8_u offset=59)
  ;; Function 9988
  ;; Public source: SkSL::StructType::isOrContainsUnsizedArray() const | src/sksl/ir/SkSLType.cpp | match: exact
  ;; Initial table slot: 2404
  (func $fn_9988 (type 1) (param i32) (result i32)
    local.get 0
    i32.load8_u offset=58)
  ;; Function 9989
  ;; Public source: SkSL::StructType::isOrContainsArray() const | src/sksl/ir/SkSLType.cpp | match: exact
  ;; Initial table slot: 2403
  (func $fn_9989 (type 1) (param i32) (result i32)
    local.get 0
    i32.load8_u offset=57)
  ;; Function 9990
  ;; Public source: SkSL::StructType::isInterfaceBlock() const | src/sksl/ir/SkSLType.cpp | match: exact
  ;; Initial table slot: 2402
  (func $fn_9990 (type 1) (param i32) (result i32)
    local.get 0
    i32.load8_u offset=56)
  ;; Function 9991
  ;; Public source: SkSL::StructType::fields() const | src/sksl/ir/SkSLType.cpp | match: exact
  ;; Initial table slot: 2400
  (func $fn_9991 (type 2) (param i32 i32)
    local.get 0
    local.get 1
    i64.load offset=32 align=4
    i64.store align=4)
  ;; Function 9992
  ;; Public source: SkSL::StructType::slotType(unsigned long) const | src/sksl/ir/SkSLType.cpp | match: exact
  ;; Initial table slot: 2399
  (func $fn_9992 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    i32.load offset=36
    local.tee 3
    if  ;; label = @1
      local.get 0
      i32.load offset=32
      local.tee 2
      local.get 3
      i32.const 72
      i32.mul
      i32.add
      local.set 3
      loop  ;; label = @2
        local.get 2
        i32.load offset=68
        local.tee 4
        local.get 4
        i32.load
        i32.load offset=64
        call_indirect (type 1)
        local.tee 4
        local.get 1
        i32.gt_u
        if  ;; label = @3
          local.get 2
          i32.load offset=68
          local.tee 0
          local.get 1
          local.get 0
          i32.load
          i32.load offset=68
          call_indirect (type 3)
          return
        end
        local.get 1
        local.get 4
        i32.sub
        local.set 1
        local.get 2
        i32.const 72
        i32.add
        local.tee 2
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 0)
  ;; Function 9993
  ;; Public source: SkSL::StructType::isAllowedInUniform(SkSL::Position*) const | src/sksl/ir/SkSLType.cpp | match: exact
  ;; Initial table slot: 2397
  (func $fn_9993 (type 3) (param i32 i32) (result i32)
    local.get 0
    i32.load offset=52
    local.set 0
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 0
      i32.store
    end
    local.get 0
    i32.const 16777215
    i32.and
    i32.const 16777215
    i32.eq)
  ;; Function 9994
  ;; Public source: SkSL::StructType::isAllowedInES2() const | src/sksl/ir/SkSLType.cpp | match: exact
  ;; Initial table slot: 2396
  (func $fn_9994 (type 1) (param i32) (result i32)
    local.get 0
    i32.load8_u offset=62)
  ;; Function 9995
  ;; Public source: SkSL::StructType::isBuiltin() const | src/sksl/ir/SkSLType.cpp | match: exact
  ;; Initial table slot: 2395
  (func $fn_9995 (type 1) (param i32) (result i32)
    local.get 0
    i32.load8_u offset=61)
  ;; Function 9996
  ;; Public source: SkSL::ScalarType::isOrContainsBool() const | src/sksl/ir/SkSLType.cpp | match: exact
  ;; Initial table slot: 2387
  (func $fn_9996 (type 1) (param i32) (result i32)
    local.get 0
    i32.load8_u offset=29
    i32.const 3
    i32.eq)
  ;; Function 9997
  ;; Public source: SkSL::ScalarType::maximumValue() const | src/sksl/ir/SkSLType.cpp | match: exact
  ;; Initial table slot: 2382
  (func $fn_9997 (type 28) (param i32) (result f64)
    (local i32 f64)
    local.get 0
    i32.load8_u offset=29
    local.set 1
    local.get 0
    local.get 0
    i32.load
    i32.load offset=136
    call_indirect (type 1)
    local.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.const 1
          i32.sub
          br_table 0 (;@3;) 1 (;@2;) 2 (;@1;)
        end
        f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
        f64.const 0x1.fffcp+14 (;=32767;)
        local.get 0
        i32.const 31
        i32.gt_s
        select
        return
      end
      f64.const 0x1.fffffffep+31 (;=4.29497e+09;)
      f64.const 0x1.fffep+15 (;=65535;)
      local.get 0
      i32.const 31
      i32.gt_s
      select
      return
    end
    f64.const 0x1.fffffep+127 (;=3.40282e+38;)
    local.set 2
    local.get 0
    i32.const 31
    i32.le_s
    if (result f64)  ;; label = @1
      i32.const 31743
      call $fn_1017
      f64.promote_f32
    else
      f64.const 0x1.fffffep+127 (;=3.40282e+38;)
    end)
  ;; Function 9998
  ;; Public source: SkSL::ScalarType::minimumValue() const | src/sksl/ir/SkSLType.cpp | match: exact
  ;; Initial table slot: 2381
  (func $fn_9998 (type 28) (param i32) (result f64)
    (local f64)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load8_u offset=29
          i32.const 1
          i32.sub
          br_table 0 (;@3;) 2 (;@1;) 1 (;@2;)
        end
        f64.const -0x1p+31 (;=-2.14748e+09;)
        f64.const -0x1p+15 (;=-32768;)
        local.get 0
        local.get 0
        i32.load
        i32.load offset=136
        call_indirect (type 1)
        i32.const 31
        i32.gt_s
        select
        return
      end
      local.get 0
      local.get 0
      i32.load
      i32.load offset=136
      call_indirect (type 1)
      i32.const 31
      i32.gt_s
      if  ;; label = @2
        f64.const -0x1.fffffep+127 (;=-3.40282e+38;)
        return
      end
      i32.const 31743
      call $fn_1017
      f32.neg
      f64.promote_f32
      local.set 1
    end
    local.get 1)
  ;; Function 9999
  ;; Public source: SkSL::ScalarType::priority() const | src/sksl/ir/SkSLType.cpp | match: exact
  ;; Initial table slot: 2378
  (func $fn_9999 (type 1) (param i32) (result i32)
    local.get 0
    i32.load8_s offset=30)
