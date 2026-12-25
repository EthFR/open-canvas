  ;; Function 10900
  ;; Public source: SkAnalyticEdgeBuilder::addLine(SkPoint const*) | src/core/SkEdgeBuilder.cpp | match: exact
  ;; Initial table slot: 1087
  (func $fn_10900 (type 2) (param i32 i32)
    (local i32 i32 i32 v128 v128 v128)
    i32.const 0
    local.get 0
    i32.load offset=540
    local.tee 2
    i32.sub
    i32.const 3
    i32.and
    local.tee 3
    i32.const 40
    i32.or
    local.get 0
    i32.load offset=544
    local.get 2
    i32.sub
    i32.gt_u
    if  ;; label = @1
      local.get 0
      i32.const 536
      i32.add
      i32.const 40
      i32.const 4
      call $fn_232
      i32.const 0
      local.get 0
      i32.load offset=540
      local.tee 2
      i32.sub
      i32.const 3
      i32.and
      local.set 3
    end
    local.get 0
    local.get 2
    local.get 3
    i32.add
    local.tee 2
    i32.const 40
    i32.add
    i32.store offset=540
    block  ;; label = @1
      local.get 2
      local.get 1
      local.get 1
      i32.const 8
      i32.add
      call $fn_5861
      if  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.load offset=12
          br_if 0 (;@3;)
          local.get 2
          i32.load8_u offset=36
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=20
          local.tee 3
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=12
          local.get 3
          i32.const 2
          i32.shl
          i32.add
          i32.const 4
          i32.sub
          i32.load
          local.tee 1
          i32.load8_u offset=36
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=12
          br_if 0 (;@3;)
          local.get 2
          i32.load offset=8
          local.get 1
          i32.load offset=8
          i32.ne
          br_if 0 (;@3;)
          local.get 2
          i32.load8_u offset=39
          local.tee 4
          local.get 1
          i32.load8_u offset=39
          i32.eq
          if  ;; label = @4
            local.get 2
            i32.load offset=24
            local.set 3
            local.get 2
            i32.load offset=28
            local.tee 4
            local.get 1
            i32.load offset=24
            i32.eq
            if  ;; label = @5
              local.get 1
              local.get 3
              i32.store offset=20
              local.get 1
              local.get 3
              i32.store offset=24
              return
            end
            local.get 3
            local.get 1
            i32.load offset=28
            i32.sub
            local.tee 3
            local.get 3
            i32.const 31
            i32.shr_s
            local.tee 3
            i32.xor
            local.get 3
            i32.sub
            i32.const 255
            i32.gt_u
            br_if 1 (;@3;)
            local.get 1
            local.get 4
            i32.store offset=28
            return
          end
          local.get 0
          i32.load8_u offset=552
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          block  ;; label = @4
            local.get 2
            v128.load64_zero offset=24 align=4
            local.tee 5
            local.get 1
            v128.load64_zero offset=24 align=4
            local.tee 6
            i32x4.sub
            i32x4.abs
            v128.const i32x4 0x00000100 0x00000100 0x00000100 0x00000100
            i32x4.lt_u
            local.tee 7
            i32x4.extract_lane 0
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 7
              i64x2.extend_low_i32x4_s
              i32x4.extract_lane 2
              i32.const 1
              i32.and
              br_if 1 (;@4;)
              local.get 5
              i32x4.extract_lane 1
              local.tee 0
              local.get 6
              i32x4.extract_lane 1
              local.tee 2
              i32.lt_s
              if  ;; label = @6
                local.get 1
                local.get 0
                i32.store offset=20
                local.get 1
                local.get 0
                i32.store offset=24
                return
              end
              local.get 1
              local.get 4
              i32.store8 offset=39
              local.get 1
              local.get 0
              i32.store offset=28
              local.get 1
              local.get 2
              i32.store offset=20
              local.get 1
              local.get 2
              i32.store offset=24
              return
            end
            local.get 7
            i64x2.extend_low_i32x4_s
            i32x4.extract_lane 2
            i32.const 1
            i32.and
            i32.eqz
            br_if 1 (;@3;)
            local.get 5
            i32x4.extract_lane 0
            local.tee 0
            local.get 6
            i32x4.extract_lane 0
            local.tee 2
            i32.gt_s
            if  ;; label = @5
              local.get 1
              local.get 0
              i32.store offset=28
              return
            end
            local.get 1
            local.get 0
            i32.store offset=24
            local.get 1
            local.get 2
            i32.store offset=28
            local.get 1
            local.get 4
            i32.store8 offset=39
            local.get 1
            local.get 0
            i32.store offset=20
            return
          end
          local.get 0
          local.get 3
          i32.const 1
          i32.sub
          i32.store offset=20
          return
        end
        local.get 0
        i32.const 8
        i32.add
        call $fn_238
        local.get 0
        i32.load offset=20
        local.tee 1
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=12
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        i32.const 4
        i32.sub
        local.get 2
        i32.store
      end
      return
    end
    unreachable)
  ;; Function 10901
  ;; Initial table slot: 1072
  (func $fn_10901 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 37
    i32.sub
    local.tee 0
    local.get 0
    i32.load
    i32.load
    call_indirect (type 1)
    drop
    local.get 0)
  ;; Function 10902
  ;; Initial table slot: 1080
  (func $fn_10902 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 v128 i64)
    local.get 0
    i32.const 536
    i32.add
    local.tee 3
    i32.const 37
    i32.const 4
    call $fn_261
    local.set 2
    local.get 0
    i32.load offset=540
    local.set 6
    local.get 0
    local.get 2
    i32.const 32
    i32.add
    i32.store offset=540
    local.get 3
    i32.const 1072
    local.get 2
    local.get 6
    i32.sub
    call $fn_262
    local.get 2
    i32.const 0
    i32.store offset=28
    local.get 2
    i64.const 0
    i64.store offset=20 align=4
    local.get 2
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=4 align=4
    local.get 2
    i32.const 913924
    i32.store
    block  ;; label = @1
      local.get 1
      v128.load align=4
      v128.const i32x4 0x42800000 0x42800000 0x42800000 0x42800000
      f32x4.mul
      i32x4.trunc_sat_f32x4_s
      local.tee 10
      local.get 10
      local.get 10
      i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 4 5 6 7
      local.get 10
      i32x4.extract_lane 1
      local.get 10
      i32x4.extract_lane 3
      i32.gt_s
      local.tee 1
      select
      local.tee 10
      i32x4.extract_lane 3
      local.tee 4
      i32.const 32
      i32.add
      local.tee 7
      i32.const 6
      i32.shr_s
      local.tee 3
      local.get 10
      i32x4.extract_lane 1
      local.tee 5
      i32.const 32
      i32.add
      i32.const 6
      i32.shr_s
      local.tee 6
      i32.ne
      if  ;; label = @2
        i32.const -1
        i32.const 1
        local.get 1
        select
        local.set 8
        local.get 5
        local.get 4
        i32.sub
        local.set 1
        block (result i32)  ;; label = @3
          local.get 10
          i32x4.extract_lane 0
          local.get 10
          i32x4.extract_lane 2
          local.tee 9
          i32.sub
          local.tee 5
          i32.const 32768
          i32.add
          i32.const 65535
          i32.le_u
          if  ;; label = @4
            local.get 5
            i32.const 16
            i32.shl
            local.get 1
            i32.div_s
            br 1 (;@3;)
          end
          i64.const -2147483647
          i64.const 2147483647
          local.get 5
          i64.extend_i32_s
          i64.const 16
          i64.shl
          local.get 1
          i64.extend_i32_s
          i64.div_s
          local.tee 11
          local.get 11
          i64.const 2147483647
          i64.ge_s
          select
          local.tee 11
          local.get 11
          i64.const -2147483647
          i64.le_s
          select
          i32.wrap_i64
        end
        local.set 1
        local.get 2
        i32.const 0
        i32.store8 offset=30
        local.get 2
        local.get 3
        i32.store offset=20
        local.get 2
        local.get 1
        i32.store offset=16
        local.get 2
        local.get 8
        i32.store8 offset=29
        local.get 2
        local.get 6
        i32.const 1
        i32.sub
        local.tee 5
        i32.store offset=24
        local.get 2
        local.get 9
        local.get 1
        i64.extend_i32_s
        local.get 7
        i32.const -64
        i32.and
        local.get 4
        i32.sub
        i32.const 32
        i32.add
        i64.extend_i32_s
        i64.mul
        i64.const 16
        i64.shr_u
        i32.wrap_i64
        i32.add
        i32.const 10
        i32.shl
        local.tee 4
        i32.store offset=12
        block  ;; label = @3
          local.get 1
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=20
          local.tee 7
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=12
          local.get 7
          i32.const 2
          i32.shl
          i32.add
          i32.const 4
          i32.sub
          i32.load
          local.tee 1
          i32.load8_u offset=28
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=16
          br_if 0 (;@3;)
          local.get 4
          local.get 1
          i32.load offset=12
          i32.ne
          br_if 0 (;@3;)
          local.get 1
          i32.load8_u offset=29
          local.get 8
          i32.const 255
          i32.and
          i32.eq
          if  ;; label = @4
            local.get 1
            i32.load offset=20
            local.get 6
            i32.eq
            if  ;; label = @5
              local.get 1
              local.get 3
              i32.store offset=20
              return
            end
            local.get 3
            local.get 1
            i32.load offset=24
            i32.const 1
            i32.add
            i32.ne
            br_if 1 (;@3;)
            local.get 1
            local.get 5
            i32.store offset=24
            return
          end
          local.get 0
          i32.load8_u offset=552
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=24
          local.set 4
          block  ;; label = @4
            local.get 1
            i32.load offset=20
            local.tee 9
            local.get 3
            i32.eq
            if  ;; label = @5
              local.get 4
              local.get 5
              i32.eq
              br_if 1 (;@4;)
              local.get 4
              local.get 6
              i32.ge_s
              if  ;; label = @6
                local.get 1
                local.get 6
                i32.store offset=20
                return
              end
              local.get 1
              local.get 8
              i32.store8 offset=29
              local.get 1
              local.get 5
              i32.store offset=24
              local.get 1
              local.get 4
              i32.const 1
              i32.add
              i32.store offset=20
              return
            end
            local.get 4
            local.get 5
            i32.ne
            br_if 1 (;@3;)
            local.get 3
            local.get 9
            i32.gt_s
            if  ;; label = @5
              local.get 1
              local.get 3
              i32.const 1
              i32.sub
              i32.store offset=24
              return
            end
            local.get 1
            local.get 8
            i32.store8 offset=29
            local.get 1
            local.get 3
            i32.store offset=20
            local.get 1
            local.get 9
            i32.const 1
            i32.sub
            i32.store offset=24
            return
          end
          local.get 0
          local.get 7
          i32.const 1
          i32.sub
          i32.store offset=20
          return
        end
        local.get 0
        i32.const 8
        i32.add
        call $fn_238
        local.get 0
        i32.load offset=20
        local.tee 1
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=12
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        i32.const 4
        i32.sub
        local.get 2
        i32.store
      end
      return
    end
    unreachable)
  ;; Function 10903
  ;; Public source: std::__2::__function::__func<SkBlitter::blitRegion(SkRegion const&)::$_0, std::__2::allocator<SkBlitter::blitRegion(SkRegion const&)::$_0>, void (SkIRect const&)>::operator()(SkIRect const&) | src/core/SkBlitter.cpp | match: likely
  ;; Initial table slot: 1058
  (func $fn_10903 (type 2) (param i32 i32)
    (local i32 i32)
    local.get 0
    i32.load offset=4
    local.tee 0
    local.get 1
    i32.load
    local.tee 2
    local.get 1
    i32.load offset=4
    local.tee 3
    local.get 1
    i32.load offset=8
    local.get 2
    i32.sub
    local.get 1
    i32.load offset=12
    local.get 3
    i32.sub
    local.get 0
    i32.load
    i32.load offset=20
    call_indirect (type 9))
  ;; Function 10904
  ;; Initial table slot: 1055
  (func $fn_10904 (type 2) (param i32 i32)
    local.get 1
    local.get 0
    i32.load offset=4
    i32.store offset=4
    local.get 1
    i32.const 913808
    i32.store)
  ;; Function 10905
  ;; Initial table slot: 1054
  (func $fn_10905 (type 1) (param i32) (result i32)
    (local i32)
    i32.const 8
    call $allocate_or_abort_207
    local.tee 1
    local.get 0
    i32.load offset=4
    i32.store offset=4
    local.get 1
    i32.const 913808
    i32.store
    local.get 1)
  ;; Function 10906
  ;; Public source: SkRasterBlitter::~SkRasterBlitter() | src/core/SkBlitter.cpp (shared by several files) | match: exact
  ;; Initial table slot: 995
  (func $fn_10906 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 913748
    i32.store
    local.get 0
    i32.const 20
    i32.add
    call $fn_211
    drop
    local.get 0
    i32.const 913508
    i32.store
    local.get 0
    i32.load offset=4
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=4
    local.get 1
    if  ;; label = @1
      local.get 1
      call $free_if_nonzero_208
    end
    local.get 0)
  ;; Function 10907
  ;; Initial table slot: 941
  (func $fn_10907 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 45
    i32.sub
    local.tee 0
    local.get 0
    i32.load
    i32.load
    call_indirect (type 1)
    drop
    local.get 0)
  ;; Function 10908
  ;; Public source: decltype(fp(nullptr)) SkArenaAlloc::make<SkNullBlitter* SkArenaAlloc::make<SkNullBlitter>()::'lambda'(void*)>(SkNullBlitter&&)::'lambda'(char*)::__invoke(char*) | src/core/SkBlitter.cpp | match: exact
  ;; Initial table slot: 1021
  (func $fn_10908 (type 1) (param i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.const 17
    i32.sub
    local.tee 1
    i32.const 913508
    i32.store
    local.get 0
    i32.const 13
    i32.sub
    local.tee 2
    i32.load
    local.set 0
    local.get 2
    i32.const 0
    i32.store
    local.get 0
    if  ;; label = @1
      local.get 0
      call $free_if_nonzero_208
    end
    local.get 1)
  ;; Function 10909
  ;; Public source: SkRgnClipBlitter::blitMask(SkMask const&, SkIRect const&) | src/core/SkBlitter.cpp | match: exact
  ;; Initial table slot: 1048
  (func $fn_10909 (type 4) (param i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 3
    global.set 0
    local.get 3
    local.get 0
    i32.load offset=16
    local.get 2
    call $fn_921
    local.tee 2
    i32.load8_u offset=60
    i32.eqz
    if  ;; label = @1
      local.get 2
      i32.const 44
      i32.add
      local.set 4
      local.get 0
      i32.load offset=12
      local.set 0
      loop  ;; label = @2
        local.get 0
        local.get 1
        local.get 4
        local.get 0
        i32.load
        i32.load offset=28
        call_indirect (type 4)
        local.get 2
        call $fn_920
        local.get 2
        i32.load8_u offset=60
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 3
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 10910
  ;; Public source: SkRgnClipBlitter::blitAntiRect(int, int, int, int, unsigned char, unsigned char) | src/core/SkBlitter.cpp | match: exact
  ;; Initial table slot: 1047
  (func $fn_10910 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 7
    global.set 0
    local.get 7
    local.get 1
    i32.store offset=64
    local.get 7
    local.get 2
    i32.store offset=68
    local.get 7
    i64.const -2147483647
    i64.const 2147483647
    local.get 4
    i64.extend_i32_s
    local.get 2
    i64.extend_i32_s
    i64.add
    local.tee 13
    local.get 13
    i64.const 2147483647
    i64.ge_s
    select
    local.tee 13
    local.get 13
    i64.const -2147483647
    i64.le_s
    select
    i64.store32 offset=76
    local.get 7
    i64.const -2147483647
    i64.const 2147483647
    local.get 3
    i32.const 2
    i32.add
    local.tee 3
    i64.extend_i32_s
    local.get 1
    i64.extend_i32_s
    i64.add
    local.tee 13
    local.get 13
    i64.const 2147483647
    i64.ge_s
    select
    local.tee 13
    local.get 13
    i64.const -2147483647
    i64.le_s
    select
    i64.store32 offset=72
    local.get 7
    local.get 0
    i32.load offset=16
    local.get 7
    i32.const -64
    i32.sub
    call $fn_921
    local.tee 2
    i32.load8_u offset=60
    i32.eqz
    if  ;; label = @1
      local.get 1
      local.get 3
      i32.add
      local.set 12
      loop  ;; label = @2
        i32.const -1
        local.get 6
        local.get 2
        i32.load offset=52
        local.tee 8
        local.get 12
        i32.ne
        select
        local.set 11
        block  ;; label = @3
          block  ;; label = @4
            i32.const -1
            local.get 5
            local.get 2
            i32.load offset=44
            local.tee 3
            local.get 1
            i32.ne
            select
            i32.const 255
            i32.and
            local.tee 10
            i32.const 255
            i32.ne
            br_if 0 (;@4;)
            local.get 11
            i32.const 255
            i32.and
            i32.const 255
            i32.ne
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=12
            local.tee 4
            local.get 3
            local.get 2
            i32.load offset=48
            local.tee 9
            local.get 8
            local.get 3
            i32.sub
            local.get 2
            i32.load offset=56
            local.get 9
            i32.sub
            local.get 4
            i32.load
            i32.load offset=20
            call_indirect (type 9)
            br 1 (;@3;)
          end
          local.get 2
          i32.load offset=48
          local.set 4
          local.get 0
          i32.load offset=12
          local.set 9
          local.get 8
          local.get 3
          i32.sub
          local.tee 8
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 2
            i32.load offset=56
            local.get 4
            i32.sub
            local.set 8
            local.get 9
            i32.load
            i32.load offset=16
            local.set 10
            local.get 1
            local.get 3
            i32.eq
            if  ;; label = @5
              local.get 9
              local.get 1
              local.get 4
              local.get 8
              local.get 5
              local.get 10
              call_indirect (type 9)
              br 2 (;@3;)
            end
            local.get 9
            local.get 3
            local.get 4
            local.get 8
            local.get 11
            i32.const 255
            i32.and
            local.get 10
            call_indirect (type 9)
            br 1 (;@3;)
          end
          local.get 9
          local.get 3
          local.get 4
          local.get 8
          i32.const 2
          i32.sub
          local.get 2
          i32.load offset=56
          local.get 4
          i32.sub
          local.get 10
          local.get 11
          i32.const 255
          i32.and
          local.get 9
          i32.load
          i32.load offset=24
          call_indirect (type 13)
        end
        local.get 2
        call $fn_920
        local.get 2
        i32.load8_u offset=60
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 7
    i32.const 80
    i32.add
    global.set 0)
  ;; Function 10911
  ;; Public source: SkRgnClipBlitter::blitRect(int, int, int, int) | src/core/SkBlitter.cpp | match: exact
  ;; Initial table slot: 1046
  (func $fn_10911 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i64)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    local.get 2
    i32.store offset=68
    local.get 5
    i64.const -2147483647
    i64.const 2147483647
    local.get 4
    i64.extend_i32_s
    local.get 2
    i64.extend_i32_s
    i64.add
    local.tee 6
    local.get 6
    i64.const 2147483647
    i64.ge_s
    select
    local.tee 6
    local.get 6
    i64.const -2147483647
    i64.le_s
    select
    i64.store32 offset=76
    local.get 5
    local.get 1
    i32.store offset=64
    local.get 5
    i64.const -2147483647
    i64.const 2147483647
    local.get 3
    i64.extend_i32_s
    local.get 1
    i64.extend_i32_s
    i64.add
    local.tee 6
    local.get 6
    i64.const 2147483647
    i64.ge_s
    select
    local.tee 6
    local.get 6
    i64.const -2147483647
    i64.le_s
    select
    i64.store32 offset=72
    local.get 5
    local.get 0
    i32.load offset=16
    local.get 5
    i32.const -64
    i32.sub
    call $fn_921
    local.tee 1
    i32.load8_u offset=60
    i32.eqz
    if  ;; label = @1
      loop  ;; label = @2
        local.get 0
        i32.load offset=12
        local.tee 2
        local.get 1
        i32.load offset=44
        local.tee 3
        local.get 1
        i32.load offset=48
        local.tee 4
        local.get 1
        i32.load offset=52
        local.get 3
        i32.sub
        local.get 1
        i32.load offset=56
        local.get 4
        i32.sub
        local.get 2
        i32.load
        i32.load offset=20
        call_indirect (type 9)
        local.get 1
        call $fn_920
        local.get 1
        i32.load8_u offset=60
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 5
    i32.const 80
    i32.add
    global.set 0)
  ;; Function 10912
  ;; Public source: SkRgnClipBlitter::blitV(int, int, int, unsigned char) | src/core/SkBlitter.cpp | match: exact
  ;; Initial table slot: 1045
  (func $fn_10912 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i64)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    local.get 1
    i32.store offset=64
    local.get 5
    i32.const 2147483646
    local.get 1
    local.get 1
    i32.const 2147483646
    i32.ge_s
    select
    i32.const 1
    i32.add
    i32.store offset=72
    local.get 5
    local.get 2
    i32.store offset=68
    local.get 5
    i64.const -2147483647
    i64.const 2147483647
    local.get 3
    i64.extend_i32_s
    local.get 2
    i64.extend_i32_s
    i64.add
    local.tee 7
    local.get 7
    i64.const 2147483647
    i64.ge_s
    select
    local.tee 7
    local.get 7
    i64.const -2147483647
    i64.le_s
    select
    i64.store32 offset=76
    local.get 5
    local.get 0
    i32.load offset=16
    local.get 5
    i32.const -64
    i32.sub
    call $fn_921
    local.tee 2
    i32.load8_u offset=60
    i32.eqz
    if  ;; label = @1
      loop  ;; label = @2
        local.get 0
        i32.load offset=12
        local.tee 3
        local.get 1
        local.get 2
        i32.load offset=48
        local.tee 6
        local.get 2
        i32.load offset=56
        local.get 6
        i32.sub
        local.get 4
        local.get 3
        i32.load
        i32.load offset=16
        call_indirect (type 9)
        local.get 2
        call $fn_920
        local.get 2
        i32.load8_u offset=60
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 5
    i32.const 80
    i32.add
    global.set 0)
  ;; Function 10913
  ;; Public source: SkRgnClipBlitter::blitAntiH(int, int, unsigned char const*, short const*) | src/core/SkBlitter.cpp | match: close
  ;; Initial table slot: 1044
  (func $fn_10913 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 10
    global.set 0
    block  ;; label = @1
      local.get 2
      local.get 0
      i32.load offset=16
      local.tee 12
      i32.load offset=4
      i32.lt_s
      br_if 0 (;@1;)
      local.get 2
      local.get 12
      i32.load offset=12
      i32.ge_s
      br_if 0 (;@1;)
      local.get 1
      local.get 12
      i32.load offset=8
      local.tee 13
      i32.ge_s
      br_if 0 (;@1;)
      local.get 4
      local.set 5
      loop  ;; label = @2
        local.get 6
        local.get 5
        i32.load16_s
        local.tee 7
        i32.add
        local.set 6
        local.get 5
        local.get 7
        i32.const 1
        i32.shl
        i32.add
        local.set 5
        local.get 7
        br_if 0 (;@2;)
      end
      local.get 6
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 12
        i32.load
        local.tee 7
        local.get 1
        i32.le_s
        if  ;; label = @3
          local.get 1
          local.set 7
          br 1 (;@2;)
        end
        local.get 7
        i64.extend_i32_s
        local.get 1
        i64.extend_i32_s
        i64.sub
        local.tee 17
        local.get 6
        i64.extend_i32_u
        i64.ge_s
        br_if 1 (;@1;)
        block  ;; label = @3
          local.get 17
          i32.wrap_i64
          local.tee 9
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          local.get 4
          local.set 1
          local.get 9
          local.set 8
          local.get 3
          local.set 11
          loop  ;; label = @4
            local.get 1
            i32.load16_s
            local.tee 5
            local.get 8
            i32.gt_s
            if  ;; label = @5
              local.get 8
              local.get 11
              i32.add
              local.get 11
              i32.load8_u
              i32.store8
              local.get 1
              local.get 8
              i32.store16
              local.get 1
              local.get 8
              i32.const 1
              i32.shl
              i32.add
              local.get 5
              local.get 8
              i32.sub
              i32.store16
              local.get 12
              i32.load offset=8
              local.set 13
              local.get 12
              i32.load
              local.set 7
              br 2 (;@3;)
            end
            local.get 5
            local.get 11
            i32.add
            local.set 11
            local.get 1
            local.get 5
            i32.const 1
            i32.shl
            i32.add
            local.set 1
            local.get 8
            local.get 5
            i32.sub
            local.tee 8
            i32.const 0
            i32.gt_s
            br_if 0 (;@4;)
          end
        end
        local.get 6
        local.get 9
        i32.sub
        local.set 6
        local.get 3
        local.get 9
        i32.add
        local.set 3
        local.get 4
        local.get 9
        i32.const 1
        i32.shl
        i32.add
        local.set 4
      end
      local.get 6
      local.get 13
      local.get 7
      i32.sub
      local.tee 1
      local.get 1
      local.get 6
      i32.gt_s
      select
      local.tee 1
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 10
      i32.const 16
      i32.add
      local.get 0
      i32.load offset=16
      local.get 2
      local.get 7
      local.get 1
      local.get 7
      i32.add
      call $fn_5439
      local.tee 15
      local.get 10
      i32.const 12
      i32.add
      local.get 10
      i32.const 8
      i32.add
      call $fn_2552
      i32.eqz
      br_if 0 (;@1;)
      local.get 7
      local.set 9
      loop  ;; label = @2
        local.get 10
        i32.load offset=12
        local.set 1
        block  ;; label = @3
          local.get 7
          local.get 9
          i32.ne
          br_if 0 (;@3;)
          local.get 1
          local.get 7
          i32.le_s
          if  ;; label = @4
            local.get 7
            local.set 9
            br 1 (;@3;)
          end
          local.get 4
          local.set 6
          local.get 1
          local.get 7
          i32.sub
          local.tee 9
          local.set 8
          local.get 3
          local.set 5
          loop  ;; label = @4
            block  ;; label = @5
              local.get 6
              i32.load16_s
              local.tee 7
              local.get 8
              i32.gt_s
              if  ;; label = @6
                local.get 5
                local.get 8
                i32.add
                local.get 5
                i32.load8_u
                i32.store8
                local.get 6
                local.get 8
                i32.store16
                local.get 6
                local.get 8
                i32.const 1
                i32.shl
                i32.add
                local.get 7
                local.get 8
                i32.sub
                i32.store16
                local.get 10
                i32.load offset=12
                local.set 1
                br 1 (;@5;)
              end
              local.get 5
              local.get 7
              i32.add
              local.set 5
              local.get 6
              local.get 7
              i32.const 1
              i32.shl
              i32.add
              local.set 6
              local.get 8
              local.get 7
              i32.sub
              local.tee 8
              i32.const 0
              i32.gt_s
              br_if 1 (;@4;)
            end
          end
          local.get 3
          local.get 9
          i32.add
          local.set 3
          local.get 4
          local.get 9
          i32.const 1
          i32.shl
          i32.add
          local.set 4
          local.get 1
          local.tee 9
          local.set 7
        end
        local.get 4
        local.get 7
        local.get 9
        i32.sub
        local.tee 8
        i32.const 1
        i32.shl
        i32.add
        local.tee 5
        local.get 1
        local.get 7
        i32.sub
        local.tee 12
        i32.const 1
        i32.shl
        i32.add
        local.set 13
        local.get 10
        i32.load offset=8
        local.get 1
        i32.sub
        local.set 1
        local.get 3
        local.get 8
        i32.add
        local.tee 16
        local.set 11
        block  ;; label = @3
          local.get 12
          local.tee 6
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          loop  ;; label = @4
            local.get 5
            i32.load16_s
            local.tee 14
            local.get 6
            i32.gt_s
            if  ;; label = @5
              local.get 6
              local.get 11
              i32.add
              local.get 11
              i32.load8_u
              i32.store8
              local.get 5
              local.get 6
              i32.store16
              local.get 5
              local.get 6
              i32.const 1
              i32.shl
              i32.add
              local.get 14
              local.get 6
              i32.sub
              i32.store16
              br 2 (;@3;)
            end
            local.get 11
            local.get 14
            i32.add
            local.set 11
            local.get 5
            local.get 14
            i32.const 1
            i32.shl
            i32.add
            local.set 5
            local.get 6
            local.get 14
            i32.sub
            local.tee 6
            i32.const 0
            i32.gt_s
            br_if 0 (;@4;)
          end
        end
        local.get 12
        local.get 16
        i32.add
        local.set 6
        block  ;; label = @3
          local.get 13
          i32.load16_s
          local.tee 5
          local.get 1
          i32.le_s
          if  ;; label = @4
            loop  ;; label = @5
              local.get 1
              local.get 5
              i32.sub
              local.tee 1
              i32.const 0
              i32.le_s
              br_if 2 (;@3;)
              local.get 5
              local.get 6
              i32.add
              local.set 6
              local.get 1
              local.get 13
              local.get 5
              i32.const 1
              i32.shl
              i32.add
              local.tee 13
              i32.load16_s
              local.tee 5
              i32.ge_s
              br_if 0 (;@5;)
            end
          end
          local.get 1
          local.get 6
          i32.add
          local.get 6
          i32.load8_u
          i32.store8
          local.get 13
          local.get 1
          i32.store16
          local.get 13
          local.get 1
          i32.const 1
          i32.shl
          i32.add
          local.get 5
          local.get 1
          i32.sub
          i32.store16
        end
        local.get 7
        local.get 10
        i32.load offset=12
        local.tee 1
        i32.lt_s
        if  ;; label = @3
          local.get 1
          local.get 7
          i32.sub
          local.tee 5
          i32.const 32768
          i32.ge_s
          if  ;; label = @4
            loop  ;; label = @5
              local.get 3
              local.get 8
              i32.add
              i32.const 0
              i32.store8
              local.get 4
              local.get 8
              i32.const 1
              i32.shl
              i32.add
              i32.const 32767
              i32.store16
              local.get 8
              i32.const 32767
              i32.add
              local.set 8
              local.get 5
              i32.const 65534
              i32.gt_u
              local.get 5
              i32.const 32767
              i32.sub
              local.set 5
              br_if 0 (;@5;)
            end
          end
          local.get 3
          local.get 8
          i32.add
          i32.const 0
          i32.store8
          local.get 4
          local.get 8
          i32.const 1
          i32.shl
          i32.add
          local.get 5
          i32.store16
        end
        local.get 10
        i32.load offset=8
        local.set 7
        local.get 15
        local.get 10
        i32.const 12
        i32.add
        local.get 10
        i32.const 8
        i32.add
        call $fn_2552
        br_if 0 (;@2;)
      end
      local.get 7
      local.get 9
      i32.le_s
      br_if 0 (;@1;)
      local.get 4
      local.get 7
      local.get 9
      i32.sub
      i32.const 1
      i32.shl
      i32.add
      i32.const 0
      i32.store16
      local.get 0
      i32.load offset=12
      local.tee 0
      local.get 9
      local.get 2
      local.get 3
      local.get 4
      local.get 0
      i32.load
      i32.load offset=12
      call_indirect (type 9)
    end
    local.get 10
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 10914
  ;; Public source: SkRgnClipBlitter::blitH(int, int, int) | src/core/SkBlitter.cpp | match: exact
  ;; Initial table slot: 1043
  (func $fn_10914 (type 6) (param i32 i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    i32.const 16
    i32.add
    local.get 0
    i32.load offset=16
    local.get 2
    local.get 1
    local.get 1
    local.get 3
    i32.add
    call $fn_5439
    local.tee 1
    local.get 4
    i32.const 12
    i32.add
    local.get 4
    i32.const 8
    i32.add
    call $fn_2552
    if  ;; label = @1
      loop  ;; label = @2
        local.get 0
        i32.load offset=12
        local.tee 3
        local.get 4
        i32.load offset=12
        local.tee 5
        local.get 2
        local.get 4
        i32.load offset=8
        local.get 5
        i32.sub
        local.get 3
        i32.load
        i32.load offset=8
        call_indirect (type 6)
        local.get 1
        local.get 4
        i32.const 12
        i32.add
        local.get 4
        i32.const 8
        i32.add
        call $fn_2552
        br_if 0 (;@2;)
      end
    end
    local.get 4
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 10915
  ;; Public source: SkRectClipBlitter::blitMask(SkMask const&, SkIRect const&) | src/core/SkBlitter.cpp | match: exact
  ;; Initial table slot: 1039
  (func $fn_10915 (type 4) (param i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    local.get 2
    v128.load align=4
    v128.store align=8
    local.get 3
    local.get 3
    local.get 0
    i32.const 16
    i32.add
    call $fn_248
    if  ;; label = @1
      local.get 0
      i32.load offset=12
      local.tee 0
      local.get 1
      local.get 3
      local.get 0
      i32.load
      i32.load offset=28
      call_indirect (type 4)
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 10916
  ;; Public source: SkRectClipBlitter::blitAntiRect(int, int, int, int, unsigned char, unsigned char) | src/core/SkBlitter.cpp | match: exact
  ;; Initial table slot: 1038
  (func $fn_10916 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 7
    global.set 0
    local.get 7
    local.get 1
    i32.store
    local.get 7
    local.get 2
    i32.store offset=4
    local.get 7
    local.get 2
    local.get 4
    i32.add
    i32.store offset=12
    local.get 7
    local.get 1
    local.get 3
    i32.add
    i32.const 2
    i32.add
    local.tee 2
    i32.store offset=8
    block  ;; label = @1
      local.get 7
      local.get 7
      local.get 0
      i32.const 16
      i32.add
      call $fn_248
      i32.eqz
      br_if 0 (;@1;)
      i32.const -1
      local.get 6
      local.get 7
      i32.load offset=8
      local.tee 4
      local.get 2
      i32.ne
      select
      local.tee 6
      i32.const -1
      local.get 5
      local.get 7
      i32.load
      local.tee 2
      local.get 1
      i32.ne
      select
      local.tee 8
      i32.and
      i32.const 255
      i32.and
      i32.const 255
      i32.eq
      if  ;; label = @2
        local.get 0
        i32.load offset=12
        local.tee 0
        local.get 2
        local.get 7
        i32.load offset=4
        local.tee 1
        local.get 4
        local.get 2
        i32.sub
        local.get 7
        i32.load offset=12
        local.get 1
        i32.sub
        local.get 0
        i32.load
        i32.load offset=20
        call_indirect (type 9)
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=12
      local.set 0
      local.get 7
      i32.load offset=4
      local.set 3
      local.get 4
      local.get 2
      i32.sub
      local.tee 4
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 7
        i32.load offset=12
        local.get 3
        i32.sub
        local.set 4
        local.get 0
        i32.load
        i32.load offset=16
        local.set 8
        local.get 1
        local.get 2
        i32.eq
        if  ;; label = @3
          local.get 0
          local.get 1
          local.get 3
          local.get 4
          local.get 5
          local.get 8
          call_indirect (type 9)
          br 2 (;@1;)
        end
        local.get 0
        local.get 2
        local.get 3
        local.get 4
        local.get 6
        i32.const 255
        i32.and
        local.get 8
        call_indirect (type 9)
        br 1 (;@1;)
      end
      local.get 0
      local.get 2
      local.get 3
      local.get 4
      i32.const 2
      i32.sub
      local.get 7
      i32.load offset=12
      local.get 3
      i32.sub
      local.get 8
      i32.const 255
      i32.and
      local.get 6
      i32.const 255
      i32.and
      local.get 0
      i32.load
      i32.load offset=24
      call_indirect (type 13)
    end
    local.get 7
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 10917
  ;; Public source: SkRectClipBlitter::blitRect(int, int, int, int) | src/core/SkBlitter.cpp | match: exact
  ;; Initial table slot: 1037
  (func $fn_10917 (type 9) (param i32 i32 i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    local.get 2
    i32.store offset=4
    local.get 5
    local.get 2
    local.get 4
    i32.add
    i32.store offset=12
    local.get 5
    local.get 1
    i32.store
    local.get 5
    local.get 1
    local.get 3
    i32.add
    i32.store offset=8
    local.get 5
    local.get 5
    local.get 0
    i32.const 16
    i32.add
    call $fn_248
    if  ;; label = @1
      local.get 0
      i32.load offset=12
      local.tee 0
      local.get 5
      i32.load
      local.tee 1
      local.get 5
      i32.load offset=4
      local.tee 2
      local.get 5
      i32.load offset=8
      local.get 1
      i32.sub
      local.get 5
      i32.load offset=12
      local.get 2
      i32.sub
      local.get 0
      i32.load
      i32.load offset=20
      call_indirect (type 9)
    end
    local.get 5
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 10918
  ;; Public source: SkRectClipBlitter::blitV(int, int, int, unsigned char) | src/core/SkBlitter.cpp | match: exact
  ;; Initial table slot: 1036
  (func $fn_10918 (type 9) (param i32 i32 i32 i32 i32)
    (local i32)
    block  ;; label = @1
      local.get 1
      local.get 0
      i32.load offset=16
      local.tee 5
      i32.sub
      local.get 0
      i32.load offset=24
      local.get 5
      i32.sub
      i32.ge_u
      br_if 0 (;@1;)
      local.get 2
      local.get 3
      i32.add
      local.tee 3
      local.get 0
      i32.load offset=28
      local.tee 5
      local.get 3
      local.get 5
      i32.lt_s
      select
      local.tee 3
      local.get 2
      local.get 0
      i32.load offset=20
      local.tee 5
      local.get 2
      local.get 5
      i32.gt_s
      select
      local.tee 2
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=12
      local.tee 0
      local.get 1
      local.get 2
      local.get 3
      local.get 2
      i32.sub
      local.get 4
      local.get 0
      i32.load
      i32.load offset=16
      call_indirect (type 9)
    end)
  ;; Function 10919
  ;; Public source: SkRectClipBlitter::blitAntiH(int, int, unsigned char const*, short const*) | src/core/SkBlitter.cpp | match: exact
  ;; Initial table slot: 1035
  (func $fn_10919 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    local.get 1
    i32.store offset=12
    local.get 5
    local.get 3
    i32.store offset=8
    local.get 5
    local.get 4
    i32.store offset=4
    i32.const 0
    local.set 1
    block  ;; label = @1
      local.get 2
      local.get 0
      i32.load offset=20
      i32.lt_s
      br_if 0 (;@1;)
      local.get 2
      local.get 0
      i32.load offset=28
      i32.ge_s
      br_if 0 (;@1;)
      local.get 5
      i32.load offset=12
      local.tee 3
      local.get 0
      i32.load offset=24
      local.tee 9
      i32.ge_s
      br_if 0 (;@1;)
      local.get 5
      i32.load offset=4
      local.tee 4
      local.set 10
      loop  ;; label = @2
        local.get 6
        local.get 10
        i32.load16_s
        local.tee 1
        i32.add
        local.set 6
        local.get 10
        local.get 1
        i32.const 1
        i32.shl
        i32.add
        local.set 10
        local.get 1
        br_if 0 (;@2;)
      end
      i32.const 0
      local.set 1
      local.get 6
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 0
        i32.load offset=16
        local.tee 7
        local.get 3
        i32.le_s
        if  ;; label = @3
          local.get 3
          local.set 7
          br 1 (;@2;)
        end
        local.get 7
        i64.extend_i32_s
        local.get 3
        i64.extend_i32_s
        i64.sub
        local.tee 12
        local.get 6
        i64.extend_i32_u
        i64.ge_s
        br_if 1 (;@1;)
        local.get 5
        i32.load offset=8
        local.set 10
        block  ;; label = @3
          local.get 12
          i32.wrap_i64
          local.tee 3
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          local.get 4
          local.set 8
          local.get 3
          local.set 1
          local.get 10
          local.set 9
          loop  ;; label = @4
            local.get 8
            i32.load16_s
            local.tee 11
            local.get 1
            i32.gt_s
            if  ;; label = @5
              local.get 1
              local.get 9
              i32.add
              local.get 9
              i32.load8_u
              i32.store8
              local.get 8
              local.get 1
              i32.store16
              local.get 8
              local.get 1
              i32.const 1
              i32.shl
              i32.add
              local.get 11
              local.get 1
              i32.sub
              i32.store16
              local.get 0
              i32.load offset=16
              local.set 7
              local.get 5
              i32.load offset=8
              local.set 10
              local.get 5
              i32.load offset=4
              local.set 4
              br 2 (;@3;)
            end
            local.get 9
            local.get 11
            i32.add
            local.set 9
            local.get 8
            local.get 11
            i32.const 1
            i32.shl
            i32.add
            local.set 8
            local.get 1
            local.get 11
            i32.sub
            local.tee 1
            i32.const 0
            i32.gt_s
            br_if 0 (;@4;)
          end
        end
        local.get 5
        local.get 4
        local.get 3
        i32.const 1
        i32.shl
        i32.add
        local.tee 4
        i32.store offset=4
        local.get 5
        local.get 3
        local.get 10
        i32.add
        i32.store offset=8
        local.get 5
        local.get 7
        i32.store offset=12
        local.get 6
        local.get 3
        i32.sub
        local.set 6
        local.get 0
        i32.load offset=24
        local.set 9
      end
      local.get 6
      local.get 9
      local.get 7
      i32.sub
      local.tee 3
      local.get 3
      local.get 6
      i32.gt_s
      select
      local.set 1
      local.get 3
      local.get 6
      i32.ge_s
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 3
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 5
        i32.load offset=8
        local.set 7
        local.get 4
        local.set 6
        local.get 3
        local.set 1
        loop  ;; label = @3
          local.get 6
          i32.load16_s
          local.tee 8
          local.get 1
          i32.gt_s
          if  ;; label = @4
            local.get 1
            local.get 7
            i32.add
            local.get 7
            i32.load8_u
            i32.store8
            local.get 6
            local.get 1
            i32.store16
            local.get 6
            local.get 1
            i32.const 1
            i32.shl
            i32.add
            local.get 8
            local.get 1
            i32.sub
            i32.store16
            local.get 5
            i32.load offset=4
            local.set 4
            br 2 (;@2;)
          end
          local.get 7
          local.get 8
          i32.add
          local.set 7
          local.get 6
          local.get 8
          i32.const 1
          i32.shl
          i32.add
          local.set 6
          local.get 1
          local.get 8
          i32.sub
          local.tee 1
          i32.const 0
          i32.gt_s
          br_if 0 (;@3;)
        end
      end
      local.get 4
      local.get 3
      i32.const 1
      i32.shl
      i32.add
      i32.const 0
      i32.store16
      local.get 3
      local.set 1
    end
    local.get 1
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 0
      i32.load offset=12
      local.tee 0
      local.get 5
      i32.load offset=12
      local.get 2
      local.get 5
      i32.load offset=8
      local.get 5
      i32.load offset=4
      local.get 0
      i32.load
      i32.load offset=12
      call_indirect (type 9)
    end
    local.get 5
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 10920
  ;; Public source: SkRectClipBlitter::blitH(int, int, int) | src/core/SkBlitter.cpp | match: exact
  ;; Initial table slot: 1034
  (func $fn_10920 (type 6) (param i32 i32 i32 i32)
    (local i32)
    block  ;; label = @1
      local.get 2
      local.get 0
      i32.load offset=20
      local.tee 4
      i32.sub
      local.get 0
      i32.load offset=28
      local.get 4
      i32.sub
      i32.ge_u
      br_if 0 (;@1;)
      local.get 1
      local.get 3
      i32.add
      local.tee 3
      local.get 0
      i32.load offset=24
      local.tee 4
      local.get 3
      local.get 4
      i32.lt_s
      select
      local.get 1
      local.get 0
      i32.load offset=16
      local.tee 3
      local.get 1
      local.get 3
      i32.gt_s
      select
      local.tee 1
      i32.sub
      local.tee 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=12
      local.tee 0
      local.get 1
      local.get 2
      local.get 3
      local.get 0
      i32.load
      i32.load offset=8
      call_indirect (type 6)
    end)
  ;; Function 10921
  ;; Public source: SkBlitter::blitAntiRect(int, int, int, int, unsigned char, unsigned char) | src/core/SkBlitter.cpp | match: exact
  ;; Initial table slot: 949
  (func $fn_10921 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    local.get 5
    if  ;; label = @1
      local.get 0
      local.get 1
      local.get 2
      local.get 4
      local.get 5
      local.get 0
      i32.load
      i32.load offset=16
      call_indirect (type 9)
    end
    local.get 1
    i32.const 1
    i32.add
    local.set 5
    local.get 3
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 0
      local.get 5
      local.get 2
      local.get 3
      local.get 4
      local.get 0
      i32.load
      i32.load offset=20
      call_indirect (type 9)
      local.get 3
      local.get 5
      i32.add
      local.set 5
    end
    local.get 6
    if  ;; label = @1
      local.get 0
      local.get 5
      local.get 2
      local.get 4
      local.get 6
      local.get 0
      i32.load
      i32.load offset=16
      call_indirect (type 9)
    end)
  ;; Function 10922
  ;; Public source: SkBlitter::blitRect(int, int, int, int) | src/core/SkBlitter.cpp | match: exact
  ;; Initial table slot: 1029
  (func $fn_10922 (type 9) (param i32 i32 i32 i32 i32)
    (local i32)
    block  ;; label = @1
      local.get 4
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 4
      i32.const 1
      i32.and
      if (result i32)  ;; label = @2
        local.get 0
        local.get 1
        local.get 2
        local.get 3
        local.get 0
        i32.load
        i32.load offset=8
        call_indirect (type 6)
        local.get 2
        i32.const 1
        i32.add
        local.set 2
        local.get 4
        i32.const 1
        i32.sub
      else
        local.get 4
      end
      local.set 5
      local.get 4
      i32.const 1
      i32.eq
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 0
        local.get 1
        local.get 2
        local.get 3
        local.get 0
        i32.load
        i32.load offset=8
        call_indirect (type 6)
        local.get 0
        local.get 1
        local.get 2
        i32.const 1
        i32.add
        local.get 3
        local.get 0
        i32.load
        i32.load offset=8
        call_indirect (type 6)
        local.get 2
        i32.const 2
        i32.add
        local.set 2
        local.get 5
        i32.const 3
        i32.sub
        local.get 5
        i32.const 2
        i32.sub
        local.set 5
        i32.const -2
        i32.lt_u
        br_if 0 (;@2;)
      end
    end)
  ;; Function 10923
  ;; Public source: SkARGB32_Shader_Blitter::blitV(int, int, int, unsigned char) | src/core/SkBlitter_ARGB32.cpp | match: close
  ;; Initial table slot: 1008
  (func $fn_10923 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 9
    global.set 0
    local.get 0
    i32.load offset=12
    local.get 0
    i32.load offset=16
    local.tee 10
    local.get 2
    i32.mul
    i32.add
    local.get 1
    i32.const 2
    i32.shl
    i32.add
    local.set 5
    block  ;; label = @1
      local.get 0
      i32.load8_u offset=60
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 4
        i32.const 255
        i32.ne
        if  ;; label = @3
          local.get 4
          i32.const 1
          i32.add
          local.set 6
          loop  ;; label = @4
            local.get 0
            i32.load offset=44
            local.tee 4
            local.get 1
            local.get 2
            local.get 9
            i32.const 12
            i32.add
            i32.const 1
            local.get 4
            i32.load
            i32.load offset=12
            call_indirect (type 9)
            local.get 5
            local.get 9
            i32.load offset=12
            local.tee 7
            i32.const 24
            i32.shr_u
            local.get 5
            i32.load
            local.tee 4
            i32.const 24
            i32.shr_u
            local.tee 8
            i32.sub
            local.get 6
            i32.mul
            i32.const 8
            i32.shr_u
            local.get 8
            i32.add
            i32.const 24
            i32.shl
            local.get 7
            i32.const 255
            i32.and
            local.get 4
            i32.const 255
            i32.and
            i32.sub
            local.get 6
            i32.mul
            i32.const 8
            i32.shr_u
            local.get 4
            i32.add
            i32.const 255
            i32.and
            i32.or
            local.get 7
            i32.const 8
            i32.shr_u
            i32.const 255
            i32.and
            local.get 4
            i32.const 8
            i32.shr_u
            i32.const 255
            i32.and
            i32.sub
            local.get 6
            i32.mul
            local.get 4
            i32.const 65280
            i32.and
            i32.add
            i32.const 65280
            i32.and
            i32.or
            local.get 7
            i32.const 16
            i32.shr_u
            i32.const 255
            i32.and
            local.get 4
            i32.const 16
            i32.shr_u
            local.tee 4
            i32.const 255
            i32.and
            i32.sub
            local.get 6
            i32.mul
            i32.const 8
            i32.shr_u
            local.get 4
            i32.add
            i32.const 16
            i32.shl
            i32.const 16711680
            i32.and
            i32.or
            i32.store
            local.get 5
            local.get 10
            i32.add
            local.set 5
            local.get 2
            i32.const 1
            i32.add
            local.set 2
            local.get 3
            i32.const 1
            i32.gt_s
            local.get 3
            i32.const 1
            i32.sub
            local.set 3
            br_if 0 (;@4;)
          end
          br 2 (;@1;)
        end
        loop  ;; label = @3
          local.get 0
          i32.load offset=44
          local.tee 4
          local.get 1
          local.get 2
          local.get 5
          i32.const 1
          local.get 4
          i32.load
          i32.load offset=12
          call_indirect (type 9)
          local.get 5
          local.get 10
          i32.add
          local.set 5
          local.get 2
          i32.const 1
          i32.add
          local.set 2
          local.get 3
          i32.const 1
          i32.gt_s
          local.get 3
          i32.const 1
          i32.sub
          local.set 3
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 0
      i32.const 52
      i32.const 56
      local.get 4
      i32.const 255
      i32.eq
      select
      i32.add
      i32.load
      local.set 7
      local.get 0
      i32.load offset=48
      local.set 6
      loop  ;; label = @2
        local.get 0
        i32.load offset=44
        local.tee 8
        local.get 1
        local.get 2
        local.get 6
        i32.const 1
        local.get 8
        i32.load
        i32.load offset=12
        call_indirect (type 9)
        local.get 5
        local.get 6
        i32.const 1
        local.get 4
        local.get 7
        call_indirect (type 6)
        local.get 5
        local.get 10
        i32.add
        local.set 5
        local.get 2
        i32.const 1
        i32.add
        local.set 2
        local.get 3
        i32.const 1
        i32.gt_s
        local.get 3
        i32.const 1
        i32.sub
        local.set 3
        br_if 0 (;@2;)
      end
    end
    local.get 9
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 10924
  ;; Initial table slot: 994
  (func $fn_10924 (type 6) (param i32 i32 i32 i32)
    (local i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 1
    i64.load8_u offset=15
    local.set 5
    local.get 2
    i64.load8_u offset=14
    local.set 6
    local.get 3
    i64.load8_u offset=14
    local.set 7
    local.get 1
    i64.load8_u offset=14
    local.set 8
    local.get 1
    i64.load8_u offset=12
    local.set 9
    local.get 2
    i64.load8_u offset=12
    local.set 10
    local.get 3
    i64.load8_u offset=12
    local.set 11
    local.get 1
    i64.load8_u offset=13
    local.set 12
    local.get 2
    i64.load8_u offset=13
    local.set 13
    local.get 3
    i64.load8_u offset=13
    local.set 14
    local.get 2
    i64.load8_u offset=8
    local.set 15
    local.get 3
    i64.load8_u offset=8
    local.set 16
    local.get 1
    i64.load8_u offset=8
    local.set 17
    local.get 2
    i32.load8_u offset=15
    local.set 20
    local.get 3
    i32.load8_u offset=15
    local.set 21
    local.get 1
    i32.load8_u offset=9
    local.set 22
    local.get 2
    i32.load8_u offset=9
    local.set 23
    local.get 3
    i32.load8_u offset=9
    local.set 24
    local.get 1
    i32.load8_u offset=11
    local.set 25
    local.get 1
    i32.load8_u offset=10
    local.set 26
    local.get 2
    i32.load8_u offset=11
    local.set 27
    local.get 3
    i32.load8_u offset=11
    local.set 28
    local.get 2
    i32.load8_u offset=10
    local.set 29
    local.get 3
    i32.load8_u offset=10
    local.set 30
    local.get 0
    local.get 1
    i64.load8_u
    local.get 2
    i64.load8_u offset=3
    local.get 3
    i64.load8_u offset=3
    i64.const 1
    i64.add
    i64.mul
    i64.const 8
    i64.shr_u
    local.tee 18
    i64.const 16843009
    i64.mul
    i64.const 4294967295
    i64.xor
    local.tee 4
    i64.const 255
    i64.and
    i64.const 1
    i64.add
    i64.mul
    i64.const 8
    i64.shr_u
    local.get 2
    i64.load8_u
    local.get 3
    i64.load8_u
    i64.const 1
    i64.add
    i64.mul
    i64.const 8
    i64.shr_u
    i64.add
    i64.const 255
    i64.and
    local.get 1
    i32.load8_u offset=1
    local.get 4
    i32.wrap_i64
    i32.const 65280
    i32.and
    i32.const 8
    i32.shr_u
    i32.const 1
    i32.add
    i32.mul
    local.get 2
    i32.load8_u offset=1
    local.get 3
    i32.load8_u offset=1
    i32.const 1
    i32.add
    i32.mul
    i32.const 65280
    i32.and
    i32.add
    i64.extend_i32_u
    i64.const 65280
    i64.and
    i64.or
    local.get 1
    i64.load8_u offset=2
    local.get 4
    i64.const 16
    i64.shr_u
    i64.const 255
    i64.and
    i64.const 1
    i64.add
    i64.mul
    i64.const 8
    i64.shr_u
    local.get 2
    i64.load8_u offset=2
    local.get 3
    i64.load8_u offset=2
    i64.const 1
    i64.add
    i64.mul
    i64.const 8
    i64.shr_u
    i64.add
    i64.const 16
    i64.shl
    i64.const 16711680
    i64.and
    i64.or
    local.get 1
    i64.load8_u offset=3
    local.get 4
    i64.const 24
    i64.shr_u
    i64.const 1
    i64.add
    i64.mul
    i64.const 8
    i64.shr_u
    local.get 18
    i64.add
    i64.const 24
    i64.shl
    i64.const 4278190080
    i64.and
    i64.or
    local.get 2
    i32.load8_u offset=7
    local.get 3
    i32.load8_u offset=7
    i32.const 1
    i32.add
    i32.mul
    i32.const 65280
    i32.and
    i32.const 8
    i32.shr_u
    local.tee 31
    i32.const 255
    i32.xor
    i32.const 1
    i32.add
    local.tee 19
    local.get 1
    i32.load8_u offset=7
    i32.mul
    i32.const 8
    i32.shr_u
    local.get 31
    i32.add
    i32.const 24
    i32.shl
    i64.extend_i32_u
    local.get 19
    local.get 1
    i32.load8_u offset=6
    i32.mul
    i32.const 8
    i32.shr_u
    i64.extend_i32_u
    local.get 2
    i64.load8_u offset=6
    local.get 3
    i64.load8_u offset=6
    i64.const 1
    i64.add
    i64.mul
    i64.const 8
    i64.shr_u
    i64.add
    i64.const 16
    i64.shl
    i64.const 16711680
    i64.and
    i64.or
    local.get 19
    local.get 1
    i32.load8_u offset=4
    i32.mul
    i32.const 8
    i32.shr_u
    i64.extend_i32_u
    local.get 2
    i64.load8_u offset=4
    local.get 3
    i64.load8_u offset=4
    i64.const 1
    i64.add
    i64.mul
    i64.const 8
    i64.shr_u
    i64.add
    i64.const 255
    i64.and
    local.get 19
    local.get 1
    i32.load8_u offset=5
    i32.mul
    i32.const 65280
    i32.and
    i64.extend_i32_u
    local.get 2
    i64.load8_u offset=5
    local.get 3
    i64.load8_u offset=5
    i64.const 1
    i64.add
    i64.mul
    i64.add
    i64.const 65280
    i64.and
    i64.or
    i64.or
    i64.const 32
    i64.shl
    i64.or
    i64.store
    local.get 0
    local.get 5
    i64.const 256
    local.get 20
    local.get 21
    i32.const 1
    i32.add
    i32.mul
    i32.const 65280
    i32.and
    i32.const 8
    i32.shr_u
    local.tee 0
    i64.extend_i32_u
    local.tee 4
    i64.sub
    i64.mul
    i32.wrap_i64
    i32.const 8
    i32.shr_u
    local.get 0
    i32.add
    i32.const 24
    i32.shl
    i64.extend_i32_u
    local.get 8
    local.get 27
    local.get 28
    i32.const 1
    i32.add
    i32.mul
    i32.const 65280
    i32.and
    i32.const 8
    i32.shr_u
    local.tee 1
    i64.extend_i32_u
    local.get 4
    i64.const 48
    i64.shl
    i64.or
    i64.const 71776119061217535
    i64.xor
    local.tee 4
    i64.const 48
    i64.shr_u
    i64.const 1
    i64.add
    i64.mul
    i64.const 8
    i64.shr_u
    local.get 6
    local.get 7
    i64.const 1
    i64.add
    i64.mul
    i64.const 8
    i64.shr_u
    i64.add
    i64.const 16
    i64.shl
    i64.const 16711680
    i64.and
    i64.or
    local.get 12
    local.get 0
    i32.const -1
    i32.xor
    i64.extend_i32_u
    i64.const 255
    i64.and
    i64.const 1
    i64.add
    local.tee 5
    i64.mul
    local.get 13
    local.get 14
    i64.const 1
    i64.add
    i64.mul
    i64.const 65280
    i64.and
    i64.add
    i64.const 65280
    i64.and
    local.get 5
    local.get 9
    i64.mul
    i64.const 8
    i64.shr_u
    local.get 10
    local.get 11
    i64.const 1
    i64.add
    i64.mul
    i64.const 8
    i64.shr_u
    i64.add
    i64.const 255
    i64.and
    i64.or
    i64.or
    i64.const 32
    i64.shl
    local.get 25
    local.get 1
    i32.const 255
    i32.xor
    i32.const 1
    i32.add
    local.tee 0
    i32.mul
    i32.const 8
    i32.shr_u
    local.get 1
    i32.add
    i64.extend_i32_u
    i64.const 255
    i64.and
    i64.const 24
    i64.shl
    local.get 0
    local.get 26
    i32.mul
    i32.const 8
    i32.shr_u
    local.get 29
    local.get 30
    i32.const 1
    i32.add
    i32.mul
    i32.const 8
    i32.shr_u
    i32.add
    i32.const 255
    i32.and
    i64.extend_i32_u
    i64.const 16
    i64.shl
    i64.or
    local.get 17
    local.get 4
    i64.const 1
    i64.add
    i64.mul
    i64.const 8
    i64.shr_u
    local.get 15
    local.get 16
    i64.const 1
    i64.add
    i64.mul
    i64.const 8
    i64.shr_u
    i64.add
    i64.const 255
    i64.and
    local.get 0
    local.get 22
    i32.mul
    local.get 23
    local.get 24
    i32.const 1
    i32.add
    i32.mul
    i32.const 65280
    i32.and
    i32.add
    i64.extend_i32_u
    i64.const 65280
    i64.and
    i64.or
    i64.or
    i64.or
    i64.store offset=8)
  ;; Function 10925
  ;; Public source: blend_row_A8_opaque(unsigned int*, void const*, unsigned int const*, int)::$_0::__invoke(skvx::Vec<16, unsigned char>, skvx::Vec<16, unsigned char>, skvx::Vec<16, unsigned char>) | src/core/SkBlitter_ARGB32.cpp | match: exact
  ;; Initial table slot: 993
  (func $fn_10925 (type 6) (param i32 i32 i32 i32)
    (local v128 v128 v128 v128)
    local.get 0
    local.get 2
    v128.load
    local.tee 4
    local.get 4
    i8x16.shuffle 5 15 0 0 0 0 0 0 0 0 0 0 0 0 0 0
    local.get 3
    v128.load
    local.tee 6
    local.get 4
    i8x16.shuffle 5 15 0 0 0 0 0 0 0 0 0 0 0 0 0 0
    local.tee 5
    i16x8.extmul_low_i8x16_u
    local.get 1
    v128.load
    local.tee 7
    local.get 4
    i8x16.shuffle 5 15 0 0 0 0 0 0 0 0 0 0 0 0 0 0
    local.get 5
    v128.not
    i16x8.extmul_low_i8x16_u
    i16x8.add
    v128.const i32x4 0x007f007f 0x007f007f 0x007f007f 0x007f007f
    i16x8.add
    local.tee 5
    i16x8.extract_lane_u 0
    i32.const 255
    i32.div_u
    i16x8.splat
    local.get 5
    i16x8.extract_lane_u 1
    i32.const 255
    i32.div_u
    i16x8.replace_lane 1
    i32.const 8
    i16x8.shl
    local.get 4
    local.get 4
    i8x16.shuffle 4 14 0 0 0 0 0 0 0 0 0 0 0 0 0 0
    local.get 6
    local.get 4
    i8x16.shuffle 4 14 0 0 0 0 0 0 0 0 0 0 0 0 0 0
    local.tee 5
    i16x8.extmul_low_i8x16_u
    local.get 7
    local.get 4
    i8x16.shuffle 4 14 0 0 0 0 0 0 0 0 0 0 0 0 0 0
    local.get 5
    v128.not
    i16x8.extmul_low_i8x16_u
    i16x8.add
    v128.const i32x4 0x007f007f 0x007f007f 0x007f007f 0x007f007f
    i16x8.add
    local.tee 5
    i16x8.extract_lane_u 0
    i32.const 255
    i32.div_u
    i16x8.splat
    local.get 5
    i16x8.extract_lane_u 1
    i32.const 255
    i32.div_u
    i16x8.replace_lane 1
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    v128.and
    v128.or
    i32x4.extend_low_i16x8_u
    i64x2.extend_low_i32x4_u
    local.tee 5
    i64x2.extract_lane 0
    i64.const 32
    i64.shl
    i64x2.splat
    local.get 5
    i64x2.extract_lane 1
    i64.const 48
    i64.shl
    i64x2.replace_lane 1
    local.get 4
    local.get 4
    i8x16.shuffle 7 13 0 0 0 0 0 0 0 0 0 0 0 0 0 0
    local.get 6
    local.get 4
    i8x16.shuffle 7 13 0 0 0 0 0 0 0 0 0 0 0 0 0 0
    local.tee 5
    i16x8.extmul_low_i8x16_u
    local.get 7
    local.get 4
    i8x16.shuffle 7 13 0 0 0 0 0 0 0 0 0 0 0 0 0 0
    local.get 5
    v128.not
    i16x8.extmul_low_i8x16_u
    i16x8.add
    v128.const i32x4 0x007f007f 0x007f007f 0x007f007f 0x007f007f
    i16x8.add
    local.tee 5
    i16x8.extract_lane_u 0
    i32.const 255
    i32.div_u
    i16x8.splat
    local.get 5
    i16x8.extract_lane_u 1
    i32.const 255
    i32.div_u
    i16x8.replace_lane 1
    i32.const 8
    i16x8.shl
    local.get 4
    local.get 4
    i8x16.shuffle 6 12 0 0 0 0 0 0 0 0 0 0 0 0 0 0
    local.get 6
    local.get 4
    i8x16.shuffle 6 12 0 0 0 0 0 0 0 0 0 0 0 0 0 0
    local.tee 5
    i16x8.extmul_low_i8x16_u
    local.get 7
    local.get 4
    i8x16.shuffle 6 12 0 0 0 0 0 0 0 0 0 0 0 0 0 0
    local.get 5
    v128.not
    i16x8.extmul_low_i8x16_u
    i16x8.add
    v128.const i32x4 0x007f007f 0x007f007f 0x007f007f 0x007f007f
    i16x8.add
    local.tee 5
    i16x8.extract_lane_u 0
    i32.const 255
    i32.div_u
    i16x8.splat
    local.get 5
    i16x8.extract_lane_u 1
    i32.const 255
    i32.div_u
    i16x8.replace_lane 1
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    v128.and
    v128.or
    i32x4.extend_low_i16x8_u
    i64x2.extend_low_i32x4_u
    local.tee 5
    i64x2.extract_lane 0
    i64.const 48
    i64.shl
    i64x2.splat
    local.get 5
    i64x2.extract_lane 1
    i64.const 32
    i64.shl
    i64x2.replace_lane 1
    v128.or
    local.get 4
    local.get 4
    i8x16.shuffle 3 11 0 0 0 0 0 0 0 0 0 0 0 0 0 0
    local.get 6
    local.get 4
    i8x16.shuffle 3 11 0 0 0 0 0 0 0 0 0 0 0 0 0 0
    local.tee 5
    i16x8.extmul_low_i8x16_u
    local.get 7
    local.get 4
    i8x16.shuffle 3 11 0 0 0 0 0 0 0 0 0 0 0 0 0 0
    local.get 5
    v128.not
    i16x8.extmul_low_i8x16_u
    i16x8.add
    v128.const i32x4 0x007f007f 0x007f007f 0x007f007f 0x007f007f
    i16x8.add
    local.tee 5
    i16x8.extract_lane_u 0
    i32.const 255
    i32.div_u
    i16x8.splat
    local.get 5
    i16x8.extract_lane_u 1
    i32.const 255
    i32.div_u
    i16x8.replace_lane 1
    i32.const 8
    i16x8.shl
    local.get 4
    local.get 4
    i8x16.shuffle 2 10 0 0 0 0 0 0 0 0 0 0 0 0 0 0
    local.get 6
    local.get 4
    i8x16.shuffle 2 10 0 0 0 0 0 0 0 0 0 0 0 0 0 0
    local.tee 5
    i16x8.extmul_low_i8x16_u
    local.get 7
    local.get 4
    i8x16.shuffle 2 10 0 0 0 0 0 0 0 0 0 0 0 0 0 0
    local.get 5
    v128.not
    i16x8.extmul_low_i8x16_u
    i16x8.add
    v128.const i32x4 0x007f007f 0x007f007f 0x007f007f 0x007f007f
    i16x8.add
    local.tee 5
    i16x8.extract_lane_u 0
    i32.const 255
    i32.div_u
    i16x8.splat
    local.get 5
    i16x8.extract_lane_u 1
    i32.const 255
    i32.div_u
    i16x8.replace_lane 1
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    v128.and
    v128.or
    i32x4.extend_low_i16x8_u
    i64x2.extend_low_i32x4_u
    i32.const 16
    i64x2.shl
    local.get 4
    local.get 4
    i8x16.shuffle 1 9 0 0 0 0 0 0 0 0 0 0 0 0 0 0
    local.get 6
    local.get 4
    i8x16.shuffle 1 9 0 0 0 0 0 0 0 0 0 0 0 0 0 0
    local.tee 5
    i16x8.extmul_low_i8x16_u
    local.get 7
    local.get 4
    i8x16.shuffle 1 9 0 0 0 0 0 0 0 0 0 0 0 0 0 0
    local.get 5
    v128.not
    i16x8.extmul_low_i8x16_u
    i16x8.add
    v128.const i32x4 0x007f007f 0x007f007f 0x007f007f 0x007f007f
    i16x8.add
    local.tee 5
    i16x8.extract_lane_u 0
    i32.const 255
    i32.div_u
    i16x8.splat
    local.get 5
    i16x8.extract_lane_u 1
    i32.const 255
    i32.div_u
    i16x8.replace_lane 1
    i32.const 8
    i16x8.shl
    local.get 4
    local.get 4
    i8x16.shuffle 0 8 0 0 0 0 0 0 0 0 0 0 0 0 0 0
    local.get 6
    local.get 4
    i8x16.shuffle 0 8 0 0 0 0 0 0 0 0 0 0 0 0 0 0
    local.tee 4
    i16x8.extmul_low_i8x16_u
    local.get 7
    local.get 4
    i8x16.shuffle 0 8 0 0 0 0 0 0 0 0 0 0 0 0 0 0
    local.get 4
    v128.not
    i16x8.extmul_low_i8x16_u
    i16x8.add
    v128.const i32x4 0x007f007f 0x007f007f 0x007f007f 0x007f007f
    i16x8.add
    local.tee 4
    i16x8.extract_lane_u 0
    i32.const 255
    i32.div_u
    i16x8.splat
    local.get 4
    i16x8.extract_lane_u 1
    i32.const 255
    i32.div_u
    i16x8.replace_lane 1
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    v128.and
    v128.or
    i32x4.extend_low_i16x8_u
    i64x2.extend_low_i32x4_u
    v128.or
    v128.or
    v128.store)
  ;; Function 10926
  ;; Public source: blend_row_lcd16(unsigned int*, void const*, unsigned int const*, int) | src/core/SkBlitter_ARGB32.cpp | match: exact
  ;; Initial table slot: 992
  (func $fn_10926 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    local.get 3
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      loop  ;; label = @2
        local.get 1
        local.get 6
        i32.const 1
        i32.shl
        i32.add
        i32.load16_u
        local.tee 5
        if  ;; label = @3
          local.get 0
          local.get 6
          i32.const 2
          i32.shl
          local.tee 4
          i32.add
          local.tee 7
          local.get 2
          local.get 4
          i32.add
          i32.load
          local.tee 4
          i32.const 255
          i32.and
          local.get 4
          i32.const 24
          i32.shr_u
          local.get 4
          i32.const 31
          i32.shr_u
          i32.add
          local.tee 9
          local.get 7
          i32.load
          local.tee 7
          i32.const 255
          i32.and
          local.tee 8
          i32.mul
          i32.const 8
          i32.shr_u
          i32.sub
          local.get 5
          i32.const 8
          i32.shr_u
          i32.const 248
          i32.and
          local.get 5
          i32.const 13
          i32.shr_u
          i32.or
          i32.mul
          i32.const 8
          i32.shr_u
          local.get 8
          i32.add
          local.get 4
          i32.const 8
          i32.shr_u
          i32.const 255
          i32.and
          local.get 7
          i32.const 8
          i32.shr_u
          i32.const 255
          i32.and
          local.tee 8
          local.get 9
          i32.mul
          i32.const 8
          i32.shr_u
          i32.sub
          local.get 5
          i32.const 6
          i32.shr_u
          i32.const 31
          i32.and
          local.tee 10
          i32.const 3
          i32.shl
          local.get 10
          i32.const 2
          i32.shr_u
          i32.or
          i32.mul
          local.get 8
          i32.const 8
          i32.shl
          i32.add
          i32.const 16776960
          i32.and
          i32.or
          local.get 4
          i32.const 16
          i32.shr_u
          i32.const 255
          i32.and
          local.get 7
          i32.const 16
          i32.shr_u
          local.tee 4
          i32.const 255
          i32.and
          local.get 9
          i32.mul
          i32.const 8
          i32.shr_u
          i32.sub
          local.get 5
          i32.const 31
          i32.and
          local.tee 5
          i32.const 3
          i32.shl
          local.get 5
          i32.const 2
          i32.shr_u
          i32.or
          i32.mul
          i32.const 8
          i32.shr_u
          local.get 4
          i32.add
          i32.const 16
          i32.shl
          i32.or
          i32.const -16777216
          i32.or
          i32.store
        end
        local.get 6
        i32.const 1
        i32.add
        local.tee 6
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 10927
  ;; Public source: blend_row_LCD16_opaque(unsigned int*, void const*, unsigned int const*, int) | src/core/SkBlitter_ARGB32.cpp | match: exact
  ;; Initial table slot: 991
  (func $fn_10927 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32)
    local.get 3
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      loop  ;; label = @2
        local.get 1
        local.get 6
        i32.const 1
        i32.shl
        i32.add
        i32.load16_u
        local.tee 4
        if  ;; label = @3
          local.get 0
          local.get 6
          i32.const 2
          i32.shl
          local.tee 7
          i32.add
          local.tee 8
          local.get 4
          i32.const 15
          i32.shr_u
          local.get 4
          i32.const 11
          i32.shr_u
          i32.add
          local.get 2
          local.get 7
          i32.add
          i32.load
          local.tee 7
          i32.const 255
          i32.and
          local.get 8
          i32.load
          local.tee 8
          i32.const 255
          i32.and
          local.tee 5
          i32.sub
          i32.mul
          i32.const 5
          i32.shr_u
          local.get 5
          i32.add
          local.get 4
          i32.const 6
          i32.shr_u
          i32.const 31
          i32.and
          local.tee 5
          i32.const 4
          i32.shr_u
          local.get 5
          i32.add
          local.get 7
          i32.const 8
          i32.shr_u
          i32.const 255
          i32.and
          local.get 8
          i32.const 8
          i32.shr_u
          i32.const 255
          i32.and
          local.tee 5
          i32.sub
          i32.mul
          i32.const 5
          i32.shr_u
          local.get 5
          i32.add
          i32.const 8
          i32.shl
          i32.or
          local.get 4
          i32.const 31
          i32.and
          local.tee 4
          i32.const 4
          i32.shr_u
          local.get 4
          i32.add
          local.get 7
          i32.const 16
          i32.shr_u
          i32.const 255
          i32.and
          local.get 8
          i32.const 16
          i32.shr_u
          local.tee 4
          i32.const 255
          i32.and
          i32.sub
          i32.mul
          i32.const 5
          i32.shr_u
          local.get 4
          i32.add
          i32.const 16
          i32.shl
          i32.or
          i32.const -16777216
          i32.or
          i32.store
        end
        local.get 6
        i32.const 1
        i32.add
        local.tee 6
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 10928
  ;; Initial table slot: 990
  (func $fn_10928 (type 6) (param i32 i32 i32 i32)
    local.get 0
    local.get 2
    local.get 1
    local.get 3
    i32.const 994
    call $fn_5872)
  ;; Function 10929
  ;; Initial table slot: 989
  (func $fn_10929 (type 6) (param i32 i32 i32 i32)
    local.get 0
    local.get 2
    local.get 1
    local.get 3
    i32.const 993
    call $fn_5872)
  ;; Function 10930
  ;; Public source: SkARGB32_Shader_Blitter::blitMask(SkMask const&, SkIRect const&) | src/core/SkBlitter_ARGB32.cpp | match: likely
  ;; Initial table slot: 1010
  (func $fn_10930 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=44
    local.tee 3
    local.get 3
    i32.load
    i32.load offset=8
    call_indirect (type 1)
    i32.const 1
    i32.and
    local.set 3
    block  ;; label = @1
      block (result i32)  ;; label = @2
        local.get 1
        i32.load8_u offset=24
        local.tee 4
        i32.const 1
        i32.eq
        local.tee 5
        if  ;; label = @3
          i32.const 989
          i32.const 990
          local.get 3
          select
          i32.const 990
          local.get 5
          select
          br 1 (;@2;)
        end
        local.get 4
        i32.const 4
        i32.eq
        local.tee 4
        i32.eqz
        br_if 1 (;@1;)
        i32.const 991
        i32.const 992
        local.get 3
        select
        i32.const 992
        local.get 4
        select
      end
      local.set 10
      local.get 0
      i32.load offset=12
      local.get 0
      i32.load offset=16
      local.tee 11
      local.get 2
      i32.load offset=4
      local.tee 3
      i32.mul
      i32.add
      local.get 2
      i32.load
      local.tee 4
      i32.const 2
      i32.shl
      i32.add
      local.set 5
      local.get 2
      i32.load offset=12
      local.get 3
      i32.sub
      local.set 6
      local.get 2
      i32.load offset=8
      local.get 4
      i32.sub
      local.set 8
      local.get 1
      local.get 4
      local.get 3
      call $fn_2674
      local.set 2
      local.get 0
      i32.load offset=48
      local.set 9
      local.get 1
      i32.load offset=20
      local.set 1
      loop  ;; label = @2
        local.get 0
        i32.load offset=44
        local.tee 7
        local.get 4
        local.get 3
        local.get 9
        local.get 8
        local.get 7
        i32.load
        i32.load offset=12
        call_indirect (type 9)
        local.get 5
        local.get 2
        local.get 9
        local.get 8
        local.get 10
        call_indirect (type 6)
        local.get 3
        i32.const 1
        i32.add
        local.set 3
        local.get 1
        local.get 2
        i32.add
        local.set 2
        local.get 5
        local.get 11
        i32.add
        local.set 5
        local.get 6
        i32.const 1
        i32.gt_s
        local.get 6
        i32.const 1
        i32.sub
        local.set 6
        br_if 0 (;@2;)
      end
      return
    end
    local.get 0
    local.get 1
    local.get 2
    call $fn_1809)
  ;; Function 10931
  ;; Public source: SkARGB32_Shader_Blitter::blitAntiH(int, int, unsigned char const*, short const*) | src/core/SkBlitter_ARGB32.cpp | match: exact
  ;; Initial table slot: 1007
  (func $fn_10931 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=12
    local.get 0
    i32.load offset=16
    local.get 2
    i32.mul
    i32.add
    local.get 1
    i32.const 2
    i32.shl
    i32.add
    local.set 6
    local.get 0
    i32.load offset=44
    local.set 7
    local.get 0
    i32.load offset=48
    local.set 8
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load8_u offset=60
        br_if 0 (;@2;)
        local.get 7
        local.get 7
        i32.load
        i32.load offset=8
        call_indirect (type 1)
        i32.const 1
        i32.and
        br_if 0 (;@2;)
        local.get 4
        i32.load16_s
        local.tee 5
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        loop  ;; label = @3
          local.get 5
          i32.const 65535
          i32.and
          local.set 5
          block  ;; label = @4
            local.get 3
            i32.load8_u
            local.tee 9
            i32.eqz
            br_if 0 (;@4;)
            local.get 7
            local.get 1
            local.get 2
            local.get 8
            local.get 5
            local.get 7
            i32.load
            i32.load offset=12
            call_indirect (type 9)
            local.get 9
            i32.const 255
            i32.eq
            if  ;; label = @5
              local.get 6
              local.get 8
              local.get 5
              i32.const 255
              local.get 0
              i32.load offset=52
              call_indirect (type 6)
              br 1 (;@4;)
            end
            local.get 6
            local.get 8
            local.get 5
            local.get 9
            local.get 0
            i32.load offset=56
            call_indirect (type 6)
          end
          local.get 1
          local.get 5
          i32.add
          local.set 1
          local.get 3
          local.get 5
          i32.add
          local.set 3
          local.get 6
          local.get 5
          i32.const 2
          i32.shl
          i32.add
          local.set 6
          local.get 4
          local.get 5
          i32.const 1
          i32.shl
          i32.add
          local.tee 4
          i32.load16_s
          local.tee 5
          i32.const 0
          i32.gt_s
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 4
      i32.load16_s
      local.tee 5
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 5
        i32.const 65535
        i32.and
        local.set 5
        block  ;; label = @3
          local.get 3
          i32.load8_u
          local.tee 9
          i32.eqz
          br_if 0 (;@3;)
          local.get 9
          i32.const 255
          i32.eq
          if  ;; label = @4
            local.get 7
            local.get 1
            local.get 2
            local.get 6
            local.get 5
            local.get 7
            i32.load
            i32.load offset=12
            call_indirect (type 9)
            br 1 (;@3;)
          end
          local.get 7
          local.get 1
          local.get 2
          local.get 8
          local.get 5
          local.get 7
          i32.load
          i32.load offset=12
          call_indirect (type 9)
          local.get 6
          local.get 8
          local.get 5
          local.get 9
          local.get 0
          i32.load offset=56
          call_indirect (type 6)
        end
        local.get 1
        local.get 5
        i32.add
        local.set 1
        local.get 3
        local.get 5
        i32.add
        local.set 3
        local.get 6
        local.get 5
        i32.const 2
        i32.shl
        i32.add
        local.set 6
        local.get 4
        local.get 5
        i32.const 1
        i32.shl
        i32.add
        local.tee 4
        i32.load16_s
        local.tee 5
        i32.const 0
        i32.gt_s
        br_if 0 (;@2;)
      end
    end)
  ;; Function 10932
  ;; Public source: SkARGB32_Shader_Blitter::blitRect(int, int, int, int) | src/core/SkBlitter_ARGB32.cpp | match: exact
  ;; Initial table slot: 1009
  (func $fn_10932 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=12
    local.get 0
    i32.load offset=16
    local.tee 7
    local.get 2
    i32.mul
    i32.add
    local.get 1
    i32.const 2
    i32.shl
    i32.add
    local.set 5
    local.get 0
    i32.load offset=44
    local.set 6
    block  ;; label = @1
      local.get 0
      i32.load8_u offset=60
      i32.const 1
      i32.eq
      if  ;; label = @2
        loop  ;; label = @3
          local.get 6
          local.get 1
          local.get 2
          local.get 5
          local.get 3
          local.get 6
          i32.load
          i32.load offset=12
          call_indirect (type 9)
          local.get 5
          local.get 7
          i32.add
          local.set 5
          local.get 2
          i32.const 1
          i32.add
          local.set 2
          local.get 4
          i32.const 1
          i32.gt_s
          local.get 4
          i32.const 1
          i32.sub
          local.set 4
          br_if 0 (;@3;)
          br 2 (;@1;)
        end
        unreachable
      end
      local.get 0
      i32.load offset=48
      local.set 8
      local.get 0
      i32.load offset=52
      local.set 0
      loop  ;; label = @2
        local.get 6
        local.get 1
        local.get 2
        local.get 8
        local.get 3
        local.get 6
        i32.load
        i32.load offset=12
        call_indirect (type 9)
        local.get 5
        local.get 8
        local.get 3
        i32.const 255
        local.get 0
        call_indirect (type 6)
        local.get 5
        local.get 7
        i32.add
        local.set 5
        local.get 2
        i32.const 1
        i32.add
        local.set 2
        local.get 4
        i32.const 1
        i32.gt_s
        local.get 4
        i32.const 1
        i32.sub
        local.set 4
        br_if 0 (;@2;)
      end
    end)
  ;; Function 10933
  ;; Public source: SkARGB32_Shader_Blitter::blitH(int, int, int) | src/core/SkBlitter_ARGB32.cpp | match: exact
  ;; Initial table slot: 1006
  (func $fn_10933 (type 6) (param i32 i32 i32 i32)
    (local i32 i32)
    local.get 0
    i32.load offset=12
    local.get 0
    i32.load offset=16
    local.get 2
    i32.mul
    i32.add
    local.get 1
    i32.const 2
    i32.shl
    i32.add
    local.set 4
    local.get 0
    i32.load8_u offset=60
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 0
      i32.load offset=44
      local.tee 0
      local.get 1
      local.get 2
      local.get 4
      local.get 3
      local.get 0
      i32.load
      i32.load offset=12
      call_indirect (type 9)
      return
    end
    local.get 0
    i32.load offset=44
    local.tee 5
    local.get 1
    local.get 2
    local.get 0
    i32.load offset=48
    local.tee 1
    local.get 3
    local.get 5
    i32.load
    i32.load offset=12
    call_indirect (type 9)
    local.get 4
    local.get 1
    local.get 3
    i32.const 255
    local.get 0
    i32.load offset=52
    call_indirect (type 6))
  ;; Function 10934
  ;; Public source: SkARGB32_Shader_Blitter::~SkARGB32_Shader_Blitter() | match: likely
  ;; Initial table slot: 1005
  (func $fn_10934 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.load offset=48
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=48
    local.get 0
    i32.const 913328
    i32.store
    local.get 1
    if  ;; label = @1
      local.get 1
      call $free_if_nonzero_208
    end
    local.get 0
    call $fn_3607
    call $free)
  ;; Function 10935
  ;; Public source: SkARGB32_Shader_Blitter::~SkARGB32_Shader_Blitter() | src/core/SkBlitter_ARGB32.cpp | match: exact
  ;; Initial table slot: 1004
  (func $fn_10935 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=48
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=48
    local.get 0
    i32.const 913328
    i32.store
    local.get 1
    if  ;; label = @1
      local.get 1
      call $free_if_nonzero_208
    end
    local.get 0
    call $fn_3607)
  ;; Function 10936
  ;; Public source: SkARGB32_Black_Blitter::blitAntiV2(int, int, unsigned int, unsigned int) | src/core/SkBlitter_ARGB32.cpp | match: exact
  ;; Initial table slot: 1020
  (func $fn_10936 (type 9) (param i32 i32 i32 i32 i32)
    (local i32)
    local.get 0
    i32.load offset=12
    local.get 2
    local.get 0
    i32.load offset=16
    local.tee 2
    i32.mul
    i32.add
    local.get 1
    i32.const 2
    i32.shl
    i32.add
    local.tee 0
    i32.const 256
    local.get 3
    i32.sub
    local.tee 1
    local.get 0
    i32.load
    local.tee 5
    i32.const 8
    i32.shr_u
    i32.const 16711935
    i32.and
    i32.mul
    i32.const -16711936
    i32.and
    local.get 3
    i32.const 24
    i32.shl
    i32.add
    local.get 5
    i32.const 16711935
    i32.and
    local.get 1
    i32.mul
    i32.const 8
    i32.shr_u
    i32.const 16711935
    i32.and
    i32.or
    i32.store
    local.get 0
    local.get 2
    i32.add
    local.tee 0
    i32.const 256
    local.get 4
    i32.sub
    local.tee 1
    local.get 0
    i32.load
    local.tee 0
    i32.const 8
    i32.shr_u
    i32.const 16711935
    i32.and
    i32.mul
    i32.const -16711936
    i32.and
    local.get 4
    i32.const 24
    i32.shl
    i32.add
    local.get 0
    i32.const 16711935
    i32.and
    local.get 1
    i32.mul
    i32.const 8
    i32.shr_u
    i32.const 16711935
    i32.and
    i32.or
    i32.store)
  ;; Function 10937
  ;; Public source: SkARGB32_Black_Blitter::blitAntiH2(int, int, unsigned int, unsigned int) | src/core/SkBlitter_ARGB32.cpp | match: exact
  ;; Initial table slot: 1019
  (func $fn_10937 (type 9) (param i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=12
    local.get 0
    i32.load offset=16
    local.get 2
    i32.mul
    i32.add
    local.get 1
    i32.const 2
    i32.shl
    i32.add
    local.tee 0
    i32.const 256
    local.get 3
    i32.sub
    local.tee 1
    local.get 0
    i32.load
    local.tee 2
    i32.const 8
    i32.shr_u
    i32.const 16711935
    i32.and
    i32.mul
    i32.const -16711936
    i32.and
    local.get 3
    i32.const 24
    i32.shl
    i32.add
    local.get 2
    i32.const 16711935
    i32.and
    local.get 1
    i32.mul
    i32.const 8
    i32.shr_u
    i32.const 16711935
    i32.and
    i32.or
    i32.store
    local.get 0
    i32.const 256
    local.get 4
    i32.sub
    local.tee 1
    local.get 0
    i32.load offset=4
    local.tee 0
    i32.const 8
    i32.shr_u
    i32.const 16711935
    i32.and
    i32.mul
    i32.const -16711936
    i32.and
    local.get 4
    i32.const 24
    i32.shl
    i32.add
    local.get 0
    i32.const 16711935
    i32.and
    local.get 1
    i32.mul
    i32.const 8
    i32.shr_u
    i32.const 16711935
    i32.and
    i32.or
    i32.store offset=4)
  ;; Function 10938
  ;; Initial table slot: 1018
  (func $fn_10938 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 v128 v128 v128)
    local.get 4
    i32.load16_s
    local.tee 5
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 0
      i32.load offset=12
      local.get 0
      i32.load offset=16
      local.get 2
      i32.mul
      i32.add
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      local.set 6
      loop  ;; label = @2
        local.get 5
        i32.const 65535
        i32.and
        local.set 1
        block  ;; label = @3
          local.get 3
          i32.load8_u
          local.tee 0
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.const 255
          i32.eq
          if  ;; label = @4
            local.get 6
            i32.const -16777216
            local.get 1
            i32.const 909792
            i32.load
            call_indirect (type 4)
            br 1 (;@3;)
          end
          i32.const 256
          local.get 0
          i32.sub
          local.set 7
          local.get 0
          i32.const 24
          i32.shl
          local.set 8
          local.get 1
          local.set 0
          local.get 5
          i32.const 65535
          i32.and
          i32.const 4
          i32.ge_u
          if  ;; label = @4
            local.get 1
            i32.const 3
            i32.and
            local.set 0
            local.get 1
            i32.const 32764
            i32.and
            local.set 2
            local.get 6
            local.get 1
            i32.const 2
            i32.shl
            i32.add
            i32.const 12
            i32.sub
            local.set 9
            local.get 7
            i32x4.splat
            local.set 11
            local.get 8
            i32x4.splat
            local.set 12
            i32.const 0
            local.set 5
            loop  ;; label = @5
              local.get 9
              local.get 5
              i32.const -1
              i32.xor
              i32.const 2
              i32.shl
              i32.add
              local.tee 10
              local.get 10
              v128.load align=4
              local.tee 13
              i32.const 8
              i32x4.shr_u
              v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
              v128.and
              local.get 11
              i32x4.mul
              v128.const i32x4 0xff00ff00 0xff00ff00 0xff00ff00 0xff00ff00
              v128.and
              local.get 12
              i32x4.add
              local.get 13
              v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
              v128.and
              local.get 11
              i32x4.mul
              i32.const 8
              i32x4.shr_u
              v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
              v128.and
              v128.or
              v128.store align=4
              local.get 5
              i32.const 4
              i32.add
              local.tee 5
              local.get 2
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 1
            local.get 2
            i32.eq
            br_if 1 (;@3;)
          end
          loop  ;; label = @4
            local.get 6
            local.get 0
            i32.const 1
            i32.sub
            local.tee 2
            i32.const 2
            i32.shl
            i32.add
            local.tee 5
            local.get 5
            i32.load
            local.tee 5
            i32.const 8
            i32.shr_u
            i32.const 16711935
            i32.and
            local.get 7
            i32.mul
            i32.const -16711936
            i32.and
            local.get 8
            i32.add
            local.get 5
            i32.const 16711935
            i32.and
            local.get 7
            i32.mul
            i32.const 8
            i32.shr_u
            i32.const 16711935
            i32.and
            i32.or
            i32.store
            local.get 0
            i32.const 1
            i32.gt_u
            local.get 2
            local.set 0
            br_if 0 (;@4;)
          end
        end
        local.get 1
        local.get 3
        i32.add
        local.set 3
        local.get 6
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        local.set 6
        local.get 4
        local.get 1
        i32.const 1
        i32.shl
        i32.add
        local.tee 4
        i32.load16_s
        local.tee 5
        i32.const 0
        i32.gt_s
        br_if 0 (;@2;)
      end
    end)
  ;; Function 10939
  ;; Public source: SkARGB32_Blitter::blitRect(int, int, int, int) | src/core/SkBlitter_ARGB32.cpp | match: exact
  ;; Initial table slot: 1000
  (func $fn_10939 (type 9) (param i32 i32 i32 i32 i32)
    (local i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load8_u offset=48
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=12
        local.get 0
        i32.load offset=16
        local.tee 5
        local.get 2
        i32.mul
        i32.add
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        local.set 2
        local.get 0
        i32.load offset=44
        local.tee 1
        i32.const -16777217
        i32.gt_u
        br_if 1 (;@1;)
        local.get 4
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        loop  ;; label = @3
          local.get 2
          local.get 3
          local.get 0
          i32.load offset=44
          call $fn_2672
          local.get 2
          local.get 5
          i32.add
          local.set 2
          local.get 4
          i32.const 1
          i32.gt_u
          local.get 4
          i32.const 1
          i32.sub
          local.set 4
          br_if 0 (;@3;)
        end
      end
      return
    end
    local.get 2
    local.get 1
    local.get 3
    local.get 5
    local.get 4
    i32.const 909804
    i32.load
    call_indirect (type 9))
  ;; Function 10940
  ;; Public source: SkARGB32_Blitter::blitV(int, int, int, unsigned char) | src/core/SkBlitter_ARGB32.cpp | match: exact
  ;; Initial table slot: 999
  (func $fn_10940 (type 9) (param i32 i32 i32 i32 i32)
    (local i32)
    block  ;; label = @1
      local.get 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load8_u offset=48
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=44
      local.set 5
      local.get 4
      i32.const 255
      i32.ne
      if  ;; label = @2
        local.get 4
        i32.const 1
        i32.add
        local.tee 4
        local.get 5
        i32.const 16711935
        i32.and
        i32.mul
        i32.const 8
        i32.shr_u
        i32.const 16711935
        i32.and
        local.get 5
        i32.const 8
        i32.shr_u
        i32.const 16711935
        i32.and
        local.get 4
        i32.mul
        i32.const -16711936
        i32.and
        i32.or
        local.set 5
      end
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=12
      local.get 0
      i32.load offset=16
      local.tee 4
      local.get 2
      i32.mul
      i32.add
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      local.set 0
      local.get 5
      i32.const -1
      i32.xor
      i32.const 24
      i32.shr_u
      i32.const 1
      i32.add
      local.set 1
      local.get 3
      i32.const 1
      i32.and
      if (result i32)  ;; label = @2
        local.get 0
        local.get 0
        i32.load
        local.tee 2
        i32.const 8
        i32.shr_u
        i32.const 16711935
        i32.and
        local.get 1
        i32.mul
        i32.const -16711936
        i32.and
        local.get 5
        i32.add
        local.get 2
        i32.const 16711935
        i32.and
        local.get 1
        i32.mul
        i32.const 8
        i32.shr_u
        i32.const 16711935
        i32.and
        i32.add
        i32.store
        local.get 0
        local.get 4
        i32.add
        local.set 0
        local.get 3
        i32.const 1
        i32.sub
      else
        local.get 3
      end
      local.set 2
      local.get 3
      i32.const 1
      i32.eq
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 0
        local.get 0
        i32.load
        local.tee 3
        i32.const 8
        i32.shr_u
        i32.const 16711935
        i32.and
        local.get 1
        i32.mul
        i32.const -16711936
        i32.and
        local.get 5
        i32.add
        local.get 3
        i32.const 16711935
        i32.and
        local.get 1
        i32.mul
        i32.const 8
        i32.shr_u
        i32.const 16711935
        i32.and
        i32.add
        i32.store
        local.get 0
        local.get 4
        i32.add
        local.tee 0
        local.get 0
        i32.load
        local.tee 3
        i32.const 8
        i32.shr_u
        i32.const 16711935
        i32.and
        local.get 1
        i32.mul
        i32.const -16711936
        i32.and
        local.get 5
        i32.add
        local.get 3
        i32.const 16711935
        i32.and
        local.get 1
        i32.mul
        i32.const 8
        i32.shr_u
        i32.const 16711935
        i32.and
        i32.add
        i32.store
        local.get 0
        local.get 4
        i32.add
        local.set 0
        local.get 2
        i32.const 3
        i32.sub
        local.get 2
        i32.const 2
        i32.sub
        local.set 2
        i32.const -2
        i32.lt_u
        br_if 0 (;@2;)
      end
    end)
  ;; Function 10941
  ;; Initial table slot: 1016
  (func $fn_10941 (type 2) (param i32 i32)
    (local i32 i32 i32 i64)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    local.get 1
    i64.load offset=12 align=4
    i64.store offset=8
    local.get 2
    i32.const 16
    i32.add
    local.set 3
    local.get 1
    i32.load offset=20
    local.tee 4
    if  ;; label = @1
      local.get 4
      i32.const 1
      i32.atomic.rmw.add
      drop
    end
    local.get 3
    local.get 4
    i32.store
    local.get 3
    local.get 1
    i64.load offset=24 align=4
    i64.store offset=4 align=4
    local.get 2
    local.get 1
    i64.load offset=32 align=4
    i64.store offset=28 align=4
    local.get 2
    local.get 1
    i64.load32_u offset=44
    i64.store offset=40
    local.get 0
    local.get 2
    i64.load offset=8
    i64.store
    local.get 3
    i32.load
    local.set 1
    local.get 3
    i32.const 0
    i32.store
    local.get 0
    i32.const 8
    i32.add
    local.tee 4
    local.get 1
    i32.store
    local.get 4
    local.get 3
    i64.load offset=4 align=4
    i64.store offset=4 align=4
    local.get 0
    local.get 2
    i64.load offset=28 align=4
    i64.store offset=20 align=4
    local.get 2
    i64.load offset=40
    local.set 5
    local.get 0
    i32.const 1
    i32.store8 offset=40
    local.get 0
    local.get 5
    i64.store offset=32
    local.get 3
    call $fn_211
    drop
    local.get 2
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 10942
  ;; Public source: SkARGB32_Opaque_Blitter::blitAntiV2(int, int, unsigned int, unsigned int) | src/core/SkBlitter_ARGB32.cpp | match: exact
  ;; Initial table slot: 1015
  (func $fn_10942 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32)
    local.get 0
    i32.load offset=12
    local.get 0
    i32.load offset=16
    local.tee 5
    local.get 2
    i32.mul
    i32.add
    local.get 1
    i32.const 2
    i32.shl
    i32.add
    local.tee 1
    i32.const 256
    local.get 3
    i32.const 7
    i32.shr_u
    local.get 3
    i32.add
    local.tee 2
    i32.sub
    local.tee 3
    local.get 1
    i32.load
    local.tee 6
    i32.const 16711935
    i32.and
    i32.mul
    local.get 0
    i32.load offset=44
    local.tee 7
    i32.const 16711935
    i32.and
    local.get 2
    i32.mul
    i32.add
    i32.const 8
    i32.shr_u
    i32.const 16711935
    i32.and
    local.get 6
    i32.const 8
    i32.shr_u
    i32.const 16711935
    i32.and
    local.get 3
    i32.mul
    local.get 7
    i32.const 8
    i32.shr_u
    i32.const 16711935
    i32.and
    local.get 2
    i32.mul
    i32.add
    i32.const -16711936
    i32.and
    i32.or
    i32.store
    local.get 1
    local.get 5
    i32.add
    local.tee 2
    i32.const 256
    local.get 4
    i32.const 7
    i32.shr_u
    local.get 4
    i32.add
    local.tee 1
    i32.sub
    local.tee 3
    local.get 2
    i32.load
    local.tee 2
    i32.const 16711935
    i32.and
    i32.mul
    local.get 0
    i32.load offset=44
    local.tee 0
    i32.const 16711935
    i32.and
    local.get 1
    i32.mul
    i32.add
    i32.const 8
    i32.shr_u
    i32.const 16711935
    i32.and
    local.get 2
    i32.const 8
    i32.shr_u
    i32.const 16711935
    i32.and
    local.get 3
    i32.mul
    local.get 0
    i32.const 8
    i32.shr_u
    i32.const 16711935
    i32.and
    local.get 1
    i32.mul
    i32.add
    i32.const -16711936
    i32.and
    i32.or
    i32.store)
  ;; Function 10943
  ;; Public source: SkARGB32_Opaque_Blitter::blitAntiH2(int, int, unsigned int, unsigned int) | src/core/SkBlitter_ARGB32.cpp | match: exact
  ;; Initial table slot: 1014
  (func $fn_10943 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32)
    local.get 0
    i32.load offset=12
    local.get 0
    i32.load offset=16
    local.get 2
    i32.mul
    i32.add
    local.get 1
    i32.const 2
    i32.shl
    i32.add
    local.tee 1
    i32.const 256
    local.get 3
    i32.const 7
    i32.shr_u
    local.get 3
    i32.add
    local.tee 2
    i32.sub
    local.tee 3
    local.get 1
    i32.load
    local.tee 5
    i32.const 16711935
    i32.and
    i32.mul
    local.get 0
    i32.load offset=44
    local.tee 6
    i32.const 16711935
    i32.and
    local.get 2
    i32.mul
    i32.add
    i32.const 8
    i32.shr_u
    i32.const 16711935
    i32.and
    local.get 5
    i32.const 8
    i32.shr_u
    i32.const 16711935
    i32.and
    local.get 3
    i32.mul
    local.get 6
    i32.const 8
    i32.shr_u
    i32.const 16711935
    i32.and
    local.get 2
    i32.mul
    i32.add
    i32.const -16711936
    i32.and
    i32.or
    i32.store
    local.get 1
    i32.const 256
    local.get 4
    i32.const 7
    i32.shr_u
    local.get 4
    i32.add
    local.tee 2
    i32.sub
    local.tee 3
    local.get 1
    i32.load offset=4
    local.tee 1
    i32.const 16711935
    i32.and
    i32.mul
    local.get 0
    i32.load offset=44
    local.tee 0
    i32.const 16711935
    i32.and
    local.get 2
    i32.mul
    i32.add
    i32.const 8
    i32.shr_u
    i32.const 16711935
    i32.and
    local.get 1
    i32.const 8
    i32.shr_u
    i32.const 16711935
    i32.and
    local.get 3
    i32.mul
    local.get 0
    i32.const 8
    i32.shr_u
    i32.const 16711935
    i32.and
    local.get 2
    i32.mul
    i32.add
    i32.const -16711936
    i32.and
    i32.or
    i32.store offset=4)
  ;; Function 10944
  ;; Public source: SkARGB32_Opaque_Blitter::blitAntiH(int, int, unsigned char const*, short const*) | src/core/SkBlitter_ARGB32.cpp | match: exact
  ;; Initial table slot: 1012
  (func $fn_10944 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32)
    local.get 4
    i32.load16_s
    local.tee 5
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 0
      i32.load offset=12
      local.get 0
      i32.load offset=16
      local.get 2
      i32.mul
      i32.add
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      local.set 2
      loop  ;; label = @2
        local.get 5
        i32.const 65535
        i32.and
        local.set 1
        block  ;; label = @3
          local.get 3
          i32.load8_u
          local.tee 5
          i32.eqz
          br_if 0 (;@3;)
          local.get 5
          i32.const 255
          i32.eq
          if  ;; label = @4
            local.get 2
            local.get 0
            i32.load offset=44
            local.get 1
            i32.const 909792
            i32.load
            call_indirect (type 4)
            br 1 (;@3;)
          end
          local.get 2
          local.get 1
          local.get 5
          i32.const 1
          i32.add
          local.tee 5
          local.get 0
          i32.load offset=44
          local.tee 6
          i32.const 16711935
          i32.and
          i32.mul
          i32.const 8
          i32.shr_u
          i32.const 16711935
          i32.and
          local.get 6
          i32.const 8
          i32.shr_u
          i32.const 16711935
          i32.and
          local.get 5
          i32.mul
          i32.const -16711936
          i32.and
          i32.or
          call $fn_2672
        end
        local.get 1
        local.get 3
        i32.add
        local.set 3
        local.get 2
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        local.set 2
        local.get 4
        local.get 1
        i32.const 1
        i32.shl
        i32.add
        local.tee 4
        i32.load16_s
        local.tee 5
        i32.const 0
        i32.gt_s
        br_if 0 (;@2;)
      end
    end)
  ;; Function 10945
  ;; Initial table slot: 1013
  (func $fn_10945 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 12
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.const 12
        i32.add
        local.get 1
        local.get 2
        local.get 0
        i32.load offset=40
        call $fn_5874
        br_if 0 (;@2;)
        block  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.load8_u offset=24
            br_table 0 (;@4;) 3 (;@1;) 3 (;@1;) 1 (;@3;) 3 (;@1;)
          end
          local.get 0
          i32.load offset=12
          local.get 2
          i32.load offset=4
          local.tee 4
          local.get 0
          i32.load offset=16
          local.tee 13
          i32.mul
          i32.add
          local.get 2
          i32.load
          local.tee 6
          i32.const 2
          i32.shl
          i32.add
          local.set 5
          local.get 1
          i32.load
          local.get 6
          local.get 1
          i32.load offset=4
          local.tee 8
          i32.sub
          local.tee 9
          i32.const 3
          i32.shr_s
          i32.add
          local.get 1
          i32.load offset=20
          local.tee 10
          local.get 4
          local.get 1
          i32.load offset=8
          i32.sub
          i32.mul
          i32.add
          local.set 7
          local.get 2
          i32.load offset=12
          local.get 4
          i32.sub
          local.set 11
          local.get 2
          i32.load offset=8
          local.set 2
          local.get 0
          i32.load offset=44
          local.set 3
          block  ;; label = @4
            local.get 6
            local.get 8
            i32.ne
            br_if 0 (;@4;)
            local.get 2
            local.get 1
            i32.load offset=12
            i32.ne
            br_if 0 (;@4;)
            loop  ;; label = @5
              local.get 10
              local.set 1
              local.get 5
              local.set 4
              local.get 7
              local.set 2
              loop  ;; label = @6
                local.get 2
                i32.load8_s
                local.tee 6
                i32.const 255
                i32.and
                local.set 0
                local.get 6
                i32.const 0
                i32.lt_s
                if  ;; label = @7
                  local.get 4
                  local.get 3
                  i32.store
                end
                local.get 0
                i32.const 64
                i32.and
                if  ;; label = @7
                  local.get 4
                  local.get 3
                  i32.store offset=4
                end
                local.get 0
                i32.const 32
                i32.and
                if  ;; label = @7
                  local.get 4
                  local.get 3
                  i32.store offset=8
                end
                local.get 0
                i32.const 16
                i32.and
                if  ;; label = @7
                  local.get 4
                  local.get 3
                  i32.store offset=12
                end
                local.get 0
                i32.const 8
                i32.and
                if  ;; label = @7
                  local.get 4
                  local.get 3
                  i32.store offset=16
                end
                local.get 0
                i32.const 4
                i32.and
                if  ;; label = @7
                  local.get 4
                  local.get 3
                  i32.store offset=20
                end
                local.get 0
                i32.const 2
                i32.and
                if  ;; label = @7
                  local.get 4
                  local.get 3
                  i32.store offset=24
                end
                local.get 0
                i32.const 1
                i32.and
                if  ;; label = @7
                  local.get 4
                  local.get 3
                  i32.store offset=28
                end
                local.get 2
                i32.const 1
                i32.add
                local.set 2
                local.get 4
                i32.const 32
                i32.add
                local.set 4
                local.get 1
                i32.const 1
                i32.sub
                local.tee 1
                br_if 0 (;@6;)
              end
              local.get 5
              local.get 13
              i32.add
              local.set 5
              local.get 7
              local.get 10
              i32.add
              local.set 7
              local.get 11
              i32.const 1
              i32.sub
              local.tee 11
              br_if 0 (;@5;)
            end
            br 2 (;@2;)
          end
          i32.const 255
          local.get 9
          i32.const 7
          i32.and
          local.tee 0
          i32.shr_u
          local.set 15
          local.get 5
          local.get 0
          i32.const 2
          i32.shl
          i32.sub
          local.set 5
          i32.const 255
          i32.const 8
          local.get 2
          local.get 8
          i32.sub
          local.tee 2
          i32.const 7
          i32.and
          i32.sub
          i32.shl
          i32.const 254
          i32.and
          local.tee 1
          i32.const 255
          local.get 1
          select
          local.set 14
          i32.const 0
          i32.const -1
          local.get 0
          select
          local.get 9
          i32.const 7
          i32.add
          i32.const 3
          i32.shr_s
          i32.sub
          local.get 2
          i32.const 3
          i32.shr_s
          i32.add
          local.get 1
          i32.eqz
          i32.sub
          local.tee 8
          i32.const 0
          i32.ge_s
          if  ;; label = @4
            loop  ;; label = @5
              local.get 15
              local.get 7
              i32.load8_u
              local.tee 1
              i32.and
              local.tee 0
              i32.const 128
              i32.ge_u
              if  ;; label = @6
                local.get 5
                local.get 3
                i32.store
              end
              local.get 0
              i32.const 64
              i32.and
              if  ;; label = @6
                local.get 5
                local.get 3
                i32.store offset=4
              end
              local.get 0
              i32.const 32
              i32.and
              if  ;; label = @6
                local.get 5
                local.get 3
                i32.store offset=8
              end
              local.get 0
              i32.const 16
              i32.and
              if  ;; label = @6
                local.get 5
                local.get 3
                i32.store offset=12
              end
              local.get 0
              i32.const 8
              i32.and
              if  ;; label = @6
                local.get 5
                local.get 3
                i32.store offset=16
              end
              local.get 0
              i32.const 4
              i32.and
              if  ;; label = @6
                local.get 5
                local.get 3
                i32.store offset=20
              end
              local.get 0
              i32.const 2
              i32.and
              if  ;; label = @6
                local.get 5
                local.get 3
                i32.store offset=24
              end
              local.get 1
              i32.const 1
              i32.and
              if  ;; label = @6
                local.get 5
                local.get 3
                i32.store offset=28
              end
              local.get 7
              i32.const 1
              i32.add
              local.set 1
              local.get 5
              i32.const 32
              i32.add
              local.set 6
              local.get 5
              local.set 4
              local.get 8
              local.tee 0
              if  ;; label = @6
                loop  ;; label = @7
                  local.get 6
                  local.set 2
                  local.get 1
                  i32.load8_s
                  local.tee 9
                  i32.const 255
                  i32.and
                  local.set 6
                  local.get 9
                  i32.const 0
                  i32.lt_s
                  if  ;; label = @8
                    local.get 2
                    local.get 3
                    i32.store
                  end
                  local.get 6
                  i32.const 64
                  i32.and
                  if  ;; label = @8
                    local.get 4
                    local.get 3
                    i32.store offset=36
                  end
                  local.get 6
                  i32.const 32
                  i32.and
                  if  ;; label = @8
                    local.get 4
                    local.get 3
                    i32.store offset=40
                  end
                  local.get 6
                  i32.const 16
                  i32.and
                  if  ;; label = @8
                    local.get 4
                    local.get 3
                    i32.store offset=44
                  end
                  local.get 6
                  i32.const 8
                  i32.and
                  if  ;; label = @8
                    local.get 4
                    local.get 3
                    i32.store offset=48
                  end
                  local.get 6
                  i32.const 4
                  i32.and
                  if  ;; label = @8
                    local.get 4
                    local.get 3
                    i32.store offset=52
                  end
                  local.get 6
                  i32.const 2
                  i32.and
                  if  ;; label = @8
                    local.get 4
                    local.get 3
                    i32.store offset=56
                  end
                  local.get 6
                  i32.const 1
                  i32.and
                  if  ;; label = @8
                    local.get 4
                    local.get 3
                    i32.store offset=60
                  end
                  local.get 1
                  i32.const 1
                  i32.add
                  local.set 1
                  local.get 2
                  i32.const 32
                  i32.add
                  local.set 6
                  local.get 0
                  i32.const 1
                  i32.gt_s
                  local.get 0
                  i32.const 1
                  i32.sub
                  local.set 0
                  local.get 2
                  local.set 4
                  br_if 0 (;@7;)
                end
              end
              local.get 14
              local.get 1
              i32.load8_u
              i32.and
              local.tee 0
              i32.const 128
              i32.ge_u
              if  ;; label = @6
                local.get 6
                local.get 3
                i32.store
              end
              local.get 0
              i32.const 64
              i32.and
              if  ;; label = @6
                local.get 4
                local.get 3
                i32.store offset=36
              end
              local.get 0
              i32.const 32
              i32.and
              if  ;; label = @6
                local.get 4
                local.get 3
                i32.store offset=40
              end
              local.get 0
              i32.const 16
              i32.and
              if  ;; label = @6
                local.get 4
                local.get 3
                i32.store offset=44
              end
              local.get 0
              i32.const 8
              i32.and
              if  ;; label = @6
                local.get 4
                local.get 3
                i32.store offset=48
              end
              local.get 0
              i32.const 4
              i32.and
              if  ;; label = @6
                local.get 4
                local.get 3
                i32.store offset=52
              end
              local.get 0
              i32.const 2
              i32.and
              if  ;; label = @6
                local.get 4
                local.get 3
                i32.store offset=56
              end
              local.get 0
              i32.const 1
              i32.and
              if  ;; label = @6
                local.get 4
                local.get 3
                i32.store offset=60
              end
              local.get 5
              local.get 13
              i32.add
              local.set 5
              local.get 7
              local.get 10
              i32.add
              local.set 7
              local.get 11
              i32.const 1
              i32.sub
              local.tee 11
              br_if 0 (;@5;)
              br 3 (;@2;)
            end
            unreachable
          end
          local.get 14
          i32.const 1
          i32.and
          local.set 1
          local.get 14
          local.get 15
          i32.and
          local.set 2
          loop  ;; label = @4
            local.get 2
            local.get 7
            i32.load8_u
            local.tee 4
            i32.and
            local.tee 0
            i32.const 128
            i32.ge_u
            if  ;; label = @5
              local.get 5
              local.get 3
              i32.store
            end
            local.get 0
            i32.const 64
            i32.and
            if  ;; label = @5
              local.get 5
              local.get 3
              i32.store offset=4
            end
            local.get 0
            i32.const 32
            i32.and
            if  ;; label = @5
              local.get 5
              local.get 3
              i32.store offset=8
            end
            local.get 0
            i32.const 16
            i32.and
            if  ;; label = @5
              local.get 5
              local.get 3
              i32.store offset=12
            end
            local.get 0
            i32.const 8
            i32.and
            if  ;; label = @5
              local.get 5
              local.get 3
              i32.store offset=16
            end
            local.get 0
            i32.const 4
            i32.and
            if  ;; label = @5
              local.get 5
              local.get 3
              i32.store offset=20
            end
            local.get 0
            i32.const 2
            i32.and
            if  ;; label = @5
              local.get 5
              local.get 3
              i32.store offset=24
            end
            local.get 1
            local.get 4
            i32.and
            if  ;; label = @5
              local.get 5
              local.get 3
              i32.store offset=28
            end
            local.get 5
            local.get 13
            i32.add
            local.set 5
            local.get 7
            local.get 10
            i32.add
            local.set 7
            local.get 11
            i32.const 1
            i32.sub
            local.tee 11
            br_if 0 (;@4;)
          end
          br 1 (;@2;)
        end
        i32.const 909784
        i32.const 2
        i32.const 3
        local.get 0
        i32.load offset=44
        i32.const 24
        i32.shr_u
        local.tee 10
        i32.const 255
        i32.eq
        select
        local.tee 4
        i32.const 2
        i32.shl
        i32.const 913244
        i32.add
        local.get 4
        i32.const 2
        i32.eq
        select
        i32.load
        local.set 8
        local.get 0
        i32.load offset=12
        local.get 2
        i32.load offset=4
        local.tee 5
        local.get 0
        i32.load offset=16
        i32.mul
        i32.add
        local.get 2
        i32.load
        local.tee 7
        i32.const 2
        i32.shl
        i32.add
        local.set 6
        local.get 1
        i32.load
        local.get 1
        i32.load offset=20
        local.get 5
        local.get 1
        i32.load offset=8
        i32.sub
        i32.mul
        i32.add
        local.get 7
        local.get 1
        i32.load offset=4
        i32.sub
        i32.const 2
        i32.shl
        i32.add
        local.set 4
        local.get 2
        i32.load offset=12
        local.get 5
        i32.sub
        local.set 5
        local.get 2
        i32.load offset=8
        local.get 7
        i32.sub
        local.set 2
        loop  ;; label = @3
          local.get 6
          local.get 4
          local.get 2
          local.get 10
          local.get 8
          call_indirect (type 6)
          local.get 4
          local.get 1
          i32.load offset=20
          i32.add
          local.set 4
          local.get 6
          local.get 0
          i32.load offset=16
          i32.add
          local.set 6
          local.get 5
          i32.const 1
          i32.gt_s
          local.get 5
          i32.const 1
          i32.sub
          local.set 5
          br_if 0 (;@3;)
        end
      end
      local.get 12
      i32.const 16
      i32.add
      global.set 0
      return
    end
    local.get 12
    i32.const 1594
    i32.store offset=4
    local.get 12
    i32.const 45186
    i32.store
    i32.const 125707
    local.get 12
    call $fn_231
    unreachable)
  ;; Function 10946
  ;; Public source: blit_row_lcd16_opaque(unsigned int*, unsigned short const*, unsigned int, int, unsigned int) | src/core/SkBlitter_ARGB32.cpp | match: exact
  ;; Initial table slot: 988
  (func $fn_10946 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 2
      i32.const 255
      i32.and
      local.set 10
      local.get 2
      i32.const 8
      i32.shr_u
      i32.const 255
      i32.and
      local.set 11
      local.get 2
      i32.const 16
      i32.shr_u
      i32.const 255
      i32.and
      local.set 12
      i32.const 0
      local.set 2
      local.get 3
      i32.const 4
      i32.ge_u
      if  ;; label = @2
        local.get 3
        i32.const 2147483644
        i32.and
        local.set 2
        local.get 4
        i32x4.splat
        local.set 19
        local.get 10
        i32x4.splat
        local.set 20
        local.get 11
        i32x4.splat
        local.set 21
        local.get 12
        i32x4.splat
        local.set 22
        loop  ;; label = @3
          local.get 0
          local.get 6
          i32.const 2
          i32.shl
          i32.add
          local.tee 7
          local.get 7
          v128.load align=4
          local.tee 14
          local.get 1
          local.get 6
          i32.const 1
          i32.shl
          i32.add
          v128.load64_zero align=2
          local.tee 18
          i32x4.extend_low_i16x8_u
          local.tee 13
          v128.const i32x4 0x0000001f 0x0000001f 0x0000001f 0x0000001f
          v128.and
          local.tee 15
          i32.const 4
          i32x4.shr_u
          local.get 15
          i32x4.add
          local.tee 15
          local.get 20
          local.get 14
          i32.const 16
          i32x4.shr_u
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          local.tee 16
          i32x4.sub
          i32x4.mul
          i32.const 5
          i32x4.shr_u
          local.get 16
          i32x4.add
          i32.const 16
          i32x4.shl
          local.get 13
          i32.const 15
          i32x4.shr_u
          local.get 13
          i32.const 11
          i32x4.shr_u
          i32x4.add
          local.tee 16
          local.get 22
          local.get 14
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          local.tee 17
          i32x4.sub
          i32x4.mul
          i32.const 5
          i32x4.shr_s
          local.get 17
          i32x4.add
          v128.or
          local.get 13
          i32.const 6
          i32x4.shr_u
          v128.const i32x4 0x0000001f 0x0000001f 0x0000001f 0x0000001f
          v128.and
          local.tee 13
          i32.const 4
          i32x4.shr_u
          local.get 13
          i32x4.add
          local.tee 13
          local.get 21
          local.get 14
          i32.const 8
          i32x4.shr_u
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          local.tee 17
          i32x4.sub
          i32x4.mul
          i32.const 5
          i32x4.shr_u
          local.get 17
          i32x4.add
          i32.const 8
          i32x4.shl
          v128.or
          local.get 16
          local.get 13
          local.get 15
          i32x4.max_u
          i32x4.max_u
          local.get 14
          i32.const 24
          i32x4.shr_u
          local.tee 14
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.xor
          i32x4.mul
          i32.const 5
          i32x4.shr_u
          local.get 14
          i32x4.add
          i32.const 24
          i32x4.shl
          v128.or
          local.get 19
          local.get 18
          v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
          i16x8.add
          v128.const i32x4 0xfffefffe 0xfffefffe 0xfffefffe 0xfffefffe
          i16x8.lt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 18
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          i16x8.eq
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.store align=4
          local.get 6
          i32.const 4
          i32.add
          local.tee 6
          local.get 2
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 2
        local.get 3
        i32.eq
        br_if 1 (;@1;)
      end
      loop  ;; label = @2
        local.get 0
        local.get 2
        i32.const 2
        i32.shl
        i32.add
        local.tee 6
        i32.load
        local.set 7
        local.get 6
        block (result i32)  ;; label = @3
          local.get 7
          local.get 1
          local.get 2
          i32.const 1
          i32.shl
          i32.add
          i32.load16_u
          local.tee 5
          i32.eqz
          br_if 0 (;@3;)
          drop
          local.get 4
          local.get 5
          i32.const 65535
          i32.eq
          br_if 0 (;@3;)
          drop
          local.get 5
          i32.const 15
          i32.shr_u
          local.get 5
          i32.const 11
          i32.shr_u
          i32.add
          local.tee 6
          local.get 12
          local.get 7
          i32.const 255
          i32.and
          local.tee 8
          i32.sub
          i32.mul
          i32.const 5
          i32.shr_s
          local.get 8
          i32.add
          local.get 5
          i32.const 31
          i32.and
          local.tee 8
          i32.const 4
          i32.shr_u
          local.get 8
          i32.add
          local.tee 8
          local.get 10
          local.get 7
          i32.const 16
          i32.shr_u
          i32.const 255
          i32.and
          local.tee 9
          i32.sub
          i32.mul
          i32.const 5
          i32.shr_u
          local.get 9
          i32.add
          i32.const 16
          i32.shl
          i32.or
          local.get 5
          i32.const 6
          i32.shr_u
          i32.const 31
          i32.and
          local.tee 5
          i32.const 4
          i32.shr_u
          local.get 5
          i32.add
          local.tee 5
          local.get 11
          local.get 7
          i32.const 8
          i32.shr_u
          i32.const 255
          i32.and
          local.tee 9
          i32.sub
          i32.mul
          i32.const 5
          i32.shr_u
          local.get 9
          i32.add
          i32.const 8
          i32.shl
          i32.or
          local.get 7
          i32.const 24
          i32.shr_u
          local.tee 7
          i32.const 255
          i32.xor
          local.get 6
          local.get 5
          local.get 8
          local.get 5
          local.get 8
          i32.gt_u
          select
          local.tee 5
          local.get 5
          local.get 6
          i32.lt_u
          select
          i32.mul
          i32.const 5
          i32.shr_u
          local.get 7
          i32.add
          i32.const 24
          i32.shl
          i32.or
        end
        i32.store
        local.get 2
        i32.const 1
        i32.add
        local.tee 2
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 10947
  ;; Public source: blit_row_lcd16(unsigned int*, unsigned short const*, unsigned int, int, unsigned int) | src/core/SkBlitter_ARGB32.cpp | match: exact
  ;; Initial table slot: 987
  (func $fn_10947 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 3
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      global.get 0
      i32.const 16
      i32.sub
      local.set 4
      local.get 2
      i32.const 255
      i32.and
      local.set 14
      local.get 2
      i32.const 24
      i32.shr_u
      local.tee 15
      i32.const 1
      i32.add
      local.set 9
      local.get 2
      i32.const 8
      i32.shr_u
      i32.const 255
      i32.and
      local.set 16
      local.get 2
      i32.const 16
      i32.shr_u
      i32.const 255
      i32.and
      local.set 17
      loop  ;; label = @2
        local.get 0
        local.get 8
        i32.const 2
        i32.shl
        i32.add
        local.tee 5
        i32.load
        local.set 2
        local.get 5
        local.get 1
        local.get 8
        i32.const 1
        i32.shl
        i32.add
        i32.load16_u
        local.tee 5
        if (result i32)  ;; label = @3
          local.get 4
          local.get 5
          i32.const 15
          i32.shr_u
          local.get 5
          i32.const 11
          i32.shr_u
          i32.add
          local.get 9
          i32.mul
          i32.const 8
          i32.shr_u
          local.tee 10
          i32.store offset=12
          local.get 4
          local.get 5
          i32.const 31
          i32.and
          local.tee 6
          i32.const 4
          i32.shr_u
          local.get 6
          i32.add
          local.get 9
          i32.mul
          i32.const 8
          i32.shr_u
          local.tee 6
          i32.store offset=4
          local.get 4
          local.get 5
          i32.const 6
          i32.shr_u
          i32.const 31
          i32.and
          local.tee 5
          i32.const 4
          i32.shr_u
          local.get 5
          i32.add
          local.get 9
          i32.mul
          i32.const 8
          i32.shr_u
          local.tee 5
          i32.store offset=8
          local.get 2
          i32.const 255
          i32.and
          local.set 11
          local.get 2
          i32.const 16
          i32.shr_u
          i32.const 255
          i32.and
          local.set 12
          local.get 2
          i32.const 8
          i32.shr_u
          i32.const 255
          i32.and
          local.set 13
          block (result i32)  ;; label = @4
            local.get 2
            i32.const 24
            i32.shr_u
            local.tee 2
            local.get 15
            i32.gt_u
            if  ;; label = @5
              local.get 4
              i32.const 4
              i32.add
              local.get 4
              i32.const 8
              i32.add
              local.get 5
              local.get 6
              i32.gt_u
              select
              local.tee 7
              local.get 4
              i32.const 12
              i32.add
              local.get 7
              i32.load
              local.get 10
              i32.lt_s
              select
              br 1 (;@4;)
            end
            local.get 4
            i32.const 4
            i32.add
            local.get 4
            i32.const 8
            i32.add
            local.get 5
            local.get 6
            i32.lt_u
            select
            local.tee 7
            local.get 4
            i32.const 12
            i32.add
            local.get 10
            local.get 7
            i32.load
            i32.lt_s
            select
          end
          local.set 7
          local.get 10
          local.get 17
          local.get 11
          i32.sub
          i32.mul
          i32.const 5
          i32.shr_s
          local.get 11
          i32.add
          local.get 6
          local.get 14
          local.get 12
          i32.sub
          i32.mul
          i32.const 5
          i32.shr_u
          local.get 12
          i32.add
          i32.const 16
          i32.shl
          i32.or
          local.get 5
          local.get 16
          local.get 13
          i32.sub
          i32.mul
          i32.const 5
          i32.shr_u
          local.get 13
          i32.add
          i32.const 8
          i32.shl
          i32.or
          local.get 7
          i32.load
          local.get 2
          i32.const 255
          i32.xor
          i32.mul
          i32.const 5
          i32.shr_u
          local.get 2
          i32.add
          i32.const 24
          i32.shl
          i32.or
        else
          local.get 2
        end
        i32.store
        local.get 8
        i32.const 1
        i32.add
        local.tee 8
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 10948
  ;; Initial table slot: 1001
  (func $fn_10948 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 13
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load8_u offset=48
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.const 12
        i32.add
        local.get 1
        local.get 2
        local.get 0
        i32.load offset=40
        call $fn_5874
        br_if 0 (;@2;)
        block  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.load8_u offset=24
            br_table 0 (;@4;) 3 (;@1;) 3 (;@1;) 1 (;@3;) 3 (;@1;)
          end
          local.get 0
          i32.load offset=12
          local.get 2
          i32.load offset=4
          local.tee 4
          local.get 0
          i32.load offset=16
          local.tee 14
          i32.mul
          i32.add
          local.get 2
          i32.load
          local.tee 6
          i32.const 2
          i32.shl
          i32.add
          local.set 7
          local.get 1
          i32.load
          local.get 6
          local.get 1
          i32.load offset=4
          local.tee 11
          i32.sub
          local.tee 8
          i32.const 3
          i32.shr_s
          i32.add
          local.get 1
          i32.load offset=20
          local.tee 10
          local.get 4
          local.get 1
          i32.load offset=8
          i32.sub
          i32.mul
          i32.add
          local.set 9
          local.get 2
          i32.load offset=12
          local.get 4
          i32.sub
          local.set 12
          local.get 0
          i32.load8_u offset=48
          i32.const 255
          i32.xor
          i32.const 1
          i32.add
          local.set 3
          local.get 2
          i32.load offset=8
          local.set 4
          local.get 0
          i32.load offset=44
          local.set 5
          block  ;; label = @4
            local.get 6
            local.get 11
            i32.ne
            br_if 0 (;@4;)
            local.get 4
            local.get 1
            i32.load offset=12
            i32.ne
            br_if 0 (;@4;)
            loop  ;; label = @5
              local.get 10
              local.set 1
              local.get 7
              local.set 4
              local.get 9
              local.set 0
              loop  ;; label = @6
                local.get 0
                i32.load8_s
                local.tee 6
                i32.const 255
                i32.and
                local.set 2
                local.get 6
                i32.const 0
                i32.lt_s
                if  ;; label = @7
                  local.get 4
                  local.get 4
                  i32.load
                  local.tee 6
                  i32.const 8
                  i32.shr_u
                  i32.const 16711935
                  i32.and
                  local.get 3
                  i32.mul
                  i32.const -16711936
                  i32.and
                  local.get 5
                  i32.add
                  local.get 6
                  i32.const 16711935
                  i32.and
                  local.get 3
                  i32.mul
                  i32.const 8
                  i32.shr_u
                  i32.const 16711935
                  i32.and
                  i32.add
                  i32.store
                end
                local.get 2
                i32.const 64
                i32.and
                if  ;; label = @7
                  local.get 4
                  local.get 4
                  i32.load offset=4
                  local.tee 6
                  i32.const 8
                  i32.shr_u
                  i32.const 16711935
                  i32.and
                  local.get 3
                  i32.mul
                  i32.const -16711936
                  i32.and
                  local.get 5
                  i32.add
                  local.get 6
                  i32.const 16711935
                  i32.and
                  local.get 3
                  i32.mul
                  i32.const 8
                  i32.shr_u
                  i32.const 16711935
                  i32.and
                  i32.add
                  i32.store offset=4
                end
                local.get 2
                i32.const 32
                i32.and
                if  ;; label = @7
                  local.get 4
                  local.get 4
                  i32.load offset=8
                  local.tee 6
                  i32.const 8
                  i32.shr_u
                  i32.const 16711935
                  i32.and
                  local.get 3
                  i32.mul
                  i32.const -16711936
                  i32.and
                  local.get 5
                  i32.add
                  local.get 6
                  i32.const 16711935
                  i32.and
                  local.get 3
                  i32.mul
                  i32.const 8
                  i32.shr_u
                  i32.const 16711935
                  i32.and
                  i32.add
                  i32.store offset=8
                end
                local.get 2
                i32.const 16
                i32.and
                if  ;; label = @7
                  local.get 4
                  local.get 4
                  i32.load offset=12
                  local.tee 6
                  i32.const 8
                  i32.shr_u
                  i32.const 16711935
                  i32.and
                  local.get 3
                  i32.mul
                  i32.const -16711936
                  i32.and
                  local.get 5
                  i32.add
                  local.get 6
                  i32.const 16711935
                  i32.and
                  local.get 3
                  i32.mul
                  i32.const 8
                  i32.shr_u
                  i32.const 16711935
                  i32.and
                  i32.add
                  i32.store offset=12
                end
                local.get 2
                i32.const 8
                i32.and
                if  ;; label = @7
                  local.get 4
                  local.get 4
                  i32.load offset=16
                  local.tee 6
                  i32.const 8
                  i32.shr_u
                  i32.const 16711935
                  i32.and
                  local.get 3
                  i32.mul
                  i32.const -16711936
                  i32.and
                  local.get 5
                  i32.add
                  local.get 6
                  i32.const 16711935
                  i32.and
                  local.get 3
                  i32.mul
                  i32.const 8
                  i32.shr_u
                  i32.const 16711935
                  i32.and
                  i32.add
                  i32.store offset=16
                end
                local.get 2
                i32.const 4
                i32.and
                if  ;; label = @7
                  local.get 4
                  local.get 4
                  i32.load offset=20
                  local.tee 6
                  i32.const 8
                  i32.shr_u
                  i32.const 16711935
                  i32.and
                  local.get 3
                  i32.mul
                  i32.const -16711936
                  i32.and
                  local.get 5
                  i32.add
                  local.get 6
                  i32.const 16711935
                  i32.and
                  local.get 3
                  i32.mul
                  i32.const 8
                  i32.shr_u
                  i32.const 16711935
                  i32.and
                  i32.add
                  i32.store offset=20
                end
                local.get 2
                i32.const 2
                i32.and
                if  ;; label = @7
                  local.get 4
                  local.get 4
                  i32.load offset=24
                  local.tee 6
                  i32.const 8
                  i32.shr_u
                  i32.const 16711935
                  i32.and
                  local.get 3
                  i32.mul
                  i32.const -16711936
                  i32.and
                  local.get 5
                  i32.add
                  local.get 6
                  i32.const 16711935
                  i32.and
                  local.get 3
                  i32.mul
                  i32.const 8
                  i32.shr_u
                  i32.const 16711935
                  i32.and
                  i32.add
                  i32.store offset=24
                end
                local.get 2
                i32.const 1
                i32.and
                if  ;; label = @7
                  local.get 4
                  local.get 4
                  i32.load offset=28
                  local.tee 2
                  i32.const 8
                  i32.shr_u
                  i32.const 16711935
                  i32.and
                  local.get 3
                  i32.mul
                  i32.const -16711936
                  i32.and
                  local.get 5
                  i32.add
                  local.get 2
                  i32.const 16711935
                  i32.and
                  local.get 3
                  i32.mul
                  i32.const 8
                  i32.shr_u
                  i32.const 16711935
                  i32.and
                  i32.add
                  i32.store offset=28
                end
                local.get 0
                i32.const 1
                i32.add
                local.set 0
                local.get 4
                i32.const 32
                i32.add
                local.set 4
                local.get 1
                i32.const 1
                i32.sub
                local.tee 1
                br_if 0 (;@6;)
              end
              local.get 7
              local.get 14
              i32.add
              local.set 7
              local.get 9
              local.get 10
              i32.add
              local.set 9
              local.get 12
              i32.const 1
              i32.sub
              local.tee 12
              br_if 0 (;@5;)
            end
            br 2 (;@2;)
          end
          i32.const 255
          local.get 8
          i32.const 7
          i32.and
          local.tee 0
          i32.shr_u
          local.set 16
          local.get 7
          local.get 0
          i32.const 2
          i32.shl
          i32.sub
          local.set 2
          i32.const 255
          i32.const 8
          local.get 4
          local.get 11
          i32.sub
          local.tee 4
          i32.const 7
          i32.and
          i32.sub
          i32.shl
          i32.const 254
          i32.and
          local.tee 1
          i32.const 255
          local.get 1
          select
          local.set 15
          i32.const 0
          i32.const -1
          local.get 0
          select
          local.get 8
          i32.const 7
          i32.add
          i32.const 3
          i32.shr_s
          i32.sub
          local.get 4
          i32.const 3
          i32.shr_s
          i32.add
          local.get 1
          i32.eqz
          i32.sub
          local.tee 11
          i32.const 0
          i32.ge_s
          if  ;; label = @4
            loop  ;; label = @5
              local.get 16
              local.get 9
              i32.load8_u
              local.tee 1
              i32.and
              local.tee 0
              i32.const 128
              i32.ge_u
              if  ;; label = @6
                local.get 2
                local.get 2
                i32.load
                local.tee 4
                i32.const 8
                i32.shr_u
                i32.const 16711935
                i32.and
                local.get 3
                i32.mul
                i32.const -16711936
                i32.and
                local.get 5
                i32.add
                local.get 4
                i32.const 16711935
                i32.and
                local.get 3
                i32.mul
                i32.const 8
                i32.shr_u
                i32.const 16711935
                i32.and
                i32.add
                i32.store
              end
              local.get 0
              i32.const 64
              i32.and
              if  ;; label = @6
                local.get 2
                local.get 2
                i32.load offset=4
                local.tee 4
                i32.const 8
                i32.shr_u
                i32.const 16711935
                i32.and
                local.get 3
                i32.mul
                i32.const -16711936
                i32.and
                local.get 5
                i32.add
                local.get 4
                i32.const 16711935
                i32.and
                local.get 3
                i32.mul
                i32.const 8
                i32.shr_u
                i32.const 16711935
                i32.and
                i32.add
                i32.store offset=4
              end
              local.get 0
              i32.const 32
              i32.and
              if  ;; label = @6
                local.get 2
                local.get 2
                i32.load offset=8
                local.tee 4
                i32.const 8
                i32.shr_u
                i32.const 16711935
                i32.and
                local.get 3
                i32.mul
                i32.const -16711936
                i32.and
                local.get 5
                i32.add
                local.get 4
                i32.const 16711935
                i32.and
                local.get 3
                i32.mul
                i32.const 8
                i32.shr_u
                i32.const 16711935
                i32.and
                i32.add
                i32.store offset=8
              end
              local.get 0
              i32.const 16
              i32.and
              if  ;; label = @6
                local.get 2
                local.get 2
                i32.load offset=12
                local.tee 4
                i32.const 8
                i32.shr_u
                i32.const 16711935
                i32.and
                local.get 3
                i32.mul
                i32.const -16711936
                i32.and
                local.get 5
                i32.add
                local.get 4
                i32.const 16711935
                i32.and
                local.get 3
                i32.mul
                i32.const 8
                i32.shr_u
                i32.const 16711935
                i32.and
                i32.add
                i32.store offset=12
              end
              local.get 0
              i32.const 8
              i32.and
              if  ;; label = @6
                local.get 2
                local.get 2
                i32.load offset=16
                local.tee 4
                i32.const 8
                i32.shr_u
                i32.const 16711935
                i32.and
                local.get 3
                i32.mul
                i32.const -16711936
                i32.and
                local.get 5
                i32.add
                local.get 4
                i32.const 16711935
                i32.and
                local.get 3
                i32.mul
                i32.const 8
                i32.shr_u
                i32.const 16711935
                i32.and
                i32.add
                i32.store offset=16
              end
              local.get 0
              i32.const 4
              i32.and
              if  ;; label = @6
                local.get 2
                local.get 2
                i32.load offset=20
                local.tee 4
                i32.const 8
                i32.shr_u
                i32.const 16711935
                i32.and
                local.get 3
                i32.mul
                i32.const -16711936
                i32.and
                local.get 5
                i32.add
                local.get 4
                i32.const 16711935
                i32.and
                local.get 3
                i32.mul
                i32.const 8
                i32.shr_u
                i32.const 16711935
                i32.and
                i32.add
                i32.store offset=20
              end
              local.get 0
              i32.const 2
              i32.and
              if  ;; label = @6
                local.get 2
                local.get 2
                i32.load offset=24
                local.tee 0
                i32.const 8
                i32.shr_u
                i32.const 16711935
                i32.and
                local.get 3
                i32.mul
                i32.const -16711936
                i32.and
                local.get 5
                i32.add
                local.get 0
                i32.const 16711935
                i32.and
                local.get 3
                i32.mul
                i32.const 8
                i32.shr_u
                i32.const 16711935
                i32.and
                i32.add
                i32.store offset=24
              end
              local.get 1
              i32.const 1
              i32.and
              if  ;; label = @6
                local.get 2
                local.get 2
                i32.load offset=28
                local.tee 0
                i32.const 8
                i32.shr_u
                i32.const 16711935
                i32.and
                local.get 3
                i32.mul
                i32.const -16711936
                i32.and
                local.get 5
                i32.add
                local.get 0
                i32.const 16711935
                i32.and
                local.get 3
                i32.mul
                i32.const 8
                i32.shr_u
                i32.const 16711935
                i32.and
                i32.add
                i32.store offset=28
              end
              local.get 9
              i32.const 1
              i32.add
              local.set 1
              local.get 2
              i32.const 32
              i32.add
              local.set 7
              local.get 2
              local.set 4
              local.get 11
              local.tee 6
              if  ;; label = @6
                loop  ;; label = @7
                  local.get 7
                  local.set 0
                  local.get 1
                  i32.load8_s
                  local.tee 8
                  i32.const 255
                  i32.and
                  local.set 7
                  local.get 8
                  i32.const 0
                  i32.lt_s
                  if  ;; label = @8
                    local.get 0
                    local.get 0
                    i32.load
                    local.tee 8
                    i32.const 8
                    i32.shr_u
                    i32.const 16711935
                    i32.and
                    local.get 3
                    i32.mul
                    i32.const -16711936
                    i32.and
                    local.get 5
                    i32.add
                    local.get 8
                    i32.const 16711935
                    i32.and
                    local.get 3
                    i32.mul
                    i32.const 8
                    i32.shr_u
                    i32.const 16711935
                    i32.and
                    i32.add
                    i32.store
                  end
                  local.get 7
                  i32.const 64
                  i32.and
                  if  ;; label = @8
                    local.get 4
                    local.get 4
                    i32.load offset=36
                    local.tee 8
                    i32.const 8
                    i32.shr_u
                    i32.const 16711935
                    i32.and
                    local.get 3
                    i32.mul
                    i32.const -16711936
                    i32.and
                    local.get 5
                    i32.add
                    local.get 8
                    i32.const 16711935
                    i32.and
                    local.get 3
                    i32.mul
                    i32.const 8
                    i32.shr_u
                    i32.const 16711935
                    i32.and
                    i32.add
                    i32.store offset=36
                  end
                  local.get 7
                  i32.const 32
                  i32.and
                  if  ;; label = @8
                    local.get 4
                    local.get 4
                    i32.load offset=40
                    local.tee 8
                    i32.const 8
                    i32.shr_u
                    i32.const 16711935
                    i32.and
                    local.get 3
                    i32.mul
                    i32.const -16711936
                    i32.and
                    local.get 5
                    i32.add
                    local.get 8
                    i32.const 16711935
                    i32.and
                    local.get 3
                    i32.mul
                    i32.const 8
                    i32.shr_u
                    i32.const 16711935
                    i32.and
                    i32.add
                    i32.store offset=40
                  end
                  local.get 7
                  i32.const 16
                  i32.and
                  if  ;; label = @8
                    local.get 4
                    local.get 4
                    i32.load offset=44
                    local.tee 8
                    i32.const 8
                    i32.shr_u
                    i32.const 16711935
                    i32.and
                    local.get 3
                    i32.mul
                    i32.const -16711936
                    i32.and
                    local.get 5
                    i32.add
                    local.get 8
                    i32.const 16711935
                    i32.and
                    local.get 3
                    i32.mul
                    i32.const 8
                    i32.shr_u
                    i32.const 16711935
                    i32.and
                    i32.add
                    i32.store offset=44
                  end
                  local.get 7
                  i32.const 8
                  i32.and
                  if  ;; label = @8
                    local.get 4
                    local.get 4
                    i32.load offset=48
                    local.tee 8
                    i32.const 8
                    i32.shr_u
                    i32.const 16711935
                    i32.and
                    local.get 3
                    i32.mul
                    i32.const -16711936
                    i32.and
                    local.get 5
                    i32.add
                    local.get 8
                    i32.const 16711935
                    i32.and
                    local.get 3
                    i32.mul
                    i32.const 8
                    i32.shr_u
                    i32.const 16711935
                    i32.and
                    i32.add
                    i32.store offset=48
                  end
                  local.get 7
                  i32.const 4
                  i32.and
                  if  ;; label = @8
                    local.get 4
                    local.get 4
                    i32.load offset=52
                    local.tee 8
                    i32.const 8
                    i32.shr_u
                    i32.const 16711935
                    i32.and
                    local.get 3
                    i32.mul
                    i32.const -16711936
                    i32.and
                    local.get 5
                    i32.add
                    local.get 8
                    i32.const 16711935
                    i32.and
                    local.get 3
                    i32.mul
                    i32.const 8
                    i32.shr_u
                    i32.const 16711935
                    i32.and
                    i32.add
                    i32.store offset=52
                  end
                  local.get 7
                  i32.const 2
                  i32.and
                  if  ;; label = @8
                    local.get 4
                    local.get 4
                    i32.load offset=56
                    local.tee 8
                    i32.const 8
                    i32.shr_u
                    i32.const 16711935
                    i32.and
                    local.get 3
                    i32.mul
                    i32.const -16711936
                    i32.and
                    local.get 5
                    i32.add
                    local.get 8
                    i32.const 16711935
                    i32.and
                    local.get 3
                    i32.mul
                    i32.const 8
                    i32.shr_u
                    i32.const 16711935
                    i32.and
                    i32.add
                    i32.store offset=56
                  end
                  local.get 7
                  i32.const 1
                  i32.and
                  if  ;; label = @8
                    local.get 4
                    local.get 4
                    i32.load offset=60
                    local.tee 4
                    i32.const 8
                    i32.shr_u
                    i32.const 16711935
                    i32.and
                    local.get 3
                    i32.mul
                    i32.const -16711936
                    i32.and
                    local.get 5
                    i32.add
                    local.get 4
                    i32.const 16711935
                    i32.and
                    local.get 3
                    i32.mul
                    i32.const 8
                    i32.shr_u
                    i32.const 16711935
                    i32.and
                    i32.add
                    i32.store offset=60
                  end
                  local.get 1
                  i32.const 1
                  i32.add
                  local.set 1
                  local.get 0
                  i32.const 32
                  i32.add
                  local.set 7
                  local.get 6
                  i32.const 1
                  i32.gt_s
                  local.get 6
                  i32.const 1
                  i32.sub
                  local.set 6
                  local.get 0
                  local.set 4
                  br_if 0 (;@7;)
                end
              end
              local.get 15
              local.get 1
              i32.load8_u
              i32.and
              local.tee 0
              i32.const 128
              i32.ge_u
              if  ;; label = @6
                local.get 7
                local.get 7
                i32.load
                local.tee 1
                i32.const 8
                i32.shr_u
                i32.const 16711935
                i32.and
                local.get 3
                i32.mul
                i32.const -16711936
                i32.and
                local.get 5
                i32.add
                local.get 1
                i32.const 16711935
                i32.and
                local.get 3
                i32.mul
                i32.const 8
                i32.shr_u
                i32.const 16711935
                i32.and
                i32.add
                i32.store
              end
              local.get 0
              i32.const 64
              i32.and
              if  ;; label = @6
                local.get 4
                local.get 4
                i32.load offset=36
                local.tee 1
                i32.const 8
                i32.shr_u
                i32.const 16711935
                i32.and
                local.get 3
                i32.mul
                i32.const -16711936
                i32.and
                local.get 5
                i32.add
                local.get 1
                i32.const 16711935
                i32.and
                local.get 3
                i32.mul
                i32.const 8
                i32.shr_u
                i32.const 16711935
                i32.and
                i32.add
                i32.store offset=36
              end
              local.get 0
              i32.const 32
              i32.and
              if  ;; label = @6
                local.get 4
                local.get 4
                i32.load offset=40
                local.tee 1
                i32.const 8
                i32.shr_u
                i32.const 16711935
                i32.and
                local.get 3
                i32.mul
                i32.const -16711936
                i32.and
                local.get 5
                i32.add
                local.get 1
                i32.const 16711935
                i32.and
                local.get 3
                i32.mul
                i32.const 8
                i32.shr_u
                i32.const 16711935
                i32.and
                i32.add
                i32.store offset=40
              end
              local.get 0
              i32.const 16
              i32.and
              if  ;; label = @6
                local.get 4
                local.get 4
                i32.load offset=44
                local.tee 1
                i32.const 8
                i32.shr_u
                i32.const 16711935
                i32.and
                local.get 3
                i32.mul
                i32.const -16711936
                i32.and
                local.get 5
                i32.add
                local.get 1
                i32.const 16711935
                i32.and
                local.get 3
                i32.mul
                i32.const 8
                i32.shr_u
                i32.const 16711935
                i32.and
                i32.add
                i32.store offset=44
              end
              local.get 0
              i32.const 8
              i32.and
              if  ;; label = @6
                local.get 4
                local.get 4
                i32.load offset=48
                local.tee 1
                i32.const 8
                i32.shr_u
                i32.const 16711935
                i32.and
                local.get 3
                i32.mul
                i32.const -16711936
                i32.and
                local.get 5
                i32.add
                local.get 1
                i32.const 16711935
                i32.and
                local.get 3
                i32.mul
                i32.const 8
                i32.shr_u
                i32.const 16711935
                i32.and
                i32.add
                i32.store offset=48
              end
              local.get 0
              i32.const 4
              i32.and
              if  ;; label = @6
                local.get 4
                local.get 4
                i32.load offset=52
                local.tee 1
                i32.const 8
                i32.shr_u
                i32.const 16711935
                i32.and
                local.get 3
                i32.mul
                i32.const -16711936
                i32.and
                local.get 5
                i32.add
                local.get 1
                i32.const 16711935
                i32.and
                local.get 3
                i32.mul
                i32.const 8
                i32.shr_u
                i32.const 16711935
                i32.and
                i32.add
                i32.store offset=52
              end
              local.get 0
              i32.const 2
              i32.and
              if  ;; label = @6
                local.get 4
                local.get 4
                i32.load offset=56
                local.tee 1
                i32.const 8
                i32.shr_u
                i32.const 16711935
                i32.and
                local.get 3
                i32.mul
                i32.const -16711936
                i32.and
                local.get 5
                i32.add
                local.get 1
                i32.const 16711935
                i32.and
                local.get 3
                i32.mul
                i32.const 8
                i32.shr_u
                i32.const 16711935
                i32.and
                i32.add
                i32.store offset=56
              end
              local.get 0
              i32.const 1
              i32.and
              if  ;; label = @6
                local.get 4
                local.get 4
                i32.load offset=60
                local.tee 0
                i32.const 8
                i32.shr_u
                i32.const 16711935
                i32.and
                local.get 3
                i32.mul
                i32.const -16711936
                i32.and
                local.get 5
                i32.add
                local.get 0
                i32.const 16711935
                i32.and
                local.get 3
                i32.mul
                i32.const 8
                i32.shr_u
                i32.const 16711935
                i32.and
                i32.add
                i32.store offset=60
              end
              local.get 2
              local.get 14
              i32.add
              local.set 2
              local.get 9
              local.get 10
              i32.add
              local.set 9
              local.get 12
              i32.const 1
              i32.sub
              local.tee 12
              br_if 0 (;@5;)
              br 3 (;@2;)
            end
            unreachable
          end
          local.get 15
          i32.const 1
          i32.and
          local.set 1
          local.get 15
          local.get 16
          i32.and
          local.set 4
          loop  ;; label = @4
            local.get 4
            local.get 9
            i32.load8_u
            local.tee 7
            i32.and
            local.tee 0
            i32.const 128
            i32.ge_u
            if  ;; label = @5
              local.get 2
              local.get 2
              i32.load
              local.tee 6
              i32.const 8
              i32.shr_u
              i32.const 16711935
              i32.and
              local.get 3
              i32.mul
              i32.const -16711936
              i32.and
              local.get 5
              i32.add
              local.get 6
              i32.const 16711935
              i32.and
              local.get 3
              i32.mul
              i32.const 8
              i32.shr_u
              i32.const 16711935
              i32.and
              i32.add
              i32.store
            end
            local.get 0
            i32.const 64
            i32.and
            if  ;; label = @5
              local.get 2
              local.get 2
              i32.load offset=4
              local.tee 6
              i32.const 8
              i32.shr_u
              i32.const 16711935
              i32.and
              local.get 3
              i32.mul
              i32.const -16711936
              i32.and
              local.get 5
              i32.add
              local.get 6
              i32.const 16711935
              i32.and
              local.get 3
              i32.mul
              i32.const 8
              i32.shr_u
              i32.const 16711935
              i32.and
              i32.add
              i32.store offset=4
            end
            local.get 0
            i32.const 32
            i32.and
            if  ;; label = @5
              local.get 2
              local.get 2
              i32.load offset=8
              local.tee 6
              i32.const 8
              i32.shr_u
              i32.const 16711935
              i32.and
              local.get 3
              i32.mul
              i32.const -16711936
              i32.and
              local.get 5
              i32.add
              local.get 6
              i32.const 16711935
              i32.and
              local.get 3
              i32.mul
              i32.const 8
              i32.shr_u
              i32.const 16711935
              i32.and
              i32.add
              i32.store offset=8
            end
            local.get 0
            i32.const 16
            i32.and
            if  ;; label = @5
              local.get 2
              local.get 2
              i32.load offset=12
              local.tee 6
              i32.const 8
              i32.shr_u
              i32.const 16711935
              i32.and
              local.get 3
              i32.mul
              i32.const -16711936
              i32.and
              local.get 5
              i32.add
              local.get 6
              i32.const 16711935
              i32.and
              local.get 3
              i32.mul
              i32.const 8
              i32.shr_u
              i32.const 16711935
              i32.and
              i32.add
              i32.store offset=12
            end
            local.get 0
            i32.const 8
            i32.and
            if  ;; label = @5
              local.get 2
              local.get 2
              i32.load offset=16
              local.tee 6
              i32.const 8
              i32.shr_u
              i32.const 16711935
              i32.and
              local.get 3
              i32.mul
              i32.const -16711936
              i32.and
              local.get 5
              i32.add
              local.get 6
              i32.const 16711935
              i32.and
              local.get 3
              i32.mul
              i32.const 8
              i32.shr_u
              i32.const 16711935
              i32.and
              i32.add
              i32.store offset=16
            end
            local.get 0
            i32.const 4
            i32.and
            if  ;; label = @5
              local.get 2
              local.get 2
              i32.load offset=20
              local.tee 6
              i32.const 8
              i32.shr_u
              i32.const 16711935
              i32.and
              local.get 3
              i32.mul
              i32.const -16711936
              i32.and
              local.get 5
              i32.add
              local.get 6
              i32.const 16711935
              i32.and
              local.get 3
              i32.mul
              i32.const 8
              i32.shr_u
              i32.const 16711935
              i32.and
              i32.add
              i32.store offset=20
            end
            local.get 0
            i32.const 2
            i32.and
            if  ;; label = @5
              local.get 2
              local.get 2
              i32.load offset=24
              local.tee 0
              i32.const 8
              i32.shr_u
              i32.const 16711935
              i32.and
              local.get 3
              i32.mul
              i32.const -16711936
              i32.and
              local.get 5
              i32.add
              local.get 0
              i32.const 16711935
              i32.and
              local.get 3
              i32.mul
              i32.const 8
              i32.shr_u
              i32.const 16711935
              i32.and
              i32.add
              i32.store offset=24
            end
            local.get 1
            local.get 7
            i32.and
            if  ;; label = @5
              local.get 2
              local.get 2
              i32.load offset=28
              local.tee 0
              i32.const 8
              i32.shr_u
              i32.const 16711935
              i32.and
              local.get 3
              i32.mul
              i32.const -16711936
              i32.and
              local.get 5
              i32.add
              local.get 0
              i32.const 16711935
              i32.and
              local.get 3
              i32.mul
              i32.const 8
              i32.shr_u
              i32.const 16711935
              i32.and
              i32.add
              i32.store offset=28
            end
            local.get 2
            local.get 14
            i32.add
            local.set 2
            local.get 9
            local.get 10
            i32.add
            local.set 9
            local.get 12
            i32.const 1
            i32.sub
            local.tee 12
            br_if 0 (;@4;)
          end
          br 1 (;@2;)
        end
        i32.const 909784
        i32.const 2
        i32.const 3
        local.get 0
        i32.load offset=44
        i32.const 24
        i32.shr_u
        local.tee 6
        i32.const 255
        i32.eq
        select
        local.tee 4
        i32.const 2
        i32.shl
        i32.const 913244
        i32.add
        local.get 4
        i32.const 2
        i32.eq
        select
        i32.load
        local.set 11
        local.get 0
        i32.load offset=12
        local.get 2
        i32.load offset=4
        local.tee 7
        local.get 0
        i32.load offset=16
        i32.mul
        i32.add
        local.get 2
        i32.load
        local.tee 10
        i32.const 2
        i32.shl
        i32.add
        local.set 9
        local.get 1
        i32.load
        local.get 1
        i32.load offset=20
        local.get 7
        local.get 1
        i32.load offset=8
        i32.sub
        i32.mul
        i32.add
        local.get 10
        local.get 1
        i32.load offset=4
        i32.sub
        i32.const 2
        i32.shl
        i32.add
        local.set 4
        local.get 2
        i32.load offset=12
        local.get 7
        i32.sub
        local.set 7
        local.get 2
        i32.load offset=8
        local.get 10
        i32.sub
        local.set 2
        loop  ;; label = @3
          local.get 9
          local.get 4
          local.get 2
          local.get 6
          local.get 11
          call_indirect (type 6)
          local.get 4
          local.get 1
          i32.load offset=20
          i32.add
          local.set 4
          local.get 9
          local.get 0
          i32.load offset=16
          i32.add
          local.set 9
          local.get 7
          i32.const 1
          i32.gt_s
          local.get 7
          i32.const 1
          i32.sub
          local.set 7
          br_if 0 (;@3;)
        end
      end
      local.get 13
      i32.const 16
      i32.add
      global.set 0
      return
    end
    local.get 13
    i32.const 1573
    i32.store offset=4
    local.get 13
    i32.const 45186
    i32.store
    i32.const 125707
    local.get 13
    call $fn_231
    unreachable)
  ;; Function 10949
  ;; Public source: SkARGB32_Blitter::blitAntiV2(int, int, unsigned int, unsigned int) | src/core/SkBlitter_ARGB32.cpp | match: exact
  ;; Initial table slot: 1003
  (func $fn_10949 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32)
    local.get 0
    i32.load offset=12
    local.get 0
    i32.load offset=16
    local.tee 6
    local.get 2
    i32.mul
    i32.add
    local.get 1
    i32.const 2
    i32.shl
    i32.add
    local.tee 1
    i32.const 65535
    local.get 3
    i32.const 1
    i32.add
    local.tee 2
    local.get 0
    i32.load offset=44
    local.tee 3
    i32.const 24
    i32.shr_u
    i32.mul
    i32.sub
    local.tee 5
    i32.const 8
    i32.shr_u
    local.get 5
    i32.add
    i32.const 8
    i32.shr_u
    local.tee 5
    local.get 1
    i32.load
    local.tee 7
    i32.const 16711935
    i32.and
    i32.mul
    local.get 3
    i32.const 16711935
    i32.and
    local.get 2
    i32.mul
    i32.add
    i32.const 8
    i32.shr_u
    i32.const 16711935
    i32.and
    local.get 5
    local.get 7
    i32.const 8
    i32.shr_u
    i32.const 16711935
    i32.and
    i32.mul
    local.get 3
    i32.const 8
    i32.shr_u
    i32.const 16711935
    i32.and
    local.get 2
    i32.mul
    i32.add
    i32.const -16711936
    i32.and
    i32.or
    i32.store
    local.get 1
    local.get 6
    i32.add
    local.tee 2
    i32.const 65535
    local.get 4
    i32.const 1
    i32.add
    local.tee 1
    local.get 0
    i32.load offset=44
    local.tee 0
    i32.const 24
    i32.shr_u
    i32.mul
    i32.sub
    local.tee 3
    i32.const 8
    i32.shr_u
    local.get 3
    i32.add
    i32.const 8
    i32.shr_u
    local.tee 3
    local.get 2
    i32.load
    local.tee 2
    i32.const 16711935
    i32.and
    i32.mul
    local.get 0
    i32.const 16711935
    i32.and
    local.get 1
    i32.mul
    i32.add
    i32.const 8
    i32.shr_u
    i32.const 16711935
    i32.and
    local.get 3
    local.get 2
    i32.const 8
    i32.shr_u
    i32.const 16711935
    i32.and
    i32.mul
    local.get 0
    i32.const 8
    i32.shr_u
    i32.const 16711935
    i32.and
    local.get 1
    i32.mul
    i32.add
    i32.const -16711936
    i32.and
    i32.or
    i32.store)
  ;; Function 10950
  ;; Public source: SkARGB32_Blitter::blitAntiH2(int, int, unsigned int, unsigned int) | src/core/SkBlitter_ARGB32.cpp | match: exact
  ;; Initial table slot: 1002
  (func $fn_10950 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32)
    local.get 0
    i32.load offset=12
    local.get 0
    i32.load offset=16
    local.get 2
    i32.mul
    i32.add
    local.get 1
    i32.const 2
    i32.shl
    i32.add
    local.tee 1
    i32.const 65535
    local.get 3
    i32.const 1
    i32.add
    local.tee 2
    local.get 0
    i32.load offset=44
    local.tee 3
    i32.const 24
    i32.shr_u
    i32.mul
    i32.sub
    local.tee 5
    i32.const 8
    i32.shr_u
    local.get 5
    i32.add
    i32.const 8
    i32.shr_u
    local.tee 5
    local.get 1
    i32.load
    local.tee 6
    i32.const 16711935
    i32.and
    i32.mul
    local.get 3
    i32.const 16711935
    i32.and
    local.get 2
    i32.mul
    i32.add
    i32.const 8
    i32.shr_u
    i32.const 16711935
    i32.and
    local.get 5
    local.get 6
    i32.const 8
    i32.shr_u
    i32.const 16711935
    i32.and
    i32.mul
    local.get 3
    i32.const 8
    i32.shr_u
    i32.const 16711935
    i32.and
    local.get 2
    i32.mul
    i32.add
    i32.const -16711936
    i32.and
    i32.or
    i32.store
    local.get 1
    i32.const 65535
    local.get 4
    i32.const 1
    i32.add
    local.tee 2
    local.get 0
    i32.load offset=44
    local.tee 0
    i32.const 24
    i32.shr_u
    i32.mul
    i32.sub
    local.tee 3
    i32.const 8
    i32.shr_u
    local.get 3
    i32.add
    i32.const 8
    i32.shr_u
    local.tee 3
    local.get 1
    i32.load offset=4
    local.tee 1
    i32.const 16711935
    i32.and
    i32.mul
    local.get 0
    i32.const 16711935
    i32.and
    local.get 2
    i32.mul
    i32.add
    i32.const 8
    i32.shr_u
    i32.const 16711935
    i32.and
    local.get 3
    local.get 1
    i32.const 8
    i32.shr_u
    i32.const 16711935
    i32.and
    i32.mul
    local.get 0
    i32.const 8
    i32.shr_u
    i32.const 16711935
    i32.and
    local.get 2
    i32.mul
    i32.add
    i32.const -16711936
    i32.and
    i32.or
    i32.store offset=4)
  ;; Function 10951
  ;; Public source: SkARGB32_Blitter::blitAntiH(int, int, unsigned char const*, short const*) | src/core/SkBlitter_ARGB32.cpp | match: exact
  ;; Initial table slot: 998
  (func $fn_10951 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load8_u offset=48
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      i32.load16_s
      local.tee 5
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=12
      local.get 0
      i32.load offset=16
      local.get 2
      i32.mul
      i32.add
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      local.set 2
      loop  ;; label = @2
        local.get 5
        i32.const 65535
        i32.and
        local.set 1
        local.get 3
        i32.load8_u
        local.tee 5
        if  ;; label = @3
          local.get 2
          local.get 1
          local.get 5
          i32.const 1
          i32.add
          local.tee 5
          local.get 0
          i32.load offset=44
          local.tee 6
          i32.const 16711935
          i32.and
          i32.mul
          i32.const 8
          i32.shr_u
          i32.const 16711935
          i32.and
          local.get 6
          i32.const 8
          i32.shr_u
          i32.const 16711935
          i32.and
          local.get 5
          i32.mul
          i32.const -16711936
          i32.and
          i32.or
          call $fn_2672
        end
        local.get 1
        local.get 3
        i32.add
        local.set 3
        local.get 2
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        local.set 2
        local.get 4
        local.get 1
        i32.const 1
        i32.shl
        i32.add
        local.tee 4
        i32.load16_s
        local.tee 5
        i32.const 0
        i32.gt_s
        br_if 0 (;@2;)
      end
    end)
  ;; Function 10952
  ;; Public source: SkARGB32_Blitter::blitH(int, int, int) | src/core/SkBlitter_ARGB32.cpp | match: exact
  ;; Initial table slot: 997
  (func $fn_10952 (type 6) (param i32 i32 i32 i32)
    local.get 0
    i32.load offset=12
    local.get 0
    i32.load offset=16
    local.get 2
    i32.mul
    i32.add
    local.get 1
    i32.const 2
    i32.shl
    i32.add
    local.get 3
    local.get 0
    i32.load offset=44
    call $fn_2672)
  ;; Function 10953
  ;; Public source: blit_row_s32a_blend(unsigned int*, unsigned int const*, int, unsigned int) | src/core/SkBlitRow_D32.cpp | match: exact
  ;; Initial table slot: 986
  (func $fn_10953 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 v128 v128 v128 v128)
    block  ;; label = @1
      local.get 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 3
      i32.const 1
      i32.add
      local.set 4
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.const 4
          i32.lt_u
          br_if 0 (;@3;)
          local.get 1
          local.get 2
          i32.const 2
          i32.shl
          local.tee 3
          i32.add
          local.get 0
          i32.gt_u
          local.get 1
          local.get 0
          local.get 3
          i32.add
          i32.lt_u
          i32.and
          br_if 0 (;@3;)
          local.get 2
          i32.const 3
          i32.and
          local.set 5
          local.get 1
          local.get 2
          i32.const 2147483644
          i32.and
          local.tee 8
          i32.const 2
          i32.shl
          local.tee 3
          i32.add
          local.set 6
          local.get 0
          local.get 3
          i32.add
          local.set 3
          local.get 4
          i32x4.splat
          local.set 11
          loop  ;; label = @4
            local.get 0
            local.get 7
            i32.const 2
            i32.shl
            local.tee 9
            i32.add
            local.tee 10
            v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
            local.get 1
            local.get 9
            i32.add
            v128.load align=4
            local.tee 13
            i32.const 24
            i32x4.shr_u
            local.get 11
            i32x4.mul
            i32x4.sub
            local.tee 12
            i32.const 8
            i32x4.shr_u
            local.get 12
            i32x4.add
            i32.const 8
            i32x4.shr_u
            local.tee 12
            local.get 10
            v128.load align=4
            local.tee 14
            v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
            v128.and
            i32x4.mul
            local.get 13
            v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
            v128.and
            local.get 11
            i32x4.mul
            i32x4.add
            i32.const 8
            i32x4.shr_u
            v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
            v128.and
            local.get 12
            local.get 14
            i32.const 8
            i32x4.shr_u
            v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
            v128.and
            i32x4.mul
            local.get 13
            i32.const 8
            i32x4.shr_u
            v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
            v128.and
            local.get 11
            i32x4.mul
            i32x4.add
            v128.const i32x4 0xff00ff00 0xff00ff00 0xff00ff00 0xff00ff00
            v128.and
            v128.or
            v128.store align=4
            local.get 7
            i32.const 4
            i32.add
            local.tee 7
            local.get 8
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 2
          local.get 8
          i32.eq
          br_if 2 (;@1;)
          br 1 (;@2;)
        end
        local.get 0
        local.set 3
        local.get 2
        local.set 5
        local.get 1
        local.set 6
      end
      loop  ;; label = @2
        local.get 3
        i32.const 65535
        local.get 6
        i32.load
        local.tee 0
        i32.const 24
        i32.shr_u
        local.get 4
        i32.mul
        i32.sub
        local.tee 1
        i32.const 8
        i32.shr_u
        local.get 1
        i32.add
        i32.const 8
        i32.shr_u
        local.tee 1
        local.get 3
        i32.load
        local.tee 2
        i32.const 16711935
        i32.and
        i32.mul
        local.get 0
        i32.const 16711935
        i32.and
        local.get 4
        i32.mul
        i32.add
        i32.const 8
        i32.shr_u
        i32.const 16711935
        i32.and
        local.get 1
        local.get 2
        i32.const 8
        i32.shr_u
        i32.const 16711935
        i32.and
        i32.mul
        local.get 0
        i32.const 8
        i32.shr_u
        i32.const 16711935
        i32.and
        local.get 4
        i32.mul
        i32.add
        i32.const -16711936
        i32.and
        i32.or
        i32.store
        local.get 3
        i32.const 4
        i32.add
        local.set 3
        local.get 6
        i32.const 4
        i32.add
        local.set 6
        local.get 5
        i32.const 1
        i32.gt_u
        local.get 5
        i32.const 1
        i32.sub
        local.set 5
        br_if 0 (;@2;)
      end
    end)
  ;; Function 10954
  ;; Public source: blit_row_s32_blend(unsigned int*, unsigned int const*, int, unsigned int) | src/core/SkBlitRow_D32.cpp | match: exact
  ;; Initial table slot: 985
  (func $fn_10954 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 v128 v128 v128 v128)
    block  ;; label = @1
      local.get 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      i32.const 255
      local.get 3
      i32.sub
      local.set 6
      local.get 3
      i32.const 1
      i32.add
      local.set 7
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.const 4
          i32.lt_u
          br_if 0 (;@3;)
          local.get 1
          local.get 2
          i32.const 2
          i32.shl
          local.tee 3
          i32.add
          local.get 0
          i32.gt_u
          local.get 1
          local.get 0
          local.get 3
          i32.add
          i32.lt_u
          i32.and
          br_if 0 (;@3;)
          local.get 2
          i32.const 3
          i32.and
          local.set 4
          local.get 1
          local.get 2
          i32.const 2147483644
          i32.and
          local.tee 9
          i32.const 2
          i32.shl
          local.tee 3
          i32.add
          local.set 5
          local.get 0
          local.get 3
          i32.add
          local.set 3
          local.get 6
          i32x4.splat
          local.set 12
          local.get 7
          i32x4.splat
          local.set 13
          loop  ;; label = @4
            local.get 0
            local.get 8
            i32.const 2
            i32.shl
            local.tee 10
            i32.add
            local.tee 11
            local.get 11
            v128.load align=4
            local.tee 14
            v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
            v128.and
            local.get 12
            i32x4.mul
            local.get 1
            local.get 10
            i32.add
            v128.load align=4
            local.tee 15
            v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
            v128.and
            local.get 13
            i32x4.mul
            i32x4.add
            i32.const 8
            i32x4.shr_u
            v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
            v128.and
            local.get 14
            i32.const 8
            i32x4.shr_u
            v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
            v128.and
            local.get 12
            i32x4.mul
            local.get 15
            i32.const 8
            i32x4.shr_u
            v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
            v128.and
            local.get 13
            i32x4.mul
            i32x4.add
            v128.const i32x4 0xff00ff00 0xff00ff00 0xff00ff00 0xff00ff00
            v128.and
            v128.or
            v128.store align=4
            local.get 8
            i32.const 4
            i32.add
            local.tee 8
            local.get 9
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 2
          local.get 9
          i32.eq
          br_if 2 (;@1;)
          br 1 (;@2;)
        end
        local.get 0
        local.set 3
        local.get 2
        local.set 4
        local.get 1
        local.set 5
      end
      loop  ;; label = @2
        local.get 3
        local.get 3
        i32.load
        local.tee 0
        i32.const 16711935
        i32.and
        local.get 6
        i32.mul
        local.get 5
        i32.load
        local.tee 1
        i32.const 16711935
        i32.and
        local.get 7
        i32.mul
        i32.add
        i32.const 8
        i32.shr_u
        i32.const 16711935
        i32.and
        local.get 0
        i32.const 8
        i32.shr_u
        i32.const 16711935
        i32.and
        local.get 6
        i32.mul
        local.get 1
        i32.const 8
        i32.shr_u
        i32.const 16711935
        i32.and
        local.get 7
        i32.mul
        i32.add
        i32.const -16711936
        i32.and
        i32.or
        i32.store
        local.get 3
        i32.const 4
        i32.add
        local.set 3
        local.get 5
        i32.const 4
        i32.add
        local.set 5
        local.get 4
        i32.const 1
        i32.gt_u
        local.get 4
        i32.const 1
        i32.sub
        local.set 4
        br_if 0 (;@2;)
      end
    end)
  ;; Function 10955
  ;; Initial table slot: 984
  (func $fn_10955 (type 6) (param i32 i32 i32 i32)
    local.get 2
    i32.const 2
    i32.shl
    local.tee 2
    if  ;; label = @1
      local.get 0
      local.get 1
      local.get 2
      memory.copy
    end)
  ;; Function 10956
  ;; Public source: SkRasterPipelineBlitter::Create(SkPixmap const&, SkPaint const&, SkRGBA4f<(SkAlphaType)3> const&, SkArenaAlloc*, SkRasterPipeline const&, bool, bool, SkShader const*)::$_3::__invoke(SkPixmap*, int, int, int, int, unsigned long long) | src/core/SkRasterPipelineBlitter.cpp | match: exact
  ;; Initial table slot: 983
  (func $fn_10956 (type 86) (param i32 i32 i32 i32 i32 i64)
    local.get 0
    i32.load
    local.get 0
    i32.load offset=4
    local.tee 0
    local.get 2
    i32.mul
    i32.add
    local.get 1
    i32.const 3
    i32.shl
    i32.add
    local.get 5
    local.get 3
    local.get 0
    local.get 4
    i32.const 909808
    i32.load
    call_indirect (type 155))
  ;; Function 10957
  ;; Public source: SkRasterPipelineBlitter::Create(SkPixmap const&, SkPaint const&, SkRGBA4f<(SkAlphaType)3> const&, SkArenaAlloc*, SkRasterPipeline const&, bool, bool, SkShader const*)::$_2::__invoke(SkPixmap*, int, int, int, int, unsigned long long) | src/core/SkRasterPipelineBlitter.cpp | match: exact
  ;; Initial table slot: 982
  (func $fn_10957 (type 86) (param i32 i32 i32 i32 i32 i64)
    local.get 0
    i32.load
    local.get 0
    i32.load offset=4
    local.tee 0
    local.get 2
    i32.mul
    i32.add
    local.get 1
    i32.const 2
    i32.shl
    i32.add
    local.get 5
    i32.wrap_i64
    local.get 3
    local.get 0
    local.get 4
    i32.const 909804
    i32.load
    call_indirect (type 9))
  ;; Function 10958
  ;; Public source: SkRasterPipelineBlitter::Create(SkPixmap const&, SkPaint const&, SkRGBA4f<(SkAlphaType)3> const&, SkArenaAlloc*, SkRasterPipeline const&, bool, bool, SkShader const*)::$_1::__invoke(SkPixmap*, int, int, int, int, unsigned long long) | src/core/SkRasterPipelineBlitter.cpp | match: exact
  ;; Initial table slot: 981
  (func $fn_10958 (type 86) (param i32 i32 i32 i32 i32 i64)
    local.get 0
    i32.load
    local.get 0
    i32.load offset=4
    local.tee 0
    local.get 2
    i32.mul
    i32.add
    local.get 1
    i32.const 1
    i32.shl
    i32.add
    local.get 5
    i32.wrap_i64
    i32.const 65535
    i32.and
    local.get 3
    local.get 0
    local.get 4
    i32.const 909800
    i32.load
    call_indirect (type 9))
  ;; Function 10959
  ;; Public source: SkRasterPipelineBlitter::Create(SkPixmap const&, SkPaint const&, SkRGBA4f<(SkAlphaType)3> const&, SkArenaAlloc*, SkRasterPipeline const&, bool, bool, SkShader const*)::$_0::__invoke(SkPixmap*, int, int, int, int, unsigned long long) | src/core/SkRasterPipelineBlitter.cpp | match: exact
  ;; Initial table slot: 980
  (func $fn_10959 (type 86) (param i32 i32 i32 i32 i32 i64)
    (local i32 i32 i32)
    local.get 0
    i32.load
    local.set 6
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 0
    i32.load offset=4
    call $via_image_encode_to_bytes_1209
    local.set 1
    block  ;; label = @1
      local.get 4
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      local.get 6
      i32.add
      local.set 2
      local.get 5
      i32.wrap_i64
      local.set 6
      block  ;; label = @2
        local.get 4
        i32.const 3
        i32.and
        local.tee 8
        i32.eqz
        if  ;; label = @3
          local.get 4
          local.set 1
          br 1 (;@2;)
        end
        local.get 4
        local.set 1
        loop  ;; label = @3
          local.get 3
          if  ;; label = @4
            local.get 2
            local.get 6
            local.get 3
            memory.fill
          end
          local.get 1
          i32.const 1
          i32.sub
          local.set 1
          local.get 2
          local.get 0
          i32.load offset=4
          i32.add
          local.set 2
          local.get 7
          i32.const 1
          i32.add
          local.tee 7
          local.get 8
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 4
      i32.const 4
      i32.lt_u
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 3
        i32.eqz
        local.tee 4
        i32.eqz
        if  ;; label = @3
          local.get 2
          local.get 6
          local.get 3
          memory.fill
        end
        local.get 2
        local.get 0
        i32.load offset=4
        i32.add
        local.set 2
        local.get 4
        i32.eqz
        if  ;; label = @3
          local.get 2
          local.get 6
          local.get 3
          memory.fill
        end
        local.get 2
        local.get 0
        i32.load offset=4
        i32.add
        local.set 2
        local.get 4
        i32.eqz
        if  ;; label = @3
          local.get 2
          local.get 6
          local.get 3
          memory.fill
        end
        local.get 2
        local.get 0
        i32.load offset=4
        i32.add
        local.set 2
        local.get 4
        i32.eqz
        if  ;; label = @3
          local.get 2
          local.get 6
          local.get 3
          memory.fill
        end
        local.get 2
        local.get 0
        i32.load offset=4
        i32.add
        local.set 2
        local.get 1
        i32.const 5
        i32.sub
        local.get 1
        i32.const 4
        i32.sub
        local.set 1
        i32.const -2
        i32.lt_u
        br_if 0 (;@2;)
      end
    end)
  ;; Function 10960
  ;; Initial table slot: 971
  (func $fn_10960 (type 0) (param i32)
    local.get 0
    call $fn_3614
    call $free)
  ;; Function 10961
  ;; Initial table slot: 979
  (func $fn_10961 (type 2) (param i32 i32)
    (local i32 i32 i32 i64)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load8_u offset=168
        i32.const 1
        i32.eq
        if  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.load8_u offset=200
            i32.eqz
            if  ;; label = @5
              local.get 2
              i32.const 8
              i32.add
              local.tee 3
              i32.const 1
              i32.const 1
              local.get 1
              i32.load offset=24
              local.get 1
              i32.load offset=28
              call $via_image_encode_to_bytes_560
              local.get 2
              i32.const 52
              i32.add
              local.tee 4
              i32.const 1
              i32.const 1
              i32.const 18
              i32.const 3
              call $via_image_encode_to_bytes_560
              local.get 3
              local.get 2
              i32.const 72
              i32.add
              i32.const 8
              local.get 4
              local.get 1
              i32.const 172
              i32.add
              i32.const 16
              call $via_image_encode_to_bytes_1143
              i32.eqz
              br_if 1 (;@4;)
              local.get 3
              i32.load offset=4
              local.tee 3
              i32.const 30
              i32.ge_u
              if  ;; label = @6
                unreachable
              end
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 3
                        i32.const 2
                        i32.shl
                        i32.const 129996
                        i32.add
                        i32.load
                        i32.const 1
                        i32.sub
                        br_table 0 (;@10;) 1 (;@9;) 6 (;@4;) 2 (;@8;) 6 (;@4;) 6 (;@4;) 6 (;@4;) 3 (;@7;) 6 (;@4;)
                      end
                      local.get 2
                      i64.load8_u offset=72
                      local.set 5
                      local.get 1
                      i32.load8_u offset=200
                      i32.eqz
                      if  ;; label = @10
                        local.get 1
                        i32.const 1
                        i32.store8 offset=200
                      end
                      br 3 (;@6;)
                    end
                    local.get 2
                    i64.load16_u offset=72
                    local.set 5
                    local.get 1
                    i32.load8_u offset=200
                    i32.eqz
                    if  ;; label = @9
                      local.get 1
                      i32.const 1
                      i32.store8 offset=200
                    end
                    br 2 (;@6;)
                  end
                  local.get 2
                  i64.load32_u offset=72
                  local.set 5
                  local.get 1
                  i32.load8_u offset=200
                  i32.eqz
                  if  ;; label = @8
                    local.get 1
                    i32.const 1
                    i32.store8 offset=200
                  end
                  br 1 (;@6;)
                end
                local.get 2
                i64.load offset=72
                local.set 5
                local.get 1
                i32.const 1
                i32.store8 offset=200
              end
              local.get 1
              local.get 5
              i64.store offset=192
              local.get 2
              i32.const 52
              i32.add
              call $fn_211
              drop
              local.get 2
              i32.const 8
              i32.add
              call $fn_211
              drop
            end
            local.get 2
            local.get 1
            i64.load offset=12 align=4
            i64.store offset=8
            local.get 2
            i32.const 16
            i32.add
            local.set 3
            local.get 1
            i32.load offset=20
            local.tee 4
            if  ;; label = @5
              local.get 4
              i32.const 1
              i32.atomic.rmw.add
              drop
            end
            local.get 3
            local.get 4
            i32.store
            local.get 3
            local.get 1
            i64.load offset=24 align=4
            i64.store offset=4 align=4
            local.get 2
            local.get 1
            i64.load offset=32
            i64.store offset=28 align=4
            local.get 1
            i32.load8_u offset=200
            i32.eqz
            br_if 3 (;@1;)
            local.get 2
            local.get 1
            i64.load offset=192
            i64.store offset=40
            local.get 0
            local.get 2
            i64.load offset=8
            i64.store
            local.get 3
            i32.load
            local.set 1
            local.get 3
            i32.const 0
            i32.store
            local.get 0
            i32.const 8
            i32.add
            local.tee 4
            local.get 1
            i32.store
            local.get 4
            local.get 3
            i64.load offset=4 align=4
            i64.store offset=4 align=4
            local.get 0
            local.get 2
            i64.load offset=28 align=4
            i64.store offset=20 align=4
            local.get 2
            i64.load offset=40
            local.set 5
            local.get 0
            i32.const 1
            i32.store8 offset=40
            local.get 0
            local.get 5
            i64.store offset=32
            local.get 3
            call $fn_211
            drop
            br 2 (;@2;)
          end
          local.get 2
          i32.const 52
          i32.add
          call $fn_211
          drop
          local.get 2
          i32.const 8
          i32.add
          call $fn_211
          drop
        end
        local.get 1
        i32.const 0
        i32.store8 offset=168
        local.get 0
        i32.const 0
        i32.store8 offset=40
        local.get 0
        i32.const 0
        i32.store8
      end
      local.get 2
      i32.const 80
      i32.add
      global.set 0
      return
    end
    call $fn_237
    unreachable)
  ;; Function 10962
  ;; Public source: SkRasterPipelineBlitter::blitV(int, int, int, unsigned char) | src/core/SkRasterPipelineBlitter.cpp | match: exact
  ;; Initial table slot: 974
  (func $fn_10962 (type 9) (param i32 i32 i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    local.get 4
    i32.store8 offset=47
    local.get 5
    local.get 1
    i32.store offset=28
    local.get 5
    local.get 1
    i32.const 1
    i32.add
    i32.store offset=36
    local.get 5
    local.get 2
    i32.store offset=32
    local.get 5
    local.get 2
    local.get 3
    i32.add
    i32.store offset=40
    local.get 5
    local.get 5
    i64.load offset=36 align=4
    i64.store offset=12 align=4
    local.get 5
    local.get 5
    i64.load offset=28 align=4
    i64.store offset=4 align=4
    local.get 5
    i32.const 1
    i32.store8 offset=24
    local.get 5
    i32.const 0
    i32.store offset=20
    local.get 5
    local.get 5
    i32.const 47
    i32.add
    i32.store
    local.get 0
    local.get 5
    local.get 5
    i32.const 28
    i32.add
    call $fn_2673
    local.get 5
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 10963
  ;; Public source: SkRasterPipelineBlitter::blitAntiV2(int, int, unsigned int, unsigned int) | src/core/SkRasterPipelineBlitter.cpp | match: exact
  ;; Initial table slot: 978
  (func $fn_10963 (type 9) (param i32 i32 i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    local.get 1
    i32.store offset=32
    local.get 5
    local.get 1
    i32.const 1
    i32.add
    i32.store offset=40
    local.get 5
    local.get 2
    i32.store offset=36
    local.get 5
    local.get 2
    i32.const 2
    i32.add
    i32.store offset=44
    local.get 5
    local.get 4
    i32.store8 offset=31
    local.get 5
    local.get 3
    i32.store8 offset=30
    local.get 5
    local.get 5
    i64.load offset=40 align=4
    i64.store offset=12 align=4
    local.get 5
    local.get 5
    i64.load offset=32 align=4
    i64.store offset=4 align=4
    local.get 5
    i32.const 1
    i32.store8 offset=24
    local.get 5
    i32.const 1
    i32.store offset=20
    local.get 5
    local.get 5
    i32.const 30
    i32.add
    i32.store
    local.get 0
    local.get 5
    local.get 5
    i32.const 32
    i32.add
    call $fn_2673
    local.get 5
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 10964
  ;; Public source: SkRasterPipelineBlitter::blitAntiH2(int, int, unsigned int, unsigned int) | src/core/SkRasterPipelineBlitter.cpp | match: exact
  ;; Initial table slot: 977
  (func $fn_10964 (type 9) (param i32 i32 i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    local.get 1
    i32.store offset=32
    local.get 5
    local.get 1
    i32.const 2
    i32.add
    i32.store offset=40
    local.get 5
    local.get 2
    i32.store offset=36
    local.get 5
    local.get 2
    i32.const 1
    i32.add
    i32.store offset=44
    local.get 5
    local.get 4
    i32.store8 offset=31
    local.get 5
    local.get 3
    i32.store8 offset=30
    local.get 5
    local.get 5
    i64.load offset=40 align=4
    i64.store offset=12 align=4
    local.get 5
    local.get 5
    i64.load offset=32 align=4
    i64.store offset=4 align=4
    local.get 5
    i32.const 1
    i32.store8 offset=24
    local.get 5
    i32.const 2
    i32.store offset=20
    local.get 5
    local.get 5
    i32.const 30
    i32.add
    i32.store
    local.get 0
    local.get 5
    local.get 5
    i32.const 32
    i32.add
    call $fn_2673
    local.get 5
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 10965
  ;; Public source: SkRasterPipelineBlitter::blitAntiH(int, int, unsigned char const*, short const*) | src/core/SkRasterPipelineBlitter.cpp | match: exact
  ;; Initial table slot: 973
  (func $fn_10965 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 96
    i32.sub
    local.tee 7
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=296
      br_if 0 (;@1;)
      local.get 7
      i32.const 32
      i32.add
      local.tee 5
      local.get 0
      i32.load offset=40
      i32.store
      local.get 5
      i64.const 17179869184
      i64.store offset=48 align=4
      local.get 5
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=4 align=4
      local.get 5
      local.get 5
      i32.const 20
      i32.add
      i32.store offset=44
      local.get 5
      local.get 0
      i32.const 44
      i32.add
      call $fn_763
      local.get 5
      local.get 0
      i32.const 20
      i32.add
      call $fn_1816
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load8_u offset=160
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=156
          i32.const 0
          call $fn_2489
          i32.eqz
          br_if 0 (;@3;)
          local.get 5
          i32.const 54
          local.get 0
          i32.const 376
          i32.add
          call $via_image_encode_to_bytes_227
          local.get 0
          i32.load offset=164
          local.tee 6
          if  ;; label = @4
            local.get 5
            i32.const 55
            local.get 6
            call $via_image_encode_to_bytes_227
          end
          local.get 5
          local.get 0
          i32.load offset=24
          local.get 0
          i32.const 208
          i32.add
          call $fn_1055
          local.get 0
          i32.load offset=28
          i32.const 3
          i32.eq
          if  ;; label = @4
            local.get 5
            i32.const 7
            i32.const 0
            call $via_image_encode_to_bytes_227
          end
          local.get 5
          local.get 0
          i32.const 100
          i32.add
          call $fn_763
          br 1 (;@2;)
        end
        local.get 5
        local.get 0
        i32.load offset=24
        local.get 0
        i32.const 208
        i32.add
        call $fn_1055
        local.get 0
        i32.load offset=28
        i32.const 3
        i32.eq
        if  ;; label = @3
          local.get 5
          i32.const 7
          i32.const 0
          call $via_image_encode_to_bytes_227
        end
        local.get 5
        local.get 0
        i32.const 100
        i32.add
        call $fn_763
        local.get 5
        i32.const 58
        local.get 0
        i32.const 376
        i32.add
        call $via_image_encode_to_bytes_227
        local.get 0
        i32.load offset=164
        local.tee 6
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        i32.const 59
        local.get 6
        call $via_image_encode_to_bytes_227
      end
      local.get 0
      i32.load offset=28
      i32.const 3
      i32.eq
      if  ;; label = @2
        local.get 5
        i32.const 115
        i32.const 0
        call $via_image_encode_to_bytes_227
      end
      local.get 5
      local.get 0
      i32.load offset=24
      local.get 0
      i32.const 208
      i32.add
      call $via_image_encode_to_bytes_1252
      local.get 7
      i32.const 8
      i32.add
      local.get 5
      call $fn_1815
      local.get 0
      i32.load offset=296
      local.set 6
      local.get 0
      i32.const 0
      i32.store offset=296
      block  ;; label = @2
        local.get 6
        local.get 6
        local.get 0
        i32.const 280
        i32.add
        local.tee 8
        i32.eq
        if (result i32)  ;; label = @3
          i32.const 16
        else
          local.get 6
          i32.eqz
          br_if 1 (;@2;)
          i32.const 20
        end
        local.get 6
        i32.load
        i32.add
        i32.load
        call_indirect (type 0)
      end
      block  ;; label = @2
        local.get 7
        i32.load offset=24
        local.tee 6
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.const 0
          i32.store offset=296
          br 1 (;@2;)
        end
        block (result i32)  ;; label = @3
          block  ;; label = @4
            local.get 7
            i32.const 8
            i32.add
            local.tee 9
            local.get 6
            i32.eq
            if  ;; label = @5
              local.get 0
              local.get 8
              i32.store offset=296
              local.get 6
              local.get 8
              local.get 6
              i32.load
              i32.load offset=12
              call_indirect (type 2)
              local.get 9
              local.get 7
              i32.load offset=24
              local.tee 6
              i32.ne
              br_if 1 (;@4;)
              i32.const 16
              br 2 (;@3;)
            end
            local.get 0
            local.get 6
            i32.store offset=296
            br 2 (;@2;)
          end
          local.get 6
          i32.eqz
          br_if 1 (;@2;)
          i32.const 20
        end
        local.set 8
        local.get 6
        local.get 6
        i32.load
        local.get 8
        i32.add
        i32.load
        call_indirect (type 0)
      end
      local.get 5
      i32.load8_u offset=52
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      i32.load offset=44
      call $free_if_nonzero_208
    end
    block  ;; label = @1
      local.get 4
      i32.load16_s
      local.tee 5
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        loop  ;; label = @3
          local.get 5
          i32.const 65535
          i32.and
          local.set 5
          block  ;; label = @4
            local.get 3
            i32.load8_u
            local.tee 6
            i32.eqz
            br_if 0 (;@4;)
            local.get 6
            i32.const 255
            i32.eq
            if  ;; label = @5
              local.get 0
              local.get 1
              local.get 2
              local.get 5
              i32.const 1
              call $fn_3615
              br 1 (;@4;)
            end
            local.get 0
            local.get 6
            f32.convert_i32_u
            f32.const 0x1.010102p-8 (;=0.00392157;)
            f32.mul
            f32.store offset=376
            local.get 7
            local.get 1
            i32.store offset=32
            local.get 7
            local.get 2
            i32.store offset=8
            local.get 7
            local.get 5
            i32.store offset=92
            local.get 7
            i32.const 1
            i32.store offset=88
            local.get 0
            i32.load offset=296
            local.tee 6
            i32.eqz
            br_if 3 (;@1;)
            local.get 6
            local.get 7
            i32.const 32
            i32.add
            local.get 7
            i32.const 8
            i32.add
            local.get 7
            i32.const 92
            i32.add
            local.get 7
            i32.const 88
            i32.add
            local.get 6
            i32.load
            i32.load offset=24
            call_indirect (type 9)
          end
          local.get 3
          local.get 5
          i32.add
          local.set 3
          local.get 1
          local.get 5
          i32.add
          local.set 1
          local.get 4
          local.get 5
          i32.const 1
          i32.shl
          i32.add
          local.tee 4
          i32.load16_s
          local.tee 5
          i32.const 0
          i32.gt_s
          br_if 0 (;@3;)
        end
      end
      local.get 7
      i32.const 96
      i32.add
      global.set 0
      return
    end
    call $fn_237
    unreachable)
  ;; Function 10966
  ;; Initial table slot: 972
  (func $fn_10966 (type 6) (param i32 i32 i32 i32)
    local.get 0
    local.get 1
    local.get 2
    local.get 3
    i32.const 1
    call $fn_3615)
  ;; Function 10967
  ;; Initial table slot: 969
  (func $fn_10967 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 389
    i32.sub
    call $fn_3614)
  ;; Function 10968
  ;; Public source: malloc_freeproc(void*) | src/core/SkDataTable.cpp | match: exact
  ;; Initial table slot: 7194
  (func $fn_10968 (type 0) (param i32)
    local.get 0
    call $free_if_nonzero_208)
  ;; Function 10969
  ;; Initial table slot: 968
  (func $fn_10969 (type 6) (param i32 i32 i32 i32)
    (local v128 v128 v128 i32 i32 i32)
    block  ;; label = @1
      local.get 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      local.get 3
      i32.mul
      local.set 7
      local.get 3
      i32.const 255
      i32.xor
      local.set 8
      i32.const 0
      local.set 3
      local.get 2
      i32.const 16
      i32.ge_u
      if  ;; label = @2
        local.get 2
        i32.const 2147483632
        i32.and
        local.set 3
        local.get 7
        i32x4.splat
        local.set 4
        local.get 8
        i32x4.splat
        local.set 5
        i32.const 0
        local.set 1
        loop  ;; label = @3
          local.get 0
          local.get 1
          i32.add
          local.tee 9
          local.get 5
          local.get 9
          v128.load align=1
          local.tee 6
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          i32x4.mul
          local.get 4
          i32x4.add
          v128.const i32x4 0x00000101 0x00000101 0x00000101 0x00000101
          i32x4.mul
          v128.const i32x4 0x00008080 0x00008080 0x00008080 0x00008080
          i32x4.add
          i32.const 16
          i32x4.shr_u
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          local.get 5
          local.get 6
          local.get 4
          i8x16.shuffle 4 5 6 7 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          i32x4.mul
          local.get 4
          i32x4.add
          v128.const i32x4 0x00000101 0x00000101 0x00000101 0x00000101
          i32x4.mul
          v128.const i32x4 0x00008080 0x00008080 0x00008080 0x00008080
          i32x4.add
          i32.const 16
          i32x4.shr_u
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          i16x8.narrow_i32x4_u
          local.get 5
          local.get 6
          local.get 4
          i8x16.shuffle 8 9 10 11 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          i32x4.mul
          local.get 4
          i32x4.add
          v128.const i32x4 0x00000101 0x00000101 0x00000101 0x00000101
          i32x4.mul
          v128.const i32x4 0x00008080 0x00008080 0x00008080 0x00008080
          i32x4.add
          i32.const 16
          i32x4.shr_u
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          local.get 5
          local.get 6
          local.get 4
          i8x16.shuffle 12 13 14 15 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          i32x4.mul
          local.get 4
          i32x4.add
          v128.const i32x4 0x00000101 0x00000101 0x00000101 0x00000101
          i32x4.mul
          v128.const i32x4 0x00008080 0x00008080 0x00008080 0x00008080
          i32x4.add
          i32.const 16
          i32x4.shr_u
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          i16x8.narrow_i32x4_u
          i8x16.narrow_i16x8_u
          v128.store align=1
          local.get 1
          i32.const 16
          i32.add
          local.tee 1
          local.get 3
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 2
        local.get 3
        i32.eq
        br_if 1 (;@1;)
      end
      loop  ;; label = @2
        local.get 0
        local.get 3
        i32.add
        local.tee 1
        local.get 8
        local.get 1
        i32.load8_u
        i32.mul
        local.get 7
        i32.add
        i32.const 257
        i32.mul
        i32.const 32896
        i32.add
        i32.const 16
        i32.shr_u
        i32.store8
        local.get 3
        i32.const 1
        i32.add
        local.tee 3
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 10970
  ;; Public source: $_2::__invoke(unsigned char*, unsigned char, int) | src/core/SkBlitter_A8.cpp | match: exact
  ;; Initial table slot: 967
  (func $fn_10970 (type 4) (param i32 i32 i32)
    block  ;; label = @1
      local.get 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      local.get 2
      memory.fill
    end)
  ;; Function 10971
  ;; Initial table slot: 965
  (func $fn_10971 (type 6) (param i32 i32 i32 i32)
    (local v128 v128 v128 i32 i32 i32)
    block  ;; label = @1
      local.get 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      local.get 3
      i32.mul
      i32.const 257
      i32.mul
      i32.const 32896
      i32.add
      i32.const 16
      i32.shr_u
      local.tee 7
      i32.const 255
      i32.xor
      i32.const 257
      i32.mul
      local.set 8
      i32.const 0
      local.set 3
      local.get 2
      i32.const 16
      i32.ge_u
      if  ;; label = @2
        local.get 2
        i32.const 2147483632
        i32.and
        local.set 3
        local.get 8
        i32x4.splat
        local.set 4
        local.get 7
        i8x16.splat
        local.set 6
        i32.const 0
        local.set 1
        loop  ;; label = @3
          local.get 0
          local.get 1
          i32.add
          local.tee 9
          local.get 6
          local.get 4
          local.get 9
          v128.load align=1
          local.tee 5
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          i32x4.mul
          v128.const i32x4 0x00008080 0x00008080 0x00008080 0x00008080
          i32x4.add
          i32.const 16
          i32x4.shr_u
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          local.get 4
          local.get 5
          local.get 4
          i8x16.shuffle 4 5 6 7 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          i32x4.mul
          v128.const i32x4 0x00008080 0x00008080 0x00008080 0x00008080
          i32x4.add
          i32.const 16
          i32x4.shr_u
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          i16x8.narrow_i32x4_u
          local.get 4
          local.get 5
          local.get 4
          i8x16.shuffle 8 9 10 11 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          i32x4.mul
          v128.const i32x4 0x00008080 0x00008080 0x00008080 0x00008080
          i32x4.add
          i32.const 16
          i32x4.shr_u
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          local.get 4
          local.get 5
          local.get 4
          i8x16.shuffle 12 13 14 15 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          i32x4.mul
          v128.const i32x4 0x00008080 0x00008080 0x00008080 0x00008080
          i32x4.add
          i32.const 16
          i32x4.shr_u
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          i16x8.narrow_i32x4_u
          i8x16.narrow_i16x8_u
          i8x16.add
          v128.store align=1
          local.get 1
          i32.const 16
          i32.add
          local.tee 1
          local.get 3
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 2
        local.get 3
        i32.eq
        br_if 1 (;@1;)
      end
      loop  ;; label = @2
        local.get 0
        local.get 3
        i32.add
        local.tee 1
        local.get 8
        local.get 1
        i32.load8_u
        i32.mul
        i32.const 32896
        i32.add
        i32.const 16
        i32.shr_u
        local.get 7
        i32.add
        i32.store8
        local.get 3
        i32.const 1
        i32.add
        local.tee 3
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 10972
  ;; Initial table slot: 964
  (func $fn_10972 (type 4) (param i32 i32 i32)
    (local v128 v128 v128 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      i32.const 255
      i32.xor
      i32.const 257
      i32.mul
      local.set 8
      local.get 2
      i32.const 16
      i32.ge_u
      if  ;; label = @2
        local.get 2
        i32.const 2147483632
        i32.and
        local.set 6
        local.get 8
        i32x4.splat
        local.set 3
        local.get 1
        i8x16.splat
        local.set 5
        loop  ;; label = @3
          local.get 0
          local.get 7
          i32.add
          local.tee 9
          local.get 5
          local.get 3
          local.get 9
          v128.load align=1
          local.tee 4
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          i32x4.mul
          v128.const i32x4 0x00008080 0x00008080 0x00008080 0x00008080
          i32x4.add
          i32.const 16
          i32x4.shr_u
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          local.get 3
          local.get 4
          local.get 3
          i8x16.shuffle 4 5 6 7 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          i32x4.mul
          v128.const i32x4 0x00008080 0x00008080 0x00008080 0x00008080
          i32x4.add
          i32.const 16
          i32x4.shr_u
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          i16x8.narrow_i32x4_u
          local.get 3
          local.get 4
          local.get 3
          i8x16.shuffle 8 9 10 11 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          i32x4.mul
          v128.const i32x4 0x00008080 0x00008080 0x00008080 0x00008080
          i32x4.add
          i32.const 16
          i32x4.shr_u
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          local.get 3
          local.get 4
          local.get 3
          i8x16.shuffle 12 13 14 15 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          i32x4.mul
          v128.const i32x4 0x00008080 0x00008080 0x00008080 0x00008080
          i32x4.add
          i32.const 16
          i32x4.shr_u
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          i16x8.narrow_i32x4_u
          i8x16.narrow_i16x8_u
          i8x16.add
          v128.store align=1
          local.get 7
          i32.const 16
          i32.add
          local.tee 7
          local.get 6
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 2
        local.get 6
        i32.eq
        br_if 1 (;@1;)
      end
      loop  ;; label = @2
        local.get 0
        local.get 6
        i32.add
        local.tee 7
        local.get 1
        local.get 8
        local.get 7
        i32.load8_u
        i32.mul
        i32.const 32896
        i32.add
        i32.const 16
        i32.shr_u
        i32.add
        i32.store8
        local.get 6
        i32.const 1
        i32.add
        local.tee 6
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 10973
  ;; Initial table slot: 963
  (func $fn_10973 (type 3) (param i32 i32) (result i32)
    local.get 0
    local.get 0
    i32.const 255
    i32.xor
    local.get 1
    i32.mul
    i32.const 257
    i32.mul
    i32.const 32896
    i32.add
    i32.const 16
    i32.shr_u
    i32.add
    i32.const 255
    i32.and)
  ;; Function 10974
  ;; Initial table slot: 957
  (func $fn_10974 (type 0) (param i32)
    local.get 0
    i32.const 913076
    i32.store
    local.get 0
    i32.const 20
    i32.add
    call $fn_211
    drop
    local.get 0
    call $fn_410
    call $free)
  ;; Function 10975
  ;; Initial table slot: 956
  (func $fn_10975 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 913076
    i32.store
    local.get 0
    i32.const 20
    i32.add
    call $fn_211
    drop
    local.get 0
    call $fn_410)
  ;; Function 10976
  ;; Initial table slot: 944
  (func $fn_10976 (type 0) (param i32)
    local.get 0
    i32.const 913016
    i32.store
    local.get 0
    i32.const 20
    i32.add
    call $fn_211
    drop
    local.get 0
    call $fn_410
    call $free)
  ;; Function 10977
  ;; Initial table slot: 943
  (func $fn_10977 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 913016
    i32.store
    local.get 0
    i32.const 20
    i32.add
    call $fn_211
    drop
    local.get 0
    call $fn_410)
  ;; Function 10978
  ;; Initial table slot: 1412
  (func $fn_10978 (type 15) (param i32 i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local f32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    global.set 0
    local.get 5
    i32.load
    local.tee 5
    if  ;; label = @1
      local.get 5
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=12
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 2
          i32.load offset=4
          br_if 0 (;@3;)
          local.get 2
          i32.load offset=12
          br_if 0 (;@3;)
          local.get 5
          br_if 1 (;@2;)
          local.get 4
          if  ;; label = @4
            local.get 3
            i32.const 45
            i32.const 4
            call $fn_261
            local.set 4
            local.get 3
            i32.load offset=4
            local.set 2
            local.get 3
            local.get 4
            i32.const 40
            i32.add
            i32.store offset=4
            local.get 3
            i32.const 941
            local.get 4
            local.get 2
            i32.sub
            call $fn_262
            local.get 4
            i32.const 913016
            i32.store
            local.get 4
            i64.const 0
            i64.store offset=4 align=4
            local.get 4
            local.get 0
            i64.load align=4
            i64.store offset=12 align=4
            local.get 4
            i32.const 20
            i32.add
            local.set 2
            local.get 0
            i32.load offset=8
            local.tee 3
            if  ;; label = @5
              local.get 3
              i32.const 1
              i32.atomic.rmw.add
              drop
            end
            local.get 2
            local.get 3
            i32.store
            local.get 2
            local.get 0
            i64.load offset=12 align=4
            i64.store offset=4 align=4
            local.get 4
            local.get 0
            i64.load offset=20 align=4
            i64.store offset=32 align=4
            br 3 (;@1;)
          end
          block  ;; label = @4
            local.get 2
            i32.load offset=20
            local.tee 4
            if  ;; label = @5
              local.get 1
              local.get 4
              local.get 4
              i32.load
              i32.load offset=28
              call_indirect (type 2)
              br 1 (;@4;)
            end
            local.get 1
            i32.const 1
            i32.store8 offset=4
            local.get 1
            i32.const 3
            i32.store
          end
          block  ;; label = @4
            local.get 1
            i32.load8_u offset=4
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 1
            i32.load
            i32.const -3
            i32.and
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 3
            i32.const 61
            i32.const 4
            call $fn_261
            local.set 4
            local.get 3
            i32.load offset=4
            local.set 5
            local.get 3
            local.get 4
            i32.const 56
            i32.add
            i32.store offset=4
            local.get 3
            i32.const 942
            local.get 4
            local.get 5
            i32.sub
            call $fn_262
            local.get 4
            i32.const 913076
            i32.store
            local.get 4
            i64.const 0
            i64.store offset=4 align=4
            local.get 4
            local.get 0
            i64.load align=4
            i64.store offset=12 align=4
            local.get 4
            i32.const 20
            i32.add
            local.set 3
            local.get 0
            i32.load offset=8
            local.tee 5
            if  ;; label = @5
              local.get 5
              i32.const 1
              i32.atomic.rmw.add
              drop
            end
            local.get 3
            local.get 5
            i32.store
            local.get 3
            local.get 0
            i64.load offset=12 align=4
            i64.store offset=4 align=4
            local.get 4
            local.get 0
            i64.load offset=20 align=4
            i64.store offset=32 align=4
            local.get 1
            i32.const 8
            i32.add
            local.set 0
            block  ;; label = @5
              local.get 2
              i32.load offset=20
              local.tee 3
              if  ;; label = @6
                local.get 0
                local.get 3
                local.get 3
                i32.load
                i32.load offset=28
                call_indirect (type 2)
                br 1 (;@5;)
              end
              local.get 0
              i32.const 1
              i32.store8 offset=4
              local.get 0
              i32.const 3
              i32.store
            end
            local.get 4
            i32.const 913136
            i32.const 913152
            i32.const 0
            local.get 1
            i32.load offset=8
            local.tee 0
            i32.const 1
            i32.eq
            select
            local.get 0
            i32.const 3
            i32.eq
            select
            local.tee 0
            i32.load offset=4
            i32.store offset=40
            local.get 4
            local.get 0
            i32.load offset=8
            i32.store offset=44
            local.get 4
            local.get 0
            i32.load offset=12
            i32.store offset=48
            local.get 4
            local.get 2
            f32.load offset=36
            f32.const 0x1.fep+7 (;=255;)
            f32.mul
            f64.promote_f32
            f64.const 0x1p-1 (;=0.5;)
            f64.add
            f64.floor
            f32.demote_f64
            local.tee 8
            f32.const 0x1.fffffep+30 (;=2.14748e+09;)
            local.get 8
            f32.const 0x1.fffffep+30 (;=2.14748e+09;)
            f32.lt
            select
            local.tee 8
            f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
            local.get 8
            f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
            f32.gt
            select
            i32.trunc_sat_f32_s
            i32.store8 offset=52
            br 3 (;@1;)
          end
          i32.const 0
          local.set 4
          br 2 (;@1;)
        end
        local.get 5
        br_if 0 (;@2;)
        i32.const 0
        local.set 4
        br 1 (;@1;)
      end
      i32.const 0
      local.set 4
      local.get 5
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 5
      local.get 5
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 1
    i32.const 16
    i32.add
    global.set 0
    local.get 4)
  ;; Function 10979
  ;; Initial table slot: 962
  (func $fn_10979 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 1
    i32.load8_u offset=24
    i32.const 1
    i32.ne
    if  ;; label = @1
      local.get 0
      local.get 1
      local.get 2
      call $fn_1809
      return
    end
    block  ;; label = @1
      local.get 2
      i32.load offset=12
      local.get 2
      i32.load offset=4
      local.tee 3
      i32.sub
      local.tee 4
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=8
      local.get 2
      i32.load
      local.tee 2
      i32.sub
      local.tee 7
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      i32.load
      local.get 2
      i32.add
      local.get 1
      i32.load offset=4
      i32.sub
      local.get 1
      i32.load offset=20
      local.tee 8
      local.get 3
      local.get 1
      i32.load offset=8
      i32.sub
      i32.mul
      i32.add
      local.set 5
      local.get 0
      i32.load offset=12
      local.get 0
      i32.load offset=16
      local.tee 9
      local.get 3
      i32.mul
      i32.add
      local.get 2
      i32.add
      local.set 3
      loop  ;; label = @2
        local.get 4
        i32.const 1
        i32.sub
        i32.const 0
        local.set 1
        loop  ;; label = @3
          local.get 0
          i32.load8_u offset=52
          local.get 1
          local.get 3
          i32.add
          local.tee 6
          i32.load8_u
          local.tee 10
          local.get 0
          i32.load offset=40
          call_indirect (type 3)
          local.set 11
          local.get 6
          local.get 10
          local.get 1
          local.get 5
          i32.add
          i32.load8_u
          local.tee 6
          i32.const 255
          i32.xor
          i32.mul
          local.get 6
          local.get 11
          i32.mul
          i32.add
          i32.const 257
          i32.mul
          i32.const 32896
          i32.add
          i32.const 16
          i32.shr_u
          i32.store8
          local.get 1
          i32.const 1
          i32.add
          local.tee 1
          local.get 7
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 5
        local.get 8
        i32.add
        local.set 5
        local.get 3
        local.get 9
        i32.add
        local.set 3
        local.get 4
        i32.const 1
        i32.gt_u
        local.set 1
        local.set 4
        local.get 1
        br_if 0 (;@2;)
      end
    end)
  ;; Function 10980
  ;; Public source: SkA8_Blitter::blitRect(int, int, int, int) | src/core/SkBlitter_A8.cpp | match: exact
  ;; Initial table slot: 961
  (func $fn_10980 (type 9) (param i32 i32 i32 i32 i32)
    (local i32)
    block  ;; label = @1
      local.get 4
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=12
      local.get 0
      i32.load offset=16
      local.tee 5
      local.get 2
      i32.mul
      i32.add
      local.get 1
      i32.add
      local.set 2
      local.get 4
      i32.const 1
      i32.and
      if (result i32)  ;; label = @2
        local.get 2
        local.get 0
        i32.load8_u offset=52
        local.get 3
        local.get 0
        i32.load offset=44
        call_indirect (type 4)
        local.get 2
        local.get 5
        i32.add
        local.set 2
        local.get 4
        i32.const 1
        i32.sub
      else
        local.get 4
      end
      local.set 1
      local.get 4
      i32.const 1
      i32.eq
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 2
        local.get 0
        i32.load8_u offset=52
        local.get 3
        local.get 0
        i32.load offset=44
        call_indirect (type 4)
        local.get 2
        local.get 5
        i32.add
        local.tee 2
        local.get 0
        i32.load8_u offset=52
        local.get 3
        local.get 0
        i32.load offset=44
        call_indirect (type 4)
        local.get 2
        local.get 5
        i32.add
        local.set 2
        local.get 1
        i32.const 3
        i32.sub
        local.get 1
        i32.const 2
        i32.sub
        local.set 1
        i32.const -2
        i32.lt_u
        br_if 0 (;@2;)
      end
    end)
  ;; Function 10981
  ;; Public source: SkA8_Blitter::blitV(int, int, int, unsigned char) | src/core/SkBlitter_A8.cpp | match: exact
  ;; Initial table slot: 960
  (func $fn_10981 (type 9) (param i32 i32 i32 i32 i32)
    (local i32)
    block  ;; label = @1
      local.get 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=12
      local.get 0
      i32.load offset=16
      local.tee 5
      local.get 2
      i32.mul
      i32.add
      local.get 1
      i32.add
      local.set 2
      local.get 4
      i32.const 255
      i32.eq
      if  ;; label = @2
        local.get 3
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 3
        i32.const 1
        i32.and
        if (result i32)  ;; label = @3
          local.get 2
          local.get 0
          i32.load8_u offset=52
          local.get 2
          i32.load8_u
          local.get 0
          i32.load offset=40
          call_indirect (type 3)
          i32.store8
          local.get 2
          local.get 5
          i32.add
          local.set 2
          local.get 3
          i32.const 1
          i32.sub
        else
          local.get 3
        end
        local.set 1
        local.get 3
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        loop  ;; label = @3
          local.get 2
          local.get 0
          i32.load8_u offset=52
          local.get 2
          i32.load8_u
          local.get 0
          i32.load offset=40
          call_indirect (type 3)
          i32.store8
          local.get 2
          local.get 5
          i32.add
          local.tee 2
          local.get 0
          i32.load8_u offset=52
          local.get 2
          i32.load8_u
          local.get 0
          i32.load offset=40
          call_indirect (type 3)
          i32.store8
          local.get 2
          local.get 5
          i32.add
          local.set 2
          local.get 1
          i32.const 3
          i32.sub
          local.get 1
          i32.const 2
          i32.sub
          local.set 1
          i32.const -2
          i32.lt_u
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 3
      i32.const 1
      i32.and
      if (result i32)  ;; label = @2
        local.get 2
        local.get 0
        i32.load8_u offset=52
        i32.const 1
        local.get 4
        local.get 0
        i32.load offset=48
        call_indirect (type 6)
        local.get 2
        local.get 5
        i32.add
        local.set 2
        local.get 3
        i32.const 1
        i32.sub
      else
        local.get 3
      end
      local.set 1
      local.get 3
      i32.const 1
      i32.eq
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 2
        local.get 0
        i32.load8_u offset=52
        i32.const 1
        local.get 4
        local.get 0
        i32.load offset=48
        call_indirect (type 6)
        local.get 2
        local.get 5
        i32.add
        local.tee 2
        local.get 0
        i32.load8_u offset=52
        i32.const 1
        local.get 4
        local.get 0
        i32.load offset=48
        call_indirect (type 6)
        local.get 2
        local.get 5
        i32.add
        local.set 2
        local.get 1
        i32.const 3
        i32.sub
        local.get 1
        i32.const 2
        i32.sub
        local.set 1
        i32.const -2
        i32.lt_u
        br_if 0 (;@2;)
      end
    end)
  ;; Function 10982
  ;; Public source: SkA8_Blitter::blitH(int, int, int) | src/core/SkBlitter_A8.cpp | match: exact
  ;; Initial table slot: 958
  (func $fn_10982 (type 6) (param i32 i32 i32 i32)
    local.get 0
    i32.load offset=12
    local.get 0
    i32.load offset=16
    local.get 2
    i32.mul
    i32.add
    local.get 1
    i32.add
    local.get 0
    i32.load8_u offset=52
    local.get 3
    local.get 0
    i32.load offset=44
    call_indirect (type 4))
  ;; Function 10983
  ;; Public source: SkA8_Blitter::blitAntiH(int, int, unsigned char const*, short const*) | src/core/SkBlitter_A8.cpp | match: exact
  ;; Initial table slot: 959
  (func $fn_10983 (type 9) (param i32 i32 i32 i32 i32)
    (local i32)
    local.get 4
    i32.load16_u
    local.tee 5
    if  ;; label = @1
      local.get 0
      i32.load offset=12
      local.get 0
      i32.load offset=16
      local.get 2
      i32.mul
      i32.add
      local.get 1
      i32.add
      local.set 2
      loop  ;; label = @2
        local.get 5
        i32.extend16_s
        local.set 1
        block  ;; label = @3
          local.get 3
          i32.load8_u
          local.tee 5
          i32.eqz
          br_if 0 (;@3;)
          local.get 5
          i32.const 255
          i32.eq
          if  ;; label = @4
            local.get 2
            local.get 0
            i32.load8_u offset=52
            local.get 1
            local.get 0
            i32.load offset=44
            call_indirect (type 4)
            br 1 (;@3;)
          end
          local.get 2
          local.get 0
          i32.load8_u offset=52
          local.get 1
          local.get 5
          local.get 0
          i32.load offset=48
          call_indirect (type 6)
        end
        local.get 1
        local.get 2
        i32.add
        local.set 2
        local.get 1
        local.get 3
        i32.add
        local.set 3
        local.get 4
        local.get 1
        i32.const 1
        i32.shl
        i32.add
        local.tee 4
        i32.load16_u
        local.tee 5
        br_if 0 (;@2;)
      end
    end)
  ;; Function 10984
  ;; Public source: SkA8_Coverage_Blitter::blitMask(SkMask const&, SkIRect const&) | src/core/SkBlitter_A8.cpp | match: exact
  ;; Initial table slot: 950
  (func $fn_10984 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    local.get 1
    i32.load8_u offset=24
    i32.const 1
    i32.ne
    if  ;; label = @1
      local.get 0
      local.get 1
      local.get 2
      call $fn_1809
      return
    end
    block  ;; label = @1
      local.get 2
      i32.load offset=12
      local.tee 8
      local.get 2
      i32.load offset=4
      local.tee 3
      i32.sub
      local.tee 5
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=8
      local.get 2
      i32.load
      local.tee 2
      i32.sub
      local.set 4
      local.get 1
      i32.load
      local.get 2
      i32.add
      local.get 1
      i32.load offset=4
      i32.sub
      local.get 1
      i32.load offset=20
      local.tee 6
      local.get 3
      local.get 1
      i32.load offset=8
      i32.sub
      i32.mul
      i32.add
      local.set 1
      local.get 0
      i32.load offset=12
      local.get 0
      i32.load offset=16
      local.tee 0
      local.get 3
      i32.mul
      i32.add
      local.get 2
      i32.add
      local.set 2
      local.get 5
      i32.const 3
      i32.and
      local.tee 9
      if  ;; label = @2
        loop  ;; label = @3
          local.get 4
          if  ;; label = @4
            local.get 2
            local.get 1
            local.get 4
            memory.copy
          end
          local.get 1
          local.get 6
          i32.add
          local.set 1
          local.get 0
          local.get 2
          i32.add
          local.set 2
          local.get 5
          i32.const 1
          i32.sub
          local.set 5
          local.get 7
          i32.const 1
          i32.add
          local.tee 7
          local.get 9
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 3
      local.get 8
      i32.sub
      i32.const -4
      i32.gt_u
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 4
        i32.eqz
        local.tee 3
        i32.eqz
        if  ;; label = @3
          local.get 2
          local.get 1
          local.get 4
          memory.copy
        end
        local.get 1
        local.get 6
        i32.add
        local.set 1
        local.get 0
        local.get 2
        i32.add
        local.set 2
        local.get 3
        i32.eqz
        if  ;; label = @3
          local.get 2
          local.get 1
          local.get 4
          memory.copy
        end
        local.get 1
        local.get 6
        i32.add
        local.set 1
        local.get 0
        local.get 2
        i32.add
        local.set 2
        local.get 3
        i32.eqz
        if  ;; label = @3
          local.get 2
          local.get 1
          local.get 4
          memory.copy
        end
        local.get 1
        local.get 6
        i32.add
        local.set 1
        local.get 0
        local.get 2
        i32.add
        local.set 2
        local.get 3
        i32.eqz
        if  ;; label = @3
          local.get 2
          local.get 1
          local.get 4
          memory.copy
        end
        local.get 1
        local.get 6
        i32.add
        local.set 1
        local.get 0
        local.get 2
        i32.add
        local.set 2
        local.get 5
        i32.const 5
        i32.sub
        local.get 5
        i32.const 4
        i32.sub
        local.set 5
        i32.const -2
        i32.lt_u
        br_if 0 (;@2;)
      end
    end)
  ;; Function 10985
  ;; Public source: SkA8_Coverage_Blitter::blitRect(int, int, int, int) | src/core/SkBlitter_A8.cpp | match: exact
  ;; Initial table slot: 948
  (func $fn_10985 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 4
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=12
      local.get 0
      i32.load offset=16
      local.tee 5
      local.get 2
      i32.mul
      i32.add
      local.get 1
      i32.add
      local.set 1
      block  ;; label = @2
        local.get 4
        i32.const 7
        i32.and
        local.tee 6
        i32.eqz
        if  ;; label = @3
          local.get 4
          local.set 0
          br 1 (;@2;)
        end
        i32.const 0
        local.set 2
        local.get 4
        local.set 0
        loop  ;; label = @3
          local.get 3
          if  ;; label = @4
            local.get 1
            i32.const 255
            local.get 3
            memory.fill
          end
          local.get 1
          local.get 5
          i32.add
          local.set 1
          local.get 0
          i32.const 1
          i32.sub
          local.set 0
          local.get 2
          i32.const 1
          i32.add
          local.tee 2
          local.get 6
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 4
      i32.const 8
      i32.lt_u
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 3
        i32.eqz
        local.tee 2
        i32.eqz
        if  ;; label = @3
          local.get 1
          i32.const 255
          local.get 3
          memory.fill
        end
        local.get 1
        local.get 5
        i32.add
        local.set 1
        local.get 2
        i32.eqz
        if  ;; label = @3
          local.get 1
          i32.const 255
          local.get 3
          memory.fill
        end
        local.get 1
        local.get 5
        i32.add
        local.set 1
        local.get 2
        i32.eqz
        if  ;; label = @3
          local.get 1
          i32.const 255
          local.get 3
          memory.fill
        end
        local.get 1
        local.get 5
        i32.add
        local.set 1
        local.get 2
        i32.eqz
        if  ;; label = @3
          local.get 1
          i32.const 255
          local.get 3
          memory.fill
        end
        local.get 1
        local.get 5
        i32.add
        local.set 1
        local.get 2
        i32.eqz
        if  ;; label = @3
          local.get 1
          i32.const 255
          local.get 3
          memory.fill
        end
        local.get 1
        local.get 5
        i32.add
        local.set 1
        local.get 2
        i32.eqz
        if  ;; label = @3
          local.get 1
          i32.const 255
          local.get 3
          memory.fill
        end
        local.get 1
        local.get 5
        i32.add
        local.set 1
        local.get 2
        i32.eqz
        if  ;; label = @3
          local.get 1
          i32.const 255
          local.get 3
          memory.fill
        end
        local.get 1
        local.get 5
        i32.add
        local.set 1
        local.get 2
        i32.eqz
        if  ;; label = @3
          local.get 1
          i32.const 255
          local.get 3
          memory.fill
        end
        local.get 1
        local.get 5
        i32.add
        local.set 1
        local.get 0
        i32.const 9
        i32.sub
        local.get 0
        i32.const 8
        i32.sub
        local.set 0
        i32.const -2
        i32.lt_u
        br_if 0 (;@2;)
      end
    end)
  ;; Function 10986
  ;; Public source: SkA8_Coverage_Blitter::blitV(int, int, int, unsigned char) | src/core/SkBlitter_A8.cpp | match: exact
  ;; Initial table slot: 947
  (func $fn_10986 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=12
      local.get 0
      i32.load offset=16
      local.tee 0
      local.get 2
      i32.mul
      i32.add
      local.get 1
      i32.add
      local.set 2
      block  ;; label = @2
        local.get 3
        i32.const 7
        i32.and
        local.tee 6
        i32.eqz
        if  ;; label = @3
          local.get 3
          local.set 1
          br 1 (;@2;)
        end
        local.get 3
        local.set 1
        loop  ;; label = @3
          local.get 2
          local.get 4
          i32.store8
          local.get 0
          local.get 2
          i32.add
          local.set 2
          local.get 1
          i32.const 1
          i32.sub
          local.set 1
          local.get 5
          i32.const 1
          i32.add
          local.tee 5
          local.get 6
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 3
      i32.const 8
      i32.lt_u
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 2
        local.get 4
        i32.store8
        local.get 0
        local.get 2
        i32.add
        local.tee 2
        local.get 4
        i32.store8
        local.get 0
        local.get 2
        i32.add
        local.tee 2
        local.get 4
        i32.store8
        local.get 0
        local.get 2
        i32.add
        local.tee 2
        local.get 4
        i32.store8
        local.get 0
        local.get 2
        i32.add
        local.tee 2
        local.get 4
        i32.store8
        local.get 0
        local.get 2
        i32.add
        local.tee 2
        local.get 4
        i32.store8
        local.get 0
        local.get 2
        i32.add
        local.tee 2
        local.get 4
        i32.store8
        local.get 0
        local.get 2
        i32.add
        local.tee 2
        local.get 4
        i32.store8
        local.get 0
        local.get 2
        i32.add
        local.set 2
        local.get 1
        i32.const 9
        i32.sub
        local.get 1
        i32.const 8
        i32.sub
        local.set 1
        i32.const -2
        i32.lt_u
        br_if 0 (;@2;)
      end
    end)
  ;; Function 10987
  ;; Public source: SkA8_Coverage_Blitter::blitH(int, int, int) | src/core/SkBlitter_A8.cpp | match: exact
  ;; Initial table slot: 945
  (func $fn_10987 (type 6) (param i32 i32 i32 i32)
    local.get 3
    if  ;; label = @1
      local.get 0
      i32.load offset=12
      local.get 0
      i32.load offset=16
      local.get 2
      i32.mul
      i32.add
      local.get 1
      i32.add
      i32.const 255
      local.get 3
      memory.fill
    end)
  ;; Function 10988
  ;; Public source: SkA8_Coverage_Blitter::blitAntiH(int, int, unsigned char const*, short const*) | src/core/SkBlitter_A8.cpp | match: exact
  ;; Initial table slot: 946
  (func $fn_10988 (type 9) (param i32 i32 i32 i32 i32)
    (local i32)
    local.get 4
    i32.load16_u
    local.tee 5
    if  ;; label = @1
      local.get 0
      i32.load offset=12
      local.get 0
      i32.load offset=16
      local.get 2
      i32.mul
      i32.add
      local.get 1
      i32.add
      local.set 0
      loop  ;; label = @2
        local.get 5
        i32.extend16_s
        local.set 1
        block  ;; label = @3
          local.get 3
          i32.load8_u
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          local.get 2
          local.get 1
          memory.fill
        end
        local.get 0
        local.get 1
        i32.add
        local.set 0
        local.get 1
        local.get 3
        i32.add
        local.set 3
        local.get 4
        local.get 1
        i32.const 1
        i32.shl
        i32.add
        local.tee 4
        i32.load16_u
        local.tee 5
        br_if 0 (;@2;)
      end
    end)
  ;; Function 10989
  ;; Initial table slot: 932
  (func $fn_10989 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.const 48
    i32.add
    local.set 5
    local.get 0
    i32.const 1
    i32.atomic.rmw.sub offset=48
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 5
      call $fn_253
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=32
      local.tee 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      i32.const 28
      i32.add
      local.get 0
      i32.load offset=36
      local.set 8
      i32.const 1
      local.get 1
      i32.const 16
      i32.shr_u
      local.get 1
      i32.xor
      i32.const -2048144789
      i32.mul
      local.tee 2
      i32.const 13
      i32.shr_u
      local.get 2
      i32.xor
      i32.const -1028477387
      i32.mul
      local.tee 2
      i32.const 16
      i32.shr_u
      local.get 2
      i32.xor
      local.tee 2
      local.get 2
      i32.const 1
      i32.le_u
      select
      local.tee 9
      local.get 3
      i32.const 1
      i32.sub
      i32.and
      local.set 2
      loop  ;; label = @2
        local.get 8
        local.get 2
        i32.const 20
        i32.mul
        i32.add
        local.tee 4
        i32.load
        local.tee 10
        i32.eqz
        br_if 1 (;@1;)
        block  ;; label = @3
          local.get 9
          local.get 10
          i32.eq
          if  ;; label = @4
            local.get 4
            i32.load offset=4
            local.get 1
            i32.eq
            br_if 1 (;@3;)
          end
          local.get 2
          local.get 3
          i32.const 0
          local.get 2
          i32.const 0
          i32.le_s
          select
          i32.add
          i32.const 1
          i32.sub
          local.set 2
          local.get 6
          i32.const 1
          i32.add
          local.tee 6
          local.get 3
          i32.ne
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
      end
      local.get 4
      i32.load offset=8
      local.tee 2
      local.get 4
      i32.load offset=12
      local.tee 3
      i32.ne
      if  ;; label = @2
        loop  ;; label = @3
          local.get 2
          i32.load
          local.tee 4
          i32.const 0
          i32.store offset=184
          local.get 0
          local.get 4
          call $fn_2679
          local.get 2
          i32.const 4
          i32.add
          local.tee 2
          local.get 3
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 1
      call $fn_5883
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
    end)
  ;; Function 10990
  ;; Initial table slot: 931
  (func $fn_10990 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.const 48
    i32.add
    local.set 1
    local.get 0
    i32.const 1
    i32.atomic.rmw.sub offset=48
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 1
      call $fn_253
    end
    local.get 0
    i32.load offset=44
    if  ;; label = @1
      loop  ;; label = @2
        local.get 0
        local.get 0
        i32.load offset=24
        call $fn_2679
        local.get 0
        i32.load offset=44
        br_if 0 (;@2;)
      end
    end
    local.get 1
    i32.const 1
    i32.atomic.rmw.add
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 1
      i32.const 1
      call $fn_255
    end)
  ;; Function 10991
  ;; Initial table slot: 930
  (func $fn_10991 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 10
    global.set 0
    local.get 0
    i32.const 48
    i32.add
    local.set 11
    local.get 0
    i32.const 1
    i32.atomic.rmw.sub offset=48
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 11
      call $fn_253
    end
    local.get 1
    i32.const 88
    i32.const 0
    call $fn_250
    local.set 4
    block  ;; label = @1
      local.get 0
      i32.load offset=12
      local.tee 5
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      i32.const 1
      local.get 4
      local.get 4
      i32.const 1
      i32.le_u
      select
      local.tee 7
      local.get 5
      i32.const 1
      i32.sub
      i32.and
      local.set 4
      local.get 0
      i32.load offset=16
      local.set 8
      loop  ;; label = @2
        local.get 8
        local.get 4
        i32.const 3
        i32.shl
        i32.add
        local.tee 9
        i32.load
        local.tee 12
        i32.eqz
        br_if 1 (;@1;)
        block  ;; label = @3
          local.get 7
          local.get 12
          i32.eq
          if  ;; label = @4
            local.get 1
            local.get 9
            i32.load offset=4
            local.tee 9
            i32.const 88
            call $fn_219
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 4
          local.get 5
          i32.const 0
          local.get 4
          i32.const 0
          i32.le_s
          select
          i32.add
          i32.const 1
          i32.sub
          local.set 4
          local.get 6
          i32.const 1
          i32.add
          local.tee 6
          local.get 5
          i32.ne
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
      end
      local.get 0
      local.get 9
      call $fn_2679
    end
    i32.const 200
    call $allocate_or_abort_207
    local.tee 5
    local.get 1
    i32.const 88
    memory.copy
    local.get 3
    i32.load
    local.tee 1
    if  ;; label = @1
      local.get 1
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 5
    local.get 1
    i32.store offset=88
    local.get 5
    i32.const 92
    i32.add
    local.get 3
    i32.const 4
    i32.add
    i32.const 72
    memory.copy
    local.get 3
    i32.load offset=76
    local.tee 1
    if  ;; label = @1
      local.get 1
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 0
    i32.const 8
    i32.add
    local.set 7
    local.get 5
    local.get 1
    i32.store offset=164
    local.get 3
    v128.load offset=80 align=4
    local.set 14
    local.get 5
    i64.const 0
    i64.store offset=188 align=4
    local.get 5
    local.get 2
    i32.store offset=184
    local.get 5
    local.get 14
    v128.store offset=168 align=4
    local.get 0
    i32.load offset=12
    local.tee 1
    i32.const 3
    i32.mul
    local.get 0
    i32.load offset=8
    i32.const 2
    i32.shl
    i32.le_s
    if  ;; label = @1
      local.get 7
      i32.const 4
      local.get 1
      i32.const 1
      i32.shl
      local.get 1
      i32.const 0
      i32.le_s
      select
      call $fn_5886
    end
    local.get 5
    i32.const 88
    i32.const 0
    call $fn_250
    local.set 1
    block  ;; label = @1
      local.get 0
      i32.load offset=12
      local.tee 8
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      i32.const 1
      local.get 1
      local.get 1
      i32.const 1
      i32.le_u
      select
      local.tee 9
      local.get 8
      i32.const 1
      i32.sub
      i32.and
      local.set 4
      local.get 0
      i32.load offset=16
      local.set 12
      i32.const 0
      local.set 6
      loop  ;; label = @2
        local.get 12
        local.get 4
        i32.const 3
        i32.shl
        i32.add
        local.tee 1
        i32.load
        local.tee 13
        i32.eqz
        if  ;; label = @3
          local.get 1
          local.get 9
          i32.store
          local.get 1
          local.get 5
          i32.store offset=4
          local.get 7
          local.get 7
          i32.load
          i32.const 1
          i32.add
          i32.store
          br 2 (;@1;)
        end
        block  ;; label = @3
          local.get 9
          local.get 13
          i32.ne
          br_if 0 (;@3;)
          local.get 5
          local.get 1
          i32.load offset=4
          i32.const 88
          call $fn_219
          br_if 0 (;@3;)
          local.get 1
          local.get 9
          i32.store
          local.get 1
          local.get 5
          i32.store offset=4
          br 2 (;@1;)
        end
        local.get 4
        local.get 8
        i32.const 0
        local.get 4
        i32.const 0
        i32.le_s
        select
        i32.add
        i32.const 1
        i32.sub
        local.set 4
        local.get 6
        i32.const 1
        i32.add
        local.tee 6
        local.get 8
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 5
    i32.const 0
    i32.store offset=188
    local.get 5
    local.get 0
    i32.load offset=20
    local.tee 1
    i32.store offset=192
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 5
      i32.store offset=188
    end
    local.get 0
    local.get 5
    i32.store offset=20
    local.get 0
    i32.load offset=24
    i32.eqz
    if  ;; label = @1
      local.get 0
      local.get 5
      i32.store offset=24
    end
    local.get 0
    local.get 3
    i32.load
    local.tee 1
    if (result i32)  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=16
      call_indirect (type 1)
    else
      i32.const 0
    end
    local.get 0
    i32.load offset=44
    i32.add
    i32.store offset=44
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              i32.load offset=32
              local.tee 3
              i32.const 0
              i32.le_s
              br_if 0 (;@5;)
              local.get 0
              i32.load offset=36
              local.set 7
              i32.const 1
              local.get 2
              i32.const 16
              i32.shr_u
              local.get 2
              i32.xor
              i32.const -2048144789
              i32.mul
              local.tee 1
              i32.const 13
              i32.shr_u
              local.get 1
              i32.xor
              i32.const -1028477387
              i32.mul
              local.tee 1
              i32.const 16
              i32.shr_u
              local.get 1
              i32.xor
              local.tee 1
              local.get 1
              i32.const 1
              i32.le_u
              select
              local.tee 8
              local.get 3
              i32.const 1
              i32.sub
              i32.and
              local.set 4
              i32.const 0
              local.set 6
              loop  ;; label = @6
                local.get 7
                local.get 4
                i32.const 20
                i32.mul
                i32.add
                local.tee 1
                i32.load
                local.tee 9
                i32.eqz
                br_if 1 (;@5;)
                local.get 8
                local.get 9
                i32.eq
                if  ;; label = @7
                  local.get 1
                  i32.load offset=4
                  local.get 2
                  i32.eq
                  br_if 3 (;@4;)
                end
                local.get 4
                local.get 3
                i32.const 0
                local.get 4
                i32.const 0
                i32.le_s
                select
                i32.add
                i32.const 1
                i32.sub
                local.set 4
                local.get 6
                i32.const 1
                i32.add
                local.tee 6
                local.get 3
                i32.ne
                br_if 0 (;@6;)
              end
            end
            i32.const 4
            call $allocate_or_abort_207
            local.tee 1
            local.get 5
            i32.store
            local.get 10
            local.get 1
            i32.const 4
            i32.add
            local.tee 4
            i32.store offset=12
            local.get 10
            local.get 4
            i32.store offset=8
            local.get 10
            local.get 1
            i32.store offset=4
            local.get 10
            local.get 2
            i32.store
            local.get 3
            i32.const 3
            i32.mul
            local.get 0
            i32.const 28
            i32.add
            local.tee 1
            i32.load
            i32.const 2
            i32.shl
            i32.le_s
            if  ;; label = @5
              local.get 1
              i32.const 4
              local.get 3
              i32.const 1
              i32.shl
              local.get 3
              i32.const 0
              i32.le_s
              select
              call $fn_5885
            end
            local.get 1
            local.get 10
            call $fn_5884
            local.get 10
            i32.load offset=4
            local.tee 1
            i32.eqz
            br_if 1 (;@3;)
            local.get 10
            i32.load offset=12
            drop
            local.get 1
            call $free
            br 1 (;@3;)
          end
          block  ;; label = @4
            local.get 1
            i32.load offset=12
            local.tee 2
            local.get 1
            i32.load offset=16
            local.tee 6
            i32.lt_u
            if  ;; label = @5
              local.get 2
              local.get 5
              i32.store
              local.get 2
              i32.const 4
              i32.add
              local.set 4
              br 1 (;@4;)
            end
            local.get 2
            local.get 1
            i32.load offset=8
            local.tee 2
            i32.sub
            local.tee 3
            i32.const 2
            i32.shr_s
            local.tee 7
            i32.const 1
            i32.add
            local.tee 4
            i32.const 1073741824
            i32.ge_u
            br_if 2 (;@2;)
            local.get 3
            i32.const 1073741823
            local.get 6
            local.get 2
            i32.sub
            local.tee 6
            i32.const 1
            i32.shr_s
            local.tee 8
            local.get 4
            local.get 4
            local.get 8
            i32.lt_u
            select
            local.get 6
            i32.const 2147483644
            i32.ge_u
            select
            local.tee 4
            if (result i32)  ;; label = @5
              local.get 4
              i32.const 1073741824
              i32.ge_u
              br_if 4 (;@1;)
              local.get 4
              i32.const 2
              i32.shl
              call $allocate_or_abort_207
            else
              i32.const 0
            end
            local.tee 8
            i32.add
            local.tee 6
            local.get 5
            i32.store
            local.get 6
            local.get 7
            i32.const 2
            i32.shl
            i32.sub
            local.set 7
            local.get 3
            if  ;; label = @5
              local.get 7
              local.get 2
              local.get 3
              memory.copy
            end
            local.get 1
            local.get 8
            local.get 4
            i32.const 2
            i32.shl
            i32.add
            i32.store offset=16
            local.get 1
            local.get 6
            i32.const 4
            i32.add
            local.tee 4
            i32.store offset=12
            local.get 1
            local.get 7
            i32.store offset=8
            local.get 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            call $free
          end
          local.get 1
          local.get 4
          i32.store offset=12
        end
        block  ;; label = @3
          local.get 0
          i32.load offset=44
          local.get 0
          i32.load offset=40
          i32.le_u
          br_if 0 (;@3;)
          loop  ;; label = @4
            local.get 0
            i32.load offset=24
            local.tee 1
            local.get 5
            i32.eq
            br_if 1 (;@3;)
            local.get 0
            local.get 1
            call $fn_2679
            local.get 0
            i32.load offset=44
            local.get 0
            i32.load offset=40
            i32.gt_u
            br_if 0 (;@4;)
          end
        end
        local.get 11
        i32.const 1
        i32.atomic.rmw.add
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 11
          i32.const 1
          call $fn_255
        end
        local.get 10
        i32.const 16
        i32.add
        global.set 0
        return
      end
      call $fn_237
      unreachable
    end
    call $fn_237
    unreachable)
  ;; Function 10992
  ;; Initial table slot: 929
  (func $fn_10992 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.const 48
    i32.add
    local.set 7
    local.get 0
    i32.const 1
    i32.atomic.rmw.sub offset=48
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 7
      call $fn_253
    end
    local.get 1
    i32.const 88
    i32.const 0
    call $fn_250
    local.set 4
    block  ;; label = @1
      local.get 0
      i32.load offset=12
      local.tee 5
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      i32.const 1
      local.get 4
      local.get 4
      i32.const 1
      i32.le_u
      select
      local.tee 8
      local.get 5
      i32.const 1
      i32.sub
      i32.and
      local.set 4
      local.get 0
      i32.load offset=16
      local.set 9
      loop  ;; label = @2
        local.get 9
        local.get 4
        i32.const 3
        i32.shl
        i32.add
        local.tee 3
        i32.load
        local.tee 10
        i32.eqz
        if  ;; label = @3
          i32.const 0
          local.set 3
          br 2 (;@1;)
        end
        block  ;; label = @3
          local.get 8
          local.get 10
          i32.eq
          if  ;; label = @4
            local.get 1
            local.get 3
            i32.load offset=4
            local.tee 3
            i32.const 88
            call $fn_219
            i32.eqz
            br_if 1 (;@3;)
          end
          i32.const 0
          local.set 3
          local.get 4
          local.get 5
          i32.const 0
          local.get 4
          i32.const 0
          i32.le_s
          select
          i32.add
          i32.const 1
          i32.sub
          local.set 4
          local.get 6
          i32.const 1
          i32.add
          local.tee 6
          local.get 5
          i32.ne
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
      end
      block  ;; label = @2
        local.get 3
        local.get 0
        i32.load offset=20
        local.tee 1
        i32.eq
        br_if 0 (;@2;)
        local.get 3
        i32.load offset=192
        local.tee 5
        local.set 4
        local.get 3
        i32.load offset=188
        local.tee 6
        if  ;; label = @3
          local.get 6
          local.get 5
          i32.store offset=192
          local.get 1
          local.set 4
        end
        block  ;; label = @3
          local.get 5
          if  ;; label = @4
            local.get 5
            local.get 6
            i32.store offset=188
            br 1 (;@3;)
          end
          local.get 0
          local.get 6
          i32.store offset=24
        end
        local.get 3
        local.get 4
        i32.store offset=192
        local.get 3
        i32.const 0
        i32.store offset=188
        local.get 4
        if  ;; label = @3
          local.get 4
          local.get 3
          i32.store offset=188
        end
        local.get 0
        local.get 3
        i32.store offset=20
        local.get 0
        i32.load offset=24
        br_if 0 (;@2;)
        local.get 0
        local.get 3
        i32.store offset=24
      end
      block  ;; label = @2
        local.get 3
        i32.const 88
        i32.add
        local.get 2
        i32.ne
        if  ;; label = @3
          local.get 3
          i32.load offset=88
          local.tee 1
          if  ;; label = @4
            local.get 1
            i32.const 1
            i32.atomic.rmw.add offset=4
            drop
          end
          local.get 2
          i32.load
          local.set 0
          local.get 2
          local.get 1
          i32.store
          block  ;; label = @4
            local.get 0
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 0
            local.get 0
            i32.load
            i32.load offset=8
            call_indirect (type 0)
          end
          local.get 2
          local.get 3
          i32.load offset=92
          i32.store offset=4
          local.get 2
          local.get 3
          v128.load offset=104 align=4
          v128.store offset=16 align=4
          local.get 2
          local.get 3
          i64.load offset=96 align=4
          i64.store offset=8 align=4
          local.get 2
          local.get 3
          i32.load offset=160
          i32.store offset=72
          local.get 2
          local.get 3
          v128.load offset=144 align=4
          v128.store offset=56 align=4
          local.get 2
          local.get 3
          v128.load offset=128 align=4
          v128.store offset=40 align=4
          local.get 2
          local.get 3
          i64.load offset=120 align=4
          i64.store offset=32 align=4
          local.get 3
          i32.load offset=164
          local.tee 1
          if  ;; label = @4
            local.get 1
            i32.const 1
            i32.atomic.rmw.add offset=4
            drop
          end
          local.get 2
          i32.load offset=76
          local.set 0
          local.get 2
          local.get 1
          i32.store offset=76
          local.get 0
          i32.eqz
          br_if 1 (;@2;)
          local.get 0
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 1 (;@2;)
          local.get 0
          local.get 0
          i32.load
          i32.load offset=8
          call_indirect (type 0)
          br 1 (;@2;)
        end
        local.get 2
        local.get 3
        i32.load offset=92
        i32.store offset=4
        local.get 2
        local.get 3
        i64.load offset=96 align=4
        i64.store offset=8 align=4
        local.get 2
        local.get 3
        v128.load offset=104 align=4
        v128.store offset=16 align=4
        local.get 2
        local.get 3
        v128.load offset=128 align=4
        v128.store offset=40 align=4
        local.get 2
        local.get 3
        v128.load offset=144 align=4
        v128.store offset=56 align=4
        local.get 2
        local.get 3
        i32.load offset=160
        i32.store offset=72
        local.get 2
        local.get 3
        i64.load offset=120 align=4
        i64.store offset=32 align=4
      end
      local.get 2
      local.get 3
      v128.load offset=168 align=4
      v128.store offset=80 align=4
      i32.const 1
      local.set 3
    end
    local.get 7
    i32.const 1
    i32.atomic.rmw.add
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 7
      i32.const 1
      call $fn_255
    end
    local.get 3)
  ;; Function 10993
  ;; Initial table slot: 928
  (func $fn_10993 (type 0) (param i32)
    local.get 0
    call $fn_5887
    call $free)
  ;; Function 10994
  ;; Public source: SkLocalMatrixImageFilter::getTypeName() const | src/core/SkLocalMatrixImageFilter.cpp | match: exact
  ;; Initial table slot: 916
  (func $fn_10994 (type 1) (param i32) (result i32)
    i32.const 40264)
  ;; Function 10995
  ;; Initial table slot: 915
  (func $fn_10995 (type 1) (param i32) (result i32)
    i32.const 912)
  ;; Function 10996
  ;; Public source: SkLocalMatrixImageFilter::computeFastBounds(SkRect const&) const | src/core/SkLocalMatrixImageFilter.cpp | match: exact
  ;; Initial table slot: 919
  (func $fn_10996 (type 4) (param i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=16 align=8
    local.get 1
    i32.const 80
    i32.add
    local.get 3
    i32.const 16
    i32.add
    local.tee 4
    local.get 2
    call $fn_259
    drop
    local.get 1
    i32.load offset=24
    i32.const 0
    i32.le_s
    if  ;; label = @1
      unreachable
    end
    local.get 3
    local.get 1
    i32.load offset=8
    i32.load
    local.tee 2
    local.get 4
    local.get 2
    i32.load
    i32.load offset=28
    call_indirect (type 4)
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=4
    local.get 1
    i32.const 40
    i32.add
    local.get 0
    local.get 3
    call $fn_259
    drop
    local.get 3
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 10997
  ;; Initial table slot: 926
  (func $fn_10997 (type 6) (param i32 i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 224
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    i32.const 32
    i32.add
    local.tee 5
    local.get 2
    i32.const 192
    memory.copy
    local.get 4
    i32.const 96
    i32.add
    local.get 1
    i32.const 40
    i32.add
    call $fn_3619
    local.get 4
    local.get 3
    i32.load offset=16
    i32.store offset=24
    local.get 4
    local.get 3
    v128.load align=4
    v128.store offset=8 align=8
    local.get 0
    local.get 1
    i32.const 0
    local.get 5
    local.get 4
    i32.const 8
    i32.add
    call $fn_665
    local.get 4
    i32.const 224
    i32.add
    global.set 0)
  ;; Function 10998
  ;; Initial table slot: 925
  (func $fn_10998 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 224
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    i32.const 32
    i32.add
    local.tee 6
    local.get 2
    i32.const 192
    memory.copy
    local.get 5
    i32.const 96
    i32.add
    local.get 1
    i32.const 40
    i32.add
    call $fn_3619
    local.get 5
    local.get 4
    i32.load offset=16
    i32.store offset=24
    local.get 5
    local.get 4
    v128.load align=4
    v128.store offset=8 align=8
    local.get 0
    local.get 1
    i32.const 0
    local.get 6
    local.get 3
    local.get 5
    i32.const 8
    i32.add
    call $fn_666
    local.get 5
    i32.const 224
    i32.add
    global.set 0)
  ;; Function 10999
  ;; Initial table slot: 924
  (func $fn_10999 (type 4) (param i32 i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 512
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i32.const 320
    i32.add
    local.get 2
    i32.const 4
    i32.add
    local.tee 4
    i32.const 192
    memory.copy
    local.get 3
    i32.const 384
    i32.add
    local.get 1
    i32.const 40
    i32.add
    call $fn_3619
    local.get 2
    i32.load
    local.tee 5
    if  ;; label = @1
      local.get 5
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 3
    local.get 5
    i32.store offset=4
    local.get 3
    i32.const 8
    i32.add
    local.tee 5
    local.get 4
    i32.const 208
    memory.copy
    local.get 2
    i32.load offset=212
    local.tee 4
    if  ;; label = @1
      local.get 4
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 3
    local.get 4
    i32.store offset=216
    local.get 3
    i32.const 220
    i32.add
    local.get 2
    i32.const 216
    i32.add
    i32.const 72
    memory.copy
    local.get 2
    i32.load offset=288
    local.tee 4
    if  ;; label = @1
      local.get 4
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 3
    local.get 4
    i32.store offset=292
    local.get 3
    local.get 2
    v128.load offset=292 align=4
    v128.store offset=296 align=4
    local.get 2
    i32.load offset=308
    local.tee 4
    if  ;; label = @1
      local.get 4
      i32.const 1
      i32.atomic.rmw.add
      drop
    end
    local.get 3
    local.get 4
    i32.store offset=312
    local.get 3
    local.get 2
    i32.load offset=312
    i32.store offset=316
    local.get 5
    local.get 3
    i32.const 320
    i32.add
    i32.const 192
    memory.copy
    local.get 0
    local.get 1
    i32.const 0
    local.get 3
    i32.const 4
    i32.add
    call $fn_716
    block  ;; label = @1
      local.get 3
      i32.load offset=312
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
    block  ;; label = @1
      local.get 3
      i32.load offset=292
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
    block  ;; label = @1
      local.get 3
      i32.load offset=216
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
    block  ;; label = @1
      local.get 3
      i32.load offset=4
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
    local.get 3
    i32.const 512
    i32.add
    global.set 0)
