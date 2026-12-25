  ;; Function 9500
  ;; Initial table slot: 3096
  (func $fn_9500 (type 2) (param i32 i32)
    local.get 0
    i32.load offset=328
    local.tee 0
    local.get 0
    i32.load offset=16
    i32.add
    local.tee 0
    i32.load8_u offset=40
    i32.eqz
    if  ;; label = @1
      local.get 1
      local.get 0
      i32.const 20
      i32.add
      call $fn_723
      drop
      return
    end
    local.get 1
    local.get 0
    call $fn_1530)
  ;; Function 9501
  ;; Public source: SkBitmapDevice::isClipAntiAliased() const | src/core/SkBitmapDevice.cpp | match: exact
  ;; Initial table slot: 3092
  (func $fn_9501 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=328
    local.tee 0
    local.get 0
    i32.load offset=16
    i32.add
    local.tee 0
    i32.load8_u offset=41
    if (result i32)  ;; label = @1
      i32.const 0
    else
      local.get 0
      i32.load8_u offset=40
      i32.const 1
      i32.xor
    end
    i32.const 1
    i32.and)
  ;; Function 9502
  ;; Initial table slot: 3094
  (func $fn_9502 (type 1) (param i32) (result i32)
    (local i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=328
        local.tee 0
        local.get 0
        i32.load offset=16
        i32.add
        local.tee 1
        i32.load8_u offset=41
        br_if 0 (;@2;)
        i32.const 1
        local.set 0
        local.get 1
        i32.load8_u offset=42
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=44
        local.tee 1
        i32.eqz
        br_if 1 (;@1;)
        local.get 1
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
        local.get 1
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 1
        local.get 1
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      i32.const 0
      local.set 0
    end
    local.get 0)
  ;; Function 9503
  ;; Initial table slot: 3093
  (func $fn_9503 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=328
    local.tee 0
    local.get 0
    i32.load offset=16
    i32.add
    i32.load8_u offset=41)
  ;; Function 9504
  ;; Public source: SkBitmapDevice::isClipWideOpen() const | src/core/SkBitmapDevice.cpp | match: exact
  ;; Initial table slot: 3095
  (func $fn_9504 (type 1) (param i32) (result i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=328
      local.tee 1
      local.get 1
      i32.load offset=16
      i32.add
      local.tee 1
      i32.load8_u offset=40
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=16
      br_if 0 (;@1;)
      local.get 1
      i32.load
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=4
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=8
      local.get 0
      i32.load offset=20
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=12
      local.get 0
      i32.load offset=24
      i32.eq
      local.set 2
    end
    local.get 2)
  ;; Function 9505
  ;; Public source: SkBitmapDevice::replaceClip(SkIRect const&) | src/core/SkBitmapDevice.cpp | match: exact
  ;; Initial table slot: 3091
  (func $fn_9505 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 v128 v128)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    local.get 1
    v128.load align=4
    f32x4.convert_i32x4_s
    v128.store
    local.get 3
    i32.const 16
    i32.add
    local.tee 1
    local.get 0
    i32.const 172
    i32.add
    local.get 3
    call $fn_699
    local.get 3
    v128.const i32x4 0x4effffff 0x4effffff 0x4effffff 0x4effffff
    local.get 3
    v128.load64_zero offset=16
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
    local.get 1
    i32.const 8
    i32.or
    v128.load64_zero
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
    i32.store offset=12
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
    i32.store offset=8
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
    i32.store offset=4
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
    i32.store
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    local.get 3
    v128.load align=4
    v128.store align=8
    local.get 0
    i32.const 320
    i32.add
    local.tee 4
    i32.const 8
    i32.add
    local.set 6
    local.get 5
    local.get 5
    local.get 4
    i32.const 880
    i32.add
    call $fn_248
    local.set 8
    local.get 4
    i32.load offset=8
    local.tee 0
    local.get 0
    i32.load offset=16
    local.tee 1
    i32.add
    local.tee 7
    i32.load offset=48
    local.set 2
    block  ;; label = @1
      local.get 8
      i32.eqz
      if  ;; label = @2
        local.get 2
        i32.const 0
        i32.gt_s
        if  ;; label = @3
          local.get 7
          local.get 2
          i32.const 1
          i32.sub
          i32.store offset=48
          local.get 0
          i32.load offset=12
          i32.const 3
          i32.add
          i32.const -4
          i32.and
          local.tee 1
          i32.const 52
          i32.add
          local.tee 2
          local.get 0
          i32.load offset=8
          i32.gt_s
          if  ;; label = @4
            local.get 6
            i32.const 76
            i32.const 536870936
            call $fn_604
            local.get 6
            i32.load
            local.tee 0
            i32.load offset=12
            i32.const 3
            i32.add
            i32.const -4
            i32.and
            local.tee 1
            i32.const 52
            i32.add
            local.set 2
          end
          local.get 0
          local.get 1
          i32.store offset=16
          local.get 0
          local.get 2
          i32.store offset=12
          local.get 4
          local.get 4
          i32.load offset=44
          i32.const 1
          i32.add
          i32.store offset=44
          local.get 0
          local.get 1
          i32.add
          local.get 7
          call $fn_1391
          i32.const 0
          i32.store offset=48
          local.get 4
          i32.load offset=8
          local.tee 0
          i32.load offset=16
          local.set 1
        end
        local.get 0
        local.get 1
        i32.add
        local.tee 0
        i32.const 1
        i32.store8 offset=40
        local.get 0
        call $fn_970
        drop
        local.get 0
        i32.const 20
        i32.add
        call $fn_1137
        local.get 0
        i32.const 1
        i32.store16 offset=41 align=1
        br 1 (;@1;)
      end
      local.get 2
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        local.get 7
        local.get 2
        i32.const 1
        i32.sub
        i32.store offset=48
        local.get 0
        i32.load offset=12
        i32.const 3
        i32.add
        i32.const -4
        i32.and
        local.tee 1
        i32.const 52
        i32.add
        local.tee 2
        local.get 0
        i32.load offset=8
        i32.gt_s
        if  ;; label = @3
          local.get 6
          i32.const 76
          i32.const 536870936
          call $fn_604
          local.get 6
          i32.load
          local.tee 0
          i32.load offset=12
          i32.const 3
          i32.add
          i32.const -4
          i32.and
          local.tee 1
          i32.const 52
          i32.add
          local.set 2
        end
        local.get 0
        local.get 1
        i32.store offset=16
        local.get 0
        local.get 2
        i32.store offset=12
        local.get 4
        local.get 4
        i32.load offset=44
        i32.const 1
        i32.add
        i32.store offset=44
        local.get 0
        local.get 1
        i32.add
        local.get 7
        call $fn_1391
        i32.const 0
        i32.store offset=48
        local.get 4
        i32.load offset=8
        local.tee 0
        i32.load offset=16
        local.set 1
      end
      local.get 0
      local.get 1
      i32.add
      local.get 5
      call $fn_1567
    end
    local.get 5
    i32.const 16
    i32.add
    global.set 0
    local.get 3
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 9506
  ;; Initial table slot: 3090
  (func $fn_9506 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    i32.const 24
    i32.add
    local.get 0
    call $fn_5228
    local.get 5
    i32.const 4
    i32.add
    local.tee 8
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=4
    local.get 8
    i32.const -1
    i32.store offset=16
    local.get 5
    i32.load offset=28
    local.tee 3
    local.get 5
    i32.load offset=24
    local.tee 4
    i32.or
    if  ;; label = @1
      local.get 1
      i32.const 0
      local.get 4
      i32.sub
      i32.const 0
      local.get 3
      i32.sub
      local.get 8
      call $fn_3413
      local.get 8
      local.set 1
    end
    local.get 0
    i32.load offset=328
    local.tee 3
    local.get 3
    i32.load offset=16
    local.tee 4
    i32.add
    local.tee 6
    i32.load offset=48
    local.tee 7
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 6
      local.get 7
      i32.const 1
      i32.sub
      i32.store offset=48
      local.get 3
      i32.load offset=12
      i32.const 3
      i32.add
      i32.const -4
      i32.and
      local.tee 4
      i32.const 52
      i32.add
      local.tee 7
      local.get 3
      i32.load offset=8
      i32.gt_s
      if  ;; label = @2
        local.get 0
        i32.const 328
        i32.add
        i32.const 76
        i32.const 536870936
        call $fn_604
        local.get 0
        i32.load offset=328
        local.tee 3
        i32.load offset=12
        i32.const 3
        i32.add
        i32.const -4
        i32.and
        local.tee 4
        i32.const 52
        i32.add
        local.set 7
      end
      local.get 3
      local.get 4
      i32.store offset=16
      local.get 3
      local.get 7
      i32.store offset=12
      local.get 0
      local.get 0
      i32.load offset=364
      i32.const 1
      i32.add
      i32.store offset=364
      local.get 3
      local.get 4
      i32.add
      local.get 6
      call $fn_1391
      i32.const 0
      i32.store offset=48
      local.get 0
      i32.load offset=328
      local.tee 3
      i32.load offset=16
      local.set 4
    end
    global.get 0
    i32.const 32
    i32.sub
    local.tee 6
    global.set 0
    block  ;; label = @1
      local.get 3
      local.get 4
      i32.add
      local.tee 0
      i32.load8_u offset=40
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 0
        local.get 1
        local.get 2
        local.get 0
        call $fn_1368
        drop
        br 1 (;@1;)
      end
      local.get 6
      i32.const 12
      i32.add
      local.tee 3
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store align=4
      local.get 3
      i32.const 0
      i32.store offset=16
      local.get 3
      local.get 1
      call $fn_2125
      local.get 0
      i32.const 20
      i32.add
      local.get 3
      local.get 2
      call $fn_2666
      local.get 3
      call $fn_2668
    end
    local.get 0
    local.get 0
    i32.load offset=16
    i32.const -1
    i32.eq
    local.get 0
    i32.load offset=36
    local.tee 2
    i32.eqz
    local.get 0
    i32.load8_u offset=40
    local.tee 1
    select
    i32.store8 offset=41
    local.get 0
    block (result i32)  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 1
            br_if 0 (;@4;)
            local.get 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.const 20
            i32.add
            local.tee 1
            call $fn_792
            i32.eqz
            if  ;; label = @5
              local.get 0
              i32.load8_u offset=40
              i32.const 1
              i32.and
              br_if 2 (;@3;)
              br 3 (;@2;)
            end
            local.get 0
            local.get 1
            call $fn_723
            drop
            local.get 1
            call $fn_1137
            local.get 0
            i32.const 1
            i32.store8 offset=40
            br 1 (;@3;)
          end
          local.get 1
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 0
        i32.load offset=16
        i32.eqz
        br 1 (;@1;)
      end
      local.get 0
      i32.const 20
      i32.add
      call $fn_792
    end
    i32.store8 offset=42
    local.get 0
    i32.load8_u offset=41
    drop
    local.get 6
    i32.const 32
    i32.add
    global.set 0
    local.get 8
    call $via_picture_recorder_finish_368
    local.get 5
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 9507
  ;; Initial table slot: 3120
  (func $fn_9507 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    local.get 1
    i32.load
    local.set 2
    local.get 1
    i32.const 0
    i32.store
    local.get 5
    local.get 2
    i32.store offset=12
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    local.get 0
    i32.const 320
    i32.add
    local.tee 2
    i32.load offset=8
    local.tee 0
    local.get 0
    i32.load offset=16
    local.tee 1
    i32.add
    local.tee 3
    i32.load offset=48
    local.tee 4
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 3
      local.get 4
      i32.const 1
      i32.sub
      i32.store offset=48
      local.get 0
      i32.load offset=12
      i32.const 3
      i32.add
      i32.const -4
      i32.and
      local.tee 1
      i32.const 52
      i32.add
      local.tee 4
      local.get 0
      i32.load offset=8
      i32.gt_s
      if  ;; label = @2
        local.get 2
        i32.const 8
        i32.add
        i32.const 76
        i32.const 536870936
        call $fn_604
        local.get 2
        i32.load offset=8
        local.tee 0
        i32.load offset=12
        i32.const 3
        i32.add
        i32.const -4
        i32.and
        local.tee 1
        i32.const 52
        i32.add
        local.set 4
      end
      local.get 0
      local.get 1
      i32.store offset=16
      local.get 0
      local.get 4
      i32.store offset=12
      local.get 2
      local.get 2
      i32.load offset=44
      i32.const 1
      i32.add
      i32.store offset=44
      local.get 0
      local.get 1
      i32.add
      local.get 3
      call $fn_1391
      i32.const 0
      i32.store offset=48
      local.get 2
      i32.load offset=8
      local.tee 0
      i32.load offset=16
      local.set 1
    end
    local.get 5
    i32.load offset=12
    local.set 2
    local.get 5
    i32.const 0
    i32.store offset=12
    local.get 6
    local.get 2
    i32.store offset=12
    local.get 6
    i32.const 12
    i32.add
    local.set 3
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    local.get 1
    i32.add
    local.tee 4
    i32.const 44
    i32.add
    local.set 0
    block  ;; label = @1
      local.get 4
      i32.load offset=44
      local.tee 1
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 3
        i32.eq
        br_if 1 (;@1;)
        local.get 3
        i32.load
        local.tee 3
        i32.eqz
        if  ;; label = @3
          local.get 0
          local.get 3
          i32.store
          br 2 (;@1;)
        end
        local.get 3
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
        local.get 0
        i32.load
        local.set 1
        local.get 0
        local.get 3
        i32.store
        local.get 1
        i32.eqz
        br_if 1 (;@1;)
        local.get 1
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.ne
        br_if 1 (;@1;)
        local.get 1
        local.get 1
        i32.load
        i32.load offset=8
        call_indirect (type 0)
        br 1 (;@1;)
      end
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.load
          local.tee 3
          i32.eqz
          if  ;; label = @4
            local.get 2
            local.get 3
            i32.store offset=8
            br 1 (;@3;)
          end
          local.get 3
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
          local.get 0
          i32.load
          local.set 1
          local.get 2
          local.get 3
          i32.store offset=8
          local.get 1
          br_if 0 (;@3;)
          i32.const 0
          local.set 1
          br 1 (;@2;)
        end
        local.get 1
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
      end
      local.get 2
      local.get 1
      i32.store offset=4
      local.get 2
      i32.const 12
      i32.add
      i32.const 5
      local.get 2
      i32.const 8
      i32.add
      local.get 2
      i32.const 4
      i32.add
      call $via_shader_make_blend_1495
      local.get 2
      i32.load offset=12
      local.set 3
      local.get 2
      i32.const 0
      i32.store offset=12
      local.get 0
      i32.load
      local.set 1
      local.get 0
      local.get 3
      i32.store
      block  ;; label = @2
        local.get 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 1
          local.get 1
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        local.get 2
        i32.load offset=12
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        local.get 0
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      block  ;; label = @2
        local.get 2
        i32.load offset=4
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        local.get 0
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      local.get 2
      i32.load offset=8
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
    local.get 4
    i32.load8_u offset=41
    drop
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    block  ;; label = @1
      local.get 6
      i32.load offset=12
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
    local.get 6
    i32.const 16
    i32.add
    global.set 0
    block  ;; label = @1
      local.get 5
      i32.load offset=12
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
    local.get 5
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 9508
  ;; Public source: SkBitmapDevice::clipPath(SkPath const&, SkClipOp, bool) | src/core/SkBitmapDevice.cpp | match: exact
  ;; Initial table slot: 3089
  (func $fn_9508 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32)
    local.get 0
    i32.const 236
    i32.add
    local.set 8
    local.get 0
    i32.const 320
    i32.add
    local.tee 5
    i32.load offset=8
    local.tee 0
    local.get 0
    i32.load offset=16
    local.tee 4
    i32.add
    local.tee 7
    i32.load offset=48
    local.tee 6
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 7
      local.get 6
      i32.const 1
      i32.sub
      i32.store offset=48
      local.get 0
      i32.load offset=12
      i32.const 3
      i32.add
      i32.const -4
      i32.and
      local.tee 4
      i32.const 52
      i32.add
      local.tee 6
      local.get 0
      i32.load offset=8
      i32.gt_s
      if  ;; label = @2
        local.get 5
        i32.const 8
        i32.add
        i32.const 76
        i32.const 536870936
        call $fn_604
        local.get 5
        i32.load offset=8
        local.tee 0
        i32.load offset=12
        i32.const 3
        i32.add
        i32.const -4
        i32.and
        local.tee 4
        i32.const 52
        i32.add
        local.set 6
      end
      local.get 0
      local.get 4
      i32.store offset=16
      local.get 0
      local.get 6
      i32.store offset=12
      local.get 5
      local.get 5
      i32.load offset=44
      i32.const 1
      i32.add
      i32.store offset=44
      local.get 0
      local.get 4
      i32.add
      local.get 7
      call $fn_1391
      i32.const 0
      i32.store offset=48
      local.get 5
      i32.load offset=8
      local.tee 0
      i32.load offset=16
      local.set 4
    end
    local.get 0
    local.get 4
    i32.add
    local.get 1
    local.get 8
    local.get 2
    local.get 3
    local.get 5
    i32.load8_u offset=896
    i32.const 1
    i32.xor
    i32.and
    call $fn_3593)
  ;; Function 9509
  ;; Initial table slot: 3088
  (func $fn_9509 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32)
    local.get 0
    i32.const 236
    i32.add
    local.set 8
    local.get 0
    i32.const 320
    i32.add
    local.tee 4
    i32.load offset=8
    local.tee 0
    local.get 0
    i32.load offset=16
    local.tee 5
    i32.add
    local.tee 7
    i32.load offset=48
    local.tee 6
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 7
      local.get 6
      i32.const 1
      i32.sub
      i32.store offset=48
      local.get 0
      i32.load offset=12
      i32.const 3
      i32.add
      i32.const -4
      i32.and
      local.tee 5
      i32.const 52
      i32.add
      local.tee 6
      local.get 0
      i32.load offset=8
      i32.gt_s
      if  ;; label = @2
        local.get 4
        i32.const 8
        i32.add
        i32.const 76
        i32.const 536870936
        call $fn_604
        local.get 4
        i32.load offset=8
        local.tee 0
        i32.load offset=12
        i32.const 3
        i32.add
        i32.const -4
        i32.and
        local.tee 5
        i32.const 52
        i32.add
        local.set 6
      end
      local.get 0
      local.get 5
      i32.store offset=16
      local.get 0
      local.get 6
      i32.store offset=12
      local.get 4
      local.get 4
      i32.load offset=44
      i32.const 1
      i32.add
      i32.store offset=44
      local.get 0
      local.get 5
      i32.add
      local.get 7
      call $fn_1391
      i32.const 0
      i32.store offset=48
      local.get 4
      i32.load offset=8
      local.tee 0
      i32.load offset=16
      local.set 5
    end
    local.get 3
    local.get 4
    i32.load8_u offset=896
    i32.const 1
    i32.xor
    i32.and
    local.set 7
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i32.const 8
    i32.add
    local.tee 4
    local.get 1
    i32.const 0
    i32.const 6
    call $via_path_make_rrect_1557
    local.get 0
    local.get 5
    i32.add
    local.get 4
    local.get 8
    local.get 2
    local.get 7
    call $fn_3593
    local.get 4
    call $fn_217
    drop
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 9510
  ;; Initial table slot: 3087
  (func $fn_9510 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 f32 f32 f32 f32 f32 v128 v128)
    local.get 0
    i32.const 236
    i32.add
    local.set 6
    local.get 0
    i32.const 320
    i32.add
    local.tee 8
    i32.load offset=8
    local.tee 0
    local.get 0
    i32.load offset=16
    local.tee 4
    i32.add
    local.tee 5
    i32.load offset=48
    local.tee 7
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 5
      local.get 7
      i32.const 1
      i32.sub
      i32.store offset=48
      local.get 0
      i32.load offset=12
      i32.const 3
      i32.add
      i32.const -4
      i32.and
      local.tee 4
      i32.const 52
      i32.add
      local.tee 7
      local.get 0
      i32.load offset=8
      i32.gt_s
      if  ;; label = @2
        local.get 8
        i32.const 8
        i32.add
        i32.const 76
        i32.const 536870936
        call $fn_604
        local.get 8
        i32.load offset=8
        local.tee 0
        i32.load offset=12
        i32.const 3
        i32.add
        i32.const -4
        i32.and
        local.tee 4
        i32.const 52
        i32.add
        local.set 7
      end
      local.get 0
      local.get 4
      i32.store offset=16
      local.get 0
      local.get 7
      i32.store offset=12
      local.get 8
      local.get 8
      i32.load offset=44
      i32.const 1
      i32.add
      i32.store offset=44
      local.get 0
      local.get 4
      i32.add
      local.get 5
      call $fn_1391
      i32.const 0
      i32.store offset=48
      local.get 8
      i32.load offset=8
      local.tee 0
      i32.load offset=16
      local.set 4
    end
    local.get 0
    local.get 4
    i32.add
    local.set 5
    local.get 3
    local.get 8
    i32.load8_u offset=896
    i32.const 1
    i32.xor
    i32.and
    local.set 3
    global.get 0
    i32.const 32
    i32.sub
    local.tee 7
    global.set 0
    local.get 6
    i32.load offset=36
    local.tee 0
    i32.const 128
    i32.and
    if  ;; label = @1
      local.get 6
      local.get 6
      call $fn_252
      local.tee 0
      i32.store offset=36
    end
    block  ;; label = @1
      local.get 0
      i32.const 12
      i32.and
      if  ;; label = @2
        local.get 7
        i32.const 16
        i32.add
        local.tee 0
        local.get 1
        i32.const 0
        i32.const 0
        call $fn_653
        local.get 5
        local.get 0
        local.get 6
        local.get 2
        local.get 3
        call $fn_3593
        local.get 0
        call $fn_217
        drop
        br 1 (;@1;)
      end
      local.get 7
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=16
      local.get 6
      local.get 7
      i32.const 16
      i32.add
      local.get 1
      call $fn_259
      drop
      local.get 5
      i32.load8_u offset=40
      local.set 0
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 3
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 0
                  i32.const 1
                  i32.and
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 7
                  f32.load offset=16
                  f32.const 0x1p-3 (;=0.125;)
                  f32.add
                  local.tee 9
                  local.get 9
                  f32.floor
                  f32.sub
                  f32.const 0x1p-2 (;=0.25;)
                  f32.lt
                  i32.eqz
                  if  ;; label = @8
                    i32.const 1
                    local.set 3
                    br 4 (;@4;)
                  end
                  local.get 7
                  f32.load offset=20
                  f32.const 0x1p-3 (;=0.125;)
                  f32.add
                  local.tee 9
                  local.get 9
                  f32.floor
                  f32.sub
                  f32.const 0x1p-2 (;=0.25;)
                  f32.lt
                  i32.eqz
                  if  ;; label = @8
                    i32.const 1
                    local.set 3
                    br 4 (;@4;)
                  end
                  local.get 7
                  f32.load offset=24
                  f32.const 0x1p-3 (;=0.125;)
                  f32.add
                  local.tee 9
                  local.get 9
                  f32.floor
                  f32.sub
                  f32.const 0x1p-2 (;=0.25;)
                  f32.lt
                  br_if 1 (;@6;)
                  i32.const 1
                  local.set 3
                  br 3 (;@4;)
                end
                local.get 0
                i32.const 1
                i32.and
                local.tee 0
                local.get 3
                i32.eqz
                i32.and
                br_if 1 (;@5;)
                local.get 0
                i32.eqz
                br_if 3 (;@3;)
                br 2 (;@4;)
              end
              i32.const 1
              local.set 3
              local.get 7
              f32.load offset=28
              f32.const 0x1p-3 (;=0.125;)
              f32.add
              local.tee 9
              local.get 9
              f32.floor
              f32.sub
              f32.const 0x1p-2 (;=0.25;)
              f32.lt
              i32.eqz
              br_if 1 (;@4;)
            end
            local.get 7
            v128.const i32x4 0x4effffff 0x4effffff 0x4effffff 0x4effffff
            local.get 7
            v128.load64_zero offset=16
            f64x2.promote_low_f32x4
            v128.const i32x4 0x00000000 0x3fe00000 0x00000000 0x3fe00000
            f64x2.add
            f64x2.floor
            local.tee 14
            f64x2.extract_lane 0
            f32.demote_f64
            f32x4.splat
            local.get 14
            f64x2.extract_lane 1
            f32.demote_f64
            f32x4.replace_lane 1
            local.get 7
            i32.const 16
            i32.add
            i32.const 8
            i32.or
            v128.load64_zero
            f64x2.promote_low_f32x4
            v128.const i32x4 0x00000000 0x3fe00000 0x00000000 0x3fe00000
            f64x2.add
            f64x2.floor
            local.tee 14
            f64x2.extract_lane 0
            f32.demote_f64
            f32x4.replace_lane 2
            local.get 14
            f64x2.extract_lane 1
            f32.demote_f64
            f32x4.replace_lane 3
            f32x4.pmin
            local.tee 15
            f32x4.extract_lane 3
            i32.trunc_sat_f32_s
            i32.const -2147483520
            local.get 15
            v128.const i32x4 0xceffffff 0xceffffff 0xceffffff 0xceffffff
            f32x4.gt
            local.tee 14
            i32x4.extract_lane 3
            i32.const 1
            i32.and
            select
            i32.store offset=12
            local.get 7
            local.get 15
            f32x4.extract_lane 2
            i32.trunc_sat_f32_s
            i32.const -2147483520
            local.get 14
            i32x4.extract_lane 2
            i32.const 1
            i32.and
            select
            i32.store offset=8
            local.get 7
            local.get 15
            f32x4.extract_lane 1
            i32.trunc_sat_f32_s
            i32.const -2147483520
            local.get 14
            i32x4.extract_lane 1
            i32.const 1
            i32.and
            select
            i32.store offset=4
            local.get 7
            local.get 15
            f32x4.extract_lane 0
            i32.trunc_sat_f32_s
            i32.const -2147483520
            local.get 14
            i32x4.extract_lane 0
            i32.const 1
            i32.and
            select
            i32.store
            block  ;; label = @5
              local.get 2
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 5
              i32.load offset=16
              br_if 0 (;@5;)
              local.get 5
              local.get 5
              local.get 7
              call $fn_248
              br_if 3 (;@2;)
              local.get 5
              call $fn_970
              drop
              br 3 (;@2;)
            end
            local.get 5
            local.get 5
            local.get 7
            local.get 2
            call $fn_2059
            br 2 (;@2;)
          end
          local.get 5
          i32.const 20
          i32.add
          local.tee 0
          local.get 5
          call $fn_2125
          local.get 5
          i32.const 0
          i32.store8 offset=40
          local.get 5
          local.get 5
          i32.load offset=36
          i32.eqz
          i32.store8 offset=41
          local.get 5
          local.get 0
          call $fn_792
          i32.store8 offset=42
        end
        local.get 5
        i32.const 20
        i32.add
        local.set 6
        local.get 7
        i32.const 16
        i32.add
        local.set 1
        global.get 0
        i32.const 48
        i32.sub
        local.tee 4
        global.set 0
        block  ;; label = @3
          local.get 3
          i32.eqz
          if  ;; label = @4
            local.get 4
            v128.const i32x4 0x4effffff 0x4effffff 0x4effffff 0x4effffff
            local.get 1
            v128.load64_zero align=4
            f64x2.promote_low_f32x4
            v128.const i32x4 0x00000000 0x3fe00000 0x00000000 0x3fe00000
            f64x2.add
            f64x2.floor
            local.tee 14
            f64x2.extract_lane 0
            f32.demote_f64
            f32x4.splat
            local.get 14
            f64x2.extract_lane 1
            f32.demote_f64
            f32x4.replace_lane 1
            local.get 1
            i32.const 8
            i32.add
            v128.load64_zero align=4
            f64x2.promote_low_f32x4
            v128.const i32x4 0x00000000 0x3fe00000 0x00000000 0x3fe00000
            f64x2.add
            f64x2.floor
            local.tee 14
            f64x2.extract_lane 0
            f32.demote_f64
            f32x4.replace_lane 2
            local.get 14
            f64x2.extract_lane 1
            f32.demote_f64
            f32x4.replace_lane 3
            f32x4.pmin
            local.tee 15
            f32x4.extract_lane 3
            i32.trunc_sat_f32_s
            i32.const -2147483520
            local.get 15
            v128.const i32x4 0xceffffff 0xceffffff 0xceffffff 0xceffffff
            f32x4.gt
            local.tee 14
            i32x4.extract_lane 3
            i32.const 1
            i32.and
            select
            i32.store offset=20
            local.get 4
            local.get 15
            f32x4.extract_lane 2
            i32.trunc_sat_f32_s
            i32.const -2147483520
            local.get 14
            i32x4.extract_lane 2
            i32.const 1
            i32.and
            select
            i32.store offset=16
            local.get 4
            local.get 15
            f32x4.extract_lane 1
            i32.trunc_sat_f32_s
            i32.const -2147483520
            local.get 14
            i32x4.extract_lane 1
            i32.const 1
            i32.and
            select
            i32.store offset=12
            local.get 4
            local.get 15
            f32x4.extract_lane 0
            i32.trunc_sat_f32_s
            i32.const -2147483520
            local.get 14
            i32x4.extract_lane 0
            i32.const 1
            i32.and
            select
            i32.store offset=8
            local.get 6
            local.get 4
            i32.const 8
            i32.add
            local.get 2
            call $fn_5844
            br 1 (;@3;)
          end
          local.get 4
          local.get 6
          v128.load align=4
          v128.store offset=32 align=8
          local.get 1
          f32.load
          local.set 11
          local.get 1
          f32.load offset=4
          local.set 12
          local.get 1
          f32.load offset=8
          local.set 10
          local.get 4
          local.get 1
          f32.load offset=12
          f32.ceil
          local.tee 9
          f32.const 0x1.fffffep+30 (;=2.14748e+09;)
          local.get 9
          f32.const 0x1.fffffep+30 (;=2.14748e+09;)
          f32.lt
          select
          local.tee 9
          f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
          local.get 9
          f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
          f32.gt
          select
          i32.trunc_sat_f32_s
          i32.store offset=20
          local.get 4
          local.get 10
          f32.ceil
          local.tee 9
          f32.const 0x1.fffffep+30 (;=2.14748e+09;)
          local.get 9
          f32.const 0x1.fffffep+30 (;=2.14748e+09;)
          f32.lt
          select
          local.tee 9
          f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
          local.get 9
          f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
          f32.gt
          select
          i32.trunc_sat_f32_s
          i32.store offset=16
          local.get 4
          local.get 12
          f32.floor
          local.tee 9
          f32.const 0x1.fffffep+30 (;=2.14748e+09;)
          local.get 9
          f32.const 0x1.fffffep+30 (;=2.14748e+09;)
          f32.lt
          select
          local.tee 9
          f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
          local.get 9
          f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
          f32.gt
          select
          i32.trunc_sat_f32_s
          i32.store offset=12
          local.get 4
          local.get 11
          f32.floor
          local.tee 9
          f32.const 0x1.fffffep+30 (;=2.14748e+09;)
          local.get 9
          f32.const 0x1.fffffep+30 (;=2.14748e+09;)
          f32.lt
          select
          local.tee 9
          f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
          local.get 9
          f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
          f32.gt
          select
          i32.trunc_sat_f32_s
          i32.store offset=8
          block  ;; label = @4
            block  ;; label = @5
              local.get 4
              i32.const 32
              i32.add
              local.tee 0
              local.get 0
              local.get 4
              i32.const 8
              i32.add
              call $fn_248
              i32.eqz
              if  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 2
                    br_table 0 (;@8;) 1 (;@7;) 3 (;@5;)
                  end
                  local.get 6
                  i32.load offset=16
                  drop
                  br 4 (;@3;)
                end
                block  ;; label = @7
                  local.get 6
                  i32.load offset=16
                  local.tee 0
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 0
                  i32.const 1
                  i32.atomic.rmw.sub
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 6
                  i32.load offset=16
                  call $free_if_nonzero_208
                end
                local.get 6
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store align=4
                local.get 6
                i32.const 0
                i32.store offset=16
                br 3 (;@3;)
              end
              local.get 6
              i32.load
              f32.convert_i32_s
              local.tee 13
              local.get 6
              i32.load offset=8
              f32.convert_i32_s
              local.tee 9
              f32.lt
              i32.eqz
              br_if 1 (;@4;)
              local.get 6
              i32.load offset=4
              f32.convert_i32_s
              local.tee 11
              local.get 6
              i32.load offset=12
              f32.convert_i32_s
              local.tee 12
              f32.lt
              i32.eqz
              br_if 1 (;@4;)
              local.get 9
              local.get 1
              f32.load offset=8
              local.tee 10
              f32.le
              i32.eqz
              br_if 1 (;@4;)
              local.get 13
              local.get 1
              f32.load
              local.tee 9
              f32.ge
              i32.eqz
              br_if 1 (;@4;)
              local.get 9
              local.get 10
              f32.lt
              i32.eqz
              br_if 1 (;@4;)
              local.get 1
              f32.load offset=4
              local.tee 10
              local.get 1
              f32.load offset=12
              local.tee 9
              f32.lt
              i32.eqz
              br_if 1 (;@4;)
              local.get 10
              local.get 11
              f32.le
              i32.eqz
              br_if 1 (;@4;)
              local.get 9
              local.get 12
              f32.ge
              i32.eqz
              br_if 1 (;@4;)
              block  ;; label = @6
                block  ;; label = @7
                  local.get 2
                  br_table 0 (;@7;) 1 (;@6;) 2 (;@5;)
                end
                block  ;; label = @7
                  local.get 6
                  i32.load offset=16
                  local.tee 0
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 0
                  i32.const 1
                  i32.atomic.rmw.sub
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 6
                  i32.load offset=16
                  call $free_if_nonzero_208
                end
                local.get 6
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store align=4
                local.get 6
                i32.const 0
                i32.store offset=16
                br 3 (;@3;)
              end
              local.get 6
              i32.load offset=16
              drop
              br 2 (;@3;)
            end
            unreachable
          end
          block  ;; label = @4
            local.get 2
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 6
            local.get 4
            i32.load offset=32
            local.get 4
            i32.load offset=36
            local.get 4
            i32.load offset=40
            local.get 4
            i32.load offset=44
            call $fn_932
            i32.eqz
            br_if 0 (;@4;)
            local.get 4
            i32.const 8
            i32.add
            local.tee 0
            local.get 1
            i32.const 0
            i32.const 0
            call $fn_653
            local.get 6
            local.get 0
            local.get 4
            i32.const 32
            i32.add
            i32.const 1
            call $fn_2667
            local.get 0
            call $fn_217
            drop
            br 1 (;@3;)
          end
          local.get 4
          i32.const 0
          i32.store offset=24
          local.get 4
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=8 align=8
          local.get 4
          local.get 1
          i32.const 0
          i32.const 0
          call $fn_653
          local.get 4
          i32.const 8
          i32.add
          local.tee 0
          local.get 4
          local.get 4
          i32.const 32
          i32.add
          local.get 6
          local.get 2
          select
          i32.const 1
          call $fn_2667
          local.get 4
          call $fn_217
          drop
          local.get 6
          local.get 0
          local.get 2
          call $fn_2666
          local.get 4
          i32.load offset=24
          local.tee 0
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.const 1
          i32.atomic.rmw.sub
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 4
          i32.load offset=24
          call $free_if_nonzero_208
        end
        local.get 4
        i32.const 48
        i32.add
        global.set 0
      end
      local.get 5
      local.get 5
      i32.load offset=16
      i32.const -1
      i32.eq
      local.get 5
      i32.load offset=36
      local.tee 0
      i32.eqz
      local.get 5
      i32.load8_u offset=40
      local.tee 1
      select
      i32.store8 offset=41
      local.get 5
      block (result i32)  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 1
              br_if 0 (;@5;)
              local.get 0
              i32.eqz
              br_if 0 (;@5;)
              local.get 5
              i32.const 20
              i32.add
              local.tee 0
              call $fn_792
              i32.eqz
              if  ;; label = @6
                local.get 5
                i32.load8_u offset=40
                i32.const 1
                i32.and
                br_if 2 (;@4;)
                br 3 (;@3;)
              end
              local.get 5
              local.get 0
              call $fn_723
              drop
              local.get 0
              call $fn_1137
              local.get 5
              i32.const 1
              i32.store8 offset=40
              br 1 (;@4;)
            end
            local.get 1
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 5
          i32.load offset=16
          i32.eqz
          br 1 (;@2;)
        end
        local.get 5
        i32.const 20
        i32.add
        call $fn_792
      end
      i32.store8 offset=42
      local.get 5
      i32.load8_u offset=41
      drop
    end
    local.get 7
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 9511
  ;; Public source: SkBitmapDevice::popClipStack() | src/core/SkBitmapDevice.cpp | match: exact
  ;; Initial table slot: 3086
  (func $fn_9511 (type 0) (param i32)
    (local i32 i32 i32 i32)
    local.get 0
    i32.load offset=328
    local.tee 1
    local.get 1
    i32.load offset=16
    local.tee 2
    i32.add
    local.tee 3
    local.get 3
    i32.load offset=48
    local.tee 4
    i32.const 1
    i32.sub
    i32.store offset=48
    local.get 4
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 3
      call $fn_567
      block  ;; label = @2
        local.get 2
        i32.const 24
        i32.eq
        if  ;; label = @3
          local.get 0
          i32.const 328
          i32.add
          local.get 1
          call $fn_1215
          br 1 (;@2;)
        end
        local.get 1
        i32.load offset=12
        local.get 2
        i32.const 52
        i32.add
        i32.eq
        if  ;; label = @3
          local.get 1
          local.get 2
          i32.store offset=12
        end
        local.get 1
        local.get 2
        i32.const 52
        i32.sub
        i32.store offset=16
      end
      local.get 0
      local.get 0
      i32.load offset=364
      i32.const 1
      i32.sub
      i32.store offset=364
    end)
  ;; Function 9512
  ;; Public source: SkBitmapDevice::pushClipStack() | src/core/SkBitmapDevice.cpp | match: exact
  ;; Initial table slot: 3085
  (func $fn_9512 (type 0) (param i32)
    local.get 0
    i32.load offset=328
    local.tee 0
    local.get 0
    i32.load offset=16
    i32.add
    local.tee 0
    local.get 0
    i32.load offset=48
    i32.const 1
    i32.add
    i32.store offset=48)
  ;; Function 9513
  ;; Initial table slot: 3112
  (func $fn_9513 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i64)
    local.get 1
    i32.const 28
    i32.add
    local.set 9
    local.get 1
    i32.const 288
    i32.add
    local.set 1
    local.get 3
    if  ;; label = @1
      local.get 0
      local.set 10
      global.get 0
      i32.const -64
      i32.add
      local.tee 7
      global.set 0
      block  ;; label = @2
        local.get 1
        i32.load
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.const 0
          i32.store
          br 1 (;@2;)
        end
        local.get 7
        i32.const 32
        i32.add
        local.tee 0
        i32.const 0
        i32.store offset=8
        local.get 0
        i64.const 0
        i64.store align=4
        local.get 0
        i64.const 0
        i64.store offset=16 align=4
        local.get 0
        i32.const 0
        i32.store offset=12
        local.get 0
        i64.const 0
        i64.store offset=24 align=4
        local.get 2
        i32.load offset=4
        local.set 5
        local.get 2
        i32.load offset=12
        local.set 8
        local.get 2
        i32.load
        local.set 6
        local.get 2
        i32.load offset=8
        local.set 11
        local.get 1
        i32.load offset=12
        local.tee 4
        if  ;; label = @3
          local.get 4
          i32.const 1
          i32.atomic.rmw.add
          drop
        end
        local.get 7
        i32.const 12
        i32.add
        local.tee 3
        local.get 4
        i32.store
        local.get 3
        local.get 1
        i64.load offset=16 align=4
        i64.store offset=4 align=4
        local.get 3
        local.get 11
        local.get 6
        i32.sub
        local.tee 6
        i64.extend_i32_u
        local.get 8
        local.get 5
        i32.sub
        i64.extend_i32_u
        i64.const 32
        i64.shl
        i64.or
        i64.store offset=12 align=4
        i32.const 0
        local.set 4
        local.get 3
        i32.load offset=4
        local.tee 5
        i32.const 30
        i32.ge_u
        if  ;; label = @3
          unreachable
        end
        block  ;; label = @3
          local.get 0
          local.get 3
          local.get 5
          i32.const 2
          i32.shl
          i32.const 129996
          i32.add
          i64.load32_s
          local.get 6
          i64.extend_i32_s
          i64.mul
          local.tee 12
          i32.wrap_i64
          i32.const 0
          local.get 12
          i64.const 2147483648
          i64.lt_u
          select
          call $via_image_encode_to_bytes_623
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          local.get 0
          i32.const 12
          i32.add
          local.get 0
          i32.load offset=4
          local.get 0
          i32.load offset=8
          local.get 2
          i32.load
          local.get 2
          i32.load offset=4
          call $fn_3283
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.load offset=4
          local.set 5
          local.get 2
          i32.load offset=12
          local.set 8
          local.get 2
          i32.load
          local.set 6
          local.get 2
          i32.load offset=8
          local.set 2
          i32.const 88
          call $allocate_or_abort_207
          local.set 4
          local.get 0
          call $fn_1111
          local.set 1
          local.get 4
          local.get 8
          local.get 5
          i32.sub
          i32.store offset=20
          local.get 4
          local.get 2
          local.get 6
          i32.sub
          i32.store offset=16
          local.get 4
          i32.const 0
          i32.store offset=12
          local.get 4
          i32.const 938648
          i32.store
          local.get 4
          i64.const 1
          i64.store offset=4 align=4
          local.get 4
          local.get 1
          if (result i32)  ;; label = @4
            local.get 1
          else
            call $fn_1205
          end
          i32.store offset=24
          local.get 0
          i32.load offset=12
          local.tee 1
          if  ;; label = @4
            local.get 1
            i32.const 1
            i32.atomic.rmw.add
            drop
          end
          local.get 4
          local.get 1
          i32.store offset=28
          local.get 4
          local.get 0
          i64.load offset=16 align=4
          i64.store offset=32 align=4
          local.get 4
          local.get 9
          v128.load align=4
          v128.store offset=40 align=4
          local.get 4
          i32.const 938700
          i32.store
          local.get 4
          i32.const 56
          i32.add
          local.get 0
          call $fn_320
          drop
        end
        local.get 10
        local.get 4
        i32.store
        local.get 3
        call $fn_211
        drop
        local.get 0
        call $fn_246
      end
      local.get 7
      i32.const -64
      i32.sub
      global.set 0
      return
    end
    local.get 0
    local.get 2
    local.get 1
    local.get 9
    call $fn_3335)
  ;; Function 9514
  ;; Initial table slot: 3115
  (func $fn_9514 (type 78) (param i32 i32 i32 i32 f32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 224
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    i32.const 236
    i32.add
    call $fn_926
    if  ;; label = @1
      local.get 3
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store align=8
      local.get 3
      local.get 2
      call $via_picture_recorder_finish_581
      local.tee 6
      i32.store8 offset=16
      block  ;; label = @2
        local.get 3
        i32.const 24
        i32.add
        local.get 0
        local.get 6
        if (result i32)  ;; label = @3
          local.get 3
          local.get 2
          local.get 1
          local.get 3
          call $via_picture_recorder_finish_580
          v128.load align=4
          v128.store align=8
          local.get 3
          i32.const 0
          local.get 3
          i32.load8_u offset=16
          i32.const 1
          i32.and
          select
        else
          i32.const 0
        end
        call $fn_1348
        local.tee 0
        i32.load8_u offset=197
        br_if 0 (;@2;)
        local.get 0
        i32.load8_u offset=196
        br_if 0 (;@2;)
        local.get 0
        i32.const 1
        i32.store8 offset=196
        local.get 0
        i32.const 48
        i32.add
        local.get 1
        local.get 2
        call $fn_5747
        local.set 5
      end
      local.get 0
      i32.const 140
      i32.add
      call $fn_567
      local.get 0
      i32.const 916276
      i32.store offset=48
      local.get 0
      i32.const 60
      i32.add
      call $fn_211
      drop
      local.get 0
      i32.const 12
      i32.add
      call $fn_211
      drop
    end
    local.get 3
    i32.const 224
    i32.add
    global.set 0
    local.get 5)
  ;; Function 9515
  ;; Initial table slot: 3114
  (func $fn_9515 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 i64 v128 v128)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 11
    global.set 0
    local.get 1
    local.get 11
    i32.const 48
    i32.add
    local.tee 1
    i32.const 0
    i32.store offset=8
    local.get 1
    i64.const 0
    i64.store align=4
    local.get 1
    i64.const 0
    i64.store offset=16 align=4
    local.get 1
    i32.const 0
    i32.store offset=12
    local.get 1
    i64.const 0
    i64.store offset=24 align=4
    local.get 1
    call $fn_2038
    if  ;; label = @1
      local.get 0
      local.get 11
      call $fn_728
      local.tee 7
      i32.const 4
      i32.add
      call $fn_1509
      if  ;; label = @2
        local.get 0
        i32.load offset=328
        local.tee 10
        i32.load offset=16
        local.set 6
        local.get 7
        local.get 2
        i32.store offset=36
        local.get 7
        local.get 6
        local.get 10
        i32.add
        i32.store offset=40
        local.get 0
        i32.const 236
        i32.add
        local.set 10
        global.get 0
        i32.const 2912
        i32.sub
        local.tee 5
        global.set 0
        block  ;; label = @3
          local.get 7
          i32.load offset=40
          i32.load8_u offset=41
          br_if 0 (;@3;)
          local.get 7
          i32.load offset=36
          local.get 5
          local.get 1
          i64.load offset=24 align=4
          i64.store offset=136
          local.get 5
          i32.const 136
          i32.add
          local.tee 2
          local.get 3
          local.get 4
          i32.load offset=48
          i32.const 1
          i32.and
          call $fn_5476
          if  ;; label = @4
            local.get 7
            i32.load offset=36
            local.tee 0
            f32.load offset=20
            local.set 13
            local.get 0
            f32.load offset=8
            local.set 14
            local.get 5
            i64.const 0
            i64.store offset=136 align=4
            local.get 5
            i32.const 144
            i32.add
            local.tee 3
            i64.const 0
            i64.store offset=4 align=4
            local.get 3
            i32.const 0
            i32.store
            local.get 3
            i64.const 0
            i64.store offset=12 align=4
            local.get 1
            local.get 2
            call $fn_1203
            if  ;; label = @5
              local.get 5
              i32.const 1
              i32.store8 offset=104
              local.get 5
              local.get 5
              i32.load offset=140
              i32.store offset=100
              local.get 5
              local.get 5
              i32.load offset=136
              i32.store offset=80
              local.get 5
              local.get 13
              f64.promote_f32
              f64.const 0x1p-1 (;=0.5;)
              f64.add
              f64.floor
              f32.demote_f64
              local.tee 13
              f32.const 0x1.fffffep+30 (;=2.14748e+09;)
              local.get 13
              f32.const 0x1.fffffep+30 (;=2.14748e+09;)
              f32.lt
              select
              local.tee 13
              f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
              local.get 13
              f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
              f32.gt
              select
              i32.trunc_sat_f32_s
              local.tee 0
              i32.store offset=88
              local.get 5
              i64.const -2147483647
              i64.const 2147483647
              local.get 5
              i64.load32_s offset=160
              local.get 0
              i64.extend_i32_s
              i64.add
              local.tee 15
              local.get 15
              i64.const 2147483647
              i64.ge_s
              select
              local.tee 15
              local.get 15
              i64.const -2147483647
              i64.le_s
              select
              i64.store32 offset=96
              local.get 5
              local.get 14
              f64.promote_f32
              f64.const 0x1p-1 (;=0.5;)
              f64.add
              f64.floor
              f32.demote_f64
              local.tee 13
              f32.const 0x1.fffffep+30 (;=2.14748e+09;)
              local.get 13
              f32.const 0x1.fffffep+30 (;=2.14748e+09;)
              f32.lt
              select
              local.tee 13
              f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
              local.get 13
              f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
              f32.gt
              select
              i32.trunc_sat_f32_s
              local.tee 0
              i32.store offset=84
              local.get 5
              i64.const -2147483647
              i64.const 2147483647
              local.get 5
              i64.load32_s offset=156
              local.get 0
              i64.extend_i32_s
              i64.add
              local.tee 15
              local.get 15
              i64.const 2147483647
              i64.ge_s
              select
              local.tee 15
              local.get 15
              i64.const -2147483647
              i64.le_s
              select
              i64.store32 offset=92
              local.get 7
              local.get 5
              i32.const 80
              i32.add
              local.get 4
              local.get 10
              call $fn_5749
            end
            local.get 3
            call $fn_211
            drop
            br 1 (;@3;)
          end
          local.get 5
          i32.const 2888
          i32.add
          i32.const 0
          i32.store8
          local.get 5
          i32.const 2880
          i32.add
          local.tee 6
          i64.const 0
          i64.store
          local.get 5
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=2864 align=8
          local.get 1
          i32.load offset=24
          local.set 2
          local.get 1
          i32.load offset=28
          local.set 0
          local.get 5
          i64.const 0
          i64.store offset=2896
          local.get 5
          local.get 0
          f32.convert_i32_s
          f32.store offset=2908
          local.get 5
          local.get 2
          f32.convert_i32_s
          f32.store offset=2904
          local.get 7
          i32.load offset=36
          local.get 5
          i32.const 2896
          i32.add
          local.tee 0
          local.get 0
          call $fn_259
          drop
          local.get 6
          v128.const i32x4 0x4effffff 0x4effffff 0x4effffff 0x4effffff
          local.get 5
          v128.load64_zero offset=2896
          f64x2.promote_low_f32x4
          v128.const i32x4 0x00000000 0x3fe00000 0x00000000 0x3fe00000
          f64x2.add
          f64x2.floor
          local.tee 16
          f64x2.extract_lane 0
          f32.demote_f64
          f32x4.splat
          local.get 16
          f64x2.extract_lane 1
          f32.demote_f64
          f32x4.replace_lane 1
          local.get 0
          i32.const 8
          i32.or
          v128.load64_zero
          f64x2.promote_low_f32x4
          v128.const i32x4 0x00000000 0x3fe00000 0x00000000 0x3fe00000
          f64x2.add
          f64x2.floor
          local.tee 16
          f64x2.extract_lane 0
          f32.demote_f64
          f32x4.replace_lane 2
          local.get 16
          f64x2.extract_lane 1
          f32.demote_f64
          f32x4.replace_lane 3
          f32x4.pmin
          local.tee 17
          f32x4.extract_lane 3
          i32.trunc_sat_f32_s
          i32.const -2147483520
          local.get 17
          v128.const i32x4 0xceffffff 0xceffffff 0xceffffff 0xceffffff
          f32x4.gt
          local.tee 16
          i32x4.extract_lane 3
          i32.const 1
          i32.and
          select
          i32.store
          local.get 5
          i32.const 2872
          i32.add
          local.get 17
          f32x4.extract_lane 1
          i32.trunc_sat_f32_s
          i32.const -2147483520
          local.get 16
          i32x4.extract_lane 1
          i32.const 1
          i32.and
          select
          i32.store
          local.get 5
          local.get 17
          f32x4.extract_lane 2
          i32.trunc_sat_f32_s
          i32.const -2147483520
          local.get 16
          i32x4.extract_lane 2
          i32.const 1
          i32.and
          select
          i32.store offset=2876
          local.get 5
          local.get 17
          f32x4.extract_lane 0
          i32.trunc_sat_f32_s
          i32.const -2147483520
          local.get 16
          i32x4.extract_lane 0
          i32.const 1
          i32.and
          select
          i32.store offset=2868
          local.get 5
          local.get 7
          i64.load offset=24 align=4
          i64.store offset=144 align=4
          local.get 5
          i64.const 0
          i64.store offset=136 align=4
          local.get 5
          local.get 7
          i32.load offset=40
          local.tee 0
          i32.const 0
          i32.const 20
          local.get 0
          i32.load8_u offset=40
          select
          i32.add
          local.tee 0
          v128.load64_zero align=4
          v128.const i32x4 0x80000002 0x80000002 0x80000002 0x80000002
          i32x4.max_s
          local.get 0
          v128.load64_zero offset=8 align=4
          v128.const i32x4 0x7ffffffe 0x7ffffffe 0x7ffffffe 0x7ffffffe
          i32x4.min_s
          i8x16.shuffle 0 1 2 3 4 5 6 7 16 17 18 19 20 21 22 23
          v128.const i32x4 0xffffffff 0xffffffff 0x00000001 0x00000001
          i32x4.add
          v128.store offset=80
          local.get 5
          i32.const 136
          i32.add
          local.tee 2
          local.get 2
          local.get 5
          i32.const 80
          i32.add
          call $fn_248
          drop
          local.get 5
          i32.const 2864
          i32.add
          local.tee 6
          i32.const 4
          i32.or
          local.tee 0
          local.get 0
          local.get 2
          call $fn_248
          i32.eqz
          br_if 0 (;@3;)
          local.get 5
          i32.const 1
          i32.store8 offset=2888
          local.get 5
          local.get 5
          i32.load offset=2876
          local.get 5
          i32.load offset=2868
          i32.sub
          i32.const 3
          i32.add
          i32.const -4
          i32.and
          i32.store offset=2884
          local.get 6
          i64.load32_s offset=20
          local.get 6
          i32.load offset=16
          local.get 6
          i32.load offset=8
          i32.sub
          i64.extend_i32_s
          i64.mul
          local.tee 15
          i32.wrap_i64
          i32.const 0
          local.get 15
          i64.const 1
          i64.sub
          i64.const 2147483647
          i64.lt_u
          select
          local.tee 0
          i32.eqz
          br_if 0 (;@3;)
          local.get 5
          local.get 0
          i32.const 1
          call $fn_277
          local.tee 12
          i32.store offset=2864
          local.get 0
          if  ;; label = @4
            local.get 12
            i32.const 0
            local.get 0
            memory.fill
          end
          local.get 5
          i32.const 2832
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
          local.get 5
          i32.load offset=2876
          local.get 5
          i32.load offset=2868
          i32.sub
          local.set 2
          local.get 5
          i32.load offset=2880
          local.get 5
          i32.load offset=2872
          i32.sub
          local.set 0
          local.get 5
          i32.const 136
          i32.add
          local.tee 6
          i64.const 8589934593
          i64.store offset=4 align=4
          local.get 6
          i32.const 0
          i32.store
          local.get 6
          local.get 2
          i64.extend_i32_u
          local.get 0
          i64.extend_i32_u
          i64.const 32
          i64.shl
          i64.or
          i64.store offset=12 align=4
          local.get 9
          local.get 6
          local.get 5
          i32.load offset=2864
          local.get 5
          i32.load offset=2884
          i32.const 0
          i32.const 0
          call $fn_714
          drop
          local.get 6
          call $fn_211
          drop
          local.get 6
          local.get 9
          call $fn_2107
          local.tee 6
          local.get 5
          i32.load offset=2868
          f32.convert_i32_s
          f32.neg
          local.get 5
          i32.load offset=2872
          f32.convert_i32_s
          f32.neg
          call $fn_783
          local.get 6
          local.get 7
          i32.load offset=36
          call $canvas_concat_matrix_469
          local.get 5
          i32.const 80
          i32.add
          local.tee 8
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store align=4
          local.get 8
          i32.const 0
          i32.store offset=48
          local.get 8
          i64.const 4647714815446351872
          i64.store offset=40 align=4
          local.get 8
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=16 align=4
          local.get 8
          i64.const 4575657221408423936
          i64.store offset=32 align=4
          local.get 8
          local.get 8
          i32.load offset=48
          i32.const -4
          i32.and
          local.get 4
          i32.load offset=48
          i32.const 3
          i32.and
          i32.or
          i32.store offset=48
          local.get 5
          i32.const 0
          i32.store offset=12
          local.get 5
          i32.const 28
          i32.add
          local.get 8
          local.get 1
          local.get 3
          i32.const 0
          local.get 5
          i32.const 12
          i32.add
          call $fn_3541
          local.get 5
          i32.load offset=12
          local.tee 0
          if  ;; label = @4
            local.get 0
            i32.const 0
            call $via_image_make_copy_with_default_mipmaps_287
          end
          local.get 1
          i32.load offset=24
          local.set 2
          local.get 1
          i32.load offset=28
          local.set 0
          local.get 5
          i64.const 0
          i64.store offset=12 align=4
          local.get 5
          local.get 0
          f32.convert_i32_s
          f32.store offset=24
          local.get 5
          local.get 2
          f32.convert_i32_s
          f32.store offset=20
          local.get 6
          local.get 5
          i32.const 12
          i32.add
          local.get 5
          i32.const 28
          i32.add
          local.tee 0
          call $canvas_sort_rect_and_dispatch_559
          local.get 0
          call $fn_249
          drop
          local.get 8
          call $fn_249
          drop
          local.get 6
          call $fn_542
          drop
          local.get 9
          call $fn_246
          local.get 7
          local.get 5
          i32.const 2864
          i32.add
          local.get 4
          local.get 10
          call $fn_5749
          local.get 12
          i32.eqz
          br_if 0 (;@3;)
          local.get 12
          call $free_if_nonzero_208
        end
        local.get 5
        i32.const 2912
        i32.add
        global.set 0
      end
      local.get 7
      i32.const 916276
      i32.store
      local.get 7
      i32.const 12
      i32.add
      call $fn_211
      drop
    end
    local.get 1
    call $fn_246
    local.get 11
    i32.const 80
    i32.add
    global.set 0)
  ;; Function 9516
  ;; Public source: skcpu::Draw::~Draw() | src/core/SkBitmapDevice.cpp (shared by several files) | match: exact
  ;; Initial table slot: 1402
  (func $fn_9516 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 916276
    i32.store
    local.get 0
    i32.const 12
    i32.add
    call $fn_211
    drop
    local.get 0)
  ;; Function 9517
  ;; Initial table slot: 3113
  (func $fn_9517 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 96
    i32.sub
    local.tee 5
    global.set 0
    local.get 1
    local.get 5
    i32.const -64
    i32.sub
    local.tee 1
    i32.const 0
    i32.store offset=8
    local.get 1
    i64.const 0
    i64.store align=4
    local.get 1
    i64.const 0
    i64.store offset=16 align=4
    local.get 1
    i32.const 0
    i32.store offset=12
    local.get 1
    i64.const 0
    i64.store offset=24 align=4
    local.get 1
    local.tee 7
    call $fn_2038
    if  ;; label = @1
      block  ;; label = @2
        local.get 0
        local.get 5
        i32.const 16
        i32.add
        call $fn_728
        local.tee 6
        i32.const 4
        i32.add
        call $fn_1509
        i32.eqz
        br_if 0 (;@2;)
        local.get 6
        local.get 2
        i32.store offset=36
        local.get 6
        local.get 0
        i32.load offset=328
        local.tee 0
        local.get 0
        i32.load offset=16
        i32.add
        i32.store offset=40
        local.get 5
        i32.const 0
        i32.store offset=12
        local.get 6
        local.get 1
        i32.const 908636
        i32.const 0
        local.get 3
        local.get 4
        local.get 5
        i32.const 12
        i32.add
        call $fn_3542
        local.get 5
        i32.load offset=12
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.const 0
        call $via_image_make_copy_with_default_mipmaps_287
      end
      local.get 6
      i32.const 916276
      i32.store
      local.get 6
      i32.const 12
      i32.add
      call $fn_211
      drop
    end
    local.get 7
    call $fn_246
    local.get 5
    i32.const 96
    i32.add
    global.set 0)
  ;; Function 9518
  ;; Initial table slot: 3111
  (func $fn_9518 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128 v128 f32 f32 f32 f32 f32 i64)
    global.get 0
    i32.const 112
    i32.sub
    local.tee 7
    global.set 0
    local.get 7
    i32.const -64
    i32.sub
    call $fn_728
    local.tee 10
    i32.const 939024
    i32.store
    local.get 0
    local.get 10
    i32.const 4
    i32.add
    local.tee 16
    call $fn_1509
    i32.eqz
    if  ;; label = @1
      local.get 16
      local.get 0
      i32.const 8
      i32.add
      i32.const 0
      i32.const 0
      call $fn_628
    end
    local.get 10
    local.get 0
    i32.const 236
    i32.add
    i32.store offset=36
    local.get 10
    local.get 0
    i32.load offset=328
    local.tee 0
    local.get 0
    i32.load offset=16
    i32.add
    i32.store offset=40
    local.get 7
    local.get 1
    i64.load align=4
    i64.store offset=56
    local.get 7
    local.get 2
    i64.load align=4
    i64.store offset=48
    local.get 7
    local.get 3
    i64.load align=4
    i64.store offset=40
    local.get 4
    i32.load
    local.set 0
    local.get 4
    i32.const 0
    i32.store
    local.get 7
    local.get 0
    i32.store offset=36
    local.get 7
    local.get 7
    i64.load offset=56
    i64.store offset=24
    local.get 7
    local.get 7
    i64.load offset=48
    i64.store offset=16
    local.get 7
    local.get 7
    i64.load offset=40
    i64.store offset=8
    global.get 0
    i32.const 848
    i32.sub
    local.tee 6
    global.set 0
    local.get 5
    i32.load offset=4
    local.tee 0
    if  ;; label = @1
      local.get 0
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 6
    local.get 0
    i32.store offset=716
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 6
          i32.load offset=716
          local.tee 8
          i32.eqz
          br_if 0 (;@3;)
          local.get 7
          i32.load offset=28
          if  ;; label = @4
            local.get 6
            i32.const 700
            i32.add
            local.get 6
            i32.const 444
            i32.add
            i32.const 256
            i32.const 256
            call $fn_375
            local.set 12
            local.get 6
            i32.const 392
            i32.add
            local.get 5
            call $fn_286
            local.tee 11
            local.get 11
            i32.load offset=48
            i32.const -2
            i32.and
            i32.store offset=48
            local.get 11
            local.get 11
            i32.load offset=48
            i32.const -193
            i32.and
            i32.store offset=48
            local.get 6
            i32.const 0
            i32.store offset=388
            local.get 11
            local.get 6
            i32.const 388
            i32.add
            call $fn_436
            block  ;; label = @5
              local.get 6
              i32.load offset=388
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
            local.get 6
            i32.const 0
            i32.store offset=384
            local.get 11
            local.get 6
            i32.const 384
            i32.add
            call $fn_602
            block  ;; label = @5
              local.get 6
              i32.load offset=384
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
            local.get 10
            i32.load offset=36
            local.tee 0
            i32.load offset=36
            local.tee 8
            i32.const 192
            i32.and
            i32.const 128
            i32.eq
            if  ;; label = @5
              local.get 0
              i32.const 15
              i32.const 15
              i32.const 15
              i32.const 192
              local.get 0
              f32.load offset=32
              f32.const 0x1p+0 (;=1;)
              f32.ne
              select
              local.get 0
              f32.load offset=28
              f32.const 0x0p+0 (;=0;)
              f32.ne
              select
              local.get 0
              f32.load offset=24
              f32.const 0x0p+0 (;=0;)
              f32.ne
              select
              local.tee 8
              i32.store offset=36
            end
            local.get 6
            i32.load offset=716
            local.set 1
            local.get 12
            i32.const 57
            i32.const 4
            call $fn_261
            local.set 2
            local.get 6
            i32.load offset=704
            local.set 0
            local.get 6
            local.get 2
            i32.const 52
            i32.add
            i32.store offset=704
            local.get 12
            i32.const 3068
            local.get 2
            local.get 0
            i32.sub
            call $fn_262
            local.get 2
            local.get 1
            local.get 8
            i32.const 8
            i32.and
            i32.const 3
            i32.shr_u
            call $fn_5225
            local.set 14
            local.get 6
            i32.const 328
            i32.add
            local.tee 13
            local.get 12
            i32.store
            local.get 13
            i64.const 17179869184
            i64.store offset=48 align=4
            local.get 13
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=4 align=4
            local.get 13
            local.get 13
            i32.const 20
            i32.add
            i32.store offset=44
            block  ;; label = @5
              local.get 10
              i32.load offset=44
              local.tee 0
              if  ;; label = @6
                local.get 6
                local.get 0
                v128.load align=4
                v128.store offset=312 align=8
                br 1 (;@5;)
              end
              local.get 6
              i64.const 1056964608
              i64.store offset=320 align=4
              local.get 6
              i64.const 0
              i64.store offset=312 align=4
            end
            local.get 6
            local.get 12
            i32.store offset=264
            local.get 6
            local.get 13
            i32.store offset=260
            local.get 6
            local.get 10
            i32.load offset=16
            i32.store offset=268
            local.get 6
            local.get 10
            i32.const 4
            i32.add
            local.tee 1
            i32.load offset=8
            i32.store offset=272
            local.get 11
            v128.load offset=24 align=4
            local.set 22
            local.get 6
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=296 align=4
            local.get 6
            local.get 22
            v128.store offset=276 align=4
            local.get 6
            local.get 6
            i32.const 312
            i32.add
            i32.store offset=292
            block  ;; label = @5
              local.get 14
              local.get 6
              i32.const 260
              i32.add
              i32.const 908636
              call $fn_2487
              i32.eqz
              br_if 0 (;@5;)
              local.get 6
              i32.const 128
              i32.add
              call $fn_508
              i32.const 3
              local.get 6
              i32.load offset=272
              i32.const 3
              call $fn_428
              local.set 16
              block (result i32)  ;; label = @6
                local.get 7
                i32.load offset=12
                if  ;; label = @7
                  i32.const 0
                  local.get 6
                  i32.load offset=704
                  local.tee 9
                  i32.sub
                  i32.const 3
                  i32.and
                  local.tee 8
                  i32.const 24
                  i32.or
                  local.get 6
                  i32.load offset=708
                  local.get 9
                  i32.sub
                  i32.gt_u
                  if  ;; label = @8
                    local.get 12
                    i32.const 24
                    i32.const 4
                    call $fn_232
                    i32.const 0
                    local.get 6
                    i32.load offset=704
                    local.tee 9
                    i32.sub
                    i32.const 3
                    i32.and
                    local.set 8
                  end
                  local.get 6
                  local.get 8
                  local.get 9
                  i32.add
                  local.tee 9
                  i32.const 24
                  i32.add
                  i32.store offset=704
                  local.get 6
                  i32.load offset=260
                  i32.const 16
                  local.get 9
                  call $via_image_encode_to_bytes_227
                  local.get 6
                  i32.const 752
                  i32.add
                  local.get 7
                  i32.load offset=36
                  local.tee 0
                  local.get 0
                  i32.load
                  i32.load offset=28
                  call_indirect (type 2)
                  local.get 6
                  i32.load8_u offset=756
                  i32.const 1
                  i32.ne
                  br_if 2 (;@5;)
                  local.get 6
                  i32.load offset=752
                  local.get 6
                  i32.load offset=260
                  call $fn_2488
                  i32.const 0
                  br 1 (;@6;)
                end
                local.get 14
                local.get 14
                i32.load
                i32.load offset=28
                call_indirect (type 1)
              end
              local.set 3
              local.get 11
              f32.load offset=36
              local.tee 24
              f32.const 0x1p+0 (;=1;)
              f32.ne
              if  ;; label = @6
                i32.const 0
                local.set 3
                local.get 6
                i32.load offset=260
                i32.const 0
                local.get 6
                i32.load offset=704
                local.tee 8
                i32.sub
                i32.const 3
                i32.and
                local.tee 2
                i32.const 4
                i32.or
                local.get 6
                i32.load offset=708
                local.get 8
                i32.sub
                i32.gt_u
                if  ;; label = @7
                  local.get 12
                  i32.const 4
                  i32.const 4
                  call $fn_232
                  i32.const 0
                  local.get 6
                  i32.load offset=704
                  local.tee 8
                  i32.sub
                  i32.const 3
                  i32.and
                  local.set 2
                end
                local.get 6
                local.get 2
                local.get 8
                i32.add
                local.tee 2
                i32.const 4
                i32.add
                i32.store offset=704
                local.get 2
                local.get 24
                f32.store
                i32.const 54
                local.get 2
                call $via_image_encode_to_bytes_227
              end
              local.get 10
              i32.load offset=40
              i32.load offset=44
              local.tee 0
              if  ;; label = @6
                local.get 0
                i32.const 1
                i32.atomic.rmw.add offset=4
                drop
              end
              local.get 6
              local.get 0
              i32.store offset=124
              local.get 1
              local.get 11
              local.get 13
              local.get 3
              local.get 12
              local.get 6
              i32.const 124
              i32.add
              call $fn_5877
              local.set 17
              block  ;; label = @6
                local.get 6
                i32.load offset=124
                local.tee 0
                i32.eqz
                br_if 0 (;@6;)
                local.get 0
                i32.const -1
                i32.atomic.rmw.add offset=4
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 0
                local.get 0
                i32.load
                i32.load offset=8
                call_indirect (type 0)
              end
              local.get 17
              i32.eqz
              br_if 0 (;@5;)
              local.get 7
              i32.load offset=28
              local.tee 5
              i32.eqz
              br_if 0 (;@5;)
              local.get 6
              i32.const 804
              i32.add
              local.tee 19
              i64.extend_i32_u
              i64.const 17179869184
              i64.or
              local.set 29
              local.get 7
              i32.load offset=16
              local.set 4
              local.get 7
              i32.load offset=20
              local.set 3
              local.get 7
              i32.load offset=24
              local.set 2
              local.get 7
              i32.load offset=8
              local.set 1
              local.get 7
              i32.load offset=12
              local.set 20
              i32.const 0
              local.set 8
              loop  ;; label = @6
                local.get 20
                if  ;; label = @7
                  local.get 8
                  local.get 20
                  i32.ge_u
                  br_if 5 (;@2;)
                  local.get 6
                  i32.const 752
                  i32.add
                  local.tee 0
                  local.get 1
                  local.get 8
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load
                  call $fn_537
                  local.get 16
                  local.get 0
                  call $fn_629
                  local.get 6
                  f32.load offset=752
                  local.set 27
                  local.get 6
                  f32.load offset=756
                  local.set 26
                  local.get 6
                  f32.load offset=760
                  local.set 24
                  local.get 9
                  local.get 6
                  f32.load offset=764
                  local.tee 25
                  f32.store offset=12
                  local.get 9
                  local.get 25
                  local.get 24
                  f32.mul
                  local.tee 28
                  f32.store offset=8
                  local.get 9
                  local.get 25
                  local.get 26
                  f32.mul
                  local.tee 26
                  f32.store offset=4
                  local.get 9
                  local.get 27
                  local.get 25
                  f32.mul
                  local.tee 24
                  f32.store
                  local.get 9
                  v128.const i32x4 0x4effffff 0x4effffff 0x4effffff 0x4effffff
                  local.get 24
                  f32x4.splat
                  local.get 26
                  f32x4.replace_lane 1
                  local.get 28
                  f32x4.replace_lane 2
                  local.get 25
                  f32x4.replace_lane 3
                  v128.const i32x4 0x437f0000 0x437f0000 0x437f0000 0x437f0000
                  f32x4.mul
                  local.tee 23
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
                  local.get 23
                  local.get 23
                  i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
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
                  local.tee 23
                  f32x4.extract_lane 3
                  i32.trunc_sat_f32_s
                  i32.const 128
                  local.get 23
                  v128.const i32x4 0xceffffff 0xceffffff 0xceffffff 0xceffffff
                  f32x4.gt
                  local.tee 22
                  i32x4.extract_lane 3
                  i32.const 1
                  i32.and
                  select
                  i32.store16 offset=22
                  local.get 9
                  local.get 23
                  f32x4.extract_lane 2
                  i32.trunc_sat_f32_s
                  i32.const 128
                  local.get 22
                  i32x4.extract_lane 2
                  i32.const 1
                  i32.and
                  select
                  i32.store16 offset=20
                  local.get 9
                  local.get 23
                  f32x4.extract_lane 1
                  i32.trunc_sat_f32_s
                  i32.const 128
                  local.get 22
                  i32x4.extract_lane 1
                  i32.const 1
                  i32.and
                  select
                  i32.store16 offset=18
                  local.get 9
                  local.get 23
                  f32x4.extract_lane 0
                  i32.trunc_sat_f32_s
                  i32.const 128
                  local.get 22
                  i32x4.extract_lane 0
                  i32.const 1
                  i32.and
                  select
                  i32.store16 offset=16
                end
                local.get 6
                i64.const 69784829952
                i64.store offset=112
                local.get 6
                v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                v128.store offset=96
                local.get 6
                v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                v128.store offset=80
                local.get 6
                i32.const 80
                i32.add
                local.tee 15
                local.get 2
                local.get 8
                i32.const 4
                i32.shl
                local.tee 0
                i32.add
                call $fn_1774
                drop
                local.get 3
                local.get 8
                i32.le_u
                br_if 4 (;@2;)
                local.get 15
                local.get 0
                local.get 4
                i32.add
                local.tee 18
                f32.load
                f32.neg
                local.get 18
                f32.load offset=4
                f32.neg
                call $fn_867
                drop
                local.get 15
                local.get 10
                i32.load offset=36
                call $fn_545
                drop
                local.get 6
                i32.const 36
                i32.add
                local.tee 0
                local.get 15
                call $fn_303
                local.get 6
                i32.load8_u offset=76
                i32.const 1
                i32.ne
                br_if 1 (;@5;)
                block  ;; label = @7
                  local.get 14
                  local.get 0
                  call $fn_5224
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 10
                  i32.load offset=40
                  local.set 21
                  local.get 6
                  i32.load offset=116
                  local.tee 0
                  i32.const 128
                  i32.and
                  if  ;; label = @8
                    local.get 6
                    local.get 15
                    call $fn_252
                    local.tee 0
                    i32.store offset=116
                  end
                  local.get 0
                  i32.const 16
                  i32.and
                  if  ;; label = @8
                    local.get 6
                    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                    v128.store offset=752 align=8
                    local.get 6
                    i32.const 80
                    i32.add
                    local.get 6
                    i32.const 752
                    i32.add
                    local.tee 0
                    local.get 18
                    call $fn_259
                    drop
                    local.get 0
                    local.get 21
                    local.get 17
                    call $fn_1801
                    br 1 (;@7;)
                  end
                  local.get 6
                  i32.const 752
                  i32.add
                  local.get 18
                  i32.const 0
                  i32.const 0
                  call $fn_2157
                  local.get 6
                  i32.const 4
                  i32.store offset=844
                  local.get 6
                  local.get 19
                  i32.store offset=840
                  local.get 6
                  local.get 29
                  i64.store offset=24
                  local.get 6
                  local.get 29
                  i64.store offset=728
                  local.get 6
                  local.get 6
                  i64.load offset=840 align=4
                  i64.store offset=16
                  local.get 6
                  i32.const 80
                  i32.add
                  local.get 6
                  i32.const 24
                  i32.add
                  local.get 6
                  i32.const 16
                  i32.add
                  call $fn_362
                  local.get 6
                  i32.const 4
                  i32.store offset=724
                  local.get 6
                  local.get 19
                  i32.store offset=720
                  local.get 6
                  local.get 6
                  i64.load offset=720 align=4
                  i64.store offset=8
                  local.get 6
                  i32.const 728
                  i32.add
                  local.get 6
                  i32.const 8
                  i32.add
                  call $fn_458
                  local.get 6
                  i32.load8_u offset=744
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 6
                  local.get 6
                  v128.load offset=728 align=4
                  v128.store offset=776 align=4
                  local.get 21
                  local.get 17
                  call $fn_3590
                end
                local.get 8
                i32.const 1
                i32.add
                local.tee 8
                local.get 5
                i32.lt_u
                br_if 0 (;@6;)
              end
            end
            local.get 13
            i32.load8_u offset=52
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 13
              i32.load offset=44
              call $free_if_nonzero_208
            end
            local.get 11
            call $fn_249
            drop
            local.get 12
            call $fn_280
            drop
            local.get 6
            i32.load offset=716
            local.tee 8
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 8
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 8
          local.get 8
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        local.get 6
        i32.const 848
        i32.add
        global.set 0
        br 1 (;@1;)
      end
      unreachable
    end
    block  ;; label = @1
      local.get 7
      i32.load offset=36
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
    local.get 10
    i32.const 916276
    i32.store
    local.get 10
    i32.const 12
    i32.add
    call $fn_211
    drop
    local.get 7
    i32.const 112
    i32.add
    global.set 0)
  ;; Function 9519
  ;; Initial table slot: 3109
  (func $fn_9519 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 f32 f32 f32 f32 f32 v128 v128 v128 v128 v128 i64)
    global.get 0
    i32.const -64
    i32.add
    local.tee 20
    global.set 0
    local.get 20
    i32.const 16
    i32.add
    call $fn_728
    local.tee 11
    i32.const 939024
    i32.store
    local.get 0
    local.get 11
    i32.const 4
    i32.add
    local.tee 9
    call $fn_1509
    i32.eqz
    if  ;; label = @1
      local.get 9
      local.get 0
      i32.const 8
      i32.add
      i32.const 0
      i32.const 0
      call $fn_628
    end
    local.get 11
    local.get 0
    i32.const 236
    i32.add
    i32.store offset=36
    local.get 11
    local.get 0
    i32.load offset=328
    local.tee 0
    local.get 0
    i32.load offset=16
    i32.add
    i32.store offset=40
    local.get 2
    i32.load
    local.set 0
    local.get 2
    i32.const 0
    i32.store
    local.get 20
    local.get 0
    i32.store offset=12
    global.get 0
    i32.const 784
    i32.sub
    local.tee 6
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.load offset=40
          local.tee 9
          i32.const 3
          i32.lt_u
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=44
          i32.const 1
          i32.sub
          i32.const 2
          i32.lt_u
          br_if 0 (;@3;)
          local.get 11
          i32.load offset=40
          i32.load8_u offset=41
          br_if 0 (;@3;)
          local.get 6
          i32.const 712
          i32.add
          local.get 11
          i32.load offset=36
          call $fn_303
          local.get 6
          i32.load8_u offset=752
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 6
          i32.const 696
          i32.add
          local.get 6
          i32.const 84
          i32.add
          i32.const 612
          i32.const 612
          call $fn_375
          local.set 12
          local.get 11
          i32.load offset=36
          local.tee 0
          i32.load offset=36
          local.tee 2
          i32.const 192
          i32.and
          i32.const 128
          i32.eq
          if  ;; label = @4
            local.get 0
            i32.const 15
            i32.const 15
            i32.const 15
            i32.const 192
            local.get 0
            f32.load offset=32
            f32.const 0x1p+0 (;=1;)
            f32.ne
            select
            local.get 0
            f32.load offset=28
            f32.const 0x0p+0 (;=0;)
            f32.ne
            select
            local.get 0
            f32.load offset=24
            f32.const 0x0p+0 (;=0;)
            f32.ne
            select
            local.tee 2
            i32.store offset=36
          end
          block  ;; label = @4
            block  ;; label = @5
              local.get 2
              i32.const 8
              i32.and
              if  ;; label = @6
                local.get 9
                i32.const 357913942
                i32.ge_u
                br_if 4 (;@2;)
                i32.const 0
                local.get 6
                i32.load offset=700
                local.tee 0
                i32.sub
                i32.const 3
                i32.and
                local.tee 10
                local.get 9
                i32.const 12
                i32.mul
                local.tee 2
                i32.or
                local.get 6
                i32.load offset=704
                local.get 0
                i32.sub
                i32.gt_u
                if  ;; label = @7
                  local.get 12
                  local.get 2
                  i32.const 4
                  call $fn_232
                  i32.const 0
                  local.get 6
                  i32.load offset=700
                  local.tee 0
                  i32.sub
                  i32.const 3
                  i32.and
                  local.set 10
                end
                local.get 6
                local.get 0
                local.get 10
                i32.add
                local.tee 0
                local.get 2
                i32.add
                i32.store offset=700
                local.get 2
                if  ;; label = @7
                  local.get 0
                  i32.const 0
                  local.get 2
                  memory.fill
                end
                local.get 11
                i32.load offset=36
                local.get 6
                local.get 9
                i32.store offset=80
                local.get 6
                local.get 0
                i32.store offset=76
                local.get 1
                i32.load offset=8
                local.set 10
                local.get 6
                local.get 9
                i32.store offset=72
                local.get 6
                local.get 10
                i32.store offset=68
                local.get 6
                local.get 6
                i64.load offset=76 align=4
                i64.store offset=40
                local.get 6
                local.get 6
                i64.load offset=68 align=4
                i64.store offset=32
                local.get 6
                i32.const 40
                i32.add
                local.get 6
                i32.const 32
                i32.add
                call $fn_1042
                local.get 9
                i32.const 3
                i32.mul
                local.tee 2
                i32.const 1
                i32.sub
                local.tee 9
                i32.const 3
                i32.and
                local.set 16
                local.get 0
                f32.load
                local.tee 32
                local.get 32
                f32.sub
                local.set 32
                block  ;; label = @7
                  local.get 2
                  i32.const 2
                  i32.sub
                  i32.const 3
                  i32.lt_u
                  if  ;; label = @8
                    i32.const 1
                    local.set 9
                    br 1 (;@7;)
                  end
                  local.get 0
                  i32.const 12
                  i32.add
                  local.set 14
                  local.get 0
                  i32.const 8
                  i32.add
                  local.set 5
                  local.get 0
                  i32.const 4
                  i32.add
                  local.set 7
                  local.get 9
                  i32.const -4
                  i32.and
                  local.set 8
                  i32.const 0
                  local.set 10
                  i32.const 1
                  local.set 9
                  loop  ;; label = @8
                    local.get 32
                    local.get 0
                    local.get 9
                    i32.const 2
                    i32.shl
                    local.tee 2
                    i32.add
                    f32.load
                    f32.mul
                    local.get 2
                    local.get 7
                    i32.add
                    f32.load
                    f32.mul
                    local.get 2
                    local.get 5
                    i32.add
                    f32.load
                    f32.mul
                    local.get 2
                    local.get 14
                    i32.add
                    f32.load
                    f32.mul
                    local.set 32
                    local.get 9
                    i32.const 4
                    i32.add
                    local.set 9
                    local.get 10
                    i32.const 4
                    i32.add
                    local.tee 10
                    local.get 8
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                local.get 16
                if  ;; label = @7
                  i32.const 0
                  local.set 2
                  loop  ;; label = @8
                    local.get 32
                    local.get 0
                    local.get 9
                    i32.const 2
                    i32.shl
                    i32.add
                    f32.load
                    f32.mul
                    local.set 32
                    local.get 9
                    i32.const 1
                    i32.add
                    local.set 9
                    local.get 2
                    i32.const 1
                    i32.add
                    local.tee 2
                    local.get 16
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                local.get 32
                local.get 32
                f32.ne
                br_if 2 (;@4;)
                i32.const 0
                local.set 2
                br 1 (;@5;)
              end
              local.get 9
              i32.const 536870912
              i32.ge_u
              br_if 3 (;@2;)
              i32.const 0
              local.get 6
              i32.load offset=700
              local.tee 2
              i32.sub
              i32.const 3
              i32.and
              local.tee 10
              local.get 9
              i32.const 3
              i32.shl
              local.tee 0
              i32.or
              local.get 6
              i32.load offset=704
              local.get 2
              i32.sub
              i32.gt_u
              if  ;; label = @6
                local.get 12
                local.get 0
                i32.const 4
                call $fn_232
                i32.const 0
                local.get 6
                i32.load offset=700
                local.tee 2
                i32.sub
                i32.const 3
                i32.and
                local.set 10
              end
              local.get 6
              local.get 2
              local.get 10
              i32.add
              local.tee 2
              local.get 0
              i32.add
              i32.store offset=700
              local.get 0
              if  ;; label = @6
                local.get 2
                i32.const 0
                local.get 0
                memory.fill
              end
              local.get 11
              i32.load offset=36
              local.get 6
              local.get 9
              i32.store offset=64
              local.get 6
              local.get 2
              i32.store offset=60
              local.get 1
              i32.load offset=8
              local.set 10
              local.get 6
              local.get 9
              i32.store offset=56
              local.get 6
              local.get 10
              i32.store offset=52
              local.get 6
              local.get 6
              i64.load offset=60 align=4
              i64.store offset=24
              local.get 6
              local.get 6
              i64.load offset=52 align=4
              i64.store offset=16
              local.get 6
              i32.const 24
              i32.add
              local.get 6
              i32.const 16
              i32.add
              call $fn_362
              local.get 6
              local.get 9
              i32.store offset=760
              local.get 6
              local.get 2
              i32.store offset=756
              local.get 6
              local.get 6
              i64.load offset=756 align=4
              i64.store offset=8
              local.get 6
              i32.const 764
              i32.add
              local.get 6
              i32.const 8
              i32.add
              call $fn_458
              local.get 6
              i32.load8_u offset=780
              i32.eqz
              br_if 1 (;@4;)
              local.get 6
              f32.load offset=764
              local.get 6
              f32.load offset=772
              f32.lt
              i32.eqz
              br_if 1 (;@4;)
              local.get 6
              f32.load offset=768
              local.get 6
              f32.load offset=776
              f32.lt
              i32.eqz
              br_if 1 (;@4;)
              i32.const 0
              local.set 0
            end
            local.get 20
            i32.load offset=12
            local.set 24
            local.get 20
            i32.const 0
            i32.store offset=12
            local.get 6
            local.get 24
            i32.store offset=48
            local.get 6
            i32.const 712
            i32.add
            local.set 28
            local.get 2
            local.set 10
            local.get 0
            local.set 9
            local.get 4
            local.set 16
            i32.const 0
            local.set 7
            global.get 0
            i32.const 336
            i32.sub
            local.tee 5
            global.set 0
            local.get 1
            i32.load offset=20
            local.set 2
            local.get 1
            i32.load offset=12
            local.set 18
            local.get 1
            i32.load offset=44
            local.set 25
            local.get 1
            i32.load offset=40
            local.set 14
            local.get 3
            i32.load offset=4
            local.set 13
            local.get 1
            i32.load offset=16
            local.set 0
            local.get 1
            i32.load offset=8
            local.set 19
            local.get 5
            i32.const 152
            i32.add
            local.get 6
            i32.load offset=48
            local.tee 4
            local.get 4
            i32.load
            i32.load offset=28
            call_indirect (type 2)
            local.get 0
            local.get 19
            local.get 0
            select
            i32.const 0
            local.get 13
            select
            local.set 22
            block  ;; label = @5
              local.get 5
              i32.load8_u offset=156
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 2
              i32.eqz
              br_if 0 (;@5;)
              block  ;; label = @6
                block  ;; label = @7
                  local.get 5
                  i32.load offset=152
                  i32.const 1
                  i32.sub
                  br_table 0 (;@7;) 1 (;@6;) 2 (;@5;)
                end
                i32.const 0
                local.set 2
                br 1 (;@5;)
              end
              i32.const 0
              local.set 13
              i32.const 1
              local.set 21
              i32.const 0
              local.set 22
            end
            local.get 11
            i32.load offset=36
            local.tee 4
            i32.load offset=36
            local.tee 0
            i32.const 192
            i32.and
            i32.const 128
            i32.eq
            if  ;; label = @5
              local.get 4
              i32.const 15
              i32.const 15
              i32.const 15
              i32.const 192
              local.get 4
              f32.load offset=32
              f32.const 0x1p+0 (;=1;)
              f32.ne
              select
              local.get 4
              f32.load offset=28
              f32.const 0x0p+0 (;=0;)
              f32.ne
              select
              local.get 4
              f32.load offset=24
              f32.const 0x0p+0 (;=0;)
              f32.ne
              select
              local.tee 0
              i32.store offset=36
            end
            local.get 0
            i32.const 8
            i32.and
            local.set 15
            block  ;; label = @5
              block  ;; label = @6
                local.get 2
                if  ;; label = @7
                  local.get 11
                  i32.load offset=12
                  local.set 4
                  local.get 14
                  i32.const 268435456
                  i32.ge_u
                  br_if 1 (;@6;)
                  i32.const 0
                  local.get 12
                  i32.load offset=4
                  local.tee 0
                  i32.sub
                  i32.const 3
                  i32.and
                  local.tee 17
                  local.get 14
                  i32.const 4
                  i32.shl
                  local.tee 7
                  i32.or
                  local.get 12
                  i32.load offset=8
                  local.get 0
                  i32.sub
                  i32.gt_u
                  if  ;; label = @8
                    local.get 12
                    local.get 7
                    i32.const 4
                    call $fn_232
                    i32.const 0
                    local.get 12
                    i32.load offset=4
                    local.tee 0
                    i32.sub
                    i32.const 3
                    i32.and
                    local.set 17
                  end
                  local.get 12
                  local.get 0
                  local.get 17
                  i32.add
                  local.tee 17
                  local.get 7
                  i32.add
                  i32.store offset=4
                  block  ;; label = @8
                    local.get 14
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 7
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 17
                    i32.const 0
                    local.get 7
                    memory.fill
                  end
                  i32.const 0
                  local.set 0
                  block  ;; label = @8
                    local.get 16
                    br_if 0 (;@8;)
                    local.get 4
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 4
                    i32.const 1
                    i32.atomic.rmw.add
                    drop
                    local.get 4
                    local.set 0
                  end
                  local.get 5
                  i32.const 56
                  i32.add
                  local.tee 4
                  call $fn_414
                  local.get 5
                  i32.const 152
                  i32.add
                  local.get 14
                  i32.const 1
                  i32.const 6
                  i32.const 3
                  local.get 4
                  call $fn_752
                  block  ;; label = @8
                    local.get 5
                    i32.load offset=56
                    local.tee 4
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 4
                    i32.const -1
                    i32.atomic.rmw.add
                    i32.const 1
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 4
                    call $free
                  end
                  local.get 0
                  if  ;; label = @8
                    local.get 0
                    i32.const 1
                    i32.atomic.rmw.add
                    drop
                  end
                  local.get 5
                  local.get 0
                  i32.store offset=16
                  local.get 5
                  i32.const 288
                  i32.add
                  local.get 14
                  i32.const 1
                  i32.const 18
                  i32.const 2
                  local.get 5
                  i32.const 16
                  i32.add
                  call $fn_752
                  block  ;; label = @8
                    local.get 5
                    i32.load offset=16
                    local.tee 4
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 4
                    i32.const -1
                    i32.atomic.rmw.add
                    i32.const 1
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 4
                    call $free
                  end
                  local.get 5
                  i32.const 288
                  i32.add
                  local.tee 4
                  local.get 17
                  i32.const 0
                  local.get 5
                  i32.const 152
                  i32.add
                  local.tee 16
                  local.get 2
                  i32.const 0
                  call $via_image_encode_to_bytes_1143
                  drop
                  local.get 4
                  call $fn_211
                  drop
                  local.get 16
                  call $fn_211
                  drop
                  block  ;; label = @8
                    local.get 0
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 0
                    i32.const -1
                    i32.atomic.rmw.add
                    i32.const 1
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 0
                    call $free
                  end
                  local.get 15
                  i32.const 3
                  i32.shr_u
                  local.set 4
                  local.get 14
                  if (result i32)  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 14
                        i32.const 4
                        i32.lt_u
                        if  ;; label = @11
                          i32.const -1
                          local.set 8
                          i32.const 0
                          local.set 0
                          br 1 (;@10;)
                        end
                        local.get 14
                        i32.const 268435452
                        i32.and
                        local.set 0
                        v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
                        local.set 39
                        i32.const 0
                        local.set 8
                        loop  ;; label = @11
                          local.get 2
                          local.get 8
                          i32.const 2
                          i32.shl
                          i32.add
                          v128.load align=4
                          local.get 39
                          v128.and
                          local.set 39
                          local.get 8
                          i32.const 4
                          i32.add
                          local.tee 8
                          local.get 0
                          i32.ne
                          br_if 0 (;@11;)
                        end
                        local.get 39
                        local.get 39
                        local.get 39
                        i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
                        v128.and
                        local.tee 39
                        local.get 39
                        local.get 39
                        i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
                        v128.and
                        i32x4.extract_lane 0
                        local.set 8
                        local.get 0
                        local.get 14
                        i32.eq
                        br_if 1 (;@9;)
                      end
                      loop  ;; label = @10
                        local.get 2
                        local.get 0
                        i32.const 2
                        i32.shl
                        i32.add
                        i32.load
                        local.get 8
                        i32.and
                        local.set 8
                        local.get 0
                        i32.const 1
                        i32.add
                        local.tee 0
                        local.get 14
                        i32.ne
                        br_if 0 (;@10;)
                      end
                    end
                    local.get 8
                    i32.const -16777217
                    i32.gt_u
                  else
                    i32.const 1
                  end
                  local.set 0
                  local.get 12
                  i32.const 105
                  i32.const 4
                  call $fn_261
                  local.set 7
                  local.get 12
                  i32.load offset=4
                  local.set 16
                  local.get 12
                  local.get 7
                  i32.const 100
                  i32.add
                  i32.store offset=4
                  local.get 12
                  i32.const 3066
                  local.get 7
                  local.get 16
                  i32.sub
                  call $fn_262
                  local.get 7
                  i32.const 1
                  i32.store offset=4
                  local.get 7
                  i32.const 939912
                  i32.store
                  local.get 7
                  local.get 4
                  i32.store8 offset=97
                  local.get 7
                  local.get 0
                  i32.store8 offset=96
                  local.get 7
                  i64.const 69784829952
                  i64.store offset=88 align=4
                  local.get 7
                  v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                  v128.store offset=72 align=4
                  local.get 7
                  v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                  v128.store offset=56 align=4
                  local.get 7
                  i32.const 938504
                  i32.store
                end
                local.get 11
                i32.load offset=36
                local.set 8
                block  ;; label = @7
                  local.get 22
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 19
                  local.get 22
                  i32.eq
                  br_if 0 (;@7;)
                  local.get 12
                  i32.const 57
                  i32.const 4
                  call $fn_261
                  local.set 0
                  local.get 12
                  i32.load offset=4
                  local.set 4
                  local.get 12
                  local.get 0
                  i32.const 52
                  i32.add
                  i32.store offset=4
                  local.get 12
                  i32.const 3067
                  local.get 0
                  local.get 4
                  i32.sub
                  call $fn_262
                  i32.const 908636
                  local.set 8
                  local.get 0
                  local.get 13
                  local.get 15
                  i32.const 0
                  i32.ne
                  call $fn_5225
                  local.tee 27
                  local.set 13
                end
                block  ;; label = @7
                  local.get 2
                  i32.eqz
                  if  ;; label = @8
                    local.get 13
                    if  ;; label = @9
                      local.get 13
                      i32.const 1
                      i32.atomic.rmw.add offset=4
                      drop
                    end
                    local.get 5
                    local.get 13
                    i32.store offset=204
                    br 1 (;@7;)
                  end
                  local.get 21
                  if  ;; label = @8
                    local.get 7
                    if  ;; label = @9
                      local.get 7
                      i32.const 1
                      i32.atomic.rmw.add offset=4
                      drop
                    end
                    local.get 5
                    local.get 7
                    i32.store offset=204
                    br 1 (;@7;)
                  end
                  block  ;; label = @8
                    local.get 13
                    i32.eqz
                    if  ;; label = @9
                      local.get 3
                      i64.load offset=24 align=4
                      local.set 44
                      local.get 3
                      f32.load offset=32
                      local.set 32
                      local.get 5
                      i32.const 1065353216
                      i32.store offset=164
                      local.get 5
                      local.get 32
                      f32.store offset=160
                      local.get 5
                      local.get 44
                      i64.store offset=152 align=4
                      local.get 5
                      i32.const 0
                      i32.store offset=56
                      local.get 5
                      i32.const 288
                      i32.add
                      local.get 5
                      i32.const 152
                      i32.add
                      local.get 5
                      i32.const 56
                      i32.add
                      call $fn_971
                      local.get 5
                      i32.load offset=288
                      local.set 13
                      local.get 5
                      i32.const 0
                      i32.store offset=288
                      local.get 5
                      i32.load offset=56
                      local.tee 0
                      i32.eqz
                      br_if 1 (;@8;)
                      local.get 0
                      i32.const -1
                      i32.atomic.rmw.add
                      i32.const 1
                      i32.ne
                      br_if 1 (;@8;)
                      local.get 0
                      call $free
                      br 1 (;@8;)
                    end
                    local.get 13
                    i32.const 1
                    i32.atomic.rmw.add offset=4
                    drop
                  end
                  local.get 6
                  i32.load offset=48
                  local.tee 0
                  if  ;; label = @8
                    local.get 0
                    i32.const 1
                    i32.atomic.rmw.add offset=4
                    drop
                  end
                  local.get 5
                  local.get 0
                  i32.store offset=152
                  local.get 7
                  if  ;; label = @8
                    local.get 7
                    i32.const 1
                    i32.atomic.rmw.add offset=4
                    drop
                  end
                  local.get 5
                  local.get 13
                  i32.store offset=16
                  local.get 5
                  local.get 7
                  i32.store offset=288
                  local.get 5
                  i32.const 204
                  i32.add
                  local.get 5
                  i32.const 152
                  i32.add
                  local.get 5
                  i32.const 288
                  i32.add
                  local.get 5
                  i32.const 16
                  i32.add
                  call $fn_3317
                  block  ;; label = @8
                    local.get 5
                    i32.load offset=16
                    local.tee 0
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 0
                    i32.const -1
                    i32.atomic.rmw.add offset=4
                    i32.const 1
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 0
                    local.get 0
                    i32.load
                    i32.load offset=8
                    call_indirect (type 0)
                  end
                  block  ;; label = @8
                    local.get 5
                    i32.load offset=288
                    local.tee 0
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 0
                    i32.const -1
                    i32.atomic.rmw.add offset=4
                    i32.const 1
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 0
                    local.get 0
                    i32.load
                    i32.load offset=8
                    call_indirect (type 0)
                  end
                  local.get 5
                  i32.load offset=152
                  local.tee 0
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 0
                  i32.const -1
                  i32.atomic.rmw.add offset=4
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 0
                  local.get 0
                  i32.load
                  i32.load offset=8
                  call_indirect (type 0)
                end
                local.get 5
                i32.const 152
                i32.add
                local.get 3
                call $fn_286
                local.set 21
                local.get 5
                local.get 5
                i32.load offset=204
                i32.store offset=148
                local.get 5
                i32.const 0
                i32.store offset=204
                local.get 21
                local.get 5
                i32.const 148
                i32.add
                call $fn_436
                block  ;; label = @7
                  local.get 5
                  i32.load offset=148
                  local.tee 0
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 0
                  i32.const -1
                  i32.atomic.rmw.add offset=4
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 0
                  local.get 0
                  i32.load
                  i32.load offset=8
                  call_indirect (type 0)
                end
                local.get 5
                i32.const 0
                i32.store offset=140
                local.get 5
                local.get 18
                i32.store offset=144
                local.get 5
                local.get 25
                local.get 14
                local.get 18
                select
                i32.store offset=136
                block (result i32)  ;; label = @7
                  i32.const 0
                  local.set 0
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 1
                          i32.load offset=48
                          br_table 0 (;@11;) 1 (;@10;) 2 (;@9;) 3 (;@8;)
                        end
                        i32.const 3060
                        i32.const 3061
                        local.get 5
                        i32.load offset=144
                        select
                        br 3 (;@7;)
                      end
                      i32.const 3062
                      i32.const 3063
                      local.get 5
                      i32.load offset=144
                      select
                      br 2 (;@7;)
                    end
                    i32.const 3064
                    i32.const 3065
                    local.get 5
                    i32.load offset=144
                    select
                    local.set 0
                  end
                  local.get 0
                end
                local.set 25
                block  ;; label = @7
                  local.get 11
                  i32.load offset=44
                  local.tee 0
                  if  ;; label = @8
                    local.get 5
                    local.get 0
                    v128.load align=4
                    v128.store offset=104 align=8
                    br 1 (;@7;)
                  end
                  local.get 5
                  i64.const 1056964608
                  i64.store offset=112 align=4
                  local.get 5
                  i64.const 0
                  i64.store offset=104 align=4
                end
                local.get 11
                i32.load offset=40
                i32.load offset=44
                local.tee 0
                if  ;; label = @7
                  local.get 0
                  i32.const 1
                  i32.atomic.rmw.add offset=4
                  drop
                end
                local.get 5
                local.get 0
                i32.store offset=100
                local.get 5
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store offset=288 align=8
                local.get 11
                i32.const 4
                i32.add
                local.get 21
                local.get 8
                local.get 12
                local.get 5
                i32.const 100
                i32.add
                local.get 5
                i32.const 104
                i32.add
                local.get 5
                i32.const 288
                i32.add
                call $fn_3616
                local.set 13
                block  ;; label = @7
                  local.get 5
                  i32.load offset=100
                  local.tee 0
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 0
                  i32.const -1
                  i32.atomic.rmw.add offset=4
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 0
                  local.get 0
                  i32.load
                  i32.load offset=8
                  call_indirect (type 0)
                end
                block  ;; label = @7
                  local.get 13
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 5
                  i32.const 124
                  i32.add
                  local.get 25
                  call_indirect (type 1)
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 5
                  i32.const 312
                  i32.add
                  local.set 4
                  local.get 5
                  i32.const 288
                  i32.add
                  local.tee 0
                  i32.const 12
                  i32.or
                  local.set 3
                  local.get 5
                  i32.const 308
                  i32.add
                  local.set 16
                  local.get 0
                  i32.const 8
                  i32.or
                  local.set 14
                  local.get 5
                  i32.const 304
                  i32.add
                  local.set 29
                  local.get 0
                  i32.const 4
                  i32.or
                  local.set 30
                  loop  ;; label = @8
                    block  ;; label = @9
                      local.get 7
                      if  ;; label = @10
                        local.get 5
                        i32.load offset=124
                        local.set 2
                        local.get 5
                        i32.load offset=128
                        local.set 8
                        local.get 5
                        i32.load offset=132
                        local.set 18
                        global.get 0
                        i32.const 144
                        i32.sub
                        local.tee 0
                        global.set 0
                        local.get 0
                        i64.const 69784829952
                        i64.store offset=80
                        local.get 0
                        v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                        v128.store offset=64
                        local.get 0
                        v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                        v128.store offset=48
                        local.get 0
                        v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                        v128.store offset=16
                        local.get 0
                        v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                        v128.store
                        local.get 0
                        i32.const 48
                        i32.add
                        local.tee 1
                        i64.const 69784829952
                        i64.store offset=32 align=4
                        local.get 1
                        v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                        v128.store offset=16 align=4
                        local.get 1
                        v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                        v128.store align=4
                        local.get 0
                        local.get 19
                        local.get 8
                        i32.const 3
                        i32.shl
                        i32.add
                        local.tee 15
                        f32.load
                        local.get 19
                        local.get 2
                        i32.const 3
                        i32.shl
                        i32.add
                        local.tee 23
                        f32.load
                        local.tee 32
                        f32.sub
                        f32.store offset=48
                        local.get 19
                        local.get 18
                        i32.const 3
                        i32.shl
                        i32.add
                        local.tee 26
                        f32.load
                        local.set 33
                        local.get 0
                        local.get 32
                        f32.store offset=56
                        local.get 0
                        local.get 33
                        local.get 32
                        f32.sub
                        f32.store offset=52
                        local.get 0
                        local.get 15
                        f32.load offset=4
                        local.get 23
                        f32.load offset=4
                        local.tee 32
                        f32.sub
                        f32.store offset=60
                        local.get 26
                        f32.load offset=4
                        local.set 33
                        local.get 0
                        i32.const 128
                        i32.store offset=84
                        local.get 0
                        local.get 32
                        f32.store offset=68
                        local.get 0
                        local.get 33
                        local.get 32
                        f32.sub
                        f32.store offset=64
                        local.get 0
                        i32.const 100
                        i32.add
                        local.get 1
                        call $fn_303
                        block  ;; label = @11
                          local.get 0
                          i32.load8_u offset=140
                          local.tee 1
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 0
                          local.get 0
                          i64.load offset=132 align=4
                          i64.store offset=32
                          local.get 0
                          local.get 0
                          v128.load offset=116 align=4
                          v128.store offset=16
                          local.get 0
                          local.get 0
                          v128.load offset=100 align=4
                          v128.store
                          local.get 7
                          i32.const 56
                          i32.add
                          local.get 0
                          local.get 28
                          call $fn_406
                          local.get 17
                          local.get 8
                          i32.const 4
                          i32.shl
                          i32.add
                          v128.load align=1
                          local.set 40
                          local.get 17
                          local.get 18
                          i32.const 4
                          i32.shl
                          i32.add
                          v128.load align=1
                          local.set 41
                          local.get 7
                          local.get 17
                          local.get 2
                          i32.const 4
                          i32.shl
                          i32.add
                          v128.load align=1
                          local.tee 39
                          v128.store offset=40 align=4
                          local.get 7
                          local.get 41
                          local.get 39
                          f32x4.sub
                          local.tee 41
                          v128.store offset=24 align=4
                          local.get 7
                          local.get 40
                          local.get 39
                          f32x4.sub
                          local.tee 40
                          v128.store offset=8 align=4
                          local.get 7
                          i32.load8_u offset=97
                          br_if 0 (;@11;)
                          local.get 7
                          local.get 40
                          local.get 7
                          v128.load offset=56 align=4
                          local.get 39
                          i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
                          f32x4.mul
                          local.get 41
                          local.get 7
                          v128.load offset=68 align=4
                          local.get 39
                          i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
                          f32x4.mul
                          f32x4.add
                          v128.store offset=8 align=4
                          local.get 7
                          local.get 40
                          local.get 7
                          v128.load offset=60 align=4
                          local.get 39
                          i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
                          f32x4.mul
                          local.get 41
                          local.get 7
                          v128.load offset=72 align=4
                          local.get 39
                          i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
                          f32x4.mul
                          f32x4.add
                          v128.store offset=24 align=4
                          local.get 7
                          local.get 39
                          local.get 40
                          local.get 7
                          v128.load offset=64 align=4
                          local.get 39
                          i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
                          f32x4.mul
                          local.get 41
                          local.get 7
                          v128.load offset=76 align=4
                          local.get 39
                          i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
                          f32x4.mul
                          f32x4.add
                          f32x4.add
                          v128.store offset=40 align=4
                        end
                        local.get 0
                        i32.const 144
                        i32.add
                        global.set 0
                        local.get 1
                        i32.eqz
                        br_if 1 (;@9;)
                      end
                      local.get 5
                      i32.const 0
                      i32.store8 offset=96
                      local.get 5
                      i32.const 0
                      i32.store8 offset=56
                      local.get 27
                      if  ;; label = @10
                        local.get 5
                        local.get 19
                        local.get 5
                        i32.load offset=124
                        i32.const 3
                        i32.shl
                        local.tee 0
                        i32.add
                        i64.load align=4
                        i64.store offset=256
                        local.get 5
                        local.get 19
                        local.get 5
                        i32.load offset=128
                        i32.const 3
                        i32.shl
                        local.tee 1
                        i32.add
                        i64.load align=4
                        i64.store offset=264
                        local.get 5
                        local.get 19
                        local.get 5
                        i32.load offset=132
                        i32.const 3
                        i32.shl
                        local.tee 2
                        i32.add
                        i64.load align=4
                        i64.store offset=272
                        local.get 5
                        local.get 0
                        local.get 22
                        i32.add
                        i64.load align=4
                        i64.store offset=224
                        local.get 5
                        local.get 1
                        local.get 22
                        i32.add
                        i64.load align=4
                        i64.store offset=232
                        local.get 5
                        local.get 2
                        local.get 22
                        i32.add
                        i64.load align=4
                        i64.store offset=240
                        local.get 5
                        i32.const 3
                        i32.store offset=220
                        local.get 5
                        i32.const 3
                        i32.store offset=212
                        local.get 5
                        local.get 5
                        i32.const 256
                        i32.add
                        i32.store offset=216
                        local.get 5
                        local.get 5
                        i32.const 224
                        i32.add
                        i32.store offset=208
                        local.get 5
                        local.get 5
                        i64.load offset=208 align=4
                        i64.store
                        local.get 5
                        local.get 5
                        i64.load offset=216 align=4
                        i64.store offset=8
                        local.get 5
                        i32.const 288
                        i32.add
                        local.get 5
                        i32.const 8
                        i32.add
                        local.get 5
                        call $via_shader_make_two_point_conical_gradient_3437
                        local.get 5
                        local.get 5
                        i32.load8_u offset=328
                        local.tee 0
                        i32.store8 offset=96
                        local.get 5
                        i32.const -64
                        i32.sub
                        local.get 5
                        v128.load offset=296 align=4
                        v128.store align=8
                        local.get 5
                        local.get 5
                        v128.load offset=312 align=4
                        v128.store offset=80 align=8
                        local.get 5
                        local.get 5
                        i64.load offset=288 align=4
                        i64.store offset=56
                        local.get 0
                        i32.const 1
                        i32.and
                        i32.eqz
                        br_if 1 (;@9;)
                        local.get 5
                        i64.const 69784829952
                        i64.store offset=48
                        local.get 5
                        v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                        v128.store offset=32
                        local.get 5
                        v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                        v128.store offset=16
                        local.get 5
                        i32.const 16
                        i32.add
                        local.tee 0
                        local.get 5
                        i32.const 56
                        i32.add
                        local.get 28
                        call $fn_406
                        local.get 27
                        local.get 0
                        call $fn_5224
                        i32.eqz
                        br_if 1 (;@9;)
                      end
                      local.get 11
                      i32.load offset=40
                      local.set 18
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 9
                          if  ;; label = @12
                            local.get 5
                            i32.load offset=128
                            local.set 2
                            block  ;; label = @13
                              block (result i32)  ;; label = @14
                                local.get 9
                                local.get 5
                                i32.load offset=124
                                i32.const 12
                                i32.mul
                                i32.add
                                local.tee 8
                                f32.load offset=8
                                local.tee 37
                                f32.const 0x1.99999ap-5 (;=0.05;)
                                f32.gt
                                local.tee 23
                                if  ;; label = @15
                                  local.get 5
                                  local.get 8
                                  i64.load align=4
                                  i64.store offset=288
                                  local.get 5
                                  local.get 8
                                  i32.load offset=8
                                  i32.store offset=296
                                  local.get 9
                                  local.get 2
                                  i32.const 12
                                  i32.mul
                                  i32.add
                                  local.tee 0
                                  f32.load offset=8
                                  local.tee 33
                                  f32.const 0x1.99999ap-5 (;=0.05;)
                                  f32.le
                                  i32.eqz
                                  if  ;; label = @16
                                    local.get 3
                                    local.set 0
                                    br 3 (;@13;)
                                  end
                                  local.get 0
                                  f32.load offset=4
                                  local.set 36
                                  local.get 8
                                  f32.load offset=4
                                  local.set 35
                                  local.get 5
                                  local.get 8
                                  f32.load
                                  local.tee 32
                                  local.get 37
                                  f32.const -0x1.99999ap-5 (;=-0.05;)
                                  f32.add
                                  local.tee 34
                                  local.get 34
                                  local.get 33
                                  f32.const -0x1.99999ap-5 (;=-0.05;)
                                  f32.add
                                  f32.sub
                                  f32.div
                                  local.tee 34
                                  local.get 0
                                  f32.load
                                  local.get 32
                                  f32.sub
                                  f32.mul
                                  f32.add
                                  f32.store offset=300
                                  local.get 33
                                  local.get 37
                                  f32.sub
                                  local.get 34
                                  f32.mul
                                  local.set 32
                                  local.get 35
                                  local.get 34
                                  local.get 36
                                  local.get 35
                                  f32.sub
                                  f32.mul
                                  f32.add
                                  local.set 35
                                  local.get 16
                                  local.set 1
                                  local.get 4
                                  local.set 0
                                  local.get 29
                                  br 1 (;@14;)
                                end
                                local.get 5
                                i32.const 288
                                i32.add
                                local.set 0
                                local.get 9
                                local.get 2
                                i32.const 12
                                i32.mul
                                i32.add
                                local.tee 1
                                f32.load offset=8
                                local.tee 33
                                f32.const 0x1.99999ap-5 (;=0.05;)
                                f32.gt
                                i32.eqz
                                br_if 1 (;@13;)
                                local.get 1
                                f32.load offset=4
                                local.set 36
                                local.get 8
                                f32.load offset=4
                                local.set 35
                                local.get 5
                                local.get 8
                                f32.load
                                local.tee 32
                                local.get 37
                                f32.const -0x1.99999ap-5 (;=-0.05;)
                                f32.add
                                local.tee 34
                                local.get 34
                                local.get 33
                                f32.const -0x1.99999ap-5 (;=-0.05;)
                                f32.add
                                f32.sub
                                f32.div
                                local.tee 34
                                local.get 1
                                f32.load
                                local.get 32
                                f32.sub
                                f32.mul
                                f32.add
                                f32.store offset=288
                                local.get 33
                                local.get 37
                                f32.sub
                                local.get 34
                                f32.mul
                                local.set 32
                                local.get 35
                                local.get 34
                                local.get 36
                                local.get 35
                                f32.sub
                                f32.mul
                                f32.add
                                local.set 35
                                local.get 14
                                local.set 1
                                local.get 3
                                local.set 0
                                local.get 30
                              end
                              local.get 35
                              f32.store
                              local.get 1
                              local.get 37
                              local.get 32
                              f32.add
                              f32.store
                            end
                            local.get 5
                            i32.load offset=132
                            local.set 15
                            local.get 9
                            local.get 2
                            i32.const 12
                            i32.mul
                            i32.add
                            local.set 1
                            block  ;; label = @13
                              block (result i32)  ;; label = @14
                                local.get 33
                                f32.const 0x1.99999ap-5 (;=0.05;)
                                f32.gt
                                i32.eqz
                                if  ;; label = @15
                                  local.get 9
                                  local.get 15
                                  i32.const 12
                                  i32.mul
                                  i32.add
                                  local.tee 2
                                  f32.load offset=8
                                  local.tee 32
                                  f32.const 0x1.99999ap-5 (;=0.05;)
                                  f32.gt
                                  i32.eqz
                                  if  ;; label = @16
                                    local.get 0
                                    local.set 2
                                    br 3 (;@13;)
                                  end
                                  local.get 2
                                  f32.load offset=4
                                  local.set 38
                                  local.get 1
                                  f32.load offset=4
                                  local.set 34
                                  local.get 0
                                  local.get 1
                                  f32.load
                                  local.tee 35
                                  local.get 33
                                  f32.const -0x1.99999ap-5 (;=-0.05;)
                                  f32.add
                                  local.tee 36
                                  local.get 36
                                  local.get 32
                                  f32.const -0x1.99999ap-5 (;=-0.05;)
                                  f32.add
                                  f32.sub
                                  f32.div
                                  local.tee 36
                                  local.get 2
                                  f32.load
                                  local.get 35
                                  f32.sub
                                  f32.mul
                                  f32.add
                                  f32.store
                                  local.get 32
                                  local.get 33
                                  f32.sub
                                  local.get 36
                                  f32.mul
                                  local.set 35
                                  local.get 34
                                  local.get 36
                                  local.get 38
                                  local.get 34
                                  f32.sub
                                  f32.mul
                                  f32.add
                                  local.set 34
                                  local.get 0
                                  i32.const 12
                                  i32.add
                                  local.set 2
                                  i32.const 8
                                  local.set 1
                                  i32.const 4
                                  br 1 (;@14;)
                                end
                                local.get 0
                                local.get 1
                                i64.load align=4
                                i64.store align=4
                                local.get 0
                                local.get 1
                                i32.load offset=8
                                i32.store offset=8
                                local.get 9
                                local.get 15
                                i32.const 12
                                i32.mul
                                i32.add
                                local.tee 2
                                f32.load offset=8
                                local.tee 32
                                f32.const 0x1.99999ap-5 (;=0.05;)
                                f32.le
                                i32.eqz
                                if  ;; label = @15
                                  local.get 0
                                  i32.const 12
                                  i32.add
                                  local.set 2
                                  br 2 (;@13;)
                                end
                                local.get 2
                                f32.load offset=4
                                local.set 38
                                local.get 1
                                f32.load offset=4
                                local.set 34
                                local.get 0
                                local.get 1
                                f32.load
                                local.tee 35
                                local.get 33
                                f32.const -0x1.99999ap-5 (;=-0.05;)
                                f32.add
                                local.tee 36
                                local.get 36
                                local.get 32
                                f32.const -0x1.99999ap-5 (;=-0.05;)
                                f32.add
                                f32.sub
                                f32.div
                                local.tee 36
                                local.get 2
                                f32.load
                                local.get 35
                                f32.sub
                                f32.mul
                                f32.add
                                f32.store offset=12
                                local.get 32
                                local.get 33
                                f32.sub
                                local.get 36
                                f32.mul
                                local.set 35
                                local.get 34
                                local.get 36
                                local.get 38
                                local.get 34
                                f32.sub
                                f32.mul
                                f32.add
                                local.set 34
                                local.get 0
                                i32.const 24
                                i32.add
                                local.set 2
                                i32.const 20
                                local.set 1
                                i32.const 16
                              end
                              local.get 0
                              i32.add
                              local.get 34
                              f32.store
                              local.get 0
                              local.get 1
                              i32.add
                              local.get 33
                              local.get 35
                              f32.add
                              f32.store
                            end
                            local.get 9
                            local.get 15
                            i32.const 12
                            i32.mul
                            i32.add
                            local.set 0
                            block  ;; label = @13
                              block (result i32)  ;; label = @14
                                local.get 32
                                f32.const 0x1.99999ap-5 (;=0.05;)
                                f32.gt
                                i32.eqz
                                if  ;; label = @15
                                  local.get 23
                                  i32.eqz
                                  if  ;; label = @16
                                    local.get 2
                                    local.set 1
                                    br 3 (;@13;)
                                  end
                                  local.get 8
                                  f32.load offset=4
                                  local.set 36
                                  local.get 0
                                  f32.load offset=4
                                  local.set 35
                                  local.get 2
                                  local.get 0
                                  f32.load
                                  local.tee 33
                                  local.get 32
                                  f32.const -0x1.99999ap-5 (;=-0.05;)
                                  f32.add
                                  local.tee 34
                                  local.get 34
                                  local.get 37
                                  f32.const -0x1.99999ap-5 (;=-0.05;)
                                  f32.add
                                  f32.sub
                                  f32.div
                                  local.tee 34
                                  local.get 8
                                  f32.load
                                  local.get 33
                                  f32.sub
                                  f32.mul
                                  f32.add
                                  f32.store
                                  local.get 32
                                  local.get 37
                                  local.get 32
                                  f32.sub
                                  local.get 34
                                  f32.mul
                                  f32.add
                                  local.set 33
                                  local.get 35
                                  local.get 34
                                  local.get 36
                                  local.get 35
                                  f32.sub
                                  f32.mul
                                  f32.add
                                  local.set 32
                                  i32.const 8
                                  local.set 0
                                  i32.const 4
                                  local.set 8
                                  local.get 2
                                  i32.const 12
                                  i32.add
                                  br 1 (;@14;)
                                end
                                local.get 2
                                local.get 0
                                i64.load align=4
                                i64.store align=4
                                local.get 2
                                local.get 0
                                i32.load offset=8
                                i32.store offset=8
                                local.get 8
                                f32.load offset=8
                                local.tee 32
                                f32.const 0x1.99999ap-5 (;=0.05;)
                                f32.le
                                i32.eqz
                                if  ;; label = @15
                                  local.get 2
                                  i32.const 12
                                  i32.add
                                  local.set 1
                                  br 2 (;@13;)
                                end
                                local.get 8
                                f32.load offset=4
                                local.set 34
                                local.get 0
                                f32.load offset=4
                                local.set 37
                                local.get 2
                                local.get 0
                                f32.load
                                local.tee 33
                                local.get 8
                                f32.load
                                local.get 33
                                f32.sub
                                local.get 0
                                f32.load offset=8
                                local.tee 33
                                f32.const -0x1.99999ap-5 (;=-0.05;)
                                f32.add
                                local.tee 35
                                local.get 35
                                local.get 32
                                f32.const -0x1.99999ap-5 (;=-0.05;)
                                f32.add
                                f32.sub
                                f32.div
                                local.tee 35
                                f32.mul
                                f32.add
                                f32.store offset=12
                                local.get 33
                                local.get 32
                                local.get 33
                                f32.sub
                                local.get 35
                                f32.mul
                                f32.add
                                local.set 33
                                local.get 37
                                local.get 34
                                local.get 37
                                f32.sub
                                local.get 35
                                f32.mul
                                f32.add
                                local.set 32
                                i32.const 20
                                local.set 0
                                i32.const 16
                                local.set 8
                                local.get 2
                                i32.const 24
                                i32.add
                              end
                              local.set 1
                              local.get 2
                              local.get 8
                              i32.add
                              local.get 32
                              f32.store
                              local.get 0
                              local.get 2
                              i32.add
                              local.get 33
                              f32.store
                            end
                            local.get 1
                            local.get 5
                            i32.const 288
                            i32.add
                            i32.sub
                            local.tee 8
                            i32.const 0
                            i32.gt_s
                            br_if 1 (;@11;)
                            br 2 (;@10;)
                          end
                          local.get 5
                          local.get 10
                          local.get 5
                          i32.load offset=124
                          i32.const 3
                          i32.shl
                          i32.add
                          i64.load align=4
                          i64.store offset=288
                          local.get 5
                          local.get 10
                          local.get 5
                          i32.load offset=128
                          i32.const 3
                          i32.shl
                          i32.add
                          i64.load align=4
                          i64.store offset=296
                          local.get 5
                          local.get 10
                          local.get 5
                          i32.load offset=132
                          i32.const 3
                          i32.shl
                          i32.add
                          i64.load align=4
                          i64.store offset=304
                          local.get 5
                          i32.const 288
                          i32.add
                          local.get 18
                          local.get 13
                          call $fn_3591
                          br 2 (;@9;)
                        end
                        i32.const 1
                        local.get 8
                        i32.const 12
                        i32.div_u
                        local.tee 15
                        local.get 15
                        i32.const 1
                        i32.le_u
                        select
                        local.set 23
                        i32.const 0
                        local.set 0
                        local.get 8
                        i32.const 48
                        i32.ge_u
                        if  ;; label = @11
                          local.get 23
                          i32.const 268435452
                          i32.and
                          local.set 0
                          i32.const 0
                          local.set 2
                          loop  ;; label = @12
                            local.get 5
                            i32.const 16
                            i32.add
                            local.get 2
                            i32.const 3
                            i32.shl
                            i32.add
                            local.tee 31
                            local.get 5
                            i32.const 288
                            i32.add
                            local.get 2
                            i32.const 12
                            i32.mul
                            i32.add
                            local.tee 26
                            v128.load
                            local.tee 39
                            local.get 26
                            v128.load offset=16
                            local.tee 41
                            i8x16.shuffle 0 1 2 3 12 13 14 15 24 25 26 27 0 1 2 3
                            local.get 26
                            v128.load offset=32
                            local.tee 40
                            i8x16.shuffle 0 1 2 3 4 5 6 7 8 9 10 11 20 21 22 23
                            v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
                            local.get 39
                            local.get 41
                            i8x16.shuffle 8 9 10 11 20 21 22 23 0 1 2 3 0 1 2 3
                            local.get 40
                            i8x16.shuffle 0 1 2 3 4 5 6 7 16 17 18 19 28 29 30 31
                            f32x4.div
                            local.tee 42
                            f32x4.mul
                            local.tee 43
                            local.get 42
                            local.get 39
                            local.get 41
                            i8x16.shuffle 4 5 6 7 16 17 18 19 28 29 30 31 0 1 2 3
                            local.get 40
                            i8x16.shuffle 0 1 2 3 4 5 6 7 8 9 10 11 24 25 26 27
                            f32x4.mul
                            local.tee 39
                            i8x16.shuffle 8 9 10 11 24 25 26 27 12 13 14 15 28 29 30 31
                            v128.store offset=16
                            local.get 31
                            local.get 43
                            local.get 39
                            i8x16.shuffle 0 1 2 3 16 17 18 19 4 5 6 7 20 21 22 23
                            v128.store
                            local.get 2
                            i32.const 4
                            i32.add
                            local.tee 2
                            local.get 0
                            i32.ne
                            br_if 0 (;@12;)
                          end
                          local.get 0
                          local.get 15
                          i32.eq
                          br_if 1 (;@10;)
                        end
                        loop  ;; label = @11
                          local.get 5
                          i32.const 288
                          i32.add
                          local.get 0
                          i32.const 12
                          i32.mul
                          i32.add
                          local.tee 2
                          f32.load
                          local.set 32
                          local.get 5
                          i32.const 16
                          i32.add
                          local.get 0
                          i32.const 3
                          i32.shl
                          i32.add
                          local.tee 15
                          f32.const 0x1p+0 (;=1;)
                          local.get 2
                          f32.load offset=8
                          f32.div
                          local.tee 33
                          local.get 2
                          f32.load offset=4
                          f32.mul
                          f32.store offset=4
                          local.get 15
                          local.get 32
                          local.get 33
                          f32.mul
                          f32.store
                          local.get 0
                          i32.const 1
                          i32.add
                          local.tee 0
                          local.get 23
                          i32.ne
                          br_if 0 (;@11;)
                        end
                      end
                      local.get 1
                      local.get 5
                      i32.const 288
                      i32.add
                      i32.eq
                      br_if 0 (;@9;)
                      local.get 5
                      i32.const 16
                      i32.add
                      local.tee 0
                      local.get 18
                      local.get 13
                      call $fn_3591
                      local.get 8
                      i32.const 48
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 5
                      local.get 5
                      v128.load offset=32
                      v128.store offset=24 align=8
                      local.get 0
                      local.get 18
                      local.get 13
                      call $fn_3591
                    end
                    local.get 5
                    i32.const 124
                    i32.add
                    local.get 25
                    call_indirect (type 1)
                    br_if 0 (;@8;)
                  end
                end
                local.get 21
                call $fn_249
                drop
                block  ;; label = @7
                  local.get 5
                  i32.load offset=204
                  local.tee 0
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 0
                  i32.const -1
                  i32.atomic.rmw.add offset=4
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 0
                  local.get 0
                  i32.load
                  i32.load offset=8
                  call_indirect (type 0)
                end
                local.get 5
                i32.const 336
                i32.add
                global.set 0
                br 1 (;@5;)
              end
              call $fn_225
              unreachable
            end
            local.get 24
            i32.eqz
            br_if 0 (;@4;)
            local.get 24
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 24
            local.get 24
            i32.load
            i32.load offset=8
            call_indirect (type 0)
          end
          local.get 12
          call $fn_280
          drop
        end
        local.get 6
        i32.const 784
        i32.add
        global.set 0
        br 1 (;@1;)
      end
      call $fn_225
      unreachable
    end
    block  ;; label = @1
      local.get 20
      i32.load offset=12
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
    local.get 11
    i32.const 916276
    i32.store
    local.get 11
    i32.const 12
    i32.add
    call $fn_211
    drop
    local.get 20
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 9520
  ;; Initial table slot: 3121
  (func $fn_9520 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 i64 v128 v128)
    global.get 0
    i32.const 256
    i32.sub
    local.tee 16
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 16
          i32.const 24
          i32.add
          local.get 0
          i32.const 0
          call $fn_1348
          local.tee 11
          i32.load8_u offset=196
          br_if 0 (;@3;)
          local.get 0
          i32.const 1224
          i32.add
          local.set 22
          local.get 11
          i32.const 48
          i32.add
          local.set 24
          local.get 11
          i32.const 140
          i32.add
          local.set 29
          local.get 11
          i32.const 52
          i32.add
          local.set 30
          local.get 11
          i32.const 4
          i32.add
          local.set 31
          local.get 11
          i32.const 96
          i32.add
          local.set 26
          loop  ;; label = @4
            block  ;; label = @5
              local.get 11
              i32.load8_u offset=197
              i32.const 1
              i32.eq
              if  ;; label = @6
                loop  ;; label = @7
                  local.get 11
                  i32.load offset=192
                  local.set 0
                  local.get 11
                  block (result i32)  ;; label = @8
                    local.get 11
                    i32.load offset=188
                    local.tee 15
                    local.get 11
                    i32.load offset=40
                    i32.const 8191
                    i32.sub
                    local.tee 8
                    i32.ge_s
                    if  ;; label = @9
                      local.get 11
                      local.get 0
                      i32.const 8191
                      i32.add
                      local.tee 0
                      i32.store offset=192
                      local.get 11
                      i32.load offset=32
                      br 1 (;@8;)
                    end
                    local.get 15
                    i32.const 8191
                    i32.add
                  end
                  local.tee 15
                  i32.store offset=188
                  local.get 11
                  local.get 8
                  local.get 15
                  i32.le_s
                  local.get 0
                  local.get 11
                  i32.load offset=44
                  i32.const 8191
                  i32.sub
                  i32.ge_s
                  i32.and
                  i32.store8 offset=196
                  local.get 16
                  i32.const 2147475456
                  local.get 0
                  local.get 0
                  i32.const 2147475456
                  i32.ge_s
                  select
                  i32.const 8191
                  i32.add
                  i32.store offset=252
                  local.get 16
                  i32.const 2147475456
                  local.get 15
                  local.get 15
                  i32.const 2147475456
                  i32.ge_s
                  select
                  i32.const 8191
                  i32.add
                  i32.store offset=248
                  local.get 16
                  local.get 0
                  i32.store offset=244
                  local.get 16
                  local.get 15
                  i32.store offset=240
                  local.get 31
                  local.get 30
                  local.get 16
                  i32.const 240
                  i32.add
                  call $fn_1571
                  i32.eqz
                  br_if 5 (;@2;)
                  local.get 11
                  i32.load8_u offset=136
                  local.get 26
                  local.get 11
                  i32.load
                  local.tee 8
                  v128.load offset=236 align=4
                  v128.store align=4
                  local.get 26
                  local.get 8
                  i64.load offset=268 align=4
                  i64.store offset=32 align=4
                  local.get 26
                  local.get 8
                  v128.load offset=252 align=4
                  v128.store offset=16 align=4
                  i32.eqz
                  if  ;; label = @8
                    local.get 11
                    i32.const 1
                    i32.store8 offset=136
                  end
                  local.get 26
                  i32.const 0
                  local.get 11
                  i32.load offset=188
                  i32.sub
                  f32.convert_i32_s
                  i32.const 0
                  local.get 11
                  i32.load offset=192
                  i32.sub
                  f32.convert_i32_s
                  call $fn_397
                  local.get 11
                  i32.load8_u offset=136
                  i32.eqz
                  br_if 6 (;@1;)
                  local.get 11
                  local.get 26
                  i32.store offset=84
                  local.get 11
                  i32.load
                  i32.load offset=328
                  local.tee 0
                  local.get 0
                  i32.load offset=16
                  i32.add
                  i32.const 0
                  local.get 11
                  i32.load offset=188
                  i32.sub
                  i32.const 0
                  local.get 11
                  i32.load offset=192
                  i32.sub
                  local.get 29
                  call $fn_1565
                  local.get 16
                  local.get 11
                  i64.load offset=72 align=4
                  local.tee 42
                  i64.store32 offset=232
                  local.get 16
                  i64.const 0
                  i64.store offset=224 align=4
                  local.get 16
                  local.get 42
                  i64.const 32
                  i64.shr_u
                  i64.store32 offset=236
                  local.get 29
                  local.get 16
                  i32.const 224
                  i32.add
                  call $fn_1566
                  local.get 11
                  i32.load8_u offset=181
                  i32.const 1
                  i32.and
                  local.tee 0
                  local.get 11
                  i32.load8_u offset=196
                  i32.eqz
                  i32.and
                  br_if 0 (;@7;)
                end
                local.get 0
                i32.eqz
                br_if 1 (;@5;)
                br 3 (;@3;)
              end
              local.get 11
              i32.const 1
              i32.store8 offset=196
            end
            local.get 24
            i32.load offset=40
            i32.load8_u offset=41
            i32.eqz
            if  ;; label = @5
              local.get 24
              i32.load offset=36
              local.set 18
              i32.const 0
              local.set 5
              i32.const 0
              local.set 14
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              local.set 43
              global.get 0
              i32.const 2512
              i32.sub
              local.tee 4
              global.set 0
              local.get 4
              i64.const 549755813888
              i64.store offset=2456 align=4
              local.get 4
              local.get 4
              i32.const 2196
              i32.add
              i32.store offset=2452
              local.get 4
              i64.const 549755813888
              i64.store offset=2188 align=4
              local.get 4
              local.get 4
              i32.const 1672
              i32.add
              i32.store offset=2184
              local.get 4
              i64.const 549755813888
              i64.store offset=1664 align=4
              local.get 4
              local.get 4
              i32.const 1532
              i32.add
              i32.store offset=1660
              local.get 4
              i64.const 549755813888
              i64.store offset=1524 align=4
              local.get 4
              local.get 4
              i32.const 1008
              i32.add
              i32.store offset=1520
              local.get 4
              i32.const 1520
              i32.add
              local.get 4
              i32.const 1660
              i32.add
              local.get 4
              i32.const 2184
              i32.add
              local.get 4
              i32.const 2452
              i32.add
              block  ;; label = @6
                local.get 2
                i32.load offset=4
                local.tee 0
                i32.eqz
                br_if 0 (;@6;)
                local.get 0
                i32.const 56
                i32.mul
                local.tee 9
                i32.const 56
                i32.sub
                local.tee 8
                i32.const 56
                i32.div_u
                local.set 0
                local.get 2
                i32.load
                local.tee 17
                local.set 6
                local.get 8
                i32.const 168
                i32.ge_u
                if  ;; label = @7
                  local.get 17
                  i32.const 176
                  i32.add
                  local.set 10
                  local.get 17
                  i32.const 120
                  i32.add
                  local.set 19
                  local.get 17
                  i32.const -64
                  i32.sub
                  local.set 15
                  local.get 17
                  i32.const 8
                  i32.add
                  local.set 8
                  local.get 17
                  local.get 0
                  i32.const 1
                  i32.add
                  local.tee 0
                  i32.const 268435452
                  i32.and
                  local.tee 27
                  i32.const 56
                  i32.mul
                  i32.add
                  local.set 6
                  loop  ;; label = @8
                    local.get 10
                    local.get 14
                    i32.const 56
                    i32.mul
                    local.tee 25
                    i32.add
                    local.get 19
                    local.get 25
                    i32.add
                    local.get 15
                    local.get 25
                    i32.add
                    local.get 8
                    local.get 25
                    i32.add
                    v128.load32_zero
                    v128.load32_lane 1
                    v128.load32_lane 2
                    v128.load32_lane 3
                    local.get 43
                    i32x4.max_u
                    local.set 43
                    local.get 14
                    i32.const 4
                    i32.add
                    local.tee 14
                    local.get 27
                    i32.ne
                    br_if 0 (;@8;)
                  end
                  local.get 43
                  local.get 43
                  local.get 43
                  i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
                  i32x4.max_u
                  local.tee 43
                  local.get 43
                  local.get 43
                  i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
                  i32x4.max_u
                  i32x4.extract_lane 0
                  local.set 5
                  local.get 0
                  local.get 27
                  i32.eq
                  br_if 1 (;@6;)
                end
                local.get 9
                local.get 17
                i32.add
                local.set 8
                loop  ;; label = @7
                  local.get 6
                  i32.load offset=8
                  local.tee 0
                  local.get 5
                  local.get 0
                  local.get 5
                  i32.gt_u
                  select
                  local.set 5
                  local.get 6
                  i32.const 56
                  i32.add
                  local.tee 6
                  local.get 8
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              local.get 5
              call $via_make_webgl_gr_context_2102
              local.get 5
              call $fn_2101
              local.get 4
              i32.load offset=2184
              local.set 20
              local.get 4
              i32.load offset=2452
              local.set 21
              local.get 5
              call $fn_3543
              local.get 5
              call $fn_2101
              local.get 4
              i32.load offset=1520
              local.set 19
              local.get 4
              i32.load offset=1660
              local.set 15
              block (result i32)  ;; label = @6
                local.get 22
                i32.load offset=32
                i32.const 4
                i32.eq
                if  ;; label = @7
                  local.get 22
                  local.get 3
                  call $via_picture_recorder_finish_1211
                  br_if 1 (;@6;)
                  drop
                end
                local.get 22
                i32.const 16
                i32.add
              end
              local.set 17
              local.get 2
              f32.load offset=32
              local.set 36
              local.get 2
              f32.load offset=28
              local.set 37
              local.get 4
              local.get 18
              i64.load offset=32 align=4
              i64.store offset=1000
              local.get 4
              local.get 18
              v128.load offset=16 align=4
              v128.store offset=984 align=8
              local.get 4
              local.get 18
              v128.load align=4
              v128.store offset=968 align=8
              local.get 4
              i32.const 968
              i32.add
              local.get 37
              local.get 36
              call $fn_867
              drop
              local.get 2
              i32.load offset=4
              local.tee 0
              if  ;; label = @6
                local.get 2
                i32.load
                local.tee 23
                local.get 0
                i32.const 56
                i32.mul
                i32.add
                local.set 27
                loop  ;; label = @7
                  local.get 23
                  i32.load offset=8
                  local.set 6
                  local.get 23
                  i32.load offset=4
                  local.set 0
                  local.get 23
                  i32.load
                  local.set 8
                  local.get 3
                  local.get 23
                  i32.const 36
                  i32.add
                  local.tee 18
                  local.get 4
                  i32.const 968
                  i32.add
                  call $fn_5758
                  if  ;; label = @8
                    local.get 4
                    i32.const 824
                    i32.add
                    local.tee 10
                    local.get 18
                    local.get 3
                    local.get 17
                    local.get 22
                    i32.load offset=36
                    call $fn_3546
                    local.get 4
                    i32.const 176
                    i32.add
                    call $fn_979
                    local.get 10
                    call $fn_1238
                    local.get 4
                    i32.load offset=176
                    local.tee 13
                    call $fn_2100
                    i32.const 0
                    local.set 7
                    i32.const 0
                    local.set 14
                    i32.const 0
                    local.set 5
                    local.get 6
                    if  ;; label = @9
                      loop  ;; label = @10
                        block  ;; label = @11
                          local.get 0
                          local.get 5
                          i32.const 3
                          i32.shl
                          i32.add
                          local.tee 9
                          f32.load
                          local.tee 32
                          local.get 32
                          f32.sub
                          local.get 9
                          f32.load offset=4
                          f32.mul
                          local.tee 32
                          local.get 32
                          f32.ne
                          br_if 0 (;@11;)
                          local.get 4
                          i32.const 416
                          i32.add
                          local.get 13
                          i32.const 8
                          local.get 8
                          local.get 5
                          i32.const 1
                          i32.shl
                          i32.add
                          local.tee 10
                          i32.load16_u
                          i32.const 2
                          i32.shl
                          call $fn_1051
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 4
                              i32.load16_u offset=421 align=1
                              i32.const 12
                              i32.shr_u
                              i32.const 3
                              i32.and
                              i32.const 1
                              i32.sub
                              br_table 0 (;@13;) 1 (;@12;) 2 (;@11;)
                            end
                            local.get 4
                            local.get 4
                            v128.load offset=416 align=8
                            v128.store offset=120 align=8
                            local.get 9
                            i64.load align=4
                            local.set 42
                            local.get 21
                            local.get 7
                            i32.const 2
                            i32.shl
                            i32.add
                            local.get 13
                            i32.load offset=260
                            local.get 4
                            i64.load32_u offset=120
                            local.get 4
                            i64.load8_u offset=124
                            i64.const 32
                            i64.shl
                            i64.or
                            i64.const 20
                            i64.shr_u
                            i32.wrap_i64
                            i32.const 2
                            i32.shl
                            i32.add
                            i32.load
                            i32.store
                            local.get 20
                            local.get 7
                            i32.const 3
                            i32.shl
                            i32.add
                            local.get 42
                            i64.store align=4
                            local.get 7
                            i32.const 1
                            i32.add
                            local.set 7
                            br 1 (;@11;)
                          end
                          local.get 9
                          i64.load align=4
                          local.set 42
                          local.get 15
                          local.get 14
                          i32.const 1
                          i32.shl
                          i32.add
                          local.get 10
                          i32.load16_u
                          i32.store16
                          local.get 19
                          local.get 14
                          i32.const 3
                          i32.shl
                          i32.add
                          local.get 42
                          i64.store align=4
                          local.get 14
                          i32.const 1
                          i32.add
                          local.set 14
                        end
                        local.get 5
                        i32.const 1
                        i32.add
                        local.tee 5
                        local.get 6
                        i32.ne
                        br_if 0 (;@10;)
                      end
                    end
                    local.get 13
                    call $fn_2099
                    local.get 4
                    i32.const 304
                    i32.add
                    local.get 3
                    call $fn_286
                    local.set 12
                    local.get 4
                    local.get 4
                    i32.load offset=352
                    local.tee 0
                    i32.const -2
                    i32.and
                    local.get 18
                    i32.load8_u offset=17
                    i32.const 1
                    i32.sub
                    i32.const 255
                    i32.and
                    i32.const 2
                    i32.lt_u
                    i32.or
                    i32.store offset=352
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 4
                        i32.load offset=308
                        local.get 12
                        i32.load
                        i32.or
                        br_if 0 (;@10;)
                        local.get 4
                        i32.load offset=312
                        br_if 0 (;@10;)
                        local.get 0
                        i32.const 192
                        i32.and
                        i32.const 0
                        i32.ne
                        local.get 4
                        f32.load offset=344
                        f32.const 0x0p+0 (;=0;)
                        f32.ne
                        i32.and
                        br_if 0 (;@10;)
                        local.get 7
                        i32.eqz
                        br_if 1 (;@9;)
                        local.get 20
                        i32.const 0
                        local.get 7
                        select
                        local.set 13
                        i32.const 0
                        local.set 5
                        loop  ;; label = @11
                          local.get 21
                          local.get 5
                          i32.const 2
                          i32.shl
                          i32.add
                          i32.load
                          i32.load offset=12
                          local.tee 0
                          i32.const 4
                          i32.add
                          i32.const 0
                          local.get 0
                          i32.load8_u offset=12
                          select
                          local.set 9
                          local.get 4
                          i32.const 2496
                          i32.add
                          local.tee 10
                          i64.const 69784829952
                          i64.store
                          local.get 4
                          i32.const 2480
                          i32.add
                          local.tee 8
                          v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                          v128.store
                          local.get 4
                          v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                          v128.store offset=2464
                          local.get 4
                          i32.const 416
                          i32.add
                          local.get 4
                          f32.load offset=960
                          local.tee 32
                          local.get 32
                          local.get 37
                          local.get 13
                          local.get 5
                          i32.const 3
                          i32.shl
                          i32.add
                          local.tee 0
                          f32.load
                          f32.add
                          local.get 36
                          local.get 0
                          f32.load offset=4
                          f32.add
                          call $fn_757
                          local.get 10
                          local.get 4
                          i64.load offset=448 align=4
                          i64.store
                          local.get 8
                          local.get 4
                          v128.load offset=432 align=4
                          v128.store
                          local.get 4
                          local.get 4
                          v128.load offset=416 align=4
                          v128.store offset=2464
                          i32.const 0
                          local.set 6
                          local.get 1
                          if  ;; label = @12
                            local.get 1
                            local.get 1
                            i32.load offset=2620
                            local.tee 6
                            i32.const 1
                            i32.add
                            i32.store offset=2620
                            local.get 1
                            i32.load offset=2596
                            local.tee 0
                            local.get 0
                            i32.load offset=76
                            i32.const 1
                            i32.add
                            i32.store offset=76
                          end
                          local.get 1
                          local.get 4
                          i32.const 2464
                          i32.add
                          call $canvas_concat_matrix_469
                          local.get 1
                          local.get 9
                          local.get 12
                          local.get 1
                          i32.load
                          i32.load offset=116
                          call_indirect (type 4)
                          local.get 1
                          local.get 6
                          call $fn_578
                          local.get 5
                          i32.const 1
                          i32.add
                          local.tee 5
                          local.get 7
                          i32.ne
                          br_if 0 (;@11;)
                        end
                        br 1 (;@9;)
                      end
                      i32.const 0
                      local.set 5
                      local.get 7
                      i32.eqz
                      br_if 0 (;@9;)
                      loop  ;; label = @10
                        local.get 21
                        local.get 5
                        i32.const 2
                        i32.shl
                        i32.add
                        i32.load
                        i32.load offset=12
                        local.tee 0
                        i32.const 4
                        i32.add
                        i32.const 0
                        local.get 0
                        i32.load8_u offset=12
                        select
                        local.set 9
                        local.get 4
                        i32.const 2496
                        i32.add
                        local.tee 6
                        i64.const 69784829952
                        i64.store
                        local.get 4
                        i32.const 2480
                        i32.add
                        local.tee 10
                        v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                        v128.store
                        local.get 4
                        v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                        v128.store offset=2464
                        local.get 4
                        i32.const 416
                        i32.add
                        local.tee 8
                        local.get 4
                        f32.load offset=960
                        local.tee 32
                        local.get 32
                        local.get 37
                        local.get 20
                        local.get 5
                        i32.const 3
                        i32.shl
                        i32.add
                        local.tee 0
                        f32.load
                        f32.add
                        local.get 36
                        local.get 0
                        f32.load offset=4
                        f32.add
                        call $fn_757
                        local.get 6
                        local.get 4
                        i64.load offset=448 align=4
                        i64.store
                        local.get 10
                        local.get 4
                        v128.load offset=432 align=4
                        v128.store
                        local.get 4
                        local.get 4
                        v128.load offset=416 align=4
                        v128.store offset=2464
                        local.get 8
                        call $fn_399
                        local.tee 8
                        local.get 9
                        local.get 4
                        i32.const 2464
                        i32.add
                        i32.const 0
                        call $fn_927
                        local.get 4
                        i32.const 1
                        i32.store8 offset=805
                        local.get 4
                        i32.const 240
                        i32.add
                        local.tee 0
                        local.get 8
                        i32.const 0
                        call $fn_391
                        local.get 1
                        local.get 0
                        local.get 12
                        local.get 1
                        i32.load
                        i32.load offset=116
                        call_indirect (type 4)
                        local.get 0
                        call $fn_217
                        drop
                        local.get 8
                        call $fn_345
                        drop
                        local.get 5
                        i32.const 1
                        i32.add
                        local.tee 5
                        local.get 7
                        i32.ne
                        br_if 0 (;@10;)
                      end
                    end
                    local.get 12
                    call $fn_249
                    drop
                    block  ;; label = @9
                      local.get 14
                      i32.eqz
                      if  ;; label = @10
                        i32.const 0
                        local.set 8
                        i32.const 0
                        local.set 0
                        i32.const 0
                        local.set 6
                        br 1 (;@9;)
                      end
                      local.get 15
                      i32.const 0
                      local.get 14
                      select
                      local.set 10
                      local.get 19
                      i32.const 0
                      local.get 14
                      select
                      local.set 8
                      local.get 4
                      i32.load offset=176
                      local.tee 13
                      call $fn_2100
                      i32.const 0
                      local.set 7
                      i32.const 0
                      local.set 6
                      i32.const 0
                      local.set 5
                      loop  ;; label = @10
                        block  ;; label = @11
                          local.get 8
                          local.get 5
                          i32.const 3
                          i32.shl
                          i32.add
                          local.tee 9
                          f32.load
                          local.tee 32
                          local.get 32
                          f32.sub
                          local.get 9
                          f32.load offset=4
                          f32.mul
                          local.tee 32
                          local.get 32
                          f32.ne
                          br_if 0 (;@11;)
                          local.get 4
                          i32.const 416
                          i32.add
                          local.get 13
                          i32.const 10
                          local.get 10
                          local.get 5
                          i32.const 1
                          i32.shl
                          i32.add
                          local.tee 0
                          i32.load16_u
                          i32.const 2
                          i32.shl
                          call $fn_1051
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 4
                              i32.load16_u offset=421 align=1
                              i32.const 14
                              i32.shr_u
                              i32.const 1
                              i32.sub
                              br_table 0 (;@13;) 1 (;@12;) 2 (;@11;)
                            end
                            local.get 4
                            local.get 4
                            v128.load offset=416 align=8
                            v128.store offset=104 align=8
                            local.get 9
                            i64.load align=4
                            local.set 42
                            local.get 21
                            local.get 7
                            i32.const 2
                            i32.shl
                            i32.add
                            local.get 13
                            i32.load offset=260
                            local.get 4
                            i64.load32_u offset=104
                            local.get 4
                            i64.load8_u offset=108
                            i64.const 32
                            i64.shl
                            i64.or
                            i64.const 20
                            i64.shr_u
                            i32.wrap_i64
                            i32.const 2
                            i32.shl
                            i32.add
                            i32.load
                            i32.store
                            local.get 20
                            local.get 7
                            i32.const 3
                            i32.shl
                            i32.add
                            local.get 42
                            i64.store align=4
                            local.get 7
                            i32.const 1
                            i32.add
                            local.set 7
                            br 1 (;@11;)
                          end
                          local.get 9
                          i64.load align=4
                          local.set 42
                          local.get 15
                          local.get 6
                          i32.const 1
                          i32.shl
                          i32.add
                          local.get 0
                          i32.load16_u
                          i32.store16
                          local.get 19
                          local.get 6
                          i32.const 3
                          i32.shl
                          i32.add
                          local.get 42
                          i64.store align=4
                          local.get 6
                          i32.const 1
                          i32.add
                          local.set 6
                        end
                        local.get 5
                        i32.const 1
                        i32.add
                        local.tee 5
                        local.get 14
                        i32.ne
                        br_if 0 (;@10;)
                      end
                      local.get 13
                      call $fn_2099
                      i32.const 0
                      local.set 5
                      local.get 15
                      i32.const 0
                      local.get 6
                      select
                      local.set 8
                      local.get 19
                      i32.const 0
                      local.get 6
                      select
                      local.set 0
                      local.get 7
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 20
                      i32.const 0
                      local.get 7
                      select
                      local.set 9
                      loop  ;; label = @10
                        local.get 21
                        local.get 5
                        i32.const 2
                        i32.shl
                        i32.add
                        i32.load
                        i32.load offset=16
                        local.tee 10
                        i32.load8_u offset=8
                        i32.const 1
                        i32.eq
                        if (result i32)  ;; label = @11
                          local.get 10
                          i32.load offset=4
                        else
                          i32.const 0
                        end
                        local.set 12
                        local.get 4
                        i64.const 69784829952
                        i64.store offset=336
                        local.get 4
                        v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                        v128.store offset=320
                        local.get 4
                        v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                        v128.store offset=304
                        local.get 4
                        i32.const 416
                        i32.add
                        local.get 4
                        f32.load offset=960
                        local.tee 32
                        local.get 32
                        local.get 37
                        local.get 9
                        local.get 5
                        i32.const 3
                        i32.shl
                        i32.add
                        local.tee 10
                        f32.load
                        f32.add
                        local.get 36
                        local.get 10
                        f32.load offset=4
                        f32.add
                        call $fn_757
                        local.get 4
                        local.get 4
                        i64.load offset=448 align=4
                        i64.store offset=336
                        local.get 4
                        local.get 4
                        v128.load offset=432 align=4
                        v128.store offset=320
                        local.get 4
                        local.get 4
                        v128.load offset=416 align=4
                        v128.store offset=304
                        i32.const 0
                        local.set 14
                        local.get 1
                        if  ;; label = @11
                          local.get 1
                          i32.load offset=2620
                          local.set 14
                        end
                        local.get 4
                        i32.const 416
                        i32.add
                        local.tee 13
                        local.get 12
                        local.get 12
                        i32.load
                        i32.load offset=28
                        call_indirect (type 2)
                        local.get 4
                        i32.const 304
                        i32.add
                        local.tee 10
                        local.get 13
                        local.get 13
                        call $fn_259
                        drop
                        local.get 1
                        local.get 13
                        local.get 3
                        call $fn_1344
                        drop
                        local.get 12
                        local.get 1
                        local.get 10
                        call $fn_2521
                        local.get 1
                        local.get 14
                        call $fn_578
                        local.get 5
                        i32.const 1
                        i32.add
                        local.tee 5
                        local.get 7
                        i32.ne
                        br_if 0 (;@10;)
                      end
                    end
                    block  ;; label = @9
                      local.get 4
                      i32.load offset=176
                      local.tee 10
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 10
                      i32.const -1
                      i32.atomic.rmw.add offset=4
                      i32.const 1
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 10
                      local.get 10
                      i32.load
                      i32.load offset=8
                      call_indirect (type 0)
                    end
                    local.get 4
                    i32.const 824
                    i32.add
                    call $fn_422
                    drop
                  end
                  block  ;; label = @8
                    local.get 6
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 4
                    i32.load offset=1004
                    local.tee 5
                    i32.const 192
                    i32.and
                    i32.const 128
                    i32.eq
                    if  ;; label = @9
                      local.get 4
                      i32.const 15
                      i32.const 15
                      i32.const 15
                      i32.const 192
                      local.get 4
                      f32.load offset=1000
                      f32.const 0x1p+0 (;=1;)
                      f32.ne
                      select
                      local.get 4
                      f32.load offset=996
                      f32.const 0x0p+0 (;=0;)
                      f32.ne
                      select
                      local.get 4
                      f32.load offset=992
                      f32.const 0x0p+0 (;=0;)
                      f32.ne
                      select
                      local.tee 5
                      i32.store offset=1004
                    end
                    block  ;; label = @9
                      local.get 5
                      i32.const 8
                      i32.and
                      if  ;; label = @10
                        local.get 6
                        local.set 10
                        br 1 (;@9;)
                      end
                      local.get 4
                      i32.const 416
                      i32.add
                      local.tee 10
                      local.get 18
                      local.get 3
                      local.get 17
                      local.get 22
                      i32.load offset=36
                      local.get 4
                      i32.const 968
                      i32.add
                      call $fn_2105
                      local.get 4
                      i32.const 240
                      i32.add
                      call $fn_979
                      local.get 10
                      call $fn_1238
                      local.get 4
                      i32.load offset=240
                      local.tee 12
                      v128.load64_zero offset=88 align=4
                      local.set 44
                      local.get 12
                      f32.load offset=76
                      local.set 33
                      local.get 12
                      f32.load offset=72
                      local.set 32
                      local.get 4
                      local.get 4
                      i64.load offset=1000
                      i64.store offset=856
                      local.get 4
                      local.get 4
                      v128.load offset=984 align=8
                      v128.store offset=840 align=8
                      local.get 4
                      local.get 4
                      v128.load offset=968 align=8
                      v128.store offset=824 align=8
                      local.get 4
                      i32.const 824
                      i32.add
                      local.get 32
                      local.get 33
                      call $fn_397
                      local.get 12
                      call $fn_2100
                      i32.const 0
                      local.set 7
                      i32.const 0
                      local.set 10
                      i32.const 0
                      local.set 5
                      loop  ;; label = @10
                        block  ;; label = @11
                          local.get 0
                          local.get 5
                          i32.const 3
                          i32.shl
                          i32.add
                          local.tee 13
                          f32.load
                          local.tee 32
                          local.get 32
                          f32.sub
                          local.get 13
                          f32.load offset=4
                          f32.mul
                          local.tee 32
                          local.get 32
                          f32.ne
                          br_if 0 (;@11;)
                          local.get 13
                          i64.load align=4
                          local.set 42
                          local.get 4
                          i32.load offset=860
                          local.tee 14
                          i32.const 192
                          i32.and
                          i32.const 128
                          i32.eq
                          if  ;; label = @12
                            local.get 4
                            i32.const 15
                            i32.const 15
                            i32.const 15
                            i32.const 192
                            local.get 4
                            f32.load offset=856
                            f32.const 0x1p+0 (;=1;)
                            f32.ne
                            select
                            local.get 4
                            f32.load offset=852
                            f32.const 0x0p+0 (;=0;)
                            f32.ne
                            select
                            local.get 4
                            f32.load offset=848
                            f32.const 0x0p+0 (;=0;)
                            f32.ne
                            select
                            local.tee 14
                            i32.store offset=860
                          end
                          local.get 8
                          local.get 5
                          i32.const 1
                          i32.shl
                          i32.add
                          local.set 9
                          block  ;; label = @12
                            local.get 14
                            i32.const 8
                            i32.and
                            if  ;; label = @13
                              local.get 4
                              local.get 42
                              i64.store offset=96
                              local.get 4
                              local.get 42
                              i64.store offset=304
                              local.get 4
                              i32.const 2464
                              i32.add
                              local.get 4
                              i32.const 824
                              i32.add
                              local.get 4
                              i32.const 96
                              i32.add
                              call $fn_377
                              br 1 (;@12;)
                            end
                            local.get 4
                            local.get 4
                            f32.load offset=832
                            local.get 4
                            f32.load offset=824
                            local.get 42
                            i32.wrap_i64
                            f32.reinterpret_i32
                            local.tee 33
                            f32.mul
                            local.get 4
                            f32.load offset=828
                            local.get 42
                            i64.const 32
                            i64.shr_u
                            i32.wrap_i64
                            f32.reinterpret_i32
                            local.tee 32
                            f32.mul
                            f32.add
                            f32.add
                            f32.store offset=2464
                            local.get 4
                            local.get 4
                            f32.load offset=844
                            local.get 4
                            f32.load offset=836
                            local.get 33
                            f32.mul
                            local.get 4
                            f32.load offset=840
                            local.get 32
                            f32.mul
                            f32.add
                            f32.add
                            f32.store offset=2468
                          end
                          local.get 4
                          i32.const 304
                          i32.add
                          local.get 12
                          i32.const 2
                          local.get 9
                          i32.load16_u
                          i32.const 2
                          i32.shl
                          local.get 44
                          local.get 4
                          v128.load64_zero offset=2464
                          local.tee 43
                          local.get 43
                          f32x4.floor
                          f32x4.sub
                          v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
                          f32x4.add
                          v128.const i32x4 0x40800000 0x49800000 0x00000000 0x00000000
                          f32x4.mul
                          i32x4.trunc_sat_f32x4_s
                          v128.and
                          local.tee 43
                          i32x4.extract_lane 0
                          i32.or
                          local.get 43
                          i32x4.extract_lane 1
                          i32.or
                          call $fn_1051
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 4
                              i32.load16_u offset=309 align=1
                              i32.const 6
                              i32.shr_u
                              i32.const 3
                              i32.and
                              i32.const 1
                              i32.sub
                              br_table 0 (;@13;) 1 (;@12;) 2 (;@11;)
                            end
                            local.get 4
                            local.get 4
                            v128.load offset=304 align=8
                            v128.store offset=80 align=8
                            local.get 4
                            f32.load offset=2464
                            local.set 33
                            local.get 4
                            f32.load offset=2468
                            local.set 32
                            local.get 21
                            local.get 7
                            i32.const 2
                            i32.shl
                            i32.add
                            local.get 12
                            i32.load offset=260
                            local.get 4
                            i64.load32_u offset=80
                            local.get 4
                            i64.load8_u offset=84
                            i64.const 32
                            i64.shl
                            i64.or
                            i64.const 20
                            i64.shr_u
                            i32.wrap_i64
                            i32.const 2
                            i32.shl
                            i32.add
                            i32.load
                            i32.store
                            local.get 20
                            local.get 7
                            i32.const 3
                            i32.shl
                            i32.add
                            local.get 33
                            f32.floor
                            i32.reinterpret_f32
                            i64.extend_i32_u
                            local.get 32
                            f32.floor
                            i32.reinterpret_f32
                            i64.extend_i32_u
                            i64.const 32
                            i64.shl
                            i64.or
                            i64.store align=4
                            local.get 7
                            i32.const 1
                            i32.add
                            local.set 7
                            br 1 (;@11;)
                          end
                          local.get 13
                          i64.load align=4
                          local.set 42
                          local.get 15
                          local.get 10
                          i32.const 1
                          i32.shl
                          i32.add
                          local.get 9
                          i32.load16_u
                          i32.store16
                          local.get 19
                          local.get 10
                          i32.const 3
                          i32.shl
                          i32.add
                          local.get 42
                          i64.store align=4
                          local.get 10
                          i32.const 1
                          i32.add
                          local.set 10
                        end
                        local.get 5
                        i32.const 1
                        i32.add
                        local.tee 5
                        local.get 6
                        i32.ne
                        br_if 0 (;@10;)
                      end
                      local.get 12
                      call $fn_2099
                      local.get 4
                      local.get 7
                      i32.store offset=412
                      local.get 4
                      local.get 20
                      i32.const 0
                      local.get 7
                      select
                      i32.store offset=408
                      local.get 4
                      local.get 21
                      i32.const 0
                      local.get 7
                      select
                      i32.store offset=404
                      local.get 24
                      i32.load
                      i32.load offset=8
                      local.set 0
                      local.get 4
                      local.get 7
                      i32.store offset=72
                      local.get 4
                      local.get 4
                      i64.load offset=404 align=4
                      i64.store offset=64
                      local.get 24
                      local.get 4
                      i32.const -64
                      i32.sub
                      local.get 3
                      local.get 0
                      call_indirect (type 4)
                      block  ;; label = @10
                        local.get 4
                        i32.load offset=240
                        local.tee 0
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 0
                        i32.const -1
                        i32.atomic.rmw.add offset=4
                        i32.const 1
                        i32.ne
                        br_if 0 (;@10;)
                        local.get 0
                        local.get 0
                        i32.load
                        i32.load offset=8
                        call_indirect (type 0)
                      end
                      local.get 4
                      i32.const 416
                      i32.add
                      call $fn_422
                      drop
                      local.get 19
                      local.set 0
                      local.get 15
                      local.set 8
                      local.get 10
                      i32.eqz
                      br_if 1 (;@8;)
                    end
                    local.get 4
                    i32.const 416
                    i32.add
                    local.tee 6
                    local.get 18
                    local.get 3
                    local.get 17
                    local.get 22
                    i32.load offset=36
                    i32.const 908636
                    call $fn_2105
                    local.get 4
                    i32.const 304
                    i32.add
                    local.get 6
                    call $fn_980
                    local.set 25
                    local.get 4
                    local.get 10
                    i32.store offset=292
                    local.get 4
                    local.get 8
                    i32.store offset=288
                    local.get 4
                    local.get 4
                    i64.load offset=288 align=4
                    i64.store offset=56
                    local.get 4
                    i32.const 296
                    i32.add
                    local.get 25
                    local.get 4
                    i32.const 56
                    i32.add
                    call $fn_1384
                    block  ;; label = @9
                      local.get 4
                      i32.load offset=300
                      local.tee 28
                      i32.eqz
                      br_if 0 (;@9;)
                      i32.const 0
                      local.set 5
                      f32.const -0x1.fffffep+127 (;=-3.40282e+38;)
                      local.set 35
                      local.get 4
                      i32.load offset=296
                      local.set 7
                      loop  ;; label = @10
                        block  ;; label = @11
                          local.get 7
                          local.get 5
                          i32.const 2
                          i32.shl
                          i32.add
                          i32.load
                          local.tee 6
                          i32.load16_u
                          local.tee 12
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 6
                          i32.load16_u offset=2
                          local.tee 13
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 6
                          i32.load16_s offset=6
                          local.set 9
                          local.get 6
                          i32.load16_s offset=4
                          local.set 6
                          local.get 4
                          i32.const 4
                          i32.store offset=244
                          local.get 4
                          i32.const 4
                          i32.store offset=180
                          local.get 4
                          local.get 4
                          i32.const 2464
                          i32.add
                          i32.store offset=240
                          local.get 4
                          local.get 6
                          f32.convert_i32_s
                          local.tee 38
                          local.get 13
                          f32.convert_i32_u
                          f32.add
                          local.tee 33
                          f32.store offset=844
                          local.get 4
                          local.get 9
                          f32.convert_i32_s
                          local.tee 39
                          local.get 12
                          f32.convert_i32_u
                          f32.add
                          local.tee 34
                          f32.store offset=840
                          local.get 4
                          local.get 38
                          f32.store offset=828
                          local.get 4
                          local.get 39
                          f32.store offset=824
                          local.get 4
                          local.get 33
                          f32.store offset=852
                          local.get 4
                          local.get 39
                          f32.store offset=848
                          local.get 4
                          local.get 38
                          f32.store offset=836
                          local.get 4
                          local.get 34
                          f32.store offset=832
                          local.get 4
                          local.get 4
                          i64.load offset=240 align=4
                          i64.store offset=48
                          local.get 4
                          local.get 4
                          i32.const 824
                          i32.add
                          i32.store offset=176
                          local.get 4
                          local.get 4
                          i64.load offset=176 align=4
                          i64.store offset=40
                          local.get 4
                          i32.const 968
                          i32.add
                          local.get 4
                          i32.const 48
                          i32.add
                          local.get 4
                          i32.const 40
                          i32.add
                          call $fn_362
                          local.get 4
                          f32.load offset=2472
                          local.get 4
                          f32.load offset=2464
                          f32.sub
                          local.get 4
                          f32.load offset=2476
                          local.get 4
                          f32.load offset=2468
                          f32.sub
                          call $fn_330
                          local.set 40
                          local.get 4
                          f32.load offset=2480
                          local.get 4
                          f32.load offset=2472
                          f32.sub
                          local.get 4
                          f32.load offset=2484
                          local.get 4
                          f32.load offset=2476
                          f32.sub
                          call $fn_330
                          local.set 41
                          local.get 4
                          f32.load offset=2488
                          local.get 4
                          f32.load offset=2480
                          f32.sub
                          local.get 4
                          f32.load offset=2492
                          local.get 4
                          f32.load offset=2484
                          f32.sub
                          call $fn_330
                          local.set 32
                          local.get 4
                          f32.load offset=2464
                          local.get 4
                          f32.load offset=2488
                          f32.sub
                          local.get 4
                          f32.load offset=2468
                          local.get 4
                          f32.load offset=2492
                          f32.sub
                          call $fn_330
                          local.get 33
                          local.get 38
                          f32.sub
                          local.tee 33
                          f32.div
                          local.tee 38
                          local.get 32
                          local.get 34
                          local.get 39
                          f32.sub
                          local.tee 32
                          f32.div
                          local.tee 34
                          local.get 41
                          local.get 33
                          f32.div
                          local.tee 33
                          local.get 40
                          local.get 32
                          f32.div
                          local.tee 32
                          local.get 35
                          local.get 32
                          local.get 35
                          f32.gt
                          select
                          local.tee 32
                          local.get 32
                          local.get 33
                          f32.lt
                          select
                          local.tee 32
                          local.get 32
                          local.get 34
                          f32.lt
                          select
                          local.tee 32
                          local.get 32
                          local.get 38
                          f32.lt
                          select
                          local.set 35
                        end
                        local.get 5
                        i32.const 1
                        i32.add
                        local.tee 5
                        local.get 28
                        i32.ne
                        br_if 0 (;@10;)
                      end
                      local.get 35
                      f32.const 0x0p+0 (;=0;)
                      f32.le
                      br_if 0 (;@9;)
                      local.get 23
                      f32.load offset=40
                      local.set 32
                      local.get 4
                      i64.const 69784829952
                      i64.store offset=272
                      local.get 4
                      v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                      v128.store offset=256
                      local.get 4
                      v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                      v128.store offset=240
                      local.get 4
                      i32.const 240
                      i32.add
                      local.tee 9
                      f32.const 0x1p+8 (;=256;)
                      local.get 32
                      f32.div
                      local.get 35
                      local.get 35
                      local.get 32
                      f32.mul
                      f32.const 0x1p+8 (;=256;)
                      f32.gt
                      select
                      local.tee 34
                      local.get 34
                      call $fn_462
                      local.get 4
                      i32.const 824
                      i32.add
                      local.tee 6
                      local.get 18
                      local.get 3
                      local.get 17
                      local.get 22
                      i32.load offset=36
                      local.get 9
                      call $fn_2105
                      local.get 4
                      i32.const 236
                      i32.add
                      call $fn_979
                      local.get 6
                      call $fn_1238
                      local.get 4
                      i32.load offset=236
                      local.tee 12
                      v128.load64_zero offset=88 align=4
                      local.set 44
                      local.get 12
                      f32.load offset=76
                      local.set 33
                      local.get 12
                      f32.load offset=72
                      local.set 32
                      local.get 4
                      i32.const 2496
                      i32.add
                      local.get 4
                      i64.load offset=1000
                      i64.store
                      local.get 4
                      i32.const 2480
                      i32.add
                      local.get 4
                      v128.load offset=984 align=8
                      v128.store align=8
                      local.get 4
                      local.get 4
                      v128.load offset=968 align=8
                      v128.store offset=2464 align=8
                      local.get 4
                      i32.const 2464
                      i32.add
                      local.get 32
                      local.get 33
                      call $fn_397
                      local.get 12
                      call $fn_2100
                      i32.const 0
                      local.set 7
                      i32.const 0
                      local.set 13
                      i32.const 0
                      local.set 5
                      loop  ;; label = @10
                        block  ;; label = @11
                          local.get 0
                          local.get 5
                          i32.const 3
                          i32.shl
                          i32.add
                          local.tee 9
                          f32.load
                          local.tee 32
                          local.get 32
                          f32.sub
                          local.get 9
                          f32.load offset=4
                          f32.mul
                          local.tee 32
                          local.get 32
                          f32.ne
                          br_if 0 (;@11;)
                          local.get 9
                          i64.load align=4
                          local.set 42
                          local.get 4
                          i32.load offset=2500
                          local.tee 14
                          i32.const 192
                          i32.and
                          i32.const 128
                          i32.eq
                          if  ;; label = @12
                            local.get 4
                            i32.const 15
                            i32.const 15
                            i32.const 15
                            i32.const 192
                            local.get 4
                            i32.const 2464
                            i32.add
                            local.tee 6
                            f32.load offset=32
                            f32.const 0x1p+0 (;=1;)
                            f32.ne
                            select
                            local.get 6
                            f32.load offset=28
                            f32.const 0x0p+0 (;=0;)
                            f32.ne
                            select
                            local.get 6
                            f32.load offset=24
                            f32.const 0x0p+0 (;=0;)
                            f32.ne
                            select
                            local.tee 14
                            i32.store offset=2500
                          end
                          local.get 8
                          local.get 5
                          i32.const 1
                          i32.shl
                          i32.add
                          local.set 6
                          block  ;; label = @12
                            local.get 14
                            i32.const 8
                            i32.and
                            if  ;; label = @13
                              local.get 4
                              local.get 42
                              i64.store offset=32
                              local.get 4
                              local.get 42
                              i64.store offset=176
                              local.get 4
                              i32.const 208
                              i32.add
                              local.get 4
                              i32.const 2464
                              i32.add
                              local.get 4
                              i32.const 32
                              i32.add
                              call $fn_377
                              br 1 (;@12;)
                            end
                            local.get 4
                            local.get 4
                            f32.load offset=2472
                            local.get 4
                            f32.load offset=2464
                            local.get 42
                            i32.wrap_i64
                            f32.reinterpret_i32
                            local.tee 33
                            f32.mul
                            local.get 4
                            f32.load offset=2468
                            local.get 42
                            i64.const 32
                            i64.shr_u
                            i32.wrap_i64
                            f32.reinterpret_i32
                            local.tee 32
                            f32.mul
                            f32.add
                            f32.add
                            f32.store offset=208
                            local.get 4
                            local.get 4
                            f32.load offset=2484
                            local.get 4
                            f32.load offset=2476
                            local.get 33
                            f32.mul
                            local.get 4
                            f32.load offset=2480
                            local.get 32
                            f32.mul
                            f32.add
                            f32.add
                            f32.store offset=212
                          end
                          local.get 4
                          i32.const 176
                          i32.add
                          local.get 12
                          i32.const 2
                          local.get 6
                          i32.load16_u
                          i32.const 2
                          i32.shl
                          local.get 44
                          local.get 4
                          v128.load64_zero offset=208
                          local.tee 43
                          local.get 43
                          f32x4.floor
                          f32x4.sub
                          v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
                          f32x4.add
                          v128.const i32x4 0x40800000 0x49800000 0x00000000 0x00000000
                          f32x4.mul
                          i32x4.trunc_sat_f32x4_s
                          v128.and
                          local.tee 43
                          i32x4.extract_lane 0
                          i32.or
                          local.get 43
                          i32x4.extract_lane 1
                          i32.or
                          call $fn_1051
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 4
                              i32.load16_u offset=181 align=1
                              i32.const 6
                              i32.shr_u
                              i32.const 3
                              i32.and
                              i32.const 1
                              i32.sub
                              br_table 0 (;@13;) 1 (;@12;) 2 (;@11;)
                            end
                            local.get 4
                            local.get 4
                            v128.load offset=176 align=8
                            v128.store offset=16 align=8
                            local.get 9
                            i64.load align=4
                            local.set 42
                            local.get 21
                            local.get 7
                            i32.const 2
                            i32.shl
                            i32.add
                            local.get 12
                            i32.load offset=260
                            local.get 4
                            i64.load32_u offset=16
                            local.get 4
                            i64.load8_u offset=20
                            i64.const 32
                            i64.shl
                            i64.or
                            i64.const 20
                            i64.shr_u
                            i32.wrap_i64
                            i32.const 2
                            i32.shl
                            i32.add
                            i32.load
                            i32.store
                            local.get 20
                            local.get 7
                            i32.const 3
                            i32.shl
                            i32.add
                            local.get 42
                            i64.store align=4
                            local.get 7
                            i32.const 1
                            i32.add
                            local.set 7
                            br 1 (;@11;)
                          end
                          local.get 9
                          i64.load align=4
                          local.set 42
                          local.get 15
                          local.get 13
                          i32.const 1
                          i32.shl
                          i32.add
                          local.get 6
                          i32.load16_u
                          i32.store16
                          local.get 19
                          local.get 13
                          i32.const 3
                          i32.shl
                          i32.add
                          local.get 42
                          i64.store align=4
                          local.get 13
                          i32.const 1
                          i32.add
                          local.set 13
                        end
                        local.get 5
                        i32.const 1
                        i32.add
                        local.tee 5
                        local.get 10
                        i32.ne
                        br_if 0 (;@10;)
                      end
                      local.get 12
                      call $fn_2099
                      local.get 7
                      if  ;; label = @10
                        i32.const 0
                        local.set 5
                        local.get 20
                        i32.const 0
                        local.get 7
                        select
                        local.set 6
                        f32.const 0x1p+0 (;=1;)
                        local.get 34
                        f32.div
                        local.set 34
                        loop  ;; label = @11
                          local.get 4
                          i32.const 208
                          i32.add
                          local.get 21
                          local.get 5
                          i32.const 2
                          i32.shl
                          i32.add
                          i32.load
                          call $fn_2649
                          local.get 4
                          i32.load8_u offset=232
                          i32.const 3
                          i32.eq
                          if  ;; label = @12
                            local.get 4
                            i32.const 176
                            i32.add
                            local.tee 0
                            i32.const 0
                            i32.store offset=8
                            local.get 0
                            i64.const 0
                            i64.store align=4
                            local.get 0
                            i64.const 0
                            i64.store offset=16 align=4
                            local.get 0
                            i32.const 0
                            i32.store offset=12
                            local.get 0
                            i64.const 0
                            i64.store offset=24 align=4
                            local.get 4
                            local.get 4
                            i32.load offset=224
                            local.get 4
                            i32.load offset=216
                            i32.sub
                            i32.store offset=172
                            local.get 4
                            local.get 4
                            i32.load offset=220
                            local.get 4
                            i32.load offset=212
                            i32.sub
                            i32.store offset=168
                            local.get 4
                            local.get 4
                            i64.load offset=168 align=4
                            i64.store offset=8
                            local.get 4
                            i32.const 2464
                            i32.add
                            local.tee 9
                            local.get 4
                            i64.load offset=8 align=4
                            i64.store offset=12 align=4
                            local.get 9
                            i64.const 8589934596
                            i64.store offset=4 align=4
                            local.get 9
                            i32.const 0
                            i32.store
                            local.get 0
                            local.get 9
                            local.get 4
                            i32.load offset=208
                            local.get 4
                            i32.load offset=228
                            i32.const 0
                            i32.const 0
                            call $fn_714
                            drop
                            local.get 9
                            call $fn_211
                            drop
                            local.get 0
                            i32.load
                            local.tee 8
                            if  ;; label = @13
                              local.get 8
                              i32.const 2
                              i32.store8 offset=85
                            end
                            local.get 6
                            local.get 5
                            i32.const 3
                            i32.shl
                            i32.add
                            local.tee 8
                            f32.load
                            local.set 33
                            local.get 8
                            f32.load offset=4
                            local.set 32
                            local.get 4
                            i32.load offset=212
                            local.set 10
                            local.get 4
                            i32.load offset=216
                            local.set 8
                            local.get 4
                            i64.const 69784829952
                            i64.store offset=2496
                            local.get 4
                            v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                            v128.store offset=2480
                            local.get 4
                            v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                            v128.store offset=2464
                            local.get 9
                            local.get 37
                            local.get 33
                            f32.add
                            local.get 34
                            local.get 10
                            f32.convert_i32_s
                            f32.mul
                            f32.add
                            local.get 36
                            local.get 32
                            f32.add
                            local.get 34
                            local.get 8
                            f32.convert_i32_s
                            f32.mul
                            f32.add
                            call $fn_292
                            local.get 9
                            local.get 34
                            local.get 34
                            call $fn_972
                            local.get 4
                            i32.const 0
                            i32.store offset=140
                            local.get 4
                            i64.const 1
                            i64.store offset=160 align=4
                            local.get 4
                            i64.const 0
                            i64.store offset=152 align=4
                            local.get 4
                            i32.const 0
                            i32.store8 offset=148
                            local.get 4
                            i32.const 0
                            i32.store offset=144
                            local.get 24
                            local.get 0
                            local.get 9
                            i32.const 0
                            local.get 4
                            i32.const 144
                            i32.add
                            local.get 3
                            local.get 4
                            i32.const 140
                            i32.add
                            local.get 24
                            i32.load
                            i32.load offset=12
                            call_indirect (type 13)
                            local.get 4
                            i32.load offset=140
                            local.tee 8
                            if  ;; label = @13
                              local.get 8
                              i32.const 0
                              call $via_image_make_copy_with_default_mipmaps_287
                            end
                            local.get 0
                            call $fn_246
                          end
                          local.get 5
                          i32.const 1
                          i32.add
                          local.tee 5
                          local.get 7
                          i32.ne
                          br_if 0 (;@11;)
                        end
                      end
                      block  ;; label = @10
                        local.get 4
                        i32.load offset=236
                        local.tee 0
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 0
                        i32.const -1
                        i32.atomic.rmw.add offset=4
                        i32.const 1
                        i32.ne
                        br_if 0 (;@10;)
                        local.get 0
                        local.get 0
                        i32.load
                        i32.load offset=8
                        call_indirect (type 0)
                      end
                      local.get 4
                      i32.const 824
                      i32.add
                      call $fn_422
                      drop
                    end
                    local.get 25
                    call $fn_871
                    local.get 4
                    i32.const 416
                    i32.add
                    call $fn_422
                    drop
                  end
                  local.get 23
                  i32.const 56
                  i32.add
                  local.tee 23
                  local.get 27
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              local.get 4
              i32.load8_u offset=1528
              i32.const 1
              i32.and
              if  ;; label = @6
                local.get 4
                i32.load offset=1520
                call $free_if_nonzero_208
              end
              local.get 4
              i32.load8_u offset=1668
              i32.const 1
              i32.and
              if  ;; label = @6
                local.get 4
                i32.load offset=1660
                call $free_if_nonzero_208
              end
              local.get 4
              i32.load8_u offset=2192
              i32.const 1
              i32.and
              if  ;; label = @6
                local.get 4
                i32.load offset=2184
                call $free_if_nonzero_208
              end
              local.get 4
              i32.load8_u offset=2460
              i32.const 1
              i32.and
              if  ;; label = @6
                local.get 4
                i32.load offset=2452
                call $free_if_nonzero_208
              end
              local.get 4
              i32.const 2512
              i32.add
              global.set 0
            end
            local.get 11
            i32.load8_u offset=196
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 11
        i32.const 140
        i32.add
        call $fn_567
        local.get 11
        i32.const 916276
        i32.store offset=48
        local.get 11
        i32.const 60
        i32.add
        call $fn_211
        drop
        local.get 11
        i32.const 12
        i32.add
        call $fn_211
        drop
        local.get 16
        i32.const 256
        i32.add
        global.set 0
        return
      end
      local.get 16
      i32.const 183
      i32.store offset=4
      local.get 16
      i32.const 33111
      i32.store offset=8
      local.get 16
      i32.const 44826
      i32.store
      i32.const 125774
      local.get 16
      call $fn_231
      unreachable
    end
    call $fn_237
    unreachable)
  ;; Function 9521
  ;; Initial table slot: 3108
  (func $fn_9521 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 f32 f32 f32 f32 f32 f32)
    global.get 0
    i32.const 224
    i32.sub
    local.tee 7
    global.set 0
    local.get 7
    i32.const 192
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
    block  ;; label = @1
      local.get 1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=80
      call_indirect (type 1)
      local.get 8
      i32.const 0
      local.get 1
      i32.load
      i32.load offset=88
      call_indirect (type 8)
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load
      i32.load offset=64
      call_indirect (type 1)
      local.tee 1
      if  ;; label = @2
        local.get 1
        i32.const 0
        call $fn_468
      end
      local.get 7
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=176 align=8
      local.get 7
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=160 align=8
      local.get 7
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=144 align=8
      local.get 7
      i32.const 112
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
      local.get 8
      i32.load offset=28
      local.set 10
      local.get 7
      local.get 8
      i32.load offset=24
      f32.convert_i32_s
      f32.store offset=184
      local.get 7
      i64.const 0
      i64.store offset=176
      local.get 7
      local.get 10
      f32.convert_i32_s
      f32.store offset=188
      local.get 7
      local.get 2
      local.get 7
      i32.const 176
      i32.add
      local.get 2
      select
      v128.load align=4
      v128.store offset=160 align=8
      local.get 7
      i32.const 4
      i32.add
      local.tee 10
      local.get 7
      i32.const 160
      i32.add
      local.get 3
      call $via_image_filter_make_image_495
      local.get 7
      local.get 10
      i32.const 908636
      local.get 7
      i32.load8_u offset=44
      select
      local.tee 10
      v128.load offset=8 align=4
      v128.store offset=80 align=8
      local.get 7
      local.get 10
      v128.load offset=24 align=4
      v128.store offset=96 align=8
      local.get 7
      local.get 10
      i64.load align=4
      i64.store offset=72
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block (result i32)  ;; label = @7
                  local.get 8
                  local.get 2
                  i32.eqz
                  br_if 0 (;@7;)
                  drop
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 2
                      f32.load
                      local.tee 13
                      local.get 2
                      f32.load offset=8
                      local.tee 12
                      f32.lt
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 2
                      f32.load offset=4
                      local.tee 15
                      local.get 2
                      f32.load offset=12
                      local.tee 16
                      f32.lt
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 12
                      local.get 7
                      f32.load offset=184
                      local.tee 11
                      f32.le
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 13
                      local.get 7
                      f32.load offset=176
                      local.tee 12
                      f32.ge
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 11
                      local.get 12
                      f32.gt
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 7
                      f32.load offset=180
                      local.tee 13
                      local.get 7
                      f32.load offset=188
                      local.tee 14
                      f32.lt
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 13
                      local.get 15
                      f32.le
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 14
                      local.get 16
                      f32.ge
                      br_if 1 (;@8;)
                    end
                    local.get 7
                    i32.const 160
                    i32.add
                    local.tee 2
                    local.get 7
                    i32.const 176
                    i32.add
                    call $fn_329
                    i32.eqz
                    br_if 5 (;@3;)
                    local.get 7
                    i32.const 72
                    i32.add
                    local.get 7
                    i32.const 144
                    i32.add
                    local.tee 3
                    local.get 2
                    call $fn_259
                    drop
                    local.get 7
                    f32.load offset=144
                    local.tee 11
                    local.get 11
                    f32.sub
                    local.get 7
                    f32.load offset=148
                    f32.mul
                    local.get 7
                    f32.load offset=152
                    f32.mul
                    local.get 7
                    f32.load offset=156
                    f32.mul
                    local.tee 11
                    local.get 11
                    f32.ne
                    br_if 5 (;@3;)
                    local.get 7
                    f32.load offset=188
                    local.set 14
                    local.get 7
                    f32.load offset=180
                    local.set 13
                    local.get 7
                    f32.load offset=184
                    local.set 11
                    local.get 7
                    f32.load offset=176
                    local.set 12
                  end
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 11
                        local.get 12
                        f32.gt
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 13
                        local.get 14
                        f32.lt
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 11
                        local.get 7
                        f32.load offset=168
                        local.tee 15
                        f32.le
                        i32.eqz
                        local.get 12
                        local.get 7
                        f32.load offset=160
                        local.tee 11
                        f32.ge
                        i32.eqz
                        local.get 11
                        local.get 15
                        f32.lt
                        i32.eqz
                        local.get 7
                        f32.load offset=164
                        local.tee 11
                        local.get 7
                        f32.load offset=172
                        local.tee 12
                        f32.lt
                        i32.eqz
                        i32.or
                        i32.or
                        local.get 11
                        local.get 13
                        f32.le
                        i32.eqz
                        i32.or
                        i32.or
                        local.get 12
                        local.get 14
                        f32.ge
                        i32.eqz
                        i32.or
                        local.tee 2
                        local.get 6
                        i32.const 1
                        i32.eq
                        i32.and
                        br_if 1 (;@9;)
                        local.get 2
                        br_if 2 (;@8;)
                        local.get 8
                        br 3 (;@7;)
                      end
                      local.get 6
                      i32.const 1
                      i32.ne
                      br_if 1 (;@8;)
                    end
                    local.get 4
                    i32.load
                    br_if 2 (;@6;)
                    local.get 4
                    i32.load8_u offset=4
                    br_if 2 (;@6;)
                    local.get 4
                    f32.load offset=8
                    f32.const 0x0p+0 (;=0;)
                    f32.ne
                    br_if 2 (;@6;)
                    local.get 4
                    f32.load offset=12
                    f32.const 0x0p+0 (;=0;)
                    f32.ne
                    br_if 2 (;@6;)
                    local.get 4
                    i32.load offset=16
                    br_if 2 (;@6;)
                    local.get 4
                    i32.load offset=20
                    br_if 2 (;@6;)
                  end
                  local.get 7
                  local.get 7
                  f32.load offset=172
                  f32.ceil
                  local.tee 11
                  f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                  local.get 11
                  f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                  f32.lt
                  select
                  local.tee 11
                  f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                  local.get 11
                  f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                  f32.gt
                  select
                  i32.trunc_sat_f32_s
                  i32.store offset=16
                  local.get 7
                  local.get 7
                  f32.load offset=168
                  f32.ceil
                  local.tee 11
                  f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                  local.get 11
                  f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                  f32.lt
                  select
                  local.tee 11
                  f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                  local.get 11
                  f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                  f32.gt
                  select
                  i32.trunc_sat_f32_s
                  i32.store offset=12
                  local.get 7
                  local.get 7
                  f32.load offset=164
                  f32.floor
                  local.tee 11
                  f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                  local.get 11
                  f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                  f32.lt
                  select
                  local.tee 11
                  f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                  local.get 11
                  f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                  f32.gt
                  select
                  i32.trunc_sat_f32_s
                  i32.store offset=8
                  local.get 7
                  local.get 7
                  f32.load offset=160
                  f32.floor
                  local.tee 11
                  f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                  local.get 11
                  f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                  f32.lt
                  select
                  local.tee 11
                  f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                  local.get 11
                  f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                  f32.gt
                  select
                  i32.trunc_sat_f32_s
                  i32.store offset=4
                  local.get 8
                  local.get 9
                  local.get 7
                  i32.const 4
                  i32.add
                  call $fn_1202
                  i32.eqz
                  br_if 4 (;@3;)
                  local.get 1
                  if  ;; label = @8
                    local.get 1
                    i32.const 0
                    call $via_image_make_copy_with_default_mipmaps_287
                  end
                  local.get 7
                  i32.load offset=4
                  local.tee 2
                  i32.const 0
                  i32.gt_s
                  local.tee 6
                  i32.eqz
                  local.get 7
                  i32.load offset=8
                  local.tee 1
                  i32.const 0
                  i32.le_s
                  i32.and
                  i32.eqz
                  if  ;; label = @8
                    local.get 7
                    i32.const 72
                    i32.add
                    local.get 2
                    i32.const 0
                    local.get 6
                    select
                    f32.convert_i32_u
                    local.get 1
                    i32.const 0
                    local.get 1
                    i32.const 0
                    i32.gt_s
                    select
                    f32.convert_i32_u
                    call $fn_867
                    drop
                  end
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 7
                      f32.load offset=160
                      f32.const 0x0p+0 (;=0;)
                      f32.ne
                      br_if 0 (;@9;)
                      local.get 7
                      f32.load offset=164
                      f32.const 0x0p+0 (;=0;)
                      f32.ne
                      br_if 0 (;@9;)
                      local.get 7
                      f32.load offset=168
                      local.get 9
                      i32.load offset=24
                      f32.convert_i32_s
                      f32.ne
                      br_if 0 (;@9;)
                      local.get 7
                      f32.load offset=172
                      local.get 9
                      i32.load offset=28
                      f32.convert_i32_s
                      f32.eq
                      br_if 1 (;@8;)
                    end
                    i32.const 0
                    local.set 1
                    local.get 9
                    local.set 2
                    br 4 (;@4;)
                  end
                  i32.const 0
                  local.set 1
                  local.get 9
                end
                local.set 2
                local.get 5
                i32.load offset=8
                if  ;; label = @7
                  local.get 7
                  i32.load offset=108
                  local.tee 6
                  i32.const 128
                  i32.and
                  if  ;; label = @8
                    local.get 7
                    local.get 7
                    i32.const 72
                    i32.add
                    call $fn_252
                    local.tee 6
                    i32.store offset=108
                  end
                  local.get 6
                  i32.const 14
                  i32.and
                  br_if 2 (;@5;)
                end
                local.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 7
                  i32.const 0
                  i32.store offset=68
                  local.get 0
                  local.get 2
                  local.get 7
                  i32.const 72
                  i32.add
                  local.get 3
                  local.get 4
                  local.get 5
                  local.get 7
                  i32.const 68
                  i32.add
                  call $fn_5220
                  local.get 9
                  call $fn_246
                  br 6 (;@1;)
                end
                local.get 1
                i32.const 0
                call $fn_468
                local.get 7
                local.get 1
                i32.store offset=68
                local.get 0
                local.get 2
                local.get 7
                i32.const 72
                i32.add
                local.get 3
                local.get 4
                local.get 5
                local.get 7
                i32.const 68
                i32.add
                call $fn_5220
                local.get 1
                i32.const 0
                call $via_image_make_copy_with_default_mipmaps_287
                local.get 9
                call $fn_246
                br 4 (;@2;)
              end
              local.get 8
              local.set 2
            end
            local.get 1
            i32.eqz
            if  ;; label = @5
              i32.const 0
              local.set 1
              br 1 (;@4;)
            end
            local.get 1
            i32.const 0
            call $fn_468
          end
          local.get 7
          local.get 1
          i32.store offset=60
          local.get 7
          i32.const -64
          i32.sub
          local.get 2
          i32.const 2
          local.get 7
          i32.const 60
          i32.add
          call $fn_1561
          local.get 7
          i32.load offset=60
          local.tee 2
          if  ;; label = @4
            local.get 2
            i32.const 0
            call $via_image_make_copy_with_default_mipmaps_287
          end
          local.get 7
          i32.const 56
          i32.add
          local.get 7
          i32.load offset=64
          local.get 5
          local.get 4
          local.get 7
          i32.const 72
          i32.add
          call $fn_5825
          block  ;; label = @4
            local.get 7
            i32.load offset=56
            i32.eqz
            br_if 0 (;@4;)
            local.get 7
            i32.const 4
            i32.add
            local.get 5
            call $fn_286
            local.tee 2
            local.get 2
            i32.load offset=48
            i32.const -193
            i32.and
            i32.store offset=48
            local.get 7
            local.get 7
            i32.load offset=56
            i32.store
            local.get 7
            i32.const 0
            i32.store offset=56
            local.get 2
            local.get 7
            call $fn_436
            block  ;; label = @5
              local.get 7
              i32.load
              local.tee 4
              i32.eqz
              br_if 0 (;@5;)
              local.get 4
              i32.const -1
              i32.atomic.rmw.add offset=4
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 4
              local.get 4
              i32.load
              i32.load offset=8
              call_indirect (type 0)
            end
            local.get 0
            local.get 3
            local.get 2
            call $fn_5221
            local.get 2
            call $fn_249
            drop
            local.get 7
            i32.load offset=56
            local.tee 0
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
          local.get 7
          i32.load offset=64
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
          i32.load offset=8
          call_indirect (type 0)
        end
        local.get 9
        call $fn_246
        local.get 1
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 1
      i32.const 0
      call $via_image_make_copy_with_default_mipmaps_287
    end
    local.get 8
    call $fn_246
    local.get 7
    i32.const 224
    i32.add
    global.set 0)
  ;; Function 9522
  ;; Initial table slot: 3107
  (func $fn_9522 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 256
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.const 40
          i32.add
          local.get 0
          block (result i32)  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 0
                i32.load offset=20
                i32.const 8191
                i32.le_s
                if  ;; label = @7
                  local.get 0
                  i32.load offset=24
                  i32.const 8192
                  i32.lt_s
                  br_if 1 (;@6;)
                end
                local.get 1
                i32.load8_u offset=4
                i32.const 2
                i32.and
                i32.eqz
                br_if 1 (;@5;)
              end
              i32.const 0
              br 1 (;@4;)
            end
            local.get 1
            i32.load
            i32.const 60
            i32.add
            local.set 0
            local.get 3
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=16 align=8
            local.get 3
            local.get 2
            call $via_picture_recorder_finish_581
            local.tee 4
            i32.store8 offset=32
            i32.const 0
            local.get 4
            i32.eqz
            br_if 0 (;@4;)
            drop
            local.get 3
            local.get 2
            local.get 0
            local.get 3
            i32.const 16
            i32.add
            local.tee 0
            call $via_picture_recorder_finish_580
            v128.load align=4
            v128.store offset=16 align=8
            local.get 0
            i32.const 0
            local.get 3
            i32.load8_u offset=32
            i32.const 1
            i32.and
            select
          end
          call $fn_1348
          local.tee 0
          i32.load8_u offset=196
          br_if 0 (;@3;)
          local.get 0
          i32.const 48
          i32.add
          local.set 8
          local.get 0
          i32.const 140
          i32.add
          local.set 7
          local.get 0
          i32.const 52
          i32.add
          local.set 9
          local.get 0
          i32.const 4
          i32.add
          local.set 10
          local.get 0
          i32.const 96
          i32.add
          local.set 6
          loop  ;; label = @4
            block  ;; label = @5
              local.get 0
              i32.load8_u offset=197
              i32.const 1
              i32.eq
              if  ;; label = @6
                loop  ;; label = @7
                  local.get 0
                  i32.load offset=192
                  local.set 4
                  local.get 0
                  block (result i32)  ;; label = @8
                    local.get 0
                    i32.load offset=188
                    local.tee 5
                    local.get 0
                    i32.load offset=40
                    i32.const 8191
                    i32.sub
                    local.tee 11
                    i32.ge_s
                    if  ;; label = @9
                      local.get 0
                      local.get 4
                      i32.const 8191
                      i32.add
                      local.tee 4
                      i32.store offset=192
                      local.get 0
                      i32.load offset=32
                      br 1 (;@8;)
                    end
                    local.get 5
                    i32.const 8191
                    i32.add
                  end
                  local.tee 5
                  i32.store offset=188
                  local.get 0
                  local.get 4
                  local.get 0
                  i32.load offset=44
                  i32.const 8191
                  i32.sub
                  i32.ge_s
                  local.get 5
                  local.get 11
                  i32.ge_s
                  i32.and
                  i32.store8 offset=196
                  local.get 3
                  i32.const 2147475456
                  local.get 4
                  local.get 4
                  i32.const 2147475456
                  i32.ge_s
                  select
                  i32.const 8191
                  i32.add
                  i32.store offset=28
                  local.get 3
                  i32.const 2147475456
                  local.get 5
                  local.get 5
                  i32.const 2147475456
                  i32.ge_s
                  select
                  i32.const 8191
                  i32.add
                  i32.store offset=24
                  local.get 3
                  local.get 4
                  i32.store offset=20
                  local.get 3
                  local.get 5
                  i32.store offset=16
                  local.get 10
                  local.get 9
                  local.get 3
                  i32.const 16
                  i32.add
                  call $fn_1571
                  i32.eqz
                  br_if 5 (;@2;)
                  local.get 0
                  i32.load8_u offset=136
                  local.get 6
                  local.get 0
                  i32.load
                  local.tee 4
                  v128.load offset=236 align=4
                  v128.store align=4
                  local.get 6
                  local.get 4
                  i64.load offset=268 align=4
                  i64.store offset=32 align=4
                  local.get 6
                  local.get 4
                  v128.load offset=252 align=4
                  v128.store offset=16 align=4
                  i32.eqz
                  if  ;; label = @8
                    local.get 0
                    i32.const 1
                    i32.store8 offset=136
                  end
                  local.get 6
                  i32.const 0
                  local.get 0
                  i32.load offset=188
                  i32.sub
                  f32.convert_i32_s
                  i32.const 0
                  local.get 0
                  i32.load offset=192
                  i32.sub
                  f32.convert_i32_s
                  call $fn_397
                  local.get 0
                  i32.load8_u offset=136
                  i32.eqz
                  br_if 6 (;@1;)
                  local.get 0
                  local.get 6
                  i32.store offset=84
                  local.get 0
                  i32.load
                  i32.load offset=328
                  local.tee 4
                  local.get 4
                  i32.load offset=16
                  i32.add
                  i32.const 0
                  local.get 0
                  i32.load offset=188
                  i32.sub
                  i32.const 0
                  local.get 0
                  i32.load offset=192
                  i32.sub
                  local.get 7
                  call $fn_1565
                  local.get 3
                  local.get 0
                  i64.load offset=72 align=4
                  local.tee 12
                  i64.store32 offset=248
                  local.get 3
                  i64.const 0
                  i64.store offset=240 align=4
                  local.get 3
                  local.get 12
                  i64.const 32
                  i64.shr_u
                  i64.store32 offset=252
                  local.get 7
                  local.get 3
                  i32.const 240
                  i32.add
                  call $fn_1566
                  local.get 0
                  i32.load8_u offset=181
                  i32.const 1
                  i32.and
                  local.tee 4
                  local.get 0
                  i32.load8_u offset=196
                  i32.eqz
                  i32.and
                  br_if 0 (;@7;)
                end
                local.get 4
                i32.eqz
                br_if 1 (;@5;)
                br 3 (;@3;)
              end
              local.get 0
              i32.const 1
              i32.store8 offset=196
            end
            local.get 8
            local.get 1
            local.get 2
            i32.const 0
            i32.const 0
            call $fn_832
            local.get 0
            i32.load8_u offset=196
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 0
        i32.const 140
        i32.add
        call $fn_567
        local.get 0
        i32.const 916276
        i32.store offset=48
        local.get 0
        i32.const 60
        i32.add
        call $fn_211
        drop
        local.get 0
        i32.const 12
        i32.add
        call $fn_211
        drop
        local.get 3
        i32.const 256
        i32.add
        global.set 0
        return
      end
      local.get 3
      i32.const 183
      i32.store offset=4
      local.get 3
      i32.const 33111
      i32.store offset=8
      local.get 3
      i32.const 44826
      i32.store
      i32.const 125774
      local.get 3
      call $fn_231
      unreachable
    end
    call $fn_237
    unreachable)
  ;; Function 9523
  ;; Initial table slot: 3106
  (func $fn_9523 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 256
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=16 align=8
    local.get 4
    local.get 2
    call $via_picture_recorder_finish_581
    local.tee 3
    i32.store8 offset=32
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 4
          i32.const 40
          i32.add
          local.get 0
          local.get 3
          if (result i32)  ;; label = @4
            local.get 4
            local.get 2
            local.get 1
            local.get 4
            i32.const 16
            i32.add
            local.tee 0
            call $via_picture_recorder_finish_580
            v128.load align=4
            v128.store offset=16 align=8
            local.get 0
            i32.const 0
            local.get 4
            i32.load8_u offset=32
            i32.const 1
            i32.and
            select
          else
            i32.const 0
          end
          call $fn_1348
          local.tee 3
          i32.load8_u offset=196
          br_if 0 (;@3;)
          local.get 3
          i32.const 48
          i32.add
          local.set 8
          local.get 3
          i32.const 140
          i32.add
          local.set 7
          local.get 3
          i32.const 52
          i32.add
          local.set 9
          local.get 3
          i32.const 4
          i32.add
          local.set 10
          local.get 3
          i32.const 96
          i32.add
          local.set 6
          loop  ;; label = @4
            block  ;; label = @5
              local.get 3
              i32.load8_u offset=197
              i32.const 1
              i32.eq
              if  ;; label = @6
                loop  ;; label = @7
                  local.get 3
                  i32.load offset=192
                  local.set 0
                  local.get 3
                  block (result i32)  ;; label = @8
                    local.get 3
                    i32.load offset=188
                    local.tee 5
                    local.get 3
                    i32.load offset=40
                    i32.const 8191
                    i32.sub
                    local.tee 11
                    i32.ge_s
                    if  ;; label = @9
                      local.get 3
                      local.get 0
                      i32.const 8191
                      i32.add
                      local.tee 0
                      i32.store offset=192
                      local.get 3
                      i32.load offset=32
                      br 1 (;@8;)
                    end
                    local.get 5
                    i32.const 8191
                    i32.add
                  end
                  local.tee 5
                  i32.store offset=188
                  local.get 3
                  local.get 0
                  local.get 3
                  i32.load offset=44
                  i32.const 8191
                  i32.sub
                  i32.ge_s
                  local.get 5
                  local.get 11
                  i32.ge_s
                  i32.and
                  i32.store8 offset=196
                  local.get 4
                  i32.const 2147475456
                  local.get 0
                  local.get 0
                  i32.const 2147475456
                  i32.ge_s
                  select
                  i32.const 8191
                  i32.add
                  i32.store offset=28
                  local.get 4
                  i32.const 2147475456
                  local.get 5
                  local.get 5
                  i32.const 2147475456
                  i32.ge_s
                  select
                  i32.const 8191
                  i32.add
                  i32.store offset=24
                  local.get 4
                  local.get 0
                  i32.store offset=20
                  local.get 4
                  local.get 5
                  i32.store offset=16
                  local.get 10
                  local.get 9
                  local.get 4
                  i32.const 16
                  i32.add
                  call $fn_1571
                  i32.eqz
                  br_if 5 (;@2;)
                  local.get 3
                  i32.load8_u offset=136
                  local.get 6
                  local.get 3
                  i32.load
                  local.tee 0
                  v128.load offset=236 align=4
                  v128.store align=4
                  local.get 6
                  local.get 0
                  i64.load offset=268 align=4
                  i64.store offset=32 align=4
                  local.get 6
                  local.get 0
                  v128.load offset=252 align=4
                  v128.store offset=16 align=4
                  i32.eqz
                  if  ;; label = @8
                    local.get 3
                    i32.const 1
                    i32.store8 offset=136
                  end
                  local.get 6
                  i32.const 0
                  local.get 3
                  i32.load offset=188
                  i32.sub
                  f32.convert_i32_s
                  i32.const 0
                  local.get 3
                  i32.load offset=192
                  i32.sub
                  f32.convert_i32_s
                  call $fn_397
                  local.get 3
                  i32.load8_u offset=136
                  i32.eqz
                  br_if 6 (;@1;)
                  local.get 3
                  local.get 6
                  i32.store offset=84
                  local.get 3
                  i32.load
                  i32.load offset=328
                  local.tee 0
                  local.get 0
                  i32.load offset=16
                  i32.add
                  i32.const 0
                  local.get 3
                  i32.load offset=188
                  i32.sub
                  i32.const 0
                  local.get 3
                  i32.load offset=192
                  i32.sub
                  local.get 7
                  call $fn_1565
                  local.get 4
                  local.get 3
                  i64.load offset=72 align=4
                  local.tee 12
                  i64.store32 offset=248
                  local.get 4
                  i64.const 0
                  i64.store offset=240 align=4
                  local.get 4
                  local.get 12
                  i64.const 32
                  i64.shr_u
                  i64.store32 offset=252
                  local.get 7
                  local.get 4
                  i32.const 240
                  i32.add
                  call $fn_1566
                  local.get 3
                  i32.load8_u offset=181
                  i32.const 1
                  i32.and
                  local.tee 0
                  local.get 3
                  i32.load8_u offset=196
                  i32.eqz
                  i32.and
                  br_if 0 (;@7;)
                end
                local.get 0
                i32.eqz
                br_if 1 (;@5;)
                br 3 (;@3;)
              end
              local.get 3
              i32.const 1
              i32.store8 offset=196
            end
            local.get 8
            local.get 1
            local.get 2
            call $fn_3540
            local.get 3
            i32.load8_u offset=196
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 3
        i32.const 140
        i32.add
        call $fn_567
        local.get 3
        i32.const 916276
        i32.store offset=48
        local.get 3
        i32.const 60
        i32.add
        call $fn_211
        drop
        local.get 3
        i32.const 12
        i32.add
        call $fn_211
        drop
        local.get 4
        i32.const 256
        i32.add
        global.set 0
        return
      end
      local.get 4
      i32.const 183
      i32.store offset=4
      local.get 4
      i32.const 33111
      i32.store offset=8
      local.get 4
      i32.const 44826
      i32.store
      i32.const 125774
      local.get 4
      call $fn_231
      unreachable
    end
    call $fn_237
    unreachable)
  ;; Function 9524
  ;; Initial table slot: 3105
  (func $fn_9524 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 256
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=16 align=8
    local.get 4
    local.get 2
    call $via_picture_recorder_finish_581
    local.tee 3
    i32.store8 offset=32
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 4
          i32.const 40
          i32.add
          local.get 0
          local.get 3
          if (result i32)  ;; label = @4
            local.get 4
            local.get 2
            local.get 1
            local.get 4
            i32.const 16
            i32.add
            local.tee 0
            call $via_picture_recorder_finish_580
            v128.load align=4
            v128.store offset=16 align=8
            local.get 0
            i32.const 0
            local.get 4
            i32.load8_u offset=32
            i32.const 1
            i32.and
            select
          else
            i32.const 0
          end
          call $fn_1348
          local.tee 3
          i32.load8_u offset=196
          br_if 0 (;@3;)
          local.get 3
          i32.const 48
          i32.add
          local.set 7
          local.get 3
          i32.const 140
          i32.add
          local.set 8
          local.get 3
          i32.const 52
          i32.add
          local.set 9
          local.get 3
          i32.const 4
          i32.add
          local.set 10
          local.get 3
          i32.const 96
          i32.add
          local.set 6
          loop  ;; label = @4
            block  ;; label = @5
              local.get 3
              i32.load8_u offset=197
              i32.const 1
              i32.eq
              if  ;; label = @6
                loop  ;; label = @7
                  local.get 3
                  i32.load offset=192
                  local.set 0
                  local.get 3
                  block (result i32)  ;; label = @8
                    local.get 3
                    i32.load offset=188
                    local.tee 5
                    local.get 3
                    i32.load offset=40
                    i32.const 8191
                    i32.sub
                    local.tee 11
                    i32.ge_s
                    if  ;; label = @9
                      local.get 3
                      local.get 0
                      i32.const 8191
                      i32.add
                      local.tee 0
                      i32.store offset=192
                      local.get 3
                      i32.load offset=32
                      br 1 (;@8;)
                    end
                    local.get 5
                    i32.const 8191
                    i32.add
                  end
                  local.tee 5
                  i32.store offset=188
                  local.get 3
                  local.get 0
                  local.get 3
                  i32.load offset=44
                  i32.const 8191
                  i32.sub
                  i32.ge_s
                  local.get 5
                  local.get 11
                  i32.ge_s
                  i32.and
                  i32.store8 offset=196
                  local.get 4
                  i32.const 2147475456
                  local.get 0
                  local.get 0
                  i32.const 2147475456
                  i32.ge_s
                  select
                  i32.const 8191
                  i32.add
                  i32.store offset=28
                  local.get 4
                  i32.const 2147475456
                  local.get 5
                  local.get 5
                  i32.const 2147475456
                  i32.ge_s
                  select
                  i32.const 8191
                  i32.add
                  i32.store offset=24
                  local.get 4
                  local.get 0
                  i32.store offset=20
                  local.get 4
                  local.get 5
                  i32.store offset=16
                  local.get 10
                  local.get 9
                  local.get 4
                  i32.const 16
                  i32.add
                  call $fn_1571
                  i32.eqz
                  br_if 5 (;@2;)
                  local.get 3
                  i32.load8_u offset=136
                  local.get 6
                  local.get 3
                  i32.load
                  local.tee 0
                  v128.load offset=236 align=4
                  v128.store align=4
                  local.get 6
                  local.get 0
                  i64.load offset=268 align=4
                  i64.store offset=32 align=4
                  local.get 6
                  local.get 0
                  v128.load offset=252 align=4
                  v128.store offset=16 align=4
                  i32.eqz
                  if  ;; label = @8
                    local.get 3
                    i32.const 1
                    i32.store8 offset=136
                  end
                  local.get 6
                  i32.const 0
                  local.get 3
                  i32.load offset=188
                  i32.sub
                  f32.convert_i32_s
                  i32.const 0
                  local.get 3
                  i32.load offset=192
                  i32.sub
                  f32.convert_i32_s
                  call $fn_397
                  local.get 3
                  i32.load8_u offset=136
                  i32.eqz
                  br_if 6 (;@1;)
                  local.get 3
                  local.get 6
                  i32.store offset=84
                  local.get 3
                  i32.load
                  i32.load offset=328
                  local.tee 0
                  local.get 0
                  i32.load offset=16
                  i32.add
                  i32.const 0
                  local.get 3
                  i32.load offset=188
                  i32.sub
                  i32.const 0
                  local.get 3
                  i32.load offset=192
                  i32.sub
                  local.get 8
                  call $fn_1565
                  local.get 4
                  local.get 3
                  i64.load offset=72 align=4
                  local.tee 12
                  i64.store32 offset=248
                  local.get 4
                  i64.const 0
                  i64.store offset=240 align=4
                  local.get 4
                  local.get 12
                  i64.const 32
                  i64.shr_u
                  i64.store32 offset=252
                  local.get 8
                  local.get 4
                  i32.const 240
                  i32.add
                  call $fn_1566
                  local.get 3
                  i32.load8_u offset=181
                  i32.const 1
                  i32.and
                  local.tee 0
                  local.get 3
                  i32.load8_u offset=196
                  i32.eqz
                  i32.and
                  br_if 0 (;@7;)
                end
                local.get 0
                i32.eqz
                br_if 1 (;@5;)
                br 3 (;@3;)
              end
              local.get 3
              i32.const 1
              i32.store8 offset=196
            end
            global.get 0
            i32.const 16
            i32.sub
            local.tee 0
            global.set 0
            local.get 7
            i32.load offset=40
            i32.load8_u offset=41
            i32.eqz
            if  ;; label = @5
              local.get 0
              i32.const 8
              i32.add
              local.tee 5
              local.get 1
              call $fn_5685
              local.get 7
              local.get 5
              local.get 2
              i32.const 0
              i32.const 0
              call $fn_832
              local.get 5
              call $fn_217
              drop
            end
            local.get 0
            i32.const 16
            i32.add
            global.set 0
            local.get 3
            i32.load8_u offset=196
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 3
        i32.const 140
        i32.add
        call $fn_567
        local.get 3
        i32.const 916276
        i32.store offset=48
        local.get 3
        i32.const 60
        i32.add
        call $fn_211
        drop
        local.get 3
        i32.const 12
        i32.add
        call $fn_211
        drop
        local.get 4
        i32.const 256
        i32.add
        global.set 0
        return
      end
      local.get 4
      i32.const 183
      i32.store offset=4
      local.get 4
      i32.const 33111
      i32.store offset=8
      local.get 4
      i32.const 44826
      i32.store
      i32.const 125774
      local.get 4
      call $fn_231
      unreachable
    end
    call $fn_237
    unreachable)
  ;; Function 9525
  ;; Initial table slot: 3103
  (func $fn_9525 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i64 i64)
    global.get 0
    i32.const 272
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 4
          i32.const 40
          i32.add
          local.get 0
          i32.const 0
          call $fn_1348
          local.tee 0
          i32.load8_u offset=196
          br_if 0 (;@3;)
          local.get 0
          i32.const 48
          i32.add
          local.set 8
          local.get 0
          i32.const 140
          i32.add
          local.set 7
          local.get 0
          i32.const 52
          i32.add
          local.set 9
          local.get 0
          i32.const 4
          i32.add
          local.set 10
          local.get 2
          i64.load align=4
          local.set 12
          local.get 0
          i32.const 96
          i32.add
          local.set 6
          loop  ;; label = @4
            block  ;; label = @5
              local.get 0
              i32.load8_u offset=197
              i32.const 1
              i32.eq
              if  ;; label = @6
                loop  ;; label = @7
                  local.get 0
                  i32.load offset=192
                  local.set 2
                  local.get 0
                  block (result i32)  ;; label = @8
                    local.get 0
                    i32.load offset=188
                    local.tee 5
                    local.get 0
                    i32.load offset=40
                    i32.const 8191
                    i32.sub
                    local.tee 11
                    i32.ge_s
                    if  ;; label = @9
                      local.get 0
                      local.get 2
                      i32.const 8191
                      i32.add
                      local.tee 2
                      i32.store offset=192
                      local.get 0
                      i32.load offset=32
                      br 1 (;@8;)
                    end
                    local.get 5
                    i32.const 8191
                    i32.add
                  end
                  local.tee 5
                  i32.store offset=188
                  local.get 0
                  local.get 2
                  local.get 0
                  i32.load offset=44
                  i32.const 8191
                  i32.sub
                  i32.ge_s
                  local.get 5
                  local.get 11
                  i32.ge_s
                  i32.and
                  i32.store8 offset=196
                  local.get 4
                  i32.const 2147475456
                  local.get 2
                  local.get 2
                  i32.const 2147475456
                  i32.ge_s
                  select
                  i32.const 8191
                  i32.add
                  i32.store offset=268
                  local.get 4
                  i32.const 2147475456
                  local.get 5
                  local.get 5
                  i32.const 2147475456
                  i32.ge_s
                  select
                  i32.const 8191
                  i32.add
                  i32.store offset=264
                  local.get 4
                  local.get 2
                  i32.store offset=260
                  local.get 4
                  local.get 5
                  i32.store offset=256
                  local.get 10
                  local.get 9
                  local.get 4
                  i32.const 256
                  i32.add
                  call $fn_1571
                  i32.eqz
                  br_if 5 (;@2;)
                  local.get 0
                  i32.load8_u offset=136
                  local.get 6
                  local.get 0
                  i32.load
                  local.tee 2
                  v128.load offset=236 align=4
                  v128.store align=4
                  local.get 6
                  local.get 2
                  i64.load offset=268 align=4
                  i64.store offset=32 align=4
                  local.get 6
                  local.get 2
                  v128.load offset=252 align=4
                  v128.store offset=16 align=4
                  i32.eqz
                  if  ;; label = @8
                    local.get 0
                    i32.const 1
                    i32.store8 offset=136
                  end
                  local.get 6
                  i32.const 0
                  local.get 0
                  i32.load offset=188
                  i32.sub
                  f32.convert_i32_s
                  i32.const 0
                  local.get 0
                  i32.load offset=192
                  i32.sub
                  f32.convert_i32_s
                  call $fn_397
                  local.get 0
                  i32.load8_u offset=136
                  i32.eqz
                  br_if 6 (;@1;)
                  local.get 0
                  local.get 6
                  i32.store offset=84
                  local.get 0
                  i32.load
                  i32.load offset=328
                  local.tee 2
                  local.get 2
                  i32.load offset=16
                  i32.add
                  i32.const 0
                  local.get 0
                  i32.load offset=188
                  i32.sub
                  i32.const 0
                  local.get 0
                  i32.load offset=192
                  i32.sub
                  local.get 7
                  call $fn_1565
                  local.get 4
                  local.get 0
                  i64.load offset=72 align=4
                  local.tee 13
                  i64.store32 offset=248
                  local.get 4
                  i64.const 0
                  i64.store offset=240 align=4
                  local.get 4
                  local.get 13
                  i64.const 32
                  i64.shr_u
                  i64.store32 offset=252
                  local.get 7
                  local.get 4
                  i32.const 240
                  i32.add
                  call $fn_1566
                  local.get 0
                  i32.load8_u offset=181
                  i32.const 1
                  i32.and
                  local.tee 2
                  local.get 0
                  i32.load8_u offset=196
                  i32.eqz
                  i32.and
                  br_if 0 (;@7;)
                end
                local.get 2
                i32.eqz
                br_if 1 (;@5;)
                br 3 (;@3;)
              end
              local.get 0
              i32.const 1
              i32.store8 offset=196
            end
            local.get 4
            local.get 12
            i64.store offset=8
            local.get 4
            local.get 12
            i64.store offset=32
            local.get 8
            local.get 1
            local.get 4
            i32.const 8
            i32.add
            local.get 3
            i32.const 0
            call $fn_5753
            local.get 0
            i32.load8_u offset=196
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 0
        i32.const 140
        i32.add
        call $fn_567
        local.get 0
        i32.const 916276
        i32.store offset=48
        local.get 0
        i32.const 60
        i32.add
        call $fn_211
        drop
        local.get 0
        i32.const 12
        i32.add
        call $fn_211
        drop
        local.get 4
        i32.const 272
        i32.add
        global.set 0
        return
      end
      local.get 4
      i32.const 183
      i32.store offset=20
      local.get 4
      i32.const 33111
      i32.store offset=24
      local.get 4
      i32.const 44826
      i32.store offset=16
      i32.const 125774
      local.get 4
      i32.const 16
      i32.add
      call $fn_231
      unreachable
    end
    call $fn_237
    unreachable)
  ;; Function 9526
  ;; Public source: SkBitmapDevice::drawPaint(SkPaint const&) | src/core/SkBitmapDevice.cpp | match: exact
  ;; Initial table slot: 3102
  (func $fn_9526 (type 2) (param i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    call $fn_728
    local.tee 2
    i32.const 939024
    i32.store
    local.get 0
    local.get 2
    i32.const 4
    i32.add
    local.tee 4
    call $fn_1509
    i32.eqz
    if  ;; label = @1
      local.get 4
      local.get 0
      i32.const 8
      i32.add
      i32.const 0
      i32.const 0
      call $fn_628
    end
    local.get 2
    local.get 0
    i32.const 236
    i32.add
    i32.store offset=36
    local.get 2
    local.get 0
    i32.load offset=328
    local.tee 0
    local.get 0
    i32.load offset=16
    i32.add
    i32.store offset=40
    local.get 2
    local.get 1
    call $fn_5748
    local.get 2
    i32.const 916276
    i32.store
    local.get 2
    i32.const 12
    i32.add
    call $fn_211
    drop
    local.get 3
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 9527
  ;; Initial table slot: 3116
  (func $fn_9527 (type 8) (param i32 i32 i32 i32) (result i32)
    local.get 0
    i32.const 288
    i32.add
    local.get 1
    local.get 2
    local.get 3
    call $fn_2466)
  ;; Function 9528
  ;; Public source: SkBitmapDevice::onWritePixels(SkPixmap const&, int, int) | src/core/SkBitmapDevice.cpp | match: exact
  ;; Initial table slot: 3117
  (func $fn_9528 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=292
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 288
      i32.add
      local.tee 0
      local.get 1
      local.get 2
      local.get 3
      call $fn_3282
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      call $fn_5106
      i32.const 1
      local.set 4
    end
    local.get 4)
  ;; Function 9529
  ;; Initial table slot: 3119
  (func $fn_9529 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    i32.const 12
    i32.add
    local.set 2
    local.get 0
    i32.const 300
    i32.add
    local.tee 5
    i32.load
    local.tee 3
    if  ;; label = @1
      local.get 3
      i32.const 1
      i32.atomic.rmw.add
      drop
    end
    local.get 2
    local.get 3
    i32.store
    local.get 2
    local.get 5
    i64.load offset=4 align=4
    i64.store offset=4 align=4
    local.get 2
    local.tee 3
    local.get 0
    i64.load offset=312
    i64.store offset=12 align=4
    local.get 0
    i32.load offset=292
    local.tee 6
    i32.const 0
    i32.ne
    local.get 2
    i32.load offset=4
    i32.const 0
    i32.ne
    i32.and
    local.tee 2
    if  ;; label = @1
      local.get 1
      local.get 5
      local.get 6
      local.get 0
      i32.load offset=296
      call $fn_628
    end
    local.get 3
    call $fn_211
    drop
    local.get 4
    i32.const 32
    i32.add
    global.set 0
    local.get 2)
  ;; Function 9530
  ;; Initial table slot: 3118
  (func $fn_9530 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    i32.const 12
    i32.add
    local.set 2
    local.get 0
    i32.const 300
    i32.add
    local.tee 5
    i32.load
    local.tee 3
    if  ;; label = @1
      local.get 3
      i32.const 1
      i32.atomic.rmw.add
      drop
    end
    local.get 2
    local.get 3
    i32.store
    local.get 2
    local.get 5
    i64.load offset=4 align=4
    i64.store offset=4 align=4
    local.get 2
    local.tee 3
    local.get 0
    i64.load offset=312
    i64.store offset=12 align=4
    block  ;; label = @1
      local.get 0
      i32.load offset=292
      local.tee 6
      i32.const 0
      i32.ne
      local.get 2
      i32.load offset=4
      i32.const 0
      i32.ne
      i32.and
      local.tee 7
      i32.eqz
      if  ;; label = @2
        local.get 2
        call $fn_211
        drop
        br 1 (;@1;)
      end
      local.get 1
      local.get 5
      local.get 6
      local.get 0
      i32.load offset=296
      call $fn_628
      local.get 3
      call $fn_211
      drop
      local.get 0
      i32.const 288
      i32.add
      call $fn_5106
    end
    local.get 4
    i32.const 32
    i32.add
    global.set 0
    local.get 7)
  ;; Function 9531
  ;; Initial table slot: 3101
  (func $fn_9531 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 f32 i64)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 5
    global.set 0
    local.get 1
    i32.load offset=28
    local.set 6
    local.get 2
    i32.load offset=20
    local.set 7
    local.get 1
    f32.load offset=36
    local.set 8
    local.get 5
    i32.const 52
    i32.add
    local.tee 4
    local.get 1
    f32.load offset=40
    f32.store offset=12
    local.get 4
    local.get 8
    f32.store offset=8
    local.get 4
    local.get 7
    i32.store offset=4
    local.get 4
    local.get 6
    i32.store
    local.get 4
    local.set 6
    local.get 5
    i32.const 32
    i32.add
    local.set 1
    local.get 2
    i32.load
    local.tee 4
    if  ;; label = @1
      local.get 4
      i32.const 1
      i32.atomic.rmw.add
      drop
    end
    local.get 1
    local.get 4
    i32.store
    local.get 1
    local.get 2
    i64.load offset=4 align=4
    i64.store offset=4 align=4
    local.get 1
    local.get 2
    i64.load offset=12 align=4
    local.tee 9
    i64.store offset=12 align=4
    block  ;; label = @1
      local.get 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.load offset=16
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      i32.const 68
      i32.add
      local.tee 3
      local.get 1
      i32.const 4
      call $fn_824
      local.get 3
      i32.load
      local.set 7
      local.get 3
      i32.const 0
      i32.store
      local.get 5
      i32.const 12
      i32.add
      local.tee 4
      local.get 7
      i32.store
      local.get 4
      local.get 3
      i64.load offset=4 align=4
      i64.store offset=4 align=4
      local.get 4
      local.get 9
      i64.store offset=12 align=4
      local.get 3
      call $fn_211
      drop
      local.get 1
      local.get 4
      call $fn_390
      local.get 1
      local.get 4
      i64.load offset=12 align=4
      i64.store offset=12 align=4
      local.get 4
      call $fn_211
      drop
    end
    local.get 5
    i32.const 12
    i32.add
    local.get 1
    local.get 6
    local.get 2
    i32.load offset=24
    call $fn_2499
    local.get 0
    local.get 5
    i32.load offset=12
    i32.store
    local.get 1
    call $fn_211
    drop
    local.get 5
    i32.const 80
    i32.add
    global.set 0)
  ;; Function 9532
  ;; Initial table slot: 3098
  (func $fn_9532 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=284)
  ;; Function 9533
  ;; Initial table slot: 3081
  (func $fn_9533 (type 4) (param i32 i32 i32)
    (local i32 i32 i32)
    local.get 1
    i32.load offset=56
    i32.eqz
    if  ;; label = @1
      local.get 0
      i32.const 0
      i32.store
      return
    end
    i32.const 88
    call $allocate_or_abort_207
    local.set 3
    local.get 1
    i32.const 56
    i32.add
    local.tee 5
    call $fn_1111
    local.set 4
    local.get 3
    i32.const 938648
    i32.store
    local.get 3
    i32.const 1
    i32.store offset=4
    local.get 3
    local.get 2
    v128.load align=4
    v128.store offset=8 align=4
    local.get 3
    local.get 4
    if (result i32)  ;; label = @1
      local.get 4
    else
      call $fn_1205
    end
    i32.store offset=24
    local.get 3
    i32.const 28
    i32.add
    local.set 2
    local.get 1
    i32.load offset=68
    local.tee 4
    if  ;; label = @1
      local.get 4
      i32.const 1
      i32.atomic.rmw.add
      drop
    end
    local.get 2
    local.get 4
    i32.store
    local.get 2
    local.get 1
    i64.load offset=72 align=4
    i64.store offset=4 align=4
    local.get 3
    local.get 1
    v128.load offset=40 align=4
    v128.store offset=40 align=4
    local.get 3
    i32.const 938700
    i32.store
    local.get 3
    i32.const 56
    i32.add
    local.get 5
    call $fn_320
    drop
    local.get 0
    local.get 3
    i32.store)
  ;; Function 9534
  ;; Initial table slot: 3080
  (func $fn_9534 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 6
    global.set 0
    block  ;; label = @1
      local.get 5
      if  ;; label = @2
        local.get 6
        i32.const 0
        i32.store offset=8
        local.get 6
        i64.const 0
        i64.store align=4
        local.get 6
        i64.const 0
        i64.store offset=16 align=4
        local.get 6
        i32.const 0
        i32.store offset=12
        local.get 6
        i64.const 0
        i64.store offset=24 align=4
        local.get 1
        i32.const 56
        i32.add
        local.get 6
        local.tee 5
        local.get 1
        i32.const 8
        i32.add
        call $fn_1202
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.const 0
          i32.store
          local.get 6
          call $fn_246
          br 2 (;@1;)
        end
        local.get 0
        local.get 5
        local.get 2
        local.get 2
        local.get 3
        local.get 4
        call $fn_5104
        local.get 5
        call $fn_246
        br 1 (;@1;)
      end
      local.get 1
      i32.load offset=8
      local.set 5
      local.get 1
      i32.load offset=12
      local.set 7
      local.get 6
      i64.const 69784829952
      i64.store offset=32
      local.get 6
      v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
      v128.store offset=16
      local.get 6
      v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
      v128.store
      local.get 6
      i32.const 0
      local.get 5
      i32.sub
      f32.convert_i32_s
      i32.const 0
      local.get 7
      i32.sub
      f32.convert_i32_s
      call $fn_292
      local.get 6
      local.get 4
      call $fn_545
      drop
      local.get 0
      local.get 1
      i32.const 56
      i32.add
      local.get 2
      local.get 2
      local.get 3
      local.get 6
      call $fn_5104
    end
    local.get 6
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 9535
  ;; Initial table slot: 3079
  (func $fn_9535 (type 2) (param i32 i32)
    local.get 0
    local.get 1
    i32.const 56
    i32.add
    call $fn_873)
  ;; Function 9536
  ;; Initial table slot: 3078
  (func $fn_9536 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 68
    i32.add
    local.get 0
    i32.load offset=64
    call $fn_857)
  ;; Function 9537
  ;; Initial table slot: 3077
  (func $fn_9537 (type 2) (param i32 i32)
    local.get 0
    local.get 1
    i64.load offset=80 align=4
    i64.store align=4)
  ;; Function 9538
  ;; Initial table slot: 3076
  (func $fn_9538 (type 0) (param i32)
    local.get 0
    i32.const 56
    i32.add
    call $fn_246
    local.get 0
    i32.const 938648
    i32.store
    local.get 0
    i32.const 28
    i32.add
    call $fn_211
    drop
    local.get 0
    call $free)
  ;; Function 9539
  ;; Initial table slot: 3075
  (func $fn_9539 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 56
    i32.add
    call $fn_246
    local.get 0
    i32.const 938648
    i32.store
    local.get 0
    i32.const 28
    i32.add
    call $fn_211
    drop
    local.get 0)
  ;; Function 9540
  ;; Public source: SkSpecialImage::~SkSpecialImage() | src/core/SkSpecialImage.cpp | match: exact
  ;; Initial table slot: 3069
  (func $fn_9540 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 938648
    i32.store
    local.get 0
    i32.const 28
    i32.add
    call $fn_211
    drop
    local.get 0)
  ;; Function 9541
  ;; Initial table slot: 3071
  (func $fn_9541 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 96
    i32.sub
    local.tee 6
    global.set 0
    block  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=28
      call_indirect (type 1)
      if  ;; label = @2
        local.get 6
        i32.const 32
        i32.add
        local.get 1
        local.get 1
        i32.load
        i32.load offset=12
        call_indirect (type 2)
        local.get 1
        i32.load offset=12
        local.set 7
        block  ;; label = @3
          local.get 1
          i32.load offset=8
          local.tee 8
          br_if 0 (;@3;)
          local.get 7
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=16
          local.get 6
          i32.load offset=32
          i32.ne
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=20
          local.get 6
          i32.load offset=36
          i32.ne
          br_if 0 (;@3;)
          local.get 6
          local.get 3
          i64.load offset=16 align=4
          i64.store offset=88
          local.get 6
          local.get 3
          v128.load align=4
          v128.store offset=72 align=8
          i32.const 0
          local.set 7
          i32.const 0
          local.set 8
          br 2 (;@1;)
        end
        block  ;; label = @3
          block  ;; label = @4
            local.get 3
            i32.load
            br_if 0 (;@4;)
            local.get 3
            i32.load8_u offset=4
            i32.const 1
            i32.and
            br_if 0 (;@4;)
            local.get 3
            i32.load offset=20
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 6
          i64.const 1
          i64.store offset=88
          local.get 6
          i64.const 0
          i64.store offset=80
          local.get 6
          i32.const 0
          i32.store8 offset=76
          local.get 6
          i32.const 0
          i32.store offset=72
          br 2 (;@1;)
        end
        local.get 6
        local.get 3
        i64.load offset=16 align=4
        i64.store offset=88
        local.get 6
        local.get 3
        v128.load align=4
        v128.store offset=72 align=8
        br 1 (;@1;)
      end
      local.get 6
      local.get 3
      i64.load offset=16 align=4
      i64.store offset=88
      local.get 6
      local.get 3
      v128.load align=4
      v128.store offset=72 align=8
      local.get 1
      i32.load offset=12
      local.set 7
      local.get 1
      i32.load offset=8
      local.set 8
    end
    local.get 6
    i64.const 69784829952
    i64.store offset=64
    local.get 6
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store offset=48
    local.get 6
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store offset=32
    local.get 6
    i32.const 32
    i32.add
    local.tee 3
    i32.const 0
    local.get 8
    i32.sub
    f32.convert_i32_s
    i32.const 0
    local.get 7
    i32.sub
    f32.convert_i32_s
    call $fn_292
    local.get 3
    local.get 4
    call $fn_545
    drop
    block  ;; label = @1
      local.get 5
      if  ;; label = @2
        local.get 6
        local.get 1
        v128.load offset=8 align=4
        f32x4.convert_i32x4_s
        v128.store offset=16
        local.get 6
        i32.const 12
        i32.add
        local.tee 4
        local.get 1
        local.get 1
        i32.load
        i32.load offset=20
        call_indirect (type 2)
        local.get 0
        local.get 4
        local.get 6
        i32.const 16
        i32.add
        local.get 2
        local.get 2
        local.get 6
        i32.const 72
        i32.add
        local.get 3
        call $fn_2660
        local.get 6
        i32.load offset=12
        local.tee 0
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.ne
        br_if 1 (;@1;)
        local.get 0
        local.get 0
        i32.load
        i32.load offset=8
        call_indirect (type 0)
        br 1 (;@1;)
      end
      local.get 6
      i32.const 16
      i32.add
      local.get 1
      local.get 1
      i32.load
      i32.load offset=20
      call_indirect (type 2)
      local.get 0
      local.get 6
      i32.load offset=16
      local.get 2
      local.get 2
      local.get 6
      i32.const 72
      i32.add
      local.get 6
      i32.const 32
      i32.add
      call $fn_2120
      local.get 6
      i32.load offset=16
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
    local.get 6
    i32.const 96
    i32.add
    global.set 0)
  ;; Function 9542
  ;; Initial table slot: 3066
  (func $fn_9542 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 105
    i32.sub
    local.tee 0
    local.get 0
    i32.load
    i32.load
    call_indirect (type 1)
    drop
    local.get 0)
  ;; Function 9543
  ;; Public source: VertState::TriangleFanX(VertState*) | src/core/SkVertState.cpp | match: exact
  ;; Initial table slot: 3064
  (func $fn_9543 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=16
    local.tee 1
    i32.const 3
    i32.add
    local.tee 3
    local.get 0
    i32.load offset=12
    local.tee 4
    i32.le_s
    if  ;; label = @1
      local.get 0
      local.get 0
      i32.load offset=20
      local.tee 2
      i32.load16_u
      i32.store
      local.get 0
      local.get 2
      local.get 1
      i32.const 1
      i32.add
      local.tee 5
      i32.const 1
      i32.shl
      i32.add
      i32.load16_u
      i32.store offset=4
      local.get 0
      local.get 2
      local.get 1
      i32.const 1
      i32.shl
      i32.add
      i32.load16_u offset=4
      i32.store offset=8
      local.get 0
      local.get 5
      i32.store offset=16
    end
    local.get 3
    local.get 4
    i32.le_s)
  ;; Function 9544
  ;; Public source: VertState::TriangleFan(VertState*) | src/core/SkVertState.cpp | match: exact
  ;; Initial table slot: 3065
  (func $fn_9544 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32)
    local.get 0
    i32.load offset=16
    local.tee 1
    i32.const 3
    i32.add
    local.tee 2
    local.get 0
    i32.load offset=12
    local.tee 3
    i32.le_s
    if  ;; label = @1
      local.get 0
      i32.const 0
      i32.store
      local.get 0
      local.get 1
      i32.const 1
      i32.add
      local.tee 4
      i32.store offset=16
      local.get 0
      local.get 1
      i32.const 2
      i32.add
      i32.store offset=8
      local.get 0
      local.get 4
      i32.store offset=4
    end
    local.get 2
    local.get 3
    i32.le_s)
  ;; Function 9545
  ;; Public source: VertState::TriangleStripX(VertState*) | src/core/SkVertState.cpp | match: exact
  ;; Initial table slot: 3062
  (func $fn_9545 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=16
    local.tee 1
    i32.const 3
    i32.add
    local.tee 3
    local.get 0
    i32.load offset=12
    local.tee 4
    i32.le_s
    if  ;; label = @1
      local.get 0
      local.get 0
      i32.load offset=20
      local.get 1
      i32.const 1
      i32.shl
      i32.add
      local.tee 2
      i32.load16_u offset=4
      i32.store offset=8
      local.get 2
      i32.const 2
      i32.add
      local.tee 5
      local.get 2
      local.get 1
      i32.const 1
      i32.and
      local.tee 6
      select
      i32.load16_u
      local.set 7
      local.get 0
      local.get 2
      local.get 5
      local.get 6
      select
      i32.load16_u
      i32.store offset=4
      local.get 0
      local.get 1
      i32.const 1
      i32.add
      i32.store offset=16
      local.get 0
      local.get 7
      i32.store
    end
    local.get 3
    local.get 4
    i32.le_s)
  ;; Function 9546
  ;; Public source: VertState::TriangleStrip(VertState*) | src/core/SkVertState.cpp | match: exact
  ;; Initial table slot: 3063
  (func $fn_9546 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32)
    local.get 0
    i32.load offset=16
    local.tee 1
    i32.const 3
    i32.add
    local.tee 3
    local.get 0
    i32.load offset=12
    local.tee 4
    i32.le_s
    if  ;; label = @1
      local.get 0
      local.get 1
      i32.const 1
      i32.or
      local.tee 2
      i32.store offset=4
      local.get 0
      local.get 1
      i32.const 2
      i32.add
      i32.store offset=8
      local.get 0
      local.get 1
      i32.const 1
      i32.add
      local.get 2
      local.get 1
      i32.const 1
      i32.and
      local.tee 2
      select
      i32.store offset=16
      local.get 0
      local.get 1
      local.get 2
      i32.add
      i32.store
    end
    local.get 3
    local.get 4
    i32.le_s)
  ;; Function 9547
  ;; Public source: VertState::TrianglesX(VertState*) | src/core/SkVertState.cpp | match: exact
  ;; Initial table slot: 3060
  (func $fn_9547 (type 1) (param i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    i32.load offset=16
    local.tee 1
    i32.const 3
    i32.add
    local.tee 2
    local.get 0
    i32.load offset=12
    local.tee 3
    i32.le_s
    if  ;; label = @1
      local.get 0
      local.get 0
      i32.load offset=20
      local.get 1
      i32.const 1
      i32.shl
      i32.add
      local.tee 1
      i32.load16_u
      i32.store
      local.get 0
      local.get 1
      i32.load16_u offset=2
      i32.store offset=4
      local.get 0
      local.get 1
      i32.load16_u offset=4
      i32.store offset=8
      local.get 0
      local.get 2
      i32.store offset=16
    end
    local.get 2
    local.get 3
    i32.le_s)
  ;; Function 9548
  ;; Public source: VertState::Triangles(VertState*) | src/core/SkVertState.cpp | match: exact
  ;; Initial table slot: 3061
  (func $fn_9548 (type 1) (param i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    i32.load offset=16
    local.tee 1
    i32.const 3
    i32.add
    local.tee 2
    local.get 0
    i32.load offset=12
    local.tee 3
    i32.le_s
    if  ;; label = @1
      local.get 0
      local.get 2
      i32.store offset=16
      local.get 0
      local.get 1
      i32.store
      local.get 0
      local.get 1
      i32.const 2
      i32.add
      i32.store offset=8
      local.get 0
      local.get 1
      i32.const 1
      i32.add
      i32.store offset=4
    end
    local.get 2
    local.get 3
    i32.le_s)
  ;; Function 9549
  ;; Public source: SkTransformShader::type() const | src/shaders/SkTransformShader.cpp | match: exact
  ;; Initial table slot: 3058
  (func $fn_9549 (type 1) (param i32) (result i32)
    i32.const 12)
  ;; Function 9550
  ;; Public source: SkTransformShader::appendStages(SkStageRec const&, SkShaders::MatrixRec const&) const | src/shaders/SkTransformShader.cpp | match: exact
  ;; Initial table slot: 3059
  (func $fn_9550 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 176
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i64.const 69784829952
    i64.store offset=32
    local.get 3
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store offset=16
    local.get 3
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store
    local.get 3
    i32.const 48
    i32.add
    local.tee 4
    local.get 2
    local.get 1
    local.get 3
    call $fn_1737
    i32.const 0
    local.set 2
    local.get 3
    i32.load8_u offset=172
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 3
      i32.const 0
      i32.store8 offset=168
      local.get 1
      i32.load
      i32.const 84
      i32.const 83
      local.get 0
      i32.load8_u offset=48
      select
      local.get 0
      i32.const 12
      i32.add
      call $via_image_encode_to_bytes_227
      local.get 0
      i32.load offset=8
      local.tee 0
      local.get 1
      local.get 4
      local.get 0
      i32.load
      i32.load offset=44
      call_indirect (type 5)
      local.set 2
    end
    local.get 3
    i32.const 176
    i32.add
    global.set 0
    local.get 2)
  ;; Function 9551
  ;; Initial table slot: 3052
  (func $fn_9551 (type 1) (param i32) (result i32)
    i32.const 13)
  ;; Function 9552
  ;; Initial table slot: 74
  (func $fn_9552 (type 2) (param i32 i32)
    local.get 0
    local.get 1
    call $fn_6010)
  ;; Function 9553
  ;; Initial table slot: 3051
  (func $fn_9553 (type 1) (param i32) (result i32)
    local.get 0
    i32.load8_u offset=96)
  ;; Function 9554
  ;; Public source: SkTriColorShader::appendStages(SkStageRec const&, SkShaders::MatrixRec const&) const | src/shaders/SkTriColorShader.cpp | match: exact
  ;; Initial table slot: 3053
  (func $fn_9554 (type 5) (param i32 i32 i32) (result i32)
    local.get 1
    i32.load
    i32.const 17
    i32.const 0
    call $via_image_encode_to_bytes_227
    local.get 0
    i32.load8_u offset=97
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 1
      i32.load
      i32.const 84
      local.get 0
      i32.const 56
      i32.add
      call $via_image_encode_to_bytes_227
    end
    local.get 1
    i32.load
    i32.const 183
    local.get 0
    i32.const 8
    i32.add
    call $via_image_encode_to_bytes_227
    i32.const 1)
  ;; Function 9555
  ;; Public source: SkNoPixelsDevice::android_utils_clipAsRgn(SkRegion*) const | src/core/SkDevice.cpp (shared by several files) | match: exact
  ;; Initial table slot: 3032
  (func $fn_9555 (type 2) (param i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    local.get 0
    local.get 0
    i32.load
    i32.load offset=16
    call_indirect (type 2)
    local.get 1
    local.get 2
    call $fn_723
    drop
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 9556
  ;; Public source: SkNoPixelsDevice::isClipWideOpen() const | src/core/SkDevice.cpp (shared by several files) | match: exact
  ;; Initial table slot: 3031
  (func $fn_9556 (type 1) (param i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    global.set 0
    local.get 0
    i32.load offset=380
    local.tee 3
    if  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=376
        local.get 3
        i32.const 24
        i32.mul
        i32.add
        i32.const 3
        i32.sub
        i32.load8_u
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 1
        local.get 0
        local.get 0
        i32.load
        i32.load offset=16
        call_indirect (type 2)
        local.get 1
        i32.load
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=4
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=8
        local.get 0
        i32.load offset=20
        i32.ne
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=12
        local.get 0
        i32.load offset=24
        i32.eq
        local.set 2
      end
      local.get 1
      i32.const 16
      i32.add
      global.set 0
      local.get 2
      return
    end
    unreachable)
  ;; Function 9557
  ;; Public source: SkNoPixelsDevice::isClipRect() const | src/core/SkDevice.cpp (shared by several files) | match: exact
  ;; Initial table slot: 3030
  (func $fn_9557 (type 1) (param i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.load offset=380
    local.tee 1
    if  ;; label = @1
      local.get 0
      i32.load offset=376
      local.get 1
      i32.const 24
      i32.mul
      i32.add
      i32.const 3
      i32.sub
      i32.load8_u
      i32.const 1
      i32.eq
      if (result i32)  ;; label = @2
        local.get 0
        local.get 0
        i32.load
        i32.load offset=52
        call_indirect (type 1)
        i32.const 1
        i32.xor
      else
        i32.const 0
      end
      return
    end
    unreachable)
  ;; Function 9558
  ;; Public source: SkNoPixelsDevice::isClipEmpty() const | src/core/SkDevice.cpp (shared by several files) | match: exact
  ;; Initial table slot: 3029
  (func $fn_9558 (type 1) (param i32) (result i32)
    (local i32 i64 i64 i64 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    global.set 0
    local.get 1
    local.get 0
    local.get 0
    i32.load
    i32.load offset=16
    call_indirect (type 2)
    local.get 1
    i64.load32_s
    local.set 2
    local.get 1
    i64.load32_s offset=8
    local.get 1
    i64.load32_s offset=4
    local.set 4
    local.get 1
    i64.load32_s offset=12
    local.set 5
    local.get 1
    i32.const 16
    i32.add
    global.set 0
    local.get 2
    i64.sub
    local.tee 2
    i64.const 0
    i64.le_s
    local.get 5
    local.get 4
    i64.sub
    local.tee 3
    i64.const 0
    i64.le_s
    i32.or
    local.get 2
    local.get 3
    i64.or
    i64.const 2147483647
    i64.gt_u
    i32.or)
  ;; Function 9559
  ;; Public source: SkNoPixelsDevice::isClipAntiAliased() const | src/core/SkDevice.cpp (shared by several files) | match: exact
  ;; Initial table slot: 3028
  (func $fn_9559 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=380
    local.tee 1
    i32.eqz
    if  ;; label = @1
      unreachable
    end
    local.get 0
    i32.load offset=376
    local.get 1
    i32.const 24
    i32.mul
    i32.add
    i32.const 4
    i32.sub
    i32.load8_u)
  ;; Function 9560
  ;; Public source: SkNoPixelsDevice::devClipBounds() const | src/core/SkDevice.cpp (shared by several files) | match: exact
  ;; Initial table slot: 3020
  (func $fn_9560 (type 2) (param i32 i32)
    (local i32)
    local.get 1
    i32.load offset=380
    local.tee 2
    i32.eqz
    if  ;; label = @1
      unreachable
    end
    local.get 0
    local.get 1
    i32.load offset=376
    local.get 2
    i32.const 24
    i32.mul
    i32.add
    i32.const 24
    i32.sub
    v128.load align=4
    v128.store align=4)
  ;; Function 9561
  ;; Public source: SkNoPixelsDevice::~SkNoPixelsDevice() | match: likely
  ;; Initial table slot: 3019
  (func $fn_9561 (type 0) (param i32)
    local.get 0
    i32.const 938232
    i32.store
    local.get 0
    i32.load8_u offset=384
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=376
      call $free_if_nonzero_208
    end
    local.get 0
    i32.const 937960
    i32.store
    local.get 0
    i32.const 8
    i32.add
    call $fn_211
    drop
    local.get 0
    call $free)
  ;; Function 9562
  ;; Public source: SkNoPixelsDevice::~SkNoPixelsDevice() | src/core/SkDevice.cpp (shared by several files) | match: exact
  ;; Initial table slot: 3018
  (func $fn_9562 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 938232
    i32.store
    local.get 0
    i32.load8_u offset=384
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=376
      call $free_if_nonzero_208
    end
    local.get 0
    i32.const 937960
    i32.store
    local.get 0
    i32.const 8
    i32.add
    call $fn_211
    drop
    local.get 0)
  ;; Function 9563
  ;; Initial table slot: 3012
  (func $fn_9563 (type 78) (param i32 i32 i32 i32 f32) (result i32)
    i32.const 0)
  ;; Function 9564
  ;; Public source: SkDevice::~SkDevice() | src/core/SkDevice.cpp | match: exact
  ;; Initial table slot: 2977
  (func $fn_9564 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 937960
    i32.store
    local.get 0
    i32.const 8
    i32.add
    call $fn_211
    drop
    local.get 0)
  ;; Function 9565
  ;; Public source: SkNoPixelsDevice::replaceClip(SkIRect const&) | src/core/SkDevice.cpp | match: exact
  ;; Initial table slot: 3027
  (func $fn_9565 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 v128 v128)
    global.get 0
    i32.const -64
    i32.add
    local.tee 2
    global.set 0
    local.get 2
    local.get 1
    v128.load align=4
    f32x4.convert_i32x4_s
    v128.store
    local.get 2
    i32.const 48
    i32.add
    local.tee 1
    local.get 0
    i32.const 172
    i32.add
    local.get 2
    call $fn_699
    local.get 2
    v128.const i32x4 0x4effffff 0x4effffff 0x4effffff 0x4effffff
    local.get 2
    v128.load64_zero offset=48
    f64x2.promote_low_f32x4
    v128.const i32x4 0x00000000 0x3fe00000 0x00000000 0x3fe00000
    f64x2.add
    f64x2.floor
    local.tee 6
    f64x2.extract_lane 0
    f32.demote_f64
    f32x4.splat
    local.get 6
    f64x2.extract_lane 1
    f32.demote_f64
    f32x4.replace_lane 1
    local.get 1
    i32.const 8
    i32.or
    v128.load64_zero
    f64x2.promote_low_f32x4
    v128.const i32x4 0x00000000 0x3fe00000 0x00000000 0x3fe00000
    f64x2.add
    f64x2.floor
    local.tee 6
    f64x2.extract_lane 0
    f32.demote_f64
    f32x4.replace_lane 2
    local.get 6
    f64x2.extract_lane 1
    f32.demote_f64
    f32x4.replace_lane 3
    f32x4.pmin
    local.tee 6
    f32x4.extract_lane 3
    i32.trunc_sat_f32_s
    i32.const -2147483520
    local.get 6
    v128.const i32x4 0xceffffff 0xceffffff 0xceffffff 0xceffffff
    f32x4.gt
    local.tee 7
    i32x4.extract_lane 3
    i32.const 1
    i32.and
    select
    i32.store offset=36
    local.get 2
    local.get 6
    f32x4.extract_lane 2
    i32.trunc_sat_f32_s
    i32.const -2147483520
    local.get 7
    i32x4.extract_lane 2
    i32.const 1
    i32.and
    select
    i32.store offset=32
    local.get 2
    local.get 6
    f32x4.extract_lane 1
    i32.trunc_sat_f32_s
    i32.const -2147483520
    local.get 7
    i32x4.extract_lane 1
    i32.const 1
    i32.and
    select
    i32.store offset=28
    local.get 2
    local.get 6
    f32x4.extract_lane 0
    i32.trunc_sat_f32_s
    i32.const -2147483520
    local.get 7
    i32x4.extract_lane 0
    i32.const 1
    i32.and
    select
    i32.store offset=24
    local.get 2
    local.get 0
    i64.load offset=20 align=4
    i64.store offset=56 align=4
    local.get 2
    i64.const 0
    i64.store offset=48 align=4
    local.get 2
    i32.const 24
    i32.add
    local.tee 3
    local.get 3
    local.get 1
    call $fn_248
    i32.eqz
    if  ;; label = @1
      local.get 2
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=24 align=8
    end
    local.get 0
    i32.load offset=380
    local.tee 1
    if  ;; label = @1
      local.get 0
      i32.const 376
      i32.add
      local.tee 3
      i32.load
      local.get 1
      i32.const 24
      i32.mul
      i32.add
      local.tee 1
      i32.const 24
      i32.sub
      local.set 0
      local.get 1
      i32.const 8
      i32.sub
      local.tee 4
      i32.load
      local.tee 5
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        local.get 4
        local.get 5
        i32.const 1
        i32.sub
        i32.store
        local.get 2
        local.get 0
        v128.load align=4
        v128.store offset=48 align=8
        local.get 2
        local.get 1
        i32.const 4
        i32.sub
        i32.load8_u
        i32.store8
        local.get 2
        local.get 1
        i32.const 3
        i32.sub
        i32.load8_u
        i32.store8 offset=47
        local.get 3
        local.get 2
        i32.const 48
        i32.add
        local.get 2
        local.get 2
        i32.const 47
        i32.add
        call $fn_1508
        local.set 0
      end
      local.get 0
      local.get 2
      v128.load offset=24 align=8
      v128.store align=4
      local.get 0
      i32.const 256
      i32.store16 offset=20
      local.get 2
      i32.const -64
      i32.sub
      global.set 0
      return
    end
    unreachable)
  ;; Function 9566
  ;; Initial table slot: 3045
  (func $fn_9566 (type 2) (param i32 i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 1
    global.set 0
    local.get 0
    i32.load offset=380
    local.tee 2
    if  ;; label = @1
      local.get 0
      i32.const 376
      i32.add
      local.tee 3
      i32.load
      local.get 2
      i32.const 24
      i32.mul
      i32.add
      local.tee 0
      i32.const 24
      i32.sub
      local.set 2
      local.get 0
      i32.const 8
      i32.sub
      local.tee 4
      i32.load
      local.tee 5
      i32.const 0
      i32.gt_s
      if (result i32)  ;; label = @2
        local.get 4
        local.get 5
        i32.const 1
        i32.sub
        i32.store
        local.get 1
        local.get 2
        v128.load align=4
        v128.store offset=16 align=8
        local.get 1
        local.get 0
        i32.const 4
        i32.sub
        i32.load8_u
        i32.store8 offset=15
        local.get 1
        local.get 0
        i32.const 3
        i32.sub
        i32.load8_u
        i32.store8 offset=14
        local.get 3
        local.get 1
        i32.const 16
        i32.add
        local.get 1
        i32.const 15
        i32.add
        local.get 1
        i32.const 14
        i32.add
        call $fn_1508
      else
        local.get 2
      end
      i32.const 0
      i32.store8 offset=21
      local.get 1
      i32.const 32
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 9567
  ;; Public source: SkNoPixelsDevice::clipRegion(SkRegion const&, SkClipOp) | src/core/SkDevice.cpp | match: exact
  ;; Initial table slot: 3026
  (func $fn_9567 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    i32.load offset=380
    local.tee 4
    if  ;; label = @1
      local.get 0
      i32.const 376
      i32.add
      local.tee 6
      i32.load
      local.get 4
      i32.const 24
      i32.mul
      i32.add
      local.tee 4
      i32.const 24
      i32.sub
      local.set 5
      local.get 4
      i32.const 8
      i32.sub
      local.tee 7
      i32.load
      local.tee 8
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        local.get 7
        local.get 8
        i32.const 1
        i32.sub
        i32.store
        local.get 3
        local.get 5
        v128.load align=4
        v128.store offset=16 align=8
        local.get 3
        local.get 4
        i32.const 4
        i32.sub
        i32.load8_u
        i32.store8 offset=15
        local.get 3
        local.get 4
        i32.const 3
        i32.sub
        i32.load8_u
        i32.store8 offset=14
        local.get 6
        local.get 3
        i32.const 16
        i32.add
        local.get 3
        i32.const 15
        i32.add
        local.get 3
        i32.const 14
        i32.add
        call $fn_1508
        local.set 5
      end
      local.get 3
      local.get 1
      v128.load align=4
      f32x4.convert_i32x4_s
      v128.store offset=16
      local.get 5
      local.get 2
      local.get 0
      i32.const 172
      i32.add
      local.get 3
      i32.const 16
      i32.add
      i32.const 0
      local.get 1
      i32.load offset=16
      i32.eqz
      call $fn_2502
      local.get 3
      i32.const 32
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 9568
  ;; Public source: SkNoPixelsDevice::clipPath(SkPath const&, SkClipOp, bool) | src/core/SkDevice.cpp | match: exact
  ;; Initial table slot: 3025
  (func $fn_9568 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 4
    global.set 0
    local.get 0
    i32.load offset=380
    local.tee 5
    if  ;; label = @1
      local.get 1
      i32.load8_u offset=4
      local.set 7
      local.get 0
      i32.const 376
      i32.add
      local.tee 8
      i32.load
      local.get 5
      i32.const 24
      i32.mul
      i32.add
      local.tee 5
      i32.const 24
      i32.sub
      local.set 6
      local.get 5
      i32.const 8
      i32.sub
      local.tee 9
      i32.load
      local.tee 10
      i32.const 0
      i32.gt_s
      if (result i32)  ;; label = @2
        local.get 9
        local.get 10
        i32.const 1
        i32.sub
        i32.store
        local.get 4
        local.get 6
        v128.load align=4
        v128.store offset=16 align=8
        local.get 4
        local.get 5
        i32.const 4
        i32.sub
        i32.load8_u
        i32.store8 offset=15
        local.get 4
        local.get 5
        i32.const 3
        i32.sub
        i32.load8_u
        i32.store8 offset=14
        local.get 8
        local.get 4
        i32.const 16
        i32.add
        local.get 4
        i32.const 15
        i32.add
        local.get 4
        i32.const 14
        i32.add
        call $fn_1508
      else
        local.get 6
      end
      local.get 2
      i32.eqz
      local.get 2
      local.get 7
      i32.const 2
      i32.and
      select
      local.get 0
      i32.const 44
      i32.add
      local.get 1
      i32.load
      i32.const 60
      i32.add
      local.get 3
      i32.const 0
      call $fn_2502
      local.get 4
      i32.const 32
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 9569
  ;; Public source: SkNoPixelsDevice::clipRRect(SkRRect const&, SkClipOp, bool) | src/core/SkDevice.cpp | match: exact
  ;; Initial table slot: 3024
  (func $fn_9569 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 4
    global.set 0
    local.get 0
    i32.load offset=380
    local.tee 5
    if  ;; label = @1
      local.get 0
      i32.const 376
      i32.add
      local.tee 7
      i32.load
      local.get 5
      i32.const 24
      i32.mul
      i32.add
      local.tee 5
      i32.const 24
      i32.sub
      local.set 6
      local.get 5
      i32.const 8
      i32.sub
      local.tee 8
      i32.load
      local.tee 9
      i32.const 0
      i32.gt_s
      if (result i32)  ;; label = @2
        local.get 8
        local.get 9
        i32.const 1
        i32.sub
        i32.store
        local.get 4
        local.get 6
        v128.load align=4
        v128.store offset=16 align=8
        local.get 4
        local.get 5
        i32.const 4
        i32.sub
        i32.load8_u
        i32.store8 offset=15
        local.get 4
        local.get 5
        i32.const 3
        i32.sub
        i32.load8_u
        i32.store8 offset=14
        local.get 7
        local.get 4
        i32.const 16
        i32.add
        local.get 4
        i32.const 15
        i32.add
        local.get 4
        i32.const 14
        i32.add
        call $fn_1508
      else
        local.get 6
      end
      local.get 2
      local.get 0
      i32.const 44
      i32.add
      local.get 1
      local.get 3
      local.get 1
      i32.load offset=48
      i32.const 1
      i32.eq
      call $fn_2502
      local.get 4
      i32.const 32
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 9570
  ;; Public source: SkNoPixelsDevice::clipRect(SkRect const&, SkClipOp, bool) | src/core/SkDevice.cpp | match: exact
  ;; Initial table slot: 3023
  (func $fn_9570 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 4
    global.set 0
    local.get 0
    i32.load offset=380
    local.tee 5
    if  ;; label = @1
      local.get 0
      i32.const 376
      i32.add
      local.tee 7
      i32.load
      local.get 5
      i32.const 24
      i32.mul
      i32.add
      local.tee 5
      i32.const 24
      i32.sub
      local.set 6
      local.get 5
      i32.const 8
      i32.sub
      local.tee 8
      i32.load
      local.tee 9
      i32.const 0
      i32.gt_s
      if (result i32)  ;; label = @2
        local.get 8
        local.get 9
        i32.const 1
        i32.sub
        i32.store
        local.get 4
        local.get 6
        v128.load align=4
        v128.store offset=16 align=8
        local.get 4
        local.get 5
        i32.const 4
        i32.sub
        i32.load8_u
        i32.store8 offset=15
        local.get 4
        local.get 5
        i32.const 3
        i32.sub
        i32.load8_u
        i32.store8 offset=14
        local.get 7
        local.get 4
        i32.const 16
        i32.add
        local.get 4
        i32.const 15
        i32.add
        local.get 4
        i32.const 14
        i32.add
        call $fn_1508
      else
        local.get 6
      end
      local.get 2
      local.get 0
      i32.const 44
      i32.add
      local.get 1
      local.get 3
      i32.const 1
      call $fn_2502
      local.get 4
      i32.const 32
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 9571
  ;; Public source: SkNoPixelsDevice::popClipStack() | src/core/SkDevice.cpp | match: exact
  ;; Initial table slot: 3022
  (func $fn_9571 (type 0) (param i32)
    (local i32 i32 i32)
    local.get 0
    i32.load offset=380
    local.tee 1
    if  ;; label = @1
      local.get 0
      i32.load offset=376
      local.get 1
      i32.const 24
      i32.mul
      i32.add
      i32.const 8
      i32.sub
      local.tee 2
      i32.load
      local.tee 3
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        local.get 2
        local.get 3
        i32.const 1
        i32.sub
        i32.store
        return
      end
      local.get 0
      local.get 1
      i32.const 1
      i32.sub
      i32.store offset=380
      return
    end
    unreachable)
  ;; Function 9572
  ;; Public source: SkNoPixelsDevice::pushClipStack() | src/core/SkDevice.cpp | match: exact
  ;; Initial table slot: 3021
  (func $fn_9572 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.load offset=380
    local.tee 1
    i32.eqz
    if  ;; label = @1
      unreachable
    end
    local.get 0
    i32.load offset=376
    local.get 1
    i32.const 24
    i32.mul
    i32.add
    i32.const 8
    i32.sub
    local.tee 0
    local.get 0
    i32.load
    i32.const 1
    i32.add
    i32.store)
  ;; Function 9573
  ;; Initial table slot: 2993
  (func $fn_9573 (type 6) (param i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    i32.const 487
    i32.store offset=4
    local.get 0
    i32.const 44860
    i32.store
    i32.const 125331
    local.get 0
    call $fn_231
    unreachable)
  ;; Function 9574
  ;; Initial table slot: 3013
  (func $fn_9574 (type 6) (param i32 i32 i32 i32)
    (local v128)
    i32.const 32
    call $allocate_or_abort_207
    local.tee 1
    i32.const 8
    i32.add
    call $fn_5888
    local.get 1
    i32.const 1
    i32.store offset=4
    local.get 2
    v128.load align=4
    local.set 4
    local.get 1
    local.get 3
    i32.store offset=28
    local.get 1
    i32.const 939736
    i32.store
    local.get 1
    local.get 4
    v128.store offset=12 align=4
    local.get 0
    local.get 1
    i32.store)
  ;; Function 9575
  ;; Initial table slot: 3011
  (func $fn_9575 (type 9) (param i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    i32.const 310
    i32.store offset=4
    local.get 0
    i32.const 44860
    i32.store
    i32.const 122414
    local.get 0
    call $fn_231
    unreachable)
  ;; Function 9576
  ;; Initial table slot: 3006
  (func $fn_9576 (type 6) (param i32 i32 i32 i32)
    local.get 2
    local.get 1
    local.get 3
    call $fn_2521)
  ;; Function 9577
  ;; Initial table slot: 3005
  (func $fn_9577 (type 18) (param i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 f32 f32 f32 f32 f32 f32 f32 f32)
    global.get 0
    i32.const 272
    i32.sub
    local.tee 8
    global.set 0
    local.get 8
    i32.const 220
    i32.add
    local.get 6
    call $fn_286
    local.set 11
    local.get 8
    local.get 0
    v128.load offset=92 align=4
    v128.store offset=200 align=8
    local.get 8
    local.get 0
    v128.load offset=76 align=4
    v128.store offset=184 align=8
    local.get 8
    local.get 0
    v128.load offset=60 align=4
    v128.store offset=168 align=8
    local.get 8
    local.get 0
    v128.load offset=44 align=4
    v128.store offset=152 align=8
    local.get 2
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      loop  ;; label = @2
        local.get 11
        local.get 11
        i32.load offset=48
        i32.const -2
        i32.and
        local.get 1
        local.get 13
        i32.const 52
        i32.mul
        i32.add
        local.tee 10
        i32.load offset=44
        i32.const 15
        i32.eq
        i32.or
        i32.store offset=48
        local.get 11
        f32.const 0x1p+0 (;=1;)
        local.get 6
        f32.load offset=36
        local.get 10
        f32.load offset=40
        f32.mul
        local.tee 14
        local.get 14
        f32.const 0x1p+0 (;=1;)
        f32.gt
        select
        local.tee 14
        f32.const 0x0p+0 (;=0;)
        local.get 14
        f32.const 0x0p+0 (;=0;)
        f32.gt
        select
        f32.store offset=36
        local.get 10
        i32.load offset=36
        local.tee 9
        i32.const 0
        i32.ge_s
        if  ;; label = @3
          local.get 4
          local.get 9
          i32.const 40
          i32.mul
          i32.add
          local.tee 9
          f32.load
          local.set 14
          local.get 9
          f32.load offset=12
          local.set 15
          local.get 9
          f32.load offset=24
          local.set 16
          local.get 9
          f32.load offset=4
          local.set 17
          local.get 9
          f32.load offset=16
          local.set 18
          local.get 9
          f32.load offset=28
          local.set 19
          local.get 9
          f32.load offset=8
          local.set 20
          local.get 9
          f32.load offset=20
          local.set 21
          local.get 8
          local.get 9
          f32.load offset=32
          f32.store offset=84
          local.get 8
          i32.const 0
          i32.store offset=80
          local.get 8
          local.get 21
          f32.store offset=76
          local.get 8
          local.get 20
          f32.store offset=72
          local.get 8
          v128.const i32x4 0x00000000 0x00000000 0x3f800000 0x00000000
          v128.store offset=56 align=4
          local.get 8
          local.get 19
          f32.store offset=52
          local.get 8
          i32.const 0
          i32.store offset=48
          local.get 8
          local.get 18
          f32.store offset=44
          local.get 8
          local.get 17
          f32.store offset=40
          local.get 8
          local.get 16
          f32.store offset=36
          local.get 8
          i32.const 0
          i32.store offset=32
          local.get 8
          local.get 15
          f32.store offset=28
          local.get 8
          local.get 14
          f32.store offset=24
          local.get 8
          i32.const 88
          i32.add
          local.get 8
          i32.const 152
          i32.add
          local.get 8
          i32.const 24
          i32.add
          call $fn_700
          local.get 0
          local.get 8
          v128.load offset=136 align=4
          v128.store offset=92 align=4
          local.get 0
          local.get 8
          v128.load offset=120 align=4
          v128.store offset=76 align=4
          local.get 0
          local.get 8
          v128.load offset=104 align=4
          v128.store offset=60 align=4
          local.get 0
          local.get 8
          v128.load offset=88 align=4
          v128.store offset=44 align=4
          local.get 0
          i32.const 1
          i32.store8 offset=276
          local.get 0
          i32.const 128
          i32.store offset=272
          local.get 0
          local.get 0
          f32.load offset=104
          f32.store offset=268
          local.get 0
          local.get 0
          f32.load offset=72
          f32.store offset=264
          local.get 0
          local.get 0
          f32.load offset=56
          f32.store offset=260
          local.get 0
          local.get 0
          f32.load offset=96
          f32.store offset=256
          local.get 0
          local.get 0
          f32.load offset=64
          f32.store offset=252
          local.get 0
          local.get 0
          f32.load offset=48
          f32.store offset=248
          local.get 0
          local.get 0
          f32.load offset=92
          f32.store offset=244
          local.get 0
          local.get 0
          f32.load offset=60
          f32.store offset=240
          local.get 0
          local.get 0
          f32.load offset=44
          f32.store offset=236
        end
        local.get 10
        i32.load8_u offset=48
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 0
          local.get 0
          i32.load
          i32.load offset=20
          call_indirect (type 0)
          local.get 8
          local.get 3
          local.get 12
          i32.const 3
          i32.shl
          i32.add
          i32.store offset=16
          local.get 8
          i32.const 4
          i32.store offset=20
          local.get 8
          local.get 8
          i64.load offset=16 align=4
          i64.store offset=8
          local.get 8
          i32.const 88
          i32.add
          local.tee 9
          local.get 8
          i32.const 8
          i32.add
          i32.const 1
          call $fn_1239
          local.get 0
          local.get 9
          i32.const 1
          local.get 11
          i32.load offset=48
          i32.const 1
          i32.and
          local.get 0
          i32.load
          i32.load offset=36
          call_indirect (type 6)
          local.get 9
          call $fn_217
          drop
          local.get 12
          i32.const 4
          i32.add
          local.set 12
        end
        local.get 0
        local.get 10
        i32.load
        local.get 10
        i32.const 4
        i32.add
        local.get 10
        i32.const 20
        i32.add
        local.get 5
        local.get 11
        local.get 7
        local.get 0
        i32.load
        i32.load offset=160
        call_indirect (type 13)
        local.get 10
        i32.load8_u offset=48
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 0
          local.get 0
          i32.load
          i32.load offset=24
          call_indirect (type 0)
        end
        local.get 10
        i32.load offset=36
        i32.const 0
        i32.ge_s
        if  ;; label = @3
          local.get 0
          local.get 8
          v128.load offset=152 align=8
          v128.store offset=44 align=4
          local.get 0
          local.get 8
          v128.load offset=200 align=8
          v128.store offset=92 align=4
          local.get 0
          local.get 8
          v128.load offset=184 align=8
          v128.store offset=76 align=4
          local.get 0
          local.get 8
          v128.load offset=168 align=8
          v128.store offset=60 align=4
          local.get 0
          i32.const 1
          i32.store8 offset=276
          local.get 0
          i32.const 128
          i32.store offset=272
          local.get 0
          local.get 0
          f32.load offset=104
          f32.store offset=268
          local.get 0
          local.get 0
          f32.load offset=72
          f32.store offset=264
          local.get 0
          local.get 0
          f32.load offset=56
          f32.store offset=260
          local.get 0
          local.get 0
          f32.load offset=96
          f32.store offset=256
          local.get 0
          local.get 0
          f32.load offset=64
          f32.store offset=252
          local.get 0
          local.get 0
          f32.load offset=48
          f32.store offset=248
          local.get 0
          local.get 0
          f32.load offset=92
          f32.store offset=244
          local.get 0
          local.get 0
          f32.load offset=60
          f32.store offset=240
          local.get 0
          local.get 0
          f32.load offset=44
          f32.store offset=236
        end
        local.get 13
        i32.const 1
        i32.add
        local.tee 13
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 11
    call $fn_249
    drop
    local.get 8
    i32.const 272
    i32.add
    global.set 0)
  ;; Function 9578
  ;; Initial table slot: 3004
  (func $fn_9578 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 7
    global.set 0
    local.get 7
    i32.const 28
    i32.add
    local.tee 6
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=4
    local.get 6
    i32.const 0
    i32.store offset=48
    local.get 6
    i64.const 4647714815446351872
    i64.store offset=40 align=4
    local.get 6
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=16 align=4
    local.get 6
    i64.const 4575657221408423936
    i64.store offset=32 align=4
    local.get 6
    local.get 4
    i32.const 0
    call $fn_686
    local.get 6
    local.get 5
    call $fn_519
    local.get 6
    local.get 6
    i32.load offset=48
    i32.const -2
    i32.and
    local.get 3
    i32.const 15
    i32.eq
    i32.or
    i32.store offset=48
    block  ;; label = @1
      local.get 2
      if  ;; label = @2
        local.get 7
        i32.const 4
        i32.store offset=16
        local.get 7
        local.get 2
        i32.store offset=12
        local.get 7
        local.get 7
        i64.load offset=12 align=4
        i64.store
        local.get 7
        i32.const 20
        i32.add
        local.tee 1
        local.get 7
        i32.const 1
        call $fn_1239
        local.get 0
        local.get 1
        local.get 6
        local.get 0
        i32.load
        i32.load offset=156
        call_indirect (type 4)
        local.get 1
        call $fn_217
        drop
        br 1 (;@1;)
      end
      local.get 0
      local.get 1
      local.get 6
      local.get 0
      i32.load
      i32.load offset=132
      call_indirect (type 4)
    end
    local.get 6
    call $fn_249
    drop
    local.get 7
    i32.const 80
    i32.add
    global.set 0)
  ;; Function 9579
  ;; Initial table slot: 3002
  (func $fn_9579 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64 i64 f32 f32 f32 f32 f32 f32 f32 f32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 6
    global.set 0
    local.get 6
    i32.const 56
    i32.add
    local.get 1
    i32.load offset=4
    local.tee 14
    i32.const 6
    i32.mul
    i32.const 0
    i32.const 3
    i32.const 1
    local.get 3
    i32.load offset=4
    select
    call $fn_5835
    local.tee 10
    i32.load
    local.tee 8
    if (result i32)  ;; label = @1
      local.get 8
      i32.load offset=8
    else
      i32.const 0
    end
    local.set 8
    local.get 10
    i32.load
    local.tee 9
    if (result i32)  ;; label = @1
      local.get 9
      i32.load offset=16
    else
      i32.const 0
    end
    local.set 9
    local.get 10
    i32.load
    local.tee 7
    if (result i32)  ;; label = @1
      local.get 7
      i32.load offset=20
    else
      i32.const 0
    end
    local.set 12
    block  ;; label = @1
      local.get 14
      if  ;; label = @2
        loop  ;; label = @3
          local.get 11
          local.get 1
          i32.load offset=4
          i32.ge_u
          br_if 2 (;@1;)
          local.get 11
          local.get 2
          i32.load offset=4
          i32.ge_u
          br_if 2 (;@1;)
          local.get 11
          i32.const 4
          i32.shl
          local.tee 7
          local.get 1
          i32.load
          i32.add
          local.set 13
          local.get 2
          i32.load
          local.get 7
          i32.add
          local.tee 7
          f32.load offset=8
          local.get 7
          f32.load
          f32.sub
          local.set 19
          local.get 7
          f32.load offset=12
          local.get 7
          f32.load offset=4
          f32.sub
          local.set 20
          local.get 13
          f32.load offset=4
          local.set 23
          local.get 13
          f32.load
          local.set 24
          local.get 13
          f32.load offset=8
          local.set 21
          local.get 6
          local.get 13
          f32.load offset=12
          local.tee 22
          f32.store offset=20
          local.get 6
          local.get 21
          f32.store offset=16
          local.get 6
          local.get 22
          local.get 20
          local.get 24
          f32.mul
          local.tee 25
          f32.add
          f32.store offset=44
          local.get 6
          local.get 22
          local.get 19
          local.get 23
          f32.mul
          local.tee 26
          f32.add
          f32.store offset=28
          local.get 6
          local.get 21
          local.get 19
          local.get 24
          f32.mul
          local.tee 19
          f32.add
          f32.store offset=24
          local.get 6
          local.get 21
          local.get 20
          local.get 23
          f32.neg
          f32.mul
          local.tee 20
          f32.add
          f32.store offset=40
          local.get 6
          local.get 22
          local.get 25
          local.get 26
          f32.add
          f32.add
          f32.store offset=36
          local.get 6
          local.get 21
          local.get 19
          local.get 20
          f32.add
          f32.add
          f32.store offset=32
          local.get 8
          local.get 6
          i64.load offset=16
          local.tee 16
          i64.store align=4
          local.get 8
          local.get 6
          i64.load offset=24
          i64.store offset=8 align=4
          local.get 8
          local.get 6
          i64.load offset=32
          local.tee 15
          i64.store offset=32 align=4
          local.get 8
          local.get 16
          i64.store offset=24 align=4
          local.get 8
          local.get 15
          i64.store offset=16 align=4
          local.get 8
          local.get 6
          i64.load offset=40
          i64.store offset=40 align=4
          local.get 7
          i64.load32_u offset=4
          local.set 15
          local.get 7
          i64.load32_u offset=8
          local.set 16
          local.get 9
          local.get 7
          i64.load32_u offset=12
          i64.const 32
          i64.shl
          local.tee 17
          local.get 7
          i64.load32_u
          local.tee 18
          i64.or
          i64.store offset=40 align=4
          local.get 9
          local.get 16
          local.get 17
          i64.or
          local.tee 17
          i64.store offset=32 align=4
          local.get 9
          local.get 18
          local.get 15
          i64.const 32
          i64.shl
          local.tee 15
          i64.or
          local.tee 18
          i64.store offset=24 align=4
          local.get 9
          local.get 17
          i64.store offset=16 align=4
          local.get 9
          local.get 15
          local.get 16
          i64.or
          i64.store offset=8 align=4
          local.get 9
          local.get 18
          i64.store align=4
          local.get 3
          i32.load offset=4
          local.tee 7
          if  ;; label = @4
            local.get 7
            local.get 11
            i32.le_u
            br_if 3 (;@1;)
            local.get 12
            local.get 3
            i32.load
            local.get 11
            i32.const 2
            i32.shl
            i32.add
            i32.load
            i32.const 6
            i32.const 909792
            i32.load
            call_indirect (type 4)
            local.get 12
            i32.const 24
            i32.add
            local.set 12
          end
          local.get 9
          i32.const 48
          i32.add
          local.set 9
          local.get 8
          i32.const 48
          i32.add
          local.set 8
          local.get 11
          i32.const 1
          i32.add
          local.tee 11
          local.get 14
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 6
      i32.const 16
      i32.add
      local.get 10
      call $via_vertices_make_2664
      local.get 4
      i32.load
      local.set 1
      local.get 6
      i32.load offset=16
      local.set 2
      local.get 4
      i32.const 0
      i32.store
      local.get 6
      local.get 1
      i32.store offset=12
      local.get 0
      local.get 2
      local.get 6
      i32.const 12
      i32.add
      local.get 5
      i32.const 0
      local.get 0
      i32.load
      i32.load offset=176
      call_indirect (type 9)
      block  ;; label = @2
        local.get 6
        i32.load offset=12
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        local.get 0
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      block  ;; label = @2
        local.get 6
        i32.load offset=16
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.const -1
        i32.atomic.rmw.add
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        call $free
      end
      local.get 10
      i32.load offset=4
      local.set 0
      local.get 10
      i32.const 0
      i32.store offset=4
      local.get 0
      if  ;; label = @2
        local.get 0
        call $free
      end
      block  ;; label = @2
        local.get 10
        i32.load
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.const -1
        i32.atomic.rmw.add
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        call $free
      end
      local.get 6
      i32.const -64
      i32.sub
      global.set 0
      return
    end
    unreachable)
  ;; Function 9580
  ;; Public source: SkDevice::drawImageLattice(SkImage const*, SkCanvas::Lattice const&, SkRect const&, SkFilterMode, SkPaint const&) | src/core/SkDevice.cpp | match: exact
  ;; Initial table slot: 2999
  (func $fn_9580 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 f32 f32 v128)
    global.get 0
    i32.const 208
    i32.sub
    local.tee 6
    global.set 0
    local.get 6
    i32.const 120
    i32.add
    local.get 2
    local.get 3
    call $fn_5834
    local.set 2
    local.get 6
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=96
    local.get 6
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=80 align=8
    local.get 6
    i32.const 0
    i32.store8 offset=75
    local.get 6
    i32.const 52
    i32.add
    i32.const 1
    i32.const 1
    i32.const 6
    i32.const 3
    call $via_image_encode_to_bytes_560
    local.get 6
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store
    local.get 2
    local.get 6
    local.get 6
    i32.const 80
    i32.add
    local.get 6
    i32.const 75
    i32.add
    local.get 6
    i32.const 76
    i32.add
    call $fn_2661
    if  ;; label = @1
      loop  ;; label = @2
        local.get 6
        local.get 6
        v128.load
        f32x4.convert_i32x4_s
        local.tee 10
        v128.store offset=96
        block  ;; label = @3
          block  ;; label = @4
            local.get 6
            i32.load8_u offset=75
            i32.eqz
            if  ;; label = @5
              local.get 10
              f32x4.extract_lane 2
              local.get 10
              f32x4.extract_lane 0
              local.tee 8
              f32.sub
              f32.const 0x1p+0 (;=1;)
              f32.le
              i32.eqz
              br_if 1 (;@4;)
              local.get 10
              f32x4.extract_lane 3
              local.get 10
              f32x4.extract_lane 1
              local.tee 9
              f32.sub
              f32.const 0x1p+0 (;=1;)
              f32.le
              i32.eqz
              br_if 1 (;@4;)
              local.get 1
              i32.const 0
              local.get 6
              i32.const 52
              i32.add
              local.get 6
              i32.const 76
              i32.add
              i32.const 4
              local.get 8
              i32.trunc_sat_f32_s
              local.get 9
              i32.trunc_sat_f32_s
              i32.const 0
              local.get 1
              i32.load
              i32.load offset=48
              call_indirect (type 15)
              i32.eqz
              br_if 1 (;@4;)
            end
            local.get 6
            i32.load offset=76
            i32.eqz
            if  ;; label = @5
              local.get 5
              call $via_picture_recorder_finish_1211
              br_if 2 (;@3;)
            end
            local.get 6
            local.get 5
            call $fn_286
            local.tee 3
            local.get 5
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
            i32.const 255
            i32.and
            i32.const 1
            i32.add
            local.get 6
            i32.load offset=76
            local.tee 7
            i32.const 8
            i32.shr_u
            i32.const 16711680
            i32.and
            i32.mul
            i32.const -16777216
            i32.and
            local.get 7
            i32.const 16777215
            i32.and
            i32.or
            call $via_paint_set_color_int_625
            local.get 0
            local.get 6
            i32.const 80
            i32.add
            local.get 3
            local.get 0
            i32.load
            i32.load offset=132
            call_indirect (type 4)
            local.get 3
            call $fn_249
            drop
            br 1 (;@3;)
          end
          local.get 6
          i32.const 0
          i32.store offset=20
          local.get 6
          local.get 4
          i32.store offset=16
          local.get 6
          i64.const 0
          i64.store offset=8 align=4
          local.get 6
          i32.const 0
          i32.store8 offset=4
          local.get 6
          i32.const 0
          i32.store
          local.get 0
          local.get 1
          local.get 6
          i32.const 96
          i32.add
          local.get 6
          i32.const 80
          i32.add
          local.get 6
          local.get 5
          i32.const 0
          local.get 0
          i32.load
          i32.load offset=160
          call_indirect (type 13)
        end
        local.get 6
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store
        local.get 2
        local.get 6
        local.get 6
        i32.const 80
        i32.add
        local.get 6
        i32.const 75
        i32.add
        local.get 6
        i32.const 76
        i32.add
        call $fn_2661
        br_if 0 (;@2;)
      end
    end
    local.get 6
    i32.const 52
    i32.add
    call $fn_211
    drop
    local.get 2
    i32.load8_u offset=68
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 2
      i32.load offset=60
      call $free_if_nonzero_208
    end
    local.get 2
    i32.load8_u offset=56
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 2
      i32.load offset=48
      call $free_if_nonzero_208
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
    i32.load8_u offset=32
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 2
      i32.load offset=24
      call $free_if_nonzero_208
    end
    local.get 2
    i32.load8_u offset=20
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 2
      i32.load offset=12
      call $free_if_nonzero_208
    end
    local.get 2
    i32.load8_u offset=8
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 2
      i32.load
      call $free_if_nonzero_208
    end
    local.get 6
    i32.const 208
    i32.add
    global.set 0)
  ;; Function 9581
  ;; Initial table slot: 3001
  (func $fn_9581 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 12
    global.set 0
    global.get 0
    i32.const 112
    i32.sub
    local.tee 6
    global.set 0
    local.get 6
    local.get 1
    v128.load align=4
    v128.store offset=64
    local.get 6
    local.get 1
    v128.load offset=16 align=4
    v128.store offset=80
    local.get 6
    i32.const 4
    i32.store offset=100
    local.get 6
    local.get 6
    i32.const -64
    i32.sub
    local.tee 8
    i64.extend_i32_u
    i64.const 17179869184
    i64.or
    local.tee 84
    i64.store offset=56
    local.get 6
    local.get 84
    i64.store offset=104
    local.get 6
    local.get 8
    i32.store offset=96
    local.get 6
    local.get 6
    i64.load offset=96 align=4
    i64.store offset=48
    local.get 0
    i32.const 236
    i32.add
    local.tee 7
    local.get 6
    i32.const 56
    i32.add
    local.get 6
    i32.const 48
    i32.add
    call $fn_362
    local.get 6
    f32.load offset=64
    local.get 6
    f32.load offset=72
    f32.sub
    local.get 6
    f32.load offset=68
    local.get 6
    f32.load offset=76
    f32.sub
    call $fn_330
    local.set 46
    local.get 6
    f32.load offset=72
    local.get 6
    f32.load offset=80
    f32.sub
    local.get 6
    f32.load offset=76
    local.get 6
    f32.load offset=84
    f32.sub
    call $fn_330
    local.set 48
    local.get 6
    f32.load offset=80
    local.get 6
    f32.load offset=88
    f32.sub
    local.get 6
    f32.load offset=84
    local.get 6
    f32.load offset=92
    f32.sub
    call $fn_330
    local.set 44
    local.get 6
    local.get 1
    i64.load offset=72 align=4
    i64.store offset=64
    local.get 6
    local.get 1
    i64.load offset=64 align=4
    i64.store offset=72
    local.get 6
    local.get 1
    i64.load offset=56 align=4
    i64.store offset=80
    local.get 6
    local.get 1
    i64.load offset=48 align=4
    i64.store offset=88
    local.get 6
    i32.const 4
    i32.store offset=100
    local.get 6
    local.get 84
    i64.store offset=40
    local.get 6
    local.get 84
    i64.store offset=104
    local.get 6
    local.get 8
    i32.store offset=96
    local.get 6
    local.get 6
    i64.load offset=96 align=4
    i64.store offset=32
    local.get 7
    local.get 6
    i32.const 40
    i32.add
    local.get 6
    i32.const 32
    i32.add
    call $fn_362
    local.get 6
    f32.load offset=64
    local.get 6
    f32.load offset=72
    f32.sub
    local.get 6
    f32.load offset=68
    local.get 6
    f32.load offset=76
    f32.sub
    call $fn_330
    local.set 53
    local.get 6
    f32.load offset=72
    local.get 6
    f32.load offset=80
    f32.sub
    local.get 6
    f32.load offset=76
    local.get 6
    f32.load offset=84
    f32.sub
    call $fn_330
    local.set 54
    local.get 6
    f32.load offset=80
    local.get 6
    f32.load offset=88
    f32.sub
    local.get 6
    f32.load offset=84
    local.get 6
    f32.load offset=92
    f32.sub
    call $fn_330
    local.set 55
    local.get 6
    local.get 1
    i64.load align=4
    i64.store offset=64
    local.get 6
    local.get 1
    i64.load offset=88 align=4
    i64.store offset=72
    local.get 6
    local.get 1
    i64.load offset=80 align=4
    i64.store offset=80
    local.get 6
    local.get 1
    i64.load offset=72 align=4
    i64.store offset=88
    local.get 6
    i32.const 4
    i32.store offset=100
    local.get 6
    local.get 84
    i64.store offset=24
    local.get 6
    local.get 84
    i64.store offset=104
    local.get 6
    local.get 8
    i32.store offset=96
    local.get 6
    local.get 6
    i64.load offset=96 align=4
    i64.store offset=16
    local.get 7
    local.get 6
    i32.const 24
    i32.add
    local.get 6
    i32.const 16
    i32.add
    call $fn_362
    local.get 6
    f32.load offset=64
    local.get 6
    f32.load offset=72
    f32.sub
    local.get 6
    f32.load offset=68
    local.get 6
    f32.load offset=76
    f32.sub
    call $fn_330
    local.set 56
    local.get 6
    f32.load offset=72
    local.get 6
    f32.load offset=80
    f32.sub
    local.get 6
    f32.load offset=76
    local.get 6
    f32.load offset=84
    f32.sub
    call $fn_330
    local.set 50
    local.get 6
    f32.load offset=80
    local.get 6
    f32.load offset=88
    f32.sub
    local.get 6
    f32.load offset=84
    local.get 6
    f32.load offset=92
    f32.sub
    call $fn_330
    local.set 45
    local.get 6
    local.get 1
    v128.load offset=24 align=4
    v128.store offset=64
    local.get 6
    local.get 1
    v128.load offset=40 align=4
    v128.store offset=80
    local.get 6
    i32.const 4
    i32.store offset=100
    local.get 6
    local.get 84
    i64.store offset=8
    local.get 6
    local.get 84
    i64.store offset=104
    local.get 6
    local.get 8
    i32.store offset=96
    local.get 6
    local.get 6
    i64.load offset=96 align=4
    i64.store
    local.get 7
    local.get 6
    i32.const 8
    i32.add
    local.get 6
    call $fn_362
    local.get 12
    i32.const 8
    i32.add
    local.tee 8
    local.get 46
    f32x4.splat
    local.get 56
    f32x4.replace_lane 1
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    f32x4.add
    local.get 48
    f32x4.splat
    local.get 50
    f32x4.replace_lane 1
    f32x4.add
    local.get 44
    f32x4.splat
    local.get 45
    f32x4.replace_lane 1
    f32x4.add
    local.tee 30
    v128.const i32x4 0xbf800000 0xbf800000 0xbf800000 0xbf800000
    local.get 30
    local.get 30
    f32x4.sub
    local.tee 30
    local.get 30
    f32x4.eq
    v128.bitselect
    local.tee 31
    local.get 53
    f32x4.splat
    local.get 6
    f32.load offset=64
    local.get 6
    f32.load offset=72
    f32.sub
    local.get 6
    f32.load offset=68
    local.get 6
    f32.load offset=76
    f32.sub
    call $fn_330
    f32x4.replace_lane 1
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    f32x4.add
    local.get 54
    f32x4.splat
    local.get 6
    f32.load offset=72
    local.get 6
    f32.load offset=80
    f32.sub
    local.get 6
    f32.load offset=76
    local.get 6
    f32.load offset=84
    f32.sub
    call $fn_330
    f32x4.replace_lane 1
    f32x4.add
    local.get 55
    f32x4.splat
    local.get 6
    f32.load offset=80
    local.get 6
    f32.load offset=88
    f32.sub
    local.get 6
    f32.load offset=84
    local.get 6
    f32.load offset=92
    f32.sub
    call $fn_330
    f32x4.replace_lane 1
    f32x4.add
    local.tee 30
    v128.const i32x4 0xbf800000 0xbf800000 0xbf800000 0xbf800000
    local.get 30
    local.get 30
    f32x4.sub
    local.tee 30
    local.get 30
    f32x4.eq
    v128.bitselect
    local.tee 30
    i8x16.shuffle 0 1 2 3 16 17 18 19 4 5 6 7 20 21 22 23
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    f32x4.lt
    v128.any_true
    if (result v128)  ;; label = @1
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    else
      local.get 31
      local.get 30
      f32x4.pmax
      v128.const i32x4 0x41200000 0x41200000 0x41200000 0x41200000
      f32x4.div
      i32x4.trunc_sat_f32x4_s
      v128.const i32x4 0x00000008 0x00000008 0x00000008 0x00000008
      i32x4.max_s
    end
    local.tee 30
    v128.store32_lane offset=4 1
    local.get 8
    local.get 30
    v128.store32_lane 0
    local.get 6
    i32.const 112
    i32.add
    global.set 0
    local.get 12
    i32.const 4
    i32.add
    local.set 17
    local.get 2
    local.set 6
    local.get 12
    i32.load offset=8
    local.set 13
    local.get 12
    i32.load offset=12
    local.set 10
    local.get 0
    i32.load offset=8
    local.set 14
    global.get 0
    i32.const 2128
    i32.sub
    local.tee 7
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 1
              i32.eqz
              br_if 0 (;@5;)
              local.get 13
              i32.const 0
              i32.le_s
              br_if 0 (;@5;)
              local.get 10
              i32.const 0
              i32.gt_s
              br_if 1 (;@4;)
            end
            local.get 17
            i32.const 0
            i32.store
            br 1 (;@3;)
          end
          local.get 10
          i32.const 1
          i32.add
          i64.extend_i32_u
          local.get 13
          i32.const 1
          i32.add
          i64.extend_i32_u
          i64.mul
          local.tee 84
          i64.const 2147483648
          i64.ge_u
          if  ;; label = @4
            local.get 17
            i32.const 0
            i32.store
            br 1 (;@3;)
          end
          local.get 14
          i32.eqz
          if  ;; label = @4
            call $fn_508
            local.set 14
          end
          block  ;; label = @4
            block  ;; label = @5
              local.get 10
              i32.const 200
              i32.gt_u
              br_if 0 (;@5;)
              local.get 13
              i32.const 200
              i32.gt_u
              br_if 0 (;@5;)
              local.get 84
              i64.const 10001
              i64.ge_u
              br_if 0 (;@5;)
              local.get 84
              i32.wrap_i64
              local.set 15
              br 1 (;@4;)
            end
            local.get 13
            i32x4.splat
            local.get 10
            i32x4.replace_lane 1
            f32x4.convert_i32x4_u
            local.get 10
            local.get 13
            i32.add
            f32.convert_i32_u
            f32x4.splat
            f32x4.div
            v128.const i32x4 0x43480000 0x43480000 0x43480000 0x43480000
            f32x4.mul
            f32x4.floor
            i32x4.trunc_sat_f32x4_s
            v128.const i32x4 0x00000001 0x00000001 0x00000001 0x00000001
            i32x4.max_s
            local.tee 30
            v128.const i32x4 0x00000001 0x00000001 0x00000001 0x00000001
            i32x4.add
            local.tee 31
            i32x4.extract_lane 0
            local.get 31
            i32x4.extract_lane 1
            i32.mul
            local.set 15
            local.get 30
            i32x4.extract_lane 1
            local.set 10
            local.get 30
            i32x4.extract_lane 0
            local.set 13
          end
          local.get 7
          i32.const 2064
          i32.add
          local.get 7
          i32.const 16
          i32.add
          i32.const 2048
          i32.const 2048
          call $fn_375
          local.set 18
          block  ;; label = @4
            local.get 6
            i32.eqz
            br_if 0 (;@4;)
            local.get 7
            i32.const 0
            local.get 7
            i32.load offset=2068
            local.tee 9
            i32.sub
            i32.const 3
            i32.and
            local.tee 2
            i32.const 64
            i32.or
            local.get 7
            i32.load offset=2072
            local.get 9
            i32.sub
            i32.gt_u
            if (result i32)  ;; label = @5
              local.get 18
              i32.const 64
              i32.const 4
              call $fn_232
              i32.const 0
              local.get 7
              i32.load offset=2068
              local.tee 9
              i32.sub
              i32.const 3
              i32.and
            else
              local.get 2
            end
            local.get 9
            i32.add
            local.tee 9
            i32.const -64
            i32.sub
            i32.store offset=2068
            local.get 9
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=48 align=4
            local.get 9
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=32 align=4
            local.get 9
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=16 align=4
            local.get 9
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store align=4
            local.get 15
            i32.const 268435456
            i32.ge_u
            br_if 2 (;@2;)
            i32.const 0
            local.get 7
            i32.load offset=2068
            local.tee 11
            i32.sub
            i32.const 3
            i32.and
            local.tee 2
            local.get 15
            i32.const 4
            i32.shl
            local.tee 8
            i32.or
            local.get 7
            i32.load offset=2072
            local.get 11
            i32.sub
            i32.gt_u
            if  ;; label = @5
              local.get 18
              local.get 8
              i32.const 4
              call $fn_232
              i32.const 0
              local.get 7
              i32.load offset=2068
              local.tee 11
              i32.sub
              i32.const 3
              i32.and
              local.set 2
            end
            local.get 7
            local.get 2
            local.get 11
            i32.add
            local.tee 16
            local.get 8
            i32.add
            i32.store offset=2068
            local.get 8
            i32.eqz
            br_if 0 (;@4;)
            local.get 16
            i32.const 0
            local.get 8
            memory.fill
          end
          local.get 7
          i32.const 8
          i32.add
          local.get 15
          local.get 10
          local.get 13
          i32.mul
          i32.const 6
          i32.mul
          local.get 3
          i32.const 0
          i32.ne
          local.tee 2
          i32.const 2
          i32.or
          local.get 2
          local.get 6
          select
          call $fn_5835
          local.tee 11
          i32.load
          local.tee 2
          if (result i32)  ;; label = @4
            local.get 2
            i32.load offset=8
          else
            i32.const 0
          end
          local.set 23
          local.get 11
          i32.load
          local.tee 2
          if (result i32)  ;; label = @4
            local.get 2
            i32.load offset=16
          else
            i32.const 0
          end
          local.set 21
          local.get 11
          i32.load
          local.tee 2
          if (result i32)  ;; label = @4
            local.get 11
            i32.load offset=4
            local.tee 8
            if (result i32)  ;; label = @5
              local.get 8
            else
              local.get 2
              i32.load offset=12
            end
          else
            i32.const 0
          end
          local.set 24
          local.get 9
          if  ;; label = @4
            local.get 7
            i32.const 2104
            i32.add
            local.tee 2
            call $fn_414
            local.get 7
            i32.const 2108
            i32.add
            i32.const 4
            i32.const 1
            i32.const 6
            i32.const 3
            local.get 2
            call $fn_752
            block  ;; label = @5
              local.get 7
              i32.load offset=2104
              local.tee 2
              i32.eqz
              br_if 0 (;@5;)
              local.get 2
              i32.const -1
              i32.atomic.rmw.add
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 2
              call $free
            end
            local.get 14
            if  ;; label = @5
              local.get 14
              i32.const 1
              i32.atomic.rmw.add
              drop
            end
            local.get 7
            local.get 14
            i32.store offset=2080
            local.get 7
            i32.const 2084
            i32.add
            i32.const 4
            i32.const 1
            i32.const 18
            i32.const 2
            local.get 7
            i32.const 2080
            i32.add
            call $fn_752
            block  ;; label = @5
              local.get 7
              i32.load offset=2080
              local.tee 2
              i32.eqz
              br_if 0 (;@5;)
              local.get 2
              i32.const -1
              i32.atomic.rmw.add
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 2
              call $free
            end
            local.get 7
            i32.const 2084
            i32.add
            local.tee 2
            local.get 9
            i32.const 0
            local.get 7
            i32.const 2108
            i32.add
            local.tee 8
            local.get 6
            i32.const 0
            call $via_image_encode_to_bytes_1143
            drop
            local.get 2
            call $fn_211
            drop
            local.get 8
            call $fn_211
            drop
          end
          local.get 1
          v128.load offset=80 align=4
          local.tee 31
          local.get 1
          v128.load offset=24 align=4
          local.tee 32
          i8x16.shuffle 12 13 14 15 24 25 26 27 28 29 30 31 8 9 10 11
          local.tee 30
          local.get 1
          f32.load offset=4
          local.tee 53
          f32x4.splat
          local.get 32
          i8x16.shuffle 0 1 2 3 16 17 18 19 20 21 22 23 0 1 2 3
          local.get 1
          f32.load
          local.tee 54
          f32x4.replace_lane 3
          local.tee 40
          f32x4.sub
          local.tee 41
          local.get 31
          local.get 1
          v128.load offset=40 align=4
          local.tee 42
          i8x16.shuffle 4 5 6 7 16 17 18 19 20 21 22 23 0 1 2 3
          local.tee 43
          local.get 30
          local.get 30
          f32x4.add
          f32x4.sub
          local.get 40
          f32x4.add
          v128.const i32x4 0x40400000 0x40400000 0x40400000 0x40400000
          f32x4.mul
          local.tee 31
          local.get 31
          f32x4.add
          local.tee 34
          local.get 30
          i8x16.shuffle 0 1 2 3 12 13 14 15 0 1 2 3 0 1 2 3
          local.get 31
          local.get 30
          i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
          local.tee 32
          f32.const 0x1p+0 (;=1;)
          f32x4.replace_lane 0
          local.get 32
          local.get 10
          f32.convert_i32_u
          f32x4.replace_lane 0
          f32x4.div
          local.tee 32
          i8x16.shuffle 16 17 18 19 4 5 6 7 0 1 2 3 0 1 2 3
          local.get 32
          local.get 30
          i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
          local.tee 35
          i8x16.shuffle 16 17 18 19 20 21 22 23 0 1 2 3 4 5 6 7
          local.tee 36
          i8x16.shuffle 0 1 2 3 4 5 6 7 8 9 10 11 16 17 18 19
          v128.const i32x4 0x40400000 0x40400000 0x40400000 0x40400000
          local.get 36
          i8x16.shuffle 0 1 2 3 4 5 6 7 8 9 10 11 16 17 18 19
          f32x4.mul
          local.tee 33
          local.get 30
          i8x16.shuffle 12 13 14 15 12 13 14 15 12 13 14 15 12 13 14 15
          local.tee 38
          local.get 34
          f32x4.mul
          local.get 32
          f32x4.extract_lane 0
          local.tee 65
          local.get 33
          f32x4.extract_lane 3
          f32.mul
          f32x4.splat
          local.tee 39
          local.get 30
          local.get 43
          f32x4.sub
          v128.const i32x4 0x40400000 0x40400000 0x40400000 0x40400000
          f32x4.mul
          local.get 1
          f32.load offset=76
          local.tee 55
          f32x4.splat
          local.get 42
          i8x16.shuffle 0 1 2 3 24 25 26 27 28 29 30 31 0 1 2 3
          local.get 1
          f32.load offset=72
          local.tee 56
          f32x4.replace_lane 3
          f32x4.add
          local.get 40
          f32x4.sub
          local.tee 30
          v128.const i32x4 0x40c00000 0x40c00000 0x40c00000 0x40c00000
          f32x4.mul
          f32x4.mul
          local.tee 37
          f32x4.add
          local.set 42
          local.get 35
          local.get 41
          v128.const i32x4 0x40400000 0x40400000 0x40400000 0x40400000
          f32x4.mul
          local.tee 35
          f32x4.mul
          local.get 38
          local.get 31
          f32x4.mul
          local.get 39
          local.get 30
          f32x4.mul
          f32x4.add
          local.tee 30
          f32x4.add
          local.set 41
          local.get 33
          local.get 36
          f32x4.mul
          local.get 30
          local.get 37
          i8x16.shuffle 0 1 2 3 4 5 6 7 8 9 10 11 28 29 30 31
          f32x4.add
          local.set 43
          local.get 33
          local.get 30
          i8x16.shuffle 0 1 2 3 12 13 14 15 0 1 2 3 0 1 2 3
          local.get 32
          i8x16.shuffle 4 5 6 7 4 5 6 7 4 5 6 7 16 17 18 19
          local.get 34
          local.get 35
          i8x16.shuffle 0 1 2 3 4 5 6 7 8 9 10 11 28 29 30 31
          f32x4.mul
          local.get 37
          local.get 30
          i8x16.shuffle 0 1 2 3 4 5 6 7 8 9 10 11 28 29 30 31
          f32x4.add
          local.set 35
          f32.const 0x1p+0 (;=1;)
          local.get 13
          f32.convert_i32_u
          f32.div
          local.tee 57
          local.get 1
          f32.load offset=12
          local.tee 44
          local.get 53
          f32.sub
          f32.const 0x1.8p+1 (;=3;)
          f32.mul
          f32.mul
          local.get 57
          local.get 57
          f32.mul
          local.tee 46
          local.get 1
          f32.load offset=20
          local.tee 45
          local.get 44
          local.get 44
          f32.add
          f32.sub
          local.get 53
          f32.add
          f32.const 0x1.8p+1 (;=3;)
          f32.mul
          local.tee 50
          f32.mul
          local.get 57
          local.get 46
          f32.mul
          local.tee 48
          local.get 44
          local.get 45
          f32.sub
          f32.const 0x1.8p+1 (;=3;)
          f32.mul
          local.get 1
          f32.load offset=28
          local.tee 66
          f32.add
          local.get 53
          f32.sub
          local.tee 51
          f32.mul
          f32.add
          f32.add
          local.set 61
          local.get 57
          local.get 1
          f32.load offset=8
          local.tee 44
          local.get 54
          f32.sub
          f32.const 0x1.8p+1 (;=3;)
          f32.mul
          f32.mul
          local.get 46
          local.get 1
          f32.load offset=16
          local.tee 49
          local.get 44
          local.get 44
          f32.add
          f32.sub
          local.get 54
          f32.add
          f32.const 0x1.8p+1 (;=3;)
          f32.mul
          local.tee 45
          f32.mul
          local.get 48
          local.get 44
          local.get 49
          f32.sub
          f32.const 0x1.8p+1 (;=3;)
          f32.mul
          local.get 1
          f32.load offset=24
          local.tee 67
          f32.add
          local.get 54
          f32.sub
          local.tee 49
          f32.mul
          f32.add
          f32.add
          local.set 44
          local.get 46
          local.get 50
          local.get 50
          f32.add
          f32.mul
          local.get 48
          local.get 51
          f32.const 0x1.8p+2 (;=6;)
          f32.mul
          f32.mul
          local.tee 68
          f32.add
          local.set 62
          local.get 46
          local.get 45
          local.get 45
          f32.add
          f32.mul
          local.get 48
          local.get 49
          f32.const 0x1.8p+2 (;=6;)
          f32.mul
          f32.mul
          local.tee 69
          f32.add
          local.set 50
          local.get 57
          local.get 1
          f32.load offset=68
          local.tee 45
          local.get 55
          f32.sub
          f32.const 0x1.8p+1 (;=3;)
          f32.mul
          f32.mul
          local.get 46
          local.get 1
          f32.load offset=60
          local.tee 49
          local.get 45
          local.get 45
          f32.add
          f32.sub
          local.get 55
          f32.add
          f32.const 0x1.8p+1 (;=3;)
          f32.mul
          local.tee 51
          f32.mul
          local.get 48
          local.get 1
          f32.load offset=52
          local.tee 70
          local.get 45
          local.get 49
          f32.sub
          f32.const 0x1.8p+1 (;=3;)
          f32.mul
          f32.add
          local.get 55
          f32.sub
          local.tee 59
          f32.mul
          f32.add
          f32.add
          local.set 63
          local.get 57
          local.get 1
          f32.load offset=64
          local.tee 45
          local.get 56
          f32.sub
          f32.const 0x1.8p+1 (;=3;)
          f32.mul
          f32.mul
          local.get 46
          local.get 1
          f32.load offset=56
          local.tee 60
          local.get 45
          local.get 45
          f32.add
          f32.sub
          local.get 56
          f32.add
          f32.const 0x1.8p+1 (;=3;)
          f32.mul
          local.tee 49
          f32.mul
          local.get 48
          local.get 1
          f32.load offset=48
          local.tee 71
          local.get 45
          local.get 60
          f32.sub
          f32.const 0x1.8p+1 (;=3;)
          f32.mul
          f32.add
          local.get 56
          f32.sub
          local.tee 60
          f32.mul
          f32.add
          f32.add
          local.set 45
          local.get 46
          local.get 51
          local.get 51
          f32.add
          f32.mul
          local.get 48
          local.get 59
          f32.const 0x1.8p+2 (;=6;)
          f32.mul
          f32.mul
          local.tee 72
          f32.add
          local.set 64
          local.get 46
          local.get 49
          local.get 49
          f32.add
          f32.mul
          local.get 48
          local.get 60
          f32.const 0x1.8p+2 (;=6;)
          f32.mul
          f32.mul
          local.tee 73
          f32.add
          local.set 51
          local.get 10
          i32.const 1
          i32.add
          local.set 22
          i32.const 0
          local.set 2
          local.get 55
          local.set 49
          local.get 56
          local.set 46
          local.get 53
          local.set 59
          local.get 54
          local.set 48
          loop  ;; label = @4
            local.get 70
            local.get 47
            f32.mul
            f32.const 0x1p+0 (;=1;)
            local.get 47
            f32.sub
            local.tee 52
            local.get 55
            f32.mul
            f32.add
            local.set 74
            local.get 47
            local.get 66
            f32.mul
            local.get 52
            local.get 53
            f32.mul
            f32.add
            local.set 75
            local.get 71
            local.get 47
            f32.mul
            local.get 52
            local.get 56
            f32.mul
            f32.add
            local.set 76
            local.get 47
            local.get 67
            f32.mul
            local.get 52
            local.get 54
            f32.mul
            f32.add
            local.set 77
            local.get 2
            local.get 10
            i32.mul
            local.set 25
            local.get 69
            local.get 50
            f32.add
            local.get 50
            local.get 44
            f32.add
            local.get 44
            local.get 48
            f32.add
            local.get 73
            local.get 51
            f32.add
            local.get 51
            local.get 45
            f32.add
            local.get 45
            local.get 46
            f32.add
            local.get 2
            local.get 22
            i32.mul
            local.tee 26
            i32.const 1
            i32.add
            local.set 27
            local.get 2
            i32.const 1
            i32.add
            local.tee 8
            local.get 22
            i32.mul
            local.tee 28
            i32.const 1
            i32.add
            local.set 29
            local.get 52
            f32x4.splat
            local.set 38
            local.get 47
            f32x4.splat
            local.set 39
            i32.const 0
            local.set 6
            f32.const 0x0p+0 (;=0;)
            local.set 44
            local.get 40
            local.set 32
            local.get 41
            local.set 30
            local.get 43
            local.set 33
            local.get 35
            local.set 31
            local.get 42
            local.set 36
            loop  ;; label = @5
              local.get 23
              local.get 6
              local.tee 1
              local.get 26
              i32.add
              local.tee 19
              i32.const 3
              i32.shl
              local.tee 6
              i32.add
              local.tee 20
              local.get 47
              local.get 32
              f32x4.extract_lane 2
              f32.mul
              local.get 52
              local.get 32
              f32x4.extract_lane 0
              f32.mul
              f32.add
              local.get 49
              local.get 44
              f32.mul
              local.get 59
              f32.const 0x1p+0 (;=1;)
              local.get 44
              f32.sub
              local.tee 58
              f32.mul
              f32.add
              f32.add
              local.get 74
              local.get 44
              f32.mul
              local.get 75
              local.get 58
              f32.mul
              f32.add
              f32.sub
              f32.store offset=4
              local.get 20
              local.get 47
              local.get 32
              f32x4.extract_lane 1
              f32.mul
              local.get 52
              local.get 32
              f32x4.extract_lane 3
              f32.mul
              f32.add
              local.get 44
              local.get 46
              f32.mul
              local.get 58
              local.get 48
              f32.mul
              f32.add
              f32.add
              local.get 76
              local.get 44
              f32.mul
              local.get 77
              local.get 58
              f32.mul
              f32.add
              f32.sub
              f32.store
              local.get 9
              if  ;; label = @6
                local.get 16
                local.get 19
                i32.const 4
                i32.shl
                i32.add
                local.get 58
                f32x4.splat
                local.get 38
                local.get 9
                v128.load align=1
                f32x4.mul
                local.get 39
                local.get 9
                v128.load offset=16 align=1
                f32x4.mul
                f32x4.add
                f32x4.mul
                local.get 44
                f32x4.splat
                local.get 38
                local.get 9
                v128.load offset=48 align=1
                f32x4.mul
                local.get 39
                local.get 9
                v128.load offset=32 align=1
                f32x4.mul
                f32x4.add
                f32x4.mul
                f32x4.add
                v128.store align=1
              end
              local.get 21
              if  ;; label = @6
                local.get 3
                f32.load
                local.set 80
                local.get 3
                f32.load offset=8
                local.set 81
                local.get 3
                f32.load offset=24
                local.set 82
                local.get 3
                f32.load offset=16
                local.set 83
                local.get 6
                local.get 21
                i32.add
                local.tee 6
                local.get 58
                local.get 52
                local.get 3
                f32.load offset=4
                f32.mul
                local.get 47
                local.get 3
                f32.load offset=12
                f32.mul
                f32.add
                f32.mul
                local.get 44
                local.get 52
                local.get 3
                f32.load offset=28
                f32.mul
                local.get 47
                local.get 3
                f32.load offset=20
                f32.mul
                f32.add
                f32.mul
                f32.add
                f32.store offset=4
                local.get 6
                local.get 58
                local.get 52
                local.get 80
                f32.mul
                local.get 47
                local.get 81
                f32.mul
                f32.add
                f32.mul
                local.get 44
                local.get 52
                local.get 82
                f32.mul
                local.get 47
                local.get 83
                f32.mul
                f32.add
                f32.mul
                f32.add
                f32.store
              end
              local.get 31
              local.set 34
              local.get 30
              local.set 31
              block  ;; label = @6
                local.get 2
                local.get 13
                i32.ge_s
                br_if 0 (;@6;)
                local.get 1
                local.get 10
                i32.ge_s
                br_if 0 (;@6;)
                local.get 24
                local.get 1
                local.get 25
                i32.add
                i32.const 12
                i32.mul
                i32.add
                local.tee 6
                local.get 19
                i32.store16
                local.get 6
                local.get 1
                local.get 28
                i32.add
                i32.store16 offset=10
                local.get 6
                local.get 1
                local.get 29
                i32.add
                local.tee 20
                i32.store16 offset=8
                local.get 6
                local.get 19
                i32.store16 offset=6
                local.get 6
                local.get 20
                i32.store16 offset=4
                local.get 6
                local.get 1
                local.get 27
                i32.add
                i32.store16 offset=2
              end
              local.get 33
              local.get 34
              f32x4.add
              local.set 30
              local.get 31
              local.get 32
              f32x4.add
              local.set 32
              local.get 36
              local.get 37
              local.get 31
              i8x16.shuffle 0 1 2 3 4 5 6 7 8 9 10 11 28 29 30 31
              f32x4.add
              local.set 31
              local.get 37
              local.get 34
              local.get 33
              i8x16.shuffle 0 1 2 3 4 5 6 7 8 9 10 11 28 29 30 31
              f32x4.add
              local.set 36
              local.get 34
              local.get 37
              i8x16.shuffle 0 1 2 3 4 5 6 7 8 9 10 11 28 29 30 31
              local.get 33
              f32x4.add
              local.set 33
              f32.const 0x1p+0 (;=1;)
              local.get 65
              local.get 44
              f32.add
              local.tee 44
              local.get 44
              f32.const 0x1p+0 (;=1;)
              f32.gt
              select
              local.tee 44
              f32.const 0x0p+0 (;=0;)
              local.get 44
              f32.const 0x0p+0 (;=0;)
              f32.gt
              select
              local.set 44
              local.get 1
              i32.const 1
              i32.add
              local.set 6
              local.get 1
              local.get 10
              i32.ne
              br_if 0 (;@5;)
            end
            f32.const 0x1p+0 (;=1;)
            local.get 57
            local.get 47
            f32.add
            local.tee 46
            local.get 46
            f32.const 0x1p+0 (;=1;)
            f32.gt
            select
            local.tee 46
            f32.const 0x0p+0 (;=0;)
            local.get 46
            f32.const 0x0p+0 (;=0;)
            f32.gt
            select
            local.set 47
            local.get 61
            local.get 59
            f32.add
            local.set 59
            local.get 63
            local.get 49
            f32.add
            local.set 49
            local.get 2
            local.get 13
            i32.eq
            local.set 1
            local.get 8
            local.set 2
            local.set 46
            local.get 64
            local.get 63
            f32.add
            local.set 63
            local.set 45
            local.get 72
            local.get 64
            f32.add
            local.set 64
            local.set 51
            local.set 48
            local.get 62
            local.get 61
            f32.add
            local.set 61
            local.set 44
            local.get 68
            local.get 62
            f32.add
            local.set 62
            local.set 50
            local.get 1
            i32.eqz
            br_if 0 (;@4;)
          end
          local.get 16
          if  ;; label = @4
            local.get 11
            i32.load
            local.tee 1
            if (result i32)  ;; label = @5
              local.get 1
              i32.load offset=20
            else
              i32.const 0
            end
            local.set 2
            local.get 14
            if  ;; label = @5
              local.get 14
              i32.const 1
              i32.atomic.rmw.add
              drop
            end
            local.get 7
            local.get 14
            i32.store offset=2104
            local.get 7
            i32.const 2108
            i32.add
            local.get 15
            i32.const 1
            i32.const 18
            i32.const 2
            local.get 7
            i32.const 2104
            i32.add
            call $fn_752
            block  ;; label = @5
              local.get 7
              i32.load offset=2104
              local.tee 1
              i32.eqz
              br_if 0 (;@5;)
              local.get 1
              i32.const -1
              i32.atomic.rmw.add
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 1
              call $free
            end
            local.get 7
            i32.const 2080
            i32.add
            local.tee 1
            call $fn_414
            local.get 7
            i32.const 2084
            i32.add
            local.get 15
            i32.const 1
            i32.const 6
            i32.const 3
            local.get 1
            call $fn_752
            block  ;; label = @5
              local.get 7
              i32.load offset=2080
              local.tee 1
              i32.eqz
              br_if 0 (;@5;)
              local.get 1
              i32.const -1
              i32.atomic.rmw.add
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 1
              call $free
            end
            local.get 7
            i32.const 2084
            i32.add
            local.tee 1
            local.get 2
            i32.const 0
            local.get 7
            i32.const 2108
            i32.add
            local.tee 2
            local.get 16
            i32.const 0
            call $via_image_encode_to_bytes_1143
            drop
            local.get 1
            call $fn_211
            drop
            local.get 2
            call $fn_211
            drop
          end
          local.get 17
          local.get 11
          call $via_vertices_make_2664
          local.get 11
          i32.load offset=4
          local.set 1
          local.get 11
          i32.const 0
          i32.store offset=4
          local.get 1
          if  ;; label = @4
            local.get 1
            call $free
          end
          block  ;; label = @4
            local.get 11
            i32.load
            local.tee 1
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            i32.const -1
            i32.atomic.rmw.add
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 1
            call $free
          end
          local.get 18
          call $fn_280
          drop
        end
        local.get 7
        i32.const 2128
        i32.add
        global.set 0
        br 1 (;@1;)
      end
      call $fn_225
      unreachable
    end
    block  ;; label = @1
      local.get 12
      i32.load offset=4
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      i32.load
      local.set 2
      local.get 4
      i32.const 0
      i32.store
      local.get 12
      local.get 2
      i32.store
      local.get 0
      local.get 1
      local.get 12
      local.get 5
      i32.const 0
      local.get 0
      i32.load
      i32.load offset=176
      call_indirect (type 9)
      block  ;; label = @2
        local.get 12
        i32.load
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        local.get 0
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      local.get 12
      i32.load offset=4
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
    local.get 12
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 9582
  ;; Public source: SkDevice::drawDRRect(SkRRect const&, SkRRect const&, SkPaint const&) | src/core/SkDevice.cpp | match: exact
  ;; Initial table slot: 2996
  (func $fn_9582 (type 6) (param i32 i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 416
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    i32.const 8
    i32.add
    call $fn_399
    local.tee 5
    local.get 1
    i32.const 0
    i32.const 6
    call $fn_1376
    drop
    local.get 5
    local.get 2
    i32.const 0
    i32.const 6
    call $fn_1376
    drop
    local.get 5
    i32.const 257
    i32.store16 offset=388
    local.get 4
    local.get 5
    i32.const 0
    call $fn_391
    local.get 0
    local.get 4
    local.get 3
    local.get 0
    i32.load
    i32.load offset=156
    call_indirect (type 4)
    local.get 4
    call $fn_217
    drop
    local.get 5
    call $fn_345
    drop
    local.get 4
    i32.const 416
    i32.add
    global.set 0)
  ;; Function 9583
  ;; Initial table slot: 2994
  (func $fn_9583 (type 4) (param i32 i32 i32)
    (local f32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 432
    i32.sub
    local.tee 4
    global.set 0
    local.get 0
    i32.load offset=272
    local.tee 6
    i32.const 128
    i32.and
    if  ;; label = @1
      local.get 0
      local.get 0
      i32.const 236
      i32.add
      call $fn_252
      local.tee 6
      i32.store offset=272
    end
    block (result i32)  ;; label = @1
      i32.const 1
      local.get 2
      i32.load offset=48
      local.tee 7
      i32.const 192
      i32.and
      br_if 0 (;@1;)
      drop
      i32.const 1
      local.get 2
      i32.load offset=8
      br_if 0 (;@1;)
      drop
      local.get 2
      i32.load
      i32.const 0
      i32.ne
    end
    local.set 8
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 7
          i32.const 1
          i32.and
          if  ;; label = @4
            local.get 0
            f32.load offset=244
            local.tee 3
            local.get 3
            f64.promote_f32
            f64.const 0x1p-1 (;=0.5;)
            f64.add
            f64.floor
            f32.demote_f64
            local.tee 3
            f32.const 0x1.fffffep+30 (;=2.14748e+09;)
            local.get 3
            f32.const 0x1.fffffep+30 (;=2.14748e+09;)
            f32.lt
            select
            local.tee 3
            f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
            local.get 3
            f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
            f32.gt
            select
            i32.trunc_sat_f32_s
            f32.convert_i32_s
            f32.ne
            br_if 1 (;@3;)
            local.get 0
            f32.load offset=256
            local.tee 3
            local.get 3
            f64.promote_f32
            f64.const 0x1p-1 (;=0.5;)
            f64.add
            f64.floor
            f32.demote_f64
            local.tee 3
            f32.const 0x1.fffffep+30 (;=2.14748e+09;)
            local.get 3
            f32.const 0x1.fffffep+30 (;=2.14748e+09;)
            f32.lt
            select
            local.tee 3
            f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
            local.get 3
            f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
            f32.gt
            select
            i32.trunc_sat_f32_s
            f32.convert_i32_s
            f32.ne
            local.set 5
          end
          local.get 6
          i32.const 14
          i32.and
          local.get 8
          i32.or
          br_if 0 (;@3;)
          local.get 5
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 1
        local.get 4
        i32.const 24
        i32.add
        call $fn_399
        local.tee 1
        call $fn_3589
        local.get 1
        i32.const 1
        i32.store8 offset=389
        local.get 4
        local.get 1
        i32.const 0
        call $fn_391
        local.get 0
        local.get 4
        local.get 2
        local.get 0
        i32.load
        i32.load offset=156
        call_indirect (type 4)
        local.get 4
        call $fn_217
        drop
        local.get 1
        call $fn_345
        drop
        br 1 (;@1;)
      end
      local.get 4
      i32.const 24
      i32.add
      local.get 1
      call $fn_2055
      local.tee 1
      i32.load8_u offset=24
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 4
        local.get 1
        v128.load offset=8 align=4
        f32x4.convert_i32x4_s
        v128.store
        local.get 0
        local.get 4
        local.get 2
        local.get 0
        i32.load
        i32.load offset=132
        call_indirect (type 4)
        local.get 1
        call $fn_1763
        local.get 1
        i32.load8_u offset=24
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 4
    i32.const 432
    i32.add
    global.set 0)
  ;; Function 9584
  ;; Initial table slot: 2976
  (func $fn_9584 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 v128 v128 f32 f32)
    global.get 0
    i32.const 128
    i32.sub
    local.tee 7
    global.set 0
    local.get 1
    i32.load
    local.tee 1
    i32.load offset=40
    if  ;; label = @1
      local.get 2
      i32.load
      local.set 2
      local.get 0
      i32.load offset=4
      local.set 0
      block  ;; label = @2
        local.get 6
        i32.load8_u
        i32.const 1
        i32.and
        if  ;; label = @3
          local.get 7
          i32.const 361424
          v128.load align=4
          v128.store offset=112 align=8
          local.get 7
          i32.const 361408
          v128.load align=4
          v128.store offset=96 align=8
          local.get 7
          i32.const 361392
          v128.load align=4
          v128.store offset=80 align=8
          local.get 7
          i32.const 361376
          v128.load align=4
          v128.store offset=64 align=8
          br 1 (;@2;)
        end
        local.get 5
        f32.load
        local.set 10
        local.get 4
        f32.load
        local.set 11
        local.get 7
        i32.const 1065353216
        i32.store
        local.get 7
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=4 align=4
        local.get 7
        i32.const 1065353216
        i32.store offset=20
        local.get 7
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=24 align=4
        local.get 7
        i64.const 4575657221408423936
        i64.store offset=56 align=4
        local.get 7
        local.get 10
        f32.store offset=52
        local.get 7
        local.get 11
        f32.store offset=48
        local.get 7
        i64.const 1065353216
        i64.store offset=40 align=4
        local.get 7
        i32.const -64
        i32.sub
        local.get 0
        i32.const 44
        i32.add
        local.get 7
        call $fn_700
      end
      local.get 0
      local.get 7
      v128.load offset=64 align=8
      v128.store offset=44 align=4
      local.get 0
      local.get 7
      v128.load offset=80 align=8
      v128.store offset=60 align=4
      local.get 0
      local.get 7
      v128.load offset=112 align=8
      v128.store offset=92 align=4
      local.get 0
      local.get 7
      v128.load offset=96 align=8
      v128.store offset=76 align=4
      local.get 0
      i32.const 1
      i32.store8 offset=276
      local.get 0
      v128.load offset=236 align=4
      local.set 8
      local.get 0
      local.get 0
      f32.load offset=44
      f32.store offset=236
      local.get 0
      local.get 0
      f32.load offset=48
      f32.store offset=248
      local.get 0
      v128.load offset=252 align=4
      local.set 9
      local.get 0
      local.get 0
      f32.load offset=56
      f32.store offset=260
      local.get 0
      local.get 0
      f32.load offset=60
      f32.store offset=240
      local.get 0
      local.get 0
      f32.load offset=92
      f32.store offset=244
      local.get 0
      local.get 0
      f32.load offset=64
      f32.store offset=252
      local.get 0
      local.get 0
      f32.load offset=96
      f32.store offset=256
      local.get 0
      local.get 0
      f32.load offset=72
      f32.store offset=264
      local.get 0
      f32.load offset=268
      local.set 10
      local.get 0
      local.get 0
      f32.load offset=104
      f32.store offset=268
      local.get 0
      i32.const 128
      i32.store offset=272
      local.get 7
      i32.const -64
      i32.sub
      local.tee 4
      local.get 2
      call $fn_821
      local.get 0
      local.get 1
      local.get 4
      local.get 3
      i32.const 1
      local.get 0
      i32.load
      i32.load offset=176
      call_indirect (type 9)
      block  ;; label = @2
        local.get 7
        i32.load offset=64
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 1
        local.get 1
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      local.get 0
      i32.const 1
      i32.store8 offset=276
      local.get 0
      i32.const 128
      i32.store offset=272
      local.get 0
      local.get 10
      f32.store offset=268
      local.get 0
      local.get 9
      v128.store offset=252 align=4
      local.get 0
      local.get 8
      v128.store offset=236 align=4
      local.get 0
      local.get 10
      f32.store offset=104
      local.get 0
      i32.const 0
      i32.store offset=100
      local.get 0
      v128.const i32x4 0x00000000 0x00000000 0x3f800000 0x00000000
      v128.store offset=76 align=4
      local.get 0
      i32.const 0
      i32.store offset=68
      local.get 0
      i32.const 0
      i32.store offset=52
      local.get 0
      local.get 9
      f32x4.extract_lane 1
      f32.store offset=96
      local.get 0
      local.get 8
      f32x4.extract_lane 2
      f32.store offset=92
      local.get 0
      local.get 9
      f32x4.extract_lane 3
      f32.store offset=72
      local.get 0
      local.get 9
      f32x4.extract_lane 0
      f32.store offset=64
      local.get 0
      local.get 8
      f32x4.extract_lane 1
      f32.store offset=60
      local.get 0
      local.get 9
      f32x4.extract_lane 2
      f32.store offset=56
      local.get 0
      local.get 8
      f32x4.extract_lane 3
      f32.store offset=48
      local.get 0
      local.get 8
      f32x4.extract_lane 0
      f32.store offset=44
    end
    local.get 7
    i32.const 128
    i32.add
    global.set 0)
  ;; Function 9585
  ;; Initial table slot: 2973
  (func $fn_9585 (type 2) (param i32 i32)
    local.get 1
    local.get 0
    i32.load offset=4
    i32.store offset=4
    local.get 1
    i32.const 937924
    i32.store)
  ;; Function 9586
  ;; Initial table slot: 2972
  (func $fn_9586 (type 1) (param i32) (result i32)
    (local i32)
    i32.const 8
    call $allocate_or_abort_207
    local.tee 1
    local.get 0
    i32.load offset=4
    i32.store offset=4
    local.get 1
    i32.const 937924
    i32.store
    local.get 1)
  ;; Function 9587
  ;; Initial table slot: 2969
  (func $fn_9587 (type 0) (param i32)
    local.get 0
    i32.load offset=12
    i32.const 2958
    i32.const 0
    call $fn_1207
    drop)
  ;; Function 9588
  ;; Initial table slot: 2968
  (func $fn_9588 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.load offset=12
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=12
    local.get 0
    i32.const 937900
    i32.store
    local.get 1
    if  ;; label = @1
      local.get 1
      call $free
    end
    local.get 0
    call $free)
  ;; Function 9589
  ;; Initial table slot: 2967
  (func $fn_9589 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=12
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=12
    local.get 0
    i32.const 937900
    i32.store
    local.get 1
    if  ;; label = @1
      local.get 1
      call $free
    end
    local.get 0)
  ;; Function 9590
  ;; Public source: (anonymous namespace)::CachedTessellationsRec::getCategory() const | src/utils/SkShadowUtils.cpp | match: exact
  ;; Initial table slot: 2965
  (func $fn_9590 (type 1) (param i32) (result i32)
    i32.const 35123)
  ;; Function 9591
  ;; Initial table slot: 2964
  (func $fn_9591 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=16
    local.tee 0
    i32.load offset=604
    local.get 0
    i32.load offset=252
    i32.add)
  ;; Function 9592
  ;; Initial table slot: 2962
  (func $fn_9592 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.const 937860
    i32.store
    block  ;; label = @1
      local.get 0
      i32.load offset=16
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
    i32.load offset=12
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=12
    local.get 1
    if  ;; label = @1
      local.get 1
      call $free
    end
    local.get 0
    call $free)
  ;; Function 9593
  ;; Initial table slot: 2961
  (func $fn_9593 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 937860
    i32.store
    block  ;; label = @1
      local.get 0
      i32.load offset=16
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
    i32.load offset=12
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=12
    local.get 1
    if  ;; label = @1
      local.get 1
      call $free
    end
    local.get 0)
  ;; Function 9594
  ;; Public source: (anonymous namespace)::CachedTessellations::~CachedTessellations() | match: likely
  ;; Initial table slot: 2960
  (func $fn_9594 (type 0) (param i32)
    local.get 0
    call $fn_5230
    call $free)
  ;; Function 9595
  ;; Initial table slot: 2957
  (func $fn_9595 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 f32 f32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 8
    global.set 0
    local.get 0
    i32.load offset=16
    i32.const 264
    i32.add
    local.set 9
    local.get 1
    i32.load
    local.set 3
    local.get 1
    i32.load offset=20
    local.set 4
    block  ;; label = @1
      loop  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 9
            local.get 5
            i32.const 84
            i32.mul
            i32.add
            local.tee 2
            f32.load offset=16
            local.get 4
            f32.load offset=16
            f32.ne
            br_if 0 (;@4;)
            local.get 2
            f32.load offset=28
            local.get 4
            f32.load offset=28
            f32.ne
            br_if 0 (;@4;)
            local.get 2
            f32.load offset=32
            local.get 4
            f32.load offset=32
            f32.ne
            br_if 0 (;@4;)
            local.get 2
            i32.load offset=36
            local.tee 6
            local.get 4
            i32.load offset=36
            i32.ne
            br_if 0 (;@4;)
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 6
                      br_table 3 (;@6;) 0 (;@9;) 3 (;@6;) 1 (;@8;) 1 (;@8;) 2 (;@7;)
                    end
                    local.get 2
                    f32.load
                    local.get 4
                    f32.load
                    f32.ne
                    br_if 4 (;@4;)
                    local.get 2
                    f32.load offset=4
                    local.get 4
                    f32.load offset=4
                    f32.ne
                    br_if 4 (;@4;)
                    local.get 1
                    i64.const 0
                    i64.store offset=8 align=4
                    br 3 (;@5;)
                  end
                  local.get 2
                  f32.load
                  local.set 10
                  local.get 4
                  f32.load
                  local.set 11
                  local.get 1
                  local.get 4
                  f32.load offset=4
                  local.get 2
                  f32.load offset=4
                  f32.sub
                  f32.store offset=12
                  local.get 1
                  local.get 11
                  local.get 10
                  f32.sub
                  f32.store offset=8
                  br 2 (;@5;)
                end
                local.get 8
                i32.const 146
                i32.store offset=4
                local.get 8
                i32.const 43285
                i32.store
                i32.const 123704
                local.get 8
                call $fn_231
                unreachable
              end
              local.get 1
              local.get 4
              i64.load align=4
              i64.store offset=8 align=4
            end
            local.get 3
            i32.load offset=36
            local.tee 6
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
              f32.load offset=32
              f32.const 0x1p+0 (;=1;)
              f32.ne
              select
              local.get 3
              f32.load offset=28
              f32.const 0x0p+0 (;=0;)
              f32.ne
              select
              local.get 3
              f32.load offset=24
              f32.const 0x0p+0 (;=0;)
              f32.ne
              select
              local.tee 6
              i32.store offset=36
            end
            local.get 2
            i32.const 44
            i32.add
            local.set 7
            block  ;; label = @5
              block  ;; label = @6
                local.get 6
                i32.const 8
                i32.and
                i32.eqz
                if  ;; label = @7
                  local.get 2
                  i32.load offset=80
                  local.tee 6
                  i32.const 192
                  i32.and
                  i32.const 128
                  i32.eq
                  if  ;; label = @8
                    local.get 2
                    i32.const 15
                    i32.const 15
                    i32.const 15
                    i32.const 192
                    local.get 7
                    f32.load offset=32
                    f32.const 0x1p+0 (;=1;)
                    f32.ne
                    select
                    local.get 7
                    f32.load offset=28
                    f32.const 0x0p+0 (;=0;)
                    f32.ne
                    select
                    local.get 7
                    f32.load offset=24
                    f32.const 0x0p+0 (;=0;)
                    f32.ne
                    select
                    local.tee 6
                    i32.store offset=80
                  end
                  local.get 6
                  i32.const 8
                  i32.and
                  i32.eqz
                  br_if 1 (;@6;)
                end
                local.get 3
                local.get 7
                call $fn_590
                br_if 1 (;@5;)
                br 2 (;@4;)
              end
              local.get 3
              f32.load
              local.get 7
              f32.load
              f32.ne
              br_if 1 (;@4;)
              local.get 3
              f32.load offset=4
              local.get 2
              f32.load offset=48
              f32.ne
              br_if 1 (;@4;)
              local.get 3
              f32.load offset=16
              local.get 2
              f32.load offset=60
              f32.ne
              br_if 1 (;@4;)
              local.get 3
              f32.load offset=12
              local.get 2
              f32.load offset=56
              f32.ne
              br_if 1 (;@4;)
            end
            local.get 2
            i32.load offset=40
            local.tee 5
            i32.eqz
            br_if 1 (;@3;)
            local.get 5
            i32.const 1
            i32.atomic.rmw.add
            drop
            br 3 (;@1;)
          end
          local.get 5
          i32.const 1
          i32.add
          local.tee 5
          i32.const 4
          i32.ne
          br_if 1 (;@2;)
        end
      end
      i32.const 0
      local.set 5
    end
    local.get 1
    i32.load offset=4
    local.set 2
    local.get 1
    local.get 5
    i32.store offset=4
    local.get 2
    if  ;; label = @1
      local.get 2
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 2
        call $free
      end
      local.get 1
      i32.load offset=4
      local.set 5
    end
    block  ;; label = @1
      local.get 5
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=16
      local.tee 2
      if  ;; label = @2
        local.get 2
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
      end
      local.get 1
      i32.load offset=16
      local.set 0
      local.get 1
      local.get 2
      i32.store offset=16
      local.get 0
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
    local.get 8
    i32.const 16
    i32.add
    global.set 0
    local.get 5
    i32.const 0
    i32.ne)
  ;; Function 9596
  ;; Initial table slot: 2956
  (func $fn_9596 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    local.get 1
    i32.load
    local.set 2
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=16
          local.tee 3
          f32.load offset=8
          local.get 1
          i32.load offset=20
          local.tee 6
          f32.load
          f32.ne
          br_if 0 (;@3;)
          local.get 3
          i32.load8_u offset=12
          local.get 6
          i32.load8_u offset=4
          i32.ne
          br_if 0 (;@3;)
          local.get 1
          local.get 6
          i64.load offset=8 align=4
          i64.store offset=8 align=4
          local.get 2
          i32.load offset=36
          local.tee 4
          i32.const 192
          i32.and
          i32.const 128
          i32.eq
          if  ;; label = @4
            local.get 2
            i32.const 15
            i32.const 15
            i32.const 15
            i32.const 192
            local.get 2
            f32.load offset=32
            f32.const 0x1p+0 (;=1;)
            f32.ne
            select
            local.get 2
            f32.load offset=28
            f32.const 0x0p+0 (;=0;)
            f32.ne
            select
            local.get 2
            f32.load offset=24
            f32.const 0x0p+0 (;=0;)
            f32.ne
            select
            local.tee 4
            i32.store offset=36
          end
          local.get 3
          i32.const 8
          i32.add
          local.set 7
          local.get 3
          i32.const 28
          i32.add
          local.set 5
          block  ;; label = @4
            local.get 4
            i32.const 8
            i32.and
            i32.eqz
            if  ;; label = @5
              local.get 3
              i32.load offset=64
              local.tee 4
              i32.const 192
              i32.and
              i32.const 128
              i32.eq
              if  ;; label = @6
                local.get 3
                i32.const 15
                i32.const 15
                i32.const 15
                i32.const 192
                local.get 5
                f32.load offset=32
                f32.const 0x1p+0 (;=1;)
                f32.ne
                select
                local.get 5
                f32.load offset=28
                f32.const 0x0p+0 (;=0;)
                f32.ne
                select
                local.get 5
                f32.load offset=24
                f32.const 0x0p+0 (;=0;)
                f32.ne
                select
                local.tee 4
                i32.store offset=64
              end
              local.get 4
              i32.const 8
              i32.and
              i32.eqz
              br_if 1 (;@4;)
            end
            local.get 2
            local.get 5
            call $fn_590
            br_if 2 (;@2;)
            br 1 (;@3;)
          end
          local.get 2
          f32.load
          local.get 5
          f32.load
          f32.ne
          br_if 0 (;@3;)
          local.get 2
          f32.load offset=4
          local.get 3
          f32.load offset=32
          f32.ne
          br_if 0 (;@3;)
          local.get 2
          f32.load offset=16
          local.get 3
          f32.load offset=44
          f32.ne
          br_if 0 (;@3;)
          local.get 2
          f32.load offset=12
          local.get 3
          f32.load offset=40
          f32.eq
          br_if 1 (;@2;)
        end
        block  ;; label = @3
          local.get 3
          f32.load offset=68
          local.get 6
          f32.load
          f32.ne
          br_if 0 (;@3;)
          local.get 3
          i32.load8_u offset=72
          local.get 6
          i32.load8_u offset=4
          i32.ne
          br_if 0 (;@3;)
          local.get 1
          local.get 6
          i64.load offset=8 align=4
          i64.store offset=8 align=4
          local.get 2
          i32.load offset=36
          local.tee 4
          i32.const 192
          i32.and
          i32.const 128
          i32.eq
          if  ;; label = @4
            local.get 2
            i32.const 15
            i32.const 15
            i32.const 15
            i32.const 192
            local.get 2
            f32.load offset=32
            f32.const 0x1p+0 (;=1;)
            f32.ne
            select
            local.get 2
            f32.load offset=28
            f32.const 0x0p+0 (;=0;)
            f32.ne
            select
            local.get 2
            f32.load offset=24
            f32.const 0x0p+0 (;=0;)
            f32.ne
            select
            local.tee 4
            i32.store offset=36
          end
          local.get 3
          i32.const 68
          i32.add
          local.set 7
          local.get 3
          i32.const 88
          i32.add
          local.set 5
          block  ;; label = @4
            local.get 4
            i32.const 8
            i32.and
            i32.eqz
            if  ;; label = @5
              local.get 3
              i32.load offset=124
              local.tee 4
              i32.const 192
              i32.and
              i32.const 128
              i32.eq
              if  ;; label = @6
                local.get 3
                i32.const 15
                i32.const 15
                i32.const 15
                i32.const 192
                local.get 5
                f32.load offset=32
                f32.const 0x1p+0 (;=1;)
                f32.ne
                select
                local.get 5
                f32.load offset=28
                f32.const 0x0p+0 (;=0;)
                f32.ne
                select
                local.get 5
                f32.load offset=24
                f32.const 0x0p+0 (;=0;)
                f32.ne
                select
                local.tee 4
                i32.store offset=124
              end
              local.get 4
              i32.const 8
              i32.and
              i32.eqz
              br_if 1 (;@4;)
            end
            local.get 2
            local.get 5
            call $fn_590
            br_if 2 (;@2;)
            br 1 (;@3;)
          end
          local.get 2
          f32.load
          local.get 5
          f32.load
          f32.ne
          br_if 0 (;@3;)
          local.get 2
          f32.load offset=4
          local.get 3
          f32.load offset=92
          f32.ne
          br_if 0 (;@3;)
          local.get 2
          f32.load offset=16
          local.get 3
          f32.load offset=104
          f32.ne
          br_if 0 (;@3;)
          local.get 2
          f32.load offset=12
          local.get 3
          f32.load offset=100
          f32.eq
          br_if 1 (;@2;)
        end
        block  ;; label = @3
          local.get 3
          f32.load offset=128
          local.get 6
          f32.load
          f32.ne
          br_if 0 (;@3;)
          local.get 3
          i32.load8_u offset=132
          local.get 6
          i32.load8_u offset=4
          i32.ne
          br_if 0 (;@3;)
          local.get 1
          local.get 6
          i64.load offset=8 align=4
          i64.store offset=8 align=4
          local.get 2
          i32.load offset=36
          local.tee 4
          i32.const 192
          i32.and
          i32.const 128
          i32.eq
          if  ;; label = @4
            local.get 2
            i32.const 15
            i32.const 15
            i32.const 15
            i32.const 192
            local.get 2
            f32.load offset=32
            f32.const 0x1p+0 (;=1;)
            f32.ne
            select
            local.get 2
            f32.load offset=28
            f32.const 0x0p+0 (;=0;)
            f32.ne
            select
            local.get 2
            f32.load offset=24
            f32.const 0x0p+0 (;=0;)
            f32.ne
            select
            local.tee 4
            i32.store offset=36
          end
          local.get 3
          i32.const 128
          i32.add
          local.set 7
          local.get 3
          i32.const 148
          i32.add
          local.set 5
          block  ;; label = @4
            local.get 4
            i32.const 8
            i32.and
            i32.eqz
            if  ;; label = @5
              local.get 3
              i32.load offset=184
              local.tee 4
              i32.const 192
              i32.and
              i32.const 128
              i32.eq
              if  ;; label = @6
                local.get 3
                i32.const 15
                i32.const 15
                i32.const 15
                i32.const 192
                local.get 5
                f32.load offset=32
                f32.const 0x1p+0 (;=1;)
                f32.ne
                select
                local.get 5
                f32.load offset=28
                f32.const 0x0p+0 (;=0;)
                f32.ne
                select
                local.get 5
                f32.load offset=24
                f32.const 0x0p+0 (;=0;)
                f32.ne
                select
                local.tee 4
                i32.store offset=184
              end
              local.get 4
              i32.const 8
              i32.and
              i32.eqz
              br_if 1 (;@4;)
            end
            local.get 2
            local.get 5
            call $fn_590
            br_if 2 (;@2;)
            br 1 (;@3;)
          end
          local.get 2
          f32.load
          local.get 5
          f32.load
          f32.ne
          br_if 0 (;@3;)
          local.get 2
          f32.load offset=4
          local.get 3
          f32.load offset=152
          f32.ne
          br_if 0 (;@3;)
          local.get 2
          f32.load offset=16
          local.get 3
          f32.load offset=164
          f32.ne
          br_if 0 (;@3;)
          local.get 2
          f32.load offset=12
          local.get 3
          f32.load offset=160
          f32.eq
          br_if 1 (;@2;)
        end
        i32.const 0
        local.set 4
        local.get 3
        f32.load offset=188
        local.get 6
        f32.load
        f32.ne
        br_if 1 (;@1;)
        local.get 3
        i32.load8_u offset=192
        local.get 6
        i32.load8_u offset=4
        i32.ne
        br_if 1 (;@1;)
        local.get 1
        local.get 6
        i64.load offset=8 align=4
        i64.store offset=8 align=4
        local.get 2
        i32.load offset=36
        local.tee 6
        i32.const 192
        i32.and
        i32.const 128
        i32.eq
        if  ;; label = @3
          local.get 2
          i32.const 15
          i32.const 15
          i32.const 15
          i32.const 192
          local.get 2
          f32.load offset=32
          f32.const 0x1p+0 (;=1;)
          f32.ne
          select
          local.get 2
          f32.load offset=28
          f32.const 0x0p+0 (;=0;)
          f32.ne
          select
          local.get 2
          f32.load offset=24
          f32.const 0x0p+0 (;=0;)
          f32.ne
          select
          local.tee 6
          i32.store offset=36
        end
        local.get 3
        i32.const 188
        i32.add
        local.set 7
        local.get 3
        i32.const 208
        i32.add
        local.set 5
        block  ;; label = @3
          local.get 6
          i32.const 8
          i32.and
          i32.eqz
          if  ;; label = @4
            local.get 3
            i32.load offset=244
            local.tee 6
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
              local.get 5
              f32.load offset=32
              f32.const 0x1p+0 (;=1;)
              f32.ne
              select
              local.get 5
              f32.load offset=28
              f32.const 0x0p+0 (;=0;)
              f32.ne
              select
              local.get 5
              f32.load offset=24
              f32.const 0x0p+0 (;=0;)
              f32.ne
              select
              local.tee 6
              i32.store offset=244
            end
            local.get 6
            i32.const 8
            i32.and
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 2
          local.get 5
          call $fn_590
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 2
        f32.load
        local.get 5
        f32.load
        f32.ne
        br_if 1 (;@1;)
        local.get 2
        f32.load offset=4
        local.get 3
        f32.load offset=212
        f32.ne
        br_if 1 (;@1;)
        local.get 2
        f32.load offset=16
        local.get 3
        f32.load offset=224
        f32.ne
        br_if 1 (;@1;)
        local.get 2
        f32.load offset=12
        local.get 3
        f32.load offset=220
        f32.ne
        br_if 1 (;@1;)
      end
      local.get 7
      i32.load offset=16
      local.tee 4
      i32.eqz
      if  ;; label = @2
        i32.const 0
        local.set 4
        br 1 (;@1;)
      end
      local.get 4
      i32.const 1
      i32.atomic.rmw.add
      drop
    end
    local.get 1
    i32.load offset=4
    local.set 2
    local.get 1
    local.get 4
    i32.store offset=4
    local.get 2
    if  ;; label = @1
      local.get 2
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 2
        call $free
      end
      local.get 1
      i32.load offset=4
      local.set 4
    end
    block  ;; label = @1
      local.get 4
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=16
      local.tee 2
      if  ;; label = @2
        local.get 2
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
      end
      local.get 1
      i32.load offset=16
      local.set 0
      local.get 1
      local.get 2
      i32.store offset=16
      local.get 0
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
    local.get 4
    i32.const 0
    i32.ne)
  ;; Function 9597
  ;; Public source: SkBlurMaskFilterImpl::getTypeName() const | src/core/SkBlurMaskFilterImpl.cpp | match: exact
  ;; Initial table slot: 2944
  (func $fn_9597 (type 1) (param i32) (result i32)
    i32.const 50904)
  ;; Function 9598
  ;; Initial table slot: 2943
  (func $fn_9598 (type 1) (param i32) (result i32)
    i32.const 2941)
  ;; Function 9599
  ;; Public source: SkBlurMaskFilterImpl::flatten(SkWriteBuffer&) const | src/core/SkBlurMaskFilterImpl.cpp | match: exact
  ;; Initial table slot: 2945
  (func $fn_9599 (type 2) (param i32 i32)
    local.get 1
    local.get 0
    f32.load offset=8
    local.get 1
    i32.load
    i32.load offset=20
    call_indirect (type 20)
    local.get 1
    local.get 0
    i32.load offset=12
    local.get 1
    i32.load
    i32.load offset=36
    call_indirect (type 2)
    local.get 1
    local.get 0
    i32.load8_u offset=16
    i32.const 1
    i32.xor
    local.get 1
    i32.load
    i32.load offset=36
    call_indirect (type 2))
