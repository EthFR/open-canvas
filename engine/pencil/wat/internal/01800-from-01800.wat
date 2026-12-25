  ;; Function 1800
  ;; Public source: hairquad(SkPoint const*, DrawingParameters, int) | src/core/SkScan_Hairline.cpp | match: exact
  (func $fn_1800 (type 4) (param i32 i32 i32)
    (local v128 v128 v128 v128 v128 v128 v128 v128 f32 f32 f32 f32 f32 f32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 288
    i32.sub
    local.tee 17
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load offset=4
        local.tee 18
        i32.eqz
        if  ;; label = @3
          local.get 0
          v128.load64_zero offset=16 align=1
          local.set 4
          local.get 0
          v128.load64_zero offset=8 align=1
          local.set 3
          br 1 (;@2;)
        end
        local.get 0
        v128.load64_zero offset=16 align=1
        local.tee 4
        f32x4.extract_lane 0
        local.tee 12
        local.get 0
        v128.load64_zero offset=8 align=1
        local.tee 3
        f32x4.extract_lane 0
        local.tee 11
        local.get 0
        f32.load align=1
        local.tee 13
        local.get 11
        local.get 13
        f32.gt
        select
        local.tee 14
        local.get 12
        local.get 14
        f32.gt
        select
        local.tee 14
        local.get 1
        i32.load offset=8
        local.tee 19
        f32.load
        f32.gt
        i32.eqz
        br_if 1 (;@1;)
        local.get 12
        local.get 11
        local.get 13
        local.get 11
        local.get 13
        f32.lt
        select
        local.tee 11
        local.get 11
        local.get 12
        f32.gt
        select
        local.tee 16
        local.get 19
        f32.load offset=8
        f32.lt
        i32.eqz
        br_if 1 (;@1;)
        local.get 4
        f32x4.extract_lane 1
        local.tee 12
        local.get 3
        f32x4.extract_lane 1
        local.tee 11
        local.get 0
        f32.load offset=4 align=1
        local.tee 13
        local.get 11
        local.get 13
        f32.gt
        select
        local.tee 15
        local.get 12
        local.get 15
        f32.gt
        select
        local.tee 15
        local.get 19
        f32.load offset=4
        f32.gt
        i32.eqz
        br_if 1 (;@1;)
        local.get 12
        local.get 11
        local.get 13
        local.get 11
        local.get 13
        f32.lt
        select
        local.tee 11
        local.get 11
        local.get 12
        f32.gt
        select
        local.tee 12
        local.get 19
        f32.load offset=12
        f32.lt
        i32.eqz
        br_if 1 (;@1;)
        local.get 14
        local.get 18
        f32.load offset=8
        f32.le
        i32.eqz
        br_if 0 (;@2;)
        local.get 16
        local.get 18
        f32.load
        f32.ge
        i32.eqz
        br_if 0 (;@2;)
        local.get 15
        local.get 18
        f32.load offset=12
        f32.le
        i32.eqz
        br_if 0 (;@2;)
        local.get 12
        local.get 18
        f32.load offset=4
        f32.ge
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const 0
        i32.store
      end
      local.get 1
      i32.load offset=16
      local.set 19
      local.get 1
      i32.load offset=12
      local.set 21
      local.get 1
      i32.load
      local.set 22
      local.get 17
      local.get 0
      i64.load align=1
      local.tee 24
      i64.store offset=16
      i32.const 1
      local.set 1
      i32.const 1
      local.get 2
      i32.shl
      local.set 18
      local.get 2
      if  ;; label = @2
        local.get 4
        local.get 3
        local.get 3
        f32x4.add
        f32x4.sub
        local.get 24
        i64x2.splat
        local.tee 5
        f32x4.add
        local.set 6
        local.get 3
        local.get 5
        f32x4.sub
        local.tee 3
        local.get 3
        f32x4.add
        local.set 7
        i32.const 2
        local.get 18
        local.get 18
        i32.const 2
        i32.le_u
        select
        i32.const 1
        i32.sub
        local.tee 20
        i32.const 1
        i32.and
        f32.const 0x1p+0 (;=1;)
        local.get 18
        f32.convert_i32_u
        f32.div
        f32x4.splat
        local.set 8
        block  ;; label = @3
          local.get 2
          i32.const 1
          i32.eq
          if  ;; label = @4
            v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
            local.set 4
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.set 3
            br 1 (;@3;)
          end
          local.get 20
          i32.const -2
          i32.and
          local.set 20
          i32.const 0
          local.set 2
          v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
          local.set 4
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.set 3
          loop  ;; label = @4
            local.get 17
            i32.const 16
            i32.add
            local.get 1
            i32.const 3
            i32.shl
            i32.add
            local.get 8
            local.get 3
            f32x4.add
            local.tee 3
            local.get 7
            local.get 6
            local.get 3
            f32x4.mul
            f32x4.add
            f32x4.mul
            local.get 5
            f32x4.add
            local.tee 9
            local.get 8
            local.get 3
            f32x4.add
            local.tee 3
            local.get 7
            local.get 6
            local.get 3
            f32x4.mul
            f32x4.add
            f32x4.mul
            local.get 5
            f32x4.add
            local.tee 10
            i8x16.shuffle 0 1 2 3 4 5 6 7 16 17 18 19 20 21 22 23
            v128.store align=8
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 4
            local.get 10
            v128.const i32x4 0x7fffffff 0x7fffffff 0x7fffffff 0x7fffffff
            v128.and
            local.get 9
            v128.const i32x4 0x7fffffff 0x7fffffff 0x7fffffff 0x7fffffff
            v128.and
            i32x4.max_s
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            i32x4.ge_s
            v128.bitselect
            local.set 4
            local.get 1
            i32.const 2
            i32.add
            local.set 1
            local.get 2
            i32.const 2
            i32.add
            local.tee 2
            local.get 20
            i32.ne
            br_if 0 (;@4;)
          end
        end
        if (result v128)  ;; label = @3
          local.get 17
          i32.const 16
          i32.add
          local.get 1
          i32.const 3
          i32.shl
          i32.add
          local.tee 1
          local.get 8
          local.get 3
          f32x4.add
          local.tee 3
          local.get 7
          local.get 6
          local.get 3
          f32x4.mul
          f32x4.add
          f32x4.mul
          local.get 5
          f32x4.add
          local.tee 3
          f32x4.extract_lane 1
          f32.store offset=4
          local.get 1
          local.get 3
          f32x4.extract_lane 0
          f32.store
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 4
          local.get 3
          v128.const i32x4 0x7fffffff 0x7fffffff 0x7fffffff 0x7fffffff
          v128.and
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i32x4.ge_s
          v128.bitselect
        else
          local.get 4
        end
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        i32x4.ne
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
        br_if 1 (;@1;)
      end
      local.get 17
      i32.const 16
      i32.add
      local.tee 1
      local.get 18
      i32.const 3
      i32.shl
      i32.add
      local.get 0
      i64.load offset=16 align=4
      i64.store
      local.get 17
      local.get 18
      i32.const 1
      i32.add
      i32.store offset=12
      local.get 17
      local.get 1
      i32.store offset=8
      local.get 17
      local.get 17
      i64.load offset=8 align=4
      i64.store
      local.get 17
      local.get 22
      local.get 21
      local.get 19
      call_indirect (type 4)
    end
    local.get 17
    i32.const 288
    i32.add
    global.set 0)
  ;; Function 1801
  ;; Public source: SkScan::FillRect(SkRect const&, SkRasterClip const&, SkBlitter*) | src/core/SkScan.cpp | match: close
  (func $fn_1801 (type 4) (param i32 i32 i32)
    (local i32 i32 f32 f32 f32 f32 v128 v128)
    global.get 0
    i32.const 1136
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.load8_u offset=41
      br_if 0 (;@1;)
      local.get 0
      f32.load
      local.tee 6
      local.get 0
      f32.load offset=8
      local.tee 5
      f32.lt
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=4
      local.tee 8
      local.get 0
      f32.load offset=12
      local.tee 7
      f32.lt
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load8_u offset=40
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 3
        local.get 7
        f64.promote_f32
        f64.const 0x1p-1 (;=0.5;)
        f64.add
        f64.floor
        f32.demote_f64
        local.tee 7
        f32.const 0x1.fffffep+30 (;=2.14748e+09;)
        local.get 7
        f32.const 0x1.fffffep+30 (;=2.14748e+09;)
        f32.lt
        select
        local.tee 7
        f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
        local.get 7
        f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
        f32.gt
        select
        i32.trunc_sat_f32_s
        i32.store offset=12
        local.get 3
        local.get 5
        f64.promote_f32
        f64.const 0x1p-1 (;=0.5;)
        f64.add
        f64.floor
        f32.demote_f64
        local.tee 5
        f32.const 0x1.fffffep+30 (;=2.14748e+09;)
        local.get 5
        f32.const 0x1.fffffep+30 (;=2.14748e+09;)
        f32.lt
        select
        local.tee 5
        f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
        local.get 5
        f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
        f32.gt
        select
        i32.trunc_sat_f32_s
        i32.store offset=8
        local.get 3
        local.get 8
        f64.promote_f32
        f64.const 0x1p-1 (;=0.5;)
        f64.add
        f64.floor
        f32.demote_f64
        local.tee 5
        f32.const 0x1.fffffep+30 (;=2.14748e+09;)
        local.get 5
        f32.const 0x1.fffffep+30 (;=2.14748e+09;)
        f32.lt
        select
        local.tee 5
        f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
        local.get 5
        f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
        f32.gt
        select
        i32.trunc_sat_f32_s
        i32.store offset=4
        local.get 3
        local.get 6
        f64.promote_f32
        f64.const 0x1p-1 (;=0.5;)
        f64.add
        f64.floor
        f32.demote_f64
        local.tee 6
        f32.const 0x1.fffffep+30 (;=2.14748e+09;)
        local.get 6
        f32.const 0x1.fffffep+30 (;=2.14748e+09;)
        f32.lt
        select
        local.tee 6
        f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
        local.get 6
        f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
        f32.gt
        select
        i32.trunc_sat_f32_s
        i32.store
        local.get 3
        local.get 1
        local.get 2
        call $fn_1802
        br 1 (;@1;)
      end
      local.get 3
      local.get 1
      local.get 2
      call $fn_1244
      local.tee 1
      i32.load offset=1116
      local.set 2
      local.get 1
      i32.load offset=1112
      local.set 4
      local.get 3
      v128.const i32x4 0x4effffff 0x4effffff 0x4effffff 0x4effffff
      local.get 0
      v128.load64_zero align=4
      f64x2.promote_low_f32x4
      v128.const i32x4 0x00000000 0x3fe00000 0x00000000 0x3fe00000
      f64x2.add
      f64x2.floor
      local.tee 9
      f64x2.extract_lane 0
      f32.demote_f64
      f32x4.splat
      local.get 9
      f64x2.extract_lane 1
      f32.demote_f64
      f32x4.replace_lane 1
      local.get 0
      i32.const 8
      i32.add
      v128.load64_zero align=4
      f64x2.promote_low_f32x4
      v128.const i32x4 0x00000000 0x3fe00000 0x00000000 0x3fe00000
      f64x2.add
      f64x2.floor
      local.tee 9
      f64x2.extract_lane 0
      f32.demote_f64
      f32x4.replace_lane 2
      local.get 9
      f64x2.extract_lane 1
      f32.demote_f64
      f32x4.replace_lane 3
      f32x4.pmin
      local.tee 9
      f32x4.extract_lane 3
      i32.trunc_sat_f32_s
      i32.const -2147483520
      local.get 9
      v128.const i32x4 0xceffffff 0xceffffff 0xceffffff 0xceffffff
      f32x4.gt
      local.tee 10
      i32x4.extract_lane 3
      i32.const 1
      i32.and
      select
      i32.store offset=1132
      local.get 3
      local.get 9
      f32x4.extract_lane 2
      i32.trunc_sat_f32_s
      i32.const -2147483520
      local.get 10
      i32x4.extract_lane 2
      i32.const 1
      i32.and
      select
      i32.store offset=1128
      local.get 3
      local.get 9
      f32x4.extract_lane 1
      i32.trunc_sat_f32_s
      i32.const -2147483520
      local.get 10
      i32x4.extract_lane 1
      i32.const 1
      i32.and
      select
      i32.store offset=1124
      local.get 3
      local.get 9
      f32x4.extract_lane 0
      i32.trunc_sat_f32_s
      i32.const -2147483520
      local.get 10
      i32x4.extract_lane 0
      i32.const 1
      i32.and
      select
      i32.store offset=1120
      local.get 3
      i32.const 1120
      i32.add
      local.get 4
      local.get 2
      call $fn_1802
      local.get 1
      i32.const 24
      i32.add
      call $fn_654
      drop
      local.get 1
      call $via_picture_recorder_finish_368
    end
    local.get 3
    i32.const 1136
    i32.add
    global.set 0)
  ;; Function 1802
  ;; Public source: SkScan::FillIRect(SkIRect const&, SkRegion const*, SkBlitter*) | src/core/SkScan.cpp | match: exact
  (func $fn_1802 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64)
    global.get 0
    i32.const -64
    i32.add
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=8
      local.tee 6
      i64.extend_i32_s
      local.get 0
      i32.load
      local.tee 4
      i64.extend_i32_s
      i64.sub
      local.tee 12
      i64.const 0
      i64.le_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=12
      local.tee 7
      i64.extend_i32_s
      local.get 0
      i32.load offset=4
      local.tee 5
      i64.extend_i32_s
      i64.sub
      local.tee 13
      i64.const 0
      i64.le_s
      br_if 0 (;@1;)
      local.get 12
      local.get 13
      i64.or
      i64.const 2147483647
      i64.gt_u
      br_if 0 (;@1;)
      local.get 1
      if  ;; label = @2
        local.get 1
        i32.load offset=16
        i32.eqz
        if  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.load offset=12
            local.tee 8
            local.get 7
            i32.lt_s
            br_if 0 (;@4;)
            local.get 1
            i32.load offset=8
            local.tee 9
            local.get 6
            i32.lt_s
            br_if 0 (;@4;)
            local.get 1
            i32.load offset=4
            local.tee 10
            local.get 5
            i32.gt_s
            br_if 0 (;@4;)
            local.get 1
            i32.load
            local.tee 11
            local.get 4
            i32.gt_s
            br_if 0 (;@4;)
            local.get 9
            i64.extend_i32_s
            local.get 11
            i64.extend_i32_s
            i64.sub
            local.tee 12
            i64.const 0
            i64.le_s
            br_if 0 (;@4;)
            local.get 8
            i64.extend_i32_s
            local.get 10
            i64.extend_i32_s
            i64.sub
            local.tee 13
            i64.const 0
            i64.le_s
            br_if 0 (;@4;)
            local.get 12
            local.get 13
            i64.or
            i64.const 2147483647
            i64.gt_u
            br_if 0 (;@4;)
            local.get 2
            local.get 4
            local.get 5
            local.get 6
            local.get 4
            i32.sub
            local.get 7
            local.get 5
            i32.sub
            local.get 2
            i32.load
            i32.load offset=20
            call_indirect (type 9)
            br 3 (;@1;)
          end
          local.get 3
          local.get 0
          v128.load align=4
          v128.store align=8
          local.get 3
          local.get 3
          local.get 1
          call $fn_248
          i32.eqz
          br_if 2 (;@1;)
          local.get 2
          local.get 3
          i32.load
          local.tee 0
          local.get 3
          i32.load offset=4
          local.tee 1
          local.get 3
          i32.load offset=8
          local.get 0
          i32.sub
          local.get 3
          i32.load offset=12
          local.get 1
          i32.sub
          local.get 2
          i32.load
          i32.load offset=20
          call_indirect (type 9)
          br 2 (;@1;)
        end
        local.get 3
        local.get 1
        local.get 0
        call $fn_921
        local.tee 0
        i32.load8_u offset=60
        br_if 1 (;@1;)
        loop  ;; label = @3
          local.get 2
          local.get 0
          i32.load offset=44
          local.tee 1
          local.get 0
          i32.load offset=48
          local.tee 4
          local.get 0
          i32.load offset=52
          local.get 1
          i32.sub
          local.get 0
          i32.load offset=56
          local.get 4
          i32.sub
          local.get 2
          i32.load
          i32.load offset=20
          call_indirect (type 9)
          local.get 0
          call $fn_920
          local.get 0
          i32.load8_u offset=60
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 2
      local.get 4
      local.get 5
      local.get 6
      local.get 4
      i32.sub
      local.get 7
      local.get 5
      i32.sub
      local.get 2
      i32.load
      i32.load offset=20
      call_indirect (type 9)
    end
    local.get 3
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 1803
  ;; Public source: SkPathStroker::cubicPerpRay(SkPoint const*, float, SkPoint*, SkPoint*, SkPoint*) const | src/core/SkStroke.cpp | match: exact
  (func $fn_1803 (type 112) (param i32 i32 f32 i32 i32 i32)
    (local i32 i32 i32 f32 v128 v128)
    global.get 0
    i32.const -64
    i32.add
    local.tee 6
    global.set 0
    local.get 1
    local.get 2
    local.get 3
    local.get 6
    i32.const 56
    i32.add
    call $fn_1290
    block  ;; label = @1
      local.get 6
      f32.load offset=56
      f32.const 0x0p+0 (;=0;)
      f32.ne
      br_if 0 (;@1;)
      local.get 6
      f32.load offset=60
      f32.const 0x0p+0 (;=0;)
      f32.ne
      br_if 0 (;@1;)
      local.get 1
      i32.const 4
      i32.add
      local.set 8
      local.get 1
      i32.const 24
      i32.add
      local.set 7
      block  ;; label = @2
        local.get 6
        block (result v128)  ;; label = @3
          local.get 2
          f32.abs
          f32.const 0x1p-12 (;=0.000244141;)
          f32.le
          if  ;; label = @4
            local.get 1
            v128.load64_zero offset=16 align=4
            local.get 1
            v128.load64_zero align=4
            f32x4.sub
            br 1 (;@3;)
          end
          f32.const 0x1p+0 (;=1;)
          local.get 2
          f32.sub
          f32.abs
          f32.const 0x1p-12 (;=0.000244141;)
          f32.le
          if  ;; label = @4
            local.get 1
            v128.load64_zero offset=24 align=4
            local.get 1
            v128.load64_zero offset=8 align=4
            f32x4.sub
            br 1 (;@3;)
          end
          local.get 1
          local.get 6
          local.get 2
          call $fn_943
          local.get 6
          local.get 6
          v128.load64_zero offset=24
          local.tee 11
          local.get 6
          v128.load offset=16
          f32x4.sub
          local.tee 10
          f32x4.extract_lane 1
          local.tee 2
          f32.store offset=60
          local.get 6
          local.get 10
          f32x4.extract_lane 0
          local.tee 9
          f32.store offset=56
          local.get 9
          f32.const 0x0p+0 (;=0;)
          f32.ne
          br_if 1 (;@2;)
          local.get 2
          f32.const 0x0p+0 (;=0;)
          f32.ne
          br_if 1 (;@2;)
          local.get 6
          i32.const 4
          i32.or
          local.set 8
          local.get 6
          i32.const 24
          i32.add
          local.set 7
          local.get 6
          local.set 1
          local.get 11
          local.get 6
          v128.load64_zero offset=8
          f32x4.sub
        end
        local.tee 10
        f32x4.extract_lane 1
        f32.store offset=60
        local.get 6
        local.get 10
        f32x4.extract_lane 0
        f32.store offset=56
      end
      local.get 10
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      f32x4.eq
      local.tee 10
      i64x2.extract_lane 0
      local.get 10
      i64x2.extend_low_i32x4_s
      i64x2.extract_lane 1
      i64.and
      i32.wrap_i64
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      f32.load
      local.set 2
      local.get 7
      f32.load
      local.set 9
      local.get 6
      local.get 7
      f32.load offset=4
      local.get 8
      f32.load
      f32.sub
      f32.store offset=60
      local.get 6
      local.get 9
      local.get 2
      f32.sub
      f32.store offset=56
    end
    block (result f32)  ;; label = @1
      local.get 6
      i32.const 56
      i32.add
      local.get 0
      f32.load
      call $fn_636
      if  ;; label = @2
        local.get 6
        f32.load offset=56
        local.set 2
        local.get 6
        f32.load offset=60
        br 1 (;@1;)
      end
      local.get 0
      f32.load
      local.set 2
      local.get 6
      i32.const 0
      i32.store offset=60
      local.get 6
      local.get 2
      f32.store offset=56
      f32.const 0x0p+0 (;=0;)
    end
    local.set 9
    local.get 4
    local.get 3
    f32.load
    local.get 9
    local.get 0
    i32.load offset=1320
    f32.convert_i32_s
    local.tee 9
    f32.mul
    f32.add
    f32.store
    local.get 4
    local.get 3
    f32.load offset=4
    local.get 2
    local.get 9
    f32.mul
    f32.sub
    f32.store offset=4
    local.get 5
    if  ;; label = @1
      local.get 5
      local.get 6
      i64.load offset=56
      i64.store align=4
    end
    local.get 6
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 1804
  ;; Direct call path from pencil_picture_serialize
  (func $via_picture_serialize_1804 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=148
    local.set 2
    local.get 0
    i32.const 0
    i32.store offset=148
    local.get 2
    if  ;; label = @1
      local.get 2
      i32.load offset=4
      local.tee 1
      if  ;; label = @2
        local.get 1
        call $free
      end
      local.get 2
      call $free
    end
    local.get 0
    i32.load offset=144
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=144
    local.get 1
    if  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.const 4
        i32.sub
        local.tee 5
        i32.load
        local.tee 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        local.get 3
        i32.const 2
        i32.shl
        i32.add
        local.set 2
        block  ;; label = @3
          local.get 3
          i32.const 1
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.const 4
          i32.sub
          local.tee 2
          i32.load
          local.tee 4
          i32.eqz
          br_if 0 (;@3;)
          local.get 4
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 4
          local.get 4
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        local.get 3
        i32.const 1073741823
        i32.and
        i32.const 1
        i32.eq
        br_if 0 (;@2;)
        loop  ;; label = @3
          block  ;; label = @4
            local.get 2
            i32.const 4
            i32.sub
            i32.load
            local.tee 3
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 3
            local.get 3
            i32.load
            i32.load offset=8
            call_indirect (type 0)
          end
          block  ;; label = @4
            local.get 2
            i32.const 8
            i32.sub
            local.tee 2
            i32.load
            local.tee 3
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 3
            local.get 3
            i32.load
            i32.load offset=8
            call_indirect (type 0)
          end
          local.get 1
          local.get 2
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 5
      call $free
    end
    local.get 0
    i32.load offset=132
    local.tee 1
    if  ;; label = @1
      local.get 0
      i32.load offset=128
      local.tee 2
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      local.set 3
      loop  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.load
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 1
          local.get 1
          i32.load
          i32.load offset=8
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
    i32.load8_u offset=136
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=128
      call $free_if_nonzero_208
    end
    local.get 0
    i32.load offset=120
    local.tee 1
    if  ;; label = @1
      local.get 0
      i32.load offset=116
      local.tee 2
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      local.set 3
      loop  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.load
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 1
          local.get 1
          i32.load
          i32.load offset=8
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
    i32.load8_u offset=124
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=116
      call $free_if_nonzero_208
    end
    local.get 0
    i32.load offset=108
    local.tee 1
    if  ;; label = @1
      local.get 0
      i32.load offset=104
      local.tee 2
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      local.set 3
      loop  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.load
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.const -1
          i32.atomic.rmw.add
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 1
          call $free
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
    i32.load8_u offset=112
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=104
      call $free_if_nonzero_208
    end
    local.get 0
    i32.load offset=96
    local.tee 1
    if  ;; label = @1
      local.get 0
      i32.load offset=92
      local.tee 2
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      local.set 3
      loop  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.load
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.const -1
          i32.atomic.rmw.add
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 1
          call $fn_756
          call $free_if_nonzero_208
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
    i32.load8_u offset=100
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=92
      call $free_if_nonzero_208
    end
    local.get 0
    i32.load offset=84
    local.tee 1
    if  ;; label = @1
      local.get 0
      i32.load offset=80
      local.tee 2
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      local.set 3
      loop  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.load
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 1
          local.get 1
          i32.load
          i32.load offset=8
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
    i32.load8_u offset=88
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=80
      call $free_if_nonzero_208
    end
    local.get 0
    i32.load offset=72
    local.tee 1
    if  ;; label = @1
      local.get 0
      i32.load offset=68
      local.tee 2
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      local.set 3
      loop  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.load
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 1
          local.get 1
          i32.load
          i32.load offset=8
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
    i32.load8_u offset=76
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=68
      call $free_if_nonzero_208
    end
    local.get 0
    i32.const 36
    i32.add
    call $fn_246
    local.get 0
    i32.const 28
    i32.add
    call $fn_217
    drop
    block  ;; label = @1
      local.get 0
      i32.load offset=24
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=4
      local.tee 1
      if  ;; label = @2
        local.get 2
        i32.load offset=12
        local.get 2
        i32.load offset=8
        local.get 1
        call_indirect (type 2)
      end
      local.get 2
      call $free
    end
    local.get 0
    i32.load offset=16
    local.tee 1
    if  ;; label = @1
      local.get 0
      i32.load offset=12
      local.tee 2
      local.get 1
      i32.const 3
      i32.shl
      i32.add
      local.set 1
      loop  ;; label = @2
        local.get 2
        call $fn_217
        i32.const 8
        i32.add
        local.tee 2
        local.get 1
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load8_u offset=20
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=12
      call $free_if_nonzero_208
    end
    local.get 0
    i32.load offset=4
    local.tee 1
    if  ;; label = @1
      local.get 0
      i32.load
      local.tee 2
      local.get 1
      i32.const 52
      i32.mul
      i32.add
      local.set 1
      loop  ;; label = @2
        local.get 2
        call $fn_249
        i32.const 52
        i32.add
        local.tee 2
        local.get 1
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load8_u offset=8
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load
      call $free_if_nonzero_208
    end
    local.get 0)
  ;; Function 1805
  ;; Public source: SkBlendMode SkReadBuffer::read32LE<SkBlendMode>(SkBlendMode) | src/core/SkPicturePlayback.cpp | match: exact
  (func $fn_1805 (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 1
    local.get 0
    call $fn_269
    local.tee 2
    i32.lt_u
    if  ;; label = @1
      local.get 0
      i32.load8_u offset=97
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 1
        i32.store8 offset=97
        local.get 0
        local.get 0
        i32.load offset=4
        i32.store
      end
    end
    i32.const 0
    local.get 2
    local.get 0
    i32.load8_u offset=97
    select)
  ;; Function 1806
  (func $fn_1806 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.const 1
    i32.store offset=4
    local.get 0
    i32.const 914988
    i32.store
    local.get 0
    i32.const 8
    i32.add
    local.set 4
    local.get 1
    i32.load
    local.tee 5
    if  ;; label = @1
      local.get 5
      i32.const 1
      i32.atomic.rmw.add
      drop
    end
    local.get 4
    local.get 5
    i32.store
    local.get 4
    local.get 1
    i64.load offset=4 align=4
    i64.store offset=4 align=4
    local.get 0
    local.get 1
    i64.load offset=12 align=4
    i64.store offset=20 align=4
    local.get 0
    local.get 2
    if (result i32)  ;; label = @1
      local.get 2
    else
      call $fn_1205
    end
    i32.store offset=28
    local.get 0
    i32.const 0
    i32.store8 offset=52
    local.get 0
    i64.const 17179869184
    i64.store offset=44 align=4
    local.get 0
    local.get 0
    i32.const 32
    i32.add
    i32.store offset=40
    local.get 0
    i32.const 914724
    i32.store
    local.get 3
    i32.load
    if  ;; label = @1
      local.get 0
      i32.const 40
      i32.add
      local.get 3
      call $fn_311
      drop
    end
    local.get 0)
  ;; Function 1807
  ;; Direct callers in the API: pencil_picture_make_shader
  (func $fn_1807 (type 0) (param i32)
    (local i32)
    i32.const 8
    call $allocate_or_abort_207
    local.tee 1
    i32.const 1
    i32.store offset=4
    local.get 1
    i32.const 939912
    i32.store
    local.get 1
    i32.const 914580
    i32.store
    local.get 0
    local.get 1
    i32.store)
  ;; Function 1808
  ;; Public source: void SkSpanPriv::Copy<SkPoint, 4294967295ul>(SkSpan<SkPoint, 4294967295ul>, std::__2::type_identity<SkSpan<SkPoint const, 4294967295ul>>::type)::'lambda'()::operator()() const | src/core/SkPathData.cpp | match: likely
  (func $fn_1808 (type 25)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    i32.const 31
    i32.store offset=4
    local.get 0
    i32.const 111200
    i32.store offset=8
    local.get 0
    i32.const 56176
    i32.store
    i32.const 125774
    local.get 0
    call $fn_231
    unreachable)
  ;; Function 1809
  ;; Public source: SkBlitter::blitMask(SkMask const&, SkIRect const&) | src/core/SkBlitter.cpp | match: close
  ;; Initial table slot: 1030
  (func $fn_1809 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 144
    i32.sub
    local.tee 9
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.load8_u offset=24
          br_table 0 (;@3;) 1 (;@2;) 1 (;@2;) 1 (;@2;) 2 (;@1;) 1 (;@2;)
        end
        local.get 1
        i32.load
        local.get 2
        i32.load
        local.tee 7
        local.get 1
        i32.load offset=4
        local.tee 10
        i32.sub
        local.tee 5
        i32.const 3
        i32.shr_s
        i32.add
        local.get 1
        i32.load offset=20
        local.tee 11
        local.get 2
        i32.load offset=4
        local.tee 3
        local.get 1
        i32.load offset=8
        i32.sub
        i32.mul
        i32.add
        local.set 6
        local.get 2
        i32.load offset=12
        local.get 3
        i32.sub
        local.set 4
        local.get 2
        i32.load offset=8
        local.set 12
        block  ;; label = @3
          local.get 7
          local.get 10
          i32.ne
          br_if 0 (;@3;)
          local.get 12
          local.get 1
          i32.load offset=12
          i32.ne
          br_if 0 (;@3;)
          local.get 4
          i32.const 0
          i32.le_s
          br_if 2 (;@1;)
          loop  ;; label = @4
            local.get 0
            local.get 7
            local.get 3
            local.get 6
            i32.const 255
            local.get 1
            i32.load offset=12
            local.get 1
            i32.load offset=4
            i32.const -1
            i32.xor
            i32.add
            local.tee 2
            i32.const 3
            i32.shr_s
            i32.const 1
            i32.add
            i32.const 32640
            local.get 2
            i32.const 7
            i32.and
            i32.shr_u
            i32.const 255
            i32.and
            call $fn_5870
            local.get 3
            i32.const 1
            i32.add
            local.set 3
            local.get 6
            local.get 11
            i32.add
            local.set 6
            local.get 4
            i32.const 1
            i32.gt_u
            local.get 4
            i32.const 1
            i32.sub
            local.set 4
            br_if 0 (;@4;)
          end
          br 2 (;@1;)
        end
        local.get 4
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 12
        local.get 7
        local.get 5
        i32.const 7
        i32.and
        local.tee 2
        i32.sub
        local.tee 7
        i32.const -1
        i32.xor
        i32.add
        local.tee 1
        i32.const 3
        i32.shr_s
        i32.const 1
        i32.add
        local.set 10
        i32.const 255
        local.get 2
        i32.shr_u
        local.set 5
        i32.const 32640
        local.get 1
        i32.const 7
        i32.and
        i32.shr_u
        i32.const 255
        i32.and
        local.set 2
        loop  ;; label = @3
          local.get 0
          local.get 7
          local.get 3
          local.get 6
          local.get 5
          local.get 10
          local.get 2
          call $fn_5870
          local.get 3
          i32.const 1
          i32.add
          local.set 3
          local.get 6
          local.get 11
          i32.add
          local.set 6
          local.get 4
          i32.const 1
          i32.gt_u
          local.get 4
          i32.const 1
          i32.sub
          local.set 4
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 2
        i32.load offset=8
        local.get 2
        i32.load
        local.tee 4
        i32.sub
        local.tee 3
        i32.const 1
        i32.add
        local.tee 5
        i32.const 65
        i32.ge_u
        if  ;; label = @3
          local.get 5
          i32.const 2
          call $fn_277
          local.set 8
          local.get 2
          i32.load
          local.set 4
          br 1 (;@2;)
        end
        local.get 9
        i32.const 16
        i32.add
        i32.const 0
        local.get 5
        select
        local.set 8
      end
      local.get 9
      local.get 8
      i32.store offset=12
      local.get 1
      i32.load offset=20
      local.set 11
      local.get 1
      i32.load offset=8
      local.set 12
      local.get 1
      i32.load offset=4
      local.set 7
      local.get 1
      i32.load
      local.set 10
      local.get 2
      i32.load offset=4
      local.set 6
      local.get 8
      i32.const 1
      local.get 3
      i32.const 909788
      i32.load
      call_indirect (type 4)
      local.get 8
      local.get 3
      i32.const 1
      i32.shl
      i32.add
      i32.const 0
      i32.store16
      block  ;; label = @2
        local.get 2
        i32.load offset=12
        local.get 2
        i32.load offset=4
        local.tee 3
        i32.sub
        local.tee 5
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 4
        local.get 10
        i32.add
        local.get 7
        i32.sub
        local.get 6
        local.get 12
        i32.sub
        local.get 11
        i32.mul
        i32.add
        local.set 4
        local.get 5
        i32.const 1
        i32.and
        if (result i32)  ;; label = @3
          local.get 0
          local.get 2
          i32.load
          local.get 3
          local.get 4
          local.get 8
          local.get 0
          i32.load
          i32.load offset=12
          call_indirect (type 9)
          local.get 3
          i32.const 1
          i32.add
          local.set 3
          local.get 4
          local.get 1
          i32.load offset=20
          i32.add
          local.set 4
          local.get 5
          i32.const 1
          i32.sub
        else
          local.get 5
        end
        local.set 6
        local.get 5
        i32.const 1
        i32.eq
        br_if 0 (;@2;)
        loop  ;; label = @3
          local.get 0
          local.get 2
          i32.load
          local.get 3
          local.get 4
          local.get 8
          local.get 0
          i32.load
          i32.load offset=12
          call_indirect (type 9)
          local.get 0
          local.get 2
          i32.load
          local.get 3
          i32.const 1
          i32.add
          local.get 4
          local.get 1
          i32.load offset=20
          i32.add
          local.tee 5
          local.get 8
          local.get 0
          i32.load
          i32.load offset=12
          call_indirect (type 9)
          local.get 3
          i32.const 2
          i32.add
          local.set 3
          local.get 5
          local.get 1
          i32.load offset=20
          i32.add
          local.set 4
          local.get 6
          i32.const 3
          i32.sub
          local.get 6
          i32.const 2
          i32.sub
          local.set 6
          i32.const -2
          i32.lt_u
          br_if 0 (;@3;)
        end
      end
      local.get 9
      i32.load offset=12
      local.tee 0
      local.get 9
      i32.const 16
      i32.add
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      call $free_if_nonzero_208
    end
    local.get 9
    i32.const 144
    i32.add
    global.set 0)
  ;; Function 1810
  ;; Public source: SkSL::Type::slotType(unsigned long) const | src/sksl/ir/SkSLType.cpp | match: exact
  ;; Initial table slot: 966, 2274, 2368, 2384, 2391, 2409
  (func $fn_1810 (type 3) (param i32 i32) (result i32)
    local.get 0)
  ;; Function 1811
  ;; Public source: skcpu::Recorder::TODO() | src/cpu/Recorder.cpp | match: likely
  (func $fn_1811 (type 19) (result i32)
    (local i32)
    block  ;; label = @1
      i32.const 1853392
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1853392
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 16
      call $allocate_or_abort_207
      local.tee 0
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store align=8
      local.get 0
      i32.const 1
      i32.store offset=12
      local.get 0
      i64.const 0
      i64.store offset=4 align=4
      local.get 0
      i32.const 912944
      i32.store
      local.get 0
      i32.const 912980
      i32.store
      i32.const 1853388
      local.get 0
      i32.store
      i32.const 1853392
      i32.const 257
      i32.store16 align=1
    end
    i32.const 1853388
    i32.load)
  ;; Function 1812
  ;; Initial table slot: 890, 3252, 3306, 3320, 7211, 7218
  (func $fn_1812 (type 0) (param i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=8
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 0
    call $free)
  ;; Function 1813
  (func $fn_1813 (type 2) (param i32 i32)
    (local i32 i32 i32)
    local.get 1
    call $fn_2705
    local.tee 2
    i32.const 1073741815
    i32.lt_u
    if  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.const 2
          i32.ge_u
          if  ;; label = @4
            local.get 2
            i32.const 1
            i32.or
            local.tee 4
            i32.const 1
            i32.add
            call $fn_1573
            local.set 3
            local.get 0
            local.get 4
            i32.const 2147483647
            i32.sub
            i32.store offset=8
            local.get 0
            local.get 3
            i32.store
            local.get 0
            local.get 2
            i32.store offset=4
            br 1 (;@3;)
          end
          local.get 0
          local.get 2
          i32.store8 offset=11
          local.get 0
          local.set 3
          local.get 2
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 2
        i32.const 2
        i32.shl
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        local.get 1
        local.get 0
        memory.copy
      end
      local.get 3
      local.get 2
      i32.const 2
      i32.shl
      i32.add
      i32.const 0
      i32.store
      return
    end
    call $fn_237
    unreachable)
  ;; Function 1814
  ;; Public source: void std::__2::__double_or_nothing[abi:nqn230103]<unsigned int>(std::__2::unique_ptr<unsigned int, void (*)(void*)>&, unsigned int*&, unsigned int*&) | match: exact
  (func $fn_1814 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    local.get 1
    i32.load
    local.set 7
    i32.const 0
    local.get 0
    i32.load
    local.tee 5
    local.get 0
    i32.load offset=4
    i32.const 9038
    i32.eq
    local.tee 4
    select
    i32.const -1
    i32.const 4
    local.get 2
    i32.load
    local.tee 3
    local.get 5
    i32.sub
    local.tee 6
    i32.const 1
    i32.shl
    local.get 3
    local.get 5
    i32.eq
    select
    local.get 6
    i32.const 2147483647
    i32.ge_u
    select
    local.tee 8
    call $fn_229
    local.tee 3
    if  ;; label = @1
      block  ;; label = @2
        local.get 4
        i32.eqz
        if  ;; label = @3
          local.get 0
          local.get 3
          i32.store
          br 1 (;@2;)
        end
        local.get 0
        i32.load
        local.set 4
        local.get 6
        if  ;; label = @3
          local.get 3
          local.get 4
          local.get 6
          memory.copy
        end
        local.get 0
        local.get 3
        i32.store
        local.get 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        local.get 0
        i32.load offset=4
        call_indirect (type 0)
        local.get 0
        i32.load
        local.set 3
      end
      local.get 0
      i32.const 9039
      i32.store offset=4
      local.get 1
      local.get 3
      local.get 7
      local.get 5
      i32.sub
      i32.add
      i32.store
      local.get 2
      local.get 0
      i32.load
      local.get 8
      i32.const -4
      i32.and
      i32.add
      i32.store
      return
    end
    call $fn_237
    unreachable)
  ;; Function 1815
  ;; Public source: SkRasterPipeline::compile() const | src/core/SkRasterPipeline.cpp | match: exact
  (func $fn_1815 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 1
    i32.load offset=8
    i32.eqz
    if  ;; label = @1
      local.get 0
      i32.const 912440
      i32.store
      local.get 0
      local.get 0
      i32.store offset=16
      return
    end
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.load offset=16
            i32.const 2
            i32.const 1
            local.get 1
            i32.load offset=4
            select
            i32.add
            local.tee 6
            i32.const 536870912
            i32.ge_u
            br_if 0 (;@4;)
            i32.const 0
            local.get 1
            i32.load
            local.tee 5
            i32.load offset=4
            local.tee 3
            i32.sub
            i32.const 3
            i32.and
            local.tee 2
            local.get 6
            i32.const 3
            i32.shl
            local.tee 4
            i32.or
            local.get 5
            i32.load offset=8
            local.get 3
            i32.sub
            i32.gt_u
            if  ;; label = @5
              local.get 5
              local.get 4
              i32.const 4
              call $fn_232
              i32.const 0
              local.get 5
              i32.load offset=4
              local.tee 3
              i32.sub
              i32.const 3
              i32.and
              local.set 2
            end
            local.get 5
            local.get 2
            local.get 3
            i32.add
            local.tee 9
            local.get 4
            i32.add
            i32.store offset=4
            block  ;; label = @5
              local.get 6
              i32.eqz
              br_if 0 (;@5;)
              local.get 4
              i32.eqz
              br_if 0 (;@5;)
              local.get 9
              i32.const 0
              local.get 4
              memory.fill
            end
            local.get 1
            i32.load offset=48
            local.tee 7
            i32.const 15790321
            i32.ge_u
            br_if 0 (;@4;)
            i32.const 0
            local.get 1
            i32.load
            local.tee 5
            i32.load offset=4
            local.tee 3
            i32.sub
            i32.const 3
            i32.and
            local.tee 2
            local.get 7
            i32.const 272
            i32.mul
            local.tee 4
            i32.or
            local.get 5
            i32.load offset=8
            local.get 3
            i32.sub
            i32.gt_u
            if  ;; label = @5
              local.get 5
              local.get 4
              i32.const 4
              call $fn_232
              i32.const 0
              local.get 5
              i32.load offset=4
              local.tee 3
              i32.sub
              i32.const 3
              i32.and
              local.set 2
            end
            local.get 5
            local.get 2
            local.get 3
            i32.add
            local.tee 10
            local.get 4
            i32.add
            i32.store offset=4
            local.get 7
            if  ;; label = @5
              i32.const 0
              local.set 2
              local.get 4
              if  ;; label = @6
                local.get 10
                i32.const 0
                local.get 4
                memory.fill
              end
              loop  ;; label = @6
                local.get 2
                local.get 1
                i32.load offset=48
                i32.ge_s
                br_if 3 (;@3;)
                local.get 10
                local.get 2
                i32.const 272
                i32.mul
                i32.add
                local.tee 4
                local.get 1
                i32.load offset=44
                local.get 2
                i32.const 12
                i32.mul
                i32.add
                local.tee 3
                i64.load align=4
                i64.store offset=256 align=4
                local.get 4
                local.get 3
                i32.load offset=8
                i32.store offset=264
                local.get 4
                i32.const 0
                i32.store offset=268
                local.get 4
                i32.const 0
                i32.const 256
                memory.fill
                local.get 2
                i32.const 1
                i32.add
                local.tee 2
                local.get 7
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 9
            local.get 6
            i32.const 3
            i32.shl
            i32.add
            local.set 8
            local.get 1
            i32.load offset=12
            local.set 4
            i32.const 1853372
            i32.load8_u
            local.get 1
            i32.load offset=4
            local.tee 5
            i32.or
            if  ;; label = @5
              local.get 1
              i32.load offset=8
              local.set 2
              br 3 (;@2;)
            end
            i32.const 912424
            i32.load
            local.set 2
            local.get 8
            i32.const 4
            i32.sub
            i32.const 0
            i32.store
            local.get 8
            i32.const 8
            i32.sub
            local.tee 6
            local.get 2
            i32.store
            local.get 1
            i32.load offset=8
            local.set 2
            i32.const 912428
            local.set 1
            local.get 2
            i32.eqz
            br_if 3 (;@1;)
            local.get 2
            local.set 3
            loop  ;; label = @5
              local.get 3
              i32.load offset=4
              local.tee 1
              i32.const 109
              i32.gt_s
              br_if 3 (;@2;)
              local.get 1
              i32.const 2
              i32.shl
              i32.const 911984
              i32.add
              i32.load
              local.tee 1
              i32.eqz
              br_if 3 (;@2;)
              local.get 6
              i32.const 4
              i32.sub
              local.get 3
              i32.load offset=8
              i32.store
              local.get 6
              i32.const 8
              i32.sub
              local.tee 6
              local.get 1
              i32.store
              i32.const 912428
              local.set 1
              local.get 3
              i32.load
              local.tee 3
              br_if 0 (;@5;)
            end
            br 3 (;@1;)
          end
          call $fn_225
        end
        unreachable
      end
      i32.const 911968
      i32.load
      local.set 1
      local.get 8
      i32.const 4
      i32.sub
      i32.const 0
      i32.store
      local.get 8
      i32.const 8
      i32.sub
      local.tee 3
      local.get 1
      i32.store
      local.get 2
      if  ;; label = @2
        loop  ;; label = @3
          local.get 2
          i32.load offset=4
          i32.const 2
          i32.shl
          i32.const 909856
          i32.add
          i32.load
          local.set 1
          local.get 3
          i32.const 4
          i32.sub
          local.get 2
          i32.load offset=8
          i32.store
          local.get 3
          i32.const 8
          i32.sub
          local.tee 3
          local.get 1
          i32.store
          local.get 2
          i32.load
          local.tee 2
          br_if 0 (;@3;)
        end
      end
      i32.const 911972
      local.set 1
      local.get 5
      i32.eqz
      br_if 0 (;@1;)
      i32.const 910300
      i32.load
      local.set 1
      local.get 3
      i32.const 4
      i32.sub
      local.get 5
      i32.store
      local.get 3
      i32.const 8
      i32.sub
      local.get 1
      i32.store
      i32.const 911972
      local.set 1
    end
    local.get 1
    i32.load
    local.set 1
    i32.const 24
    call $allocate_or_abort_207
    local.tee 2
    local.get 4
    i32.store offset=20
    local.get 2
    local.get 7
    i32.store offset=16
    local.get 2
    local.get 10
    i32.store offset=12
    local.get 2
    local.get 9
    i32.store offset=8
    local.get 2
    local.get 1
    i32.store offset=4
    local.get 2
    i32.const 912476
    i32.store
    local.get 0
    local.get 2
    i32.store offset=16)
  ;; Function 1816
  ;; Public source: SkRasterPipeline::appendClampIfNormalized(SkImageInfo const&) | src/core/SkRasterPipeline.cpp | match: exact
  (func $fn_1816 (type 2) (param i32 i32)
    (local i32 i32 i32)
    local.get 1
    i32.load offset=4
    local.tee 1
    i32.const 29
    i32.le_u
    if  ;; label = @1
      i32.const 1
      local.get 1
      i32.shl
      i32.const 1066985471
      i32.and
      if  ;; label = @2
        local.get 0
        i32.load offset=8
        local.set 4
        i32.const 0
        local.get 0
        i32.load
        local.tee 1
        i32.load offset=4
        local.tee 2
        i32.sub
        i32.const 3
        i32.and
        local.tee 3
        i32.const 12
        i32.or
        local.get 1
        i32.load offset=8
        local.get 2
        i32.sub
        i32.gt_u
        if  ;; label = @3
          local.get 1
          i32.const 12
          i32.const 4
          call $fn_232
          i32.const 0
          local.get 1
          i32.load offset=4
          local.tee 2
          i32.sub
          i32.const 3
          i32.and
          local.set 3
        end
        local.get 1
        local.get 2
        local.get 3
        i32.add
        local.tee 1
        i32.const 12
        i32.add
        i32.store offset=4
        local.get 1
        i64.const 3
        i64.store offset=4 align=4
        local.get 1
        local.get 4
        i32.store
        local.get 0
        local.get 1
        i32.store offset=8
        local.get 0
        local.get 0
        i32.load offset=16
        i32.const 1
        i32.add
        i32.store offset=16
      end
      return
    end
    unreachable)
  ;; Function 1817
  (func $fn_1817 (type 57) (param i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 3
        i32.load
        local.tee 11
        local.get 2
        i32.ne
        br_if 0 (;@2;)
        local.get 10
        i32.load offset=96
        local.get 0
        i32.eq
        if (result i32)  ;; label = @3
          i32.const 43
        else
          local.get 0
          local.get 10
          i32.load offset=100
          i32.ne
          br_if 1 (;@2;)
          i32.const 45
        end
        local.set 10
        local.get 3
        local.get 11
        i32.const 1
        i32.add
        i32.store
        local.get 11
        local.get 10
        i32.store8
        br 1 (;@1;)
      end
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          local.get 5
          i32.ne
          br_if 0 (;@3;)
          local.get 6
          local.get 7
          i32.const 255
          i32.and
          local.get 7
          i32.extend8_s
          i32.const 0
          i32.lt_s
          select
          i32.eqz
          br_if 0 (;@3;)
          i32.const 0
          local.set 7
          local.get 9
          i32.load
          local.tee 0
          local.get 8
          i32.sub
          i32.const 159
          i32.gt_s
          br_if 1 (;@2;)
          local.get 4
          i32.load
          local.set 1
          local.get 9
          local.get 0
          i32.const 4
          i32.add
          i32.store
          local.get 0
          local.get 1
          i32.store
          br 2 (;@1;)
        end
        i32.const -1
        local.set 7
        local.get 10
        local.get 10
        i32.const 104
        i32.add
        local.get 0
        call $fn_3637
        local.get 10
        i32.sub
        i32.const 2
        i32.shr_s
        local.tee 0
        i32.const 23
        i32.gt_s
        br_if 0 (;@2;)
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 1
              i32.const 8
              i32.sub
              br_table 0 (;@5;) 2 (;@3;) 0 (;@5;) 1 (;@4;)
            end
            local.get 0
            local.get 1
            i32.lt_s
            br_if 1 (;@3;)
            br 2 (;@2;)
          end
          local.get 1
          i32.const 16
          i32.ne
          br_if 0 (;@3;)
          local.get 0
          i32.const 22
          i32.lt_s
          br_if 0 (;@3;)
          local.get 2
          local.get 11
          i32.eq
          br_if 1 (;@2;)
          local.get 11
          local.get 2
          i32.sub
          i32.const 2
          i32.gt_s
          br_if 1 (;@2;)
          local.get 11
          i32.const 1
          i32.sub
          i32.load8_u
          i32.const 48
          i32.ne
          br_if 1 (;@2;)
          local.get 4
          i32.const 0
          i32.store
          local.get 3
          local.get 11
          i32.const 1
          i32.add
          i32.store
          local.get 11
          local.get 0
          i32.load8_u offset=899536
          i32.store8
          i32.const 0
          return
        end
        local.get 3
        local.get 11
        i32.const 1
        i32.add
        i32.store
        local.get 11
        local.get 0
        i32.const 899536
        i32.add
        i32.load8_u
        i32.store8
        local.get 4
        local.get 4
        i32.load
        i32.const 1
        i32.add
        i32.store
        i32.const 0
        local.set 7
      end
      local.get 7
      return
    end
    local.get 4
    i32.const 0
    i32.store
    i32.const 0)
  ;; Function 1818
  (func $fn_1818 (type 57) (param i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 3
        i32.load
        local.tee 11
        local.get 2
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        i32.const 255
        i32.and
        local.tee 12
        local.get 10
        i32.load8_u offset=24
        i32.eq
        if (result i32)  ;; label = @3
          i32.const 43
        else
          local.get 12
          local.get 10
          i32.load8_u offset=25
          i32.ne
          br_if 1 (;@2;)
          i32.const 45
        end
        local.set 10
        local.get 3
        local.get 11
        i32.const 1
        i32.add
        i32.store
        local.get 11
        local.get 10
        i32.store8
        br 1 (;@1;)
      end
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          local.get 5
          i32.ne
          br_if 0 (;@3;)
          local.get 6
          local.get 7
          i32.const 255
          i32.and
          local.get 7
          i32.extend8_s
          i32.const 0
          i32.lt_s
          select
          i32.eqz
          br_if 0 (;@3;)
          i32.const 0
          local.set 7
          local.get 9
          i32.load
          local.tee 0
          local.get 8
          i32.sub
          i32.const 159
          i32.gt_s
          br_if 1 (;@2;)
          local.get 4
          i32.load
          local.set 1
          local.get 9
          local.get 0
          i32.const 4
          i32.add
          i32.store
          local.get 0
          local.get 1
          i32.store
          br 2 (;@1;)
        end
        i32.const -1
        local.set 7
        local.get 10
        local.get 10
        i32.const 26
        i32.add
        local.get 0
        call $fn_3640
        local.get 10
        i32.sub
        local.tee 0
        i32.const 23
        i32.gt_s
        br_if 0 (;@2;)
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 1
              i32.const 8
              i32.sub
              br_table 0 (;@5;) 2 (;@3;) 0 (;@5;) 1 (;@4;)
            end
            local.get 0
            local.get 1
            i32.lt_s
            br_if 1 (;@3;)
            br 2 (;@2;)
          end
          local.get 1
          i32.const 16
          i32.ne
          br_if 0 (;@3;)
          local.get 0
          i32.const 22
          i32.lt_s
          br_if 0 (;@3;)
          local.get 2
          local.get 11
          i32.eq
          br_if 1 (;@2;)
          local.get 11
          local.get 2
          i32.sub
          i32.const 2
          i32.gt_s
          br_if 1 (;@2;)
          local.get 11
          i32.const 1
          i32.sub
          i32.load8_u
          i32.const 48
          i32.ne
          br_if 1 (;@2;)
          local.get 4
          i32.const 0
          i32.store
          local.get 3
          local.get 11
          i32.const 1
          i32.add
          i32.store
          local.get 11
          local.get 0
          i32.load8_u offset=899536
          i32.store8
          i32.const 0
          return
        end
        local.get 3
        local.get 11
        i32.const 1
        i32.add
        i32.store
        local.get 11
        local.get 0
        i32.const 899536
        i32.add
        i32.load8_u
        i32.store8
        local.get 4
        local.get 4
        i32.load
        i32.const 1
        i32.add
        i32.store
        i32.const 0
        local.set 7
      end
      local.get 7
      return
    end
    local.get 4
    i32.const 0
    i32.store
    i32.const 0)
  ;; Function 1819
  ;; Public source: std::__2::basic_streambuf<char, std::__2::char_traits<char>>::~basic_streambuf() | match: exact
  ;; Initial table slot: 9056
  (func $fn_1819 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 898616
    i32.store
    local.get 0
    i32.const 4
    i32.add
    call $fn_1255
    local.get 0)
  ;; Function 1820
  ;; Public source: fmt_u | match: likely
  (func $fn_1820 (type 99) (param i64 i32) (result i32)
    (local i32 i32 i32 i64)
    local.get 0
    i64.const 4294967296
    i64.ge_u
    if  ;; label = @1
      loop  ;; label = @2
        local.get 1
        i32.const 1
        i32.sub
        local.tee 1
        local.get 0
        local.tee 5
        local.get 0
        i64.const 10
        i64.div_u
        local.tee 0
        i64.const 246
        i64.mul
        i64.add
        i32.wrap_i64
        i32.const 48
        i32.or
        i32.store8
        local.get 5
        i64.const 42949672959
        i64.gt_u
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i64.const 0
    i64.ne
    if  ;; label = @1
      local.get 0
      i32.wrap_i64
      local.set 2
      loop  ;; label = @2
        local.get 1
        i32.const 1
        i32.sub
        local.tee 1
        local.get 2
        i32.const 10
        i32.div_u
        local.tee 3
        i32.const 246
        i32.mul
        local.get 2
        i32.add
        i32.const 48
        i32.or
        i32.store8
        local.get 2
        i32.const 9
        i32.gt_u
        local.get 3
        local.set 2
        br_if 0 (;@2;)
      end
    end
    local.get 1)
  ;; Function 1821
  ;; Public source: __tandf | match: exact
  (func $fn_1821 (type 187) (param f64 i32) (result f32)
    (local f64 f64 f64)
    f64.const -0x1p+0 (;=-1;)
    local.get 0
    local.get 0
    local.get 0
    f64.mul
    local.tee 2
    f64.mul
    local.tee 3
    local.get 2
    local.get 2
    f64.mul
    local.tee 4
    f64.mul
    local.get 4
    local.get 2
    f64.const 0x1.362b9bf971bcdp-7 (;=0.00946565;)
    f64.mul
    f64.const 0x1.85dadfcecf44ep-9 (;=0.00297436;)
    f64.add
    f64.mul
    local.get 2
    f64.const 0x1.91df3908c33cep-6 (;=0.0245283;)
    f64.mul
    f64.const 0x1.b54c91d865afep-5 (;=0.0533812;)
    f64.add
    f64.add
    f64.mul
    local.get 3
    local.get 2
    f64.const 0x1.112fd38999f72p-3 (;=0.133392;)
    f64.mul
    f64.const 0x1.5554d3418c99fp-2 (;=0.333331;)
    f64.add
    f64.mul
    local.get 0
    f64.add
    f64.add
    local.tee 0
    f64.div
    local.get 0
    local.get 1
    select
    f32.demote_f64)
  ;; Function 1822
  ;; Direct callers in the API: pencil_path_get_segments, pencil_text_style_add_font_feature, pencil_text_style_add_shadow
  (func $fn_1822 (type 25)
    i32.const 62464
    i32.const 0
    call $fn_6028
    unreachable)
  ;; Function 1823
  ;; Direct callers in the API: pencil_paragraph_style_set_strut_style, pencil_path_get_segments, pencil_text_style_add_font_feature, pencil_text_style_add_shadow
  (func $fn_1823 (type 25)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    i32.const 38497
    i32.store
    i32.const 113999
    local.get 0
    call $fn_6028
    unreachable)
  ;; Function 1824
  ;; Public source: __floatunsitf | match: close
  (func $fn_1824 (type 2) (param i32 i32)
    (local i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    block (result i64)  ;; label = @1
      local.get 1
      i32.eqz
      if  ;; label = @2
        i64.const 0
        br 1 (;@1;)
      end
      local.get 2
      local.get 1
      i64.extend_i32_u
      i64.const 0
      i32.const 112
      local.get 1
      i32.clz
      local.tee 1
      i32.const 31
      i32.xor
      i32.sub
      call $fn_739
      local.get 2
      i64.load offset=8
      i64.const 281474976710656
      i64.xor
      i32.const 16414
      local.get 1
      i32.sub
      i64.extend_i32_u
      i64.const 48
      i64.shl
      i64.add
      local.set 3
      local.get 2
      i64.load
    end
    i64.store
    local.get 0
    local.get 3
    i64.store offset=8
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 1825
  ;; Public source: sbrk | match: likely
  (func $fn_1825 (type 1) (param i32) (result i32)
    (local i32 i64)
    block  ;; label = @1
      i32.const 1852992
      i32.load
      local.tee 1
      i64.extend_i32_u
      local.get 0
      i64.extend_i32_u
      i64.const 7
      i64.add
      i64.const 8589934584
      i64.and
      i64.add
      local.tee 2
      i64.const 4294967295
      i64.le_u
      if  ;; label = @2
        local.get 2
        i32.wrap_i64
        local.tee 0
        memory.size
        i32.const 16
        i32.shl
        i32.le_u
        br_if 1 (;@1;)
        local.get 0
        call $host_Ta
        br_if 1 (;@1;)
      end
      i32.const 1870720
      i32.const 48
      i32.store
      i32.const -1
      return
    end
    i32.const 1852992
    local.get 0
    i32.store
    local.get 1)
  ;; Function 1826
  ;; Public source: GrGLGpu::flushRenderTarget(GrGLRenderTarget*, bool) | src/gpu/ganesh/gl/GrGLGpu.cpp | match: close
  (func $fn_1826 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 112
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        local.get 1
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        i32.load offset=124
        local.tee 3
        local.get 0
        i32.load offset=808
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        i32.load8_u offset=812
        local.get 2
        i32.ne
        br_if 0 (;@2;)
        local.get 1
        local.get 2
        i32.add
        i32.load8_u offset=36
        i32.const 1
        i32.ne
        br_if 1 (;@1;)
      end
      local.get 1
      i32.const 36160
      local.get 2
      call $fn_2160
      local.get 0
      local.get 2
      i32.store8 offset=812
      local.get 0
      local.get 3
      i32.store offset=808
      local.get 4
      local.get 1
      local.get 1
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      i64.load offset=140 align=4
      local.tee 13
      i32.wrap_i64
      local.tee 2
      i32.store offset=16
      local.get 4
      i64.const 0
      i64.store offset=8 align=4
      local.get 4
      local.get 13
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      local.tee 3
      i32.store offset=20
      local.get 0
      i32.const 168
      i32.add
      local.get 4
      i32.const 8
      i32.add
      i32.const 16
      call $fn_219
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=72
      i32.load offset=4
      local.tee 5
      i32.const 3792
      i32.add
      i32.const 0
      i32.const 0
      local.get 2
      local.get 3
      local.get 5
      i32.load offset=3788
      call_indirect (type 9)
      local.get 0
      local.get 4
      v128.load offset=8 align=4
      v128.store offset=168 align=4
    end
    block (result i32)  ;; label = @1
      local.get 0
      i32.load offset=72
      i32.load offset=84
      local.tee 2
      i32.load8_u offset=171
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 0
        i32.load offset=8
        local.set 2
        local.get 4
        i32.const 8
        i32.add
        local.tee 3
        local.get 1
        local.get 1
        i32.load
        i32.load offset=40
        call_indirect (type 2)
        local.get 2
        local.get 3
        local.get 2
        i32.load
        i32.load offset=12
        call_indirect (type 3)
        local.set 2
        local.get 0
        i32.load offset=816
        local.set 3
        block  ;; label = @3
          block (result i32)  ;; label = @4
            local.get 2
            if  ;; label = @5
              i32.const 1
              local.set 2
              local.get 3
              i32.const 1
              i32.eq
              br_if 2 (;@3;)
              i32.const 1148
              local.set 3
              i32.const 1152
              br 1 (;@4;)
            end
            local.get 3
            i32.eqz
            br_if 1 (;@3;)
            i32.const 0
            local.set 2
            i32.const 928
            local.set 3
            i32.const 932
          end
          local.get 0
          i32.load offset=72
          i32.load offset=4
          local.tee 5
          i32.add
          i32.const 36281
          local.get 3
          local.get 5
          i32.add
          i32.load
          call_indirect (type 2)
          local.get 0
          local.get 2
          i32.store offset=816
        end
        local.get 4
        i32.const 8
        i32.add
        local.tee 2
        i32.load8_u offset=80
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 2
          local.get 2
          i32.load
          i32.load
          call_indirect (type 1)
          drop
        end
        local.get 2
        i32.const 0
        i32.store8 offset=80
        local.get 0
        i32.load offset=72
        i32.load offset=84
        local.set 2
      end
      local.get 2
      local.get 1
      i32.load offset=32
      i32.const 6
      i32.shl
      i32.add
      local.tee 3
      i32.load8_u offset=216
      i32.eqz
      if  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.load offset=244
          local.tee 6
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          local.get 3
          i32.load offset=240
          local.set 7
          i32.const 0
          local.set 2
          loop  ;; label = @4
            local.get 7
            local.get 2
            i32.const 20
            i32.mul
            i32.add
            local.tee 5
            i32.load offset=16
            local.tee 8
            i32.const 0
            i32.gt_s
            if  ;; label = @5
              local.get 5
              i32.load offset=12
              local.set 9
              i32.const 0
              local.set 5
              block  ;; label = @6
                loop  ;; label = @7
                  local.get 9
                  local.get 5
                  i32.const 20
                  i32.mul
                  i32.add
                  i32.load8_u offset=16
                  i32.eqz
                  if  ;; label = @8
                    local.get 8
                    local.get 5
                    i32.const 1
                    i32.add
                    local.tee 5
                    i32.ne
                    br_if 1 (;@7;)
                    br 2 (;@6;)
                  end
                end
                i32.const 1
                br 5 (;@1;)
              end
              local.get 2
              i32.const 1
              i32.add
              local.tee 2
              local.get 6
              i32.lt_s
              br_if 1 (;@4;)
              br 2 (;@3;)
            end
            local.get 2
            i32.const 1
            i32.add
            local.tee 2
            local.get 6
            i32.lt_s
            br_if 0 (;@4;)
          end
        end
        local.get 3
        i32.const 1
        i32.store8 offset=216
      end
      i32.const 0
    end
    if  ;; label = @1
      local.get 4
      i32.const 0
      i32.store offset=8
      local.get 0
      i32.load offset=72
      i32.load offset=4
      local.tee 2
      i32.const 1632
      i32.add
      i32.const 35739
      local.get 4
      i32.const 8
      i32.add
      local.get 2
      i32.load offset=1628
      call_indirect (type 4)
      local.get 4
      i32.const 0
      i32.store offset=4
      local.get 0
      i32.load offset=72
      i32.load offset=4
      local.tee 2
      i32.const 1632
      i32.add
      i32.const 35738
      local.get 4
      i32.const 4
      i32.add
      local.get 2
      i32.load offset=1628
      call_indirect (type 4)
      local.get 4
      i32.load offset=8
      local.set 2
      local.get 4
      i32.load offset=4
      local.set 3
      i32.const 0
      local.set 5
      local.get 0
      i32.load offset=72
      i32.load offset=84
      local.get 1
      i32.load offset=32
      i32.const 6
      i32.shl
      i32.add
      local.tee 0
      local.set 7
      local.get 0
      i32.load offset=244
      local.tee 10
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        local.get 7
        i32.load offset=240
        local.set 11
        loop  ;; label = @3
          block  ;; label = @4
            local.get 11
            local.get 5
            i32.const 20
            i32.mul
            i32.add
            local.tee 0
            i32.load offset=16
            local.tee 6
            i32.const 0
            i32.le_s
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=12
            local.set 8
            i32.const 0
            local.set 1
            local.get 6
            i32.const 1
            i32.ne
            if  ;; label = @5
              local.get 6
              i32.const 2147483646
              i32.and
              local.set 12
              i32.const 0
              local.set 9
              loop  ;; label = @6
                block  ;; label = @7
                  local.get 8
                  local.get 1
                  i32.const 20
                  i32.mul
                  i32.add
                  local.tee 0
                  i32.load8_u offset=16
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 2
                  local.get 0
                  i32.load offset=12
                  i32.eq
                  if  ;; label = @8
                    local.get 0
                    i32.load offset=4
                    local.get 3
                    i32.eq
                    br_if 1 (;@7;)
                  end
                  local.get 0
                  i32.const 0
                  i32.store offset=12
                end
                block  ;; label = @7
                  local.get 0
                  i32.load8_u offset=36
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 2
                  local.get 0
                  i32.load offset=32
                  i32.eq
                  if  ;; label = @8
                    local.get 0
                    i32.load offset=24
                    local.get 3
                    i32.eq
                    br_if 1 (;@7;)
                  end
                  local.get 0
                  i32.const 0
                  i32.store offset=32
                end
                local.get 1
                i32.const 2
                i32.add
                local.set 1
                local.get 9
                i32.const 2
                i32.add
                local.tee 9
                local.get 12
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 6
            i32.const 1
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            local.get 8
            local.get 1
            i32.const 20
            i32.mul
            i32.add
            local.tee 0
            i32.load8_u offset=16
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 2
            local.get 0
            i32.load offset=12
            i32.eq
            if  ;; label = @5
              local.get 0
              i32.load offset=4
              local.get 3
              i32.eq
              br_if 1 (;@4;)
            end
            local.get 0
            i32.const 0
            i32.store offset=12
          end
          local.get 5
          i32.const 1
          i32.add
          local.tee 5
          local.get 10
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 7
      i32.const 1
      i32.store8 offset=216
    end
    local.get 4
    i32.const 112
    i32.add
    global.set 0)
  ;; Function 1827
  ;; Public source: SkTBlockList<GrGLProgramDataManager::GLUniformInfo, 1>::reset() | src/gpu/ganesh/gl/GrGLUniformHandler.cpp (shared by several files) | match: likely
  (func $fn_1827 (type 0) (param i32)
    (local i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.load offset=4
          local.tee 1
          if  ;; label = @4
            i32.const 0
            local.get 1
            local.get 1
            i32.load offset=12
            i32.const 0
            i32.lt_s
            local.tee 3
            select
            local.set 1
            local.get 2
            i32.load offset=16
            local.tee 4
            i32.eqz
            br_if 1 (;@3;)
            local.get 1
            local.set 3
            br 2 (;@2;)
          end
          local.get 2
          i32.load offset=16
          local.tee 4
          i32.eqz
          br_if 2 (;@1;)
          br 1 (;@2;)
        end
        local.get 3
        br_if 1 (;@1;)
        block  ;; label = @3
          loop  ;; label = @4
            local.get 1
            i32.load offset=4
            local.tee 2
            i32.eqz
            br_if 1 (;@3;)
            local.get 2
            i32.load offset=12
            local.set 3
            local.get 1
            i32.load offset=16
            local.tee 4
            i32.eqz
            if  ;; label = @5
              local.get 2
              local.set 1
              local.get 3
              i32.const 0
              i32.lt_s
              br_if 4 (;@1;)
              br 1 (;@4;)
            end
          end
          local.get 2
          i32.const 0
          local.get 3
          i32.const 0
          i32.ge_s
          select
          local.set 3
          local.get 1
          local.set 2
          br 1 (;@2;)
        end
        local.get 1
        i32.load offset=16
        local.tee 4
        i32.eqz
        br_if 1 (;@1;)
        i32.const 0
        local.set 3
        local.get 1
        local.set 2
      end
      loop  ;; label = @2
        local.get 2
        local.get 4
        i32.add
        local.tee 1
        i32.const 32
        i32.add
        call $fn_209
        drop
        local.get 1
        i32.const 20
        i32.add
        call $fn_209
        drop
        local.get 1
        i32.const 16
        i32.add
        call $fn_209
        drop
        local.get 1
        i32.const 12
        i32.add
        call $fn_209
        drop
        local.get 4
        i32.const 40
        i32.sub
        local.tee 4
        i32.const 23
        i32.gt_s
        br_if 0 (;@2;)
        local.get 3
        i32.eqz
        br_if 1 (;@1;)
        block  ;; label = @3
          block  ;; label = @4
            local.get 3
            i32.load offset=4
            local.tee 1
            if  ;; label = @5
              i32.const 0
              local.get 1
              local.get 1
              i32.load offset=12
              i32.const 0
              i32.lt_s
              local.tee 6
              select
              local.set 5
              local.get 3
              local.tee 2
              i32.load offset=16
              local.tee 4
              i32.eqz
              br_if 1 (;@4;)
              br 2 (;@3;)
            end
            i32.const 0
            local.set 5
            local.get 3
            local.tee 2
            i32.load offset=16
            local.tee 4
            br_if 1 (;@3;)
            br 3 (;@1;)
          end
          local.get 6
          br_if 2 (;@1;)
          block  ;; label = @4
            loop  ;; label = @5
              local.get 1
              i32.load offset=4
              local.tee 2
              i32.eqz
              br_if 1 (;@4;)
              i32.const 0
              local.get 2
              local.get 2
              i32.load offset=12
              i32.const 0
              i32.lt_s
              local.tee 2
              select
              local.set 3
              local.get 1
              i32.load offset=16
              local.tee 4
              i32.eqz
              if  ;; label = @6
                local.get 3
                local.set 1
                local.get 2
                br_if 5 (;@1;)
                br 1 (;@5;)
              end
            end
            local.get 1
            local.set 2
            br 2 (;@2;)
          end
          i32.const 0
          local.set 5
          local.get 1
          local.tee 2
          i32.load offset=16
          local.tee 4
          i32.eqz
          br_if 2 (;@1;)
        end
        local.get 5
        local.set 3
        br 0 (;@2;)
      end
      unreachable
    end
    local.get 0
    call $fn_520)
  ;; Function 1828
  (func $fn_1828 (type 0) (param i32)
    (local i32 i32)
    local.get 0
    i32.load offset=16
    local.tee 1
    local.get 0
    i32.const 20
    i32.add
    local.tee 2
    i32.ne
    if  ;; label = @1
      local.get 1
      call $free_if_nonzero_208
    end
    local.get 0
    i64.const 0
    i64.store offset=20 align=4
    local.get 0
    local.get 2
    i32.store offset=16
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=72
          i32.const 1
          i32.sub
          br_table 0 (;@3;) 1 (;@2;) 2 (;@1;)
        end
        local.get 0
        i32.load offset=60
        local.set 1
        local.get 0
        i32.const 0
        i32.store offset=60
        block  ;; label = @3
          local.get 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 1
          local.get 1
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        local.get 0
        i32.const 12816
        i32.store16 offset=68
        local.get 0
        i32.const 0
        i32.store offset=64
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=60
      local.set 1
      local.get 0
      i32.const 0
      i32.store offset=60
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
      call $fn_1829
      block  ;; label = @2
        local.get 1
        i32.load offset=16
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 2
        call $fn_241
      end
      local.get 1
      call $free
    end
    local.get 0
    i32.const 0
    i32.store offset=72)
  ;; Function 1829
  (func $fn_1829 (type 0) (param i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    local.get 0
    i32.load offset=4
    call $free_if_nonzero_208
    local.get 0
    i32.const 0
    i32.store offset=12
    local.get 0
    i64.const 0
    i64.store offset=4 align=4
    block  ;; label = @1
      local.get 0
      i32.load offset=16
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 0
        i32.load offset=20
        local.tee 1
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.const 0
          i32.store offset=16
          br 1 (;@2;)
        end
        local.get 0
        i32.const 0
        i32.store offset=16
        local.get 5
        local.get 1
        i32.store offset=12
        local.get 5
        local.get 2
        i32.store offset=8
        global.get 0
        i32.const 16
        i32.sub
        local.tee 3
        global.set 0
        block  ;; label = @3
          i32.const 1870684
          i32.atomic.load8_u
          i32.const 1
          i32.and
          br_if 0 (;@3;)
          i32.const 1870684
          call $fn_215
          i32.eqz
          br_if 0 (;@3;)
          i32.const 28
          call $allocate_or_abort_207
          local.tee 1
          i32.const 0
          i32.store offset=12
          local.get 1
          i64.const 0
          i64.store offset=4 align=4
          local.get 1
          i32.const 4
          i32.store
          local.get 1
          i32.const 0
          i32.store offset=24
          local.get 1
          i32.const 0
          i32.store8 offset=20
          local.get 1
          i32.const 1
          i32.store offset=16
          i32.const 1870680
          local.get 1
          i32.store
          i32.const 1870684
          i32.const 257
          i32.store16 align=1
        end
        i32.const 1870680
        i32.load
        local.tee 1
        i32.const 16
        i32.add
        local.set 10
        local.get 1
        i32.const 1
        i32.atomic.rmw.sub offset=16
        i32.const 0
        i32.le_s
        if  ;; label = @3
          local.get 10
          call $fn_253
        end
        block  ;; label = @3
          local.get 1
          i32.load offset=12
          local.tee 6
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          local.get 5
          i32.load offset=12
          local.set 9
          local.get 1
          i32.load offset=4
          local.set 2
          loop  ;; label = @4
            local.get 9
            local.get 2
            local.get 7
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.tee 1
            i32.load offset=24
            i32.ne
            if  ;; label = @5
              local.get 6
              local.get 7
              i32.const 1
              i32.add
              local.tee 7
              i32.ne
              br_if 1 (;@4;)
              br 2 (;@3;)
            end
          end
          local.get 5
          i32.load offset=8
          local.set 2
          local.get 5
          i32.const 0
          i32.store offset=8
          local.get 3
          local.get 9
          i32.store offset=12
          local.get 3
          local.get 2
          i32.store offset=8
          local.get 1
          i32.const 12
          i32.add
          local.set 9
          local.get 1
          i32.const 1
          i32.atomic.rmw.sub offset=12
          i32.const 0
          i32.le_s
          if  ;; label = @4
            local.get 9
            call $fn_253
          end
          global.get 0
          i32.const 32
          i32.sub
          local.tee 8
          global.set 0
          block  ;; label = @4
            local.get 1
            i32.load offset=4
            local.tee 4
            local.get 1
            i32.load offset=8
            i32.const 1
            i32.shr_u
            i32.lt_s
            if  ;; label = @5
              local.get 3
              i32.load offset=8
              local.set 6
              local.get 1
              i32.load
              local.get 3
              i32.const 0
              i32.store offset=8
              local.get 4
              i32.const 3
              i32.shl
              i32.add
              local.tee 2
              local.get 6
              i32.store
              local.get 2
              local.get 3
              i32.load offset=12
              i32.store offset=4
              br 1 (;@4;)
            end
            local.get 4
            i32.const 536870911
            i32.ge_u
            if  ;; label = @5
              call $fn_230
              local.get 1
              i32.load offset=4
              local.set 4
            end
            local.get 8
            i64.const 536870911
            i64.store offset=24
            local.get 8
            i32.const 8
            i32.store offset=16
            local.get 8
            i32.const 8
            i32.add
            local.get 8
            i32.const 16
            i32.add
            local.get 4
            i32.const 1
            i32.add
            f64.const 0x1.8p+0 (;=1.5;)
            call $fn_220
            local.get 3
            i32.load offset=8
            local.set 7
            local.get 1
            i32.load offset=4
            local.set 6
            local.get 8
            i32.load offset=8
            i32.const 0
            local.set 4
            local.get 3
            i32.const 0
            i32.store offset=8
            local.get 6
            i32.const 3
            i32.shl
            i32.add
            local.tee 2
            local.get 7
            i32.store
            local.get 2
            local.get 3
            i32.load offset=12
            i32.store offset=4
            local.get 8
            i64.load offset=8
            local.tee 12
            i32.wrap_i64
            local.set 7
            local.get 1
            i32.load offset=4
            i32.const 0
            i32.gt_s
            if  ;; label = @5
              loop  ;; label = @6
                local.get 4
                i32.const 3
                i32.shl
                local.tee 2
                local.get 1
                i32.load
                i32.add
                local.tee 11
                i32.load
                local.set 6
                local.get 11
                i32.const 0
                i32.store
                local.get 2
                local.get 7
                i32.add
                local.tee 2
                local.get 6
                i32.store
                local.get 2
                local.get 11
                i32.load offset=4
                i32.store offset=4
                block  ;; label = @7
                  local.get 11
                  i32.load
                  local.tee 2
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 2
                  i32.const -1
                  i32.atomic.rmw.add offset=4
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 2
                  call $fn_241
                end
                local.get 4
                i32.const 1
                i32.add
                local.tee 4
                local.get 1
                i32.load offset=4
                i32.lt_s
                br_if 0 (;@6;)
              end
            end
            local.get 1
            i32.load8_u offset=8
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 1
              i32.load
              call $free_if_nonzero_208
            end
            local.get 1
            local.get 7
            i32.store
            local.get 1
            local.get 12
            i64.const 34
            i64.shr_u
            i32.wrap_i64
            i32.const 1
            i32.or
            i32.store offset=8
          end
          local.get 1
          local.get 1
          i32.load offset=4
          i32.const 1
          i32.add
          i32.store offset=4
          local.get 8
          i32.const 32
          i32.add
          global.set 0
          local.get 1
          i32.const 1
          i32.atomic.rmw.add offset=12
          i32.const 0
          i32.lt_s
          if  ;; label = @4
            local.get 9
            i32.const 1
            call $fn_255
          end
          local.get 3
          i32.load offset=8
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 1
          call $fn_241
        end
        local.get 10
        i32.const 1
        i32.atomic.rmw.add
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 10
          i32.const 1
          call $fn_255
        end
        local.get 3
        i32.const 16
        i32.add
        global.set 0
        block  ;; label = @3
          local.get 5
          i32.load offset=8
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 1
          call $fn_241
        end
        local.get 0
        i32.load offset=16
        local.set 2
        local.get 0
        i64.const 0
        i64.store offset=16 align=4
        local.get 2
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 2
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 2
      call $fn_241
    end
    local.get 5
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 1830
  ;; Public source: GrGpuResource::registerWithCache(skgpu::Budgeted) | src/gpu/ganesh/GrGpuResource.cpp | match: exact
  (func $fn_1830 (type 2) (param i32 i32)
    local.get 0
    local.get 1
    i32.const 1
    i32.xor
    i32.store8 offset=120
    local.get 0
    local.get 0
    i32.const 32
    i32.add
    local.get 0
    i32.load
    i32.load offset=32
    call_indirect (type 2)
    local.get 0
    i32.load offset=112
    i32.load offset=16
    i32.load offset=64
    local.get 0
    call $fn_6114)
  ;; Function 1831
  (func $fn_1831 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.load
      local.tee 4
      local.get 4
      i32.load
      i32.load offset=32
      call_indirect (type 1)
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 1
        i32.load
        local.tee 4
        local.get 4
        i32.load
        i32.load offset=32
        call_indirect (type 1)
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=4
        local.get 2
        call $fn_6118
        local.tee 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        local.get 4
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        i32.const 4
        i32.add
        i32.const 1
        i32.atomic.rmw.add
        drop
        local.get 4
        local.set 3
        br 1 (;@1;)
      end
      local.get 1
      i32.load
      local.tee 4
      local.get 4
      i32.load
      i32.load offset=12
      call_indirect (type 1)
      local.tee 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      i32.load offset=64
      local.tee 9
      i32.load offset=64
      local.tee 6
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 2
      i32.load
      local.tee 7
      i32.const 8
      i32.add
      local.set 10
      i32.const 1
      local.get 7
      i32.load
      local.tee 2
      local.get 2
      i32.const 1
      i32.le_u
      select
      local.tee 11
      local.get 6
      i32.const 1
      i32.sub
      i32.and
      local.set 4
      local.get 9
      i32.load offset=68
      local.set 12
      i32.const 0
      local.set 2
      loop  ;; label = @2
        local.get 12
        local.get 4
        i32.const 3
        i32.shl
        i32.add
        local.tee 3
        i32.load
        local.tee 8
        i32.eqz
        if  ;; label = @3
          i32.const 0
          local.set 3
          br 2 (;@1;)
        end
        block  ;; label = @3
          block  ;; label = @4
            local.get 8
            local.get 11
            i32.ne
            br_if 0 (;@4;)
            local.get 7
            i64.load align=1
            local.get 3
            i32.load offset=4
            local.tee 3
            i32.load offset=68
            local.tee 8
            i64.load align=1
            i64.ne
            br_if 0 (;@4;)
            local.get 10
            local.get 8
            i32.const 8
            i32.add
            local.get 7
            i32.load16_u offset=6
            i32.const 2
            i32.shl
            call $fn_219
            i32.eqz
            br_if 1 (;@3;)
          end
          i32.const 0
          local.set 3
          local.get 4
          local.get 6
          i32.const 0
          local.get 4
          i32.const 0
          i32.le_s
          select
          i32.add
          i32.const 1
          i32.sub
          local.set 4
          local.get 2
          i32.const 1
          i32.add
          local.tee 2
          local.get 6
          i32.ne
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
      end
      local.get 9
      local.get 3
      call $fn_2734
      local.get 5
      local.get 3
      local.get 3
      i32.load
      i32.load offset=48
      call_indirect (type 1)
      i32.store offset=8
      global.get 0
      i32.const 16
      i32.sub
      local.tee 2
      global.set 0
      block  ;; label = @2
        block  ;; label = @3
          local.get 5
          i32.load offset=8
          local.tee 3
          local.get 3
          i32.load
          i32.const 12
          i32.sub
          i32.load
          i32.add
          local.tee 3
          local.get 3
          i32.load
          i32.load offset=56
          call_indirect (type 1)
          if  ;; label = @4
            i32.const 296
            call $allocate_or_abort_207
            local.set 4
            local.get 5
            i32.load offset=8
            local.set 3
            local.get 5
            i32.const 0
            i32.store offset=8
            local.get 2
            local.get 3
            if (result i32)  ;; label = @5
              local.get 3
              local.get 3
              i32.load
              i32.const 12
              i32.sub
              i32.load
              i32.add
            else
              i32.const 0
            end
            i32.store offset=12
            local.get 5
            local.get 4
            local.get 2
            i32.const 12
            i32.add
            i32.const 1
            local.get 1
            i32.load
            local.tee 1
            local.get 1
            i32.load
            i32.load offset=12
            call_indirect (type 1)
            i32.eqz
            call $fn_6122
            i32.const 32
            i32.add
            i32.store offset=12
            local.get 2
            i32.load offset=12
            local.tee 1
            i32.eqz
            br_if 2 (;@2;)
            local.get 1
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.eq
            br_if 1 (;@3;)
            br 2 (;@2;)
          end
          i32.const 264
          call $allocate_or_abort_207
          local.set 4
          local.get 5
          i32.load offset=8
          local.set 3
          local.get 5
          i32.const 0
          i32.store offset=8
          local.get 2
          local.get 3
          if (result i32)  ;; label = @4
            local.get 3
            local.get 3
            i32.load
            i32.const 12
            i32.sub
            i32.load
            i32.add
          else
            i32.const 0
          end
          i32.store offset=8
          local.get 5
          local.get 4
          local.get 2
          i32.const 8
          i32.add
          i32.const 1
          local.get 1
          i32.load
          local.tee 1
          local.get 1
          i32.load
          i32.load offset=12
          call_indirect (type 1)
          i32.eqz
          call $fn_6126
          i32.store offset=12
          local.get 2
          i32.load offset=8
          local.tee 1
          i32.eqz
          br_if 1 (;@2;)
          local.get 1
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 1 (;@2;)
        end
        local.get 1
        call $fn_241
      end
      local.get 2
      i32.const 16
      i32.add
      global.set 0
      local.get 5
      i32.load offset=12
      local.set 3
      local.get 5
      i32.const 0
      i32.store offset=12
      local.get 5
      i32.load offset=8
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      local.tee 1
      i32.const 4
      i32.add
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      call $fn_241
    end
    local.get 0
    local.get 3
    i32.store
    local.get 5
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 1832
  (func $fn_1832 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i64 i64)
    global.get 0
    i32.const 208
    i32.sub
    local.tee 6
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.load offset=12
      i32.const 1
      i32.sub
      i32.const 1
      i32.le_u
      if  ;; label = @2
        local.get 1
        i32.load offset=8
        local.set 7
        local.get 0
        i32.load
        local.get 6
        i32.const 180
        i32.add
        local.set 9
        local.get 1
        i32.load
        local.tee 0
        if  ;; label = @3
          local.get 0
          i32.const 1
          i32.atomic.rmw.add
          drop
        end
        local.get 9
        local.get 0
        i32.store
        local.get 6
        local.get 1
        i64.load offset=16 align=4
        i64.store offset=168
        local.get 6
        i32.const 56
        i32.add
        local.tee 0
        i64.const 1056964608
        i64.store offset=8 align=4
        local.get 0
        i64.const 0
        i64.store align=4
        local.get 6
        local.get 2
        i64.load align=4
        local.tee 10
        i64.store offset=160
        local.get 6
        local.get 6
        i64.load offset=168
        i64.store offset=8
        local.get 6
        local.get 10
        i64.store
        local.get 7
        local.get 9
        local.get 3
        local.get 6
        i32.const 8
        i32.add
        local.get 0
        local.get 6
        i32.const 1
        i32.const 0
        local.get 4
        local.get 5
        i32.const 1
        call $fn_1417
        local.set 2
        local.get 6
        i32.load offset=180
        local.tee 0
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.const -1
        i32.atomic.rmw.add
        i32.const 1
        i32.ne
        br_if 1 (;@1;)
        local.get 0
        call $free
        br 1 (;@1;)
      end
      local.get 6
      i32.const 56
      i32.add
      local.tee 7
      local.get 0
      i32.load
      i32.load offset=8
      i32.load offset=120
      local.get 1
      i32.load offset=8
      i32.const 1
      call $fn_553
      local.get 0
      i32.load
      i32.load offset=32
      local.set 8
      local.get 6
      local.get 1
      i64.load offset=16 align=4
      local.tee 10
      i64.store offset=40
      local.get 6
      local.get 2
      i64.load align=4
      local.tee 11
      i64.store offset=32
      local.get 6
      local.get 10
      i64.store offset=24
      local.get 6
      local.get 11
      i64.store offset=16
      i32.const 0
      local.set 2
      local.get 6
      i32.const 52
      i32.add
      local.get 8
      local.get 7
      local.get 6
      i32.const 24
      i32.add
      i32.const 1
      i32.const 1
      i32.const 0
      local.get 3
      i32.const 1
      local.get 4
      local.get 6
      i32.const 16
      i32.add
      i32.const 1
      call $fn_1261
      block  ;; label = @2
        local.get 6
        i32.load offset=52
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load
        i32.load offset=8
        i32.load offset=120
        local.set 2
        local.get 1
        i32.load offset=8
        local.set 3
        local.get 7
        i32.load8_u offset=96
        i32.const 1
        i32.eq
        if (result i32)  ;; label = @3
          local.get 7
          local.get 7
          i32.load
          i32.load offset=8
          call_indirect (type 1)
        else
          i32.const 0
        end
        if (result i32)  ;; label = @3
          i32.const 12816
        else
          local.get 2
          local.get 7
          local.get 3
          local.get 2
          i32.load
          i32.load offset=120
          call_indirect (type 5)
        end
        local.set 4
        local.get 0
        i32.load
        i32.load offset=8
        i32.load offset=120
        local.tee 2
        local.get 7
        local.get 1
        i32.load offset=8
        local.get 2
        i32.load
        i32.load offset=56
        call_indirect (type 5)
        local.set 7
        block (result i32)  ;; label = @3
          local.get 6
          i32.load offset=52
          local.tee 2
          i32.eqz
          if  ;; label = @4
            i32.const 0
            local.set 2
            i32.const 0
            br 1 (;@3;)
          end
          local.get 2
          local.get 2
          i32.load
          i32.const 12
          i32.sub
          i32.load
          i32.add
          i32.const 4
          i32.add
          i32.const 1
          i32.atomic.rmw.add
          drop
          local.get 2
          i32.load
          i32.const 12
          i32.sub
          i32.load
          local.set 8
          local.get 6
          i32.load offset=52
          local.set 3
          local.get 6
          i32.const 0
          i32.store offset=52
          local.get 2
          local.get 8
          i32.add
          local.set 2
          i32.const 0
          local.get 3
          i32.eqz
          br_if 0 (;@3;)
          drop
          local.get 3
          local.get 3
          i32.load
          i32.const 12
          i32.sub
          i32.load
          i32.add
        end
        local.set 3
        local.get 0
        i32.load
        local.set 0
        i32.const 52
        call $allocate_or_abort_207
        local.get 6
        local.get 4
        i32.store16 offset=204
        local.get 6
        local.get 5
        i32.store offset=200
        local.get 6
        local.get 2
        i32.store offset=196
        local.get 6
        local.get 7
        i32.store16 offset=192
        local.get 6
        local.get 5
        i32.store offset=188
        local.get 6
        local.get 3
        i32.store offset=184
        local.get 0
        local.get 6
        i32.const 196
        i32.add
        local.get 6
        i32.const 184
        i32.add
        local.get 1
        call $fn_2781
        local.set 2
        block  ;; label = @3
          local.get 6
          i32.load offset=184
          local.tee 0
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 0
          local.get 0
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        block  ;; label = @3
          local.get 6
          i32.load offset=196
          local.tee 0
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 0
          local.get 0
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        local.get 2
        call $fn_3788
        local.get 6
        i32.load offset=52
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        local.get 0
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        local.tee 0
        i32.const 4
        i32.add
        i32.const -1
        i32.atomic.rmw.add
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        local.get 0
        i32.load
        i32.load offset=4
        call_indirect (type 0)
      end
      local.get 6
      i32.const 56
      i32.add
      local.tee 0
      i32.load8_u offset=80
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 0
        local.get 0
        i32.load
        i32.load
        call_indirect (type 1)
        drop
      end
      local.get 0
      i32.const 0
      i32.store8 offset=80
    end
    local.get 6
    i32.const 208
    i32.add
    global.set 0
    local.get 2)
  ;; Function 1833
  ;; Public source: GrDirectContextPriv::CallFlushInfoFailureProcs(GrFlushInfo const&) | src/gpu/ganesh/GrDirectContextPriv.cpp | match: exact
  (func $fn_1833 (type 0) (param i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    i32.load offset=24
    local.tee 1
    if  ;; label = @1
      local.get 0
      i32.load offset=28
      i32.const 0
      local.get 1
      call_indirect (type 2)
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=16
      local.tee 1
      if  ;; label = @2
        local.get 0
        i32.load offset=20
        local.get 2
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store align=8
        local.get 2
        local.get 1
        call_indirect (type 2)
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=12
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=20
      local.get 1
      call_indirect (type 0)
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 1834
  ;; Public source: (anonymous namespace)::PathGeoBuilder::createMeshAndPutBackReserve() | src/gpu/ganesh/ops/DefaultPathRenderer.cpp | match: close
  (func $fn_1834 (type 0) (param i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load8_u offset=64
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=48
        local.tee 1
        local.get 0
        i32.load offset=44
        local.tee 2
        i32.sub
        i32.const 1
        i32.shr_s
        local.set 6
        local.get 0
        i32.load offset=28
        local.tee 3
        local.get 0
        i32.load offset=24
        local.tee 4
        i32.sub
        i32.const 3
        i32.shr_s
        local.set 5
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 0
                i32.load8_u
                br_table 0 (;@6;) 1 (;@5;) 1 (;@5;) 0 (;@6;) 1 (;@5;)
              end
              local.get 1
              local.get 2
              i32.ne
              br_if 1 (;@4;)
              i32.const 0
              local.set 1
              br 2 (;@3;)
            end
            local.get 3
            local.get 4
            i32.ne
            br_if 0 (;@4;)
            i32.const 0
            local.set 1
            br 1 (;@3;)
          end
          local.get 0
          i32.load offset=4
          local.tee 1
          local.get 1
          i32.load
          i32.load offset=116
          call_indirect (type 1)
          local.tee 2
          i32.const 45
          i32.const 4
          call $fn_261
          local.set 1
          local.get 2
          i32.load offset=4
          local.set 3
          local.get 2
          local.get 1
          i32.const 40
          i32.add
          i32.store offset=4
          local.get 2
          i32.const 7383
          local.get 1
          local.get 3
          i32.sub
          call $fn_262
          local.get 1
          i64.const 0
          i64.store offset=32 align=4
          local.get 1
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=16 align=4
          local.get 1
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store align=4
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 0
                i32.load8_u
                br_table 1 (;@5;) 0 (;@6;) 0 (;@6;) 1 (;@5;) 0 (;@6;)
              end
              local.get 0
              i32.load offset=12
              local.set 4
              local.get 0
              i32.const 0
              i32.store offset=12
              local.get 0
              i32.load offset=16
              local.set 3
              local.get 1
              i32.load
              local.set 2
              local.get 1
              i32.const 0
              i32.store
              local.get 2
              if  ;; label = @6
                local.get 2
                local.get 2
                i32.load
                i32.load offset=12
                call_indirect (type 0)
              end
              local.get 1
              i32.load offset=28
              local.set 2
              local.get 1
              local.get 4
              i32.store offset=28
              local.get 2
              if  ;; label = @6
                local.get 2
                local.get 2
                i32.load
                i32.load offset=12
                call_indirect (type 0)
              end
              local.get 1
              local.get 5
              i32.store offset=32
              br 1 (;@4;)
            end
            local.get 0
            i32.load offset=32
            local.set 4
            local.get 0
            i32.const 0
            i32.store offset=32
            local.get 0
            i32.load offset=12
            local.set 7
            local.get 0
            i32.const 0
            i32.store offset=12
            local.get 0
            i32.load offset=36
            local.set 8
            local.get 0
            i32.load offset=16
            local.set 3
            local.get 1
            i32.load
            local.set 2
            local.get 1
            local.get 4
            i32.store
            local.get 2
            if  ;; label = @5
              local.get 2
              local.get 2
              i32.load
              i32.load offset=12
              call_indirect (type 0)
            end
            local.get 1
            i32.const 0
            i32.store8 offset=24
            local.get 1
            local.get 5
            i32.const 1
            i32.sub
            i32.store16 offset=22
            local.get 1
            i32.const 0
            i32.store16 offset=20
            local.get 1
            local.get 8
            i32.store offset=16
            local.get 1
            i32.const 0
            i32.store offset=8
            local.get 1
            local.get 6
            i32.store offset=4
            local.get 1
            i32.load offset=28
            local.set 2
            local.get 1
            local.get 7
            i32.store offset=28
            local.get 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            local.get 2
            i32.load
            i32.load offset=12
            call_indirect (type 0)
          end
          local.get 1
          local.get 3
          i32.store offset=36
        end
        local.get 0
        i32.load offset=4
        local.tee 2
        local.get 0
        i32.load offset=40
        local.get 6
        i32.sub
        local.get 2
        i32.load
        i32.load offset=36
        call_indirect (type 2)
        local.get 0
        i32.load offset=4
        local.tee 2
        local.get 0
        i32.load offset=20
        local.get 5
        i32.sub
        local.get 0
        i32.load offset=8
        local.get 2
        i32.load
        i32.load offset=40
        call_indirect (type 4)
        local.get 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=68
        local.tee 0
        call $fn_238
        local.get 0
        i32.load offset=12
        local.tee 5
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=4
        local.get 5
        i32.const 2
        i32.shl
        i32.add
        i32.const 4
        i32.sub
        local.get 1
        i32.store
      end
      return
    end
    unreachable)
  ;; Function 1835
  (func $fn_1835 (type 2) (param i32 i32)
    (local i32)
    local.get 1
    i32.load offset=296
    local.tee 1
    i32.load offset=8
    local.tee 2
    if  ;; label = @1
      local.get 2
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 0
    local.get 2
    i32.store
    local.get 0
    local.get 1
    i32.load offset=12
    i32.store offset=4
    local.get 0
    local.get 1
    i32.load16_u offset=16
    i32.store16 offset=8)
  ;; Function 1836
  ;; Public source: SkUTF::UTF8ToUTF16(unsigned short*, int, char const*, unsigned long) | src/core/SkUTF.cpp | match: exact
  (func $fn_1836 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.const 0
      local.get 0
      select
      i32.const 1
      i32.shl
      i32.add
      local.set 6
      local.get 2
      local.get 3
      i32.add
      local.set 7
      loop  ;; label = @2
        local.get 5
        local.set 8
        i32.const -1
        local.set 5
        local.get 2
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        local.set 4
        local.get 2
        i32.load8_s
        local.tee 1
        i32.const 255
        i32.and
        local.set 0
        block (result i32)  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 1
              i32.const 0
              i32.ge_s
              if  ;; label = @6
                local.get 2
                i32.const 1
                i32.add
                local.set 2
                br 1 (;@5;)
              end
              local.get 1
              i32.const -64
              i32.lt_u
              br_if 4 (;@1;)
              local.get 1
              i32.const -12
              i32.gt_u
              br_if 4 (;@1;)
              local.get 0
              i32.const 254
              i32.and
              i32.const 192
              i32.eq
              br_if 4 (;@1;)
              local.get 0
              i32.const 25
              i32.shl
              local.set 1
              i32.const -64
              local.set 3
              loop  ;; label = @6
                local.get 2
                local.tee 9
                i32.const 1
                i32.add
                local.tee 2
                local.get 7
                i32.ge_u
                br_if 5 (;@1;)
                local.get 2
                i32.load8_s
                local.tee 10
                i32.const -65
                i32.gt_s
                br_if 5 (;@1;)
                local.get 10
                i32.const 63
                i32.and
                local.get 0
                i32.const 6
                i32.shl
                i32.or
                local.set 0
                local.get 3
                i32.const 5
                i32.shl
                local.set 3
                local.get 1
                i32.const 1
                i32.shl
                local.tee 1
                i32.const 0
                i32.lt_s
                br_if 0 (;@6;)
              end
              local.get 0
              local.get 3
              i32.const -1
              i32.xor
              i32.and
              local.tee 1
              i32.const 0
              i32.lt_s
              br_if 4 (;@1;)
              local.get 1
              i32.const 1114111
              i32.gt_u
              br_if 4 (;@1;)
              local.get 9
              i32.const 2
              i32.add
              local.set 2
              local.get 1
              i32.const 65536
              i32.ge_u
              br_if 1 (;@4;)
              local.get 1
              local.set 0
            end
            i32.const 1
            local.set 3
            i32.const 0
            br 1 (;@3;)
          end
          local.get 0
          i32.const 1023
          i32.and
          i32.const -9216
          i32.or
          local.set 11
          local.get 1
          i32.const 10
          i32.shr_u
          i32.const 10304
          i32.sub
          local.set 0
          i32.const 2
          local.set 3
          i32.const 1
        end
        local.set 1
        block  ;; label = @3
          local.get 4
          i32.eqz
          if  ;; label = @4
            i32.const 0
            local.set 0
            br 1 (;@3;)
          end
          local.get 4
          local.get 6
          i32.ge_u
          if  ;; label = @4
            local.get 4
            local.set 0
            br 1 (;@3;)
          end
          local.get 4
          local.get 0
          i32.store16
          local.get 1
          i32.const 1
          i32.xor
          local.get 4
          i32.const 2
          i32.add
          local.tee 0
          local.get 6
          i32.ge_u
          i32.or
          br_if 0 (;@3;)
          local.get 4
          local.get 11
          i32.store16 offset=2
          local.get 4
          i32.const 4
          i32.add
          local.set 0
        end
        local.get 3
        local.get 8
        i32.add
        local.set 5
        local.get 2
        local.get 7
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 5)
  ;; Function 1837
  ;; Public source: GrIsStrokeHairlineOrEquivalent(GrStyle const&, SkMatrix const&, float*) | src/gpu/ganesh/GrUtil.cpp | match: exact
  (func $fn_1837 (type 5) (param i32 i32 i32) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=16
      br_if 0 (;@1;)
      local.get 0
      call $fn_263
      i32.eqz
      if  ;; label = @2
        i32.const 1
        local.set 3
        local.get 2
        i32.eqz
        br_if 1 (;@1;)
        local.get 2
        i32.const 1065353216
        i32.store
        i32.const 1
        return
      end
      local.get 0
      call $fn_263
      i32.const 2
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=4
      local.get 1
      local.get 2
      call $fn_2634
      local.set 3
    end
    local.get 3)
  ;; Function 1838
  ;; Public source: skgpu::ganesh::ClipStack::clip(skgpu::ganesh::ClipStack::RawElement&&) | src/gpu/ganesh/ClipStack.cpp | match: likely
  (func $fn_1838 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 v128 v128 i64 i64)
    block  ;; label = @1
      local.get 0
      i32.load offset=232
      local.tee 2
      local.get 2
      i32.load offset=16
      i32.add
      i32.load8_u offset=56
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 508
      i32.add
      local.set 5
      local.get 0
      i32.load8_u offset=528
      local.set 6
      global.get 0
      i32.const 112
      i32.sub
      local.tee 2
      global.set 0
      block  ;; label = @2
        local.get 1
        i32.load8_u offset=4
        local.tee 3
        i32.const 1
        i32.shr_u
        local.get 1
        i32.load8_u offset=55
        local.get 1
        i32.load8_u offset=52
        local.tee 4
        i32.const 4
        i32.eq
        select
        i32.const 1
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        local.get 1
        i32.load offset=96
        i32.const 1
        i32.ne
        i32.store offset=96
        local.get 4
        i32.const 4
        i32.eq
        if  ;; label = @3
          local.get 3
          i32.const 2
          i32.and
          i32.eqz
          br_if 1 (;@2;)
          local.get 1
          local.get 3
          i32.const 253
          i32.and
          i32.store8 offset=4
          br 1 (;@2;)
        end
        local.get 1
        i32.const 0
        i32.store8 offset=55
      end
      local.get 1
      i32.const 7
      call $fn_5259
      drop
      block  ;; label = @2
        local.get 1
        i32.load8_u offset=52
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.const 32
        i32.add
        local.tee 4
        local.get 1
        call $fn_718
        local.get 2
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=96 align=8
        local.get 1
        i32.const 56
        i32.add
        local.tee 3
        local.get 2
        i32.const 96
        i32.add
        local.tee 7
        local.get 4
        call $fn_259
        drop
        local.get 2
        local.get 5
        v128.load align=4
        f32x4.convert_i32x4_s
        v128.store offset=32
        block  ;; label = @3
          block  ;; label = @4
            local.get 7
            local.get 4
            call $fn_329
            i32.eqz
            if  ;; label = @5
              local.get 1
              i32.load8_u offset=52
              i32.const 4
              i32.eq
              br_if 1 (;@4;)
              br 2 (;@3;)
            end
            block  ;; label = @5
              local.get 6
              i32.eqz
              br_if 0 (;@5;)
              local.get 1
              i32.load8_u offset=52
              i32.const 2
              i32.eq
              if  ;; label = @6
                local.get 1
                i32.load offset=92
                local.tee 4
                i32.const 128
                i32.and
                if  ;; label = @7
                  local.get 1
                  local.get 3
                  call $fn_252
                  local.tee 4
                  i32.store offset=92
                end
                local.get 4
                i32.const 16
                i32.and
                br_if 1 (;@5;)
              end
              local.get 1
              i32.const 1
              i32.store8 offset=100
            end
            local.get 2
            i32.const 32
            i32.add
            local.get 2
            i32.const 96
            i32.add
            local.get 1
            i32.load8_u offset=100
            i32.const 0
            call $fn_1265
            local.get 1
            local.get 2
            v128.load offset=32 align=4
            v128.store offset=160 align=4
            local.get 1
            i32.load offset=92
            local.tee 4
            i32.const 128
            i32.and
            if  ;; label = @5
              local.get 1
              local.get 3
              call $fn_252
              local.tee 4
              i32.store offset=92
            end
            block  ;; label = @5
              local.get 4
              i32.const 16
              i32.and
              i32.eqz
              br_if 0 (;@5;)
              block  ;; label = @6
                block  ;; label = @7
                  local.get 1
                  i32.load8_u offset=52
                  i32.const 2
                  i32.sub
                  br_table 0 (;@7;) 1 (;@6;) 2 (;@5;)
                end
                local.get 1
                local.get 2
                v128.load offset=96 align=8
                v128.store align=4
                local.get 3
                i64.const 69784829952
                i64.store offset=32 align=4
                local.get 3
                v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                v128.store offset=16 align=4
                local.get 3
                v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                v128.store align=4
                local.get 1
                i64.const 69784829952
                i64.store offset=136 align=4
                local.get 1
                v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                v128.store offset=120 align=4
                local.get 1
                v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                v128.store offset=104 align=4
                block  ;; label = @7
                  local.get 1
                  i32.load8_u offset=100
                  local.tee 3
                  br_if 0 (;@7;)
                  local.get 2
                  f32.load offset=104
                  local.get 2
                  f32.load offset=96
                  f32.sub
                  f32.const 0x1p+0 (;=1;)
                  f32.ge
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 2
                  f32.load offset=108
                  local.get 2
                  f32.load offset=100
                  f32.sub
                  f32.const 0x1p+0 (;=1;)
                  f32.ge
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 2
                  v128.const i32x4 0x4effffff 0x4effffff 0x4effffff 0x4effffff
                  local.get 2
                  i32.const 96
                  i32.add
                  local.tee 3
                  v128.load64_zero align=4
                  f64x2.promote_low_f32x4
                  v128.const i32x4 0x00000000 0x3fe00000 0x00000000 0x3fe00000
                  f64x2.add
                  f64x2.floor
                  local.tee 22
                  f64x2.extract_lane 0
                  f32.demote_f64
                  f32x4.splat
                  local.get 22
                  f64x2.extract_lane 1
                  f32.demote_f64
                  f32x4.replace_lane 1
                  local.get 3
                  i32.const 8
                  i32.add
                  v128.load64_zero align=4
                  f64x2.promote_low_f32x4
                  v128.const i32x4 0x00000000 0x3fe00000 0x00000000 0x3fe00000
                  f64x2.add
                  f64x2.floor
                  local.tee 22
                  f64x2.extract_lane 0
                  f32.demote_f64
                  f32x4.replace_lane 2
                  local.get 22
                  f64x2.extract_lane 1
                  f32.demote_f64
                  f32x4.replace_lane 3
                  f32x4.pmin
                  local.tee 22
                  f32x4.extract_lane 3
                  i32.trunc_sat_f32_s
                  i32.const -2147483520
                  local.get 22
                  v128.const i32x4 0xceffffff 0xceffffff 0xceffffff 0xceffffff
                  f32x4.gt
                  local.tee 23
                  i32x4.extract_lane 3
                  i32.const 1
                  i32.and
                  select
                  i32.store offset=44
                  local.get 2
                  local.get 22
                  f32x4.extract_lane 2
                  i32.trunc_sat_f32_s
                  i32.const -2147483520
                  local.get 23
                  i32x4.extract_lane 2
                  i32.const 1
                  i32.and
                  select
                  i32.store offset=40
                  local.get 2
                  local.get 22
                  f32x4.extract_lane 1
                  i32.trunc_sat_f32_s
                  i32.const -2147483520
                  local.get 23
                  i32x4.extract_lane 1
                  i32.const 1
                  i32.and
                  select
                  i32.store offset=36
                  local.get 2
                  local.get 22
                  f32x4.extract_lane 0
                  i32.trunc_sat_f32_s
                  i32.const -2147483520
                  local.get 23
                  i32x4.extract_lane 0
                  i32.const 1
                  i32.and
                  select
                  i32.store offset=32
                  local.get 1
                  local.get 2
                  v128.load offset=32 align=4
                  v128.store offset=160 align=4
                  local.get 1
                  local.get 1
                  v128.load offset=160 align=4
                  v128.store offset=144 align=4
                  br 2 (;@5;)
                end
                local.get 2
                i32.const 32
                i32.add
                local.get 2
                i32.const 96
                i32.add
                local.get 3
                i32.const 1
                call $fn_1265
                local.get 1
                local.get 2
                v128.load offset=32 align=4
                v128.store offset=144 align=4
                br 1 (;@5;)
              end
              local.get 2
              i32.const 32
              i32.add
              local.get 1
              local.get 3
              call $fn_1246
              local.get 2
              i32.load8_u offset=84
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 1
              local.get 2
              v128.load offset=32 align=4
              v128.store align=4
              local.get 1
              local.get 2
              i32.load offset=80
              i32.store offset=48
              local.get 1
              local.get 2
              i32.const -64
              i32.sub
              v128.load align=4
              v128.store offset=32 align=4
              local.get 1
              local.get 2
              v128.load offset=48 align=4
              v128.store offset=16 align=4
              local.get 3
              i64.const 69784829952
              i64.store offset=32 align=4
              local.get 3
              v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
              v128.store offset=16 align=4
              local.get 3
              v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
              v128.store align=4
              local.get 1
              i64.const 69784829952
              i64.store offset=136 align=4
              local.get 1
              v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
              v128.store offset=120 align=4
              local.get 1
              v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
              v128.store offset=104 align=4
              local.get 2
              i32.const 16
              i32.add
              local.set 3
              block  ;; label = @6
                local.get 1
                i32.load offset=48
                i32.const 1
                i32.le_u
                if  ;; label = @7
                  local.get 3
                  local.get 1
                  v128.load align=4
                  v128.store align=4
                  br 1 (;@6;)
                end
                local.get 1
                f32.load offset=8
                local.tee 12
                local.get 1
                f32.load
                local.tee 13
                f32.sub
                local.tee 14
                local.get 1
                f32.load offset=40
                local.tee 9
                local.get 1
                f32.load offset=16
                local.tee 10
                local.get 9
                local.get 10
                f32.gt
                select
                local.tee 18
                local.get 1
                f32.load offset=32
                local.tee 9
                local.get 1
                f32.load offset=24
                local.tee 10
                local.get 9
                local.get 10
                f32.gt
                select
                local.tee 19
                f32.add
                local.tee 17
                f32.const 0x1.2beed4p-2 (;=0.292903;)
                f32.mul
                f32.sub
                local.get 1
                f32.load offset=12
                local.tee 9
                local.get 1
                f32.load offset=4
                local.tee 10
                f32.sub
                local.tee 20
                local.get 1
                f32.load offset=28
                local.tee 11
                local.get 1
                f32.load offset=20
                local.tee 15
                local.get 11
                local.get 15
                f32.gt
                select
                local.tee 15
                local.get 1
                f32.load offset=36
                local.tee 11
                local.get 1
                f32.load offset=44
                local.tee 16
                local.get 11
                local.get 16
                f32.gt
                select
                local.tee 16
                f32.add
                local.tee 21
                f32.const 0x1.2beed4p-2 (;=0.292903;)
                f32.mul
                f32.sub
                f32.mul
                local.set 11
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 20
                      local.get 14
                      local.get 17
                      f32.sub
                      f32.mul
                      local.tee 17
                      local.get 14
                      local.get 20
                      local.get 21
                      f32.sub
                      f32.mul
                      local.tee 14
                      f32.gt
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 11
                      local.get 17
                      f32.lt
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 12
                      local.get 19
                      f32.sub
                      local.set 12
                      local.get 13
                      local.get 18
                      f32.add
                      local.set 13
                      br 1 (;@8;)
                    end
                    local.get 11
                    local.get 14
                    f32.lt
                    if  ;; label = @9
                      local.get 9
                      local.get 16
                      f32.sub
                      local.set 9
                      local.get 10
                      local.get 15
                      f32.add
                      local.set 10
                      br 1 (;@8;)
                    end
                    local.get 11
                    f32.const 0x0p+0 (;=0;)
                    f32.gt
                    i32.eqz
                    br_if 1 (;@7;)
                    local.get 9
                    local.get 16
                    f32.const 0x1.2beed4p-2 (;=0.292903;)
                    f32.mul
                    f32.sub
                    local.set 9
                    local.get 10
                    local.get 15
                    f32.const 0x1.2beed4p-2 (;=0.292903;)
                    f32.mul
                    f32.add
                    local.set 10
                    local.get 12
                    local.get 19
                    f32.const 0x1.2beed4p-2 (;=0.292903;)
                    f32.mul
                    f32.sub
                    local.set 12
                    local.get 13
                    local.get 18
                    f32.const 0x1.2beed4p-2 (;=0.292903;)
                    f32.mul
                    f32.add
                    local.set 13
                  end
                  local.get 3
                  local.get 9
                  f32.store offset=12
                  local.get 3
                  local.get 12
                  f32.store offset=8
                  local.get 3
                  local.get 10
                  f32.store offset=4
                  local.get 3
                  local.get 13
                  f32.store
                  br 1 (;@6;)
                end
                local.get 3
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store align=4
              end
              local.get 2
              local.get 3
              local.get 1
              i32.load8_u offset=100
              i32.const 1
              call $fn_1265
              local.get 1
              local.get 2
              v128.load align=4
              v128.store offset=144 align=4
              local.get 1
              i32.const 144
              i32.add
              local.tee 3
              local.get 3
              local.get 5
              call $fn_248
              br_if 0 (;@5;)
              local.get 3
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store align=4
            end
            block  ;; label = @5
              local.get 1
              i64.load32_s offset=168
              local.get 1
              i64.load32_s offset=160
              i64.sub
              local.tee 24
              i64.const 0
              i64.le_s
              br_if 0 (;@5;)
              local.get 1
              i64.load32_s offset=172
              local.get 1
              i64.load32_s offset=164
              i64.sub
              local.tee 25
              i64.const 0
              i64.le_s
              br_if 0 (;@5;)
              local.get 24
              local.get 25
              i64.or
              i64.const 2147483648
              i64.lt_u
              br_if 3 (;@2;)
            end
            local.get 1
            i32.load8_u offset=52
            i32.const 4
            i32.ne
            br_if 1 (;@3;)
          end
          local.get 1
          local.get 1
          i32.load8_u offset=4
          i32.const 1
          i32.shr_u
          i32.const 1
          i32.and
          i32.store8 offset=55
          local.get 1
          call $fn_217
          drop
        end
        local.get 1
        i32.const 65536
        i32.store offset=52
      end
      local.get 2
      i32.const 112
      i32.add
      global.set 0
      local.get 1
      i32.load8_u offset=52
      i32.eqz
      if  ;; label = @2
        local.get 1
        i32.load offset=96
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 0
      i32.const 232
      i32.add
      local.tee 4
      i32.load
      local.tee 2
      local.get 2
      i32.load offset=16
      i32.add
      local.tee 3
      i32.load offset=48
      local.tee 5
      if  ;; label = @2
        local.get 3
        local.get 5
        i32.const 1
        i32.sub
        i32.store offset=48
        local.get 0
        i32.load offset=44
        local.set 7
        local.get 0
        i32.load offset=436
        local.set 8
        local.get 2
        i32.load offset=12
        i32.const 3
        i32.add
        i32.const -4
        i32.and
        local.tee 5
        i32.const -64
        i32.sub
        local.tee 6
        local.get 2
        i32.load offset=8
        i32.gt_s
        if  ;; label = @3
          local.get 4
          i32.const 88
          i32.const 536870936
          call $fn_604
          local.get 4
          i32.load
          local.tee 2
          i32.load offset=12
          i32.const 3
          i32.add
          i32.const -4
          i32.and
          local.tee 5
          i32.const -64
          i32.sub
          local.set 6
        end
        local.get 2
        local.get 5
        i32.store offset=16
        local.get 2
        local.get 6
        i32.store offset=12
        local.get 0
        local.get 0
        i32.load offset=268
        i32.const 1
        i32.add
        i32.store offset=268
        local.get 2
        local.get 5
        i32.add
        local.tee 2
        local.get 3
        v128.load align=4
        v128.store align=4
        local.get 2
        local.get 3
        v128.load offset=16 align=4
        v128.store offset=16 align=4
        local.get 3
        i32.load offset=32
        local.tee 5
        if  ;; label = @3
          local.get 5
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
        end
        local.get 2
        local.get 7
        i32.store offset=40
        local.get 2
        local.get 8
        i32.store offset=36
        local.get 2
        local.get 5
        i32.store offset=32
        local.get 3
        i32.load offset=44
        local.set 5
        local.get 2
        i32.const 0
        i32.store offset=48
        local.get 2
        local.get 5
        i32.store offset=44
        local.get 2
        local.get 3
        i32.load offset=52
        i32.store offset=52
        local.get 3
        i32.load8_u offset=56
        local.set 3
        local.get 2
        i32.const 0
        i32.store offset=60
        local.get 2
        local.get 3
        i32.store8 offset=56
        local.get 2
        local.get 1
        local.get 0
        i32.const 8
        i32.add
        call $fn_6248
        br_if 1 (;@1;)
        block  ;; label = @3
          local.get 4
          i32.load
          local.tee 1
          local.get 1
          i32.load offset=16
          local.tee 2
          i32.add
          i32.load offset=32
          local.tee 3
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 3
          local.get 3
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        block  ;; label = @3
          local.get 2
          i32.const 24
          i32.eq
          if  ;; label = @4
            local.get 4
            local.get 1
            call $fn_1215
            br 1 (;@3;)
          end
          local.get 1
          i32.load offset=12
          local.get 2
          i32.const -64
          i32.sub
          i32.eq
          if  ;; label = @4
            local.get 1
            local.get 2
            i32.store offset=12
          end
          local.get 1
          local.get 2
          i32.const -64
          i32.add
          i32.store offset=16
        end
        local.get 0
        local.get 0
        i32.load offset=268
        i32.const 1
        i32.sub
        i32.store offset=268
        local.get 0
        i32.load offset=232
        local.tee 0
        local.get 0
        i32.load offset=16
        i32.add
        local.tee 0
        local.get 0
        i32.load offset=48
        i32.const 1
        i32.add
        i32.store offset=48
        return
      end
      local.get 3
      local.get 1
      local.get 0
      i32.const 8
      i32.add
      call $fn_6248
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=504
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      local.get 1
      local.get 0
      i32.const 400
      i32.add
      call $fn_3751
    end)
  ;; Function 1839
  ;; Public source: skgpu::ganesh::ClipStack::RawElement::contains(skgpu::ganesh::ClipStack::RawElement const&) const | src/gpu/ganesh/ClipStack.cpp | match: exact
  (func $fn_1839 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i64 i64)
    global.get 0
    i32.const -64
    i32.add
    local.tee 2
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load offset=168
        local.tee 3
        i64.extend_i32_s
        local.get 1
        i32.load offset=160
        local.tee 4
        i64.extend_i32_s
        i64.sub
        local.tee 8
        i64.const 0
        i64.le_s
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=172
        local.tee 5
        i64.extend_i32_s
        local.get 1
        i32.load offset=164
        local.tee 6
        i64.extend_i32_s
        i64.sub
        local.tee 9
        i64.const 0
        i64.le_s
        br_if 0 (;@2;)
        local.get 8
        local.get 9
        i64.or
        i64.const 2147483647
        i64.gt_u
        br_if 0 (;@2;)
        local.get 5
        local.get 0
        i32.load offset=156
        local.tee 7
        i32.gt_s
        br_if 0 (;@2;)
        local.get 3
        local.get 0
        i32.load offset=152
        local.tee 5
        i32.gt_s
        br_if 0 (;@2;)
        local.get 6
        local.get 0
        i32.load offset=148
        local.tee 3
        i32.lt_s
        br_if 0 (;@2;)
        local.get 4
        local.get 0
        i32.load offset=144
        local.tee 6
        i32.lt_s
        br_if 0 (;@2;)
        local.get 5
        i64.extend_i32_s
        local.get 6
        i64.extend_i32_s
        i64.sub
        local.tee 8
        i64.const 0
        i64.le_s
        br_if 0 (;@2;)
        local.get 7
        i64.extend_i32_s
        local.get 3
        i64.extend_i32_s
        i64.sub
        local.tee 9
        i64.const 0
        i64.le_s
        br_if 0 (;@2;)
        local.get 8
        local.get 9
        i64.or
        i64.const 2147483648
        i64.ge_u
        br_if 0 (;@2;)
        i32.const 1
        local.set 0
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 0
        i32.load8_u offset=100
        local.get 1
        i32.load8_u offset=100
        i32.ne
        local.tee 3
        br_if 0 (;@2;)
        local.get 0
        i32.const 56
        i32.add
        local.get 1
        i32.const 56
        i32.add
        call $fn_590
        i32.eqz
        br_if 0 (;@2;)
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load8_u offset=52
            i32.const 3
            i32.sub
            br_table 0 (;@4;) 1 (;@3;) 2 (;@2;)
          end
          local.get 1
          i32.load8_u offset=52
          i32.const 3
          i32.ne
          br_if 1 (;@2;)
          local.get 2
          i32.const 12
          i32.add
          local.get 0
          local.get 1
          call $fn_3612
          i32.const 0
          local.set 0
          local.get 2
          f32.load offset=12
          local.get 1
          f32.load
          f32.ne
          br_if 2 (;@1;)
          local.get 2
          f32.load offset=16
          local.get 1
          f32.load offset=4
          f32.ne
          br_if 2 (;@1;)
          local.get 2
          f32.load offset=20
          local.get 1
          f32.load offset=8
          f32.ne
          br_if 2 (;@1;)
          local.get 2
          f32.load offset=24
          local.get 1
          f32.load offset=12
          f32.ne
          br_if 2 (;@1;)
          local.get 2
          f32.load offset=28
          local.get 1
          f32.load offset=16
          f32.ne
          br_if 2 (;@1;)
          local.get 2
          f32.load offset=32
          local.get 1
          f32.load offset=20
          f32.ne
          br_if 2 (;@1;)
          local.get 2
          f32.load offset=36
          local.get 1
          f32.load offset=24
          f32.ne
          br_if 2 (;@1;)
          local.get 2
          f32.load offset=40
          local.get 1
          f32.load offset=28
          f32.ne
          br_if 2 (;@1;)
          local.get 2
          f32.load offset=44
          local.get 1
          f32.load offset=32
          f32.ne
          br_if 2 (;@1;)
          local.get 2
          f32.load offset=48
          local.get 1
          f32.load offset=36
          f32.ne
          br_if 2 (;@1;)
          local.get 2
          f32.load offset=52
          local.get 1
          f32.load offset=40
          f32.ne
          br_if 2 (;@1;)
          local.get 2
          f32.load offset=56
          local.get 1
          f32.load offset=44
          f32.ne
          br_if 2 (;@1;)
          i32.const 1
          local.set 0
          br 2 (;@1;)
        end
        local.get 1
        i32.load8_u offset=52
        i32.const 4
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        i32.load
        i64.load offset=80
        local.get 1
        i32.load
        i64.load offset=80
        i64.eq
        if  ;; label = @3
          i32.const 1
          local.set 0
          br 2 (;@1;)
        end
        local.get 2
        local.get 0
        i32.load
        i64.load offset=36 align=4
        i64.store offset=12 align=4
        local.get 2
        i32.load offset=16
        i32.const 16
        i32.gt_s
        if  ;; label = @3
          i32.const 0
          local.set 0
          br 2 (;@1;)
        end
        local.get 0
        local.get 1
        call $via_path_equals_2638
        local.set 0
        br 1 (;@1;)
      end
      local.get 2
      i32.const 12
      i32.add
      local.tee 4
      local.get 1
      call $fn_718
      local.get 0
      local.get 0
      i32.const 56
      i32.add
      local.get 0
      i32.const 104
      i32.add
      local.get 4
      local.get 1
      i32.const 56
      i32.add
      local.get 3
      call $fn_3753
      local.set 0
    end
    local.get 2
    i32.const -64
    i32.sub
    global.set 0
    local.get 0)
  ;; Function 1840
  ;; Public source: GrTriangulator::Poly::addEdge(GrTriangulator::Edge*, GrTriangulator::Side, GrTriangulator*) | src/gpu/ganesh/geometry/GrTriangulator.cpp | match: exact
  (func $fn_1840 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f64 f64 f64 f64)
    local.get 0
    i32.load offset=20
    local.set 11
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.const 1
        i32.ne
        if  ;; label = @3
          local.get 1
          i32.load8_u offset=64
          i32.eqz
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 1
        i32.load8_u offset=65
        br_if 1 (;@1;)
      end
      local.get 11
      if  ;; label = @2
        local.get 11
        i32.const 0
        i32.store offset=20
        local.get 0
        i32.const 0
        i32.store offset=20
      end
      local.get 0
      i32.const 12
      i32.add
      local.set 12
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=12
          local.tee 8
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=8
          local.tee 9
          local.get 8
          i32.load offset=8
          local.tee 10
          i32.load offset=8
          local.tee 6
          i32.eq
          br_if 2 (;@1;)
          block  ;; label = @4
            local.get 2
            local.get 8
            i32.load
            i32.eq
            local.tee 13
            br_if 0 (;@4;)
            local.get 3
            local.get 3
            i32.load offset=20
            i32.const 1
            i32.add
            i32.store offset=20
            i32.const 0
            local.get 3
            i32.load offset=12
            local.tee 4
            i32.load offset=4
            local.tee 1
            i32.sub
            i32.const 7
            i32.and
            local.tee 5
            i32.const 96
            i32.or
            local.get 4
            i32.load offset=8
            local.get 1
            i32.sub
            i32.gt_u
            if  ;; label = @5
              local.get 4
              i32.const 96
              i32.const 8
              call $fn_232
              i32.const 0
              local.get 4
              i32.load offset=4
              local.tee 1
              i32.sub
              i32.const 7
              i32.and
              local.set 5
            end
            local.get 4
            local.get 1
            local.get 5
            i32.add
            local.tee 1
            i32.const 96
            i32.add
            i32.store offset=4
            local.get 1
            local.get 9
            i32.store offset=8
            local.get 1
            local.get 6
            i32.store offset=4
            local.get 1
            i32.const 1
            i32.store
            local.get 1
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=12 align=4
            local.get 1
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=28 align=4
            local.get 1
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=44 align=4
            local.get 1
            i64.const 0
            i64.store offset=58 align=2
            local.get 6
            if  ;; label = @5
              local.get 6
              f32.load offset=4
              f64.promote_f32
              local.set 15
              local.get 6
              f32.load
              f64.promote_f32
              local.set 16
            end
            local.get 9
            if  ;; label = @5
              local.get 9
              f32.load offset=4
              f64.promote_f32
              local.set 14
              local.get 9
              f32.load
              f64.promote_f32
              local.set 17
            end
            local.get 1
            local.get 16
            local.get 17
            f64.sub
            f64.store offset=80
            local.get 1
            local.get 14
            local.get 15
            f64.sub
            f64.store offset=72
            local.get 1
            local.get 15
            local.get 17
            f64.mul
            local.get 16
            local.get 14
            f64.mul
            f64.sub
            f64.store offset=88
            local.get 0
            i32.load offset=12
            local.tee 5
            i32.load offset=8
            local.set 4
            block  ;; label = @5
              local.get 5
              i32.load
              i32.const 1
              i32.ne
              if  ;; label = @6
                local.get 1
                i32.const 0
                i32.store offset=52
                local.get 1
                local.get 4
                i32.store offset=48
                block  ;; label = @7
                  local.get 4
                  if  ;; label = @8
                    local.get 4
                    local.get 1
                    i32.store offset=52
                    br 1 (;@7;)
                  end
                  local.get 5
                  local.get 1
                  i32.store offset=4
                end
                local.get 5
                local.get 1
                i32.store offset=8
                local.get 1
                i32.const 1
                i32.store8 offset=64
                br 1 (;@5;)
              end
              local.get 1
              i32.const 0
              i32.store offset=60
              local.get 1
              local.get 4
              i32.store offset=56
              block  ;; label = @6
                local.get 4
                if  ;; label = @7
                  local.get 4
                  local.get 1
                  i32.store offset=60
                  br 1 (;@6;)
                end
                local.get 5
                local.get 1
                i32.store offset=4
              end
              local.get 5
              local.get 1
              i32.store offset=8
              local.get 1
              i32.const 1
              i32.store8 offset=65
            end
            local.get 0
            local.get 0
            i32.load offset=24
            i32.const 1
            i32.add
            i32.store offset=24
            local.get 11
            if  ;; label = @5
              local.get 2
              i32.const 1
              i32.ne
              local.set 6
              local.get 11
              local.set 5
              loop  ;; label = @6
                local.get 5
                local.tee 0
                i32.load offset=20
                local.set 5
                block  ;; label = @7
                  local.get 6
                  i32.eqz
                  if  ;; label = @8
                    local.get 1
                    i32.load8_u offset=65
                    i32.eqz
                    br_if 1 (;@7;)
                    br 6 (;@2;)
                  end
                  local.get 1
                  i32.load8_u offset=64
                  br_if 5 (;@2;)
                end
                local.get 5
                if  ;; label = @7
                  local.get 5
                  i32.const 0
                  i32.store offset=20
                  local.get 0
                  i32.const 0
                  i32.store offset=20
                end
                local.get 0
                i32.const 12
                i32.add
                local.set 12
                local.get 0
                i32.load offset=12
                local.tee 4
                i32.eqz
                br_if 3 (;@3;)
                local.get 9
                local.get 4
                i32.load offset=8
                local.tee 10
                i32.load offset=8
                local.tee 7
                i32.eq
                br_if 4 (;@2;)
                local.get 4
                i32.load
                local.get 2
                i32.eq
                if  ;; label = @7
                  local.get 4
                  local.set 8
                  br 3 (;@4;)
                end
                local.get 3
                local.get 3
                i32.load offset=20
                i32.const 1
                i32.add
                i32.store offset=20
                i32.const 0
                local.get 3
                i32.load offset=12
                local.tee 4
                i32.load offset=4
                local.tee 1
                i32.sub
                i32.const 7
                i32.and
                local.tee 10
                i32.const 96
                i32.or
                local.get 4
                i32.load offset=8
                local.get 1
                i32.sub
                i32.gt_u
                if  ;; label = @7
                  local.get 4
                  i32.const 96
                  i32.const 8
                  call $fn_232
                  i32.const 0
                  local.get 4
                  i32.load offset=4
                  local.tee 1
                  i32.sub
                  i32.const 7
                  i32.and
                  local.set 10
                end
                local.get 4
                local.get 1
                local.get 10
                i32.add
                local.tee 1
                i32.const 96
                i32.add
                i32.store offset=4
                local.get 1
                local.get 9
                i32.store offset=8
                local.get 1
                local.get 7
                i32.store offset=4
                local.get 1
                i32.const 1
                i32.store
                local.get 1
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store offset=12 align=4
                local.get 1
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store offset=28 align=4
                local.get 1
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store offset=44 align=4
                local.get 1
                i64.const 0
                i64.store offset=58 align=2
                f64.const 0x0p+0 (;=0;)
                local.set 14
                f64.const 0x0p+0 (;=0;)
                local.set 15
                f64.const 0x0p+0 (;=0;)
                local.set 16
                f64.const 0x0p+0 (;=0;)
                local.set 17
                local.get 7
                if  ;; label = @7
                  local.get 7
                  f32.load offset=4
                  f64.promote_f32
                  local.set 15
                  local.get 7
                  f32.load
                  f64.promote_f32
                  local.set 16
                end
                local.get 9
                if  ;; label = @7
                  local.get 9
                  f32.load offset=4
                  f64.promote_f32
                  local.set 14
                  local.get 9
                  f32.load
                  f64.promote_f32
                  local.set 17
                end
                local.get 1
                local.get 16
                local.get 17
                f64.sub
                f64.store offset=80
                local.get 1
                local.get 14
                local.get 15
                f64.sub
                f64.store offset=72
                local.get 1
                local.get 15
                local.get 17
                f64.mul
                local.get 16
                local.get 14
                f64.mul
                f64.sub
                f64.store offset=88
                local.get 0
                i32.load offset=12
                local.tee 4
                i32.load offset=8
                local.set 7
                block  ;; label = @7
                  local.get 4
                  i32.load
                  i32.const 1
                  i32.eq
                  if  ;; label = @8
                    local.get 1
                    i32.const 0
                    i32.store offset=60
                    local.get 1
                    local.get 7
                    i32.store offset=56
                    block  ;; label = @9
                      local.get 7
                      if  ;; label = @10
                        local.get 7
                        local.get 1
                        i32.store offset=60
                        br 1 (;@9;)
                      end
                      local.get 4
                      local.get 1
                      i32.store offset=4
                    end
                    local.get 4
                    local.get 1
                    i32.store offset=8
                    local.get 1
                    i32.const 1
                    i32.store8 offset=65
                    br 1 (;@7;)
                  end
                  local.get 1
                  i32.const 0
                  i32.store offset=52
                  local.get 1
                  local.get 7
                  i32.store offset=48
                  block  ;; label = @8
                    local.get 7
                    if  ;; label = @9
                      local.get 7
                      local.get 1
                      i32.store offset=52
                      br 1 (;@8;)
                    end
                    local.get 4
                    local.get 1
                    i32.store offset=4
                  end
                  local.get 4
                  local.get 1
                  i32.store offset=8
                  local.get 1
                  i32.const 1
                  i32.store8 offset=64
                end
                local.get 0
                local.get 0
                i32.load offset=24
                i32.const 1
                i32.add
                i32.store offset=24
                local.get 5
                br_if 0 (;@6;)
              end
            end
            local.get 0
            i32.load offset=4
            local.set 4
            local.get 3
            local.get 3
            i32.load offset=16
            i32.const 1
            i32.add
            i32.store offset=16
            i32.const 0
            local.get 3
            i32.load offset=12
            local.tee 8
            i32.load offset=4
            local.tee 3
            i32.sub
            i32.const 3
            i32.and
            local.tee 5
            i32.const 24
            i32.or
            local.get 8
            i32.load offset=8
            local.get 3
            i32.sub
            i32.gt_u
            if  ;; label = @5
              local.get 8
              i32.const 24
              i32.const 4
              call $fn_232
              i32.const 0
              local.get 8
              i32.load offset=4
              local.tee 3
              i32.sub
              i32.const 3
              i32.and
              local.set 5
            end
            local.get 8
            local.get 3
            local.get 5
            i32.add
            local.tee 3
            i32.const 24
            i32.add
            i32.store offset=4
            local.get 3
            local.get 4
            i32.store offset=20
            local.get 3
            i64.const 0
            i64.store offset=12 align=4
            local.get 3
            local.get 2
            i32.store
            block  ;; label = @5
              local.get 2
              i32.const 1
              i32.eq
              if  ;; label = @6
                local.get 1
                i32.const 1
                i32.store8 offset=65
                local.get 1
                i64.const 0
                i64.store offset=56 align=4
                br 1 (;@5;)
              end
              local.get 1
              i32.const 1
              i32.store8 offset=64
              local.get 1
              i64.const 0
              i64.store offset=48 align=4
            end
            local.get 3
            local.get 1
            i32.store offset=8
            local.get 3
            local.get 1
            i32.store offset=4
            local.get 3
            local.get 12
            i32.load
            local.tee 1
            i32.store offset=12
            local.get 1
            local.get 3
            i32.store offset=16
            local.get 12
            local.get 3
            i32.store
            local.get 11
            i32.eqz
            br_if 3 (;@1;)
            br 2 (;@2;)
          end
          block  ;; label = @4
            local.get 2
            i32.const 1
            i32.eq
            if  ;; label = @5
              local.get 1
              i32.const 0
              i32.store offset=60
              local.get 1
              local.get 10
              i32.store offset=56
              local.get 10
              local.get 1
              i32.store offset=60
              local.get 1
              i32.const 1
              i32.store8 offset=65
              br 1 (;@4;)
            end
            local.get 1
            i32.const 0
            i32.store offset=52
            local.get 1
            local.get 10
            i32.store offset=48
            local.get 10
            local.get 1
            i32.store offset=52
            local.get 1
            i32.const 1
            i32.store8 offset=64
          end
          local.get 8
          local.get 1
          i32.store offset=8
          local.get 0
          local.get 0
          i32.load offset=24
          i32.const 1
          i32.add
          i32.store offset=24
          local.get 13
          i32.eqz
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 0
        i32.load offset=4
        local.set 4
        local.get 3
        local.get 3
        i32.load offset=16
        i32.const 1
        i32.add
        i32.store offset=16
        i32.const 0
        local.get 3
        i32.load offset=12
        local.tee 6
        i32.load offset=4
        local.tee 3
        i32.sub
        i32.const 3
        i32.and
        local.tee 5
        i32.const 24
        i32.or
        local.get 6
        i32.load offset=8
        local.get 3
        i32.sub
        i32.gt_u
        if  ;; label = @3
          local.get 6
          i32.const 24
          i32.const 4
          call $fn_232
          i32.const 0
          local.get 6
          i32.load offset=4
          local.tee 3
          i32.sub
          i32.const 3
          i32.and
          local.set 5
        end
        local.get 6
        local.get 3
        local.get 5
        i32.add
        local.tee 3
        i32.const 24
        i32.add
        i32.store offset=4
        local.get 3
        local.get 4
        i32.store offset=20
        local.get 3
        i64.const 0
        i64.store offset=12 align=4
        local.get 3
        local.get 2
        i32.store
        block  ;; label = @3
          local.get 2
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 1
            i32.const 1
            i32.store8 offset=65
            local.get 1
            i64.const 0
            i64.store offset=56 align=4
            br 1 (;@3;)
          end
          local.get 1
          i32.const 1
          i32.store8 offset=64
          local.get 1
          i64.const 0
          i64.store offset=48 align=4
        end
        local.get 3
        local.get 1
        i32.store offset=8
        local.get 3
        local.get 1
        i32.store offset=4
        local.get 12
        local.get 3
        i32.store
        local.get 0
        local.get 3
        i32.store offset=8
        local.get 0
        local.get 0
        i32.load offset=24
        i32.const 2
        i32.add
        i32.store offset=24
        local.get 8
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 11
      local.set 0
    end
    local.get 0)
  ;; Function 1841
  ;; Public source: GrTriangulator::VertexList::insert(GrTriangulator::Vertex*, GrTriangulator::Vertex*, GrTriangulator::Vertex*) | src/gpu/ganesh/geometry/GrTriangulator.cpp | match: exact
  (func $fn_1841 (type 4) (param i32 i32 i32)
    local.get 1
    i32.const 0
    i32.store offset=12
    local.get 1
    local.get 2
    i32.store offset=8
    block  ;; label = @1
      local.get 2
      if  ;; label = @2
        local.get 2
        local.get 1
        i32.store offset=12
        br 1 (;@1;)
      end
      local.get 0
      local.get 1
      i32.store
    end
    local.get 0
    local.get 1
    i32.store offset=4)
  ;; Function 1842
  ;; Public source: skgpu::tess::PatchWriter<skgpu::ganesh::VertexChunkPatchAllocator, skgpu::tess::Required<(skgpu::tess::PatchAttribs)1>, skgpu::tess::Optional<(skgpu::tess::PatchAttribs)4>, skgpu::tess::Optional<(skgpu::tess::PatchAttribs)8>, skgpu::tess::Optional<(skgpu::tess::PatchAttribs)64>, skgpu::tess::Optional<(skgpu::tess::PatchAttribs)32>, skgpu::tess::ReplicateLineEndPoints, skgpu::tess::TrackJoinControlPoints>::chopAndWriteCubics(skvx::Vec<2, float>, skvx::Vec<2, float>, skvx::Vec<2, float>, skvx::Vec<2, float>, int) | src/gpu/ganesh/tessellate/StrokeTessellator.cpp | match: exact
  (func $fn_1842 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 i64 i64 i64 i64 v128 v128 v128 v128 v128 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 5
    i32.const 3
    i32.ge_s
    if  ;; label = @1
      local.get 0
      i32.const 96
      i32.add
      local.set 39
      local.get 0
      i32.const 44
      i32.add
      local.set 41
      loop  ;; label = @2
        local.get 4
        i64.load
        local.set 31
        local.get 3
        i64.load
        local.set 32
        local.get 2
        i64.load
        local.set 33
        local.get 1
        i64.load
        local.set 30
        local.get 0
        i32.const 0
        i32.store offset=88
        f32.const 0x1p+1 (;=2;)
        local.get 5
        local.tee 40
        f32.convert_i32_u
        local.tee 8
        f32.div
        local.tee 6
        local.get 33
        i32.wrap_i64
        f32.reinterpret_i32
        local.tee 9
        local.get 30
        i32.wrap_i64
        local.tee 42
        f32.reinterpret_i32
        local.tee 14
        f32.sub
        local.tee 10
        f32.mul
        local.get 14
        f32.add
        local.tee 12
        local.get 6
        local.get 6
        local.get 32
        i32.wrap_i64
        f32.reinterpret_i32
        local.tee 7
        local.get 9
        f32.sub
        local.tee 13
        f32.mul
        local.get 9
        f32.add
        local.tee 11
        local.get 12
        f32.sub
        f32.mul
        f32.add
        local.tee 15
        f32.const 0x1p+0 (;=1;)
        local.get 8
        f32.div
        local.tee 8
        local.get 11
        local.get 6
        local.get 6
        local.get 31
        i32.wrap_i64
        f32.reinterpret_i32
        local.get 7
        f32.sub
        local.tee 16
        f32.mul
        local.get 7
        f32.add
        local.tee 20
        local.get 11
        f32.sub
        f32.mul
        f32.add
        local.tee 21
        local.get 15
        f32.sub
        local.tee 22
        f32.mul
        f32.add
        local.set 12
        local.get 6
        local.get 8
        local.get 13
        f32.mul
        local.get 9
        f32.add
        local.tee 9
        local.get 8
        local.get 8
        local.get 16
        f32.mul
        local.get 7
        f32.add
        local.get 9
        f32.sub
        f32.mul
        f32.add
        local.get 8
        local.get 10
        f32.mul
        local.get 14
        f32.add
        local.tee 11
        local.get 8
        local.get 9
        local.get 11
        f32.sub
        f32.mul
        f32.add
        local.tee 9
        f32.sub
        local.tee 23
        f32.mul
        local.set 24
        local.get 8
        local.get 6
        local.get 32
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        f32.reinterpret_i32
        local.tee 7
        local.get 33
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        f32.reinterpret_i32
        local.tee 10
        f32.sub
        local.tee 18
        f32.mul
        local.get 10
        f32.add
        local.tee 13
        local.get 6
        local.get 6
        local.get 31
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        f32.reinterpret_i32
        local.get 7
        f32.sub
        local.tee 19
        f32.mul
        local.get 7
        f32.add
        local.tee 25
        local.get 13
        f32.sub
        f32.mul
        f32.add
        local.tee 26
        local.get 6
        local.get 10
        local.get 30
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        local.tee 45
        f32.reinterpret_i32
        local.tee 16
        f32.sub
        local.tee 27
        f32.mul
        local.get 16
        f32.add
        local.tee 17
        local.get 6
        local.get 13
        local.get 17
        f32.sub
        f32.mul
        f32.add
        local.tee 17
        f32.sub
        local.tee 28
        f32.mul
        local.set 29
        local.get 6
        local.get 8
        local.get 18
        f32.mul
        local.get 10
        f32.add
        local.tee 13
        local.get 8
        local.get 8
        local.get 19
        f32.mul
        local.get 7
        f32.add
        local.get 13
        f32.sub
        f32.mul
        f32.add
        local.get 8
        local.get 27
        f32.mul
        local.get 16
        f32.add
        local.tee 10
        local.get 8
        local.get 13
        local.get 10
        f32.sub
        f32.mul
        f32.add
        local.tee 7
        f32.sub
        local.tee 18
        f32.mul
        local.set 19
        local.get 9
        local.get 8
        local.get 23
        f32.mul
        f32.add
        local.tee 13
        i32.reinterpret_f32
        local.set 43
        local.get 15
        local.get 6
        local.get 22
        f32.mul
        f32.add
        local.set 15
        local.get 7
        local.get 8
        local.get 18
        f32.mul
        f32.add
        local.tee 8
        i32.reinterpret_f32
        local.set 44
        local.get 6
        local.get 28
        f32.mul
        local.set 6
        block  ;; label = @3
          block  ;; label = @4
            local.get 11
            local.get 14
            f32.ne
            br_if 0 (;@4;)
            local.get 9
            local.get 11
            f32.ne
            br_if 0 (;@4;)
            local.get 9
            local.get 13
            f32.ne
            br_if 0 (;@4;)
            local.get 10
            local.get 16
            f32.ne
            br_if 0 (;@4;)
            local.get 7
            local.get 10
            f32.ne
            br_if 0 (;@4;)
            local.get 7
            local.get 8
            f32.eq
            br_if 1 (;@3;)
          end
          block  ;; label = @4
            local.get 0
            f32.load offset=92
            f32.const 0x0p+0 (;=0;)
            f32.lt
            if  ;; label = @5
              local.get 0
              local.get 0
              f32.load offset=28
              f32.store offset=92
              local.get 39
              local.set 5
              br 1 (;@4;)
            end
            local.get 0
            f32.load offset=28
            local.tee 14
            local.get 0
            i32.load offset=40
            local.tee 5
            f32.load
            f32.gt
            if  ;; label = @5
              local.get 5
              local.get 14
              f32.store
            end
            local.get 0
            f32.load offset=32
            local.tee 14
            local.get 5
            f32.load offset=4
            f32.gt
            if  ;; label = @5
              local.get 5
              local.get 14
              f32.store offset=4
            end
            local.get 0
            i32.load offset=36
            local.tee 46
            local.get 5
            i32.load offset=8
            i32.gt_s
            if  ;; label = @5
              local.get 5
              local.get 46
              i32.store offset=8
            end
            local.get 0
            local.get 0
            i32.load offset=64
            local.tee 5
            local.get 0
            i32.load offset=68
            i32.ge_s
            if (result i32)  ;; label = @5
              local.get 41
              call $fn_306
              i32.eqz
              br_if 2 (;@3;)
              local.get 0
              i32.load offset=64
            else
              local.get 5
            end
            i32.const 1
            i32.add
            i32.store offset=64
            local.get 0
            local.get 0
            i32.load offset=60
            local.tee 5
            local.get 0
            i32.load offset=52
            i32.add
            i32.store offset=60
            local.get 5
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 5
          local.get 7
          f32.store offset=20 align=1
          local.get 5
          local.get 9
          f32.store offset=16 align=1
          local.get 5
          local.get 10
          f32.store offset=12 align=1
          local.get 5
          local.get 11
          f32.store offset=8 align=1
          local.get 5
          local.get 45
          i32.store offset=4 align=1
          local.get 5
          local.get 42
          i32.store align=1
          local.get 5
          local.get 43
          i64.extend_i32_u
          local.get 44
          i64.extend_i32_u
          i64.const 32
          i64.shl
          i64.or
          i64.store offset=24 align=1
          local.get 5
          local.get 0
          i64.load offset=164 align=4
          i64.store offset=32 align=1
          local.get 0
          i32.load8_u offset=184
          i32.const 1
          i32.ne
          if (result i32)  ;; label = @4
            local.get 5
            i32.const 40
            i32.add
          else
            local.get 5
            local.get 0
            i64.load offset=176
            i64.store offset=40 align=1
            local.get 5
            i32.const 48
            i32.add
          end
          local.set 5
          block  ;; label = @4
            local.get 0
            i32.load8_u offset=208
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 5
            local.get 0
            i32.load offset=188
            i32.store align=1
            local.get 0
            i32.load8_u offset=204
            i32.const 1
            i32.ne
            if  ;; label = @5
              local.get 5
              i32.const 4
              i32.add
              local.set 5
              br 1 (;@4;)
            end
            local.get 5
            local.get 0
            i32.load offset=192
            i32.store offset=4 align=1
            local.get 5
            local.get 0
            i32.load offset=196
            i32.store offset=8 align=1
            local.get 5
            local.get 0
            i32.load offset=200
            i32.store offset=12 align=1
            local.get 5
            i32.const 16
            i32.add
            local.set 5
          end
          local.get 0
          i32.load8_u
          i32.const 32
          i32.and
          if  ;; label = @4
            local.get 5
            i32.const 0
            i32.store align=1
          end
          local.get 0
          local.get 8
          f32.store offset=84
          local.get 0
          local.get 13
          f32.store offset=80
          local.get 0
          local.get 9
          i32.reinterpret_f32
          i64.extend_i32_u
          local.get 7
          i32.reinterpret_f32
          i64.extend_i32_u
          i64.const 32
          i64.shl
          i64.or
          local.tee 31
          local.get 31
          local.get 11
          i32.reinterpret_f32
          i64.extend_i32_u
          local.get 10
          i32.reinterpret_f32
          i64.extend_i32_u
          i64.const 32
          i64.shl
          i64.or
          local.tee 31
          local.get 31
          local.get 30
          local.get 7
          local.get 10
          f32.ne
          select
          local.get 9
          local.get 11
          f32.ne
          select
          local.get 7
          local.get 8
          f32.ne
          select
          local.get 9
          local.get 13
          f32.ne
          select
          i64.store offset=164 align=4
        end
        local.get 17
        local.get 6
        f32.add
        local.set 11
        local.get 9
        local.get 24
        f32.add
        local.set 9
        local.get 17
        local.get 29
        f32.add
        local.set 6
        local.get 7
        local.get 19
        f32.add
        local.set 7
        local.get 0
        i32.const 0
        i32.store offset=88
        block  ;; label = @3
          block  ;; label = @4
            local.get 12
            local.get 15
            f32.ne
            local.tee 42
            br_if 0 (;@4;)
            local.get 9
            local.get 12
            f32.ne
            br_if 0 (;@4;)
            local.get 9
            local.get 13
            f32.ne
            br_if 0 (;@4;)
            local.get 6
            local.get 11
            f32.ne
            br_if 0 (;@4;)
            local.get 6
            local.get 7
            f32.ne
            br_if 0 (;@4;)
            local.get 7
            local.get 8
            f32.eq
            br_if 1 (;@3;)
          end
          block  ;; label = @4
            local.get 0
            f32.load offset=92
            f32.const 0x0p+0 (;=0;)
            f32.lt
            if  ;; label = @5
              local.get 0
              local.get 0
              f32.load offset=28
              f32.store offset=92
              local.get 39
              local.set 5
              br 1 (;@4;)
            end
            local.get 0
            f32.load offset=28
            local.tee 10
            local.get 0
            i32.load offset=40
            local.tee 5
            f32.load
            f32.gt
            if  ;; label = @5
              local.get 5
              local.get 10
              f32.store
            end
            local.get 0
            f32.load offset=32
            local.tee 10
            local.get 5
            f32.load offset=4
            f32.gt
            if  ;; label = @5
              local.get 5
              local.get 10
              f32.store offset=4
            end
            local.get 0
            i32.load offset=36
            local.tee 45
            local.get 5
            i32.load offset=8
            i32.gt_s
            if  ;; label = @5
              local.get 5
              local.get 45
              i32.store offset=8
            end
            local.get 0
            local.get 0
            i32.load offset=64
            local.tee 5
            local.get 0
            i32.load offset=68
            i32.ge_s
            if (result i32)  ;; label = @5
              local.get 41
              call $fn_306
              i32.eqz
              br_if 2 (;@3;)
              local.get 0
              i32.load offset=64
            else
              local.get 5
            end
            i32.const 1
            i32.add
            i32.store offset=64
            local.get 0
            local.get 0
            i32.load offset=60
            local.tee 5
            local.get 0
            i32.load offset=52
            i32.add
            i32.store offset=60
            local.get 5
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 5
          local.get 6
          f32.store offset=20 align=1
          local.get 5
          local.get 12
          f32.store offset=16 align=1
          local.get 5
          local.get 7
          f32.store offset=12 align=1
          local.get 5
          local.get 9
          f32.store offset=8 align=1
          local.get 5
          local.get 8
          f32.store offset=4 align=1
          local.get 5
          local.get 13
          f32.store align=1
          local.get 5
          local.get 15
          i32.reinterpret_f32
          i64.extend_i32_u
          local.get 11
          i32.reinterpret_f32
          i64.extend_i32_u
          i64.const 32
          i64.shl
          i64.or
          i64.store offset=24 align=1
          local.get 5
          local.get 0
          i64.load offset=164 align=4
          i64.store offset=32 align=1
          local.get 0
          i32.load8_u offset=184
          i32.const 1
          i32.ne
          if (result i32)  ;; label = @4
            local.get 5
            i32.const 40
            i32.add
          else
            local.get 5
            local.get 0
            i64.load offset=176
            i64.store offset=40 align=1
            local.get 5
            i32.const 48
            i32.add
          end
          local.set 5
          block  ;; label = @4
            local.get 0
            i32.load8_u offset=208
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 5
            local.get 0
            i32.load offset=188
            i32.store align=1
            local.get 0
            i32.load8_u offset=204
            i32.const 1
            i32.ne
            if  ;; label = @5
              local.get 5
              i32.const 4
              i32.add
              local.set 5
              br 1 (;@4;)
            end
            local.get 5
            local.get 0
            i32.load offset=192
            i32.store offset=4 align=1
            local.get 5
            local.get 0
            i32.load offset=196
            i32.store offset=8 align=1
            local.get 5
            local.get 0
            i32.load offset=200
            i32.store offset=12 align=1
            local.get 5
            i32.const 16
            i32.add
            local.set 5
          end
          local.get 0
          i32.load8_u
          i32.const 32
          i32.and
          if  ;; label = @4
            local.get 5
            i32.const 0
            i32.store align=1
          end
          local.get 0
          local.get 11
          f32.store offset=84
          local.get 0
          local.get 15
          f32.store offset=80
          local.get 0
          local.get 12
          i32.reinterpret_f32
          i64.extend_i32_u
          local.get 6
          i32.reinterpret_f32
          i64.extend_i32_u
          i64.const 32
          i64.shl
          i64.or
          local.tee 30
          local.get 30
          local.get 9
          i32.reinterpret_f32
          i64.extend_i32_u
          local.get 7
          i32.reinterpret_f32
          i64.extend_i32_u
          i64.const 32
          i64.shl
          i64.or
          local.tee 30
          local.get 30
          local.get 43
          i64.extend_i32_u
          local.get 44
          i64.extend_i32_u
          i64.const 32
          i64.shl
          i64.or
          local.get 6
          local.get 7
          f32.ne
          select
          local.get 9
          local.get 12
          f32.ne
          select
          local.get 6
          local.get 11
          f32.ne
          select
          local.get 42
          select
          i64.store offset=164 align=4
        end
        local.get 1
        local.get 11
        f32.store offset=4
        local.get 1
        local.get 15
        f32.store
        local.get 2
        local.get 26
        f32.store offset=4
        local.get 2
        local.get 21
        f32.store
        local.get 3
        local.get 25
        f32.store offset=4
        local.get 3
        local.get 20
        f32.store
        local.get 40
        i32.const 2
        i32.sub
        local.set 5
        local.get 40
        i32.const 4
        i32.gt_s
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      local.get 5
      i32.const 2
      i32.eq
      if  ;; label = @2
        local.get 1
        i64.load
        local.set 30
        local.get 2
        v128.load64_zero
        local.set 34
        local.get 4
        v128.load64_zero
        local.set 37
        local.get 3
        v128.load64_zero
        local.set 35
        local.get 0
        i32.const 0
        i32.store offset=88
        local.get 34
        local.get 30
        i64x2.splat
        f32x4.add
        v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
        f32x4.mul
        local.tee 36
        local.get 34
        local.get 35
        f32x4.add
        v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
        f32x4.mul
        local.tee 34
        f32x4.add
        v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
        f32x4.mul
        local.tee 38
        local.get 34
        local.get 35
        local.get 37
        f32x4.add
        v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
        f32x4.mul
        local.tee 35
        f32x4.add
        v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
        f32x4.mul
        local.tee 34
        f32x4.add
        v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
        f32x4.mul
        local.tee 37
        f32x4.extract_lane 1
        local.tee 8
        i32.reinterpret_f32
        local.set 2
        local.get 37
        f32x4.extract_lane 0
        local.tee 9
        i32.reinterpret_f32
        local.set 3
        local.get 38
        f32x4.extract_lane 1
        local.set 6
        local.get 30
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        local.set 39
        local.get 36
        f32x4.extract_lane 1
        local.set 7
        local.get 30
        i32.wrap_i64
        local.set 40
        block  ;; label = @3
          block  ;; label = @4
            local.get 36
            f32x4.extract_lane 0
            local.tee 10
            local.get 38
            f32x4.extract_lane 0
            local.tee 11
            f32.ne
            local.tee 41
            br_if 0 (;@4;)
            local.get 10
            local.get 40
            f32.reinterpret_i32
            f32.ne
            br_if 0 (;@4;)
            local.get 9
            local.get 11
            f32.ne
            br_if 0 (;@4;)
            local.get 6
            local.get 7
            f32.ne
            br_if 0 (;@4;)
            local.get 7
            local.get 39
            f32.reinterpret_i32
            f32.ne
            br_if 0 (;@4;)
            local.get 6
            local.get 8
            f32.eq
            br_if 1 (;@3;)
          end
          block  ;; label = @4
            local.get 0
            f32.load offset=92
            f32.const 0x0p+0 (;=0;)
            f32.lt
            if  ;; label = @5
              local.get 0
              local.get 0
              f32.load offset=28
              f32.store offset=92
              local.get 0
              i32.const 96
              i32.add
              local.set 5
              br 1 (;@4;)
            end
            local.get 0
            f32.load offset=28
            local.tee 12
            local.get 0
            i32.load offset=40
            local.tee 1
            f32.load
            f32.gt
            if  ;; label = @5
              local.get 1
              local.get 12
              f32.store
            end
            local.get 0
            f32.load offset=32
            local.tee 12
            local.get 1
            f32.load offset=4
            f32.gt
            if  ;; label = @5
              local.get 1
              local.get 12
              f32.store offset=4
            end
            local.get 0
            i32.load offset=36
            local.tee 5
            local.get 1
            i32.load offset=8
            i32.gt_s
            if  ;; label = @5
              local.get 1
              local.get 5
              i32.store offset=8
            end
            local.get 0
            local.get 0
            i32.load offset=64
            local.tee 5
            local.get 0
            i32.load offset=68
            i32.ge_s
            if (result i32)  ;; label = @5
              local.get 0
              i32.const 44
              i32.add
              call $fn_306
              i32.eqz
              br_if 2 (;@3;)
              local.get 0
              i32.load offset=64
            else
              local.get 5
            end
            i32.const 1
            i32.add
            i32.store offset=64
            local.get 0
            local.get 0
            i32.load offset=60
            local.tee 5
            local.get 0
            i32.load offset=52
            i32.add
            i32.store offset=60
            local.get 5
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 5
          local.get 39
          i32.store offset=4 align=1
          local.get 5
          local.get 40
          i32.store align=1
          local.get 5
          local.get 36
          local.get 38
          i8x16.shuffle 0 1 2 3 4 5 6 7 16 17 18 19 20 21 22 23
          v128.store offset=8 align=1
          local.get 5
          local.get 3
          i64.extend_i32_u
          local.get 2
          i64.extend_i32_u
          i64.const 32
          i64.shl
          i64.or
          i64.store offset=24 align=1
          local.get 5
          local.get 0
          i64.load offset=164 align=4
          i64.store offset=32 align=1
          local.get 0
          i32.load8_u offset=184
          i32.const 1
          i32.ne
          if (result i32)  ;; label = @4
            local.get 5
            i32.const 40
            i32.add
          else
            local.get 5
            local.get 0
            i64.load offset=176
            i64.store offset=40 align=1
            local.get 5
            i32.const 48
            i32.add
          end
          local.set 5
          block  ;; label = @4
            local.get 0
            i32.load8_u offset=208
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 5
            local.get 0
            i32.load offset=188
            i32.store align=1
            local.get 0
            i32.load8_u offset=204
            i32.const 1
            i32.ne
            if  ;; label = @5
              local.get 5
              i32.const 4
              i32.add
              local.set 5
              br 1 (;@4;)
            end
            local.get 5
            local.get 0
            i32.load offset=192
            i32.store offset=4 align=1
            local.get 5
            local.get 0
            i32.load offset=196
            i32.store offset=8 align=1
            local.get 5
            local.get 0
            i32.load offset=200
            i32.store offset=12 align=1
            local.get 5
            i32.const 16
            i32.add
            local.set 5
          end
          local.get 0
          i32.load8_u
          i32.const 32
          i32.and
          if  ;; label = @4
            local.get 5
            i32.const 0
            i32.store align=1
          end
          local.get 0
          local.get 8
          f32.store offset=84
          local.get 0
          local.get 9
          f32.store offset=80
          local.get 0
          local.get 11
          i32.reinterpret_f32
          i64.extend_i32_u
          local.get 6
          i32.reinterpret_f32
          i64.extend_i32_u
          i64.const 32
          i64.shl
          i64.or
          local.tee 31
          local.get 31
          local.get 10
          i32.reinterpret_f32
          i64.extend_i32_u
          local.get 7
          i32.reinterpret_f32
          i64.extend_i32_u
          i64.const 32
          i64.shl
          i64.or
          local.tee 31
          local.get 31
          local.get 30
          local.get 6
          local.get 7
          f32.ne
          select
          local.get 41
          select
          local.get 6
          local.get 8
          f32.ne
          select
          local.get 9
          local.get 11
          f32.ne
          select
          i64.store offset=164 align=4
        end
        local.get 4
        i64.load
        local.set 30
        local.get 0
        i32.const 0
        i32.store offset=88
        local.get 30
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        local.tee 4
        f32.reinterpret_i32
        local.set 11
        local.get 35
        f32x4.extract_lane 1
        local.set 6
        local.get 35
        f32x4.extract_lane 0
        local.set 7
        local.get 30
        i32.wrap_i64
        local.tee 39
        f32.reinterpret_i32
        local.set 10
        block  ;; label = @3
          local.get 34
          local.get 35
          f32x4.eq
          local.get 37
          local.get 34
          f32x4.eq
          v128.and
          i64x2.extend_low_i32x4_s
          local.tee 36
          i32x4.extract_lane 0
          i32.const 1
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 7
          local.get 10
          f32.ne
          br_if 0 (;@3;)
          local.get 36
          i32x4.extract_lane 2
          i32.const 1
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 6
          local.get 11
          f32.eq
          br_if 2 (;@1;)
        end
        block  ;; label = @3
          local.get 0
          f32.load offset=92
          f32.const 0x0p+0 (;=0;)
          f32.lt
          if  ;; label = @4
            local.get 0
            local.get 0
            f32.load offset=28
            f32.store offset=92
            local.get 0
            i32.const 96
            i32.add
            local.set 5
            br 1 (;@3;)
          end
          local.get 0
          f32.load offset=28
          local.tee 12
          local.get 0
          i32.load offset=40
          local.tee 1
          f32.load
          f32.gt
          if  ;; label = @4
            local.get 1
            local.get 12
            f32.store
          end
          local.get 0
          f32.load offset=32
          local.tee 12
          local.get 1
          f32.load offset=4
          f32.gt
          if  ;; label = @4
            local.get 1
            local.get 12
            f32.store offset=4
          end
          local.get 0
          i32.load offset=36
          local.tee 5
          local.get 1
          i32.load offset=8
          i32.gt_s
          if  ;; label = @4
            local.get 1
            local.get 5
            i32.store offset=8
          end
          local.get 0
          local.get 0
          i32.load offset=64
          local.tee 5
          local.get 0
          i32.load offset=68
          i32.ge_s
          if (result i32)  ;; label = @4
            local.get 0
            i32.const 44
            i32.add
            call $fn_306
            i32.eqz
            br_if 3 (;@1;)
            local.get 0
            i32.load offset=64
          else
            local.get 5
          end
          i32.const 1
          i32.add
          i32.store offset=64
          local.get 0
          local.get 0
          i32.load offset=60
          local.tee 5
          local.get 0
          i32.load offset=52
          i32.add
          i32.store offset=60
          local.get 5
          i32.eqz
          br_if 2 (;@1;)
        end
        local.get 5
        local.get 30
        i64.store offset=24 align=1
        local.get 5
        local.get 8
        f32.store offset=4 align=1
        local.get 5
        local.get 9
        f32.store align=1
        local.get 5
        local.get 34
        local.get 35
        i8x16.shuffle 0 1 2 3 4 5 6 7 16 17 18 19 20 21 22 23
        v128.store offset=8 align=1
        local.get 5
        local.get 0
        i64.load offset=164 align=4
        i64.store offset=32 align=1
        local.get 0
        i32.load8_u offset=184
        i32.const 1
        i32.ne
        if (result i32)  ;; label = @3
          local.get 5
          i32.const 40
          i32.add
        else
          local.get 5
          local.get 0
          i64.load offset=176
          i64.store offset=40 align=1
          local.get 5
          i32.const 48
          i32.add
        end
        local.set 5
        block  ;; label = @3
          local.get 0
          i32.load8_u offset=208
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 5
          local.get 0
          i32.load offset=188
          i32.store align=1
          local.get 0
          i32.load8_u offset=204
          i32.const 1
          i32.ne
          if  ;; label = @4
            local.get 5
            i32.const 4
            i32.add
            local.set 5
            br 1 (;@3;)
          end
          local.get 5
          local.get 0
          i32.load offset=192
          i32.store offset=4 align=1
          local.get 5
          local.get 0
          i32.load offset=196
          i32.store offset=8 align=1
          local.get 5
          local.get 0
          i32.load offset=200
          i32.store offset=12 align=1
          local.get 5
          i32.const 16
          i32.add
          local.set 5
        end
        local.get 0
        i32.load8_u
        i32.const 32
        i32.and
        if  ;; label = @3
          local.get 5
          i32.const 0
          i32.store align=1
        end
        local.get 0
        local.get 4
        i32.store offset=84
        local.get 0
        local.get 39
        i32.store offset=80
        local.get 0
        local.get 7
        i32.reinterpret_f32
        i64.extend_i32_u
        local.get 6
        i32.reinterpret_f32
        i64.extend_i32_u
        i64.const 32
        i64.shl
        i64.or
        local.tee 30
        local.get 30
        local.get 34
        i32x4.extract_lane 0
        i64.extend_i32_u
        local.get 34
        i32x4.extract_lane 1
        i64.extend_i32_u
        i64.const 32
        i64.shl
        i64.or
        local.tee 30
        local.get 30
        local.get 3
        i64.extend_i32_u
        local.get 2
        i64.extend_i32_u
        i64.const 32
        i64.shl
        i64.or
        local.get 34
        local.get 35
        f32x4.ne
        local.tee 34
        i64x2.extend_low_i32x4_s
        i32x4.extract_lane 2
        i32.const 1
        i32.and
        select
        local.get 34
        i32x4.extract_lane 0
        i32.const 1
        i32.and
        select
        local.get 6
        local.get 11
        f32.ne
        select
        local.get 7
        local.get 10
        f32.ne
        select
        i64.store offset=164 align=4
        return
      end
      local.get 2
      i64.load
      local.set 30
      local.get 1
      i64.load
      local.set 32
      local.get 3
      i64.load
      local.set 31
      local.get 4
      i64.load
      local.set 33
      local.get 0
      i32.const 0
      i32.store offset=88
      local.get 32
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      local.set 2
      local.get 33
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      local.tee 4
      f32.reinterpret_i32
      local.set 7
      local.get 30
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      local.tee 39
      f32.reinterpret_i32
      local.set 8
      local.get 31
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      local.tee 40
      f32.reinterpret_i32
      local.set 6
      local.get 32
      i32.wrap_i64
      local.set 3
      local.get 30
      i32.wrap_i64
      local.tee 41
      f32.reinterpret_i32
      local.set 9
      block  ;; label = @2
        local.get 31
        i32.wrap_i64
        local.tee 43
        f32.reinterpret_i32
        local.tee 11
        local.get 33
        i32.wrap_i64
        local.tee 44
        f32.reinterpret_i32
        f32.ne
        local.tee 42
        br_if 0 (;@2;)
        local.get 3
        f32.reinterpret_i32
        local.get 9
        f32.ne
        br_if 0 (;@2;)
        local.get 9
        local.get 11
        f32.ne
        br_if 0 (;@2;)
        local.get 6
        local.get 7
        f32.ne
        br_if 0 (;@2;)
        local.get 2
        f32.reinterpret_i32
        local.get 8
        f32.ne
        br_if 0 (;@2;)
        local.get 6
        local.get 8
        f32.eq
        br_if 1 (;@1;)
      end
      block  ;; label = @2
        local.get 0
        f32.load offset=92
        f32.const 0x0p+0 (;=0;)
        f32.lt
        if  ;; label = @3
          local.get 0
          local.get 0
          f32.load offset=28
          f32.store offset=92
          local.get 0
          i32.const 96
          i32.add
          local.set 5
          br 1 (;@2;)
        end
        local.get 0
        f32.load offset=28
        local.tee 10
        local.get 0
        i32.load offset=40
        local.tee 1
        f32.load
        f32.gt
        if  ;; label = @3
          local.get 1
          local.get 10
          f32.store
        end
        local.get 0
        f32.load offset=32
        local.tee 10
        local.get 1
        f32.load offset=4
        f32.gt
        if  ;; label = @3
          local.get 1
          local.get 10
          f32.store offset=4
        end
        local.get 0
        i32.load offset=36
        local.tee 5
        local.get 1
        i32.load offset=8
        i32.gt_s
        if  ;; label = @3
          local.get 1
          local.get 5
          i32.store offset=8
        end
        local.get 0
        local.get 0
        i32.load offset=64
        local.tee 5
        local.get 0
        i32.load offset=68
        i32.ge_s
        if (result i32)  ;; label = @3
          local.get 0
          i32.const 44
          i32.add
          call $fn_306
          i32.eqz
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=64
        else
          local.get 5
        end
        i32.const 1
        i32.add
        i32.store offset=64
        local.get 0
        local.get 0
        i32.load offset=60
        local.tee 5
        local.get 0
        i32.load offset=52
        i32.add
        i32.store offset=60
        local.get 5
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 5
      local.get 33
      i64.store offset=24 align=1
      local.get 5
      local.get 40
      i32.store offset=20 align=1
      local.get 5
      local.get 43
      i32.store offset=16 align=1
      local.get 5
      local.get 39
      i32.store offset=12 align=1
      local.get 5
      local.get 41
      i32.store offset=8 align=1
      local.get 5
      local.get 2
      i32.store offset=4 align=1
      local.get 5
      local.get 3
      i32.store align=1
      local.get 5
      local.get 0
      i64.load offset=164 align=4
      i64.store offset=32 align=1
      local.get 0
      i32.load8_u offset=184
      i32.const 1
      i32.ne
      if (result i32)  ;; label = @2
        local.get 5
        i32.const 40
        i32.add
      else
        local.get 5
        local.get 0
        i64.load offset=176
        i64.store offset=40 align=1
        local.get 5
        i32.const 48
        i32.add
      end
      local.set 5
      block  ;; label = @2
        local.get 0
        i32.load8_u offset=208
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 5
        local.get 0
        i32.load offset=188
        i32.store align=1
        local.get 0
        i32.load8_u offset=204
        i32.const 1
        i32.ne
        if  ;; label = @3
          local.get 5
          i32.const 4
          i32.add
          local.set 5
          br 1 (;@2;)
        end
        local.get 5
        local.get 0
        i32.load offset=192
        i32.store offset=4 align=1
        local.get 5
        local.get 0
        i32.load offset=196
        i32.store offset=8 align=1
        local.get 5
        local.get 0
        i32.load offset=200
        i32.store offset=12 align=1
        local.get 5
        i32.const 16
        i32.add
        local.set 5
      end
      local.get 0
      i32.load8_u
      i32.const 32
      i32.and
      if  ;; label = @2
        local.get 5
        i32.const 0
        i32.store align=1
      end
      local.get 0
      local.get 4
      i32.store offset=84
      local.get 0
      local.get 44
      i32.store offset=80
      local.get 0
      local.get 31
      local.get 31
      local.get 30
      local.get 30
      local.get 32
      local.get 6
      local.get 8
      f32.ne
      select
      local.get 9
      local.get 11
      f32.ne
      select
      local.get 6
      local.get 7
      f32.ne
      select
      local.get 42
      select
      i64.store offset=164 align=4
    end)
  ;; Function 1843
  ;; Public source: (anonymous namespace)::DrawAtlasOpImpl::fixedFunctionFlags() const | src/gpu/ganesh/ops/DrawAtlasOp.cpp | match: exact
  ;; Initial table slot: 7444, 7462, 7480, 7498, 7509, 7664
  (func $fn_1843 (type 1) (param i32) (result i32)
    local.get 0
    i32.load8_u offset=81
    i32.const 3
    i32.and
    local.tee 0
    i32.const 2
    i32.ge_u
    if (result i32)  ;; label = @1
      local.get 0
      i32.const 3
      i32.eq
      if  ;; label = @2
        unreachable
      end
      i32.const 1
    else
      i32.const 0
    end)
  ;; Function 1844
  ;; Public source: (anonymous namespace)::MeshOp::fixedFunctionFlags() const | src/gpu/ganesh/ops/DrawMeshOp.cpp | match: exact
  ;; Initial table slot: 7421, 7520, 7559, 7569, 7600, 7708
  (func $fn_1844 (type 1) (param i32) (result i32)
    local.get 0
    i32.load8_u offset=41
    i32.const 3
    i32.and
    local.tee 0
    i32.const 2
    i32.ge_u
    if (result i32)  ;; label = @1
      local.get 0
      i32.const 3
      i32.eq
      if  ;; label = @2
        unreachable
      end
      i32.const 1
    else
      i32.const 0
    end)
  ;; Function 1845
  ;; Public source: GrSimpleMeshDrawOpHelperWithStencil::createProgramInfoWithStencil(GrCaps const*, SkArenaAlloc*, GrSurfaceProxyView const&, bool, GrAppliedClip&&, GrDstProxyView const&, GrGeometryProcessor*, GrPrimitiveType, GrXferBarrierFlags, GrLoadOp) | src/gpu/ganesh/ops/GrSimpleMeshDrawOpHelperWithStencil.cpp | match: exact
  (func $fn_1845 (type 57) (param i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 11
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load
      local.tee 12
      if  ;; label = @2
        local.get 11
        local.get 12
        call $fn_2190
        br 1 (;@1;)
      end
      local.get 11
      i32.const 1
      i32.store8 offset=12
      local.get 11
      i32.const 0
      i32.store offset=8
      local.get 11
      i64.const 0
      i64.store align=4
    end
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 6
    local.get 7
    local.get 11
    local.get 8
    local.get 9
    local.get 10
    local.get 0
    i32.load8_u offset=4
    local.get 0
    i32.load offset=8
    call $fn_1846
    local.get 11
    call $fn_633
    local.get 11
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 1846
  ;; Public source: GrSimpleMeshDrawOpHelper::CreateProgramInfo(GrCaps const*, SkArenaAlloc*, GrSurfaceProxyView const&, bool, GrAppliedClip&&, GrDstProxyView const&, GrGeometryProcessor*, GrProcessorSet&&, GrPrimitiveType, GrXferBarrierFlags, GrLoadOp, GrPipeline::InputFlags, GrUserStencilSettings const*) | src/gpu/ganesh/ops/GrSimpleMeshDrawOpHelper.cpp | match: likely
  (func $fn_1846 (type 188) (param i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 13
    global.set 0
    local.get 2
    i32.load16_u offset=8
    local.set 14
    local.get 13
    local.get 0
    i32.store offset=16
    local.get 13
    local.get 11
    i32.store8 offset=12
    local.get 13
    i32.const 0
    i32.store offset=20
    local.get 5
    local.get 13
    i32.const 20
    i32.add
    i32.ne
    if  ;; label = @1
      local.get 5
      i32.load
      local.tee 11
      if  ;; label = @2
        local.get 11
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
      end
      local.get 13
      local.get 11
      i32.store offset=20
    end
    local.get 13
    local.get 5
    i32.load offset=4
    i32.store offset=24
    local.get 13
    local.get 5
    i32.load16_u offset=8
    i32.store16 offset=28
    local.get 13
    local.get 5
    i64.load offset=12 align=4
    i64.store offset=32 align=4
    local.get 13
    local.get 5
    v128.load offset=20 align=4
    v128.store offset=40 align=4
    local.get 5
    i32.load offset=36
    local.set 5
    local.get 13
    local.get 14
    i32.store16 offset=60
    local.get 13
    local.get 5
    i32.store offset=56
    local.get 1
    i32.const 109
    i32.const 4
    call $fn_261
    local.set 5
    local.get 1
    i32.load offset=4
    local.set 11
    local.get 1
    local.get 5
    i32.const 104
    i32.add
    i32.store offset=4
    local.get 1
    i32.const 7392
    local.get 5
    local.get 11
    i32.sub
    call $fn_262
    local.get 5
    local.get 13
    i32.const 12
    i32.add
    local.get 7
    local.get 4
    call $fn_1608
    local.set 5
    block  ;; label = @1
      local.get 13
      i32.load offset=20
      local.tee 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 4
      local.get 4
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 1
    i32.const 157
    i32.const 8
    call $fn_261
    local.set 4
    local.get 1
    i32.load offset=4
    local.set 7
    local.get 1
    local.get 4
    i32.const 152
    i32.add
    i32.store offset=4
    local.get 1
    i32.const 7393
    local.get 4
    local.get 7
    i32.sub
    call $fn_262
    local.get 4
    local.get 0
    local.get 2
    local.get 3
    local.get 5
    local.get 12
    local.get 6
    local.get 8
    local.get 9
    local.get 10
    call $fn_741
    local.get 13
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 1847
  (func $fn_1847 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    local.get 0
    i64.const 0
    i64.store align=4
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        local.get 1
        i32.load
        i32.load offset=88
        call_indirect (type 1)
        local.tee 6
        i32.load offset=12
        local.tee 4
        br_if 0 (;@2;)
        local.get 5
        i32.const 12
        i32.add
        local.get 6
        i32.const 859868
        i32.const 6
        i32.const 4096
        i32.const 4
        i32.const 0
        call $fn_992
        local.get 5
        i32.load offset=12
        local.set 4
        local.get 5
        i32.const 0
        i32.store offset=12
        local.get 6
        i32.load offset=12
        local.set 7
        local.get 6
        local.get 4
        i32.store offset=12
        local.get 7
        if  ;; label = @3
          local.get 7
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 7
            call $fn_241
          end
          block  ;; label = @4
            local.get 5
            i32.load offset=12
            local.tee 4
            i32.eqz
            br_if 0 (;@4;)
            local.get 4
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 4
            call $fn_241
          end
          local.get 6
          i32.load offset=12
          local.set 4
        end
        local.get 4
        br_if 0 (;@2;)
        i32.const 107417
        i32.const 0
        call $fn_423
        br 1 (;@1;)
      end
      local.get 4
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
      local.get 5
      local.get 4
      i32.const 140
      i32.add
      i32.store offset=8
      local.get 0
      local.get 1
      local.get 2
      local.get 5
      i32.const 8
      i32.add
      i32.const 4
      i32.const 6
      local.get 3
      i32.const 4096
      call $fn_6385
      local.get 5
      i32.load offset=8
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load
      i32.load offset=12
      call_indirect (type 0)
    end
    local.get 5
    i32.const 16
    i32.add
    global.set 0
    local.get 0)
  ;; Function 1848
  ;; Public source: skgpu::ganesh::QuadPerEdgeAA::VertexSpec::vertexSize() const | src/gpu/ganesh/ops/QuadPerEdgeAA.cpp | match: close
  (func $fn_1848 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.load16_u
    local.tee 0
    i32.const 3
    i32.and
    local.set 1
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.const 1024
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.const 6144
        i32.and
        i32.const 2048
        i32.eq
        i32.const 0
        local.get 0
        i32.const 384
        i32.and
        select
        br_if 0 (;@2;)
        i32.const 16
        i32.const 12
        local.get 1
        i32.const 3
        i32.eq
        select
        br 1 (;@1;)
      end
      i32.const 12
      i32.const 8
      local.get 1
      i32.const 3
      i32.eq
      select
    end
    local.get 0
    i32.const 25
    i32.shl
    i32.const 31
    i32.shr_s
    i32.const 12
    i32.const 8
    local.get 0
    i32.const 12
    i32.and
    i32.const 12
    i32.eq
    select
    i32.and
    local.get 0
    i32.const 8
    i32.shr_u
    i32.const 16
    i32.and
    i32.or
    i32.add
    local.set 1
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.const 7
          i32.shr_u
          i32.const 3
          i32.and
          i32.const 1
          i32.sub
          br_table 0 (;@3;) 1 (;@2;) 2 (;@1;)
        end
        local.get 1
        i32.const 4
        i32.add
        local.set 1
        br 1 (;@1;)
      end
      local.get 1
      i32.const 16
      i32.add
      local.set 1
    end
    local.get 1
    local.get 0
    i32.const 5
    i32.shr_u
    i32.const 16
    i32.and
    i32.add)
  ;; Function 1849
  ;; Public source: GrProcessorSet::operator==(GrProcessorSet const&) const | src/gpu/ganesh/GrProcessorSet.cpp | match: exact
  (func $fn_1849 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32)
    local.get 1
    i32.load8_u offset=12
    local.get 0
    i32.load8_u offset=12
    i32.xor
    i32.const 1
    i32.gt_u
    if  ;; label = @1
      i32.const 0
      return
    end
    block  ;; label = @1
      local.get 0
      i32.load
      local.tee 4
      i32.const 0
      i32.ne
      local.get 1
      i32.load
      local.tee 5
      i32.const 0
      i32.ne
      i32.xor
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=4
      local.tee 3
      i32.const 0
      i32.ne
      local.get 1
      i32.load offset=4
      i32.const 0
      i32.ne
      i32.xor
      br_if 0 (;@1;)
      local.get 4
      if  ;; label = @2
        local.get 4
        local.get 5
        call $fn_2209
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=4
        local.set 3
      end
      local.get 3
      if  ;; label = @2
        local.get 3
        local.get 1
        i32.load offset=4
        call $fn_2209
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 0
      i32.load offset=8
      local.tee 0
      i32.eqz
      if  ;; label = @2
        local.get 1
        i32.load offset=8
        i32.eqz
        if  ;; label = @3
          i32.const 1
          return
        end
        call $fn_1424
        local.set 0
      end
      local.get 1
      i32.load offset=8
      local.tee 1
      i32.eqz
      if  ;; label = @2
        call $fn_1424
        local.set 1
      end
      local.get 0
      i32.load offset=4
      local.get 1
      i32.load offset=4
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load8_u offset=12
      local.get 1
      i32.load8_u offset=12
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load8_u offset=13
      local.get 1
      i32.load8_u offset=13
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      local.get 0
      i32.load
      i32.load offset=32
      call_indirect (type 3)
      local.set 2
    end
    local.get 2)
  ;; Function 1850
  ;; Public source: char* sktext::gpu::BagOfBytes::allocateBytesFor<4ul, 4ul>(int) requires T0 <= sktext::gpu::BagOfBytes::kMaxAlignment && T < sktext::gpu::BagOfBytes::kMaxByteSize && T % T0 == 0::'lambda'()::operator()() const | src/text/gpu/GlyphVector.cpp | match: likely
  (func $fn_1850 (type 25)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    i32.const 131
    i32.store offset=4
    local.get 0
    i32.const 58314
    i32.store offset=8
    local.get 0
    i32.const 56360
    i32.store
    i32.const 125774
    local.get 0
    call $fn_231
    unreachable)
  ;; Function 1851
  ;; Public source: sktext::gpu::GlyphVector::~GlyphVector() | src/text/gpu/GlyphVector.cpp | match: exact
  (func $fn_1851 (type 0) (param i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    i32.load offset=104
    local.tee 1
    if  ;; label = @1
      local.get 0
      local.get 1
      call_indirect (type 0)
    end
    local.get 0
    i32.load8_u offset=116
    local.tee 1
    i32.const 255
    i32.ne
    if  ;; label = @1
      local.get 2
      i32.const 15
      i32.add
      local.get 0
      i32.const 112
      i32.add
      local.get 1
      i32.const 2
      i32.shl
      i32.const 1838520
      i32.add
      i32.load
      call_indirect (type 2)
    end
    local.get 0
    i32.const 255
    i32.store8 offset=116
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 1852
  (func $fn_1852 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    local.get 6
    i32.const 8
    i32.add
    local.get 1
    local.get 4
    call $fn_883
    block  ;; label = @1
      local.get 6
      i32.load offset=8
      local.tee 7
      if  ;; label = @2
        local.get 0
        local.get 7
        i32.store
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 1
        i32.load
        if  ;; label = @3
          local.get 6
          i32.const 12
          i32.add
          local.get 1
          i32.load offset=4
          local.get 3
          local.get 2
          i32.const 1
          call $fn_1867
          local.get 6
          i32.load offset=12
          local.tee 1
          br_if 1 (;@2;)
        end
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      block (result i32)  ;; label = @2
        i32.const 0
        local.get 1
        call $fn_1279
        local.tee 2
        br_if 0 (;@2;)
        drop
        local.get 3
        i32.eqz
        if  ;; label = @3
          i32.const 0
          local.set 2
          i32.const 0
          br 1 (;@2;)
        end
        local.get 3
        i32.const 1
        call $fn_277
        local.tee 2
      end
      local.set 7
      local.get 6
      local.get 2
      i32.store offset=4
      local.get 6
      i32.const 4
      i32.add
      local.get 3
      local.get 5
      call_indirect (type 2)
      block (result i32)  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.load offset=144
          if  ;; label = @4
            local.get 1
            i32.load offset=112
            if  ;; label = @5
              local.get 1
              local.get 1
              i32.load offset=156
              i32.const 4
              i32.ne
              local.get 1
              i32.load
              i32.load offset=64
              call_indirect (type 2)
              local.get 1
              i32.const 0
              i32.store offset=144
            end
            br 1 (;@3;)
          end
          i32.const 0
          local.set 2
          local.get 1
          local.get 7
          local.get 3
          call $fn_1076
          br_if 0 (;@3;)
          local.get 1
          br 1 (;@2;)
        end
        local.get 1
        local.get 4
        call $fn_1586
        local.get 1
        local.set 2
        i32.const 0
      end
      local.set 1
      local.get 0
      local.get 2
      i32.store
      local.get 7
      if  ;; label = @2
        local.get 7
        call $free_if_nonzero_208
      end
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      call $fn_241
    end
    local.get 6
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 1853
  (func $fn_1853 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    local.get 6
    i32.const 8
    i32.add
    local.get 1
    local.get 5
    call $fn_883
    block  ;; label = @1
      local.get 6
      i32.load offset=8
      local.tee 7
      br_if 0 (;@1;)
      i32.const 0
      local.set 7
      local.get 1
      i32.load
      i32.eqz
      br_if 0 (;@1;)
      local.get 6
      i32.const 12
      i32.add
      local.get 1
      i32.load offset=4
      local.get 3
      local.get 2
      i32.const 1
      call $fn_1867
      local.get 6
      i32.load offset=12
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      local.get 4
      local.get 3
      call $fn_1076
      i32.eqz
      if  ;; label = @2
        local.get 1
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.ne
        br_if 1 (;@1;)
        local.get 1
        call $fn_241
        br 1 (;@1;)
      end
      local.get 1
      local.get 5
      call $fn_1586
      local.get 1
      local.set 7
    end
    local.get 0
    local.get 7
    i32.store
    local.get 6
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 1854
  ;; Public source: GrColorInfo::GrColorInfo(GrColorInfo const&) | src/gpu/ganesh/GrColorInfo.cpp | match: likely
  (func $fn_1854 (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 1
    i32.load
    local.tee 2
    if  ;; label = @1
      local.get 2
      i32.const 1
      i32.atomic.rmw.add
      drop
    end
    local.get 0
    local.get 2
    i32.store
    local.get 1
    i32.load offset=4
    local.tee 2
    if  ;; label = @1
      local.get 2
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 0
    local.get 2
    i32.store offset=4
    local.get 0
    local.get 1
    i64.load offset=8 align=4
    i64.store offset=8 align=4
    local.get 0)
  ;; Function 1855
  ;; Public source: GrGLSLColorSpaceXformHelper::emitCode(GrGLSLUniformHandler*, GrColorSpaceXform const*, unsigned int) | src/gpu/ganesh/GrColorSpaceXform.cpp (shared by several files) | match: exact
  (func $fn_1855 (type 4) (param i32 i32 i32)
    block  ;; label = @1
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 2
      i32.load offset=8
      i32.store offset=20
      local.get 0
      local.get 2
      i32.load offset=11 align=1
      i32.store offset=23 align=1
      local.get 0
      i32.load8_u offset=21
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.const 0
        i32.const 2
        i32.const 13
        i32.const 77842
        i32.const 1
        i32.const 7
        i32.const 0
        local.get 1
        i32.load
        i32.load offset=52
        call_indirect (type 15)
        i32.store
        local.get 0
        local.get 2
        i32.const 16
        i32.add
        i32.const 0
        i32.const 0
        call $fn_603
        i32.store offset=28
      end
      local.get 0
      i32.load8_u offset=22
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.const 0
        i32.const 2
        i32.const 16
        i32.const 77856
        i32.const 1
        i32.const 0
        i32.const 0
        local.get 1
        i32.load
        i32.load offset=52
        call_indirect (type 15)
        i32.store offset=4
      end
      local.get 0
      i32.load8_u offset=23
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.const 0
        i32.const 2
        i32.const 18
        i32.const 49961
        i32.const 1
        i32.const 0
        i32.const 0
        local.get 1
        i32.load
        i32.load offset=52
        call_indirect (type 15)
        i32.store offset=8
      end
      local.get 0
      i32.load8_u offset=24
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.const 0
        i32.const 2
        i32.const 16
        i32.const 77848
        i32.const 1
        i32.const 0
        i32.const 0
        local.get 1
        i32.load
        i32.load offset=52
        call_indirect (type 15)
        i32.store offset=12
      end
      local.get 0
      i32.load8_u offset=25
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.const 0
      i32.const 2
      i32.const 13
      i32.const 77836
      i32.const 1
      i32.const 7
      i32.const 0
      local.get 1
      i32.load
      i32.load offset=52
      call_indirect (type 15)
      i32.store offset=16
      local.get 0
      local.get 2
      i32.const 44
      i32.add
      i32.const 0
      i32.const 0
      call $fn_603
      i32.store offset=32
    end)
  ;; Function 1856
  (func $fn_1856 (type 4) (param i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 144
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 3
      i32.const 12
      i32.add
      local.get 1
      i32.load
      local.get 1
      i32.load offset=12
      local.get 2
      i32.load
      local.get 2
      i32.load offset=12
      call $fn_428
      local.tee 1
      i32.load8_u offset=1
      i32.const 1
      i32.shl
      local.get 1
      i32.load8_u
      i32.or
      local.get 1
      i32.load8_u offset=2
      i32.const 5
      i32.shl
      i32.or
      local.get 1
      i32.load8_u offset=3
      i32.const 2
      i32.shl
      i32.or
      local.get 1
      i32.load8_u offset=4
      i32.const 6
      i32.shl
      i32.or
      local.get 1
      i32.load8_u offset=5
      i32.const 3
      i32.shl
      i32.or
      local.get 1
      i32.load8_u offset=6
      i32.const 4
      i32.shl
      i32.or
      i32.const 255
      i32.and
      i32.eqz
      if  ;; label = @2
        i32.const 0
        local.set 2
        br 1 (;@1;)
      end
      i32.const 140
      call $allocate_or_abort_207
      local.tee 2
      i32.const 1
      i32.store offset=4
      local.get 2
      i32.const 1837824
      i32.store
      local.get 2
      i32.const 8
      i32.add
      local.get 1
      i32.const 132
      memory.copy
    end
    local.get 0
    local.get 2
    i32.store
    local.get 3
    i32.const 144
    i32.add
    global.set 0)
  ;; Function 1857
  ;; Public source: GrFragmentProcessor::ColorMatrix(std::__2::unique_ptr<GrFragmentProcessor, std::__2::default_delete<GrFragmentProcessor>>, float const*, bool, bool, bool) | src/gpu/ganesh/GrFragmentProcessor.cpp | match: likely
  (func $fn_1857 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 5
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        i32.const 1868504
        i32.atomic.load8_u
        i32.const 1
        i32.and
        br_if 0 (;@2;)
        i32.const 1868504
        call $fn_215
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        i32.const 0
        i32.store8 offset=14
        local.get 5
        i32.const 0
        i32.store8 offset=23
        local.get 5
        i32.const 0
        i32.store16 offset=12
        local.get 5
        i32.const 0
        i32.store8 offset=39
        local.get 5
        i64.const 0
        i64.store offset=15 align=1
        local.get 5
        local.get 5
        i32.load offset=19 align=1
        i32.store offset=32 align=1
        local.get 5
        i32.const 0
        i32.store16 offset=37 align=1
        local.get 5
        i32.const 0
        i32.store8 offset=24
        local.get 5
        local.get 5
        i64.load offset=12 align=2
        i64.store offset=25 align=1
        local.get 5
        i64.const 0
        i64.store offset=40
        local.get 5
        i32.const 1
        i32.store8 offset=36
        local.get 5
        i32.const 56
        i32.add
        local.get 5
        i32.const 52
        i32.add
        i32.const 3776
        call $fn_236
        local.tee 6
        local.get 5
        i32.const 24
        i32.add
        call $fn_720
        local.get 6
        call $fn_209
        drop
        local.get 5
        i32.load offset=56
        local.tee 7
        i32.eqz
        br_if 1 (;@1;)
        local.get 5
        i32.const 0
        i32.store offset=56
        local.get 5
        i32.const 60
        i32.add
        call $fn_209
        drop
        block  ;; label = @3
          local.get 5
          i32.load offset=56
          local.tee 6
          i32.eqz
          br_if 0 (;@3;)
          local.get 6
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 6
          local.get 6
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        i32.const 1868500
        local.get 7
        i32.store
        i32.const 1868504
        i32.const 257
        i32.store16 align=1
      end
      local.get 1
      f32.load offset=76
      local.set 8
      local.get 1
      f32.load offset=56
      local.set 9
      local.get 1
      f32.load offset=36
      local.set 10
      local.get 1
      f32.load offset=16
      local.set 11
      local.get 1
      f32.load offset=72
      local.set 12
      local.get 1
      f32.load offset=68
      local.set 13
      local.get 1
      f32.load offset=64
      local.set 14
      local.get 1
      f32.load offset=60
      local.set 15
      local.get 1
      f32.load offset=52
      local.set 16
      local.get 1
      f32.load offset=48
      local.set 17
      local.get 1
      f32.load offset=44
      local.set 18
      local.get 1
      f32.load offset=40
      local.set 19
      local.get 1
      f32.load offset=32
      local.set 20
      local.get 1
      f32.load offset=28
      local.set 21
      local.get 1
      f32.load offset=24
      local.set 22
      local.get 1
      f32.load offset=20
      local.set 23
      local.get 1
      f32.load offset=12
      local.set 24
      local.get 1
      f32.load offset=8
      local.set 25
      local.get 1
      f32.load offset=4
      local.set 26
      local.get 1
      f32.load
      local.set 27
      i32.const 1868500
      i32.load
      local.tee 1
      call $fn_361
      local.get 1
      i32.load offset=40
      local.get 1
      i32.load offset=36
      i32.sub
      i32.const 24
      i32.div_s
      i32.add
      call $fn_432
      local.get 1
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
      local.get 5
      local.get 1
      i32.store offset=24
      local.get 5
      i32.const 24
      i32.add
      i32.const 25740
      i32.const 0
      call $fn_447
      local.set 1
      block  ;; label = @2
        local.get 5
        i32.load offset=24
        local.tee 6
        i32.eqz
        br_if 0 (;@2;)
        local.get 6
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 6
        local.get 6
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      local.get 1
      local.get 8
      f32.store offset=148 align=1
      local.get 1
      local.get 9
      f32.store offset=144 align=1
      local.get 1
      local.get 10
      f32.store offset=140 align=1
      local.get 1
      local.get 11
      f32.store offset=136 align=1
      local.get 1
      local.get 12
      f32.store offset=132 align=1
      local.get 1
      local.get 16
      f32.store offset=128 align=1
      local.get 1
      local.get 20
      f32.store offset=124 align=1
      local.get 1
      local.get 24
      f32.store offset=120 align=1
      local.get 1
      local.get 13
      f32.store offset=116 align=1
      local.get 1
      local.get 17
      f32.store offset=112 align=1
      local.get 1
      local.get 21
      f32.store offset=108 align=1
      local.get 1
      local.get 25
      f32.store offset=104 align=1
      local.get 1
      local.get 14
      f32.store offset=100 align=1
      local.get 1
      local.get 18
      f32.store offset=96 align=1
      local.get 1
      local.get 22
      f32.store offset=92 align=1
      local.get 1
      local.get 26
      f32.store offset=88 align=1
      local.get 1
      local.get 15
      f32.store offset=84 align=1
      local.get 1
      local.get 19
      f32.store offset=80 align=1
      local.get 1
      local.get 23
      f32.store offset=76 align=1
      local.get 1
      local.get 27
      f32.store offset=72 align=1
      local.get 1
      i32.load offset=52
      local.get 1
      i32.const 72
      i32.add
      i32.add
      local.tee 6
      i32.const 1
      i32.store8 offset=2
      local.get 1
      local.get 2
      i32.store offset=152 align=1
      local.get 6
      i32.const 1
      i32.store8 offset=3
      local.get 1
      local.get 3
      i32.store offset=156 align=1
      local.get 6
      i32.const 1
      i32.store8 offset=4
      local.get 1
      local.get 4
      i32.store offset=160 align=1
      local.get 0
      if  ;; label = @2
        local.get 1
        local.get 0
        call $fn_1164
      end
      local.get 5
      i32.const -64
      i32.sub
      global.set 0
      local.get 1
      return
    end
    local.get 5
    i32.const 219
    i32.store offset=4
    local.get 5
    i32.const 56062
    i32.store
    local.get 5
    local.get 5
    i32.load offset=60
    i32.const 8
    i32.add
    i32.store offset=8
    i32.const 121689
    local.get 5
    call $fn_231
    unreachable)
  ;; Function 1858
  ;; Public source: GrFragmentProcessor::visitWithImpls(std::__2::function<void (GrFragmentProcessor const&, GrFragmentProcessor::ProgramImpl&)> const&, GrFragmentProcessor::ProgramImpl&) const | src/gpu/ganesh/GrFragmentProcessor.cpp | match: exact
  (func $fn_1858 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32)
    block  ;; label = @1
      local.get 1
      i32.load offset=16
      local.tee 3
      if  ;; label = @2
        local.get 3
        local.get 0
        local.get 2
        local.get 3
        i32.load
        i32.load offset=24
        call_indirect (type 4)
        local.get 0
        i32.load offset=20
        local.tee 4
        i32.const 0
        i32.gt_s
        if  ;; label = @3
          i32.const 0
          local.set 3
          loop  ;; label = @4
            local.get 3
            i32.const 2
            i32.shl
            local.tee 5
            local.get 0
            i32.load offset=16
            i32.add
            i32.load
            local.tee 6
            if  ;; label = @5
              local.get 3
              local.get 2
              i32.load offset=12
              i32.ge_s
              br_if 4 (;@1;)
              local.get 6
              local.get 1
              local.get 2
              i32.load offset=8
              local.get 5
              i32.add
              i32.load
              call $fn_1858
              local.get 0
              i32.load offset=20
              local.set 4
            end
            local.get 3
            i32.const 1
            i32.add
            local.tee 3
            local.get 4
            i32.lt_s
            br_if 0 (;@4;)
          end
        end
        return
      end
      call $fn_237
    end
    unreachable)
  ;; Function 1859
  ;; Public source: GrGLSLShaderBuilder::appendColorGamutXform(SkString*, char const*, GrGLSLColorSpaceXformHelper*) | src/gpu/ganesh/glsl/GrGLSLShaderBuilder.cpp | match: close
  (func $fn_1859 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 272
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          if  ;; label = @4
            local.get 3
            i32.load8_u offset=20
            local.get 3
            i32.load8_u offset=21
            i32.const 1
            i32.shl
            i32.or
            local.get 3
            i32.load8_u offset=22
            i32.const 5
            i32.shl
            i32.or
            local.get 3
            i32.load8_u offset=23
            i32.const 2
            i32.shl
            i32.or
            local.get 3
            i32.load8_u offset=24
            i32.const 6
            i32.shl
            i32.or
            local.get 3
            i32.load8_u offset=25
            i32.const 3
            i32.shl
            i32.or
            local.get 3
            i32.load8_u offset=26
            i32.const 4
            i32.shl
            i32.or
            i32.const 255
            i32.and
            br_if 1 (;@3;)
          end
          local.get 1
          local.get 2
          call $fn_382
          br 1 (;@2;)
        end
        local.get 4
        local.get 0
        i32.load offset=4
        local.tee 5
        local.get 5
        i32.load
        i32.load offset=12
        call_indirect (type 1)
        local.tee 8
        i32.store offset=260
        local.get 4
        i32.const 256
        i32.add
        local.tee 5
        i32.const 1853300
        i32.store
        local.get 5
        local.set 10
        local.get 3
        i32.load8_u offset=21
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 4
          i32.const 208
          i32.add
          local.tee 5
          local.get 0
          local.get 4
          i32.const 260
          i32.add
          i32.const 57652
          local.get 3
          i32.load
          local.get 3
          i32.load offset=28
          call $fn_3892
          local.get 10
          i32.load
          local.tee 9
          local.get 5
          i32.load
          local.tee 7
          i32.ne
          if  ;; label = @4
            local.get 10
            local.get 7
            i32.store
            local.get 5
            local.get 9
            i32.store
          end
          local.get 5
          call $fn_209
          drop
        end
        local.get 4
        i32.const 252
        i32.add
        local.tee 5
        i32.const 1853300
        i32.store
        local.get 5
        local.set 9
        local.get 3
        i32.load8_u offset=25
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 4
          i32.const 208
          i32.add
          local.tee 5
          local.get 0
          local.get 4
          i32.const 260
          i32.add
          i32.const 57645
          local.get 3
          i32.load offset=16
          local.get 3
          i32.load offset=32
          call $fn_3892
          local.get 9
          i32.load
          local.tee 7
          local.get 5
          i32.load
          local.tee 11
          i32.ne
          if  ;; label = @4
            local.get 9
            local.get 11
            i32.store
            local.get 5
            local.get 7
            i32.store
          end
          local.get 5
          call $fn_209
          drop
        end
        local.get 4
        i32.const 248
        i32.add
        local.tee 5
        i32.const 1853300
        i32.store
        local.get 5
        local.set 11
        local.get 3
        i32.load8_u offset=22
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 4
          i32.const 208
          i32.add
          local.tee 5
          local.get 0
          local.get 4
          i32.const 260
          i32.add
          i32.const 57636
          local.get 3
          i32.load offset=4
          call $fn_3891
          local.get 11
          i32.load
          local.tee 7
          local.get 5
          i32.load
          local.tee 12
          i32.ne
          if  ;; label = @4
            local.get 11
            local.get 12
            i32.store
            local.get 5
            local.get 7
            i32.store
          end
          local.get 5
          call $fn_209
          drop
        end
        local.get 4
        i32.const 244
        i32.add
        local.tee 5
        i32.const 1853300
        i32.store
        local.get 5
        local.set 12
        local.get 3
        i32.load8_u offset=24
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 4
          i32.const 208
          i32.add
          local.tee 5
          local.get 0
          local.get 4
          i32.const 260
          i32.add
          i32.const 57627
          local.get 3
          i32.load offset=12
          call $fn_3891
          local.get 12
          i32.load
          local.tee 7
          local.get 5
          i32.load
          local.tee 6
          i32.ne
          if  ;; label = @4
            local.get 12
            local.get 6
            i32.store
            local.get 5
            local.get 7
            i32.store
          end
          local.get 5
          call $fn_209
          drop
        end
        local.get 4
        i32.const 240
        i32.add
        local.tee 5
        i32.const 1853300
        i32.store
        local.get 5
        local.set 7
        local.get 3
        i32.load8_u offset=23
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 4
          i32.const 264
          i32.add
          local.tee 5
          i32.const 39168
          call $fn_236
          local.set 6
          local.get 4
          i64.const 0
          i64.store offset=212 align=4
          local.get 4
          i32.const 16
          i32.store8 offset=208
          local.get 4
          i32.const 208
          i32.add
          local.tee 13
          i32.const 12
          i32.or
          local.tee 14
          local.get 6
          call $fn_234
          drop
          local.get 4
          i32.const 224
          i32.add
          local.tee 15
          i32.const 1853300
          i32.store
          local.get 4
          i32.const 228
          i32.add
          local.tee 16
          i32.const 1853300
          i32.store
          local.get 6
          call $fn_209
          drop
          local.get 8
          local.get 3
          i32.load offset=8
          local.get 8
          i32.load
          i32.load offset=12
          call_indirect (type 3)
          local.set 6
          local.get 4
          i32.const 204
          i32.add
          local.tee 8
          i32.const 1853300
          i32.store
          local.get 4
          local.get 6
          i32.store offset=192
          local.get 8
          i32.const 97746
          local.get 4
          i32.const 192
          i32.add
          call $fn_291
          local.get 8
          i32.const 84633
          call $fn_224
          local.get 5
          local.get 0
          i32.load offset=4
          i32.const 0
          i32.const 49872
          i32.const 1
          call $fn_995
          local.get 7
          i32.load
          local.tee 6
          local.get 5
          i32.load
          local.tee 17
          i32.ne
          if  ;; label = @4
            local.get 7
            local.get 17
            i32.store
            local.get 5
            local.get 6
            i32.store
          end
          local.get 5
          call $fn_209
          drop
          local.get 8
          i32.load
          local.set 5
          local.get 7
          i32.load
          local.set 6
          local.get 4
          i32.const 1
          i32.store offset=268
          local.get 4
          local.get 13
          i32.store offset=264
          local.get 4
          local.get 4
          i64.load offset=264 align=4
          i64.store offset=184
          local.get 0
          i32.const 16
          local.get 6
          i32.const 8
          i32.add
          local.get 4
          i32.const 184
          i32.add
          call $fn_1860
          local.get 0
          i32.load offset=88
          i32.const 7
          i32.le_s
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=84
          local.get 4
          local.get 5
          i32.const 8
          i32.add
          i32.store offset=176
          i32.const 28
          i32.add
          i32.const 126292
          local.get 4
          i32.const 176
          i32.add
          call $fn_291
          local.get 8
          call $fn_209
          drop
          local.get 16
          call $fn_209
          drop
          local.get 15
          call $fn_209
          drop
          local.get 14
          call $fn_209
          drop
        end
        local.get 4
        i32.const 264
        i32.add
        i32.const 39168
        call $fn_236
        local.set 5
        local.get 4
        i64.const 0
        i64.store offset=212 align=4
        local.get 4
        i32.const 16
        i32.store8 offset=208
        local.get 4
        i32.const 208
        i32.add
        i32.const 12
        i32.or
        local.get 5
        call $fn_234
        drop
        local.get 4
        i32.const 224
        i32.add
        i32.const 1853300
        i32.store
        local.get 4
        i32.const 228
        i32.add
        i32.const 1853300
        i32.store
        local.get 5
        call $fn_209
        drop
        local.get 4
        i32.const 204
        i32.add
        local.tee 5
        i32.const 1853300
        i32.store
        local.get 3
        i32.load8_u offset=20
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 5
          i32.const 95003
          call $fn_224
        end
        local.get 3
        i32.load8_u offset=21
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 4
          local.get 10
          i32.load
          i32.const 8
          i32.add
          i32.store offset=160
          local.get 5
          i32.const 95453
          local.get 4
          i32.const 160
          i32.add
          call $fn_291
          local.get 4
          local.get 10
          i32.load
          i32.const 8
          i32.add
          i32.store offset=144
          local.get 5
          i32.const 96738
          local.get 4
          i32.const 144
          i32.add
          call $fn_291
          local.get 4
          local.get 10
          i32.load
          i32.const 8
          i32.add
          i32.store offset=128
          local.get 5
          i32.const 97811
          local.get 4
          i32.const 128
          i32.add
          call $fn_291
        end
        local.get 3
        i32.load8_u offset=22
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 4
          local.get 11
          i32.load
          i32.const 8
          i32.add
          i32.store offset=112
          local.get 5
          i32.const 97719
          local.get 4
          i32.const 112
          i32.add
          call $fn_291
        end
        local.get 3
        i32.load8_u offset=23
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 4
          local.get 7
          i32.load
          i32.const 8
          i32.add
          i32.store offset=96
          local.get 5
          i32.const 94984
          local.get 4
          i32.const 96
          i32.add
          call $fn_291
        end
        local.get 3
        i32.load8_u offset=24
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 4
          local.get 12
          i32.load
          i32.const 8
          i32.add
          i32.store offset=80
          local.get 5
          i32.const 97719
          local.get 4
          i32.const 80
          i32.add
          call $fn_291
        end
        local.get 3
        i32.load8_u offset=25
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 4
          local.get 9
          i32.load
          i32.const 8
          i32.add
          i32.store offset=64
          local.get 5
          i32.const 95453
          local.get 4
          i32.const -64
          i32.sub
          call $fn_291
          local.get 4
          local.get 9
          i32.load
          i32.const 8
          i32.add
          i32.store offset=48
          local.get 5
          i32.const 96738
          local.get 4
          i32.const 48
          i32.add
          call $fn_291
          local.get 4
          local.get 9
          i32.load
          i32.const 8
          i32.add
          i32.store offset=32
          local.get 5
          i32.const 97811
          local.get 4
          i32.const 32
          i32.add
          call $fn_291
        end
        local.get 3
        i32.load8_u offset=26
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 5
          i32.const 86651
          call $fn_224
        end
        local.get 5
        i32.const 95053
        call $fn_224
        local.get 4
        i32.const 200
        i32.add
        local.tee 3
        local.get 0
        i32.load offset=4
        i32.const 0
        i32.const 49884
        i32.const 1
        call $fn_995
        local.get 5
        i32.load
        local.set 8
        local.get 4
        i32.load offset=200
        local.set 6
        local.get 4
        i32.const 1
        i32.store offset=268
        local.get 4
        local.get 4
        i32.const 208
        i32.add
        local.tee 13
        i32.store offset=264
        local.get 4
        local.get 4
        i64.load offset=264 align=4
        i64.store offset=24
        local.get 0
        i32.const 23
        local.get 6
        i32.const 8
        i32.add
        local.get 4
        i32.const 24
        i32.add
        call $fn_1860
        local.get 0
        i32.load offset=88
        i32.const 7
        i32.le_s
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=84
        local.get 4
        local.get 8
        i32.const 8
        i32.add
        i32.store offset=16
        i32.const 28
        i32.add
        i32.const 126292
        local.get 4
        i32.const 16
        i32.add
        call $fn_291
        local.get 4
        local.get 2
        i32.store offset=4
        local.get 4
        local.get 4
        i32.load offset=200
        i32.const 8
        i32.add
        i32.store
        local.get 1
        i32.const 109089
        local.get 4
        call $fn_291
        local.get 3
        call $fn_209
        drop
        local.get 5
        call $fn_209
        drop
        local.get 4
        i32.const 228
        i32.add
        call $fn_209
        drop
        local.get 4
        i32.const 224
        i32.add
        call $fn_209
        drop
        local.get 13
        i32.const 12
        i32.or
        call $fn_209
        drop
        local.get 7
        call $fn_209
        drop
        local.get 12
        call $fn_209
        drop
        local.get 11
        call $fn_209
        drop
        local.get 9
        call $fn_209
        drop
        local.get 10
        call $fn_209
        drop
      end
      local.get 4
      i32.const 272
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 1860
  ;; Public source: GrGLSLShaderBuilder::appendFunctionDecl(SkSLType, char const*, SkSpan<GrShaderVar const, 4294967295ul>) | src/gpu/ganesh/glsl/GrGLSLShaderBuilder.cpp | match: close
  (func $fn_1860 (type 6) (param i32 i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=88
      i32.const 7
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=84
      local.get 1
      i32.const 41
      i32.ge_u
      if  ;; label = @2
        unreachable
      end
      local.get 1
      i32.const 2
      i32.shl
      i32.const 1835612
      i32.add
      i32.load
      local.set 1
      local.get 5
      local.get 2
      i32.store offset=4
      local.get 5
      local.get 1
      i32.store
      i32.const 28
      i32.add
      i32.const 111372
      local.get 5
      call $fn_291
      block  ;; label = @2
        local.get 3
        i32.load offset=4
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        i32.load
        local.set 2
        local.get 0
        i32.load offset=4
        local.tee 3
        local.get 3
        i32.load
        i32.load offset=8
        call_indirect (type 1)
        local.get 0
        i32.load offset=88
        i32.const 8
        i32.lt_s
        br_if 1 (;@1;)
        i32.load offset=12
        drop
        local.get 2
        local.get 0
        i32.load offset=84
        i32.const 28
        i32.add
        call $fn_598
        i32.const 1
        local.set 3
        local.get 1
        i32.const 1
        i32.eq
        br_if 0 (;@2;)
        loop  ;; label = @3
          local.get 0
          i32.load offset=88
          i32.const 7
          i32.le_s
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=84
          i32.const 28
          i32.add
          i32.const 115773
          call $fn_224
          local.get 0
          i32.load offset=4
          local.tee 4
          local.get 4
          i32.load
          i32.load offset=8
          call_indirect (type 1)
          local.get 0
          i32.load offset=88
          i32.const 7
          i32.le_s
          br_if 2 (;@1;)
          i32.load offset=12
          drop
          local.get 2
          local.get 3
          i32.const 24
          i32.mul
          i32.add
          local.get 0
          i32.load offset=84
          i32.const 28
          i32.add
          call $fn_598
          local.get 3
          i32.const 1
          i32.add
          local.tee 3
          local.get 1
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 0
      i32.load offset=88
      i32.const 7
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=84
      i32.const 28
      i32.add
      i32.const 111313
      call $fn_224
      local.get 5
      i32.const 16
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 1861
  ;; Public source: GrXPFactory::FromBlendMode(SkBlendMode) | src/gpu/ganesh/GrXferProcessor.cpp | match: exact
  (func $fn_1861 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 0
    i32.const 0
    call $fn_1497
    if  ;; label = @1
      local.get 0
      call $fn_2216
      return
    end
    local.get 0
    i32.const 15
    i32.sub
    local.tee 0
    i32.const 13
    i32.le_u
    if (result i32)  ;; label = @1
      local.get 0
      i32.const 2
      i32.shl
      i32.const 1836308
      i32.add
      i32.load
    else
      i32.const 0
    end)
  ;; Function 1862
  ;; Public source: skgpu::Swizzle::asString() const | src/gpu/Swizzle.cpp | match: exact
  (func $fn_1862 (type 2) (param i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.load16_u
      local.tee 1
      i32.const 15
      i32.and
      local.tee 3
      i32.const 6
      i32.ge_u
      br_if 0 (;@1;)
      local.get 2
      i64.const 54083862030194
      local.get 3
      i32.const 3
      i32.shl
      i64.extend_i32_u
      i64.shr_u
      i64.store8 offset=11
      local.get 1
      i32.const 4
      i32.shr_u
      i32.const 15
      i32.and
      local.tee 3
      i32.const 5
      i32.gt_u
      br_if 0 (;@1;)
      local.get 2
      i64.const 54083862030194
      local.get 3
      i32.const 3
      i32.shl
      i64.extend_i32_u
      i64.shr_u
      i64.store8 offset=12
      local.get 1
      i32.const 8
      i32.shr_u
      i32.const 15
      i32.and
      local.tee 3
      i32.const 5
      i32.gt_u
      br_if 0 (;@1;)
      local.get 2
      i64.const 54083862030194
      local.get 3
      i32.const 3
      i32.shl
      i64.extend_i32_u
      i64.shr_u
      i64.store8 offset=13
      local.get 1
      i32.const 24575
      i32.gt_u
      br_if 0 (;@1;)
      local.get 2
      i32.const 0
      i32.store8 offset=15
      local.get 2
      i64.const 54083862030194
      local.get 1
      i32.const 9
      i32.shr_u
      i32.const 56
      i32.and
      i64.extend_i32_u
      i64.shr_u
      i64.store8 offset=14
      local.get 0
      local.get 2
      i32.const 11
      i32.add
      call $fn_236
      drop
      local.get 2
      i32.const 16
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 1863
  (func $fn_1863 (type 18) (param i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i64)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 8
    global.set 0
    local.get 2
    i32.load
    local.tee 9
    if  ;; label = @1
      local.get 9
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 8
    local.get 9
    i32.store offset=40
    local.get 2
    i32.load offset=4
    local.set 9
    local.get 8
    local.get 7
    i64.load align=4
    local.tee 10
    i64.store offset=32
    local.get 8
    local.get 4
    v128.load align=4
    v128.store offset=16 align=8
    local.get 8
    local.get 10
    i64.store offset=8
    local.get 8
    i32.const 44
    i32.add
    local.get 1
    local.get 8
    i32.const 40
    i32.add
    local.get 9
    local.get 3
    local.get 8
    i32.const 16
    i32.add
    local.get 5
    local.get 6
    local.get 8
    i32.const 8
    i32.add
    i32.const 0
    i32.const 0
    call $fn_2738
    block  ;; label = @1
      local.get 8
      i32.load offset=40
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 2
    i32.load offset=4
    local.set 1
    local.get 8
    i32.load offset=44
    local.set 3
    local.get 0
    local.get 2
    i32.load16_u offset=8
    i32.store16 offset=8
    local.get 0
    local.get 1
    i32.store offset=4
    local.get 0
    local.get 3
    i32.store
    local.get 8
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 1864
  ;; Public source: GrSurfaceProxyView::operator==(GrSurfaceProxyView const&) const | src/gpu/ganesh/GrSurfaceProxyView.cpp | match: exact
  (func $fn_1864 (type 3) (param i32 i32) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.load
      i32.load offset=140
      local.get 1
      i32.load
      i32.load offset=140
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=4
      local.get 1
      i32.load offset=4
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load16_u offset=8
      local.get 1
      i32.load16_u offset=8
      i32.eq
      local.set 2
    end
    local.get 2)
  ;; Function 1865
  ;; Public source: GrGeometryProcessor::ProgramImpl::WriteOutputPosition(GrGLSLVertexBuilder*, GrGLSLUniformHandler*, GrShaderCaps const&, GrGeometryProcessor::ProgramImpl::GrGPArgs*, char const*, SkMatrix const&, GrResourceHandle<GrGLSLProgramDataManager::UniformHandleKind>*) | src/gpu/ganesh/GrGeometryProcessor.cpp | match: exact
  (func $fn_1865 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 7
    global.set 0
    local.get 7
    i32.const 28
    i32.add
    local.get 4
    call $fn_236
    local.set 4
    local.get 7
    i64.const 0
    i64.store offset=8 align=4
    local.get 7
    i32.const 14
    i32.store8 offset=4
    local.get 7
    i32.const 16
    i32.add
    local.get 4
    call $fn_234
    local.get 7
    i32.const 20
    i32.add
    local.tee 9
    i32.const 1853300
    i32.store
    local.get 7
    i32.const 24
    i32.add
    local.tee 10
    i32.const 1853300
    i32.store
    local.get 4
    call $fn_209
    drop
    local.get 0
    local.get 1
    local.get 2
    local.get 7
    i32.const 4
    i32.add
    local.get 5
    i32.const 25718
    local.get 3
    local.get 6
    call $fn_3910
    local.get 10
    call $fn_209
    drop
    local.get 9
    call $fn_209
    drop
    call $fn_209
    drop
    local.get 7
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 1866
  ;; Public source: GrGpu::submitToGpu(GrSubmitInfo const&) | src/gpu/ganesh/GrGpu.cpp | match: close
  ;; Direct callers in the API: pencil_surface_flush
  (func $fn_1866 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    local.get 0
    local.get 0
    i32.load
    i32.load offset=8
    call_indirect (type 1)
    local.tee 4
    if  ;; label = @1
      local.get 4
      call $fn_3925
    end
    local.get 0
    local.get 0
    i32.load
    i32.load offset=12
    call_indirect (type 1)
    local.tee 4
    if  ;; label = @1
      global.get 0
      i32.const -64
      i32.add
      local.tee 3
      global.set 0
      local.get 4
      i32.load offset=12
      local.tee 2
      local.get 4
      i32.load offset=8
      local.tee 5
      i32.ne
      if  ;; label = @2
        loop  ;; label = @3
          local.get 5
          local.get 6
          i32.const 2
          i32.shl
          local.tee 7
          i32.add
          i32.load
          local.tee 2
          i32.load offset=112
          if  ;; label = @4
            local.get 2
            local.get 2
            i32.load offset=156
            i32.const 4
            i32.ne
            local.get 2
            i32.load
            i32.load offset=64
            call_indirect (type 2)
            local.get 2
            i32.const 0
            i32.store offset=144
          end
          local.get 4
          i32.load offset=8
          local.get 7
          i32.add
          local.tee 2
          i32.load
          local.set 5
          local.get 2
          i32.const 0
          i32.store
          local.get 3
          local.get 5
          i32.store offset=60
          local.get 0
          local.get 3
          i32.const 60
          i32.add
          local.get 0
          i32.load
          i32.load offset=76
          call_indirect (type 2)
          block  ;; label = @4
            local.get 3
            i32.load offset=60
            local.tee 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 2
            call $fn_241
          end
          local.get 6
          i32.const 1
          i32.add
          local.tee 6
          local.get 4
          i32.load offset=12
          local.tee 2
          local.get 4
          i32.load offset=8
          local.tee 5
          i32.sub
          i32.const 2
          i32.shr_s
          i32.lt_u
          br_if 0 (;@3;)
        end
      end
      local.get 2
      local.get 5
      i32.ne
      if  ;; label = @2
        loop  ;; label = @3
          block  ;; label = @4
            local.get 2
            i32.const 4
            i32.sub
            local.tee 2
            i32.load
            local.tee 6
            i32.eqz
            br_if 0 (;@4;)
            local.get 6
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 6
            call $fn_241
          end
          local.get 2
          local.get 5
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 4
      local.get 5
      i32.store offset=12
      local.get 4
      i32.load8_u offset=32
      if  ;; label = @2
        i32.const 12
        call $allocate_or_abort_207
        local.tee 2
        local.get 4
        i32.store
        local.get 2
        local.get 4
        i32.load offset=36
        i32.store offset=4
        local.get 2
        local.get 4
        i64.load offset=48
        i64.store32 offset=8
        local.get 3
        i32.const 1
        i32.store8 offset=36
        local.get 3
        local.get 2
        i32.store offset=32
        local.get 3
        v128.const i32x4 0x00001aeb 0x00000000 0x00000000 0x00000000
        v128.store offset=16
        local.get 3
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=40 align=8
        local.get 3
        i32.const 0
        i32.store8 offset=12
        local.get 3
        i32.const 0
        i32.store8 offset=8
        local.get 0
        i32.load
        i32.load offset=64
        local.set 2
        local.get 3
        local.get 3
        i64.load offset=8 align=4
        i64.store
        local.get 0
        local.get 3
        i32.const 16
        i32.add
        local.get 3
        local.get 2
        call_indirect (type 4)
        local.get 3
        i32.const 40
        i32.add
        local.set 2
        block  ;; label = @3
          local.get 3
          i32.load offset=28
          local.tee 5
          if  ;; label = @4
            local.get 3
            i32.load offset=32
            local.get 3
            i32.load8_u offset=36
            local.get 2
            local.get 5
            call_indirect (type 4)
            br 1 (;@3;)
          end
          local.get 3
          i32.load offset=20
          local.tee 5
          if  ;; label = @4
            local.get 3
            i32.load offset=32
            local.get 2
            local.get 5
            call_indirect (type 2)
            br 1 (;@3;)
          end
          local.get 3
          i32.load offset=24
          local.tee 2
          if  ;; label = @4
            local.get 3
            i32.load offset=32
            local.get 3
            i32.load8_u offset=36
            local.get 2
            call_indirect (type 2)
            br 1 (;@3;)
          end
          local.get 3
          i32.load offset=16
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          i32.load offset=32
          local.get 2
          call_indirect (type 0)
        end
        local.get 4
        i32.const 0
        i32.store8 offset=32
      end
      local.get 3
      i32.const -64
      i32.sub
      global.set 0
    end
    local.get 0
    local.get 1
    local.get 0
    i32.load
    i32.load offset=232
    call_indirect (type 3)
    local.set 4
    local.get 0
    i32.load offset=56
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      i32.const 0
      local.set 1
      loop  ;; label = @2
        local.get 0
        i32.load offset=52
        local.get 1
        i32.const 3
        i32.shl
        i32.add
        local.tee 3
        i32.load offset=4
        local.get 4
        local.get 3
        i32.load
        call_indirect (type 2)
        local.get 1
        i32.const 1
        i32.add
        local.tee 1
        local.get 0
        i32.load offset=56
        i32.lt_s
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.const 0
    i32.store offset=56
    local.get 0
    local.get 0
    i32.load
    i32.load offset=236
    call_indirect (type 0)
    local.get 0
    i32.const 0
    i32.store offset=68
    local.get 4)
  ;; Function 1867
  (func $fn_1867 (type 9) (param i32 i32 i32 i32 i32)
    (local i32)
    local.get 1
    i32.load offset=12
    local.tee 5
    if  ;; label = @1
      local.get 1
      local.get 5
      local.get 1
      i32.load
      i32.load offset=152
      call_indirect (type 2)
      local.get 1
      i32.const 0
      i32.store offset=12
    end
    block  ;; label = @1
      local.get 3
      i32.const 3
      i32.sub
      i32.const 1
      i32.gt_u
      br_if 0 (;@1;)
      local.get 4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.const 0
      i32.store
      return
    end
    local.get 0
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 1
    i32.load
    i32.load offset=188
    call_indirect (type 9)
    block  ;; label = @1
      local.get 0
      i32.load
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=8
      i32.load8_u offset=16
      i32.const 16
      i32.and
      br_if 0 (;@1;)
      local.get 0
      call $fn_3701
    end)
  ;; Function 1868
  ;; Public source: GrBackendRenderTarget::getBackendFormat() const | src/gpu/ganesh/GrBackendSurface.cpp | match: exact
  ;; Direct call path from pencil_make_onscreen_gl_surface
  ;; Direct callers in the API: pencil_make_onscreen_gl_surface
  (func $via_make_onscreen_gl_surface_1868 (type 2) (param i32 i32)
    local.get 1
    i32.load8_u
    i32.eqz
    if  ;; label = @1
      local.get 0
      i32.const 0
      i32.store8 offset=96
      local.get 0
      i64.const 5
      i64.store offset=88
      local.get 0
      i32.const 0
      i32.store8 offset=80
      return
    end
    local.get 0
    local.get 1
    i32.const 24
    i32.add
    local.get 1
    i32.load offset=24
    i32.load offset=8
    call_indirect (type 2))
  ;; Function 1869
  ;; Direct callers in the API: pencil_gr_context_adopt_texture, pencil_surface_make_image_from_texture
  (func $fn_1869 (type 0) (param i32)
    local.get 0
    i32.load8_u offset=216
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 0
      i32.const 40
      i32.add
      local.get 0
      i32.load offset=40
      i32.load
      call_indirect (type 1)
      drop
    end
    local.get 0
    i32.const 0
    i32.store8 offset=216
    local.get 0
    i32.load8_s offset=23
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 0
      i32.load offset=20
      drop
      local.get 0
      i32.load offset=12
      call $free
    end)
  ;; Function 1870
  ;; Public source: SkChopCubicAtHalf(SkPoint const*, SkPoint*) | src/core/SkGeometry.cpp | match: exact
  (func $fn_1870 (type 2) (param i32 i32)
    (local f32 f32 f32 f32 f32 f32 f32 i32 i32 i32)
    local.get 0
    f32.load offset=8 align=1
    local.set 3
    local.get 0
    f32.load offset=12 align=1
    local.set 4
    local.get 0
    f32.load offset=16 align=1
    local.set 5
    local.get 0
    f32.load offset=20 align=1
    local.set 6
    local.get 0
    i32.load align=1
    local.set 9
    local.get 0
    i32.load offset=4 align=1
    local.set 10
    local.get 1
    local.get 0
    i32.load offset=24 align=1
    local.tee 11
    i64.extend_i32_u
    local.get 0
    i32.load offset=28 align=1
    local.tee 0
    i64.extend_i32_u
    i64.const 32
    i64.shl
    i64.or
    i64.store offset=48 align=4
    local.get 1
    local.get 9
    i64.extend_i32_u
    local.get 10
    i64.extend_i32_u
    i64.const 32
    i64.shl
    i64.or
    i64.store align=4
    local.get 1
    local.get 5
    local.get 11
    f32.reinterpret_i32
    local.get 5
    f32.sub
    f32.const 0x1p-1 (;=0.5;)
    f32.mul
    f32.add
    local.tee 7
    i32.reinterpret_f32
    i64.extend_i32_u
    local.get 6
    local.get 0
    f32.reinterpret_i32
    local.get 6
    f32.sub
    f32.const 0x1p-1 (;=0.5;)
    f32.mul
    f32.add
    local.tee 8
    i32.reinterpret_f32
    i64.extend_i32_u
    i64.const 32
    i64.shl
    i64.or
    i64.store offset=40 align=4
    local.get 1
    local.get 4
    local.get 10
    f32.reinterpret_i32
    local.tee 2
    f32.sub
    f32.const 0x1p-1 (;=0.5;)
    f32.mul
    local.get 2
    f32.add
    local.tee 2
    f32x4.splat
    local.get 2
    local.get 4
    local.get 6
    local.get 4
    f32.sub
    f32.const 0x1p-1 (;=0.5;)
    f32.mul
    f32.add
    local.tee 4
    local.get 2
    f32.sub
    f32.const 0x1p-1 (;=0.5;)
    f32.mul
    f32.add
    local.tee 6
    f32x4.replace_lane 2
    i32.const 32
    i64x2.shl
    local.get 3
    local.get 9
    f32.reinterpret_i32
    local.tee 2
    f32.sub
    f32.const 0x1p-1 (;=0.5;)
    f32.mul
    local.get 2
    f32.add
    local.tee 2
    f32x4.splat
    local.get 2
    local.get 3
    local.get 5
    local.get 3
    f32.sub
    f32.const 0x1p-1 (;=0.5;)
    f32.mul
    f32.add
    local.tee 3
    local.get 2
    f32.sub
    f32.const 0x1p-1 (;=0.5;)
    f32.mul
    f32.add
    local.tee 5
    f32x4.replace_lane 1
    i64x2.extend_low_i32x4_u
    v128.or
    v128.store offset=8 align=4
    local.get 1
    local.get 6
    local.get 4
    local.get 8
    local.get 4
    f32.sub
    f32.const 0x1p-1 (;=0.5;)
    f32.mul
    f32.add
    local.tee 4
    local.get 6
    f32.sub
    f32.const 0x1p-1 (;=0.5;)
    f32.mul
    f32.add
    f32x4.splat
    local.get 4
    f32x4.replace_lane 2
    i32.const 32
    i64x2.shl
    local.get 5
    local.get 3
    local.get 7
    local.get 3
    f32.sub
    f32.const 0x1p-1 (;=0.5;)
    f32.mul
    f32.add
    local.tee 3
    local.get 5
    f32.sub
    f32.const 0x1p-1 (;=0.5;)
    f32.mul
    f32.add
    f32x4.splat
    local.get 3
    f32x4.replace_lane 1
    i64x2.extend_low_i32x4_u
    v128.or
    v128.store offset=24 align=4)
  ;; Function 1871
  ;; Public source: SkPDFDevice::makeResourceDict() | src/pdf/SkPDFDevice.cpp | match: close
  (func $fn_1871 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 1
    global.set 0
    local.get 1
    i32.const 36
    i32.add
    local.tee 2
    local.get 0
    i32.const 2148
    i32.add
    call $fn_2233
    local.get 1
    i32.const 24
    i32.add
    local.tee 3
    local.get 0
    i32.const 2172
    i32.add
    call $fn_2233
    local.get 1
    i32.const 12
    i32.add
    local.tee 4
    local.get 0
    i32.const 2160
    i32.add
    call $fn_2233
    local.get 1
    local.get 0
    i32.const 2184
    i32.add
    call $fn_2233
    local.get 2
    local.get 3
    local.get 4
    local.get 1
    call $fn_4216
    local.get 1
    i32.load
    local.tee 0
    if  ;; label = @1
      local.get 1
      local.get 0
      i32.store offset=4
      local.get 1
      i32.load offset=8
      drop
      local.get 0
      call $free
    end
    local.get 1
    i32.load offset=12
    local.tee 0
    if  ;; label = @1
      local.get 1
      local.get 0
      i32.store offset=16
      local.get 1
      i32.load offset=20
      drop
      local.get 0
      call $free
    end
    local.get 1
    i32.load offset=24
    local.tee 0
    if  ;; label = @1
      local.get 1
      local.get 0
      i32.store offset=28
      local.get 1
      i32.load offset=32
      drop
      local.get 0
      call $free
    end
    local.get 1
    i32.load offset=36
    local.tee 0
    if  ;; label = @1
      local.get 1
      local.get 0
      i32.store offset=40
      local.get 1
      i32.load offset=44
      drop
      local.get 0
      call $free
    end
    local.get 1
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 1872
  ;; Public source: SkPDFDevice::content() | src/pdf/SkPDFDevice.cpp | match: likely
  (func $fn_1872 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 v128 v128 i64)
    global.get 0
    i32.const 128
    i32.sub
    local.tee 1
    global.set 0
    local.get 0
    i32.load offset=2480
    if  ;; label = @1
      local.get 0
      i32.const 2260
      i32.add
      call $fn_2855
      local.get 1
      i32.const 908668
      i64.load align=4
      i64.store offset=120
      local.get 1
      i32.const 908652
      v128.load align=4
      v128.store offset=104 align=8
      local.get 1
      i32.const 908636
      v128.load align=4
      v128.store offset=88 align=8
      local.get 1
      i32.const 908668
      i64.load align=4
      i64.store offset=80
      local.get 1
      i32.const -64
      i32.sub
      i32.const 908652
      v128.load align=4
      v128.store align=8
      local.get 1
      i32.const 908636
      v128.load align=4
      v128.store offset=48 align=8
      local.get 1
      i32.const 908668
      i64.load align=4
      i64.store offset=40
      local.get 1
      i32.const 908652
      v128.load align=4
      v128.store offset=24 align=8
      local.get 1
      i32.const 908636
      v128.load align=4
      v128.store offset=8 align=8
      local.get 1
      v128.load offset=104 align=8
      local.set 6
      local.get 1
      i64.load offset=120
      local.set 8
      local.get 1
      v128.load offset=88 align=8
      local.set 7
      local.get 0
      i32.const 2
      i32.store offset=2300
      local.get 0
      v128.const i32x4 0x7fc00000 0x7fc00000 0x7fc00000 0x7fc00000
      v128.store offset=2304 align=4
      local.get 0
      i32.const -1
      i32.store offset=2328
      local.get 0
      i64.const -3229614080
      i64.store offset=2320 align=4
      local.get 0
      i32.const 2292
      i32.add
      local.get 8
      i64.store align=4
      local.get 0
      i32.const 2276
      i32.add
      local.get 6
      v128.store align=4
      local.get 0
      local.get 7
      v128.store offset=2260 align=4
      local.get 0
      local.get 1
      i64.load offset=48
      i64.store offset=2332 align=4
      local.get 0
      i32.const 2340
      i32.add
      local.get 1
      v128.load offset=56 align=8
      v128.store align=4
      local.get 0
      i32.const 2356
      i32.add
      local.get 1
      v128.load offset=72 align=8
      v128.store align=4
      local.get 0
      i32.const -1
      i32.store offset=2400
      local.get 0
      i64.const -3229614080
      i64.store offset=2392 align=4
      local.get 0
      v128.const i32x4 0x7fc00000 0x7fc00000 0x7fc00000 0x7fc00000
      v128.store offset=2376 align=4
      local.get 0
      i32.const 2
      i32.store offset=2372
      local.get 0
      i32.const 2436
      i32.add
      local.get 1
      i64.load offset=40
      i64.store align=4
      local.get 0
      local.get 1
      v128.load offset=8 align=8
      v128.store offset=2404 align=4
      local.get 0
      i32.const 2420
      i32.add
      local.get 1
      v128.load offset=24 align=8
      v128.store align=4
      local.get 0
      i64.const 4294967295
      i64.store offset=2472 align=4
      local.get 0
      i64.const -3229614080
      i64.store offset=2464 align=4
      local.get 0
      i32.const 0
      i32.store offset=2480
      local.get 0
      v128.const i32x4 0x7fc00000 0x7fc00000 0x7fc00000 0x7fc00000
      v128.store offset=2448 align=4
      local.get 0
      i32.const 2
      i32.store offset=2444
    end
    block  ;; label = @1
      local.get 0
      i32.const 2224
      i32.add
      local.tee 4
      local.tee 3
      i32.load offset=8
      local.tee 2
      if (result i32)  ;; label = @2
        local.get 2
        i32.load offset=4
        local.get 3
        i32.load offset=12
        local.get 2
        i32.sub
        i32.add
        i32.const 12
        i32.sub
      else
        i32.const 0
      end
      i32.eqz
      if  ;; label = @2
        i32.const 12
        call $allocate_or_abort_207
        local.set 0
        global.get 0
        i32.const 16
        i32.sub
        local.tee 3
        global.set 0
        local.get 0
        i32.const 0
        i32.store offset=4
        local.get 0
        i32.const 908796
        i32.store
        local.get 3
        i32.const 12
        i32.add
        call $fn_717
        local.get 3
        i32.load offset=12
        local.set 4
        local.get 3
        i32.const 0
        i32.store offset=12
        local.get 0
        i32.load offset=4
        local.set 2
        local.get 0
        local.get 4
        i32.store offset=4
        block  ;; label = @3
          local.get 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.const -1
          i32.atomic.rmw.add
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 2
            i32.load offset=4
            local.tee 4
            if  ;; label = @5
              local.get 2
              i32.load offset=12
              local.get 2
              i32.load offset=8
              local.get 4
              call_indirect (type 2)
            end
            local.get 2
            call $free
          end
          local.get 3
          i32.load offset=12
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.const -1
          i32.atomic.rmw.add
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 2
          i32.load offset=4
          local.tee 4
          if  ;; label = @4
            local.get 2
            i32.load offset=12
            local.get 2
            i32.load offset=8
            local.get 4
            call_indirect (type 2)
          end
          local.get 2
          call $free
        end
        local.get 0
        i32.const 0
        i32.store offset=8
        local.get 3
        i32.const 16
        i32.add
        global.set 0
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=2216
      local.set 5
      local.get 0
      i32.const 0
      i32.store offset=2216
      local.get 0
      i32.const 2196
      i32.add
      call $fn_1623
      local.get 1
      i32.const 0
      i32.store offset=100
      local.get 1
      i64.const 0
      i64.store offset=92 align=4
      local.get 1
      i32.const 908872
      i32.store offset=88
      local.get 0
      i32.const 2108
      i32.add
      local.set 2
      local.get 0
      i32.load offset=2144
      local.tee 3
      i32.const 128
      i32.and
      if  ;; label = @2
        local.get 0
        local.get 2
        call $fn_252
        local.tee 3
        i32.store offset=2144
      end
      local.get 3
      i32.const 15
      i32.and
      if  ;; label = @2
        local.get 2
        local.get 1
        i32.const 88
        i32.add
        call $fn_4210
      end
      local.get 0
      i32.load8_u offset=2256
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 1
        i32.const 88
        i32.add
        i32.const 117299
        i32.const 2
        local.get 1
        i32.load offset=88
        i32.load offset=8
        call_indirect (type 5)
        drop
      end
      local.get 4
      local.get 1
      i32.const 88
      i32.add
      local.tee 2
      call $fn_5312
      local.get 0
      i32.load8_u offset=2256
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 2
        i32.const 118375
        i32.const 2
        local.get 1
        i32.load offset=88
        i32.load offset=8
        call_indirect (type 5)
        drop
      end
      local.get 0
      local.get 5
      i32.store offset=2216
      local.get 0
      i32.const 0
      i32.store8 offset=2256
      local.get 1
      i32.const 88
      i32.add
      local.tee 2
      call $fn_1516
      local.set 0
      local.get 2
      call $fn_341
      drop
    end
    local.get 1
    i32.const 128
    i32.add
    global.set 0
    local.get 0)
  ;; Function 1873
  (func $fn_1873 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    local.get 1
    i32.const 9
    i32.shr_u
    local.set 6
    local.get 2
    i32.load offset=32
    local.set 7
    block  ;; label = @1
      block (result i32)  ;; label = @2
        i32.const 0
        block (result i32)  ;; label = @3
          block  ;; label = @4
            local.get 2
            i32.load offset=28
            local.tee 3
            local.get 2
            i32.atomic.load offset=20
            local.tee 4
            i32.le_u
            br_if 0 (;@4;)
            local.get 7
            local.get 4
            i32.const 3
            i32.shl
            i32.add
            local.tee 4
            i32.load
            local.get 6
            i32.ne
            br_if 0 (;@4;)
            local.get 2
            i32.load offset=44
            local.get 4
            i32.load offset=4
            i32.const 72
            i32.mul
            i32.add
            br 1 (;@3;)
          end
          i32.const 0
          local.get 3
          i32.const 0
          i32.le_s
          br_if 1 (;@2;)
          drop
          local.get 3
          i32.const 1
          i32.sub
          local.set 3
          i32.const 0
          local.set 4
          block  ;; label = @4
            loop  ;; label = @5
              block  ;; label = @6
                local.get 7
                local.get 3
                local.get 4
                i32.add
                i32.const 1
                i32.shr_u
                local.tee 5
                i32.const 3
                i32.shl
                i32.add
                i32.load
                local.tee 8
                local.get 6
                i32.gt_s
                if  ;; label = @7
                  local.get 5
                  i32.const 1
                  i32.sub
                  local.set 3
                  br 1 (;@6;)
                end
                local.get 6
                local.get 8
                i32.eq
                br_if 2 (;@4;)
                local.get 5
                i32.const 1
                i32.add
                local.set 4
              end
              local.get 3
              local.get 4
              i32.ge_s
              br_if 0 (;@5;)
            end
            i32.const 0
            br 2 (;@2;)
          end
          local.get 2
          local.get 5
          i32.atomic.store offset=20
          local.get 2
          i32.load offset=44
          local.get 7
          local.get 5
          i32.const 3
          i32.shl
          i32.add
          i32.load offset=4
          i32.const 72
          i32.mul
          i32.add
        end
        local.tee 3
        i32.eqz
        br_if 0 (;@2;)
        drop
        local.get 3
        local.get 1
        i32.const 3
        i32.shr_u
        i32.const 56
        i32.and
        i32.add
        i64.load offset=8
        local.get 1
        i32.const 63
        i32.and
        i64.extend_i32_u
        i64.shr_u
        i32.wrap_i64
        i32.const 1
        i32.and
      end
      local.get 2
      i32.load8_u offset=48
      local.tee 4
      i32.ne
      br_if 0 (;@1;)
      local.get 2
      i32.const 12
      i32.add
      local.set 3
      block  ;; label = @2
        local.get 4
        if  ;; label = @3
          local.get 3
          local.get 1
          call $fn_265
          br 1 (;@2;)
        end
        local.get 1
        i32.const -1
        i32.eq
        br_if 0 (;@2;)
        local.get 3
        i32.load8_u
        i32.const 1
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.const -1
        i32.store offset=16
        local.get 3
        local.get 1
        call $fn_243
        local.tee 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        local.get 1
        i32.const 3
        i32.shr_u
        i32.const 56
        i32.and
        i32.add
        local.tee 4
        local.get 4
        i64.load offset=8
        i64.const 1
        local.get 1
        i32.const 63
        i32.and
        i64.extend_i32_u
        i64.shl
        i64.or
        i64.store offset=8
        local.get 3
        i32.const -1
        i32.store
      end
      block (result i32)  ;; label = @2
        local.get 0
        i32.load offset=4
        local.get 1
        i32.le_u
        if  ;; label = @3
          i32.const 1858944
          i32.const 810032
          i32.const 112
          memory.copy
          i32.const 1858944
          br 1 (;@2;)
        end
        local.get 0
        i32.load offset=8
        local.get 1
        i32.const 112
        i32.mul
        i32.add
      end
      local.tee 1
      i32.load offset=28
      local.tee 4
      local.get 1
      i32.load offset=24
      local.tee 3
      i32.const 12
      i32.mul
      i32.add
      local.set 6
      local.get 1
      i32.load offset=16
      local.tee 5
      local.get 1
      i32.load offset=12
      local.tee 1
      i32.const 12
      i32.mul
      i32.add
      local.set 7
      i32.const 810040
      i32.load
      local.set 8
      loop  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 5
              local.get 7
              i32.ne
              local.tee 9
              br_if 0 (;@5;)
              local.get 1
              br_if 0 (;@5;)
              local.get 4
              local.get 6
              i32.ne
              br_if 1 (;@4;)
              local.get 3
              br_if 1 (;@4;)
              br 4 (;@1;)
            end
            local.get 1
            br_if 1 (;@3;)
          end
          local.get 0
          local.get 4
          i32.const 810032
          local.get 3
          select
          i32.load offset=8
          local.get 2
          call $fn_1873
          local.get 3
          i32.eqz
          if  ;; label = @4
            loop  ;; label = @5
              local.get 9
              i32.eqz
              local.get 4
              local.get 6
              i32.eq
              i32.and
              br_if 4 (;@1;)
              local.get 0
              local.get 8
              local.get 2
              call $fn_1873
              br 0 (;@5;)
            end
            unreachable
          end
          local.get 4
          i32.const 12
          i32.add
          local.set 4
          local.get 3
          i32.const 1
          i32.sub
          local.set 3
          i32.const 0
          local.set 1
          br 1 (;@2;)
        end
        local.get 0
        local.get 5
        i32.load offset=8
        local.get 2
        call $fn_1873
        local.get 5
        i32.const 12
        i32.add
        local.set 5
        local.get 1
        i32.const 1
        i32.sub
        local.set 1
        br 0 (;@2;)
      end
      unreachable
    end)
  ;; Function 1874
  (func $fn_1874 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i64)
    local.get 0
    local.get 1
    i64.load align=4
    i64.store align=4
    local.get 0
    local.get 1
    i32.load offset=24
    i32.store offset=24
    local.get 0
    local.get 1
    i64.load offset=16 align=4
    i64.store offset=16 align=4
    local.get 0
    i32.const 8
    i32.add
    local.tee 8
    local.get 1
    i64.load offset=8 align=4
    local.tee 11
    i64.store align=4
    local.get 0
    local.get 3
    i32.store offset=32
    local.get 0
    local.get 2
    i32.store offset=28
    block  ;; label = @1
      local.get 11
      i32.wrap_i64
      local.tee 1
      i32.const 1
      i32.sub
      i32.const 1
      i32.gt_u
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 0
        i32.load offset=16
        local.get 0
        i32.load offset=12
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
        i32.ge_u
        br_if 1 (;@1;)
        local.get 0
        i32.load
        local.set 4
        local.get 0
        i32.load offset=28
        local.set 2
        block  ;; label = @3
          local.get 1
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 4
        i32.const 9
        i32.shr_u
        local.set 5
        local.get 2
        i32.load offset=32
        local.set 7
        block (result i32)  ;; label = @3
          i32.const 0
          block (result i32)  ;; label = @4
            block  ;; label = @5
              local.get 2
              i32.load offset=28
              local.tee 1
              local.get 2
              i32.atomic.load offset=20
              local.tee 3
              i32.le_u
              br_if 0 (;@5;)
              local.get 7
              local.get 3
              i32.const 3
              i32.shl
              i32.add
              local.tee 3
              i32.load
              local.get 5
              i32.ne
              br_if 0 (;@5;)
              local.get 2
              i32.load offset=44
              local.get 3
              i32.load offset=4
              i32.const 72
              i32.mul
              i32.add
              br 1 (;@4;)
            end
            i32.const 0
            local.get 1
            i32.const 0
            i32.le_s
            br_if 1 (;@3;)
            drop
            local.get 1
            i32.const 1
            i32.sub
            local.set 1
            i32.const 0
            local.set 3
            block  ;; label = @5
              loop  ;; label = @6
                block  ;; label = @7
                  local.get 7
                  local.get 1
                  local.get 3
                  i32.add
                  i32.const 1
                  i32.shr_u
                  local.tee 6
                  i32.const 3
                  i32.shl
                  i32.add
                  local.tee 9
                  i32.load
                  local.tee 10
                  local.get 5
                  i32.gt_s
                  if  ;; label = @8
                    local.get 6
                    i32.const 1
                    i32.sub
                    local.set 1
                    br 1 (;@7;)
                  end
                  local.get 5
                  local.get 10
                  i32.eq
                  br_if 2 (;@5;)
                  local.get 6
                  i32.const 1
                  i32.add
                  local.set 3
                end
                local.get 1
                local.get 3
                i32.ge_s
                br_if 0 (;@6;)
              end
              i32.const 0
              br 2 (;@3;)
            end
            local.get 2
            local.get 6
            i32.atomic.store offset=20
            local.get 2
            i32.load offset=44
            local.get 9
            i32.load offset=4
            i32.const 72
            i32.mul
            i32.add
          end
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          drop
          local.get 1
          local.get 4
          i32.const 3
          i32.shr_u
          i32.const 56
          i32.and
          i32.add
          i64.load offset=8
          local.get 4
          i32.const 63
          i32.and
          i64.extend_i32_u
          i64.shr_u
          i32.wrap_i64
          i32.const 1
          i32.and
        end
        local.get 2
        i32.load8_u offset=48
        i32.ne
        br_if 1 (;@1;)
        local.get 0
        local.get 0
        i32.load
        local.get 0
        i32.load offset=4
        i32.add
        i32.store
        local.get 8
        call $fn_638
        local.get 0
        i32.load offset=8
        local.tee 1
        i32.const 1
        i32.sub
        i32.const 2
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 0)
  ;; Function 1875
  ;; Public source: hb_iter_t<hb_filter_iter_t<hb_filter_iter_t<hb_map_iter_t<OT::Layout::Common::Coverage::iter_t, graph::PairPosFormat2::shrink(graph::PairPosFormat2::split_context_t&, unsigned int)::'lambda'(unsigned int), (hb_function_sortedness_t)1, (void*)0>, graph::PairPosFormat2::shrink(graph::PairPosFormat2::split_context_t&, unsigned int)::'lambda0'(unsigned int), $_8 const&, (void*)0>, $_8 const&, $_6 const&, (void*)0>, hb_pair_t<unsigned int, unsigned int>>::operator++() & | third_party/externals/harfbuzz/src/hb-subset-serialize.cc (shared by several files) | match: exact
  (func $fn_1875 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    loop  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 0
                i32.load
                local.tee 1
                i32.const 1
                i32.sub
                br_table 0 (;@6;) 1 (;@5;) 2 (;@4;)
              end
              i32.const 1
              local.set 1
              local.get 0
              local.get 0
              i32.load offset=8
              i32.const 1
              i32.add
              local.tee 2
              i32.store offset=8
              br 2 (;@3;)
            end
            block  ;; label = @5
              block  ;; label = @6
                local.get 0
                i32.load offset=16
                local.get 0
                i32.load offset=8
                local.tee 1
                local.get 0
                i32.load offset=4
                local.tee 3
                i32.load16_u offset=2 align=1
                local.tee 4
                i32.const 8
                i32.shl
                local.get 4
                i32.const 8
                i32.shr_u
                i32.or
                i32.const 65535
                i32.and
                i32.ge_u
                if (result i32)  ;; label = @7
                  i32.const 810682
                else
                  local.get 3
                  local.get 1
                  i32.const 6
                  i32.mul
                  i32.add
                  i32.const 4
                  i32.add
                end
                i32.load16_u offset=2 align=1
                local.tee 1
                i32.const 8
                i32.shl
                local.get 1
                i32.const 8
                i32.shr_u
                i32.or
                i32.const 65535
                i32.and
                i32.ge_u
                if  ;; label = @7
                  local.get 0
                  local.get 0
                  i32.load offset=8
                  i32.const 1
                  i32.add
                  local.tee 2
                  i32.store offset=8
                  i32.const 0
                  local.set 1
                  local.get 2
                  local.get 0
                  i32.load offset=4
                  local.tee 3
                  i32.load16_u offset=2 align=1
                  local.tee 4
                  i32.const 8
                  i32.shl
                  local.get 4
                  i32.const 8
                  i32.shr_u
                  i32.or
                  i32.const 65535
                  i32.and
                  local.tee 4
                  i32.ge_u
                  br_if 1 (;@6;)
                  local.get 0
                  local.get 3
                  local.get 2
                  i32.const 6
                  i32.mul
                  i32.add
                  local.tee 2
                  i32.load16_u offset=4 align=1
                  local.tee 3
                  i32.const 8
                  i32.shl
                  local.get 3
                  i32.const 8
                  i32.shr_u
                  i32.or
                  i32.const 65535
                  i32.and
                  i32.store offset=16
                  local.get 0
                  i32.load offset=12
                  local.get 0
                  local.get 2
                  i32.load16_u offset=8 align=1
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
                  i32.store offset=12
                  i32.const 1
                  i32.add
                  local.get 2
                  i32.eq
                  br_if 2 (;@5;)
                  local.get 0
                  local.get 4
                  i32.store offset=8
                  br 1 (;@6;)
                end
                local.get 0
                local.get 0
                i32.load offset=12
                i32.const 1
                i32.add
                i32.store offset=12
                local.get 0
                i32.load offset=16
                i32.const 1
                i32.add
                local.set 1
              end
              local.get 0
              local.get 1
              i32.store offset=16
            end
            local.get 0
            i32.load
            local.set 1
          end
          local.get 1
          i32.const 1
          i32.sub
          i32.const 1
          i32.gt_u
          br_if 1 (;@2;)
          local.get 0
          i32.load offset=8
          local.set 2
        end
        local.get 2
        local.get 0
        i32.load offset=4
        local.tee 3
        i32.load16_u offset=2 align=1
        local.tee 4
        i32.const 8
        i32.shl
        local.get 4
        i32.const 8
        i32.shr_u
        i32.or
        i32.const 65535
        i32.and
        i32.ge_u
        br_if 0 (;@2;)
        block (result i32)  ;; label = @3
          local.get 1
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 3
            local.get 2
            i32.const 1
            i32.shl
            i32.add
            i32.load16_u offset=4 align=1
            local.tee 1
            i32.const 8
            i32.shl
            local.get 1
            i32.const 8
            i32.shr_u
            i32.or
            i32.const 65535
            i32.and
            br 1 (;@3;)
          end
          local.get 0
          i32.load offset=16
        end
        local.set 3
        i32.const 0
        local.set 1
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              i32.load offset=20
              i32.load offset=8
              local.tee 2
              i32.load16_u align=1
              local.tee 4
              i32.const 8
              i32.shl
              local.get 4
              i32.const 8
              i32.shr_u
              i32.or
              i32.const 65535
              i32.and
              i32.const 1
              i32.sub
              br_table 0 (;@5;) 1 (;@4;) 2 (;@3;)
            end
            local.get 3
            local.get 2
            i32.load16_u offset=2 align=1
            local.tee 1
            i32.const 8
            i32.shl
            local.get 1
            i32.const 8
            i32.shr_u
            i32.or
            i32.const 65535
            i32.and
            i32.sub
            local.tee 1
            local.get 2
            i32.load16_u offset=4 align=1
            local.tee 3
            i32.const 8
            i32.shl
            local.get 3
            i32.const 8
            i32.shr_u
            i32.or
            i32.const 65535
            i32.and
            i32.ge_u
            if (result i32)  ;; label = @5
              i32.const 810032
            else
              local.get 2
              local.get 1
              i32.const 1
              i32.shl
              i32.add
              i32.const 6
              i32.add
            end
            i32.load16_u align=1
            local.tee 1
            i32.const 8
            i32.shl
            local.get 1
            i32.const 8
            i32.shr_u
            i32.or
            local.set 1
            br 1 (;@3;)
          end
          block  ;; label = @4
            local.get 2
            i32.load16_u offset=2 align=1
            local.tee 1
            i32.eqz
            if  ;; label = @5
              i32.const 810682
              local.set 4
              br 1 (;@4;)
            end
            local.get 2
            i32.const 4
            i32.add
            local.set 7
            local.get 1
            i32.const 8
            i32.shl
            local.get 1
            i32.const 8
            i32.shr_u
            i32.or
            i32.const 65535
            i32.and
            i32.const 1
            i32.sub
            local.set 1
            i32.const 0
            local.set 2
            loop  ;; label = @5
              block  ;; label = @6
                local.get 7
                local.get 1
                local.get 2
                i32.add
                i32.const 1
                i32.shr_u
                local.tee 6
                i32.const 6
                i32.mul
                i32.add
                local.tee 4
                i32.load16_u align=1
                local.tee 8
                i32.const 8
                i32.shl
                local.get 8
                i32.const 8
                i32.shr_u
                i32.or
                i32.const 65535
                i32.and
                local.get 3
                i32.le_u
                if  ;; label = @7
                  local.get 3
                  local.get 4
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
                  i32.le_u
                  br_if 3 (;@4;)
                  local.get 6
                  i32.const 1
                  i32.add
                  local.set 2
                  br 1 (;@6;)
                end
                local.get 6
                i32.const 1
                i32.sub
                local.set 1
              end
              local.get 1
              local.get 2
              i32.ge_s
              br_if 0 (;@5;)
            end
            i32.const 810682
            local.set 4
          end
          local.get 4
          i32.load16_u offset=4 align=1
          local.tee 1
          i32.const 8
          i32.shl
          local.get 1
          i32.const 8
          i32.shr_u
          i32.or
          local.set 1
        end
        local.get 0
        i32.load offset=24
        i32.load
        local.get 1
        i32.const 65535
        i32.and
        i32.le_u
        br_if 1 (;@1;)
        local.get 0
        i32.load
        local.set 1
      end
      block  ;; label = @2
        local.get 1
        i32.const 1
        i32.sub
        i32.const 2
        i32.ge_u
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=8
        local.get 0
        i32.load offset=4
        i32.load16_u offset=2 align=1
        local.tee 1
        i32.const 8
        i32.shl
        local.get 1
        i32.const 8
        i32.shr_u
        i32.or
        i32.const 65535
        i32.and
        i32.ge_u
        br_if 0 (;@2;)
        local.get 5
        i32.const 8
        i32.add
        local.get 0
        call $fn_707
        local.get 5
        i32.load offset=12
        i32.eqz
        br_if 1 (;@1;)
      end
    end
    local.get 5
    i32.const 16
    i32.add
    global.set 0
    local.get 0)
  ;; Function 1876
  ;; Public source: hb_iter_t<hb_filter_iter_t<hb_map_iter_t<hb_filter_iter_t<hb_map_iter_t<OT::Layout::Common::Coverage::iter_t, graph::PairPosFormat2::clone_range(graph::PairPosFormat2::split_context_t&, unsigned int, unsigned int) const::'lambda'(unsigned int), (hb_function_sortedness_t)1, (void*)0>, graph::PairPosFormat2::clone_range(graph::PairPosFormat2::split_context_t&, unsigned int, unsigned int) const::'lambda0'(unsigned int), $_8 const&, (void*)0>, graph::PairPosFormat2::clone_range(graph::PairPosFormat2::split_context_t&, unsigned int, unsigned int) const::'lambda'(hb_pair_t<unsigned int, unsigned int>), (hb_function_sortedness_t)1, (void*)0>, $_8 const&, $_6 const&, (void*)0>, hb_pair_t<unsigned int, unsigned int>>::operator++() & | third_party/externals/harfbuzz/src/hb-subset-serialize.cc (shared by several files) | match: exact
  (func $fn_1876 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    loop  ;; label = @1
      block  ;; label = @2
        local.get 0
        call $fn_638
        local.get 0
        i32.load
        local.tee 1
        i32.const 1
        i32.sub
        i32.const 1
        i32.gt_u
        br_if 0 (;@2;)
        loop  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load offset=8
            local.tee 2
            local.get 0
            i32.load offset=4
            local.tee 3
            i32.load16_u offset=2 align=1
            local.tee 4
            i32.const 8
            i32.shl
            local.get 4
            i32.const 8
            i32.shr_u
            i32.or
            i32.const 65535
            i32.and
            i32.ge_u
            br_if 0 (;@4;)
            block (result i32)  ;; label = @5
              local.get 1
              i32.const 1
              i32.eq
              if  ;; label = @6
                local.get 3
                local.get 2
                i32.const 1
                i32.shl
                i32.add
                i32.load16_u offset=4 align=1
                local.tee 1
                i32.const 8
                i32.shl
                local.get 1
                i32.const 8
                i32.shr_u
                i32.or
                i32.const 65535
                i32.and
                br 1 (;@5;)
              end
              local.get 0
              i32.load offset=16
            end
            local.set 3
            i32.const 0
            local.set 1
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 0
                  i32.load offset=20
                  i32.load
                  local.tee 2
                  i32.load16_u align=1
                  local.tee 4
                  i32.const 8
                  i32.shl
                  local.get 4
                  i32.const 8
                  i32.shr_u
                  i32.or
                  i32.const 65535
                  i32.and
                  i32.const 1
                  i32.sub
                  br_table 0 (;@7;) 1 (;@6;) 2 (;@5;)
                end
                local.get 3
                local.get 2
                i32.load16_u offset=2 align=1
                local.tee 1
                i32.const 8
                i32.shl
                local.get 1
                i32.const 8
                i32.shr_u
                i32.or
                i32.const 65535
                i32.and
                i32.sub
                local.tee 1
                local.get 2
                i32.load16_u offset=4 align=1
                local.tee 3
                i32.const 8
                i32.shl
                local.get 3
                i32.const 8
                i32.shr_u
                i32.or
                i32.const 65535
                i32.and
                i32.ge_u
                if (result i32)  ;; label = @7
                  i32.const 810032
                else
                  local.get 2
                  local.get 1
                  i32.const 1
                  i32.shl
                  i32.add
                  i32.const 6
                  i32.add
                end
                i32.load16_u align=1
                local.tee 1
                i32.const 8
                i32.shl
                local.get 1
                i32.const 8
                i32.shr_u
                i32.or
                local.set 1
                br 1 (;@5;)
              end
              block  ;; label = @6
                local.get 2
                i32.load16_u offset=2 align=1
                local.tee 1
                i32.eqz
                if  ;; label = @7
                  i32.const 810682
                  local.set 2
                  br 1 (;@6;)
                end
                local.get 2
                i32.const 4
                i32.add
                local.set 7
                local.get 1
                i32.const 8
                i32.shl
                local.get 1
                i32.const 8
                i32.shr_u
                i32.or
                i32.const 65535
                i32.and
                i32.const 1
                i32.sub
                local.set 1
                i32.const 0
                local.set 4
                loop  ;; label = @7
                  block  ;; label = @8
                    local.get 7
                    local.get 1
                    local.get 4
                    i32.add
                    i32.const 1
                    i32.shr_u
                    local.tee 6
                    i32.const 6
                    i32.mul
                    i32.add
                    local.tee 2
                    i32.load16_u align=1
                    local.tee 8
                    i32.const 8
                    i32.shl
                    local.get 8
                    i32.const 8
                    i32.shr_u
                    i32.or
                    i32.const 65535
                    i32.and
                    local.get 3
                    i32.le_u
                    if  ;; label = @9
                      local.get 3
                      local.get 2
                      i32.load16_u offset=2 align=1
                      local.tee 4
                      i32.const 8
                      i32.shl
                      local.get 4
                      i32.const 8
                      i32.shr_u
                      i32.or
                      i32.const 65535
                      i32.and
                      i32.le_u
                      br_if 3 (;@6;)
                      local.get 6
                      i32.const 1
                      i32.add
                      local.set 4
                      br 1 (;@8;)
                    end
                    local.get 6
                    i32.const 1
                    i32.sub
                    local.set 1
                  end
                  local.get 1
                  local.get 4
                  i32.ge_s
                  br_if 0 (;@7;)
                end
                i32.const 810682
                local.set 2
              end
              local.get 2
              i32.load16_u offset=4 align=1
              local.tee 1
              i32.const 8
              i32.shl
              local.get 1
              i32.const 8
              i32.shr_u
              i32.or
              local.set 1
            end
            block  ;; label = @5
              local.get 1
              i32.const 65535
              i32.and
              local.tee 2
              local.get 0
              i32.load offset=24
              i32.load
              i32.lt_u
              if  ;; label = @6
                local.get 0
                i32.load
                local.set 1
                br 1 (;@5;)
              end
              local.get 0
              i32.load
              local.set 1
              local.get 0
              i32.load offset=28
              i32.load
              local.get 2
              i32.gt_u
              br_if 1 (;@4;)
            end
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 1
                  i32.const 1
                  i32.sub
                  br_table 0 (;@7;) 1 (;@6;) 2 (;@5;)
                end
                local.get 0
                local.get 0
                i32.load offset=8
                i32.const 1
                i32.add
                i32.store offset=8
                br 1 (;@5;)
              end
              block  ;; label = @6
                local.get 0
                i32.load offset=16
                local.get 0
                i32.load offset=8
                local.tee 1
                local.get 0
                i32.load offset=4
                local.tee 3
                i32.load16_u offset=2 align=1
                local.tee 4
                i32.const 8
                i32.shl
                local.get 4
                i32.const 8
                i32.shr_u
                i32.or
                i32.const 65535
                i32.and
                i32.ge_u
                if (result i32)  ;; label = @7
                  i32.const 810682
                else
                  local.get 3
                  local.get 1
                  i32.const 6
                  i32.mul
                  i32.add
                  i32.const 4
                  i32.add
                end
                i32.load16_u offset=2 align=1
                local.tee 1
                i32.const 8
                i32.shl
                local.get 1
                i32.const 8
                i32.shr_u
                i32.or
                i32.const 65535
                i32.and
                i32.ge_u
                if  ;; label = @7
                  local.get 0
                  local.get 0
                  i32.load offset=8
                  i32.const 1
                  i32.add
                  local.tee 2
                  i32.store offset=8
                  i32.const 0
                  local.set 1
                  local.get 2
                  local.get 0
                  i32.load offset=4
                  local.tee 3
                  i32.load16_u offset=2 align=1
                  local.tee 4
                  i32.const 8
                  i32.shl
                  local.get 4
                  i32.const 8
                  i32.shr_u
                  i32.or
                  i32.const 65535
                  i32.and
                  local.tee 4
                  i32.ge_u
                  br_if 1 (;@6;)
                  local.get 0
                  local.get 3
                  local.get 2
                  i32.const 6
                  i32.mul
                  i32.add
                  local.tee 2
                  i32.load16_u offset=4 align=1
                  local.tee 3
                  i32.const 8
                  i32.shl
                  local.get 3
                  i32.const 8
                  i32.shr_u
                  i32.or
                  i32.const 65535
                  i32.and
                  i32.store offset=16
                  local.get 0
                  i32.load offset=12
                  local.get 0
                  local.get 2
                  i32.load16_u offset=8 align=1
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
                  i32.store offset=12
                  i32.const 1
                  i32.add
                  local.get 2
                  i32.eq
                  br_if 2 (;@5;)
                  local.get 0
                  local.get 4
                  i32.store offset=8
                  br 1 (;@6;)
                end
                local.get 0
                local.get 0
                i32.load offset=12
                i32.const 1
                i32.add
                i32.store offset=12
                local.get 0
                i32.load offset=16
                i32.const 1
                i32.add
                local.set 1
              end
              local.get 0
              local.get 1
              i32.store offset=16
            end
            local.get 0
            i32.load
            local.tee 1
            i32.const 1
            i32.sub
            i32.const 2
            i32.lt_u
            br_if 1 (;@3;)
          end
        end
        local.get 1
        i32.const 1
        i32.sub
        i32.const 1
        i32.gt_u
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=8
        local.get 0
        i32.load offset=4
        i32.load16_u offset=2 align=1
        local.tee 1
        i32.const 8
        i32.shl
        local.get 1
        i32.const 8
        i32.shr_u
        i32.or
        i32.const 65535
        i32.and
        i32.ge_u
        br_if 0 (;@2;)
        local.get 5
        i32.const 8
        i32.add
        local.get 0
        call $fn_708
        local.get 0
        i32.load offset=36
        i32.load
        local.get 5
        i32.load offset=12
        i32.eq
        br_if 1 (;@1;)
      end
    end
    local.get 5
    i32.const 16
    i32.add
    global.set 0
    local.get 0)
  ;; Function 1877
  ;; Public source: graph::graph_t::duplicate(unsigned int) | third_party/externals/harfbuzz/src/hb-subset-serialize.cc (shared by several files) | match: exact
  (func $fn_1877 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.const 257
    i32.store16 offset=37 align=1
    block (result i32)  ;; label = @1
      local.get 0
      local.get 0
      i32.load offset=4
      i32.const 1
      i32.add
      call $fn_1430
      i32.eqz
      if  ;; label = @2
        i32.const 1858944
        i32.const 810032
        i32.const 112
        memory.copy
        local.get 0
        i32.load offset=4
        local.set 3
        i32.const 1858944
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=8
      local.get 0
      i32.load offset=4
      local.tee 3
      i32.const 112
      i32.mul
      i32.add
      i32.const 112
      i32.sub
    end
    local.set 2
    local.get 3
    i32.const 1
    i32.sub
    local.set 5
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=16
        local.tee 3
        local.get 0
        i32.load offset=12
        i32.ge_s
        if  ;; label = @3
          local.get 0
          i32.const 12
          i32.add
          local.get 3
          i32.const 1
          i32.add
          i32.const 0
          call $fn_242
          i32.eqz
          br_if 1 (;@2;)
          local.get 0
          i32.load offset=16
          local.set 3
        end
        local.get 0
        local.get 3
        i32.const 1
        i32.add
        i32.store offset=16
        local.get 0
        i32.load offset=20
        local.get 3
        i32.const 2
        i32.shl
        i32.add
        local.get 5
        i32.store
        br 1 (;@1;)
      end
      i32.const 1858944
      i32.const 810032
      i32.load
      i32.store
    end
    block (result i32)  ;; label = @1
      local.get 0
      i32.load offset=4
      local.get 1
      i32.le_u
      if  ;; label = @2
        i32.const 1858944
        i32.const 810032
        i32.const 112
        memory.copy
        i32.const 1858944
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=8
      local.get 1
      i32.const 112
      i32.mul
      i32.add
    end
    local.set 4
    i32.const -1
    local.set 3
    block  ;; label = @1
      local.get 0
      i32.load
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=12
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 2
      local.get 4
      i32.load
      i32.store
      local.get 2
      local.get 4
      i32.load offset=4
      i32.store offset=4
      local.get 2
      local.get 4
      i64.load offset=40
      i64.store offset=40
      local.get 4
      i32.load offset=48
      local.set 1
      local.get 2
      i32.const 0
      i32.store8 offset=72
      local.get 2
      local.get 1
      i32.store offset=48
      local.get 2
      i32.const 1
      i32.store8 offset=88
      local.get 2
      i64.const -4294967296
      i64.store offset=64
      block  ;; label = @2
        local.get 2
        i32.load offset=100
        local.tee 1
        i32.const 1
        i32.add
        i32.const 2
        i32.lt_u
        br_if 0 (;@2;)
        local.get 1
        i32.const 12
        i32.mul
        local.tee 1
        local.get 1
        i32.const 12
        i32.rem_u
        i32.sub
        i32.const 12
        i32.add
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.load offset=108
        i32.const 0
        local.get 1
        memory.fill
      end
      local.get 2
      i64.const 0
      i64.store offset=92 align=4
      local.get 4
      i32.load offset=12
      local.tee 1
      if  ;; label = @2
        local.get 4
        i32.load offset=16
        local.tee 3
        local.get 1
        i32.const 12
        i32.mul
        i32.add
        local.set 6
        local.get 2
        i32.const 8
        i32.add
        local.set 7
        loop  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 2
              i32.load offset=12
              local.tee 1
              local.get 2
              i32.load offset=8
              i32.ge_s
              if  ;; label = @6
                local.get 7
                local.get 1
                i32.const 1
                i32.add
                i32.const 0
                call $fn_223
                i32.eqz
                br_if 1 (;@5;)
                local.get 2
                i32.load offset=12
                local.set 1
              end
              local.get 2
              local.get 1
              i32.const 1
              i32.add
              i32.store offset=12
              local.get 2
              i32.load offset=16
              local.get 1
              i32.const 12
              i32.mul
              i32.add
              local.tee 1
              local.get 3
              i32.load offset=8
              i32.store offset=8
              local.get 1
              local.get 3
              i64.load align=4
              i64.store align=4
              br 1 (;@4;)
            end
            i32.const 1858944
            i32.const 810032
            i64.load
            i64.store
            i32.const 1858952
            i32.const 810040
            i32.load
            i32.store
          end
          block (result i32)  ;; label = @4
            local.get 3
            i32.load offset=8
            local.tee 1
            local.get 0
            i32.load offset=4
            i32.ge_u
            if  ;; label = @5
              i32.const 1858944
              i32.const 810032
              i32.const 112
              memory.copy
              i32.const 1858944
              br 1 (;@4;)
            end
            local.get 0
            i32.load offset=8
            local.get 1
            i32.const 112
            i32.mul
            i32.add
          end
          local.get 5
          i32.const 0
          call $fn_554
          local.get 3
          i32.const 12
          i32.add
          local.tee 3
          local.get 6
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 4
      i32.load offset=24
      local.tee 1
      if  ;; label = @2
        local.get 4
        i32.load offset=28
        local.tee 3
        local.get 1
        i32.const 12
        i32.mul
        i32.add
        local.set 4
        local.get 2
        i32.const 20
        i32.add
        local.set 6
        loop  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 2
              i32.load offset=24
              local.tee 1
              local.get 2
              i32.load offset=20
              i32.ge_s
              if  ;; label = @6
                local.get 6
                local.get 1
                i32.const 1
                i32.add
                i32.const 0
                call $fn_223
                i32.eqz
                br_if 1 (;@5;)
                local.get 2
                i32.load offset=24
                local.set 1
              end
              local.get 2
              local.get 1
              i32.const 1
              i32.add
              i32.store offset=24
              local.get 2
              i32.load offset=28
              local.get 1
              i32.const 12
              i32.mul
              i32.add
              local.tee 1
              local.get 3
              i32.load offset=8
              i32.store offset=8
              local.get 1
              local.get 3
              i64.load align=4
              i64.store align=4
              br 1 (;@4;)
            end
            i32.const 1858944
            i32.const 810032
            i64.load
            i64.store
            i32.const 1858952
            i32.const 810040
            i32.load
            i32.store
          end
          block (result i32)  ;; label = @4
            local.get 3
            i32.load offset=8
            local.tee 1
            local.get 0
            i32.load offset=4
            i32.ge_u
            if  ;; label = @5
              i32.const 1858944
              i32.const 810032
              i32.const 112
              memory.copy
              i32.const 1858944
              br 1 (;@4;)
            end
            local.get 0
            i32.load offset=8
            local.get 1
            i32.const 112
            i32.mul
            i32.add
          end
          local.get 5
          i32.const 1
          call $fn_554
          local.get 3
          i32.const 12
          i32.add
          local.tee 3
          local.get 4
          i32.ne
          br_if 0 (;@3;)
        end
      end
      block  ;; label = @2
        local.get 0
        i32.load8_u offset=39
        i32.const 1
        i32.and
        local.tee 1
        local.get 2
        i32.load offset=8
        i32.const 0
        i32.lt_s
        i32.and
        i32.eqz
        if  ;; label = @3
          local.get 2
          i32.load offset=20
          i32.const 0
          i32.ge_s
          br_if 1 (;@2;)
          local.get 1
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 0
        i32.const 0
        i32.store8 offset=39
      end
      local.get 5
      local.set 3
    end
    local.get 3)
  ;; Function 1878
  ;; Public source: unsigned int graph::graph_t::move_child<OT::OffsetTo<OT::Layout::GPOS_impl::PairSet<OT::Layout::SmallTypes>, OT::NumType<true, unsigned short, 2u>, void, true>>(unsigned int, OT::OffsetTo<OT::Layout::GPOS_impl::PairSet<OT::Layout::SmallTypes>, OT::NumType<true, unsigned short, 2u>, void, true> const*, unsigned int, OT::OffsetTo<OT::Layout::GPOS_impl::PairSet<OT::Layout::SmallTypes>, OT::NumType<true, unsigned short, 2u>, void, true> const*) | third_party/externals/harfbuzz/src/hb-subset-serialize.cc (shared by several files) | match: exact
  (func $fn_1878 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.const 257
    i32.store16 offset=37 align=1
    block (result i32)  ;; label = @1
      local.get 0
      i32.load offset=4
      local.tee 5
      local.get 1
      i32.le_u
      if  ;; label = @2
        i32.const 1858944
        i32.const 810032
        i32.const 112
        memory.copy
        local.get 0
        i32.load offset=4
        local.set 5
        i32.const 1858944
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=8
      local.get 1
      i32.const 112
      i32.mul
      i32.add
    end
    local.set 9
    block (result i32)  ;; label = @1
      local.get 3
      local.get 5
      i32.ge_u
      if  ;; label = @2
        i32.const 1858944
        i32.const 810032
        i32.const 112
        memory.copy
        local.get 0
        i32.load offset=8
        local.set 7
        local.get 0
        i32.load offset=4
        local.set 5
        i32.const 1858944
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=8
      local.tee 7
      local.get 3
      i32.const 112
      i32.mul
      i32.add
    end
    local.set 6
    i32.const -1
    local.set 8
    block  ;; label = @1
      local.get 2
      i32.const 810032
      local.get 7
      local.get 1
      i32.const 112
      i32.mul
      i32.add
      local.get 1
      local.get 5
      i32.ge_u
      select
      local.tee 5
      i32.load
      local.tee 7
      i32.lt_u
      br_if 0 (;@1;)
      local.get 2
      local.get 5
      i32.load offset=4
      i32.ge_u
      br_if 0 (;@1;)
      local.get 5
      i32.load offset=12
      local.tee 10
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      i32.load offset=16
      local.set 11
      i32.const 0
      local.set 5
      loop  ;; label = @2
        local.get 7
        local.get 11
        local.get 5
        i32.const 12
        i32.mul
        i32.add
        local.tee 12
        i32.load offset=4
        i32.add
        local.get 2
        i32.ne
        if  ;; label = @3
          local.get 10
          local.get 5
          i32.const 1
          i32.add
          local.tee 5
          i32.ne
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
      end
      local.get 12
      i32.load offset=8
      local.set 8
    end
    block  ;; label = @1
      local.get 6
      i32.const 8
      i32.add
      local.get 6
      i32.load offset=12
      i32.const 1
      i32.add
      local.tee 5
      i32.const 0
      local.get 5
      i32.const 0
      i32.gt_s
      select
      local.tee 5
      i32.const 0
      call $fn_223
      if  ;; label = @2
        block  ;; label = @3
          local.get 5
          local.get 6
          i32.load offset=12
          local.tee 7
          i32.le_u
          br_if 0 (;@3;)
          local.get 5
          local.get 7
          i32.sub
          i32.const 12
          i32.mul
          local.tee 10
          i32.eqz
          br_if 0 (;@3;)
          local.get 10
          i32.eqz
          br_if 0 (;@3;)
          local.get 6
          i32.load offset=16
          local.get 7
          i32.const 12
          i32.mul
          i32.add
          i32.const 0
          local.get 10
          memory.fill
        end
        local.get 6
        local.get 5
        i32.store offset=12
        local.get 6
        i32.load offset=16
        local.get 5
        i32.const 12
        i32.mul
        i32.add
        i32.const 12
        i32.sub
        local.set 5
        br 1 (;@1;)
      end
      i32.const 1858944
      local.tee 5
      i32.const 810032
      i64.load
      i64.store
      i32.const 1858952
      i32.const 810040
      i32.load
      i32.store
    end
    local.get 5
    local.get 8
    i32.store offset=8
    local.get 5
    local.get 5
    i32.load
    i32.const -8
    i32.and
    i32.const 2
    i32.or
    i32.store
    local.get 5
    local.get 4
    local.get 6
    i32.load
    i32.sub
    i32.store offset=4
    i32.const 0
    local.set 5
    block (result i32)  ;; label = @1
      local.get 0
      i32.load offset=4
      local.get 8
      i32.le_u
      if  ;; label = @2
        i32.const 1858944
        i32.const 810032
        i32.const 112
        memory.copy
        i32.const 1858944
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=8
      local.get 8
      i32.const 112
      i32.mul
      i32.add
    end
    local.tee 0
    local.get 3
    i32.const 0
    call $fn_554
    block  ;; label = @1
      local.get 9
      i32.load offset=12
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 9
      i32.load
      local.set 7
      local.get 9
      i32.load offset=16
      local.set 6
      loop  ;; label = @2
        block  ;; label = @3
          local.get 6
          local.get 5
          i32.const 12
          i32.mul
          i32.add
          local.tee 4
          i32.load offset=8
          local.get 8
          i32.ne
          br_if 0 (;@3;)
          local.get 7
          local.get 4
          i32.load offset=4
          i32.add
          local.get 2
          i32.ne
          br_if 0 (;@3;)
          local.get 3
          local.get 5
          i32.le_u
          br_if 2 (;@1;)
          local.get 9
          local.get 3
          i32.const 1
          i32.sub
          local.tee 2
          local.get 5
          i32.ne
          if (result i32)  ;; label = @4
            local.get 4
            local.get 6
            local.get 2
            i32.const 12
            i32.mul
            i32.add
            local.tee 2
            i64.load align=4
            i64.store align=4
            local.get 4
            local.get 2
            i32.load offset=8
            i32.store offset=8
            local.get 9
            i32.load offset=12
            i32.const 1
            i32.sub
          else
            local.get 5
          end
          i32.store offset=12
          local.get 0
          local.get 1
          call $fn_885
          local.get 8
          return
        end
        local.get 5
        i32.const 1
        i32.add
        local.tee 5
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 0
    local.get 1
    call $fn_885
    local.get 8)
  ;; Function 1879
  (func $fn_1879 (type 0) (param i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    loop  ;; label = @1
      block  ;; label = @2
        local.get 0
        call $fn_3995
        local.get 0
        i32.load offset=4
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load
        local.get 0
        i32.load offset=24
        i32.add
        i32.load16_u align=1
        local.tee 1
        i32.const 8
        i32.shl
        local.get 1
        i32.const 8
        i32.shr_u
        i32.or
        i32.const 65535
        i32.and
        local.tee 6
        i32.const 9
        i32.shr_u
        local.set 4
        local.get 0
        i32.load offset=20
        local.tee 2
        i32.atomic.load offset=20
        local.set 1
        local.get 2
        i32.load offset=32
        local.set 7
        block (result i32)  ;; label = @3
          i32.const 0
          block (result i32)  ;; label = @4
            block  ;; label = @5
              local.get 1
              local.get 2
              i32.load offset=28
              local.tee 3
              i32.ge_u
              br_if 0 (;@5;)
              local.get 7
              local.get 1
              i32.const 3
              i32.shl
              i32.add
              local.tee 1
              i32.load
              local.get 4
              i32.ne
              br_if 0 (;@5;)
              local.get 2
              i32.load offset=44
              local.get 1
              i32.load offset=4
              i32.const 72
              i32.mul
              i32.add
              br 1 (;@4;)
            end
            i32.const 0
            local.get 3
            i32.const 0
            i32.le_s
            br_if 1 (;@3;)
            drop
            local.get 3
            i32.const 1
            i32.sub
            local.set 1
            i32.const 0
            local.set 3
            block  ;; label = @5
              loop  ;; label = @6
                block  ;; label = @7
                  local.get 7
                  local.get 1
                  local.get 3
                  i32.add
                  i32.const 1
                  i32.shr_u
                  local.tee 5
                  i32.const 3
                  i32.shl
                  i32.add
                  local.tee 8
                  i32.load
                  local.tee 9
                  local.get 4
                  i32.gt_s
                  if  ;; label = @8
                    local.get 5
                    i32.const 1
                    i32.sub
                    local.set 1
                    br 1 (;@7;)
                  end
                  local.get 4
                  local.get 9
                  i32.eq
                  br_if 2 (;@5;)
                  local.get 5
                  i32.const 1
                  i32.add
                  local.set 3
                end
                local.get 1
                local.get 3
                i32.ge_s
                br_if 0 (;@6;)
              end
              i32.const 0
              br 2 (;@3;)
            end
            local.get 2
            local.get 5
            i32.atomic.store offset=20
            local.get 2
            i32.load offset=44
            local.get 8
            i32.load offset=4
            i32.const 72
            i32.mul
            i32.add
          end
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          drop
          local.get 1
          local.get 6
          i32.const 3
          i32.shr_u
          i32.const 56
          i32.and
          i32.add
          i64.load offset=8
          local.get 6
          i32.const 63
          i32.and
          i64.extend_i32_u
          i64.shr_u
          i32.wrap_i64
          i32.const 1
          i32.and
        end
        local.get 2
        i32.load8_u offset=48
        i32.eq
        br_if 1 (;@1;)
      end
    end)
  ;; Function 1880
  (func $fn_1880 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    local.get 1
    i32.load offset=24
    if  ;; label = @1
      i32.const 0
      return
    end
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.const 2
        i32.add
        local.tee 6
        local.get 1
        i32.load offset=4
        local.tee 5
        i32.sub
        local.tee 4
        i32.const 0
        i32.ge_s
        if  ;; label = @3
          local.get 1
          i32.load offset=8
          local.get 5
          i32.sub
          local.get 4
          i32.ge_s
          br_if 1 (;@2;)
        end
        br 1 (;@1;)
      end
      local.get 5
      local.get 6
      i32.ne
      if  ;; label = @2
        local.get 4
        if  ;; label = @3
          local.get 5
          i32.const 0
          local.get 4
          memory.fill
        end
        local.get 1
        i32.load offset=4
        local.set 5
      end
      local.get 1
      local.get 4
      local.get 5
      i32.add
      i32.store offset=4
      i32.const 0
      local.set 4
      block  ;; label = @2
        local.get 5
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        local.get 2
        i32.load offset=4
        local.tee 7
        i32.const 8
        i32.shl
        local.get 7
        i32.const 65535
        i32.and
        local.tee 5
        i32.const 8
        i32.shr_u
        i32.or
        i32.store16 align=1
        block  ;; label = @3
          local.get 5
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=24
          br_if 1 (;@2;)
          block  ;; label = @4
            local.get 0
            i32.const 3
            i32.add
            local.tee 5
            local.get 1
            i32.load offset=4
            local.tee 6
            i32.sub
            local.tee 4
            i32.const 0
            i32.ge_s
            if  ;; label = @5
              local.get 1
              i32.load offset=8
              local.get 6
              i32.sub
              local.get 4
              i32.ge_s
              br_if 1 (;@4;)
            end
            br 3 (;@1;)
          end
          local.get 5
          local.get 6
          i32.ne
          if  ;; label = @4
            local.get 4
            if  ;; label = @5
              local.get 6
              i32.const 0
              local.get 4
              memory.fill
            end
            local.get 1
            i32.load offset=4
            local.set 6
          end
          local.get 1
          local.get 4
          local.get 6
          i32.add
          i32.store offset=4
          i32.const 0
          local.set 4
          local.get 6
          i32.eqz
          br_if 1 (;@2;)
          local.get 0
          i32.const 39
          local.get 3
          i32.const 1
          i32.add
          local.tee 3
          i32.clz
          i32.sub
          i32.const 3
          i32.shr_u
          i32.const 0
          local.get 3
          select
          local.tee 3
          i32.store8 offset=2
          local.get 1
          i32.load offset=24
          br_if 1 (;@2;)
          block  ;; label = @4
            local.get 0
            i32.load16_u align=1
            local.tee 4
            i32.const 8
            i32.shl
            local.get 4
            i32.const 8
            i32.shr_u
            i32.or
            i32.const 65535
            i32.and
            i32.const 1
            i32.add
            local.get 3
            i32.mul
            local.tee 4
            i32.const 0
            i32.ge_s
            if  ;; label = @5
              local.get 1
              i32.load offset=8
              local.get 1
              i32.load offset=4
              local.tee 6
              i32.sub
              local.get 4
              i32.ge_s
              br_if 1 (;@4;)
            end
            br 3 (;@1;)
          end
          local.get 1
          local.get 4
          local.get 6
          i32.add
          i32.store offset=4
          local.get 6
          i32.eqz
          if  ;; label = @4
            i32.const 0
            return
          end
          i32.const 1
          local.set 4
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 3
                  i32.const 1
                  i32.sub
                  br_table 0 (;@7;) 1 (;@6;) 2 (;@5;) 3 (;@4;) 5 (;@2;)
                end
                local.get 7
                i32.const 1
                i32.sub
                i32.const 1073741823
                i32.and
                local.tee 1
                i32.const 1
                i32.add
                local.tee 6
                i32.const 7
                i32.and
                local.set 3
                local.get 2
                i32.load
                local.set 0
                local.get 1
                i32.const 7
                i32.ge_u
                if  ;; label = @7
                  local.get 6
                  i32.const 2147483640
                  i32.and
                  local.set 2
                  i32.const 0
                  local.set 6
                  local.get 0
                  local.set 1
                  loop  ;; label = @8
                    local.get 5
                    local.get 4
                    i32.store8
                    local.get 5
                    local.get 1
                    i32.load
                    local.get 4
                    i32.add
                    local.tee 0
                    i32.store8 offset=1
                    local.get 5
                    local.get 1
                    i32.load offset=4
                    local.get 0
                    i32.add
                    local.tee 0
                    i32.store8 offset=2
                    local.get 5
                    local.get 1
                    i32.load offset=8
                    local.get 0
                    i32.add
                    local.tee 0
                    i32.store8 offset=3
                    local.get 5
                    local.get 1
                    i32.load offset=12
                    local.get 0
                    i32.add
                    local.tee 0
                    i32.store8 offset=4
                    local.get 5
                    local.get 1
                    i32.load offset=16
                    local.get 0
                    i32.add
                    local.tee 0
                    i32.store8 offset=5
                    local.get 5
                    local.get 1
                    i32.load offset=20
                    local.get 0
                    i32.add
                    local.tee 0
                    i32.store8 offset=6
                    local.get 5
                    local.get 1
                    i32.load offset=24
                    local.get 0
                    i32.add
                    local.tee 0
                    i32.store8 offset=7
                    local.get 5
                    i32.const 8
                    i32.add
                    local.set 5
                    local.get 1
                    i32.load offset=28
                    local.get 0
                    i32.add
                    local.set 4
                    local.get 1
                    i32.const 32
                    i32.add
                    local.tee 0
                    local.set 1
                    local.get 6
                    i32.const 8
                    i32.add
                    local.tee 6
                    local.get 2
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                local.get 3
                if  ;; label = @7
                  i32.const 0
                  local.set 1
                  loop  ;; label = @8
                    local.get 5
                    local.get 4
                    i32.store8
                    local.get 5
                    i32.const 1
                    i32.add
                    local.set 5
                    local.get 0
                    i32.load
                    local.get 4
                    i32.add
                    local.set 4
                    local.get 0
                    i32.const 4
                    i32.add
                    local.set 0
                    local.get 1
                    i32.const 1
                    i32.add
                    local.tee 1
                    local.get 3
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                local.get 5
                local.get 4
                i32.store8
                br 3 (;@3;)
              end
              i32.const 1
              local.set 1
              local.get 7
              i32.const 1
              i32.sub
              i32.const 1073741823
              i32.and
              local.tee 4
              i32.const 1
              i32.add
              local.tee 6
              i32.const 3
              i32.and
              local.set 3
              local.get 2
              i32.load
              local.set 0
              local.get 4
              i32.const 3
              i32.ge_u
              if  ;; label = @6
                local.get 6
                i32.const 2147483644
                i32.and
                local.set 2
                i32.const 0
                local.set 6
                local.get 0
                local.set 4
                loop  ;; label = @7
                  local.get 5
                  local.get 1
                  i32.const 8
                  i32.shl
                  local.get 1
                  i32.const 65280
                  i32.and
                  i32.const 8
                  i32.shr_u
                  i32.or
                  i32.store16 align=1
                  local.get 5
                  local.get 4
                  i32.load
                  local.get 1
                  i32.add
                  local.tee 0
                  i32.const 8
                  i32.shl
                  local.get 0
                  i32.const 65280
                  i32.and
                  i32.const 8
                  i32.shr_u
                  i32.or
                  i32.store16 offset=2 align=1
                  local.get 5
                  local.get 4
                  i32.load offset=4
                  local.get 0
                  i32.add
                  local.tee 0
                  i32.const 8
                  i32.shl
                  local.get 0
                  i32.const 65280
                  i32.and
                  i32.const 8
                  i32.shr_u
                  i32.or
                  i32.store16 offset=4 align=1
                  local.get 5
                  local.get 4
                  i32.load offset=8
                  local.get 0
                  i32.add
                  local.tee 0
                  i32.const 8
                  i32.shl
                  local.get 0
                  i32.const 65280
                  i32.and
                  i32.const 8
                  i32.shr_u
                  i32.or
                  i32.store16 offset=6 align=1
                  local.get 5
                  i32.const 8
                  i32.add
                  local.set 5
                  local.get 4
                  i32.load offset=12
                  local.get 0
                  i32.add
                  local.set 1
                  local.get 4
                  i32.const 16
                  i32.add
                  local.tee 0
                  local.set 4
                  local.get 6
                  i32.const 4
                  i32.add
                  local.tee 6
                  local.get 2
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              local.get 3
              if  ;; label = @6
                i32.const 0
                local.set 4
                loop  ;; label = @7
                  local.get 5
                  local.get 1
                  i32.const 8
                  i32.shl
                  local.get 1
                  i32.const 65280
                  i32.and
                  i32.const 8
                  i32.shr_u
                  i32.or
                  i32.store16 align=1
                  local.get 5
                  i32.const 2
                  i32.add
                  local.set 5
                  local.get 0
                  i32.load
                  local.get 1
                  i32.add
                  local.set 1
                  local.get 0
                  i32.const 4
                  i32.add
                  local.set 0
                  local.get 4
                  i32.const 1
                  i32.add
                  local.tee 4
                  local.get 3
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              local.get 5
              local.get 1
              i32.const 8
              i32.shl
              local.get 1
              i32.const 65280
              i32.and
              i32.const 8
              i32.shr_u
              i32.or
              i32.store16 align=1
              br 2 (;@3;)
            end
            local.get 7
            i32.const 1
            i32.sub
            i32.const 1073741823
            i32.and
            local.tee 1
            i32.const 1
            i32.add
            local.tee 6
            i32.const 3
            i32.and
            local.set 7
            local.get 2
            i32.load
            local.set 3
            local.get 1
            i32.const 3
            i32.ge_u
            if  ;; label = @5
              local.get 6
              i32.const 2147483644
              i32.and
              local.set 8
              i32.const 0
              local.set 2
              local.get 5
              local.set 1
              local.get 3
              local.set 6
              loop  ;; label = @6
                local.get 1
                local.get 4
                i32.const 16
                i32.shr_u
                i32.store8
                local.get 0
                local.get 4
                i32.store8 offset=5
                local.get 0
                local.get 4
                i32.const 8
                i32.shr_u
                i32.store8 offset=4
                local.get 1
                local.get 6
                i32.load
                local.get 4
                i32.add
                local.tee 0
                i32.store8 offset=5
                local.get 1
                local.get 0
                i32.const 8
                i32.shr_u
                i32.store8 offset=4
                local.get 1
                local.get 0
                i32.const 16
                i32.shr_u
                i32.store8 offset=3
                local.get 1
                local.get 6
                i32.load offset=4
                local.get 0
                i32.add
                local.tee 0
                i32.store8 offset=8
                local.get 1
                local.get 0
                i32.const 8
                i32.shr_u
                i32.store8 offset=7
                local.get 1
                local.get 0
                i32.const 16
                i32.shr_u
                i32.store8 offset=6
                local.get 1
                local.get 6
                i32.load offset=8
                local.get 0
                i32.add
                local.tee 3
                i32.store8 offset=11
                local.get 1
                local.get 3
                i32.const 8
                i32.shr_u
                i32.store8 offset=10
                local.get 1
                local.get 3
                i32.const 16
                i32.shr_u
                i32.store8 offset=9
                local.get 1
                i32.const 9
                i32.add
                local.set 0
                local.get 6
                i32.load offset=12
                local.get 3
                i32.add
                local.set 4
                local.get 1
                i32.const 12
                i32.add
                local.tee 5
                local.set 1
                local.get 6
                i32.const 16
                i32.add
                local.tee 3
                local.set 6
                local.get 2
                i32.const 4
                i32.add
                local.tee 2
                local.get 8
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 7
            if  ;; label = @5
              i32.const 0
              local.set 6
              local.get 0
              local.set 1
              loop  ;; label = @6
                local.get 5
                local.tee 0
                local.get 4
                i32.const 16
                i32.shr_u
                i32.store8
                local.get 1
                local.get 4
                i32.store8 offset=5
                local.get 1
                local.get 4
                i32.const 8
                i32.shr_u
                i32.store8 offset=4
                local.get 0
                i32.const 3
                i32.add
                local.set 5
                local.get 3
                i32.load
                local.get 4
                i32.add
                local.set 4
                local.get 3
                i32.const 4
                i32.add
                local.set 3
                local.get 0
                local.set 1
                local.get 6
                i32.const 1
                i32.add
                local.tee 6
                local.get 7
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 5
            local.get 4
            i32.const 16
            i32.shr_u
            i32.store8
            local.get 0
            local.get 4
            i32.store8 offset=5
            local.get 0
            local.get 4
            i32.const 8
            i32.shr_u
            i32.store8 offset=4
            br 1 (;@3;)
          end
          i32.const 1
          local.set 1
          local.get 7
          i32.const 1
          i32.sub
          i32.const 1073741823
          i32.and
          local.tee 4
          i32.const 1
          i32.add
          local.tee 6
          i32.const 3
          i32.and
          local.set 3
          local.get 2
          i32.load
          local.set 0
          local.get 4
          i32.const 3
          i32.ge_u
          if  ;; label = @4
            local.get 6
            i32.const 2147483644
            i32.and
            local.set 2
            i32.const 0
            local.set 6
            local.get 0
            local.set 4
            loop  ;; label = @5
              local.get 5
              local.get 1
              i32.const 24
              i32.shl
              local.get 1
              i32.const 65280
              i32.and
              i32.const 8
              i32.shl
              i32.or
              local.get 1
              i32.const 8
              i32.shr_u
              i32.const 65280
              i32.and
              local.get 1
              i32.const 24
              i32.shr_u
              i32.or
              i32.or
              i32.store align=1
              local.get 5
              local.get 4
              i32.load
              local.get 1
              i32.add
              local.tee 0
              i32.const 24
              i32.shl
              local.get 0
              i32.const 65280
              i32.and
              i32.const 8
              i32.shl
              i32.or
              local.get 0
              i32.const 8
              i32.shr_u
              i32.const 65280
              i32.and
              local.get 0
              i32.const 24
              i32.shr_u
              i32.or
              i32.or
              i32.store offset=4 align=1
              local.get 5
              local.get 4
              i32.load offset=4
              local.get 0
              i32.add
              local.tee 0
              i32.const 24
              i32.shl
              local.get 0
              i32.const 65280
              i32.and
              i32.const 8
              i32.shl
              i32.or
              local.get 0
              i32.const 8
              i32.shr_u
              i32.const 65280
              i32.and
              local.get 0
              i32.const 24
              i32.shr_u
              i32.or
              i32.or
              i32.store offset=8 align=1
              local.get 5
              local.get 4
              i32.load offset=8
              local.get 0
              i32.add
              local.tee 0
              i32.const 24
              i32.shl
              local.get 0
              i32.const 65280
              i32.and
              i32.const 8
              i32.shl
              i32.or
              local.get 0
              i32.const 8
              i32.shr_u
              i32.const 65280
              i32.and
              local.get 0
              i32.const 24
              i32.shr_u
              i32.or
              i32.or
              i32.store offset=12 align=1
              local.get 5
              i32.const 16
              i32.add
              local.set 5
              local.get 4
              i32.load offset=12
              local.get 0
              i32.add
              local.set 1
              local.get 4
              i32.const 16
              i32.add
              local.tee 0
              local.set 4
              local.get 6
              i32.const 4
              i32.add
              local.tee 6
              local.get 2
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 3
          if  ;; label = @4
            i32.const 0
            local.set 4
            loop  ;; label = @5
              local.get 5
              local.get 1
              i32.const 24
              i32.shl
              local.get 1
              i32.const 65280
              i32.and
              i32.const 8
              i32.shl
              i32.or
              local.get 1
              i32.const 8
              i32.shr_u
              i32.const 65280
              i32.and
              local.get 1
              i32.const 24
              i32.shr_u
              i32.or
              i32.or
              i32.store align=1
              local.get 5
              i32.const 4
              i32.add
              local.set 5
              local.get 0
              i32.load
              local.get 1
              i32.add
              local.set 1
              local.get 0
              i32.const 4
              i32.add
              local.set 0
              local.get 4
              i32.const 1
              i32.add
              local.tee 4
              local.get 3
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 5
          local.get 1
          i32.const 24
          i32.shl
          local.get 1
          i32.const 65280
          i32.and
          i32.const 8
          i32.shl
          i32.or
          local.get 1
          i32.const 8
          i32.shr_u
          i32.const 65280
          i32.and
          local.get 1
          i32.const 24
          i32.shr_u
          i32.or
          i32.or
          i32.store align=1
        end
        i32.const 1
        local.set 4
      end
      local.get 4
      return
    end
    local.get 1
    i32.const 4
    i32.store offset=24
    i32.const 0)
  ;; Function 1881
  ;; Public source: bool OT::OffsetTo<OT::Device, OT::NumType<true, unsigned short, 2u>, void, true>::serialize_copy<>(hb_serialize_context_t*, OT::OffsetTo<OT::Device, OT::NumType<true, unsigned short, 2u>, void, true> const&, void const*, unsigned int, hb_serialize_context_t::whence_t) | third_party/externals/harfbuzz/src/hb-subset-table-layout.cc | match: exact
  (func $fn_1881 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32)
    local.get 0
    i32.const 0
    i32.store16 align=1
    block  ;; label = @1
      local.get 2
      i32.load16_u align=1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      call $fn_239
      drop
      block  ;; label = @2
        local.get 2
        i32.load16_u align=1
        local.tee 2
        if (result i32)  ;; label = @3
          local.get 3
          local.get 2
          i32.const 8
          i32.shl
          local.get 2
          i32.const 8
          i32.shr_u
          i32.or
          i32.const 65535
          i32.and
          i32.add
        else
          i32.const 810032
        end
        local.tee 3
        i32.load16_u offset=4 align=1
        local.tee 2
        i32.const 8
        i32.shl
        local.get 2
        i32.const 8
        i32.shr_u
        i32.or
        local.tee 2
        i32.const 1
        i32.sub
        i32.const 65535
        i32.and
        i32.const 2
        i32.gt_u
        br_if 0 (;@2;)
        local.get 3
        i32.load16_u offset=2 align=1
        local.tee 4
        i32.const 8
        i32.shl
        local.get 4
        i32.const 8
        i32.shr_u
        i32.or
        local.tee 4
        i32.const 65535
        i32.and
        local.get 3
        i32.load16_u align=1
        local.tee 5
        i32.const 8
        i32.shl
        local.get 5
        i32.const 8
        i32.shr_u
        i32.or
        local.tee 5
        i32.const 65535
        i32.and
        i32.lt_u
        if (result i32)  ;; label = @3
          i32.const 6
        else
          local.get 4
          local.get 5
          i32.sub
          i32.const 65535
          i32.and
          i32.const 4
          local.get 2
          i32.sub
          i32.shr_u
          i32.const 1
          i32.shl
          i32.const 8
          i32.add
        end
        local.set 2
        local.get 1
        i32.load offset=24
        br_if 0 (;@2;)
        local.get 2
        local.get 1
        i32.load offset=8
        local.get 1
        i32.load offset=4
        local.tee 4
        i32.sub
        i32.gt_s
        if  ;; label = @3
          local.get 1
          i32.const 4
          i32.store offset=24
          br 1 (;@2;)
        end
        local.get 1
        local.get 2
        local.get 4
        i32.add
        i32.store offset=4
        local.get 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        if  ;; label = @3
          local.get 4
          local.get 3
          local.get 2
          memory.copy
        end
      end
      local.get 1
      i32.const 1
      call $fn_240
      local.tee 6
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=24
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 1
        i32.load offset=44
        local.tee 2
        i32.const 8
        i32.add
        local.get 2
        i32.load offset=12
        i32.const 1
        i32.add
        local.tee 3
        i32.const 0
        local.get 3
        i32.const 0
        i32.gt_s
        select
        local.tee 3
        i32.const 0
        call $fn_223
        if  ;; label = @3
          block  ;; label = @4
            local.get 3
            local.get 2
            i32.load offset=12
            local.tee 4
            i32.le_u
            br_if 0 (;@4;)
            local.get 3
            local.get 4
            i32.sub
            i32.const 12
            i32.mul
            local.tee 5
            i32.eqz
            br_if 0 (;@4;)
            local.get 5
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            i32.load offset=16
            local.get 4
            i32.const 12
            i32.mul
            i32.add
            i32.const 0
            local.get 5
            memory.fill
          end
          local.get 2
          local.get 3
          i32.store offset=12
          local.get 2
          i32.load offset=16
          local.get 3
          i32.const 12
          i32.mul
          i32.add
          i32.const 12
          i32.sub
          local.set 2
          br 1 (;@2;)
        end
        i32.const 1858944
        local.tee 2
        i32.const 810032
        i64.load
        i64.store
        i32.const 1858952
        i32.const 810040
        i32.load
        i32.store
      end
      local.get 1
      i32.load offset=44
      i32.load offset=8
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 1
        local.get 1
        i32.load offset=24
        i32.const 1
        i32.or
        i32.store offset=24
      end
      local.get 2
      local.get 6
      i32.store offset=8
      local.get 2
      local.get 2
      i32.load
      i32.const -64
      i32.and
      i32.const 2
      i32.or
      i32.store
      local.get 1
      i32.load offset=44
      i32.load
      local.set 1
      local.get 2
      i32.const 2
      i32.store
      local.get 2
      local.get 0
      local.get 1
      i32.sub
      i32.store offset=4
    end)
  ;; Function 1882
  (func $fn_1882 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.const 0
    i32.store16 align=1
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.load16_u align=1
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=12
          local.tee 7
          call $fn_239
          drop
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 2
                    i32.load16_u align=1
                    local.tee 2
                    if (result i32)  ;; label = @9
                      local.get 3
                      local.get 2
                      i32.const 8
                      i32.shl
                      local.get 2
                      i32.const 8
                      i32.shr_u
                      i32.or
                      i32.const 65535
                      i32.and
                      i32.add
                    else
                      i32.const 810032
                    end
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
                    i32.const 1
                    i32.sub
                    br_table 0 (;@8;) 1 (;@7;) 2 (;@6;) 4 (;@4;)
                  end
                  local.get 1
                  i32.load offset=12
                  local.tee 1
                  i32.load offset=24
                  br_if 2 (;@5;)
                  local.get 1
                  i32.load offset=8
                  local.get 1
                  i32.load offset=4
                  local.tee 3
                  i32.sub
                  i32.const 3
                  i32.le_s
                  if  ;; label = @8
                    local.get 1
                    i32.const 4
                    i32.store offset=24
                    br 3 (;@5;)
                  end
                  local.get 1
                  local.get 3
                  i32.const 4
                  i32.add
                  i32.store offset=4
                  local.get 3
                  i32.eqz
                  br_if 2 (;@5;)
                  local.get 3
                  local.get 2
                  i32.load align=1
                  i32.store align=1
                  br 3 (;@4;)
                end
                block  ;; label = @7
                  local.get 1
                  i32.load offset=12
                  local.tee 3
                  i32.load offset=24
                  br_if 0 (;@7;)
                  block  ;; label = @8
                    local.get 3
                    i32.load offset=8
                    local.get 3
                    i32.load offset=4
                    local.tee 4
                    i32.sub
                    i32.const 7
                    i32.le_s
                    if  ;; label = @9
                      local.get 3
                      i32.const 4
                      i32.store offset=24
                      br 1 (;@8;)
                    end
                    local.get 3
                    local.get 4
                    i32.const 8
                    i32.add
                    i32.store offset=4
                    local.get 4
                    i32.eqz
                    br_if 1 (;@7;)
                    local.get 4
                    local.get 2
                    i64.load align=1
                    i64.store align=1
                    local.get 2
                    i32.load16_u offset=4 align=1
                    local.set 2
                    local.get 1
                    i32.load offset=12
                    local.set 3
                    local.get 4
                    block (result i32)  ;; label = @9
                      i32.const 810708
                      local.get 1
                      i32.load offset=8
                      i32.load offset=28
                      local.tee 4
                      i32.load offset=32
                      local.tee 1
                      i32.eqz
                      br_if 0 (;@9;)
                      drop
                      i32.const 810708
                      local.get 1
                      local.get 2
                      i32.const 8
                      i32.shl
                      local.get 2
                      i32.const 8
                      i32.shr_u
                      i32.or
                      i32.const 65535
                      i32.and
                      local.tee 6
                      i32.const 506952113
                      i32.mul
                      i32.const 1073741823
                      i32.and
                      local.get 4
                      i32.load offset=28
                      i32.rem_u
                      local.tee 2
                      i32.const 12
                      i32.mul
                      i32.add
                      local.tee 8
                      i32.load offset=4
                      local.tee 5
                      i32.const 2
                      i32.and
                      i32.eqz
                      br_if 0 (;@9;)
                      drop
                      block  ;; label = @10
                        local.get 6
                        local.get 8
                        i32.load
                        i32.ne
                        if  ;; label = @11
                          local.get 4
                          i32.load offset=24
                          local.set 8
                          i32.const 0
                          local.set 4
                          loop  ;; label = @12
                            local.get 1
                            local.get 4
                            i32.const 1
                            i32.add
                            local.tee 4
                            local.get 2
                            i32.add
                            local.get 8
                            i32.and
                            local.tee 2
                            i32.const 12
                            i32.mul
                            i32.add
                            local.tee 9
                            i32.load offset=4
                            local.tee 5
                            i32.const 2
                            i32.and
                            i32.eqz
                            br_if 2 (;@10;)
                            local.get 9
                            i32.load
                            local.get 6
                            i32.ne
                            br_if 0 (;@12;)
                          end
                        end
                        local.get 1
                        local.get 2
                        i32.const 12
                        i32.mul
                        i32.add
                        i32.const 8
                        i32.add
                        i32.const 810708
                        local.get 5
                        i32.const 1
                        i32.and
                        select
                        br 1 (;@9;)
                      end
                      i32.const 810708
                    end
                    local.tee 1
                    i32.load
                    local.tee 2
                    i32.const 8
                    i32.shl
                    local.get 2
                    i32.const 65535
                    i32.and
                    local.tee 2
                    i32.const 8
                    i32.shr_u
                    i32.or
                    i32.store16 offset=4 align=1
                    i32.const 1
                    local.set 6
                    local.get 1
                    i32.load
                    local.get 2
                    i32.eq
                    br_if 1 (;@7;)
                    local.get 3
                    local.get 3
                    i32.load offset=24
                    i32.const 8
                    i32.or
                    i32.store offset=24
                  end
                  i32.const 0
                  local.set 6
                end
                local.get 6
                i32.eqz
                br_if 1 (;@5;)
                br 2 (;@4;)
              end
              global.get 0
              i32.const 16
              i32.sub
              local.tee 8
              global.set 0
              block  ;; label = @6
                local.get 1
                i32.load offset=12
                local.tee 3
                i32.load offset=24
                br_if 0 (;@6;)
                local.get 3
                i32.load offset=8
                local.get 3
                i32.load offset=4
                local.tee 4
                i32.sub
                i32.const 5
                i32.le_s
                if  ;; label = @7
                  local.get 3
                  i32.const 4
                  i32.store offset=24
                  br 1 (;@6;)
                end
                local.get 3
                local.get 4
                i32.const 6
                i32.add
                i32.store offset=4
                local.get 4
                i32.eqz
                br_if 0 (;@6;)
                local.get 4
                local.get 2
                i32.load align=1
                i32.store align=1
                local.get 4
                i32.const 4
                i32.add
                local.tee 13
                local.get 2
                i32.const 4
                i32.add
                local.tee 14
                i32.load16_u align=1
                i32.store16 align=1
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 1
                    i32.load offset=8
                    local.tee 3
                    i32.load8_u offset=57
                    br_if 0 (;@8;)
                    local.get 2
                    i32.load16_u offset=4 align=1
                    local.tee 5
                    if (result i32)  ;; label = @9
                      local.get 2
                      local.get 5
                      i32.const 8
                      i32.shl
                      local.get 5
                      i32.const 8
                      i32.shr_u
                      i32.or
                      i32.const 65535
                      i32.and
                      i32.add
                    else
                      i32.const 810032
                    end
                    local.tee 5
                    i32.load16_u offset=4 align=1
                    i32.const 128
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 5
                    i32.load align=1
                    local.tee 5
                    i32.const -1
                    i32.eq
                    br_if 0 (;@8;)
                    local.get 3
                    i32.load offset=2052
                    local.tee 9
                    i32.eqz
                    br_if 2 (;@6;)
                    local.get 9
                    local.get 5
                    i32.const 24
                    i32.shl
                    local.get 5
                    i32.const 65280
                    i32.and
                    i32.const 8
                    i32.shl
                    i32.or
                    local.get 5
                    i32.const 8
                    i32.shr_u
                    i32.const 65280
                    i32.and
                    local.get 5
                    i32.const 24
                    i32.shr_u
                    i32.or
                    i32.or
                    local.tee 11
                    i32.const 506952113
                    i32.mul
                    i32.const 1073741823
                    i32.and
                    local.get 3
                    i32.load offset=2048
                    i32.rem_u
                    local.tee 5
                    i32.const 4
                    i32.shl
                    i32.add
                    local.tee 10
                    i32.load offset=4
                    local.tee 12
                    i32.const 2
                    i32.and
                    i32.eqz
                    br_if 2 (;@6;)
                    block  ;; label = @9
                      local.get 10
                      i32.load
                      local.get 11
                      i32.eq
                      br_if 0 (;@9;)
                      local.get 3
                      i32.load offset=2044
                      local.set 6
                      i32.const 0
                      local.set 3
                      loop  ;; label = @10
                        local.get 9
                        local.get 3
                        i32.const 1
                        i32.add
                        local.tee 3
                        local.get 5
                        i32.add
                        local.get 6
                        i32.and
                        local.tee 5
                        i32.const 4
                        i32.shl
                        i32.add
                        local.tee 10
                        i32.load offset=4
                        local.tee 12
                        i32.const 2
                        i32.and
                        if  ;; label = @11
                          local.get 11
                          local.get 10
                          i32.load
                          i32.ne
                          br_if 1 (;@10;)
                          br 2 (;@9;)
                        end
                      end
                      i32.const 0
                      local.set 6
                      br 3 (;@6;)
                    end
                    i32.const 0
                    local.set 6
                    local.get 12
                    i32.const 1
                    i32.and
                    i32.eqz
                    br_if 2 (;@6;)
                    local.get 1
                    i32.load offset=12
                    local.set 3
                    local.get 4
                    local.get 9
                    local.get 5
                    i32.const 4
                    i32.shl
                    i32.add
                    i32.load offset=12
                    local.get 2
                    i32.load16_u offset=2 align=1
                    local.tee 4
                    i32.const 8
                    i32.shl
                    local.get 4
                    i32.const 8
                    i32.shr_u
                    i32.or
                    i32.extend16_s
                    i32.add
                    local.tee 4
                    i32.const 8
                    i32.shl
                    local.get 4
                    i32.const 65280
                    i32.and
                    i32.const 8
                    i32.shr_u
                    i32.or
                    i32.store16 offset=2 align=1
                    local.get 4
                    i32.const 32768
                    i32.add
                    i32.const 65535
                    i32.gt_u
                    br_if 1 (;@7;)
                    local.get 1
                    i32.load offset=8
                    local.set 3
                  end
                  local.get 1
                  i32.load offset=12
                  local.set 1
                  local.get 8
                  local.get 3
                  i32.const 2020
                  i32.add
                  i32.store offset=12
                  local.get 13
                  local.get 1
                  local.get 14
                  local.get 2
                  i32.const 0
                  local.get 8
                  i32.const 12
                  i32.add
                  call $fn_2260
                  local.set 6
                  br 1 (;@6;)
                end
                local.get 3
                local.get 3
                i32.load offset=24
                i32.const 8
                i32.or
                i32.store offset=24
              end
              local.get 8
              i32.const 16
              i32.add
              global.set 0
              local.get 6
              br_if 1 (;@4;)
            end
            local.get 7
            call $fn_254
            br 1 (;@3;)
          end
          i32.const 1
          local.set 15
          local.get 7
          i32.const 1
          call $fn_240
          local.tee 6
          i32.eqz
          br_if 0 (;@3;)
          local.get 7
          i32.load offset=24
          br_if 0 (;@3;)
          local.get 7
          i32.load offset=44
          local.tee 1
          i32.const 8
          i32.add
          local.get 1
          i32.load offset=12
          i32.const 1
          i32.add
          local.tee 2
          i32.const 0
          local.get 2
          i32.const 0
          i32.gt_s
          select
          local.tee 2
          i32.const 0
          call $fn_223
          i32.eqz
          br_if 1 (;@2;)
          block  ;; label = @4
            local.get 2
            local.get 1
            i32.load offset=12
            local.tee 3
            i32.le_u
            br_if 0 (;@4;)
            local.get 2
            local.get 3
            i32.sub
            i32.const 12
            i32.mul
            local.tee 4
            i32.eqz
            br_if 0 (;@4;)
            local.get 4
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            i32.load offset=16
            local.get 3
            i32.const 12
            i32.mul
            i32.add
            i32.const 0
            local.get 4
            memory.fill
          end
          local.get 1
          local.get 2
          i32.store offset=12
          local.get 1
          i32.load offset=16
          local.get 2
          i32.const 12
          i32.mul
          i32.add
          i32.const 12
          i32.sub
          local.set 2
          br 2 (;@1;)
        end
        local.get 15
        return
      end
      i32.const 1858944
      local.tee 2
      i32.const 810032
      i64.load
      i64.store
      i32.const 1858952
      i32.const 810040
      i32.load
      i32.store
    end
    local.get 7
    i32.load offset=44
    i32.load offset=8
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 7
      local.get 7
      i32.load offset=24
      i32.const 1
      i32.or
      i32.store offset=24
    end
    local.get 2
    local.get 6
    i32.store offset=8
    local.get 2
    local.get 2
    i32.load
    i32.const -64
    i32.and
    i32.const 2
    i32.or
    i32.store
    local.get 7
    i32.load offset=44
    i32.load
    local.set 1
    local.get 2
    i32.const 2
    i32.store
    local.get 2
    local.get 0
    local.get 1
    i32.sub
    i32.store offset=4
    i32.const 1)
  ;; Function 1883
  (func $fn_1883 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.const 0
    i32.store16 align=1
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.load16_u align=1
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=12
          local.tee 7
          call $fn_239
          drop
          block (result i32)  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 2
                        i32.load16_u align=1
                        local.tee 2
                        if (result i32)  ;; label = @11
                          local.get 3
                          local.get 2
                          i32.const 8
                          i32.shl
                          local.get 2
                          i32.const 8
                          i32.shr_u
                          i32.or
                          i32.const 65535
                          i32.and
                          i32.add
                        else
                          i32.const 810032
                        end
                        local.tee 3
                        i32.load16_u align=1
                        local.tee 2
                        i32.const 8
                        i32.shl
                        local.get 2
                        i32.const 8
                        i32.shr_u
                        i32.or
                        i32.const 65535
                        i32.and
                        i32.const 1
                        i32.sub
                        br_table 0 (;@10;) 1 (;@9;) 2 (;@8;) 3 (;@7;)
                      end
                      local.get 1
                      i32.load offset=12
                      local.tee 2
                      i32.load offset=24
                      br_if 2 (;@7;)
                      local.get 2
                      i32.load offset=8
                      local.get 2
                      i32.load offset=4
                      local.tee 1
                      i32.sub
                      i32.const 5
                      i32.le_s
                      br_if 3 (;@6;)
                      local.get 2
                      local.get 1
                      i32.const 6
                      i32.add
                      i32.store offset=4
                      local.get 1
                      i32.eqz
                      br_if 2 (;@7;)
                      br 4 (;@5;)
                    end
                    local.get 1
                    i32.load offset=12
                    local.tee 2
                    i32.load offset=24
                    local.set 5
                    local.get 1
                    i32.load offset=8
                    i32.load8_u offset=16
                    i32.const 1
                    i32.and
                    if  ;; label = @9
                      local.get 5
                      br_if 2 (;@7;)
                      local.get 2
                      i32.load offset=8
                      local.get 2
                      i32.load offset=4
                      local.tee 1
                      i32.sub
                      i32.const 5
                      i32.le_s
                      br_if 3 (;@6;)
                      local.get 2
                      local.get 1
                      i32.const 6
                      i32.add
                      i32.store offset=4
                      local.get 1
                      i32.eqz
                      br_if 2 (;@7;)
                      br 4 (;@5;)
                    end
                    local.get 5
                    br_if 1 (;@7;)
                    local.get 2
                    i32.load offset=8
                    local.get 2
                    i32.load offset=4
                    local.tee 1
                    i32.sub
                    i32.const 7
                    i32.le_s
                    br_if 2 (;@6;)
                    local.get 2
                    local.get 1
                    i32.const 8
                    i32.add
                    i32.store offset=4
                    local.get 1
                    i32.eqz
                    br_if 1 (;@7;)
                    local.get 1
                    local.get 3
                    i64.load align=1
                    i64.store align=1
                    i32.const 1
                    br 4 (;@4;)
                  end
                  global.get 0
                  i32.const 16
                  i32.sub
                  local.tee 13
                  global.set 0
                  block  ;; label = @8
                    local.get 1
                    i32.load offset=12
                    local.tee 2
                    i32.load offset=24
                    br_if 0 (;@8;)
                    local.get 2
                    i32.load offset=8
                    local.get 2
                    i32.load offset=4
                    local.tee 8
                    i32.sub
                    i32.const 1
                    i32.le_s
                    if  ;; label = @9
                      local.get 2
                      i32.const 4
                      i32.store offset=24
                      br 1 (;@8;)
                    end
                    local.get 2
                    local.get 8
                    i32.const 2
                    i32.add
                    i32.store offset=4
                    local.get 8
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 8
                    local.get 3
                    i32.load16_u align=1
                    i32.store16 align=1
                    local.get 1
                    i32.load offset=12
                    local.tee 4
                    i32.load offset=24
                    br_if 0 (;@8;)
                    local.get 4
                    i32.load offset=8
                    local.get 4
                    i32.load offset=4
                    local.tee 2
                    i32.sub
                    i32.const 1
                    i32.le_s
                    if  ;; label = @9
                      local.get 4
                      i32.const 4
                      i32.store offset=24
                      br 1 (;@8;)
                    end
                    local.get 4
                    local.get 2
                    i32.const 2
                    i32.add
                    i32.store offset=4
                    local.get 2
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 2
                    local.get 3
                    i32.load16_u offset=2 align=1
                    i32.store16 align=1
                    local.get 1
                    i32.load offset=12
                    local.tee 4
                    i32.load offset=24
                    br_if 0 (;@8;)
                    local.get 4
                    i32.load offset=8
                    local.get 4
                    i32.load offset=4
                    local.tee 2
                    i32.sub
                    i32.const 1
                    i32.le_s
                    if  ;; label = @9
                      local.get 4
                      i32.const 4
                      i32.store offset=24
                      br 1 (;@8;)
                    end
                    local.get 4
                    local.get 2
                    i32.const 2
                    i32.add
                    i32.store offset=4
                    local.get 2
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 2
                    local.get 3
                    i32.load16_u offset=4 align=1
                    i32.store16 align=1
                    i32.const -1
                    local.set 10
                    i32.const -1
                    local.set 9
                    block  ;; label = @9
                      local.get 3
                      i32.load16_u offset=6 align=1
                      local.tee 2
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 3
                      local.get 2
                      i32.const 8
                      i32.shl
                      local.get 2
                      i32.const 8
                      i32.shr_u
                      i32.or
                      i32.const 65535
                      i32.and
                      i32.add
                      local.tee 2
                      i32.load16_u offset=4 align=1
                      i32.const 128
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 2
                      i32.load align=1
                      local.tee 2
                      i32.const -1
                      i32.eq
                      br_if 0 (;@9;)
                      local.get 1
                      i32.load offset=8
                      local.tee 4
                      i32.load offset=1580
                      local.tee 6
                      i32.eqz
                      br_if 1 (;@8;)
                      local.get 6
                      local.get 2
                      i32.const 24
                      i32.shl
                      local.get 2
                      i32.const 65280
                      i32.and
                      i32.const 8
                      i32.shl
                      i32.or
                      local.get 2
                      i32.const 8
                      i32.shr_u
                      i32.const 65280
                      i32.and
                      local.get 2
                      i32.const 24
                      i32.shr_u
                      i32.or
                      i32.or
                      local.tee 5
                      i32.const 506952113
                      i32.mul
                      i32.const 1073741823
                      i32.and
                      local.get 4
                      i32.load offset=1576
                      i32.rem_u
                      local.tee 9
                      i32.const 4
                      i32.shl
                      i32.add
                      local.tee 2
                      i32.load offset=4
                      local.tee 14
                      i32.const 2
                      i32.and
                      i32.eqz
                      br_if 1 (;@8;)
                      block  ;; label = @10
                        local.get 2
                        i32.load
                        local.get 5
                        i32.eq
                        br_if 0 (;@10;)
                        local.get 4
                        i32.load offset=1572
                        local.set 4
                        loop  ;; label = @11
                          local.get 6
                          local.get 11
                          i32.const 1
                          i32.add
                          local.tee 11
                          local.get 9
                          i32.add
                          local.get 4
                          i32.and
                          local.tee 9
                          i32.const 4
                          i32.shl
                          i32.add
                          local.tee 2
                          i32.load offset=4
                          local.tee 14
                          i32.const 2
                          i32.and
                          if  ;; label = @12
                            local.get 5
                            local.get 2
                            i32.load
                            i32.ne
                            br_if 1 (;@11;)
                            br 2 (;@10;)
                          end
                        end
                        br 2 (;@8;)
                      end
                      local.get 14
                      i32.const 1
                      i32.and
                      i32.eqz
                      br_if 1 (;@8;)
                      local.get 6
                      local.get 9
                      i32.const 4
                      i32.shl
                      i32.add
                      local.tee 2
                      i32.load offset=8
                      local.set 9
                      local.get 2
                      i32.load offset=12
                      local.tee 4
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 1
                      i32.load offset=12
                      local.set 5
                      local.get 8
                      local.get 4
                      local.get 3
                      i32.load16_u offset=2 align=1
                      local.tee 2
                      i32.const 8
                      i32.shl
                      local.get 2
                      i32.const 8
                      i32.shr_u
                      i32.or
                      i32.extend16_s
                      i32.add
                      local.tee 2
                      i32.const 8
                      i32.shl
                      local.get 2
                      i32.const 65280
                      i32.and
                      i32.const 8
                      i32.shr_u
                      i32.or
                      i32.store16 offset=2 align=1
                      local.get 2
                      i32.const 32768
                      i32.add
                      i32.const 65536
                      i32.lt_u
                      br_if 0 (;@9;)
                      local.get 5
                      local.get 5
                      i32.load offset=24
                      i32.const 8
                      i32.or
                      i32.store offset=24
                      br 1 (;@8;)
                    end
                    block  ;; label = @9
                      local.get 3
                      i32.load16_u offset=8 align=1
                      local.tee 2
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 3
                      local.get 2
                      i32.const 8
                      i32.shl
                      local.get 2
                      i32.const 8
                      i32.shr_u
                      i32.or
                      i32.const 65535
                      i32.and
                      i32.add
                      local.tee 2
                      i32.load16_u offset=4 align=1
                      i32.const 128
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 2
                      i32.load align=1
                      local.tee 2
                      i32.const -1
                      i32.eq
                      br_if 0 (;@9;)
                      local.get 1
                      i32.load offset=8
                      local.tee 4
                      i32.load offset=1580
                      local.tee 6
                      i32.eqz
                      br_if 1 (;@8;)
                      local.get 6
                      local.get 2
                      i32.const 24
                      i32.shl
                      local.get 2
                      i32.const 65280
                      i32.and
                      i32.const 8
                      i32.shl
                      i32.or
                      local.get 2
                      i32.const 8
                      i32.shr_u
                      i32.const 65280
                      i32.and
                      local.get 2
                      i32.const 24
                      i32.shr_u
                      i32.or
                      i32.or
                      local.tee 5
                      i32.const 506952113
                      i32.mul
                      i32.const 1073741823
                      i32.and
                      local.get 4
                      i32.load offset=1576
                      i32.rem_u
                      local.tee 11
                      i32.const 4
                      i32.shl
                      i32.add
                      local.tee 2
                      i32.load offset=4
                      local.tee 14
                      i32.const 2
                      i32.and
                      i32.eqz
                      br_if 1 (;@8;)
                      block  ;; label = @10
                        local.get 2
                        i32.load
                        local.get 5
                        i32.eq
                        br_if 0 (;@10;)
                        local.get 4
                        i32.load offset=1572
                        local.set 4
                        i32.const 0
                        local.set 10
                        loop  ;; label = @11
                          local.get 6
                          local.get 10
                          i32.const 1
                          i32.add
                          local.tee 10
                          local.get 11
                          i32.add
                          local.get 4
                          i32.and
                          local.tee 11
                          i32.const 4
                          i32.shl
                          i32.add
                          local.tee 2
                          i32.load offset=4
                          local.tee 14
                          i32.const 2
                          i32.and
                          if  ;; label = @12
                            local.get 5
                            local.get 2
                            i32.load
                            i32.ne
                            br_if 1 (;@11;)
                            br 2 (;@10;)
                          end
                        end
                        br 2 (;@8;)
                      end
                      local.get 14
                      i32.const 1
                      i32.and
                      i32.eqz
                      br_if 1 (;@8;)
                      local.get 6
                      local.get 11
                      i32.const 4
                      i32.shl
                      i32.add
                      local.tee 2
                      i32.load offset=8
                      local.set 10
                      local.get 2
                      i32.load offset=12
                      local.tee 4
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 1
                      i32.load offset=12
                      local.set 5
                      local.get 8
                      local.get 4
                      local.get 3
                      i32.load16_u offset=4 align=1
                      local.tee 2
                      i32.const 8
                      i32.shl
                      local.get 2
                      i32.const 8
                      i32.shr_u
                      i32.or
                      i32.extend16_s
                      i32.add
                      local.tee 2
                      i32.const 8
                      i32.shl
                      local.get 2
                      i32.const 65280
                      i32.and
                      i32.const 8
                      i32.shr_u
                      i32.or
                      i32.store16 offset=4 align=1
                      local.get 2
                      i32.const 32768
                      i32.add
                      i32.const 65536
                      i32.lt_u
                      br_if 0 (;@9;)
                      local.get 5
                      local.get 5
                      i32.load offset=24
                      i32.const 8
                      i32.or
                      i32.store offset=24
                      br 1 (;@8;)
                    end
                    local.get 3
                    i32.const 8
                    i32.add
                    local.set 5
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 3
                          i32.const 6
                          i32.add
                          local.tee 4
                          i32.load16_u align=1
                          local.tee 2
                          if  ;; label = @12
                            local.get 3
                            local.get 2
                            i32.const 8
                            i32.shl
                            local.get 2
                            i32.const 8
                            i32.shr_u
                            i32.or
                            i32.const 65535
                            i32.and
                            i32.add
                            i32.load16_u offset=4 align=1
                            i32.const 128
                            i32.ne
                            br_if 2 (;@10;)
                            local.get 9
                            i32.const -1
                            i32.ne
                            br_if 2 (;@10;)
                            local.get 10
                            i32.const -1
                            i32.eq
                            br_if 1 (;@11;)
                            br 2 (;@10;)
                          end
                          local.get 9
                          i32.const -1
                          i32.ne
                          br_if 1 (;@10;)
                          local.get 10
                          i32.const -1
                          i32.ne
                          br_if 1 (;@10;)
                        end
                        local.get 5
                        i32.load16_u align=1
                        local.tee 2
                        if  ;; label = @11
                          local.get 3
                          local.get 2
                          i32.const 8
                          i32.shl
                          local.get 2
                          i32.const 8
                          i32.shr_u
                          i32.or
                          i32.const 65535
                          i32.and
                          i32.add
                          i32.load16_u offset=4 align=1
                          i32.const 128
                          i32.ne
                          br_if 1 (;@10;)
                        end
                        local.get 8
                        i32.const 256
                        i32.store16 align=1
                        br 1 (;@9;)
                      end
                      local.get 1
                      i32.load offset=12
                      local.tee 6
                      i32.load offset=24
                      br_if 1 (;@8;)
                      local.get 6
                      i32.load offset=8
                      local.get 6
                      i32.load offset=4
                      local.tee 2
                      i32.sub
                      i32.const 1
                      i32.le_s
                      if  ;; label = @10
                        local.get 6
                        i32.const 4
                        i32.store offset=24
                        br 2 (;@8;)
                      end
                      local.get 6
                      local.get 2
                      i32.const 2
                      i32.add
                      i32.store offset=4
                      local.get 2
                      i32.eqz
                      br_if 1 (;@8;)
                      local.get 2
                      local.get 4
                      i32.load16_u align=1
                      i32.store16 align=1
                      local.get 1
                      i32.load offset=12
                      local.tee 6
                      i32.load offset=24
                      br_if 1 (;@8;)
                      local.get 6
                      i32.load offset=8
                      local.get 6
                      i32.load offset=4
                      local.tee 2
                      i32.sub
                      i32.const 1
                      i32.le_s
                      if  ;; label = @10
                        local.get 6
                        i32.const 4
                        i32.store offset=24
                        br 2 (;@8;)
                      end
                      local.get 6
                      local.get 2
                      i32.const 2
                      i32.add
                      i32.store offset=4
                      local.get 2
                      i32.eqz
                      br_if 1 (;@8;)
                      local.get 2
                      local.get 3
                      i32.load16_u offset=8 align=1
                      i32.store16 align=1
                      local.get 1
                      i32.load offset=12
                      local.set 2
                      local.get 13
                      local.get 1
                      i32.load offset=8
                      i32.const 1548
                      i32.add
                      i32.store offset=12
                      local.get 8
                      i32.const 6
                      i32.add
                      local.get 2
                      local.get 4
                      local.get 3
                      i32.const 0
                      local.get 13
                      i32.const 12
                      i32.add
                      call $fn_2260
                      drop
                      local.get 1
                      i32.load offset=12
                      local.set 2
                      local.get 13
                      local.get 1
                      i32.load offset=8
                      i32.const 1548
                      i32.add
                      i32.store offset=8
                      local.get 8
                      i32.const 8
                      i32.add
                      local.get 2
                      local.get 5
                      local.get 3
                      i32.const 0
                      local.get 13
                      i32.const 8
                      i32.add
                      call $fn_2260
                      drop
                    end
                    i32.const 1
                    local.set 15
                  end
                  local.get 13
                  i32.const 16
                  i32.add
                  global.set 0
                  local.get 15
                  local.set 4
                end
                local.get 4
                br 2 (;@4;)
              end
              local.get 2
              i32.const 4
              i32.store offset=24
              i32.const 0
              br 1 (;@4;)
            end
            local.get 1
            local.get 3
            i32.load align=1
            i32.store align=1
            local.get 1
            local.get 3
            i32.load16_u offset=4 align=1
            i32.store16 offset=4 align=1
            local.get 1
            i32.const 256
            i32.store16 align=1
            i32.const 1
          end
          if  ;; label = @4
            i32.const 1
            local.set 12
            local.get 7
            i32.const 1
            call $fn_240
            local.tee 3
            i32.eqz
            br_if 1 (;@3;)
            local.get 7
            i32.load offset=24
            br_if 1 (;@3;)
            local.get 7
            i32.load offset=44
            local.tee 4
            i32.const 8
            i32.add
            local.get 4
            i32.load offset=12
            i32.const 1
            i32.add
            local.tee 1
            i32.const 0
            local.get 1
            i32.const 0
            i32.gt_s
            select
            local.tee 12
            i32.const 0
            call $fn_223
            i32.eqz
            br_if 2 (;@2;)
            block  ;; label = @5
              local.get 12
              local.get 4
              i32.load offset=12
              local.tee 2
              i32.le_u
              br_if 0 (;@5;)
              local.get 12
              local.get 2
              i32.sub
              i32.const 12
              i32.mul
              local.tee 1
              i32.eqz
              br_if 0 (;@5;)
              local.get 1
              i32.eqz
              br_if 0 (;@5;)
              local.get 4
              i32.load offset=16
              local.get 2
              i32.const 12
              i32.mul
              i32.add
              i32.const 0
              local.get 1
              memory.fill
            end
            local.get 4
            local.get 12
            i32.store offset=12
            local.get 4
            i32.load offset=16
            local.get 12
            i32.const 12
            i32.mul
            i32.add
            i32.const 12
            i32.sub
            local.set 2
            br 3 (;@1;)
          end
          local.get 7
          call $fn_254
        end
        local.get 12
        return
      end
      i32.const 1858944
      local.tee 2
      i32.const 810032
      i64.load
      i64.store
      i32.const 1858952
      i32.const 810040
      i32.load
      i32.store
    end
    local.get 7
    i32.load offset=44
    i32.load offset=8
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 7
      local.get 7
      i32.load offset=24
      i32.const 1
      i32.or
      i32.store offset=24
    end
    local.get 2
    local.get 3
    i32.store offset=8
    local.get 2
    local.get 2
    i32.load
    i32.const -64
    i32.and
    i32.const 2
    i32.or
    i32.store
    local.get 7
    i32.load offset=44
    i32.load
    local.set 1
    local.get 2
    i32.const 2
    i32.store
    local.get 2
    local.get 0
    local.get 1
    i32.sub
    i32.store offset=4
    i32.const 1)
  ;; Function 1884
  ;; Public source: bool hb_hashmap_t<hb_hashmap_t<unsigned int, Triple, false> const*, unsigned int, false>::set_with_hash<hb_hashmap_t<unsigned int, Triple, false> const*, unsigned int>(hb_hashmap_t<unsigned int, Triple, false> const*&&, unsigned int, unsigned int&&, bool) | third_party/externals/harfbuzz/src/hb-subset-table-color.cc (shared by several files) | match: likely
  (func $fn_1884 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.load8_u offset=12
    i32.const 1
    i32.ne
    if  ;; label = @1
      i32.const 0
      return
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=24
      local.get 0
      i32.load offset=20
      local.tee 4
      i32.const 1
      i32.shr_u
      local.get 4
      i32.add
      i32.le_u
      if  ;; label = @2
        i32.const 0
        local.set 4
        local.get 0
        i32.const 0
        call $fn_1885
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 0
      i32.load offset=32
      local.tee 5
      local.get 2
      i32.const 1073741823
      i32.and
      local.tee 6
      local.get 0
      i32.load offset=28
      i32.rem_u
      local.tee 4
      i32.const 12
      i32.mul
      i32.add
      local.tee 7
      i32.load offset=4
      local.tee 8
      i32.const 2
      i32.and
      if (result i32)  ;; label = @2
        i32.const -1
        local.set 2
        block  ;; label = @3
          loop  ;; label = @4
            block  ;; label = @5
              local.get 6
              local.get 8
              i32.const 2
              i32.shr_u
              i32.eq
              if  ;; label = @6
                local.get 7
                i32.load
                local.get 1
                i32.load
                call $fn_1169
                br_if 1 (;@5;)
                local.get 0
                i32.load offset=32
                local.set 5
              end
              local.get 2
              local.get 2
              local.get 4
              local.get 2
              i32.const -1
              i32.ne
              select
              local.get 5
              local.get 4
              i32.const 12
              i32.mul
              i32.add
              i32.load8_u offset=4
              i32.const 1
              i32.and
              select
              local.set 2
              local.get 5
              local.get 0
              i32.load offset=24
              local.get 9
              i32.const 1
              i32.add
              local.tee 9
              local.get 4
              i32.add
              i32.and
              local.tee 4
              i32.const 12
              i32.mul
              i32.add
              local.tee 7
              i32.load offset=4
              local.tee 8
              i32.const 2
              i32.and
              br_if 1 (;@4;)
              br 2 (;@3;)
            end
          end
          local.get 0
          i32.load offset=32
          local.set 5
        end
        local.get 4
        local.get 2
        local.get 2
        i32.const -1
        i32.eq
        select
      else
        local.get 4
      end
      i32.const 12
      i32.mul
      local.get 5
      i32.add
      local.tee 2
      i32.load8_u offset=4
      i32.const 2
      i32.and
      if  ;; label = @2
        local.get 0
        local.get 0
        i32.load offset=20
        i32.const 1
        i32.sub
        i32.store offset=20
        local.get 0
        local.get 0
        i32.load offset=16
        local.get 2
        i32.load offset=4
        i32.const 1
        i32.and
        i32.sub
        i32.store offset=16
      end
      local.get 2
      local.get 1
      i32.load
      i32.store
      local.get 3
      i32.load
      local.set 1
      local.get 2
      local.get 6
      i32.const 2
      i32.shl
      i32.const 3
      i32.or
      i32.store offset=4
      local.get 2
      local.get 1
      i32.store offset=8
      i32.const 1
      local.set 4
      local.get 0
      local.get 0
      i32.load offset=20
      i32.const 1
      i32.add
      local.tee 1
      i32.store offset=20
      local.get 0
      local.get 0
      i32.load offset=16
      i32.const 1
      i32.add
      i32.store offset=16
      local.get 9
      local.get 0
      i32.load16_u offset=14
      i32.le_u
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=24
      local.tee 2
      local.get 1
      i32.const 3
      i32.shl
      i32.ge_u
      br_if 0 (;@1;)
      local.get 0
      local.get 2
      i32.const 8
      i32.sub
      call $fn_1885
      drop
    end
    local.get 4)
  ;; Function 1885
  ;; Public source: hb_hashmap_t<hb_hashmap_t<unsigned int, Triple, false> const*, unsigned int, false>::alloc(unsigned int) | third_party/externals/harfbuzz/src/hb-subset-table-color.cc (shared by several files) | match: exact
  (func $fn_1885 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    local.get 0
    i32.load8_u offset=12
    i32.const 1
    i32.ne
    if  ;; label = @1
      i32.const 0
      return
    end
    block  ;; label = @1
      local.get 1
      if  ;; label = @2
        local.get 0
        i32.load offset=24
        local.get 1
        i32.const 1
        i32.shr_u
        local.get 1
        i32.add
        i32.gt_u
        br_if 1 (;@1;)
      end
      i32.const 12
      i32.const 32
      i32.const 4
      local.get 0
      i32.load offset=16
      local.tee 2
      local.get 1
      local.get 1
      local.get 2
      i32.lt_u
      select
      i32.const 1
      i32.shl
      local.tee 1
      local.get 1
      i32.const 4
      i32.le_u
      select
      i32.clz
      local.tee 5
      i32.sub
      local.tee 2
      i32.shl
      local.tee 3
      call $malloc
      local.tee 4
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store8 offset=12
        i32.const 0
        return
      end
      block  ;; label = @2
        local.get 1
        i32.const 536870911
        i32.gt_u
        br_if 0 (;@2;)
        local.get 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        i32.const 0
        local.get 3
        memory.fill
      end
      local.get 0
      i64.const 0
      i64.store offset=16 align=4
      local.get 0
      i32.load offset=24
      local.set 3
      local.get 0
      i32.const -1
      local.get 2
      i32.shl
      i32.const -1
      i32.xor
      i32.store offset=24
      i32.const 0
      local.set 1
      local.get 3
      i32.const 1
      i32.add
      i32.const 0
      local.get 3
      select
      local.set 3
      local.get 0
      i32.load offset=32
      local.set 6
      local.get 5
      if (result i32)  ;; label = @2
        local.get 2
        i32.const 2
        i32.shl
        i32.const 848448
        i32.add
        i32.load
      else
        i32.const 2147483647
      end
      local.set 5
      local.get 0
      local.get 4
      i32.store offset=32
      local.get 0
      local.get 5
      i32.store offset=28
      local.get 0
      local.get 2
      i32.const 1
      i32.shl
      i32.store16 offset=14
      local.get 3
      if  ;; label = @2
        loop  ;; label = @3
          local.get 6
          local.get 1
          i32.const 12
          i32.mul
          i32.add
          local.tee 2
          i32.load offset=4
          local.tee 4
          i32.const 1
          i32.and
          if  ;; label = @4
            local.get 0
            local.get 2
            local.get 4
            i32.const 2
            i32.shr_u
            local.get 2
            i32.const 8
            i32.add
            call $fn_1884
            drop
          end
          local.get 1
          i32.const 1
          i32.add
          local.tee 1
          local.get 3
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 6
      call $free
    end
    i32.const 1)
  ;; Function 1886
  (func $fn_1886 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.load
          i32.const 1
          i32.sub
          i32.const -2
          i32.lt_u
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 1
        i32.const 96
        i32.mul
        call $malloc
        local.tee 4
        i32.eqz
        if  ;; label = @3
          i32.const 0
          return
        end
        local.get 0
        i32.load offset=4
        if  ;; label = @3
          loop  ;; label = @4
            local.get 4
            local.get 5
            i32.const 96
            i32.mul
            local.tee 6
            i32.add
            local.tee 1
            i32.const 0
            i32.const 96
            memory.fill
            local.get 1
            i32.const 1
            i32.atomic.store offset=12
            local.get 1
            i32.const 1
            i32.atomic.store8 offset=16
            local.get 1
            i32.const 0
            i32.atomic.store offset=20
            local.get 1
            i32.const 1
            i32.store8 offset=24
            local.get 1
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=26 align=2
            local.get 1
            i64.const 0
            i64.store offset=40 align=2
            local.get 1
            i32.const 1
            i32.atomic.store offset=48
            local.get 1
            i32.const 1
            i32.atomic.store8 offset=52
            local.get 1
            i32.const 0
            i32.atomic.store offset=56
            local.get 1
            i32.const 1
            i32.store8 offset=60
            local.get 1
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=62 align=2
            local.get 1
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=78 align=2
            local.get 1
            i32.load
            local.set 3
            local.get 1
            local.get 0
            i32.load offset=8
            local.get 6
            i32.add
            local.tee 2
            i32.load
            i32.store
            local.get 2
            local.get 3
            i32.store
            local.get 1
            i32.load offset=4
            local.set 3
            local.get 1
            local.get 2
            i32.load offset=4
            i32.store offset=4
            local.get 2
            local.get 3
            i32.store offset=4
            local.get 1
            i32.load offset=8
            local.set 3
            local.get 1
            local.get 2
            i32.load offset=8
            i32.store offset=8
            local.get 2
            local.get 3
            i32.store offset=8
            block  ;; label = @5
              local.get 1
              i32.load8_u offset=24
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 2
              i32.load8_u offset=24
              i32.const 1
              i32.and
              i32.eqz
              br_if 0 (;@5;)
              local.get 1
              i32.load16_u offset=26
              local.set 3
              local.get 1
              local.get 2
              i32.load16_u offset=26
              i32.store16 offset=26
              local.get 2
              local.get 3
              i32.store16 offset=26
              local.get 1
              i32.load offset=28
              local.set 3
              local.get 1
              local.get 2
              i32.load offset=28
              i32.store offset=28
              local.get 2
              local.get 3
              i32.store offset=28
              local.get 1
              i32.load offset=32
              local.set 3
              local.get 1
              local.get 2
              i32.load offset=32
              i32.store offset=32
              local.get 2
              local.get 3
              i32.store offset=32
              local.get 1
              i32.load offset=36
              local.set 3
              local.get 1
              local.get 2
              i32.load offset=36
              i32.store offset=36
              local.get 2
              local.get 3
              i32.store offset=36
              local.get 1
              i32.load offset=40
              local.set 3
              local.get 1
              local.get 2
              i32.load offset=40
              i32.store offset=40
              local.get 2
              local.get 3
              i32.store offset=40
              local.get 1
              i32.load offset=44
              local.set 3
              local.get 1
              local.get 2
              i32.load offset=44
              i32.store offset=44
              local.get 2
              local.get 3
              i32.store offset=44
            end
            block  ;; label = @5
              local.get 1
              i32.load8_u offset=60
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 2
              i32.load8_u offset=60
              i32.const 1
              i32.and
              i32.eqz
              br_if 0 (;@5;)
              local.get 1
              i32.load16_u offset=62
              local.set 3
              local.get 1
              local.get 2
              i32.load16_u offset=62
              i32.store16 offset=62
              local.get 2
              local.get 3
              i32.store16 offset=62
              local.get 1
              i32.load offset=64
              local.set 3
              local.get 1
              local.get 2
              i32.load offset=64
              i32.store offset=64
              local.get 2
              local.get 3
              i32.store offset=64
              local.get 1
              i32.load offset=68
              local.set 3
              local.get 1
              local.get 2
              i32.load offset=68
              i32.store offset=68
              local.get 2
              local.get 3
              i32.store offset=68
              local.get 1
              i32.load offset=72
              local.set 3
              local.get 1
              local.get 2
              i32.load offset=72
              i32.store offset=72
              local.get 2
              local.get 3
              i32.store offset=72
              local.get 1
              i32.load offset=76
              local.set 3
              local.get 1
              local.get 2
              i32.load offset=76
              i32.store offset=76
              local.get 2
              local.get 3
              i32.store offset=76
              local.get 1
              i32.load offset=80
              local.set 3
              local.get 1
              local.get 2
              i32.load offset=80
              i32.store offset=80
              local.get 2
              local.get 3
              i32.store offset=80
            end
            local.get 1
            local.get 2
            i64.load offset=84 align=4
            i64.store offset=84 align=4
            local.get 1
            local.get 2
            i32.load16_u offset=92
            i32.store16 offset=92
            local.get 0
            i32.load offset=8
            local.get 6
            i32.add
            call $fn_1435
            drop
            local.get 5
            i32.const 1
            i32.add
            local.tee 5
            local.get 0
            i32.load offset=4
            i32.lt_u
            br_if 0 (;@4;)
          end
        end
        local.get 0
        i32.load
        i32.const 1
        i32.sub
        i32.const -2
        i32.ge_u
        br_if 1 (;@1;)
      end
      local.get 0
      i32.load offset=8
      call $free
    end
    local.get 4)
  ;; Function 1887
  ;; Public source: bool OT::OffsetTo<OT::ItemVariationStore, OT::NumType<true, unsigned int, 4u>, void, true>::serialize_serialize<bool, hb_vector_t<unsigned int, false>&, hb_vector_t<hb_hashmap_t<unsigned int, Triple, false> const*, false> const&, hb_vector_t<OT::delta_row_encoding_t, false> const&>(hb_serialize_context_t*, bool&&, hb_vector_t<unsigned int, false>&, hb_vector_t<hb_hashmap_t<unsigned int, Triple, false> const*, false> const&, hb_vector_t<OT::delta_row_encoding_t, false> const&) | third_party/externals/harfbuzz/src/hb-subset-table-color.cc (shared by several files) | match: exact
  (func $fn_1887 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.const 0
    i32.store align=1
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          call $fn_239
          local.get 1
          local.get 2
          i32.load8_u
          local.get 3
          local.get 4
          local.get 5
          call $fn_4123
          local.tee 4
          if  ;; label = @4
            local.get 1
            i32.const 1
            call $fn_240
            local.tee 7
            i32.eqz
            br_if 1 (;@3;)
            local.get 1
            i32.load offset=24
            br_if 1 (;@3;)
            local.get 1
            i32.load offset=44
            local.tee 2
            i32.const 8
            i32.add
            local.get 2
            i32.load offset=12
            i32.const 1
            i32.add
            local.tee 3
            i32.const 0
            local.get 3
            i32.const 0
            i32.gt_s
            select
            local.tee 3
            i32.const 0
            call $fn_223
            i32.eqz
            br_if 2 (;@2;)
            block  ;; label = @5
              local.get 3
              local.get 2
              i32.load offset=12
              local.tee 5
              i32.le_u
              br_if 0 (;@5;)
              local.get 3
              local.get 5
              i32.sub
              i32.const 12
              i32.mul
              local.tee 6
              i32.eqz
              br_if 0 (;@5;)
              local.get 6
              i32.eqz
              br_if 0 (;@5;)
              local.get 2
              i32.load offset=16
              local.get 5
              i32.const 12
              i32.mul
              i32.add
              i32.const 0
              local.get 6
              memory.fill
            end
            local.get 2
            local.get 3
            i32.store offset=12
            local.get 2
            i32.load offset=16
            local.get 3
            i32.const 12
            i32.mul
            i32.add
            i32.const 12
            i32.sub
            local.set 5
            br 3 (;@1;)
          end
          local.get 1
          call $fn_254
        end
        local.get 4
        return
      end
      i32.const 1858944
      local.tee 5
      i32.const 810032
      i64.load
      i64.store
      i32.const 1858952
      i32.const 810040
      i32.load
      i32.store
    end
    local.get 1
    i32.load offset=44
    i32.load offset=8
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load offset=24
      i32.const 1
      i32.or
      i32.store offset=24
    end
    local.get 5
    local.get 7
    i32.store offset=8
    local.get 5
    local.get 5
    i32.load
    i32.const -64
    i32.and
    i32.const 4
    i32.or
    i32.store
    local.get 1
    i32.load offset=44
    i32.load
    local.set 1
    local.get 5
    i32.const 4
    i32.store
    local.get 5
    local.get 0
    local.get 1
    i32.sub
    i32.store offset=4
    local.get 4)
  ;; Function 1888
  (func $fn_1888 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 96
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    i32.const 1
    i32.atomic.store offset=36
    local.get 4
    i32.const 1
    i32.atomic.store8 offset=40
    local.get 4
    i32.const 0
    i32.atomic.store offset=44
    local.get 4
    i32.const 0
    i32.store offset=52
    local.get 4
    i32.const 1
    i32.store8 offset=48
    local.get 4
    i32.const 0
    i32.atomic.store offset=56
    local.get 4
    i32.const 0
    i32.store8 offset=84
    local.get 4
    i64.const 0
    i64.store offset=76 align=4
    local.get 4
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=60 align=4
    local.get 4
    i32.const 48
    i32.add
    local.set 17
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load16_u align=1
          local.tee 10
          i32.const 8
          i32.shl
          local.get 10
          i32.const 8
          i32.shr_u
          i32.or
          local.tee 21
          i32.const 65535
          i32.and
          i32.const 1
          i32.sub
          br_table 1 (;@2;) 0 (;@3;) 2 (;@1;)
        end
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load16_u offset=2 align=1
            local.tee 6
            if  ;; label = @5
              local.get 0
              i32.load16_u offset=4 align=1
              local.tee 5
              i32.const 8
              i32.shl
              local.get 5
              i32.const 8
              i32.shr_u
              i32.or
              i32.const 65535
              i32.and
              local.set 8
              local.get 6
              br_if 1 (;@4;)
            end
            i32.const 810682
            local.tee 7
            i32.load16_u align=1
            local.tee 5
            i32.const 8
            i32.shl
            local.get 5
            i32.const 8
            i32.shr_u
            i32.or
            local.set 6
            br 1 (;@3;)
          end
          local.get 0
          i32.load16_u offset=4 align=1
          local.tee 5
          i32.const 8
          i32.shl
          local.get 5
          i32.const 8
          i32.shr_u
          i32.or
          local.set 6
          local.get 0
          i32.load16_u offset=2 align=1
          i32.eqz
          if  ;; label = @4
            i32.const 810682
            local.set 7
            br 1 (;@3;)
          end
          local.get 0
          i32.const 4
          i32.add
          local.set 7
        end
        i32.const 0
        local.set 5
        local.get 6
        i32.const 65535
        i32.and
        local.get 7
        i32.load16_u offset=2 align=1
        local.tee 6
        i32.const 8
        i32.shl
        local.get 6
        i32.const 8
        i32.shr_u
        i32.or
        i32.const 65535
        i32.and
        i32.le_u
        br_if 0 (;@2;)
        local.get 0
        i32.load16_u offset=2 align=1
        local.tee 5
        i32.const 8
        i32.shl
        local.get 5
        i32.const 8
        i32.shr_u
        i32.or
        i32.const 65535
        i32.and
        local.set 5
        i32.const 0
        local.set 8
      end
      local.get 1
      i32.load16_u align=1
      local.tee 6
      i32.const 8
      i32.shl
      local.get 6
      i32.const 8
      i32.shr_u
      i32.or
      i32.const 65535
      i32.and
      local.set 11
      local.get 1
      i32.const 2
      i32.add
      local.set 15
      block  ;; label = @2
        local.get 5
        local.get 0
        i32.load16_u offset=2 align=1
        local.tee 1
        i32.const 8
        i32.shl
        local.get 1
        i32.const 8
        i32.shr_u
        i32.or
        i32.const 65535
        i32.and
        local.tee 1
        i32.ge_u
        br_if 0 (;@2;)
        local.get 6
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.const 8
        i32.add
        local.set 18
        local.get 0
        i32.const 4
        i32.add
        local.set 12
        local.get 10
        i32.const 256
        i32.ne
        local.set 19
        loop  ;; label = @3
          local.get 8
          local.set 6
          local.get 19
          i32.eqz
          if  ;; label = @4
            local.get 12
            local.get 5
            i32.const 1
            i32.shl
            i32.add
            i32.load16_u align=1
            local.tee 1
            i32.const 8
            i32.shl
            local.get 1
            i32.const 8
            i32.shr_u
            i32.or
            i32.const 65535
            i32.and
            local.set 6
          end
          local.get 6
          i32.const 9
          i32.shr_u
          local.set 13
          local.get 2
          i32.load offset=32
          local.set 16
          block (result i32)  ;; label = @4
            i32.const 0
            block (result i32)  ;; label = @5
              block  ;; label = @6
                local.get 2
                i32.load offset=28
                local.tee 1
                local.get 2
                i32.atomic.load offset=20
                local.tee 7
                i32.le_u
                br_if 0 (;@6;)
                local.get 16
                local.get 7
                i32.const 3
                i32.shl
                i32.add
                local.tee 7
                i32.load
                local.get 13
                i32.ne
                br_if 0 (;@6;)
                local.get 2
                i32.load offset=44
                local.get 7
                i32.load offset=4
                i32.const 72
                i32.mul
                i32.add
                br 1 (;@5;)
              end
              i32.const 0
              local.get 1
              i32.const 0
              i32.le_s
              br_if 1 (;@4;)
              drop
              local.get 1
              i32.const 1
              i32.sub
              local.set 1
              i32.const 0
              local.set 7
              block  ;; label = @6
                loop  ;; label = @7
                  block  ;; label = @8
                    local.get 16
                    local.get 1
                    local.get 7
                    i32.add
                    i32.const 1
                    i32.shr_u
                    local.tee 14
                    i32.const 3
                    i32.shl
                    i32.add
                    local.tee 20
                    i32.load
                    local.tee 22
                    local.get 13
                    i32.gt_s
                    if  ;; label = @9
                      local.get 14
                      i32.const 1
                      i32.sub
                      local.set 1
                      br 1 (;@8;)
                    end
                    local.get 13
                    local.get 22
                    i32.eq
                    br_if 2 (;@6;)
                    local.get 14
                    i32.const 1
                    i32.add
                    local.set 7
                  end
                  local.get 1
                  local.get 7
                  i32.ge_s
                  br_if 0 (;@7;)
                end
                i32.const 0
                br 2 (;@4;)
              end
              local.get 2
              local.get 14
              i32.atomic.store offset=20
              local.get 2
              i32.load offset=44
              local.get 20
              i32.load offset=4
              i32.const 72
              i32.mul
              i32.add
            end
            local.tee 1
            i32.eqz
            br_if 0 (;@4;)
            drop
            local.get 1
            local.get 6
            i32.const 3
            i32.shr_u
            i32.const 56
            i32.and
            i32.add
            i64.load offset=8
            local.get 6
            i32.const 63
            i32.and
            i64.extend_i32_u
            i64.shr_u
            i32.wrap_i64
            i32.const 1
            i32.and
          end
          local.get 2
          i32.load8_u offset=48
          i32.ne
          if  ;; label = @4
            local.get 0
            i32.load16_u offset=2 align=1
            local.tee 1
            i32.const 8
            i32.shl
            local.get 1
            i32.const 8
            i32.shr_u
            i32.or
            i32.const 65535
            i32.and
            local.set 1
            br 2 (;@2;)
          end
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 21
                i32.const 65535
                i32.and
                i32.const 1
                i32.sub
                br_table 0 (;@6;) 1 (;@5;) 2 (;@4;)
              end
              local.get 5
              i32.const 1
              i32.add
              local.set 5
              br 1 (;@4;)
            end
            block  ;; label = @5
              block  ;; label = @6
                i32.const 810682
                local.get 12
                local.get 5
                i32.const 6
                i32.mul
                i32.add
                local.get 0
                i32.load16_u offset=2 align=1
                local.tee 6
                local.tee 1
                i32.const 8
                i32.shl
                local.get 1
                i32.const 8
                i32.shr_u
                i32.or
                i32.const 65535
                i32.and
                local.get 5
                i32.le_u
                select
                i32.load16_u offset=2 align=1
                local.tee 1
                i32.const 8
                i32.shl
                local.get 1
                i32.const 8
                i32.shr_u
                i32.or
                i32.const 65535
                i32.and
                local.get 8
                i32.le_u
                if  ;; label = @7
                  i32.const 0
                  local.set 8
                  local.get 5
                  i32.const 1
                  i32.add
                  local.tee 5
                  local.get 6
                  local.tee 1
                  i32.const 8
                  i32.shl
                  local.get 1
                  i32.const 8
                  i32.shr_u
                  i32.or
                  i32.const 65535
                  i32.and
                  local.tee 1
                  i32.ge_u
                  br_if 3 (;@4;)
                  local.get 18
                  local.get 5
                  i32.const 6
                  i32.mul
                  local.tee 7
                  i32.add
                  i32.load16_u align=1
                  local.tee 6
                  i32.const 8
                  i32.shl
                  local.get 6
                  i32.const 8
                  i32.shr_u
                  i32.or
                  i32.const 65535
                  i32.and
                  local.tee 6
                  local.get 9
                  i32.const 1
                  i32.add
                  i32.ne
                  br_if 1 (;@6;)
                  local.get 7
                  local.get 12
                  i32.add
                  i32.load16_u align=1
                  local.tee 1
                  i32.const 8
                  i32.shl
                  local.get 1
                  i32.const 8
                  i32.shr_u
                  i32.or
                  i32.const 65535
                  i32.and
                  local.set 8
                  br 2 (;@5;)
                end
                local.get 8
                i32.const 1
                i32.add
                local.set 8
                local.get 9
                i32.const 1
                i32.add
                local.set 9
                br 2 (;@4;)
              end
              local.get 1
              local.set 5
            end
            local.get 6
            local.set 9
          end
          local.get 15
          i32.const 4
          i32.add
          local.set 15
          local.get 11
          i32.const 1
          i32.sub
          local.set 11
          local.get 5
          local.get 0
          i32.load16_u offset=2 align=1
          local.tee 1
          i32.const 8
          i32.shl
          local.get 1
          i32.const 8
          i32.shr_u
          i32.or
          i32.const 65535
          i32.and
          local.tee 1
          i32.ge_u
          br_if 1 (;@2;)
          local.get 11
          br_if 0 (;@3;)
        end
      end
      local.get 1
      local.get 5
      i32.le_u
      br_if 0 (;@1;)
      local.get 11
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 8
      i32.add
      local.set 18
      local.get 0
      i32.const 4
      i32.add
      local.set 12
      local.get 10
      i32.const 256
      i32.ne
      local.set 14
      loop  ;; label = @2
        block  ;; label = @3
          local.get 14
          br_if 0 (;@3;)
        end
        local.get 15
        i32.load16_u align=1
        local.tee 1
        i32.const 8
        i32.shl
        local.get 1
        i32.const 8
        i32.shr_u
        i32.or
        i32.const 65535
        i32.and
        local.set 1
        block  ;; label = @3
          local.get 4
          i32.load8_u offset=84
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 17
            local.get 1
            call $fn_265
            br 1 (;@3;)
          end
          local.get 4
          i32.load8_u offset=48
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 4
          i32.const -1
          i32.store offset=52
          local.get 17
          local.get 1
          call $fn_243
          local.tee 6
          i32.eqz
          br_if 0 (;@3;)
          local.get 6
          local.get 1
          i32.const 3
          i32.shr_u
          i32.const 56
          i32.and
          i32.add
          local.tee 7
          local.get 7
          i64.load offset=8
          i64.const 1
          local.get 1
          i32.const 63
          i32.and
          i64.extend_i32_u
          i64.shl
          i64.or
          i64.store offset=8
          local.get 6
          i32.const -1
          i32.store
        end
        block  ;; label = @3
          loop  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 21
                  i32.const 65535
                  i32.and
                  i32.const 1
                  i32.sub
                  br_table 0 (;@7;) 1 (;@6;) 2 (;@5;)
                end
                local.get 5
                i32.const 1
                i32.add
                local.set 5
                br 1 (;@5;)
              end
              block  ;; label = @6
                i32.const 810682
                local.get 12
                local.get 5
                i32.const 6
                i32.mul
                i32.add
                local.get 0
                i32.load16_u offset=2 align=1
                local.tee 6
                local.tee 1
                i32.const 8
                i32.shl
                local.get 1
                i32.const 8
                i32.shr_u
                i32.or
                i32.const 65535
                i32.and
                local.get 5
                i32.le_u
                select
                i32.load16_u offset=2 align=1
                local.tee 1
                i32.const 8
                i32.shl
                local.get 1
                i32.const 8
                i32.shr_u
                i32.or
                i32.const 65535
                i32.and
                local.get 8
                i32.le_u
                if  ;; label = @7
                  i32.const 0
                  local.set 8
                  local.get 5
                  i32.const 1
                  i32.add
                  local.tee 5
                  local.get 6
                  local.tee 1
                  i32.const 8
                  i32.shl
                  local.get 1
                  i32.const 8
                  i32.shr_u
                  i32.or
                  i32.const 65535
                  i32.and
                  local.tee 6
                  i32.ge_u
                  br_if 2 (;@5;)
                  local.get 18
                  local.get 5
                  i32.const 6
                  i32.mul
                  local.tee 7
                  i32.add
                  i32.load16_u align=1
                  local.tee 1
                  i32.const 8
                  i32.shl
                  local.get 1
                  i32.const 8
                  i32.shr_u
                  i32.or
                  i32.const 65535
                  i32.and
                  local.tee 1
                  local.get 9
                  i32.const 1
                  i32.add
                  i32.ne
                  br_if 1 (;@6;)
                  local.get 7
                  local.get 12
                  i32.add
                  i32.load16_u align=1
                  local.tee 9
                  i32.const 8
                  i32.shl
                  local.get 9
                  i32.const 8
                  i32.shr_u
                  i32.or
                  i32.const 65535
                  i32.and
                  local.set 8
                  local.get 1
                  local.set 9
                  br 2 (;@5;)
                end
                local.get 8
                i32.const 1
                i32.add
                local.set 8
                local.get 9
                i32.const 1
                i32.add
                local.set 9
                br 1 (;@5;)
              end
              local.get 1
              local.set 9
              local.get 6
              local.set 5
            end
            local.get 0
            i32.load16_u offset=2 align=1
            local.tee 1
            i32.const 8
            i32.shl
            local.get 1
            i32.const 8
            i32.shr_u
            i32.or
            i32.const 65535
            i32.and
            local.set 1
            local.get 15
            i32.const 4
            i32.add
            local.set 15
            local.get 11
            i32.const 1
            i32.sub
            local.tee 11
            i32.const 0
            i32.ne
            local.set 7
            local.get 11
            i32.eqz
            br_if 1 (;@3;)
            local.get 1
            local.get 5
            i32.le_u
            br_if 1 (;@3;)
            local.get 8
            local.set 6
            local.get 14
            i32.eqz
            if  ;; label = @5
              local.get 12
              local.get 5
              i32.const 1
              i32.shl
              i32.add
              i32.load16_u align=1
              local.tee 1
              i32.const 8
              i32.shl
              local.get 1
              i32.const 8
              i32.shr_u
              i32.or
              i32.const 65535
              i32.and
              local.set 6
            end
            local.get 6
            i32.const 9
            i32.shr_u
            local.set 10
            local.get 2
            i32.load offset=32
            local.set 16
            block (result i32)  ;; label = @5
              i32.const 0
              block (result i32)  ;; label = @6
                block  ;; label = @7
                  local.get 2
                  i32.load offset=28
                  local.tee 1
                  local.get 2
                  i32.atomic.load offset=20
                  local.tee 7
                  i32.le_u
                  br_if 0 (;@7;)
                  local.get 16
                  local.get 7
                  i32.const 3
                  i32.shl
                  i32.add
                  local.tee 7
                  i32.load
                  local.get 10
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 2
                  i32.load offset=44
                  local.get 7
                  i32.load offset=4
                  i32.const 72
                  i32.mul
                  i32.add
                  br 1 (;@6;)
                end
                i32.const 0
                local.get 1
                i32.const 0
                i32.le_s
                br_if 1 (;@5;)
                drop
                local.get 1
                i32.const 1
                i32.sub
                local.set 1
                i32.const 0
                local.set 7
                block  ;; label = @7
                  loop  ;; label = @8
                    block  ;; label = @9
                      local.get 16
                      local.get 1
                      local.get 7
                      i32.add
                      i32.const 1
                      i32.shr_u
                      local.tee 13
                      i32.const 3
                      i32.shl
                      i32.add
                      local.tee 19
                      i32.load
                      local.tee 20
                      local.get 10
                      i32.gt_s
                      if  ;; label = @10
                        local.get 13
                        i32.const 1
                        i32.sub
                        local.set 1
                        br 1 (;@9;)
                      end
                      local.get 10
                      local.get 20
                      i32.eq
                      br_if 2 (;@7;)
                      local.get 13
                      i32.const 1
                      i32.add
                      local.set 7
                    end
                    local.get 1
                    local.get 7
                    i32.ge_s
                    br_if 0 (;@8;)
                  end
                  i32.const 0
                  br 2 (;@5;)
                end
                local.get 2
                local.get 13
                i32.atomic.store offset=20
                local.get 2
                i32.load offset=44
                local.get 19
                i32.load offset=4
                i32.const 72
                i32.mul
                i32.add
              end
              local.tee 1
              i32.eqz
              br_if 0 (;@5;)
              drop
              local.get 1
              local.get 6
              i32.const 3
              i32.shr_u
              i32.const 56
              i32.and
              i32.add
              i64.load offset=8
              local.get 6
              i32.const 63
              i32.and
              i64.extend_i32_u
              i64.shr_u
              i32.wrap_i64
              i32.const 1
              i32.and
            end
            local.get 2
            i32.load8_u offset=48
            i32.eq
            br_if 0 (;@4;)
          end
          local.get 0
          i32.load16_u offset=2 align=1
          local.tee 1
          i32.const 8
          i32.shl
          local.get 1
          i32.const 8
          i32.shr_u
          i32.or
          i32.const 65535
          i32.and
          local.set 1
          i32.const 1
          local.set 7
        end
        local.get 7
        i32.eqz
        br_if 1 (;@1;)
        local.get 1
        local.get 5
        i32.gt_u
        br_if 0 (;@2;)
      end
    end
    local.get 4
    i32.const 0
    i32.store offset=32
    local.get 4
    local.get 4
    i32.const 20
    i32.add
    local.get 17
    call $fn_271
    local.tee 0
    i32.load offset=8
    i32.store offset=16
    local.get 4
    local.get 0
    i64.load align=4
    i64.store offset=8
    local.get 4
    i32.load offset=12
    local.tee 1
    i32.const -1
    i32.ne
    if  ;; label = @1
      local.get 4
      i32.const 8
      i32.add
      i32.const 4
      i32.or
      local.set 9
      loop  ;; label = @2
        local.get 4
        local.get 1
        i32.store offset=92
        block  ;; label = @3
          block  ;; label = @4
            local.get 3
            i32.load offset=32
            local.tee 0
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            local.get 1
            i32.const 506952113
            i32.mul
            i32.const 1073741823
            i32.and
            local.get 3
            i32.load offset=28
            i32.rem_u
            local.tee 7
            i32.const 12
            i32.mul
            i32.add
            local.tee 5
            i32.load offset=4
            local.tee 2
            i32.const 2
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            local.get 5
            i32.load
            i32.ne
            if  ;; label = @5
              local.get 3
              i32.load offset=24
              local.set 5
              i32.const 0
              local.set 6
              loop  ;; label = @6
                local.get 0
                local.get 6
                i32.const 1
                i32.add
                local.tee 6
                local.get 7
                i32.add
                local.get 5
                i32.and
                local.tee 7
                i32.const 12
                i32.mul
                i32.add
                local.tee 8
                i32.load offset=4
                local.tee 2
                i32.const 2
                i32.and
                i32.eqz
                br_if 2 (;@4;)
                local.get 8
                i32.load
                local.get 1
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 2
            i32.const 1
            i32.and
            br_if 1 (;@3;)
          end
          local.get 3
          local.get 4
          i32.const 92
          i32.add
          local.get 1
          i32.const -1640531535
          i32.mul
          local.get 4
          i32.const 32
          i32.add
          i32.const 1
          call $fn_371
          drop
          local.get 4
          local.get 4
          i32.load offset=32
          i32.const 1
          i32.add
          i32.store offset=32
        end
        block  ;; label = @3
          local.get 4
          i32.load offset=8
          local.tee 1
          i32.load8_u offset=36
          i32.eqz
          if  ;; label = @4
            local.get 1
            local.get 9
            call $fn_221
            drop
            br 1 (;@3;)
          end
          local.get 4
          local.get 4
          i32.load offset=12
          local.tee 0
          i32.store offset=92
          local.get 0
          i32.const -2
          i32.eq
          if  ;; label = @4
            local.get 4
            i32.const -1
            i32.store offset=12
            br 1 (;@3;)
          end
          local.get 4
          local.get 0
          i32.store offset=88
          local.get 1
          local.get 4
          i32.const 88
          i32.add
          local.tee 2
          call $fn_221
          drop
          local.get 4
          local.get 0
          i32.const 1
          i32.add
          local.tee 5
          local.get 4
          i32.load offset=88
          i32.ge_u
          if (result i32)  ;; label = @4
            local.get 4
            local.get 0
            i32.store offset=88
            local.get 1
            local.get 4
            i32.const 92
            i32.add
            local.get 2
            call $fn_256
            local.get 4
            i32.load offset=88
            i32.const 1
            i32.add
          else
            local.get 5
          end
          i32.store offset=12
        end
        local.get 4
        i32.load offset=16
        local.tee 0
        if  ;; label = @3
          local.get 4
          local.get 0
          i32.const 1
          i32.sub
          i32.store offset=16
        end
        local.get 4
        i32.load offset=12
        local.tee 1
        i32.const -1
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 4
    i32.const 36
    i32.add
    call $fn_267
    local.get 4
    i32.load offset=72
    i32.const 1
    i32.sub
    i32.const -3
    i32.le_u
    if  ;; label = @1
      local.get 4
      i32.const 0
      i32.store offset=76
      local.get 4
      i32.load offset=80
      call $free
    end
    local.get 4
    i32.const 0
    i32.store offset=80
    local.get 4
    i64.const 0
    i64.store offset=72 align=4
    local.get 4
    i32.load offset=60
    i32.const 1
    i32.sub
    i32.const -3
    i32.le_u
    if  ;; label = @1
      local.get 4
      i32.const 0
      i32.store offset=64
      local.get 4
      i32.load offset=68
      call $free
    end
    local.get 4
    i32.const 96
    i32.add
    global.set 0)
  ;; Function 1889
  (func $fn_1889 (type 2) (param i32 i32)
    (local i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load16_u offset=6 align=1
      local.tee 2
      if (result i32)  ;; label = @2
        local.get 0
        local.get 2
        i32.const 8
        i32.shl
        local.get 2
        i32.const 8
        i32.shr_u
        i32.or
        i32.const 65535
        i32.and
        i32.add
      else
        i32.const 810032
      end
      local.tee 2
      i32.load16_u offset=4 align=1
      i32.const 128
      i32.ne
      br_if 0 (;@1;)
      local.get 2
      i32.load align=1
      local.tee 2
      i32.const 24
      i32.shl
      local.get 2
      i32.const 65280
      i32.and
      i32.const 8
      i32.shl
      i32.or
      local.get 2
      i32.const 8
      i32.shr_u
      i32.const 65280
      i32.and
      local.get 2
      i32.const 24
      i32.shr_u
      i32.or
      i32.or
      local.set 3
      local.get 1
      i32.load offset=4
      local.tee 5
      i32.const 12
      i32.add
      local.set 4
      local.get 5
      i32.load8_u offset=48
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 4
        local.get 3
        call $fn_265
        br 1 (;@1;)
      end
      local.get 2
      i32.const -1
      i32.eq
      br_if 0 (;@1;)
      local.get 4
      i32.load8_u
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      i32.const -1
      i32.store offset=16
      local.get 4
      local.get 3
      call $fn_243
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      local.get 3
      i32.const 3
      i32.shr_u
      i32.const 56
      i32.and
      i32.add
      local.tee 4
      local.get 4
      i64.load offset=8
      i64.const 1
      local.get 3
      i32.const 63
      i32.and
      i64.extend_i32_u
      i64.shl
      i64.or
      i64.store offset=8
      local.get 2
      i32.const -1
      i32.store
    end
    block  ;; label = @1
      local.get 0
      i32.load16_u offset=8 align=1
      local.tee 2
      if (result i32)  ;; label = @2
        local.get 0
        local.get 2
        i32.const 8
        i32.shl
        local.get 2
        i32.const 8
        i32.shr_u
        i32.or
        i32.const 65535
        i32.and
        i32.add
      else
        i32.const 810032
      end
      local.tee 0
      i32.load16_u offset=4 align=1
      i32.const 128
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load align=1
      local.tee 0
      i32.const 24
      i32.shl
      local.get 0
      i32.const 65280
      i32.and
      i32.const 8
      i32.shl
      i32.or
      local.get 0
      i32.const 8
      i32.shr_u
      i32.const 65280
      i32.and
      local.get 0
      i32.const 24
      i32.shr_u
      i32.or
      i32.or
      local.set 2
      local.get 1
      i32.load offset=4
      local.tee 3
      i32.const 12
      i32.add
      local.set 1
      local.get 3
      i32.load8_u offset=48
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 1
        local.get 2
        call $fn_265
        return
      end
      local.get 0
      i32.const -1
      i32.eq
      br_if 0 (;@1;)
      local.get 1
      i32.load8_u
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.const -1
      i32.store offset=16
      local.get 1
      local.get 2
      call $fn_243
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 2
      i32.const 3
      i32.shr_u
      i32.const 56
      i32.and
      i32.add
      local.tee 1
      local.get 1
      i64.load offset=8
      i64.const 1
      local.get 2
      i32.const 63
      i32.and
      i64.extend_i32_u
      i64.shl
      i64.or
      i64.store offset=8
      local.get 0
      i32.const -1
      i32.store
    end)
  ;; Function 1890
  (func $fn_1890 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i64 i64 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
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
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=4 align=4
    local.get 0
    i32.const 0
    i32.store offset=20
    block (result i32)  ;; label = @1
      local.get 2
      i32.eqz
      if  ;; label = @2
        i32.const 0
        local.set 1
        i32.const 0
        br 1 (;@1;)
      end
      local.get 2
      local.get 2
      i32.load
      i32.load offset=44
      call_indirect (type 1)
      local.tee 3
      if  ;; label = @2
        local.get 4
        i32.const 8
        i32.add
        local.get 3
        call $fn_1728
        i64.const -2147483647
        i64.const 2147483647
        local.get 4
        i64.load offset=8
        local.tee 8
        i64.const 32
        i64.shr_s
        local.tee 9
        local.get 2
        i64.load32_s offset=24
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
        i32.wrap_i64
        local.set 5
        i64.const -2147483647
        i64.const 2147483647
        local.get 8
        i64.extend32_s
        local.tee 8
        local.get 2
        i64.load32_s offset=20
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
        i32.wrap_i64
        local.set 1
        i64.const -2147483647
        local.get 8
        local.get 8
        i64.const -2147483647
        i64.le_s
        select
        i32.wrap_i64
        local.set 6
        local.get 3
        call $fn_1111
        local.set 3
        i64.const -2147483647
        local.get 9
        local.get 9
        i64.const -2147483647
        i64.le_s
        select
        i32.wrap_i64
        br 1 (;@1;)
      end
      local.get 2
      i32.load offset=28
      local.set 3
      local.get 2
      i32.load offset=24
      local.set 5
      local.get 2
      i32.load offset=20
      local.set 1
      i32.const 0
    end
    local.set 2
    local.get 0
    local.get 3
    i32.store offset=20
    local.get 0
    local.get 5
    i32.store offset=16
    local.get 0
    local.get 1
    i32.store offset=12
    local.get 0
    local.get 2
    i32.store offset=8
    local.get 0
    local.get 6
    i32.store offset=4
    local.get 4
    i32.const 16
    i32.add
    global.set 0
    local.get 0)
  ;; Function 1891
  ;; Public source: SkPDFGraphicState::GetSMaskGraphicState(SkPDFIndirectReference, bool, SkPDFGraphicState::SkPDFSMaskMode, SkPDFDocument*) | src/pdf/SkPDFGraphicState.cpp | match: likely
  (func $fn_1891 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 4
    global.set 0
    i32.const 70075
    local.set 5
    i32.const 16
    call $allocate_or_abort_207
    i32.const 52737
    call $fn_327
    local.set 6
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          br_table 1 (;@2;) 0 (;@3;) 2 (;@1;)
        end
        i32.const 24621
        local.set 5
      end
      local.get 6
      i32.const 72629
      local.get 5
      call $fn_455
    end
    local.get 6
    i32.const 77820
    local.get 0
    call $fn_358
    local.get 1
    if  ;; label = @1
      local.get 3
      i32.load offset=172
      local.tee 5
      i32.const -1
      i32.eq
      if  ;; label = @2
        local.get 4
        i32.const 8
        i32.add
        i32.const 847944
        i32.const 12
        i32.const 14
        i32.const 0
        call $fn_687
        i32.const 16
        call $allocate_or_abort_207
        i32.const 0
        call $fn_327
        local.tee 1
        i32.const 60117
        i32.const 4
        call $fn_340
        i32.const 16
        call $allocate_or_abort_207
        local.tee 0
        v128.const i32x4 0x001bfa3c 0x00000000 0x00000000 0x00000000
        v128.store align=4
        local.get 0
        i32.const 2
        call $fn_348
        local.get 0
        i32.const 0
        call $fn_354
        local.get 0
        i32.const 1
        call $fn_354
        local.get 4
        local.get 0
        i32.store offset=28
        local.get 1
        i32.const 49284
        local.get 4
        i32.const 28
        i32.add
        call $fn_326
        local.get 4
        i32.load offset=28
        local.set 0
        local.get 4
        i32.const 0
        i32.store offset=28
        local.get 0
        if  ;; label = @3
          local.get 0
          local.get 0
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        i32.const 16
        call $allocate_or_abort_207
        local.tee 0
        v128.const i32x4 0x001bfa3c 0x00000000 0x00000000 0x00000000
        v128.store align=4
        local.get 0
        i32.const 2
        call $fn_348
        local.get 0
        i32.const 0
        call $fn_354
        local.get 0
        i32.const 1
        call $fn_354
        local.get 4
        local.get 0
        i32.store offset=28
        local.get 1
        i32.const 61792
        local.get 4
        i32.const 28
        i32.add
        call $fn_326
        local.get 4
        i32.load offset=28
        local.set 0
        local.get 4
        i32.const 0
        i32.store offset=28
        local.get 0
        if  ;; label = @3
          local.get 0
          local.get 0
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        local.get 4
        i32.load offset=8
        local.set 0
        local.get 4
        i32.const 0
        i32.store offset=8
        local.get 4
        local.get 0
        i32.store offset=24
        local.get 1
        local.get 4
        i32.const 24
        i32.add
        call $via_images_deferred_from_encoded_data_1223
        local.get 3
        i32.const 1
        call $fn_806
        local.set 5
        block  ;; label = @3
          local.get 4
          i32.load offset=24
          local.tee 0
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.const -1
          i32.atomic.rmw.add
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=4
          local.tee 1
          if  ;; label = @4
            local.get 0
            i32.load offset=12
            local.get 0
            i32.load offset=8
            local.get 1
            call_indirect (type 2)
          end
          local.get 0
          call $free
        end
        block  ;; label = @3
          local.get 4
          i32.load offset=8
          local.tee 0
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.const -1
          i32.atomic.rmw.add
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=4
          local.tee 1
          if  ;; label = @4
            local.get 0
            i32.load offset=12
            local.get 0
            i32.load offset=8
            local.get 1
            call_indirect (type 2)
          end
          local.get 0
          call $free
        end
        local.get 3
        local.get 5
        i32.store offset=172
      end
      local.get 6
      i32.const 72663
      local.get 5
      call $fn_358
    end
    local.get 4
    i32.const 8
    i32.add
    i32.const 58858
    call $fn_327
    local.set 0
    local.get 4
    local.get 6
    i32.store offset=28
    local.get 0
    i32.const 52703
    local.get 4
    i32.const 28
    i32.add
    call $fn_326
    local.get 4
    i32.load offset=28
    local.set 1
    local.get 4
    i32.const 0
    i32.store offset=28
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 3
    local.get 0
    local.get 3
    i32.const 1
    i32.atomic.rmw.add offset=2940
    call $fn_515
    local.get 0
    call $fn_418
    drop
    local.get 4
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 1892
  ;; Public source: SkClipStack::pushElement(SkClipStack::Element const&) | src/core/SkClipStack.cpp | match: likely
  (func $fn_1892 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 v128)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 4
        i32.const 36
        i32.add
        local.get 0
        i32.const 1
        call $fn_3551
        local.tee 3
        call $fn_1798
        local.tee 2
        i32.eqz
        if  ;; label = @3
          i32.const 0
          local.set 2
          br 1 (;@2;)
        end
        local.get 1
        i32.load8_u offset=81
        i32.const 1
        i32.eq
        if  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load offset=24
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=32
            local.set 5
            loop  ;; label = @5
              local.get 0
              i32.load offset=4
              local.tee 2
              i32.load offset=68
              local.get 5
              i32.lt_s
              br_if 1 (;@4;)
              block  ;; label = @6
                local.get 2
                i32.load offset=64
                local.tee 3
                i32.eqz
                br_if 0 (;@6;)
                local.get 3
                i32.const -1
                i32.atomic.rmw.add offset=4
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 3
                local.get 3
                i32.load
                i32.load offset=8
                call_indirect (type 0)
              end
              local.get 2
              i32.load8_u offset=8
              i32.const 1
              i32.eq
              if  ;; label = @6
                local.get 2
                call $fn_217
                drop
              end
              local.get 0
              call $fn_2639
              local.get 0
              i32.load offset=24
              br_if 0 (;@5;)
            end
          end
          local.get 0
          i32.load offset=4
          local.set 2
          br 1 (;@2;)
        end
        local.get 2
        i32.load offset=76
        local.tee 5
        i32.eqz
        local.get 1
        i32.load offset=72
        local.tee 6
        i32.const 1
        i32.le_u
        i32.and
        br_if 1 (;@1;)
        local.get 6
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 2
        i32.load offset=68
        local.get 0
        i32.load offset=32
        i32.ne
        br_if 0 (;@2;)
        local.get 2
        i32.load offset=72
        i32.const 1
        i32.ne
        if  ;; label = @3
          local.get 2
          i32.load8_u offset=81
          i32.const 1
          i32.ne
          br_if 1 (;@2;)
        end
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 5
              br_table 4 (;@1;) 1 (;@4;) 2 (;@3;) 2 (;@3;) 0 (;@5;) 2 (;@3;)
            end
            local.get 1
            i32.load offset=76
            i32.const 4
            i32.ne
            br_if 2 (;@2;)
            local.get 1
            i32.load offset=64
            local.tee 0
            if  ;; label = @5
              local.get 0
              i32.const 1
              i32.atomic.rmw.add offset=4
              drop
            end
            local.get 4
            local.get 0
            i32.store offset=32
            local.get 2
            i32.load offset=64
            local.tee 0
            if  ;; label = @5
              local.get 0
              i32.const 1
              i32.atomic.rmw.add offset=4
              drop
            end
            local.get 4
            local.get 0
            i32.store offset=28
            local.get 4
            i32.const 8
            i32.add
            i32.const 5
            local.get 4
            i32.const 32
            i32.add
            local.get 4
            i32.const 28
            i32.add
            call $via_shader_make_blend_1495
            local.get 4
            i32.load offset=8
            local.set 1
            local.get 4
            i32.const 0
            i32.store offset=8
            local.get 2
            i32.load offset=64
            local.set 0
            local.get 2
            local.get 1
            i32.store offset=64
            block  ;; label = @5
              local.get 0
              i32.eqz
              br_if 0 (;@5;)
              local.get 0
              i32.const -1
              i32.atomic.rmw.add offset=4
              i32.const 1
              i32.eq
              if  ;; label = @6
                local.get 0
                local.get 0
                i32.load
                i32.load offset=8
                call_indirect (type 0)
              end
              local.get 4
              i32.load offset=8
              local.tee 0
              i32.eqz
              br_if 0 (;@5;)
              local.get 0
              i32.const -1
              i32.atomic.rmw.add offset=4
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 0
              local.get 0
              i32.load
              i32.load offset=8
              call_indirect (type 0)
            end
            block  ;; label = @5
              local.get 4
              i32.load offset=28
              local.tee 0
              i32.eqz
              br_if 0 (;@5;)
              local.get 0
              i32.const -1
              i32.atomic.rmw.add offset=4
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 0
              local.get 0
              i32.load
              i32.load offset=8
              call_indirect (type 0)
            end
            block  ;; label = @5
              local.get 4
              i32.load offset=32
              local.tee 0
              i32.eqz
              br_if 0 (;@5;)
              local.get 0
              i32.const -1
              i32.atomic.rmw.add offset=4
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 0
              local.get 0
              i32.load
              i32.load offset=8
              call_indirect (type 0)
            end
            local.get 2
            local.get 3
            call $fn_1798
            call $fn_2921
            br 3 (;@1;)
          end
          local.get 1
          i32.load offset=76
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 2
          local.get 1
          i32.const 12
          i32.add
          local.tee 5
          local.get 1
          i32.load8_u offset=80
          call $fn_4187
          i32.eqz
          br_if 1 (;@2;)
          local.get 4
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=8 align=8
          local.get 4
          i32.const 8
          i32.add
          local.get 2
          i32.const 12
          i32.add
          local.tee 0
          local.get 5
          call $fn_3104
          i32.eqz
          if  ;; label = @4
            local.get 2
            i32.const 0
            i32.store offset=76
            local.get 2
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=12 align=4
            local.get 2
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=84 align=4
            local.get 2
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=28 align=4
            local.get 2
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=44 align=4
            local.get 2
            i32.const 0
            i32.store offset=60
            local.get 2
            i64.const 0
            i64.store offset=97 align=1
            local.get 2
            i32.load8_u offset=8
            i32.const 1
            i32.eq
            if  ;; label = @5
              local.get 2
              call $fn_217
              drop
              local.get 2
              i32.const 0
              i32.store8 offset=8
            end
            local.get 2
            i32.load offset=64
            local.set 0
            local.get 2
            i32.const 0
            i32.store offset=64
            block  ;; label = @5
              local.get 0
              i32.eqz
              br_if 0 (;@5;)
              local.get 0
              i32.const -1
              i32.atomic.rmw.add offset=4
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 0
              local.get 0
              i32.load
              i32.load offset=8
              call_indirect (type 0)
            end
            local.get 2
            i32.const 1
            i32.store offset=108
            br 3 (;@1;)
          end
          local.get 0
          local.get 4
          i32.const 8
          i32.add
          call $fn_793
          if  ;; label = @4
            local.get 2
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=28 align=4
            local.get 2
            i32.const 1
            i32.store offset=60
            local.get 2
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=44 align=4
          end
          local.get 2
          local.get 1
          i32.load8_u offset=80
          i32.store8 offset=80
          local.get 2
          local.get 3
          call $fn_1798
          call $fn_2921
          br 2 (;@1;)
        end
        block  ;; label = @3
          i32.const 1868384
          i32.atomic.load8_u
          i32.const 1
          i32.and
          br_if 0 (;@3;)
          i32.const 1868384
          call $fn_215
          i32.eqz
          br_if 0 (;@3;)
          i32.const 1868368
          v128.const i32x4 0xce000000 0xce000000 0x4e000000 0x4e000000
          v128.store
          i32.const 1868384
          i32.const 257
          i32.store16 align=1
        end
        i32.const 1868368
        local.set 3
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 2
                i32.load offset=76
                i32.const 1
                i32.sub
                br_table 0 (;@6;) 0 (;@6;) 1 (;@5;) 3 (;@3;) 2 (;@4;)
              end
              local.get 2
              i32.const 12
              i32.add
              local.set 3
              br 2 (;@3;)
            end
            local.get 2
            i32.load
            i32.const 60
            i32.add
            local.set 3
            br 1 (;@3;)
          end
          i32.const 847928
          local.set 3
        end
        block  ;; label = @3
          i32.const 1868384
          i32.atomic.load8_u
          i32.const 1
          i32.and
          br_if 0 (;@3;)
          i32.const 1868384
          call $fn_215
          i32.eqz
          br_if 0 (;@3;)
          i32.const 1868368
          v128.const i32x4 0xce000000 0xce000000 0x4e000000 0x4e000000
          v128.store
          i32.const 1868384
          i32.const 257
          i32.store16 align=1
        end
        i32.const 1868368
        local.set 5
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 1
                i32.load offset=76
                i32.const 1
                i32.sub
                br_table 0 (;@6;) 0 (;@6;) 1 (;@5;) 3 (;@3;) 2 (;@4;)
              end
              local.get 1
              i32.const 12
              i32.add
              local.set 5
              br 2 (;@3;)
            end
            local.get 1
            i32.load
            i32.const 60
            i32.add
            local.set 5
            br 1 (;@3;)
          end
          i32.const 847928
          local.set 5
        end
        local.get 3
        v128.load64_zero align=4
        local.get 5
        v128.load64_zero align=4
        f32x4.pmax
        local.get 3
        v128.load64_zero offset=8 align=4
        local.get 5
        v128.load64_zero offset=8 align=4
        f32x4.pmin
        f32x4.lt
        local.tee 7
        i64x2.extract_lane 0
        local.get 7
        i64x2.extend_low_i32x4_s
        i64x2.extract_lane 1
        i64.and
        i32.wrap_i64
        i32.const 1
        i32.and
        br_if 0 (;@2;)
        local.get 2
        i32.const 0
        i32.store offset=76
        local.get 2
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=12 align=4
        local.get 2
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=84 align=4
        local.get 2
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=28 align=4
        local.get 2
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=44 align=4
        local.get 2
        i32.const 0
        i32.store offset=60
        local.get 2
        i64.const 0
        i64.store offset=97 align=1
        local.get 2
        i32.load8_u offset=8
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 2
          call $fn_217
          drop
          local.get 2
          i32.const 0
          i32.store8 offset=8
        end
        local.get 2
        i32.load offset=64
        local.set 0
        local.get 2
        i32.const 0
        i32.store offset=64
        block  ;; label = @3
          local.get 0
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 0
          local.get 0
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        local.get 2
        i32.const 1
        i32.store offset=108
        br 1 (;@1;)
      end
      local.get 0
      call $fn_670
      local.tee 0
      i32.const 0
      i32.store8 offset=8
      local.get 0
      i32.const 0
      i32.store8
      local.get 0
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=88 align=4
      local.get 0
      i64.const 0
      i64.store offset=12 align=4
      local.get 0
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=20 align=4
      local.get 0
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=36 align=4
      local.get 0
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=52 align=4
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 1
              i32.load offset=76
              i32.const 1
              i32.sub
              br_table 0 (;@5;) 0 (;@5;) 1 (;@4;) 2 (;@3;) 3 (;@2;)
            end
            local.get 0
            local.get 1
            v128.load offset=12 align=4
            v128.store offset=12 align=4
            local.get 0
            local.get 1
            i32.load offset=60
            i32.store offset=60
            local.get 0
            local.get 1
            v128.load offset=44 align=4
            v128.store offset=44 align=4
            local.get 0
            local.get 1
            v128.load offset=28 align=4
            v128.store offset=28 align=4
            br 2 (;@2;)
          end
          local.get 1
          i32.load
          local.tee 3
          if  ;; label = @4
            local.get 3
            i32.const 1
            i32.atomic.rmw.add
            drop
          end
          local.get 0
          local.get 3
          i32.store
          local.get 0
          local.get 1
          i32.load16_u offset=4
          i32.store16 offset=4
          local.get 0
          i32.const 1
          i32.store8 offset=8
          br 1 (;@2;)
        end
        local.get 0
        local.get 1
        i32.eq
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=64
        local.tee 5
        i32.eqz
        if  ;; label = @3
          local.get 0
          local.get 5
          i32.store offset=64
          br 1 (;@2;)
        end
        local.get 5
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
        local.get 0
        i32.load offset=64
        local.set 3
        local.get 0
        local.get 5
        i32.store offset=64
        local.get 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 3
        local.get 3
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      local.get 0
      local.get 1
      i32.load offset=68
      i32.store offset=68
      local.get 0
      local.get 1
      i32.load offset=72
      i32.store offset=72
      local.get 0
      local.get 1
      i32.load offset=76
      i32.store offset=76
      local.get 0
      local.get 1
      i32.load8_u offset=80
      i32.store8 offset=80
      local.get 0
      local.get 1
      i32.load8_u offset=81
      i32.store8 offset=81
      local.get 0
      local.get 1
      i32.load offset=84
      i32.store offset=84
      local.get 0
      local.get 1
      v128.load offset=88 align=4
      v128.store offset=88 align=4
      local.get 0
      local.get 1
      i32.load8_u offset=104
      i32.store8 offset=104
      local.get 0
      local.get 1
      i32.load offset=108
      i32.store offset=108
      local.get 0
      local.get 2
      call $fn_2921
    end
    local.get 4
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 1893
  ;; Public source: SkPDFArray::appendByteString(SkString) | src/pdf/SkPDFTypes.cpp | match: exact
  (func $fn_1893 (type 2) (param i32 i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    i32.const 4
    i32.add
    local.get 4
    i32.const 12
    i32.add
    local.get 4
    local.get 1
    call $fn_234
    local.tee 5
    call $fn_234
    local.tee 2
    call $fn_234
    local.tee 1
    i32.const 10
    i32.store8 offset=4
    local.get 2
    call $fn_209
    drop
    block  ;; label = @1
      local.get 0
      i32.load offset=8
      local.tee 2
      local.get 0
      i32.load offset=12
      i32.lt_u
      if  ;; label = @2
        local.get 2
        local.get 1
        i32.load8_u offset=4
        local.tee 3
        i32.store8 offset=4
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 3
                      i32.const 1
                      i32.sub
                      br_table 0 (;@9;) 0 (;@9;) 2 (;@7;) 1 (;@8;) 2 (;@7;) 3 (;@6;) 3 (;@6;) 3 (;@6;) 4 (;@5;) 4 (;@5;) 4 (;@5;) 5 (;@4;) 0 (;@9;) 6 (;@3;)
                    end
                    local.get 2
                    local.get 1
                    i32.load
                    i32.store
                    br 5 (;@3;)
                  end
                  local.get 2
                  local.get 1
                  i32.load8_u
                  i32.store8
                  br 4 (;@3;)
                end
                local.get 2
                local.get 1
                f32.load
                f32.store
                br 3 (;@3;)
              end
              local.get 2
              local.get 1
              i32.load
              i32.store
              br 2 (;@3;)
            end
            local.get 2
            local.get 1
            call $fn_234
            drop
            br 1 (;@3;)
          end
          local.get 1
          i32.load
          local.set 3
          local.get 1
          i32.const 0
          i32.store
          local.get 2
          local.get 3
          i32.store
        end
        local.get 1
        i32.const 0
        i32.store8 offset=4
        local.get 0
        local.get 2
        i32.const 8
        i32.add
        i32.store offset=8
        br 1 (;@1;)
      end
      local.get 0
      i32.const 4
      i32.add
      local.get 1
      call $fn_1173
      local.set 2
      local.get 1
      i32.load8_u offset=4
      local.set 3
      local.get 0
      local.get 2
      i32.store offset=8
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.const 9
          i32.sub
          br_table 0 (;@3;) 0 (;@3;) 0 (;@3;) 1 (;@2;) 2 (;@1;)
        end
        local.get 1
        call $fn_209
        drop
        br 1 (;@1;)
      end
      local.get 1
      i32.load
      local.set 0
      local.get 1
      i32.const 0
      i32.store
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 5
    call $fn_209
    drop
    local.get 4
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 1894
  ;; Public source: write_optimized_byte_string(SkWStream*, char const*, unsigned long, unsigned long) | src/pdf/SkPDFTypes.cpp | match: close
  (func $fn_1894 (type 6) (param i32 i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 0
    i32.load
    i32.load offset=8
    local.set 5
    local.get 0
    block (result i32)  ;; label = @1
      local.get 2
      local.get 3
      i32.add
      i32.const 2
      i32.add
      local.get 2
      i32.const 1
      i32.shl
      i32.const 2
      i32.add
      i32.le_u
      if  ;; label = @2
        local.get 0
        i32.const 111612
        i32.const 1
        local.get 5
        call_indirect (type 5)
        drop
        i32.const 111313
        local.get 2
        i32.eqz
        br_if 1 (;@1;)
        drop
        i32.const 0
        local.set 5
        loop  ;; label = @3
          local.get 4
          local.get 1
          local.get 5
          i32.add
          i32.load8_u
          local.tee 3
          i32.store8 offset=13
          block  ;; label = @4
            local.get 3
            i32.const 127
            i32.sub
            i32.const 255
            i32.and
            i32.const 160
            i32.le_u
            if  ;; label = @5
              local.get 4
              i32.const 92
              i32.store8 offset=9
              local.get 4
              local.get 3
              i32.const 7
              i32.and
              i32.const 48
              i32.or
              i32.store8 offset=12
              local.get 4
              local.get 3
              i32.const 3
              i32.shr_u
              i32.const 7
              i32.and
              i32.const 48
              i32.or
              i32.store8 offset=11
              local.get 4
              local.get 3
              i32.const 192
              i32.and
              i32.const 6
              i32.shr_u
              i32.const 48
              i32.or
              i32.store8 offset=10
              local.get 0
              local.get 4
              i32.const 9
              i32.add
              i32.const 4
              local.get 0
              i32.load
              i32.load offset=8
              call_indirect (type 5)
              drop
              br 1 (;@4;)
            end
            local.get 3
            i32.const 92
            i32.ne
            local.get 3
            i32.const 126
            i32.and
            i32.const 40
            i32.ne
            i32.and
            i32.eqz
            if  ;; label = @5
              local.get 0
              i32.const 70304
              i32.const 1
              local.get 0
              i32.load
              i32.load offset=8
              call_indirect (type 5)
              drop
            end
            local.get 0
            local.get 4
            i32.const 13
            i32.add
            i32.const 1
            local.get 0
            i32.load
            i32.load offset=8
            call_indirect (type 5)
            drop
          end
          local.get 5
          i32.const 1
          i32.add
          local.tee 5
          local.get 2
          i32.ne
          br_if 0 (;@3;)
        end
        i32.const 111313
        br 1 (;@1;)
      end
      local.get 0
      i32.const 80437
      i32.const 1
      local.get 5
      call_indirect (type 5)
      drop
      i32.const 80391
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      drop
      i32.const 0
      local.set 3
      loop  ;; label = @2
        local.get 4
        local.get 1
        local.get 3
        i32.add
        i32.load8_u
        local.tee 5
        i32.const 15
        i32.and
        i32.const 1040
        i32.add
        i32.load8_u
        i32.store8 offset=15
        local.get 4
        local.get 5
        i32.const 4
        i32.shr_u
        i32.const 1040
        i32.add
        i32.load8_u
        i32.store8 offset=14
        local.get 0
        local.get 4
        i32.const 14
        i32.add
        i32.const 2
        local.get 0
        i32.load
        i32.load offset=8
        call_indirect (type 5)
        drop
        local.get 3
        i32.const 1
        i32.add
        local.tee 3
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
      i32.const 80391
    end
    i32.const 1
    local.get 0
    i32.load
    i32.load offset=8
    call_indirect (type 5)
    drop
    local.get 4
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 1895
  ;; Public source: SkPDFUnion::operator=(SkPDFUnion&&) | src/pdf/SkPDFTypes.cpp | match: exact
  (func $fn_1895 (type 2) (param i32 i32)
    (local i32)
    local.get 0
    local.get 1
    i32.ne
    if  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load8_u offset=4
            i32.const 9
            i32.sub
            br_table 0 (;@4;) 0 (;@4;) 0 (;@4;) 1 (;@3;) 2 (;@2;)
          end
          local.get 0
          call $fn_209
          drop
          br 1 (;@2;)
        end
        local.get 0
        i32.load
        local.set 2
        local.get 0
        i32.const 0
        i32.store
        local.get 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        local.get 2
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      local.get 0
      local.get 1
      i32.load8_u offset=4
      local.tee 2
      i32.store8 offset=4
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 2
                    i32.const 1
                    i32.sub
                    br_table 0 (;@8;) 0 (;@8;) 2 (;@6;) 1 (;@7;) 2 (;@6;) 3 (;@5;) 3 (;@5;) 3 (;@5;) 4 (;@4;) 4 (;@4;) 4 (;@4;) 5 (;@3;) 0 (;@8;) 6 (;@2;)
                  end
                  local.get 0
                  local.get 1
                  i32.load
                  i32.store
                  br 5 (;@2;)
                end
                local.get 0
                local.get 1
                i32.load8_u
                i32.store8
                br 4 (;@2;)
              end
              local.get 0
              local.get 1
              f32.load
              f32.store
              br 3 (;@2;)
            end
            local.get 0
            local.get 1
            i32.load
            i32.store
            br 2 (;@2;)
          end
          local.get 0
          local.get 1
          call $fn_234
          drop
          br 1 (;@2;)
        end
        local.get 1
        i32.load
        local.set 2
        local.get 1
        i32.const 0
        i32.store
        local.get 0
        local.get 2
        i32.store
      end
      local.get 1
      i32.const 0
      i32.store8 offset=4
    end)
  ;; Function 1896
  ;; Public source: SkDeflateWStream::~SkDeflateWStream() | src/pdf/SkDeflate.cpp | match: likely
  ;; Initial table slot: 6450
  (func $fn_1896 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 4224
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    i32.load offset=4
    local.tee 1
    i32.load
    local.tee 3
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load offset=4100
      i32.store offset=4108
      local.get 1
      local.get 1
      i32.const 4
      i32.add
      i32.store offset=4104
      local.get 1
      i32.const 4104
      i32.add
      local.set 4
      loop  ;; label = @2
        local.get 1
        i32.const 4224
        i32.store offset=4120
        local.get 1
        local.get 2
        i32.store offset=4116
        local.get 4
        i32.const 4
        call $fn_2072
        drop
        local.get 3
        local.get 2
        i32.const 4224
        local.get 1
        i32.load offset=4120
        i32.sub
        local.get 3
        i32.load
        i32.load offset=8
        call_indirect (type 5)
        drop
        local.get 1
        i32.load offset=4108
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=4120
        i32.eqz
        br_if 0 (;@2;)
      end
      local.get 0
      i32.load offset=4
      i32.const 4104
      i32.add
      call $via_image_encode_to_bytes_2073
      drop
      local.get 0
      i32.load offset=4
      local.tee 1
      i32.const 0
      i32.store
    end
    local.get 0
    i32.const 0
    i32.store offset=4
    local.get 1
    call $free
    local.get 2
    i32.const 4224
    i32.add
    global.set 0
    local.get 0)
  ;; Function 1897
  ;; Public source: SkPDFWriteResourceName(SkWStream*, SkPDFResourceType, int) | src/pdf/SkPDFResourceDict.cpp | match: exact
  (func $fn_1897 (type 4) (param i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i32.const 47
    i32.store8 offset=3
    local.get 3
    local.get 1
    i32.const 847112
    i32.add
    i32.load8_u
    i32.store8 offset=4
    local.get 0
    local.get 3
    i32.const 3
    i32.add
    local.tee 1
    local.get 3
    i32.const 5
    i32.add
    local.get 2
    call $fn_2676
    local.get 1
    i32.sub
    local.get 0
    i32.load
    i32.load offset=8
    call_indirect (type 5)
    drop
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 1898
  ;; Public source: SkOpContourBuilder::addCurve(SkPath::Verb, SkPoint const*, float) | src/pathops/SkOpContour.cpp | match: exact
  (func $fn_1898 (type 55) (param i32 i32 i32 f32)
    (local i32 i32)
    local.get 1
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 0
      block (result i32)  ;; label = @2
        local.get 0
        i32.load8_u offset=20
        i32.const 1
        i32.eq
        if  ;; label = @3
          block  ;; label = @4
            local.get 0
            f32.load offset=4
            local.get 2
            f32.load offset=8
            f32.ne
            br_if 0 (;@4;)
            local.get 0
            f32.load offset=8
            local.get 2
            f32.load offset=12
            f32.ne
            br_if 0 (;@4;)
            local.get 0
            f32.load offset=12
            local.get 2
            f32.load
            f32.ne
            br_if 0 (;@4;)
            i32.const 0
            local.get 0
            f32.load offset=16
            local.get 2
            f32.load offset=4
            f32.eq
            br_if 2 (;@2;)
            drop
          end
          i32.const 0
          local.get 0
          i32.load
          i32.load
          i32.load
          local.tee 4
          i32.load offset=4
          local.tee 1
          i32.sub
          i32.const 3
          i32.and
          local.tee 5
          i32.const 16
          i32.or
          local.get 4
          i32.load offset=8
          local.get 1
          i32.sub
          i32.gt_u
          if  ;; label = @4
            local.get 4
            i32.const 16
            i32.const 4
            call $fn_232
            i32.const 0
            local.get 4
            i32.load offset=4
            local.tee 1
            i32.sub
            i32.const 3
            i32.and
            local.set 5
          end
          local.get 4
          local.get 1
          local.get 5
          i32.add
          local.tee 1
          i32.const 16
          i32.add
          i32.store offset=4
          local.get 1
          local.get 0
          v128.load offset=4 align=4
          v128.store align=4
          local.get 0
          i32.load
          local.get 1
          call $fn_1175
          local.get 0
          i32.const 0
          i32.store8 offset=20
        end
        local.get 0
        local.get 2
        v128.load align=4
        v128.store offset=4 align=4
        i32.const 1
      end
      i32.store8 offset=20
      return
    end
    local.get 0
    i32.load
    i32.load
    i32.load
    local.set 4
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.const 2
            i32.sub
            br_table 0 (;@4;) 1 (;@3;) 2 (;@2;) 3 (;@1;)
          end
          i32.const 0
          local.get 4
          i32.load offset=4
          local.tee 1
          i32.sub
          i32.const 3
          i32.and
          local.tee 5
          i32.const 24
          i32.or
          local.get 4
          i32.load offset=8
          local.get 1
          i32.sub
          i32.gt_u
          if  ;; label = @4
            local.get 4
            i32.const 24
            i32.const 4
            call $fn_232
            i32.const 0
            local.get 4
            i32.load offset=4
            local.tee 1
            i32.sub
            i32.const 3
            i32.and
            local.set 5
          end
          local.get 4
          local.get 1
          local.get 5
          i32.add
          local.tee 4
          i32.const 24
          i32.add
          i32.store offset=4
          local.get 4
          local.get 2
          i64.load offset=16 align=4
          i64.store offset=16 align=4
          local.get 4
          local.get 2
          v128.load align=4
          v128.store align=4
          local.get 0
          i32.load8_u offset=20
          i32.const 1
          i32.eq
          if  ;; label = @4
            i32.const 0
            local.get 0
            i32.load
            i32.load
            i32.load
            local.tee 2
            i32.load offset=4
            local.tee 1
            i32.sub
            i32.const 3
            i32.and
            local.tee 5
            i32.const 16
            i32.or
            local.get 2
            i32.load offset=8
            local.get 1
            i32.sub
            i32.gt_u
            if  ;; label = @5
              local.get 2
              i32.const 16
              i32.const 4
              call $fn_232
              i32.const 0
              local.get 2
              i32.load offset=4
              local.tee 1
              i32.sub
              i32.const 3
              i32.and
              local.set 5
            end
            local.get 2
            local.get 1
            local.get 5
            i32.add
            local.tee 1
            i32.const 16
            i32.add
            i32.store offset=4
            local.get 1
            local.get 0
            v128.load offset=4 align=4
            v128.store align=4
            local.get 0
            i32.load
            local.get 1
            call $fn_1175
            local.get 0
            i32.const 0
            i32.store8 offset=20
          end
          local.get 0
          i32.load
          local.get 4
          call $fn_4248
          return
        end
        i32.const 0
        local.get 4
        i32.load offset=4
        local.tee 1
        i32.sub
        i32.const 3
        i32.and
        local.tee 5
        i32.const 24
        i32.or
        local.get 4
        i32.load offset=8
        local.get 1
        i32.sub
        i32.gt_u
        if  ;; label = @3
          local.get 4
          i32.const 24
          i32.const 4
          call $fn_232
          i32.const 0
          local.get 4
          i32.load offset=4
          local.tee 1
          i32.sub
          i32.const 3
          i32.and
          local.set 5
        end
        local.get 4
        local.get 1
        local.get 5
        i32.add
        local.tee 4
        i32.const 24
        i32.add
        i32.store offset=4
        local.get 4
        local.get 2
        i64.load offset=16 align=4
        i64.store offset=16 align=4
        local.get 4
        local.get 2
        v128.load align=4
        v128.store align=4
        local.get 0
        i32.load8_u offset=20
        i32.const 1
        i32.eq
        if  ;; label = @3
          i32.const 0
          local.get 0
          i32.load
          i32.load
          i32.load
          local.tee 2
          i32.load offset=4
          local.tee 1
          i32.sub
          i32.const 3
          i32.and
          local.tee 5
          i32.const 16
          i32.or
          local.get 2
          i32.load offset=8
          local.get 1
          i32.sub
          i32.gt_u
          if  ;; label = @4
            local.get 2
            i32.const 16
            i32.const 4
            call $fn_232
            i32.const 0
            local.get 2
            i32.load offset=4
            local.tee 1
            i32.sub
            i32.const 3
            i32.and
            local.set 5
          end
          local.get 2
          local.get 1
          local.get 5
          i32.add
          local.tee 1
          i32.const 16
          i32.add
          i32.store offset=4
          local.get 1
          local.get 0
          v128.load offset=4 align=4
          v128.store align=4
          local.get 0
          i32.load
          local.get 1
          call $fn_1175
          local.get 0
          i32.const 0
          i32.store8 offset=20
        end
        local.get 0
        i32.load
        local.get 4
        local.get 3
        call $fn_4250
        return
      end
      i32.const 0
      local.get 4
      i32.load offset=4
      local.tee 1
      i32.sub
      i32.const 3
      i32.and
      local.tee 5
      i32.const 32
      i32.or
      local.get 4
      i32.load offset=8
      local.get 1
      i32.sub
      i32.gt_u
      if  ;; label = @2
        local.get 4
        i32.const 32
        i32.const 4
        call $fn_232
        i32.const 0
        local.get 4
        i32.load offset=4
        local.tee 1
        i32.sub
        i32.const 3
        i32.and
        local.set 5
      end
      local.get 4
      local.get 1
      local.get 5
      i32.add
      local.tee 4
      i32.const 32
      i32.add
      i32.store offset=4
      local.get 4
      local.get 2
      v128.load offset=16 align=4
      v128.store offset=16 align=4
      local.get 4
      local.get 2
      v128.load align=4
      v128.store align=4
      local.get 0
      i32.load8_u offset=20
      i32.const 1
      i32.eq
      if  ;; label = @2
        i32.const 0
        local.get 0
        i32.load
        i32.load
        i32.load
        local.tee 2
        i32.load offset=4
        local.tee 1
        i32.sub
        i32.const 3
        i32.and
        local.tee 5
        i32.const 16
        i32.or
        local.get 2
        i32.load offset=8
        local.get 1
        i32.sub
        i32.gt_u
        if  ;; label = @3
          local.get 2
          i32.const 16
          i32.const 4
          call $fn_232
          i32.const 0
          local.get 2
          i32.load offset=4
          local.tee 1
          i32.sub
          i32.const 3
          i32.and
          local.set 5
        end
        local.get 2
        local.get 1
        local.get 5
        i32.add
        local.tee 1
        i32.const 16
        i32.add
        i32.store offset=4
        local.get 1
        local.get 0
        v128.load offset=4 align=4
        v128.store align=4
        local.get 0
        i32.load
        local.get 1
        call $fn_1175
        local.get 0
        i32.const 0
        i32.store8 offset=20
      end
      local.get 0
      i32.load
      local.get 4
      call $fn_4249
    end)
  ;; Function 1899
  ;; Public source: SkOpSegment::markAndChaseWinding(SkOpSpanBase*, SkOpSpanBase*, int, int, SkOpSpanBase**) | src/pathops/SkOpSegment.cpp | match: exact
  (func $fn_1899 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    local.get 6
    local.get 1
    i32.store offset=12
    local.get 6
    local.get 1
    local.get 2
    local.get 1
    f64.load
    local.get 2
    f64.load
    f64.lt
    local.tee 2
    select
    local.tee 1
    i32.store offset=8
    local.get 6
    i32.const 1
    i32.const -1
    local.get 2
    select
    i32.store offset=4
    local.get 1
    i32.load8_u offset=88
    local.tee 10
    i32.eqz
    if  ;; label = @1
      local.get 1
      local.get 3
      call $fn_1901
      local.get 1
      local.get 4
      call $fn_2945
    end
    local.get 6
    i32.const 0
    i32.store
    block  ;; label = @1
      block  ;; label = @2
        local.get 6
        i32.const 12
        i32.add
        local.get 6
        i32.const 4
        i32.add
        local.get 6
        i32.const 8
        i32.add
        local.get 6
        call $fn_1081
        local.tee 7
        i32.eqz
        br_if 0 (;@2;)
        i32.const 1000
        local.set 2
        loop  ;; label = @3
          local.get 2
          i32.const 1
          i32.sub
          local.tee 2
          i32.eqz
          br_if 2 (;@1;)
          local.get 6
          i32.load offset=8
          local.tee 1
          i32.load offset=68
          local.tee 9
          i32.const -2147483647
          i32.ne
          if  ;; label = @4
            local.get 0
            i32.load offset=152
            local.tee 0
            i32.load8_u offset=253
            local.get 7
            i32.load offset=152
            i32.load8_u offset=253
            i32.eq
            if  ;; label = @5
              local.get 3
              local.get 9
              i32.eq
              if  ;; label = @6
                local.get 1
                i32.load offset=72
                local.get 4
                i32.eq
                br_if 4 (;@2;)
              end
              i32.const 1
              local.set 8
              local.get 0
              i32.load
              i32.const 1
              i32.store8 offset=17
              br 4 (;@1;)
            end
            local.get 4
            local.get 9
            i32.ne
            br_if 3 (;@1;)
            local.get 1
            i32.load offset=72
            local.get 3
            i32.eq
            br_if 2 (;@2;)
            br 3 (;@1;)
          end
          local.get 1
          i32.load8_u offset=88
          i32.eqz
          if  ;; label = @4
            local.get 1
            local.get 3
            local.get 4
            local.get 0
            i32.load offset=152
            i32.load8_u offset=253
            local.get 7
            i32.load offset=152
            i32.load8_u offset=253
            i32.eq
            local.tee 7
            select
            call $fn_1901
            local.get 1
            local.get 4
            local.get 3
            local.get 7
            select
            call $fn_2945
          end
          local.get 6
          i32.const 12
          i32.add
          local.get 6
          i32.const 4
          i32.add
          local.get 6
          i32.const 8
          i32.add
          local.get 6
          call $fn_1081
          local.tee 7
          br_if 0 (;@3;)
        end
      end
      local.get 10
      i32.const 1
      i32.xor
      local.set 8
      local.get 5
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      local.get 6
      i32.load
      i32.store
    end
    local.get 6
    i32.const 16
    i32.add
    global.set 0
    local.get 8)
