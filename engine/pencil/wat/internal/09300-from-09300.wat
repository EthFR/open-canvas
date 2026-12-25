  ;; Function 9300
  ;; Public source: SkPath2DPathEffectImpl::~SkPath2DPathEffectImpl() | src/effects/Sk2DPathEffect.cpp | match: exact
  ;; Initial table slot: 3438
  (func $fn_9300 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 941308
    i32.store
    local.get 0
    i32.const 92
    i32.add
    call $fn_217
    drop
    local.get 0)
  ;; Function 9301
  ;; Public source: Sk2DPathEffect::nextSpan(int, int, int, SkPathBuilder*) const | src/effects/Sk2DPathEffect.cpp | match: exact
  ;; Initial table slot: 3437
  (func $fn_9301 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 f32 f32 i64 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 5
    global.set 0
    local.get 0
    i32.load8_u offset=88
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 0
      i32.const 8
      i32.add
      local.set 6
      local.get 1
      f32.convert_i32_s
      f32.const 0x1p-1 (;=0.5;)
      f32.add
      local.set 8
      local.get 2
      f32.convert_i32_s
      f32.const 0x1p-1 (;=0.5;)
      f32.add
      local.tee 9
      i32.reinterpret_f32
      i64.extend_i32_u
      i64.const 32
      i64.shl
      local.set 10
      loop  ;; label = @2
        local.get 0
        i32.load offset=44
        local.tee 7
        i32.const 192
        i32.and
        i32.const 128
        i32.eq
        if  ;; label = @3
          local.get 0
          i32.const 15
          i32.const 15
          i32.const 15
          i32.const 192
          local.get 6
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
          local.tee 7
          i32.store offset=44
        end
        block  ;; label = @3
          local.get 7
          i32.const 8
          i32.and
          if  ;; label = @4
            local.get 5
            local.get 10
            local.get 8
            i32.reinterpret_f32
            i64.extend_i32_u
            i64.or
            local.tee 11
            i64.store
            local.get 5
            local.get 11
            i64.store offset=24
            local.get 5
            i32.const 8
            i32.add
            local.get 6
            local.get 5
            call $fn_377
            br 1 (;@3;)
          end
          local.get 5
          local.get 0
          f32.load offset=16
          local.get 8
          local.get 0
          f32.load offset=8
          f32.mul
          local.get 9
          local.get 0
          f32.load offset=12
          f32.mul
          f32.add
          f32.add
          f32.store offset=8
          local.get 5
          local.get 0
          f32.load offset=28
          local.get 8
          local.get 0
          f32.load offset=20
          f32.mul
          local.get 9
          local.get 0
          f32.load offset=24
          f32.mul
          f32.add
          f32.add
          f32.store offset=12
        end
        local.get 5
        local.get 5
        i64.load offset=8
        i64.store offset=16
        local.get 0
        local.get 5
        i32.const 16
        i32.add
        local.get 1
        local.get 2
        local.get 4
        local.get 0
        i32.load
        i32.load offset=52
        call_indirect (type 9)
        local.get 8
        f32.const 0x1p+0 (;=1;)
        f32.add
        local.set 8
        local.get 1
        i32.const 1
        i32.add
        local.set 1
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
    local.get 5
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 9302
  ;; Initial table slot: 3435
  (func $fn_9302 (type 2) (param i32 i32)
    local.get 1
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    i32.load
    i32.load offset=80
    call_indirect (type 2))
  ;; Function 9303
  ;; Initial table slot: 3433
  (func $fn_9303 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i64 f32)
    global.get 0
    i32.const 96
    i32.sub
    local.tee 5
    global.set 0
    local.get 3
    i32.const 2
    i32.ge_s
    if  ;; label = @1
      local.get 5
      i32.const 2
      i32.store offset=60
      local.get 5
      i32.const 2
      i32.store offset=52
      local.get 5
      local.get 2
      f32.convert_i32_s
      f32.const 0x1p-1 (;=0.5;)
      f32.add
      local.tee 7
      f32.store offset=92
      local.get 5
      local.get 7
      f32.store offset=84
      local.get 5
      local.get 1
      f32.convert_i32_s
      f32.const 0x1p-1 (;=0.5;)
      f32.add
      f32.store offset=80
      local.get 5
      local.get 5
      i32.const -64
      i32.sub
      i32.store offset=56
      local.get 5
      local.get 5
      i64.load offset=56 align=4
      i64.store offset=24
      local.get 5
      local.get 5
      i32.const 80
      i32.add
      i32.store offset=48
      local.get 5
      local.get 5
      i64.load offset=48 align=4
      i64.store offset=16
      local.get 5
      local.get 1
      local.get 3
      i32.add
      f32.convert_i32_s
      f32.const 0x1p-1 (;=0.5;)
      f32.add
      f32.store offset=88
      local.get 0
      i32.const 8
      i32.add
      local.get 5
      i32.const 24
      i32.add
      local.get 5
      i32.const 16
      i32.add
      call $fn_362
      local.get 5
      local.get 5
      i64.load offset=64
      local.tee 6
      i64.store offset=40
      local.get 5
      local.get 6
      i64.store offset=8
      local.get 4
      local.get 5
      i32.const 8
      i32.add
      call $fn_463
      local.get 5
      local.get 5
      i64.load offset=72
      local.tee 6
      i64.store offset=32
      local.get 5
      local.get 6
      i64.store
      local.get 4
      local.get 5
      call $fn_325
      drop
    end
    local.get 5
    i32.const 96
    i32.add
    global.set 0)
  ;; Function 9304
  ;; Public source: SkLine2DPathEffectImpl::onFilterPath(SkPathBuilder*, SkPath const&, SkStrokeRec*, SkRect const*, SkMatrix const&) const | src/effects/Sk2DPathEffect.cpp | match: exact
  ;; Initial table slot: 3428
  (func $fn_9304 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    local.get 0
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    call $fn_5166
    local.tee 1
    if  ;; label = @1
      local.get 3
      local.get 0
      f32.load offset=92
      i32.const 0
      call $fn_2643
    end
    local.get 1)
  ;; Function 9305
  ;; Public source: SkLine2DPathEffectImpl::flatten(SkWriteBuffer&) const | src/effects/Sk2DPathEffect.cpp | match: exact
  ;; Initial table slot: 3427
  (func $fn_9305 (type 2) (param i32 i32)
    local.get 1
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    i32.load
    i32.load offset=80
    call_indirect (type 2)
    local.get 1
    local.get 0
    f32.load offset=92
    local.get 1
    i32.load
    i32.load offset=20
    call_indirect (type 20))
  ;; Function 9306
  ;; Public source: SkLine2DPathEffectImpl::getTypeName() const | src/effects/Sk2DPathEffect.cpp | match: exact
  ;; Initial table slot: 3426
  (func $fn_9306 (type 1) (param i32) (result i32)
    i32.const 31547)
  ;; Function 9307
  ;; Initial table slot: 3425
  (func $fn_9307 (type 1) (param i32) (result i32)
    i32.const 3422)
  ;; Function 9308
  ;; Initial table slot: 3423
  (func $fn_9308 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 v128 v128)
    global.get 0
    i32.const 112
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i64.const 69784829952
    i64.store offset=48
    local.get 2
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store offset=32
    local.get 2
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store offset=16
    local.get 1
    local.get 2
    i32.const 16
    i32.add
    call $fn_822
    local.get 2
    i32.const 4
    i32.add
    local.get 1
    call $fn_3277
    block  ;; label = @1
      local.get 2
      i32.load8_u offset=12
      i32.const 1
      i32.eq
      if  ;; label = @2
        i32.const 100
        call $allocate_or_abort_207
        local.tee 1
        i32.const 1
        i32.store offset=4
        local.get 1
        i32.const 941236
        i32.store
        local.get 1
        local.get 2
        i64.load offset=16
        i64.store offset=8 align=4
        local.get 2
        v128.load offset=40 align=8
        local.set 6
        local.get 2
        v128.load offset=24 align=8
        local.set 7
        local.get 1
        i64.const 69784829952
        i64.store offset=80 align=4
        local.get 1
        v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
        v128.store offset=64 align=4
        local.get 1
        v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
        v128.store offset=48 align=4
        local.get 1
        local.get 7
        v128.store offset=16 align=4
        local.get 1
        local.get 6
        v128.store offset=32 align=4
        local.get 2
        i32.const 68
        i32.add
        local.get 1
        i32.const 8
        i32.add
        call $fn_303
        local.get 2
        i32.load8_u offset=108
        local.tee 3
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 1
          local.get 2
          v128.load offset=68 align=4
          v128.store offset=48 align=4
          local.get 1
          local.get 2
          i64.load offset=100 align=4
          i64.store offset=80 align=4
          local.get 1
          local.get 2
          v128.load offset=84 align=4
          v128.store offset=64 align=4
        end
        local.get 1
        local.get 3
        i32.store8 offset=88
        local.get 1
        i32.const 941308
        i32.store
        local.get 1
        i32.const 92
        i32.add
        local.set 3
        local.get 2
        i32.const 4
        i32.add
        local.tee 4
        i32.load
        local.tee 5
        if  ;; label = @3
          local.get 5
          i32.const 1
          i32.atomic.rmw.add
          drop
        end
        local.get 3
        local.get 5
        i32.store
        local.get 3
        local.get 4
        i32.load16_u offset=4
        i32.store16 offset=4
        local.get 0
        local.get 1
        i32.store
        local.get 2
        i32.load8_u offset=12
        i32.const 1
        i32.ne
        br_if 1 (;@1;)
        local.get 4
        call $fn_217
        drop
        br 1 (;@1;)
      end
      local.get 0
      i32.const 0
      i32.store
    end
    local.get 2
    i32.const 112
    i32.add
    global.set 0)
  ;; Function 9309
  ;; Initial table slot: 3422
  (func $fn_9309 (type 2) (param i32 i32)
    (local i32 i32 i32 f32 v128 v128)
    global.get 0
    i32.const 96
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
    local.get 1
    local.get 3
    call $fn_822
    local.get 1
    call $fn_293
    local.tee 5
    f32.const 0x0p+0 (;=0;)
    f32.ge
    if  ;; label = @1
      i32.const 96
      call $allocate_or_abort_207
      local.tee 2
      i32.const 1
      i32.store offset=4
      local.get 2
      i32.const 941236
      i32.store
      local.get 2
      local.get 3
      i64.load
      i64.store offset=8 align=4
      local.get 3
      v128.load offset=24 align=8
      local.set 6
      local.get 3
      v128.load offset=8 align=8
      local.set 7
      local.get 2
      i64.const 69784829952
      i64.store offset=80 align=4
      local.get 2
      v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
      v128.store offset=64 align=4
      local.get 2
      v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
      v128.store offset=48 align=4
      local.get 2
      local.get 7
      v128.store offset=16 align=4
      local.get 2
      local.get 6
      v128.store offset=32 align=4
      local.get 3
      i32.const 52
      i32.add
      local.get 2
      i32.const 8
      i32.add
      call $fn_303
      local.get 3
      i32.load8_u offset=92
      local.tee 4
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 2
        i32.const 48
        i32.add
        local.tee 1
        local.get 3
        v128.load offset=52 align=4
        v128.store align=4
        local.get 1
        local.get 3
        i64.load offset=84 align=4
        i64.store offset=32 align=4
        local.get 1
        local.get 3
        v128.load offset=68 align=4
        v128.store offset=16 align=4
      end
      local.get 2
      local.get 5
      f32.store offset=92
      local.get 2
      local.get 4
      i32.store8 offset=88
      local.get 2
      i32.const 941164
      i32.store
    end
    local.get 0
    local.get 2
    i32.store
    local.get 3
    i32.const 96
    i32.add
    global.set 0)
  ;; Function 9310
  ;; Public source: SkDiscretePathEffectImpl::computeFastBounds(SkRect*) const | src/effects/SkDiscretePathEffect.cpp | match: exact
  ;; Initial table slot: 3421
  (func $fn_9310 (type 3) (param i32 i32) (result i32)
    (local f32)
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      f32.load
      local.get 0
      f32.load offset=12
      f32.abs
      local.tee 2
      f32.sub
      f32.store
      local.get 1
      local.get 1
      f32.load offset=4
      local.get 2
      f32.sub
      f32.store offset=4
      local.get 1
      local.get 2
      local.get 1
      f32.load offset=8
      f32.add
      f32.store offset=8
      local.get 1
      local.get 2
      local.get 1
      f32.load offset=12
      f32.add
      f32.store offset=12
    end
    i32.const 1)
  ;; Function 9311
  ;; Initial table slot: 3420
  (func $fn_9311 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local f32 f32 f32 f32 i64 i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 4
    global.set 0
    local.get 4
    i32.const 48
    i32.add
    local.get 2
    local.get 3
    call $fn_263
    i32.const 1
    i32.eq
    local.tee 3
    f32.const 0x1p+0 (;=1;)
    call $fn_1353
    local.set 2
    local.get 0
    i32.load offset=16
    local.get 2
    i32.load offset=4
    local.tee 5
    if (result f32)  ;; label = @1
      local.get 5
      f32.load offset=40
    else
      f32.const 0x0p+0 (;=0;)
    end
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
    i32.xor
    local.tee 5
    i32.const 16
    i32.rotl
    local.get 5
    i32.xor
    local.set 5
    f32.const 0x1.8p+1 (;=3;)
    f32.const 0x1p+1 (;=2;)
    local.get 3
    select
    local.set 9
    local.get 0
    f32.load offset=12
    local.set 8
    loop  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.load offset=4
        local.tee 3
        if (result f32)  ;; label = @3
          local.get 3
          f32.load offset=40
        else
          f32.const 0x0p+0 (;=0;)
        end
        local.tee 6
        local.get 9
        local.get 0
        f32.load offset=8
        local.tee 7
        f32.mul
        f32.lt
        if  ;; label = @3
          local.get 2
          f32.const 0x0p+0 (;=0;)
          local.get 6
          local.get 1
          i32.const 1
          call $fn_1514
          br 1 (;@2;)
        end
        i32.const 100000
        local.get 6
        local.get 7
        f32.div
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
        local.tee 3
        local.get 3
        i32.const 100000
        i32.ge_s
        select
        local.tee 11
        local.get 2
        i32.load offset=4
        local.tee 3
        if (result i32)  ;; label = @3
          local.get 3
          i32.load8_u offset=44
        else
          i32.const 0
        end
        i32.const 1
        i32.and
        local.tee 12
        i32.sub
        local.set 3
        local.get 2
        local.get 6
        local.get 11
        f32.convert_i32_s
        f32.div
        local.tee 7
        f32.const 0x1p-1 (;=0.5;)
        f32.mul
        f32.const 0x0p+0 (;=0;)
        f32.add
        f32.const 0x0p+0 (;=0;)
        local.get 12
        select
        local.tee 6
        local.get 4
        i32.const 40
        i32.add
        local.get 4
        i32.const 32
        i32.add
        call $fn_2511
        if  ;; label = @3
          local.get 4
          local.get 4
          i64.load offset=32
          local.tee 10
          i64.const 32
          i64.shr_u
          i64.store32 offset=56
          local.get 4
          local.get 10
          i32.wrap_i64
          i32.const -2147483648
          i32.xor
          i32.store offset=60
          local.get 4
          i32.const 56
          i32.add
          local.get 8
          local.get 5
          i32.const 1664525
          i32.mul
          i32.const 1013904223
          i32.add
          local.tee 5
          i32.const 15
          i32.shr_s
          f32.convert_i32_s
          f32.const 0x1p-16 (;=1.52588e-05;)
          f32.mul
          f32.mul
          call $fn_636
          drop
          local.get 4
          local.get 4
          f32.load offset=56
          local.get 4
          f32.load offset=40
          f32.add
          f32.store offset=40
          local.get 4
          local.get 4
          f32.load offset=60
          local.get 4
          f32.load offset=44
          f32.add
          f32.store offset=44
          local.get 4
          local.get 4
          i64.load offset=40
          local.tee 10
          i64.store offset=24
          local.get 4
          local.get 10
          i64.store offset=8
          local.get 1
          local.get 4
          i32.const 8
          i32.add
          call $fn_463
        end
        local.get 3
        i32.const 0
        i32.gt_s
        if  ;; label = @3
          loop  ;; label = @4
            local.get 2
            local.get 7
            local.get 6
            f32.add
            local.tee 6
            local.get 4
            i32.const 40
            i32.add
            local.get 4
            i32.const 32
            i32.add
            call $fn_2511
            if  ;; label = @5
              local.get 4
              local.get 4
              i64.load offset=32
              local.tee 10
              i64.const 32
              i64.shr_u
              i64.store32 offset=56
              local.get 4
              local.get 10
              i32.wrap_i64
              i32.const -2147483648
              i32.xor
              i32.store offset=60
              local.get 4
              i32.const 56
              i32.add
              local.get 8
              local.get 5
              i32.const 1664525
              i32.mul
              i32.const 1013904223
              i32.add
              local.tee 5
              i32.const 15
              i32.shr_s
              f32.convert_i32_s
              f32.const 0x1p-16 (;=1.52588e-05;)
              f32.mul
              f32.mul
              call $fn_636
              drop
              local.get 4
              local.get 4
              f32.load offset=56
              local.get 4
              f32.load offset=40
              f32.add
              f32.store offset=40
              local.get 4
              local.get 4
              f32.load offset=60
              local.get 4
              f32.load offset=44
              f32.add
              f32.store offset=44
              local.get 4
              local.get 4
              i64.load offset=40
              local.tee 10
              i64.store offset=16
              local.get 4
              local.get 10
              i64.store
              local.get 1
              local.get 4
              call $fn_325
              drop
            end
            local.get 3
            i32.const 1
            i32.gt_u
            local.get 3
            i32.const 1
            i32.sub
            local.set 3
            br_if 0 (;@4;)
          end
        end
        local.get 2
        i32.load offset=4
        local.tee 3
        if (result i32)  ;; label = @3
          local.get 3
          i32.load8_u offset=44
        else
          i32.const 0
        end
        i32.const 1
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        call $fn_725
      end
      local.get 2
      call $fn_1513
      br_if 0 (;@1;)
    end
    local.get 2
    call $fn_1352
    local.get 4
    i32.const -64
    i32.sub
    global.set 0
    i32.const 1)
  ;; Function 9312
  ;; Public source: SkDiscretePathEffectImpl::getTypeName() const | src/effects/SkDiscretePathEffect.cpp | match: exact
  ;; Initial table slot: 3418
  (func $fn_9312 (type 1) (param i32) (result i32)
    i32.const 31487)
  ;; Function 9313
  ;; Initial table slot: 3417
  (func $fn_9313 (type 1) (param i32) (result i32)
    i32.const 3415)
  ;; Function 9314
  ;; Initial table slot: 3415
  (func $fn_9314 (type 2) (param i32 i32)
    (local i32 f32 f32 f32)
    local.get 1
    call $fn_293
    local.set 3
    local.get 1
    call $fn_293
    local.set 4
    local.get 1
    call $fn_269
    local.set 1
    block  ;; label = @1
      local.get 3
      f32.const 0x1p-12 (;=0.000244141;)
      f32.le
      br_if 0 (;@1;)
      local.get 3
      local.get 3
      f32.sub
      local.get 4
      f32.mul
      local.tee 5
      local.get 5
      f32.ne
      br_if 0 (;@1;)
      i32.const 20
      call $allocate_or_abort_207
      local.tee 2
      local.get 1
      i32.store offset=16
      local.get 2
      local.get 4
      f32.store offset=12
      local.get 2
      local.get 3
      f32.store offset=8
      local.get 2
      i32.const 1
      i32.store offset=4
      local.get 2
      i32.const 941108
      i32.store
    end
    local.get 0
    local.get 2
    i32.store)
  ;; Function 9315
  ;; Public source: SkDashImpl::getTypeName() const | src/effects/SkDashPathEffect.cpp | match: exact
  ;; Initial table slot: 3409
  (func $fn_9315 (type 1) (param i32) (result i32)
    i32.const 51348)
  ;; Function 9316
  ;; Public source: SkDashImpl::getFactory() const | src/effects/SkDashPathEffect.cpp | match: likely
  ;; Initial table slot: 3408
  (func $fn_9316 (type 1) (param i32) (result i32)
    i32.const 3405)
  ;; Function 9317
  ;; Public source: SkDashImpl::~SkDashImpl() | match: likely
  ;; Initial table slot: 3407
  (func $fn_9317 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.load offset=8
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=8
    local.get 0
    i32.const 941052
    i32.store
    local.get 1
    if  ;; label = @1
      local.get 1
      call $free
    end
    local.get 0
    call $free)
  ;; Function 9318
  ;; Public source: SkDashImpl::~SkDashImpl() | src/effects/SkDashPathEffect.cpp | match: exact
  ;; Initial table slot: 3406
  (func $fn_9318 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=8
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=8
    local.get 0
    i32.const 941052
    i32.store
    local.get 1
    if  ;; label = @1
      local.get 1
      call $free
    end
    local.get 0)
  ;; Function 9319
  ;; Initial table slot: 3405
  (func $fn_9319 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 f32 i64)
    global.get 0
    i32.const 192
    i32.sub
    local.tee 2
    global.set 0
    local.get 1
    call $fn_293
    local.set 7
    local.get 1
    call $fn_3276
    local.tee 3
    local.get 1
    i32.load offset=4
    local.get 1
    i32.load
    i32.sub
    i32.const 2
    i32.shr_u
    i32.gt_u
    if  ;; label = @1
      local.get 1
      i32.load8_u offset=97
      i32.eqz
      if  ;; label = @2
        local.get 1
        i32.const 1
        i32.store8 offset=97
        local.get 1
        local.get 1
        i32.load offset=4
        i32.store
      end
    end
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load8_u offset=97
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 0
          i32.const 0
          i32.store
          br 1 (;@2;)
        end
        local.get 2
        i32.const 0
        i32.store offset=172
        local.get 2
        i32.const 0
        i32.store offset=36
        local.get 3
        if  ;; label = @3
          i32.const 0
          call $free_if_nonzero_208
          block (result i32)  ;; label = @4
            local.get 3
            i32.const 34
            i32.ge_s
            if  ;; label = @5
              local.get 3
              i32.const 4
              call $fn_277
              br 1 (;@4;)
            end
            local.get 2
            i32.const 40
            i32.add
            i32.const 0
            local.get 3
            i32.const 0
            i32.gt_s
            select
          end
          local.set 5
          local.get 2
          local.get 3
          i32.store offset=172
          local.get 2
          local.get 5
          i32.store offset=36
        end
        local.get 2
        local.get 3
        i32.store offset=32
        local.get 2
        local.get 5
        i32.store offset=28
        local.get 2
        local.get 2
        i64.load offset=28 align=4
        i64.store offset=16
        block  ;; label = @3
          local.get 1
          local.get 2
          i32.const 16
          i32.add
          call $fn_1725
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          local.get 2
          i32.load offset=36
          local.tee 6
          i64.extend_i32_u
          local.get 2
          i32.load offset=172
          local.tee 1
          i64.extend_i32_u
          i64.const 32
          i64.shl
          i64.or
          local.tee 8
          i64.store offset=8
          local.get 2
          local.get 8
          i64.store offset=176
          local.get 7
          local.get 2
          i32.const 8
          i32.add
          call $fn_5251
          i32.eqz
          br_if 0 (;@3;)
          i32.const 32
          call $allocate_or_abort_207
          local.tee 4
          i32.const 941052
          i32.store
          local.get 4
          i32.const 1
          i32.store offset=4
          block (result i32)  ;; label = @4
            local.get 1
            i32.eqz
            if  ;; label = @5
              i32.const 0
              local.set 5
              i32.const 0
              br 1 (;@4;)
            end
            local.get 1
            i32.const 1073741824
            i32.ge_u
            br_if 3 (;@1;)
            local.get 1
            i32.const 2
            i32.shl
            local.tee 5
            call $allocate_or_abort_207
          end
          local.set 3
          local.get 4
          i64.const 0
          i64.store offset=24 align=4
          local.get 4
          i64.const -4647714815446351872
          i64.store offset=16 align=4
          local.get 4
          local.get 1
          i32.store offset=12
          local.get 4
          local.get 3
          i32.store offset=8
          local.get 5
          if  ;; label = @4
            local.get 3
            local.get 6
            local.get 5
            memory.copy
          end
          local.get 2
          local.get 1
          i32.store offset=188
          local.get 2
          local.get 3
          i32.store offset=184
          local.get 2
          local.get 2
          i64.load offset=184 align=4
          i64.store
          local.get 7
          local.get 2
          local.get 4
          i32.const 20
          i32.add
          local.get 4
          i32.const 28
          i32.add
          local.get 4
          i32.const 24
          i32.add
          local.get 4
          i32.const 16
          i32.add
          call $fn_3349
        end
        local.get 0
        local.get 4
        i32.store
        local.get 2
        i32.load offset=172
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.load offset=36
        local.tee 0
        local.get 2
        i32.const 40
        i32.add
        i32.eq
        br_if 0 (;@2;)
        local.get 0
        call $free_if_nonzero_208
      end
      local.get 2
      i32.const 192
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 9320
  ;; Public source: SkDashImpl::flatten(SkWriteBuffer&) const | src/effects/SkDashPathEffect.cpp | match: exact
  ;; Initial table slot: 3410
  (func $fn_9320 (type 2) (param i32 i32)
    (local i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 1
    local.get 0
    f32.load offset=16
    local.get 1
    i32.load
    i32.load offset=20
    call_indirect (type 20)
    local.get 2
    local.get 0
    i64.load offset=8 align=4
    local.tee 3
    i64.store offset=8 align=4
    local.get 1
    i32.load
    i32.load offset=24
    local.set 0
    local.get 2
    local.get 3
    i64.store
    local.get 1
    local.get 2
    local.get 0
    call_indirect (type 2)
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 9321
  ;; Public source: SkDashImpl::asADash() const | src/effects/SkDashPathEffect.cpp | match: exact
  ;; Initial table slot: 3413
  (func $fn_9321 (type 2) (param i32 i32)
    (local i64 f32)
    local.get 1
    i64.load offset=8 align=4
    local.set 2
    local.get 1
    f32.load offset=16
    local.set 3
    local.get 0
    i32.const 1
    i32.store8 offset=12
    local.get 0
    local.get 3
    f32.store offset=8
    local.get 0
    local.get 2
    i64.store align=4)
  ;; Function 9322
  ;; Public source: SkDashImpl::onAsPoints(SkPathEffectBase::PointData*, SkPath const&, SkStrokeRec const&, SkMatrix const&, SkRect const*) const | src/effects/SkDashPathEffect.cpp | match: close
  ;; Initial table slot: 3412
  (func $fn_9322 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local f32 f32 f32 f32 f32 f32 f32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 13
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 3
        f32.load offset=4
        f32.const 0x0p+0 (;=0;)
        f32.le
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=12
        i32.const 2
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=8
        local.tee 15
        f32.load
        local.tee 6
        local.get 15
        f32.load offset=4
        local.tee 7
        f32.sub
        f32.abs
        f32.const 0x1p-12 (;=0.000244141;)
        f32.le
        i32.eqz
        br_if 0 (;@2;)
        local.get 6
        local.get 6
        f32.floor
        f32.ne
        br_if 0 (;@2;)
        local.get 7
        local.get 7
        f32.floor
        f32.ne
        br_if 0 (;@2;)
        local.get 2
        local.get 13
        i32.const 32
        i32.add
        call $fn_2097
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        i32.load16_u offset=12
        br_if 0 (;@2;)
        local.get 4
        i32.load offset=36
        local.tee 2
        i32.const 128
        i32.and
        if  ;; label = @3
          local.get 4
          local.get 4
          call $fn_252
          local.tee 2
          i32.store offset=36
        end
        local.get 2
        i32.const 16
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        f32.load offset=24
        local.set 8
        i32.const 0
        local.set 15
        global.get 0
        i32.const 112
        i32.sub
        local.tee 2
        global.set 0
        block  ;; label = @3
          local.get 5
          i32.eqz
          br_if 0 (;@3;)
          local.get 13
          f32.load offset=40
          local.get 13
          f32.load offset=32
          f32.sub
          local.tee 9
          f32.const 0x0p+0 (;=0;)
          f32.ne
          local.get 13
          f32.load offset=44
          local.get 13
          f32.load offset=36
          f32.sub
          local.tee 11
          f32.const 0x0p+0 (;=0;)
          f32.ne
          i32.eq
          br_if 0 (;@3;)
          local.get 2
          local.get 5
          v128.load align=4
          v128.store offset=48 align=8
          local.get 2
          f32.const 0x1p+0 (;=1;)
          local.get 3
          f32.load offset=4
          f32.const 0x1p-1 (;=0.5;)
          f32.mul
          local.tee 6
          local.get 6
          f32.const 0x0p+0 (;=0;)
          f32.eq
          select
          local.tee 6
          local.get 6
          local.get 3
          f32.load offset=8
          f32.mul
          local.get 3
          i32.load8_u offset=14
          i32.const 16
          i32.shl
          select
          local.tee 6
          local.get 2
          f32.load offset=56
          f32.add
          f32.store offset=56
          local.get 2
          local.get 6
          local.get 2
          f32.load offset=60
          f32.add
          f32.store offset=60
          local.get 2
          local.get 2
          f32.load offset=52
          local.get 6
          f32.sub
          f32.store offset=52
          local.get 2
          local.get 2
          f32.load offset=48
          local.get 6
          f32.sub
          f32.store offset=48
          local.get 2
          i32.const 68
          i32.add
          local.get 4
          call $fn_303
          local.get 2
          i32.load8_u offset=108
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          local.get 2
          i64.load offset=100 align=4
          i64.store offset=40
          local.get 2
          local.get 2
          v128.load offset=84 align=4
          v128.store offset=24 align=8
          local.get 2
          local.get 2
          v128.load offset=68 align=4
          v128.store offset=8 align=8
          local.get 2
          i32.const 8
          i32.add
          local.get 2
          i32.const 48
          i32.add
          local.tee 4
          local.get 4
          call $fn_259
          drop
          block  ;; label = @4
            local.get 9
            f32.const 0x0p+0 (;=0;)
            f32.ne
            if  ;; label = @5
              local.get 13
              f32.load offset=32
              local.tee 7
              local.get 13
              f32.load offset=40
              local.tee 11
              local.get 9
              f32.const 0x0p+0 (;=0;)
              f32.lt
              local.tee 4
              select
              local.tee 6
              local.get 2
              f32.load offset=48
              local.tee 10
              f32.le
              br_if 2 (;@3;)
              local.get 11
              local.get 7
              local.get 4
              select
              local.tee 7
              local.get 2
              f32.load offset=56
              local.tee 11
              f32.ge
              br_if 2 (;@3;)
              local.get 7
              local.get 10
              f32.lt
              if  ;; label = @6
                local.get 10
                local.get 10
                local.get 7
                f32.sub
                local.get 8
                call $fn_614
                f32.sub
                local.set 7
              end
              local.get 6
              local.get 11
              f32.gt
              if  ;; label = @6
                local.get 11
                local.get 6
                local.get 11
                f32.sub
                local.get 8
                call $fn_614
                f32.add
                local.set 6
              end
              local.get 13
              local.get 7
              local.get 6
              local.get 9
              f32.const 0x0p+0 (;=0;)
              f32.lt
              local.tee 4
              select
              f32.store offset=40
              local.get 13
              local.get 6
              local.get 7
              local.get 4
              select
              f32.store offset=32
              br 1 (;@4;)
            end
            local.get 13
            f32.load offset=36
            local.tee 7
            local.get 13
            f32.load offset=44
            local.tee 10
            local.get 11
            f32.const 0x0p+0 (;=0;)
            f32.lt
            local.tee 4
            select
            local.tee 6
            local.get 2
            f32.load offset=52
            local.tee 9
            f32.le
            br_if 1 (;@3;)
            local.get 10
            local.get 7
            local.get 4
            select
            local.tee 7
            local.get 2
            f32.load offset=60
            local.tee 10
            f32.ge
            br_if 1 (;@3;)
            local.get 7
            local.get 9
            f32.lt
            if  ;; label = @5
              local.get 9
              local.get 9
              local.get 7
              f32.sub
              local.get 8
              call $fn_614
              f32.sub
              local.set 7
            end
            local.get 6
            local.get 10
            f32.gt
            if  ;; label = @5
              local.get 10
              local.get 6
              local.get 10
              f32.sub
              local.get 8
              call $fn_614
              f32.add
              local.set 6
            end
            local.get 13
            local.get 7
            local.get 6
            local.get 11
            f32.const 0x0p+0 (;=0;)
            f32.lt
            local.tee 4
            select
            f32.store offset=44
            local.get 13
            local.get 6
            local.get 7
            local.get 4
            select
            f32.store offset=36
          end
          i32.const 1
          local.set 15
        end
        local.get 2
        i32.const 112
        i32.add
        global.set 0
        local.get 15
        i32.eqz
        br_if 0 (;@2;)
        local.get 13
        f32.load offset=40
        local.get 13
        f32.load offset=32
        f32.sub
        local.get 13
        f32.load offset=44
        local.get 13
        f32.load offset=36
        f32.sub
        call $fn_330
        local.set 7
        local.get 13
        local.get 13
        f32.load offset=44
        local.get 13
        f32.load offset=36
        f32.sub
        local.tee 6
        f32.store offset=28
        local.get 13
        local.get 13
        f32.load offset=40
        local.get 13
        f32.load offset=32
        f32.sub
        local.tee 8
        f32.store offset=24
        local.get 8
        f32.const 0x0p+0 (;=0;)
        f32.eq
        local.get 6
        f32.const 0x0p+0 (;=0;)
        f32.eq
        i32.and
        br_if 0 (;@2;)
        local.get 13
        i32.const 24
        i32.add
        local.tee 2
        f32.load
        local.set 6
        local.get 2
        f32.const 0x1p+0 (;=1;)
        local.get 7
        f32.div
        local.tee 8
        local.get 2
        f32.load offset=4
        f32.mul
        f32.store offset=4
        local.get 2
        local.get 8
        local.get 6
        f32.mul
        f32.store
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              f32.const 0x1p+0 (;=1;)
              local.get 13
              f32.load offset=24
              local.tee 6
              f32.sub
              f32.abs
              f32.const 0x1p-12 (;=0.000244141;)
              f32.le
              i32.eqz
              if  ;; label = @6
                f32.const -0x1p+0 (;=-1;)
                local.get 6
                f32.sub
                f32.abs
                f32.const 0x1p-12 (;=0.000244141;)
                f32.le
                i32.eqz
                br_if 1 (;@5;)
              end
              local.get 0
              i32.load offset=12
              i32.eqz
              br_if 4 (;@1;)
              local.get 3
              f32.load offset=4
              local.set 6
              local.get 1
              local.get 0
              i32.load offset=8
              f32.load
              f32.const 0x1p-1 (;=0.5;)
              f32.mul
              f32.store offset=12
              i32.const 1
              local.set 5
              br 1 (;@4;)
            end
            block  ;; label = @5
              f32.const 0x1p+0 (;=1;)
              local.get 13
              f32.load offset=28
              local.tee 6
              f32.sub
              f32.abs
              f32.const 0x1p-12 (;=0.000244141;)
              f32.le
              i32.eqz
              if  ;; label = @6
                f32.const -0x1p+0 (;=-1;)
                local.get 6
                f32.sub
                f32.abs
                f32.const 0x1p-12 (;=0.000244141;)
                f32.le
                i32.eqz
                br_if 1 (;@5;)
              end
              local.get 0
              i32.load offset=12
              i32.eqz
              br_if 4 (;@1;)
              local.get 0
              i32.load offset=8
              f32.load
              local.set 6
              local.get 1
              local.get 3
              f32.load offset=4
              f32.const 0x1p-1 (;=0.5;)
              f32.mul
              f32.store offset=12
              i32.const 0
              local.set 5
              br 1 (;@4;)
            end
            i32.const 1
            local.set 5
            local.get 3
            i32.load16_u offset=12
            i32.const 1
            i32.ne
            br_if 2 (;@2;)
            i32.const 1
            local.set 14
            local.get 1
            i32.eqz
            br_if 2 (;@2;)
            br 1 (;@3;)
          end
          local.get 1
          local.get 6
          f32.const 0x1p-1 (;=0.5;)
          f32.mul
          f32.store offset=16
        end
        i32.const 0
        local.set 2
        local.get 1
        i32.const 0
        i32.store offset=4
        local.get 0
        f32.load offset=20
        local.set 6
        local.get 3
        i32.load16_u offset=12
        local.set 4
        local.get 1
        i32.const 0
        i32.store offset=8
        local.get 1
        local.get 4
        i32.const 1
        i32.eq
        i32.store offset=4
        local.get 0
        i32.load offset=28
        local.set 4
        block (result f32)  ;; label = @3
          block  ;; label = @4
            local.get 6
            local.get 7
            local.get 6
            local.get 7
            f32.lt
            select
            local.tee 8
            f32.const 0x0p+0 (;=0;)
            f32.gt
            br_if 0 (;@4;)
            local.get 4
            i32.eqz
            br_if 0 (;@4;)
            local.get 7
            br 1 (;@3;)
          end
          local.get 4
          i32.eqz
          if  ;; label = @4
            local.get 0
            i32.load offset=12
            local.set 4
            local.get 7
            local.set 6
            local.get 8
            f32.const 0x0p+0 (;=0;)
            f32.gt
            if  ;; label = @5
              local.get 4
              i32.eqz
              br_if 4 (;@1;)
              local.get 6
              local.get 8
              f32.sub
              local.set 6
              local.get 0
              i32.load offset=8
              f32.load
              local.get 8
              f32.le
              if (result i32)  ;; label = @6
                local.get 1
                i32.const 1
                i32.store offset=8
                i32.const 1
              else
                i32.const 0
              end
              local.set 2
            end
            local.get 4
            i32.const 1
            i32.le_u
            br_if 3 (;@1;)
            f32.const 0x0p+0 (;=0;)
            local.get 6
            local.get 0
            i32.load offset=8
            f32.load offset=4
            f32.sub
            local.tee 6
            f32.const 0x0p+0 (;=0;)
            f32.lt
            br_if 1 (;@3;)
            drop
            local.get 6
            br 1 (;@3;)
          end
          local.get 7
          local.get 8
          f32.sub
        end
        local.set 9
        i32.const 0
        local.set 14
        local.get 9
        local.get 0
        f32.load offset=24
        local.tee 10
        f32.div
        local.tee 6
        f32.const 0x1.e848p+19 (;=1e+06;)
        f32.gt
        br_if 0 (;@2;)
        local.get 6
        local.get 6
        f32.sub
        local.tee 11
        local.get 11
        f32.ne
        br_if 0 (;@2;)
        local.get 1
        local.get 2
        local.get 6
        f32.floor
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
        local.tee 14
        i32.add
        local.tee 2
        i32.store offset=8
        f32.const 0x0p+0 (;=0;)
        local.set 6
        i32.const 0
        local.set 4
        block (result i32)  ;; label = @3
          local.get 9
          local.get 10
          local.get 14
          f32.convert_i32_s
          f32.mul
          f32.sub
          local.tee 9
          f32.const 0x0p+0 (;=0;)
          f32.gt
          if  ;; label = @4
            local.get 0
            i32.load offset=12
            i32.eqz
            br_if 3 (;@1;)
            i32.const 1
            local.get 9
            local.get 0
            i32.load offset=8
            f32.load
            f32.lt
            br_if 1 (;@3;)
            drop
            local.get 1
            local.get 2
            i32.const 1
            i32.add
            local.tee 2
            i32.store offset=8
            local.get 14
            i32.const 1
            i32.add
            local.set 14
          end
          i32.const 0
        end
        local.get 2
        if (result i32)  ;; label = @3
          local.get 2
          i32.const 8
          call $fn_277
        else
          i32.const 0
        end
        local.set 2
        local.get 1
        i32.load
        local.set 15
        local.get 1
        local.get 2
        i32.store
        local.get 15
        if (result i32)  ;; label = @3
          local.get 15
          call $free_if_nonzero_208
          local.get 1
          i32.load
        else
          local.get 2
        end
        drop
        block  ;; label = @3
          local.get 8
          f32.const 0x0p+0 (;=0;)
          f32.gt
          i32.eqz
          local.tee 15
          i32.const 0
          local.get 0
          i32.load offset=28
          local.tee 2
          select
          br_if 0 (;@3;)
          local.get 2
          i32.eqz
          if  ;; label = @4
            local.get 0
            i32.load offset=12
            local.set 2
            block  ;; label = @5
              local.get 15
              if  ;; label = @6
                f32.const 0x0p+0 (;=0;)
                local.set 8
                br 1 (;@5;)
              end
              local.get 2
              i32.eqz
              br_if 4 (;@1;)
              local.get 13
              f32.load offset=36
              local.get 8
              f32.const 0x1p-1 (;=0.5;)
              f32.mul
              local.tee 6
              local.get 13
              f32.load offset=28
              f32.mul
              f32.add
              local.set 9
              local.get 13
              f32.load offset=32
              local.get 6
              local.get 13
              f32.load offset=24
              f32.mul
              f32.add
              local.set 10
              local.get 0
              i32.load offset=8
              f32.load
              local.get 8
              f32.gt
              if  ;; label = @6
                local.get 13
                local.get 9
                local.get 3
                f32.load offset=4
                f32.const 0x1p-1 (;=0.5;)
                f32.mul
                local.tee 11
                local.get 6
                local.get 5
                select
                local.tee 12
                f32.add
                f32.store offset=12
                local.get 13
                local.get 10
                local.get 6
                local.get 11
                local.get 5
                select
                local.tee 6
                f32.add
                f32.store offset=8
                local.get 13
                local.get 9
                local.get 12
                f32.sub
                f32.store offset=4
                local.get 13
                local.get 10
                local.get 6
                f32.sub
                f32.store
                local.get 13
                i32.const 16
                i32.add
                local.tee 2
                local.get 13
                i32.const 0
                i32.const 0
                call $fn_653
                local.get 1
                i32.const 44
                i32.add
                local.get 2
                call $fn_533
                local.get 2
                call $fn_217
                drop
                local.get 0
                i32.load offset=12
                local.set 2
                br 1 (;@5;)
              end
              local.get 1
              i32.load
              local.tee 4
              local.get 9
              f32.store offset=4
              local.get 4
              local.get 10
              f32.store
              i32.const 1
              local.set 4
            end
            local.get 2
            i32.const 1
            i32.le_u
            br_if 3 (;@1;)
            local.get 8
            local.get 0
            i32.load offset=8
            f32.load offset=4
            f32.add
            local.set 6
            br 1 (;@3;)
          end
          local.get 8
          f32.const 0x0p+0 (;=0;)
          f32.add
          local.set 6
        end
        local.get 14
        if  ;; label = @3
          local.get 0
          i32.load offset=12
          i32.eqz
          br_if 2 (;@1;)
          local.get 6
          local.get 0
          i32.load offset=8
          local.tee 17
          f32.load
          f32.const 0x1p-1 (;=0.5;)
          f32.mul
          local.tee 8
          f32.add
          local.set 6
          local.get 14
          i32.const 0
          i32.gt_s
          if  ;; label = @4
            local.get 0
            f32.load offset=24
            local.set 8
            local.get 1
            i32.load
            local.set 15
            local.get 14
            i32.const 1
            i32.and
            if (result i32)  ;; label = @5
              local.get 13
              f32.load offset=32
              local.set 9
              local.get 13
              f32.load offset=24
              local.set 10
              local.get 15
              local.get 4
              i32.const 3
              i32.shl
              i32.add
              local.tee 0
              local.get 13
              f32.load offset=36
              local.get 6
              local.get 13
              f32.load offset=28
              f32.mul
              f32.add
              f32.store offset=4
              local.get 0
              local.get 9
              local.get 6
              local.get 10
              f32.mul
              f32.add
              f32.store
              local.get 6
              local.get 8
              f32.add
              local.set 6
              local.get 4
              i32.const 1
              i32.add
            else
              local.get 4
            end
            local.set 0
            local.get 14
            i32.const 1
            i32.ne
            if  ;; label = @5
              local.get 4
              local.get 14
              i32.add
              local.set 4
              loop  ;; label = @6
                local.get 13
                f32.load offset=32
                local.set 9
                local.get 13
                f32.load offset=24
                local.set 10
                local.get 15
                local.get 0
                i32.const 3
                i32.shl
                i32.add
                local.tee 2
                local.get 13
                f32.load offset=36
                local.get 6
                local.get 13
                f32.load offset=28
                f32.mul
                f32.add
                f32.store offset=4
                local.get 2
                local.get 9
                local.get 6
                local.get 10
                f32.mul
                f32.add
                f32.store
                local.get 13
                f32.load offset=32
                local.set 9
                local.get 13
                f32.load offset=24
                local.set 10
                local.get 2
                local.get 13
                f32.load offset=36
                local.get 6
                local.get 8
                f32.add
                local.tee 6
                local.get 13
                f32.load offset=28
                f32.mul
                f32.add
                f32.store offset=12
                local.get 2
                local.get 9
                local.get 6
                local.get 10
                f32.mul
                f32.add
                f32.store offset=8
                local.get 6
                local.get 8
                f32.add
                local.set 6
                local.get 0
                i32.const 2
                i32.add
                local.tee 0
                local.get 4
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 17
            f32.load
            f32.const 0x1p-1 (;=0.5;)
            f32.mul
            local.set 8
          end
          local.get 6
          local.get 8
          f32.sub
          local.set 6
        end
        i32.const 1
        local.set 14
        i32.eqz
        br_if 0 (;@2;)
        local.get 13
        f32.load offset=32
        local.set 8
        local.get 13
        f32.load offset=24
        local.set 9
        local.get 13
        local.get 13
        f32.load offset=36
        local.get 6
        local.get 7
        local.get 6
        f32.sub
        f32.const 0x1p-1 (;=0.5;)
        f32.mul
        local.tee 6
        f32.add
        local.tee 7
        local.get 13
        f32.load offset=28
        f32.mul
        f32.add
        local.tee 10
        local.get 3
        f32.load offset=4
        f32.const 0x1p-1 (;=0.5;)
        f32.mul
        local.tee 11
        local.get 6
        local.get 5
        select
        local.tee 12
        f32.add
        f32.store offset=12
        local.get 13
        local.get 8
        local.get 7
        local.get 9
        f32.mul
        f32.add
        local.tee 7
        local.get 6
        local.get 11
        local.get 5
        select
        local.tee 6
        f32.add
        f32.store offset=8
        local.get 13
        local.get 10
        local.get 12
        f32.sub
        f32.store offset=4
        local.get 13
        local.get 7
        local.get 6
        f32.sub
        f32.store
        local.get 13
        i32.const 16
        i32.add
        local.tee 0
        local.get 13
        i32.const 0
        i32.const 0
        call $fn_653
        local.get 1
        i32.const 52
        i32.add
        local.get 0
        call $fn_533
        local.get 0
        call $fn_217
        drop
      end
      local.get 13
      i32.const 48
      i32.add
      global.set 0
      local.get 14
      return
    end
    unreachable)
  ;; Function 9323
  ;; Public source: SkDashImpl::onFilterPath(SkPathBuilder*, SkPath const&, SkStrokeRec*, SkRect const*, SkMatrix const&) const | src/effects/SkDashPathEffect.cpp | match: exact
  ;; Initial table slot: 3411
  (func $fn_9323 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i64 f32 f32 f32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    local.get 0
    i64.load offset=8 align=4
    local.tee 6
    i64.store offset=8 align=4
    local.get 0
    f32.load offset=16
    local.set 7
    local.get 0
    f32.load offset=24
    local.set 8
    local.get 0
    i32.load offset=28
    local.set 10
    local.get 0
    f32.load offset=20
    local.set 9
    local.get 5
    local.get 6
    i64.store
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 9
    local.get 10
    local.get 8
    local.get 7
    i32.const 1
    call $fn_5252
    local.get 5
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 9324
  ;; Initial table slot: 3403
  (func $fn_9324 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 i64)
    global.get 0
    i32.const 368
    i32.sub
    local.tee 6
    global.set 0
    block  ;; label = @1
      local.get 0
      f32.load offset=8
      f32.const 0x0p+0 (;=0;)
      f32.le
      local.tee 4
      br_if 0 (;@1;)
      local.get 6
      i32.const 264
      i32.add
      local.get 6
      i32.const 284
      i32.add
      local.get 2
      i32.const 0
      call $fn_651
      local.tee 5
      call $fn_392
      local.get 6
      i32.load8_u offset=280
      if  ;; label = @2
        i32.const 1
        local.set 7
        i32.const 255
        local.set 2
        loop  ;; label = @3
          local.get 2
          local.set 3
          local.get 6
          i32.load offset=272
          local.set 8
          local.get 6
          i32.load offset=268
          local.set 2
          block  ;; label = @4
            block (result f32)  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                local.get 6
                                i32.load8_u offset=264
                                br_table 0 (;@14;) 1 (;@13;) 2 (;@12;) 3 (;@11;) 4 (;@10;) 5 (;@9;) 10 (;@4;)
                              end
                              local.get 3
                              i32.const 255
                              i32.and
                              i32.const 1
                              i32.eq
                              if  ;; label = @14
                                local.get 6
                                local.get 12
                                f32.store offset=260
                                local.get 6
                                local.get 11
                                f32.store offset=256
                                local.get 6
                                local.get 6
                                i64.load offset=256 align=4
                                i64.store offset=16
                                local.get 1
                                local.get 6
                                i32.const 16
                                i32.add
                                call $fn_325
                                drop
                              end
                              block (result i32)  ;; label = @14
                                i32.const 0
                                local.get 5
                                i32.load offset=4
                                local.tee 7
                                i32.eqz
                                br_if 0 (;@14;)
                                drop
                                i32.const 0
                                local.get 5
                                i32.load offset=8
                                local.tee 10
                                local.get 7
                                i32.eq
                                br_if 0 (;@14;)
                                drop
                                block (result i32)  ;; label = @15
                                  i32.const 1
                                  local.get 5
                                  i32.load8_u offset=64
                                  br_if 0 (;@15;)
                                  drop
                                  local.get 7
                                  local.get 7
                                  i32.load8_u
                                  i32.eqz
                                  i32.add
                                  local.set 7
                                  loop  ;; label = @16
                                    i32.const 0
                                    local.get 7
                                    local.get 10
                                    i32.ge_u
                                    br_if 2 (;@14;)
                                    drop
                                    local.get 7
                                    i32.load8_u
                                    local.set 9
                                    local.get 7
                                    i32.const 1
                                    i32.add
                                    local.set 7
                                    local.get 9
                                    i32.const 5
                                    i32.eq
                                    i32.const 3
                                    local.get 9
                                    select
                                    local.tee 9
                                    i32.eqz
                                    br_if 0 (;@16;)
                                  end
                                  i32.const 0
                                  local.get 9
                                  i32.const 3
                                  i32.eq
                                  br_if 0 (;@15;)
                                  drop
                                  i32.const 1
                                end
                              end
                              if  ;; label = @14
                                local.get 8
                                i32.eqz
                                br_if 7 (;@7;)
                                local.get 2
                                f32.load offset=4
                                local.set 19
                                local.get 2
                                f32.load
                                local.set 20
                                br 6 (;@8;)
                              end
                              local.get 8
                              i32.eqz
                              br_if 6 (;@7;)
                              local.get 6
                              local.get 2
                              i64.load align=4
                              local.tee 21
                              i64.store offset=8
                              local.get 6
                              local.get 21
                              i64.store offset=248
                              local.get 1
                              local.get 6
                              i32.const 8
                              i32.add
                              call $fn_463
                              i32.const 1
                              local.set 7
                              br 9 (;@4;)
                            end
                            block  ;; label = @13
                              local.get 8
                              br_table 6 (;@7;) 6 (;@7;) 0 (;@13;)
                            end
                            local.get 0
                            f32.load offset=8
                            local.set 11
                            local.get 2
                            f32.load
                            local.get 2
                            f32.load offset=8
                            f32.sub
                            local.get 2
                            f32.load offset=4
                            local.get 2
                            f32.load offset=12
                            f32.sub
                            call $fn_330
                            local.set 12
                            local.get 2
                            f32.load offset=12
                            local.get 2
                            f32.load offset=4
                            local.tee 17
                            f32.sub
                            local.set 13
                            local.get 2
                            f32.load offset=8
                            local.get 2
                            f32.load
                            local.tee 18
                            f32.sub
                            local.set 14
                            block (result f32)  ;; label = @13
                              local.get 12
                              local.get 11
                              local.get 11
                              f32.add
                              f32.le
                              local.tee 8
                              if  ;; label = @14
                                local.get 13
                                f32.const 0x1p-1 (;=0.5;)
                                f32.mul
                                local.set 13
                                local.get 14
                                f32.const 0x1p-1 (;=0.5;)
                                f32.mul
                                br 1 (;@13;)
                              end
                              local.get 11
                              local.get 12
                              f32.div
                              local.tee 11
                              local.get 13
                              f32.mul
                              local.set 13
                              local.get 11
                              local.get 14
                              f32.mul
                            end
                            local.set 14
                            block  ;; label = @13
                              local.get 7
                              i32.eqz
                              if  ;; label = @14
                                local.get 6
                                local.get 19
                                local.get 13
                                f32.add
                                f32.store offset=244
                                local.get 6
                                local.get 20
                                local.get 14
                                f32.add
                                f32.store offset=240
                                local.get 6
                                local.get 6
                                i64.load offset=240 align=4
                                i64.store offset=48
                                local.get 1
                                local.get 6
                                i32.const 48
                                i32.add
                                call $fn_463
                                br 1 (;@13;)
                              end
                              local.get 6
                              local.get 17
                              f32.store offset=364
                              local.get 6
                              local.get 17
                              local.get 13
                              f32.add
                              f32.store offset=356
                              local.get 6
                              local.get 18
                              f32.store offset=360
                              local.get 6
                              local.get 18
                              local.get 14
                              f32.add
                              f32.store offset=352
                              local.get 6
                              local.get 6
                              i64.load offset=360 align=4
                              i64.store offset=40
                              local.get 6
                              local.get 6
                              i64.load offset=352 align=4
                              i64.store offset=32
                              local.get 1
                              local.get 6
                              i32.const 40
                              i32.add
                              local.get 6
                              i32.const 32
                              i32.add
                              call $fn_694
                            end
                            local.get 8
                            i32.eqz
                            if  ;; label = @13
                              local.get 2
                              f32.load offset=8
                              local.set 11
                              local.get 6
                              local.get 2
                              f32.load offset=12
                              local.get 13
                              f32.sub
                              f32.store offset=364
                              local.get 6
                              local.get 11
                              local.get 14
                              f32.sub
                              f32.store offset=360
                              local.get 6
                              local.get 6
                              i64.load offset=360 align=4
                              i64.store offset=24
                              local.get 1
                              local.get 6
                              i32.const 24
                              i32.add
                              call $fn_325
                              drop
                            end
                            local.get 2
                            f32.load offset=12
                            local.set 12
                            local.get 2
                            f32.load offset=8
                            local.set 11
                            i32.const 1
                            local.set 7
                            br 8 (;@4;)
                          end
                          local.get 7
                          i32.eqz
                          if  ;; label = @12
                            local.get 8
                            i32.eqz
                            br_if 5 (;@7;)
                            local.get 6
                            local.get 2
                            i64.load align=4
                            local.tee 21
                            i64.store offset=72
                            local.get 6
                            local.get 21
                            i64.store offset=232
                            local.get 1
                            local.get 6
                            i32.const 72
                            i32.add
                            call $fn_463
                          end
                          local.get 8
                          i32.const 1
                          i32.le_u
                          br_if 4 (;@7;)
                          local.get 6
                          local.get 2
                          i64.load offset=8 align=4
                          i64.store offset=224
                          local.get 8
                          i32.const 2
                          i32.eq
                          br_if 4 (;@7;)
                          local.get 6
                          local.get 2
                          i64.load offset=16 align=4
                          local.tee 21
                          i64.store offset=216
                          local.get 6
                          local.get 6
                          i64.load offset=224
                          i64.store offset=64
                          local.get 6
                          local.get 21
                          i64.store offset=56
                          local.get 1
                          local.get 6
                          i32.const -64
                          i32.sub
                          local.get 6
                          i32.const 56
                          i32.add
                          call $fn_694
                          br 5 (;@6;)
                        end
                        local.get 7
                        i32.eqz
                        if  ;; label = @11
                          local.get 8
                          i32.eqz
                          br_if 4 (;@7;)
                          local.get 6
                          local.get 2
                          i64.load align=4
                          local.tee 21
                          i64.store offset=96
                          local.get 6
                          local.get 21
                          i64.store offset=208
                          local.get 1
                          local.get 6
                          i32.const 96
                          i32.add
                          call $fn_463
                        end
                        local.get 8
                        i32.const 1
                        i32.le_u
                        br_if 3 (;@7;)
                        local.get 6
                        local.get 2
                        i64.load offset=8 align=4
                        i64.store offset=200
                        local.get 8
                        i32.const 2
                        i32.eq
                        br_if 3 (;@7;)
                        local.get 6
                        local.get 2
                        i64.load offset=16 align=4
                        local.tee 21
                        i64.store offset=192
                        local.get 6
                        local.get 6
                        i64.load offset=200
                        i64.store offset=88
                        local.get 6
                        local.get 21
                        i64.store offset=80
                        local.get 1
                        local.get 6
                        i32.const 88
                        i32.add
                        local.get 6
                        i32.const 80
                        i32.add
                        local.get 6
                        f32.load offset=276
                        call $fn_607
                        br 4 (;@6;)
                      end
                      local.get 7
                      i32.eqz
                      if  ;; label = @10
                        local.get 8
                        i32.eqz
                        br_if 3 (;@7;)
                        local.get 6
                        local.get 2
                        i64.load align=4
                        local.tee 21
                        i64.store offset=128
                        local.get 6
                        local.get 21
                        i64.store offset=184
                        local.get 1
                        local.get 6
                        i32.const 128
                        i32.add
                        call $fn_463
                      end
                      local.get 8
                      i32.const 1
                      i32.le_u
                      br_if 2 (;@7;)
                      local.get 6
                      local.get 2
                      i64.load offset=8 align=4
                      i64.store offset=176
                      local.get 8
                      i32.const 2
                      i32.eq
                      br_if 2 (;@7;)
                      local.get 6
                      local.get 2
                      i64.load offset=16 align=4
                      i64.store offset=168
                      local.get 8
                      i32.const 3
                      i32.le_u
                      br_if 2 (;@7;)
                      local.get 6
                      local.get 2
                      i64.load offset=24 align=4
                      local.tee 21
                      i64.store offset=160
                      local.get 6
                      local.get 6
                      i64.load offset=176
                      i64.store offset=120
                      local.get 6
                      local.get 6
                      i64.load offset=168
                      i64.store offset=112
                      local.get 6
                      local.get 21
                      i64.store offset=104
                      local.get 1
                      local.get 6
                      i32.const 120
                      i32.add
                      local.get 6
                      i32.const 112
                      i32.add
                      local.get 6
                      i32.const 104
                      i32.add
                      call $fn_870
                      local.get 2
                      f32.load offset=24
                      local.set 11
                      local.get 2
                      f32.load offset=28
                      br 4 (;@5;)
                    end
                    local.get 15
                    f32.const 0x0p+0 (;=0;)
                    f32.eq
                    local.get 16
                    f32.const 0x0p+0 (;=0;)
                    f32.eq
                    i32.and
                    i32.eqz
                    if  ;; label = @9
                      local.get 6
                      local.get 12
                      f32.store offset=364
                      local.get 6
                      local.get 12
                      local.get 16
                      f32.add
                      f32.store offset=356
                      local.get 6
                      local.get 11
                      f32.store offset=360
                      local.get 6
                      local.get 11
                      local.get 15
                      f32.add
                      f32.store offset=352
                      local.get 6
                      local.get 6
                      i64.load offset=360 align=4
                      i64.store offset=144
                      local.get 6
                      local.get 6
                      i64.load offset=352 align=4
                      i64.store offset=136
                      local.get 1
                      local.get 6
                      i32.const 144
                      i32.add
                      local.get 6
                      i32.const 136
                      i32.add
                      call $fn_694
                    end
                    local.get 1
                    call $fn_725
                  end
                  i32.const 0
                  local.set 7
                  br 3 (;@4;)
                end
                unreachable
              end
              local.get 2
              f32.load offset=16
              local.set 11
              local.get 2
              f32.load offset=20
            end
            local.set 12
            i32.const 1
            local.set 7
            f32.const 0x0p+0 (;=0;)
            local.set 16
            f32.const 0x0p+0 (;=0;)
            local.set 15
          end
          local.get 6
          i32.load8_u offset=264
          local.set 2
          local.get 6
          i32.const 264
          i32.add
          local.get 5
          call $fn_392
          local.get 15
          local.get 14
          local.get 3
          i32.const 255
          i32.and
          local.tee 3
          select
          local.set 15
          local.get 16
          local.get 13
          local.get 3
          select
          local.set 16
          local.get 6
          i32.load8_u offset=280
          br_if 0 (;@3;)
        end
        local.get 7
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 6
      local.get 12
      f32.store offset=156
      local.get 6
      local.get 11
      f32.store offset=152
      local.get 6
      local.get 6
      i64.load offset=152 align=4
      i64.store
      local.get 1
      local.get 6
      call $fn_325
      drop
    end
    local.get 6
    i32.const 368
    i32.add
    global.set 0
    local.get 4
    i32.eqz)
  ;; Function 9325
  ;; Initial table slot: 3402
  (func $fn_9325 (type 2) (param i32 i32)
    local.get 1
    local.get 0
    f32.load offset=8
    local.get 1
    i32.load
    i32.load offset=20
    call_indirect (type 20))
  ;; Function 9326
  ;; Public source: SkCornerPathEffectImpl::getTypeName() const | src/effects/SkCornerPathEffect.cpp | match: exact
  ;; Initial table slot: 3401
  (func $fn_9326 (type 1) (param i32) (result i32)
    i32.const 31452)
  ;; Function 9327
  ;; Initial table slot: 3400
  (func $fn_9327 (type 1) (param i32) (result i32)
    i32.const 3398)
  ;; Function 9328
  ;; Initial table slot: 3398
  (func $fn_9328 (type 2) (param i32 i32)
    (local i32 f32 f32)
    block  ;; label = @1
      local.get 1
      call $fn_293
      local.tee 3
      f32.const 0x0p+0 (;=0;)
      f32.gt
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      local.get 3
      f32.sub
      local.tee 4
      local.get 4
      f32.ne
      br_if 0 (;@1;)
      i32.const 12
      call $allocate_or_abort_207
      local.tee 2
      local.get 3
      f32.store offset=8
      local.get 2
      i32.const 1
      i32.store offset=4
      local.get 2
      i32.const 940996
      i32.store
    end
    local.get 0
    local.get 2
    i32.store)
  ;; Function 9329
  ;; Public source: SkTableMaskFilterImpl::getTypeName() const | src/effects/SkTableMaskFilter.cpp | match: exact
  ;; Initial table slot: 3392
  (func $fn_9329 (type 1) (param i32) (result i32)
    i32.const 50948)
  ;; Function 9330
  ;; Initial table slot: 3391
  (func $fn_9330 (type 1) (param i32) (result i32)
    i32.const 3388)
  ;; Function 9331
  ;; Initial table slot: 3397
  (func $fn_9331 (type 6) (param i32 i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 2
    global.set 0
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i32.const 12
    i32.add
    local.get 1
    i32.const 8
    i32.add
    i32.const 0
    i32.const 0
    i32.const 0
    call $fn_5175
    block  ;; label = @1
      local.get 3
      i32.load offset=12
      local.tee 1
      i32.eqz
      if  ;; label = @2
        local.get 2
        i32.const 0
        i32.store offset=44
        br 1 (;@1;)
      end
      i32.const 12
      call $allocate_or_abort_207
      local.set 4
      local.get 3
      i32.const 0
      i32.store offset=12
      local.get 4
      i32.const 940524
      i32.store
      local.get 4
      i32.const 1
      i32.store offset=4
      local.get 1
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
      local.get 4
      local.get 1
      i32.store offset=8
      local.get 1
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 1
        local.get 1
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      local.get 3
      i32.load offset=12
      local.set 1
      local.get 2
      local.get 4
      i32.store offset=44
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
      local.get 1
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0
    local.get 2
    i32.load offset=44
    local.tee 1
    if  ;; label = @1
      local.get 1
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 2
    i32.const 0
    i32.store offset=32
    local.get 2
    local.get 1
    i32.store offset=36
    local.get 2
    i32.const 0
    i32.store8 offset=28
    local.get 2
    i32.const 0
    i32.store8 offset=12
    local.get 2
    i32.const 40
    i32.add
    local.get 2
    i32.const 36
    i32.add
    local.get 2
    i32.const 32
    i32.add
    local.get 2
    i32.const 12
    i32.add
    call $fn_2482
    local.get 2
    i32.load offset=40
    local.set 1
    local.get 2
    i32.const 0
    i32.store offset=40
    local.get 0
    i32.const 0
    i32.store8 offset=4
    local.get 0
    local.get 1
    i32.store
    block  ;; label = @1
      local.get 2
      i32.load offset=32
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
      local.get 2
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
    block  ;; label = @1
      local.get 2
      i32.load offset=44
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
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 9332
  ;; Initial table slot: 3388
  (func $fn_9332 (type 2) (param i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 256
    i32.sub
    local.tee 2
    global.set 0
    local.get 1
    local.get 2
    i32.const 256
    i32.const 1
    call $fn_751
    if  ;; label = @1
      i32.const 264
      call $allocate_or_abort_207
      local.tee 3
      i32.const 1
      i32.store offset=4
      local.get 3
      i32.const 940928
      i32.store
      local.get 3
      i32.const 8
      i32.add
      local.get 2
      i32.const 256
      memory.copy
    end
    local.get 0
    local.get 3
    i32.store
    local.get 2
    i32.const 256
    i32.add
    global.set 0)
  ;; Function 9333
  ;; Initial table slot: 3393
  (func $fn_9333 (type 2) (param i32 i32)
    local.get 1
    local.get 0
    i32.const 8
    i32.add
    i32.const 256
    local.get 1
    i32.load
    i32.load offset=12
    call_indirect (type 4))
  ;; Function 9334
  ;; Public source: SkTableMaskFilterImpl::filterMask(SkMaskBuilder*, SkMask const&, SkMatrix const&, SkIPoint*) const | src/effects/SkTableMaskFilter.cpp | match: exact
  ;; Initial table slot: 3395
  (func $fn_9334 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64)
    block  ;; label = @1
      local.get 2
      i32.load8_u offset=24
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=12
      local.get 2
      i32.load offset=4
      i32.sub
      i32.const 1073741824
      i32.gt_s
      br_if 0 (;@1;)
      local.get 1
      local.get 2
      i64.load offset=4 align=4
      local.tee 14
      i64.store offset=4 align=4
      local.get 1
      local.get 2
      i64.load offset=12 align=4
      local.tee 15
      i64.store offset=12 align=4
      local.get 1
      i32.const 1
      i32.store8 offset=24
      local.get 1
      i32.const 0
      i32.store
      local.get 1
      local.get 15
      i32.wrap_i64
      local.get 14
      i32.wrap_i64
      i32.sub
      i32.const 3
      i32.add
      i32.const -4
      i32.and
      i32.store offset=20
      block  ;; label = @2
        local.get 2
        i32.load
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i64.load32_s offset=20
        local.get 1
        i32.load offset=16
        local.get 1
        i32.load offset=8
        i32.sub
        i64.extend_i32_s
        i64.mul
        local.tee 14
        i32.wrap_i64
        i32.const 0
        local.get 14
        i64.const 1
        i64.sub
        i64.const 2147483647
        i64.lt_u
        select
        local.tee 3
        i32.eqz
        br_if 1 (;@1;)
        local.get 1
        local.get 3
        i32.const 0
        call $fn_1248
        local.tee 6
        i32.store
        local.get 1
        i32.load offset=16
        local.get 1
        i32.load offset=8
        i32.sub
        local.tee 7
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 7
        i32.const 1
        i32.sub
        local.set 8
        local.get 1
        i32.load offset=12
        local.tee 5
        local.get 1
        i32.load offset=4
        local.tee 10
        i32.sub
        local.tee 3
        local.get 1
        i32.load offset=20
        local.tee 9
        i32.sub
        local.set 1
        local.get 3
        i32.const 0
        i32.gt_s
        if  ;; label = @3
          local.get 0
          i32.const 8
          i32.add
          local.set 7
          local.get 2
          i32.load
          local.set 0
          local.get 1
          i32.const 0
          i32.ge_s
          if  ;; label = @4
            local.get 3
            i32.const 3
            i32.and
            local.set 9
            local.get 10
            local.get 5
            i32.sub
            i32.const -4
            i32.gt_u
            local.set 10
            loop  ;; label = @5
              i32.const 0
              local.set 5
              local.get 3
              local.set 1
              local.get 9
              if  ;; label = @6
                loop  ;; label = @7
                  local.get 6
                  local.get 1
                  i32.const 1
                  i32.sub
                  local.tee 1
                  i32.add
                  local.get 7
                  local.get 0
                  local.get 1
                  i32.add
                  i32.load8_u
                  i32.add
                  i32.load8_u
                  i32.store8
                  local.get 5
                  i32.const 1
                  i32.add
                  local.tee 5
                  local.get 9
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              local.get 10
              i32.eqz
              if  ;; label = @6
                loop  ;; label = @7
                  local.get 6
                  local.get 1
                  i32.const 1
                  i32.sub
                  local.tee 5
                  i32.add
                  local.get 7
                  local.get 0
                  local.get 5
                  i32.add
                  i32.load8_u
                  i32.add
                  i32.load8_u
                  i32.store8
                  local.get 6
                  local.get 1
                  i32.const 2
                  i32.sub
                  local.tee 5
                  i32.add
                  local.get 7
                  local.get 0
                  local.get 5
                  i32.add
                  i32.load8_u
                  i32.add
                  i32.load8_u
                  i32.store8
                  local.get 6
                  local.get 1
                  i32.const 3
                  i32.sub
                  local.tee 5
                  i32.add
                  local.get 7
                  local.get 0
                  local.get 5
                  i32.add
                  i32.load8_u
                  i32.add
                  i32.load8_u
                  i32.store8
                  local.get 6
                  local.get 1
                  i32.const 4
                  i32.sub
                  local.tee 5
                  i32.add
                  local.get 7
                  local.get 0
                  local.get 5
                  i32.add
                  i32.load8_u
                  i32.add
                  i32.load8_u
                  i32.store8
                  local.get 1
                  i32.const 4
                  i32.gt_s
                  local.get 5
                  local.set 1
                  br_if 0 (;@7;)
                end
              end
              local.get 3
              local.get 6
              i32.add
              local.set 6
              local.get 0
              local.get 2
              i32.load offset=20
              i32.add
              local.set 0
              local.get 8
              i32.const 0
              i32.gt_s
              local.get 8
              i32.const 1
              i32.sub
              local.set 8
              br_if 0 (;@5;)
            end
            br 2 (;@2;)
          end
          local.get 3
          i32.const 3
          i32.and
          local.set 11
          local.get 9
          local.get 10
          i32.add
          local.get 5
          i32.sub
          local.set 12
          local.get 10
          local.get 5
          i32.sub
          i32.const -4
          i32.gt_u
          local.set 10
          loop  ;; label = @4
            i32.const 0
            local.set 5
            local.get 3
            local.set 1
            local.get 11
            if  ;; label = @5
              loop  ;; label = @6
                local.get 6
                local.get 1
                i32.const 1
                i32.sub
                local.tee 1
                i32.add
                local.get 7
                local.get 0
                local.get 1
                i32.add
                i32.load8_u
                i32.add
                i32.load8_u
                i32.store8
                local.get 5
                i32.const 1
                i32.add
                local.tee 5
                local.get 11
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 10
            i32.eqz
            if  ;; label = @5
              loop  ;; label = @6
                local.get 6
                local.get 1
                i32.const 1
                i32.sub
                local.tee 5
                i32.add
                local.get 7
                local.get 0
                local.get 5
                i32.add
                i32.load8_u
                i32.add
                i32.load8_u
                i32.store8
                local.get 6
                local.get 1
                i32.const 2
                i32.sub
                local.tee 5
                i32.add
                local.get 7
                local.get 0
                local.get 5
                i32.add
                i32.load8_u
                i32.add
                i32.load8_u
                i32.store8
                local.get 6
                local.get 1
                i32.const 3
                i32.sub
                local.tee 5
                i32.add
                local.get 7
                local.get 0
                local.get 5
                i32.add
                i32.load8_u
                i32.add
                i32.load8_u
                i32.store8
                local.get 6
                local.get 1
                i32.const 4
                i32.sub
                local.tee 5
                i32.add
                local.get 7
                local.get 0
                local.get 5
                i32.add
                i32.load8_u
                i32.add
                i32.load8_u
                i32.store8
                local.get 1
                i32.const 4
                i32.gt_s
                local.get 5
                local.set 1
                br_if 0 (;@6;)
              end
            end
            local.get 2
            i32.load offset=20
            local.set 1
            local.get 12
            if  ;; label = @5
              local.get 3
              local.get 6
              i32.add
              i32.const 0
              local.get 12
              memory.fill
            end
            local.get 6
            local.get 9
            i32.add
            local.set 6
            local.get 0
            local.get 1
            i32.add
            local.set 0
            local.get 8
            i32.const 0
            i32.gt_s
            local.get 8
            i32.const 1
            i32.sub
            local.set 8
            br_if 0 (;@4;)
          end
          br 1 (;@2;)
        end
        local.get 1
        i32.const 0
        i32.ge_s
        br_if 0 (;@2;)
        local.get 9
        local.get 10
        i32.add
        local.get 5
        i32.sub
        local.set 1
        local.get 7
        i32.const 3
        i32.and
        local.tee 2
        if  ;; label = @3
          i32.const 0
          local.set 0
          loop  ;; label = @4
            local.get 1
            if  ;; label = @5
              local.get 3
              local.get 6
              i32.add
              i32.const 0
              local.get 1
              memory.fill
            end
            local.get 8
            i32.const 1
            i32.sub
            local.set 8
            local.get 6
            local.get 9
            i32.add
            local.set 6
            local.get 0
            i32.const 1
            i32.add
            local.tee 0
            local.get 2
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 7
        i32.const 4
        i32.lt_u
        br_if 0 (;@2;)
        loop  ;; label = @3
          local.get 1
          i32.eqz
          local.tee 0
          i32.eqz
          if  ;; label = @4
            local.get 3
            local.get 6
            i32.add
            i32.const 0
            local.get 1
            memory.fill
          end
          local.get 6
          local.get 9
          i32.add
          local.set 2
          local.get 0
          i32.eqz
          if  ;; label = @4
            local.get 2
            local.get 3
            i32.add
            i32.const 0
            local.get 1
            memory.fill
          end
          local.get 2
          local.get 9
          i32.add
          local.set 2
          local.get 0
          i32.eqz
          if  ;; label = @4
            local.get 2
            local.get 3
            i32.add
            i32.const 0
            local.get 1
            memory.fill
          end
          local.get 2
          local.get 9
          i32.add
          local.set 2
          local.get 0
          i32.eqz
          if  ;; label = @4
            local.get 2
            local.get 3
            i32.add
            i32.const 0
            local.get 1
            memory.fill
          end
          local.get 2
          local.get 9
          i32.add
          local.set 6
          local.get 8
          i32.const 3
          i32.ne
          local.get 8
          i32.const 4
          i32.sub
          local.set 8
          br_if 0 (;@3;)
        end
      end
      local.get 4
      if  ;; label = @2
        local.get 4
        i64.const 0
        i64.store align=4
      end
      i32.const 1
      local.set 6
    end
    local.get 6)
  ;; Function 9335
  ;; Public source: (anonymous namespace)::SkColorFilterImageFilter::onGetOutputLayerBounds(skif::Mapping const&, std::__2::optional<skif::LayerSpace<SkIRect>>) const | src/effects/imagefilters/SkColorFilterImageFilter.cpp | match: exact
  ;; Initial table slot: 3387
  (func $fn_9335 (type 6) (param i32 i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    i32.const 32
    i32.add
    local.get 1
    i32.load offset=40
    i32.const 362244
    i32.const 0
    i32.const 0
    call $fn_1026
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 4
          f32.load offset=44
          f32.const 0x0p+0 (;=0;)
          f32.ne
          br_if 0 (;@3;)
          local.get 4
          f32.load offset=32
          f32.const 0x0p+0 (;=0;)
          f32.ne
          br_if 0 (;@3;)
          local.get 4
          f32.load offset=36
          f32.const 0x0p+0 (;=0;)
          f32.ne
          br_if 0 (;@3;)
          local.get 4
          f32.load offset=40
          f32.const 0x0p+0 (;=0;)
          f32.eq
          br_if 1 (;@2;)
        end
        local.get 0
        i32.const 0
        i32.store8 offset=16
        local.get 0
        i32.const 0
        i32.store8
        br 1 (;@1;)
      end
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
      local.get 2
      local.get 4
      i32.const 8
      i32.add
      call $fn_665
    end
    local.get 4
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 9336
  ;; Public source: (anonymous namespace)::SkColorFilterImageFilter::onGetInputLayerBounds(skif::Mapping const&, skif::LayerSpace<SkIRect> const&, std::__2::optional<skif::LayerSpace<SkIRect>>) const | src/effects/imagefilters/SkColorFilterImageFilter.cpp | match: exact
  ;; Initial table slot: 3386
  (func $fn_9336 (type 9) (param i32 i32 i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 5
    global.set 0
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
    local.get 2
    local.get 3
    local.get 5
    i32.const 8
    i32.add
    call $fn_666
    local.get 5
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 9337
  ;; Initial table slot: 3385
  (func $fn_9337 (type 4) (param i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 112
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i32.const 16
    i32.add
    local.get 1
    i32.const 0
    local.get 2
    call $fn_716
    local.get 1
    i32.load offset=40
    local.tee 1
    if  ;; label = @1
      local.get 1
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 3
    local.get 1
    i32.store offset=12
    local.get 0
    local.get 3
    i32.const 16
    i32.add
    local.get 2
    local.get 3
    i32.const 12
    i32.add
    call $fn_3326
    block  ;; label = @1
      local.get 3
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
    block  ;; label = @1
      local.get 3
      i32.load offset=92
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
    local.get 3
    i32.const 112
    i32.add
    global.set 0)
  ;; Function 9338
  ;; Public source: (anonymous namespace)::SkColorFilterImageFilter::onAffectsTransparentBlack() const | src/effects/imagefilters/SkColorFilterImageFilter.cpp | match: exact
  ;; Initial table slot: 3384
  (func $fn_9338 (type 1) (param i32) (result i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    global.set 0
    local.get 1
    local.get 0
    i32.load offset=40
    i32.const 362244
    i32.const 0
    i32.const 0
    call $fn_1026
    i32.const 1
    local.set 0
    block  ;; label = @1
      local.get 1
      f32.load offset=12
      f32.const 0x0p+0 (;=0;)
      f32.ne
      br_if 0 (;@1;)
      local.get 1
      f32.load
      f32.const 0x0p+0 (;=0;)
      f32.ne
      br_if 0 (;@1;)
      local.get 1
      f32.load offset=4
      f32.const 0x0p+0 (;=0;)
      f32.ne
      br_if 0 (;@1;)
      local.get 1
      f32.load offset=8
      f32.const 0x0p+0 (;=0;)
      f32.ne
      local.set 0
    end
    local.get 1
    i32.const 16
    i32.add
    global.set 0
    local.get 0)
  ;; Function 9339
  ;; Initial table slot: 3382
  (func $fn_9339 (type 3) (param i32 i32) (result i32)
    local.get 1
    if  ;; label = @1
      local.get 0
      i32.load offset=40
      local.tee 0
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
      local.get 1
      local.get 0
      i32.store
    end
    i32.const 1)
  ;; Function 9340
  ;; Public source: (anonymous namespace)::SkColorFilterImageFilter::computeFastBounds(SkRect const&) const | src/effects/imagefilters/SkColorFilterImageFilter.cpp | match: exact
  ;; Initial table slot: 3381
  (func $fn_9340 (type 4) (param i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    local.get 1
    i32.load offset=40
    i32.const 362244
    i32.const 0
    i32.const 0
    call $fn_1026
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          f32.load offset=12
          f32.const 0x0p+0 (;=0;)
          f32.ne
          br_if 0 (;@3;)
          local.get 3
          f32.load
          f32.const 0x0p+0 (;=0;)
          f32.ne
          br_if 0 (;@3;)
          local.get 3
          f32.load offset=4
          f32.const 0x0p+0 (;=0;)
          f32.ne
          br_if 0 (;@3;)
          local.get 3
          f32.load offset=8
          f32.const 0x0p+0 (;=0;)
          f32.eq
          br_if 1 (;@2;)
        end
        local.get 0
        v128.const i32x4 0xce000000 0xce000000 0x4e000000 0x4e000000
        v128.store align=4
        br 1 (;@1;)
      end
      local.get 1
      i32.load offset=24
      i32.const 0
      i32.le_s
      if  ;; label = @2
        unreachable
      end
      local.get 1
      i32.load offset=8
      i32.load
      if  ;; label = @2
        local.get 1
        i32.load offset=24
        i32.const 0
        i32.le_s
        if  ;; label = @3
          unreachable
        end
        local.get 0
        local.get 1
        i32.load offset=8
        i32.load
        local.tee 0
        local.get 2
        local.get 0
        i32.load
        i32.load offset=28
        call_indirect (type 4)
        br 1 (;@1;)
      end
      local.get 0
      local.get 2
      v128.load align=4
      v128.store align=4
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 9341
  ;; Public source: (anonymous namespace)::SkColorFilterImageFilter::flatten(SkWriteBuffer&) const | src/effects/imagefilters/SkColorFilterImageFilter.cpp | match: exact
  ;; Initial table slot: 3380
  (func $fn_9341 (type 2) (param i32 i32)
    local.get 0
    local.get 1
    call $fn_859
    local.get 1
    local.get 0
    i32.load offset=40
    local.get 1
    i32.load
    i32.load offset=44
    call_indirect (type 2))
  ;; Function 9342
  ;; Public source: (anonymous namespace)::SkColorFilterImageFilter::getTypeName() const | src/effects/imagefilters/SkColorFilterImageFilter.cpp | match: exact
  ;; Initial table slot: 3379
  (func $fn_9342 (type 1) (param i32) (result i32)
    i32.const 40390)
  ;; Function 9343
  ;; Initial table slot: 3378
  (func $fn_9343 (type 1) (param i32) (result i32)
    i32.const 3375)
  ;; Function 9344
  ;; Initial table slot: 3375
  (func $fn_9344 (type 2) (param i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i32.const 0
    i32.store8 offset=56
    local.get 2
    i32.const 0
    i32.store8 offset=40
    local.get 2
    i64.const 17179869184
    i64.store offset=72 align=4
    local.get 2
    local.get 2
    i32.const 60
    i32.add
    i32.store offset=68
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.const 40
        i32.add
        local.get 1
        i32.const 1
        call $fn_644
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.const 0
          i32.store
          br 1 (;@2;)
        end
        local.get 2
        local.get 1
        i32.const 0
        call $fn_459
        i32.store offset=32
        local.get 2
        i32.load offset=72
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 2
        i32.load offset=68
        i32.load
        local.tee 1
        if  ;; label = @3
          local.get 1
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
        end
        local.get 2
        local.get 1
        i32.store offset=28
        local.get 2
        local.get 2
        i32.load8_u offset=56
        i32.store8 offset=24
        local.get 2
        local.get 2
        v128.load offset=40 align=4
        v128.store offset=8 align=8
        local.get 2
        i32.const 36
        i32.add
        local.get 2
        i32.const 32
        i32.add
        local.get 2
        i32.const 28
        i32.add
        local.get 2
        i32.const 8
        i32.add
        call $fn_2482
        local.get 2
        i32.load offset=36
        local.set 1
        local.get 2
        i32.const 0
        i32.store offset=36
        local.get 0
        local.get 1
        i32.store
        block  ;; label = @3
          local.get 2
          i32.load offset=28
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
        local.get 2
        i32.load offset=32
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
      i32.load offset=72
      local.tee 0
      if  ;; label = @2
        local.get 2
        i32.load offset=68
        local.tee 1
        local.get 0
        i32.const 2
        i32.shl
        i32.add
        local.set 3
        loop  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.load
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
          local.get 1
          i32.const 4
          i32.add
          local.tee 1
          local.get 3
          i32.lt_u
          br_if 0 (;@3;)
        end
      end
      local.get 2
      i32.load8_u offset=76
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 2
        i32.load offset=68
        call $free_if_nonzero_208
      end
      local.get 2
      i32.const 80
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 9345
  ;; Initial table slot: 3372
  (func $fn_9345 (type 4) (param i32 i32 i32)
    local.get 2
    local.get 1
    v128.load align=4
    v128.store align=4)
  ;; Function 9346
  ;; Public source: SkShaderMaskFilterImpl::getTypeName() const | src/effects/SkShaderMaskFilterImpl.cpp | match: exact
  ;; Initial table slot: 3367
  (func $fn_9346 (type 1) (param i32) (result i32)
    i32.const 50925)
  ;; Function 9347
  ;; Initial table slot: 3366
  (func $fn_9347 (type 1) (param i32) (result i32)
    i32.const 3363)
  ;; Function 9348
  ;; Initial table slot: 3365
  (func $fn_9348 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.const 940792
    i32.store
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
  ;; Function 9349
  ;; Initial table slot: 3364
  (func $fn_9349 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 940792
    i32.store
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
    local.get 0)
  ;; Function 9350
  ;; Initial table slot: 3374
  (func $fn_9350 (type 6) (param i32 i32 i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 2
    global.set 0
    local.get 1
    i32.load offset=8
    local.tee 1
    if  ;; label = @1
      local.get 1
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 2
    i32.const 0
    i32.store8 offset=36
    local.get 2
    i32.const 0
    i32.store8 offset=20
    local.get 2
    local.get 1
    i32.store offset=44
    local.get 2
    i32.const 40
    i32.add
    local.get 2
    i32.const 44
    i32.add
    i32.const 0
    local.get 2
    i32.const 20
    i32.add
    call $via_image_filter_make_shader_2028
    block  ;; label = @1
      local.get 2
      i32.load offset=44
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
    local.get 2
    i32.load offset=40
    local.set 1
    local.get 2
    i32.const 0
    i32.store offset=40
    local.get 2
    local.get 1
    i32.store offset=16
    local.get 2
    i32.const 0
    i32.store offset=12
    local.get 2
    i32.const 0
    i32.store8 offset=36
    local.get 2
    i32.const 0
    i32.store8 offset=20
    local.get 2
    i32.const 44
    i32.add
    i32.const 6
    local.get 2
    i32.const 16
    i32.add
    local.get 2
    i32.const 12
    i32.add
    local.get 2
    i32.const 20
    i32.add
    call $via_image_filter_make_blend_1216
    local.get 2
    i32.load offset=44
    local.set 1
    local.get 2
    i32.const 0
    i32.store offset=44
    local.get 0
    i32.const 0
    i32.store8 offset=4
    local.get 0
    local.get 1
    i32.store
    block  ;; label = @1
      local.get 2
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
    block  ;; label = @1
      local.get 2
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
    block  ;; label = @1
      local.get 2
      i32.load offset=40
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
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 9351
  ;; Initial table slot: 3370
  (func $fn_9351 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 2784
    i32.sub
    local.tee 7
    global.set 0
    block  ;; label = @1
      local.get 2
      i32.load8_u offset=24
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 4
      if  ;; label = @2
        local.get 4
        i64.const 0
        i64.store align=4
      end
      local.get 1
      local.get 2
      v128.load offset=4 align=4
      v128.store offset=4 align=4
      local.get 2
      i32.load offset=12
      local.set 4
      local.get 2
      i32.load offset=4
      local.set 6
      local.get 1
      i32.const 1
      i32.store8 offset=24
      local.get 1
      local.get 4
      local.get 6
      i32.sub
      i32.store offset=20
      local.get 2
      i32.load
      i32.eqz
      if  ;; label = @2
        local.get 1
        i32.const 0
        i32.store
        i32.const 1
        local.set 5
        br 1 (;@1;)
      end
      local.get 1
      i64.load32_s offset=20
      local.get 1
      i32.load offset=16
      local.get 1
      i32.load offset=8
      i32.sub
      i64.extend_i32_s
      i64.mul
      local.tee 13
      i32.wrap_i64
      i32.const 0
      local.get 13
      i64.const 1
      i64.sub
      i64.const 2147483647
      i64.lt_u
      select
      local.tee 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      local.get 4
      i32.const 0
      call $fn_1248
      local.tee 5
      i32.store
      block  ;; label = @2
        local.get 2
        i32.load offset=16
        local.tee 8
        local.get 2
        i32.load offset=8
        local.tee 10
        i32.sub
        local.tee 11
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 2
        i32.load offset=12
        local.get 2
        i32.load offset=4
        i32.sub
        local.set 4
        local.get 1
        i32.load offset=20
        local.set 6
        local.get 2
        i32.load offset=20
        local.set 9
        local.get 2
        i32.load
        local.set 2
        local.get 10
        local.get 8
        i32.sub
        i32.const -4
        i32.le_u
        if  ;; label = @3
          local.get 11
          i32.const 2147483644
          i32.and
          local.set 12
          i32.const 0
          local.set 10
          loop  ;; label = @4
            local.get 4
            i32.eqz
            local.tee 8
            i32.eqz
            if  ;; label = @5
              local.get 5
              local.get 2
              local.get 4
              memory.copy
            end
            local.get 2
            local.get 9
            i32.add
            local.set 2
            local.get 5
            local.get 6
            i32.add
            local.set 5
            local.get 8
            i32.eqz
            if  ;; label = @5
              local.get 5
              local.get 2
              local.get 4
              memory.copy
            end
            local.get 2
            local.get 9
            i32.add
            local.set 2
            local.get 5
            local.get 6
            i32.add
            local.set 5
            local.get 8
            i32.eqz
            if  ;; label = @5
              local.get 5
              local.get 2
              local.get 4
              memory.copy
            end
            local.get 2
            local.get 9
            i32.add
            local.set 2
            local.get 5
            local.get 6
            i32.add
            local.set 5
            local.get 8
            i32.eqz
            if  ;; label = @5
              local.get 5
              local.get 2
              local.get 4
              memory.copy
            end
            local.get 2
            local.get 9
            i32.add
            local.set 2
            local.get 5
            local.get 6
            i32.add
            local.set 5
            local.get 10
            i32.const 4
            i32.add
            local.tee 10
            local.get 12
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 11
        i32.const 3
        i32.and
        local.tee 11
        i32.eqz
        br_if 0 (;@2;)
        i32.const 0
        local.set 8
        loop  ;; label = @3
          local.get 4
          if  ;; label = @4
            local.get 5
            local.get 2
            local.get 4
            memory.copy
          end
          local.get 2
          local.get 9
          i32.add
          local.set 2
          local.get 5
          local.get 6
          i32.add
          local.set 5
          local.get 8
          i32.const 1
          i32.add
          local.tee 8
          local.get 11
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 7
      i32.const 2752
      i32.add
      local.tee 2
      i32.const 0
      i32.store offset=8
      local.get 2
      i64.const 0
      i64.store align=4
      local.get 2
      i64.const 0
      i64.store offset=16 align=4
      local.get 2
      i32.const 0
      i32.store offset=12
      local.get 2
      i64.const 0
      i64.store offset=24 align=4
      local.get 2
      local.set 6
      local.get 1
      i32.load offset=12
      local.get 1
      i32.load offset=4
      i32.sub
      local.set 5
      local.get 1
      i32.load offset=16
      local.get 1
      i32.load offset=8
      i32.sub
      local.set 9
      local.get 7
      i32.const 4
      i32.add
      local.tee 4
      i64.const 8589934593
      i64.store offset=4 align=4
      local.get 4
      i32.const 0
      i32.store
      local.get 4
      local.get 5
      i64.extend_i32_u
      local.get 9
      i64.extend_i32_u
      i64.const 32
      i64.shl
      i64.or
      i64.store offset=12 align=4
      local.get 2
      local.get 4
      local.get 1
      i32.load
      local.get 1
      i32.load offset=20
      i32.const 0
      i32.const 0
      call $fn_714
      local.set 5
      local.get 4
      call $fn_211
      drop
      local.get 5
      if  ;; label = @2
        local.get 7
        i32.const 2700
        i32.add
        local.tee 2
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store align=4
        local.get 2
        i32.const 0
        i32.store offset=48
        local.get 2
        i64.const 4647714815446351872
        i64.store offset=40 align=4
        local.get 2
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=16 align=4
        local.get 2
        i64.const 4575657221408423936
        i64.store offset=32 align=4
        local.get 0
        i32.load offset=8
        local.tee 0
        if  ;; label = @3
          local.get 0
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
        end
        local.get 7
        local.get 0
        i32.store offset=2696
        local.get 2
        local.get 7
        i32.const 2696
        i32.add
        call $fn_436
        block  ;; label = @3
          local.get 7
          i32.load offset=2696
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
        local.get 2
        i32.const 5
        call $fn_519
        local.get 7
        i32.const 4
        i32.add
        local.get 6
        call $fn_2107
        local.tee 0
        local.get 1
        i32.load offset=4
        f32.convert_i32_s
        f32.neg
        local.get 1
        i32.load offset=8
        f32.convert_i32_s
        f32.neg
        call $fn_783
        local.get 0
        local.get 3
        call $canvas_concat_matrix_469
        local.get 0
        local.get 2
        local.get 0
        i32.load
        i32.load offset=88
        call_indirect (type 2)
        local.get 0
        call $fn_542
        drop
        local.get 2
        call $fn_249
        drop
      end
      local.get 6
      call $fn_246
    end
    local.get 7
    i32.const 2784
    i32.add
    global.set 0
    local.get 5)
  ;; Function 9352
  ;; Initial table slot: 3368
  (func $fn_9352 (type 2) (param i32 i32)
    local.get 1
    local.get 0
    i32.load offset=8
    local.get 1
    i32.load
    i32.load offset=44
    call_indirect (type 2))
  ;; Function 9353
  ;; Initial table slot: 3363
  (func $fn_9353 (type 2) (param i32 i32)
    (local i32)
    local.get 1
    i32.const 7
    call $fn_459
    local.tee 2
    i32.eqz
    if  ;; label = @1
      local.get 0
      i32.const 0
      i32.store
      return
    end
    i32.const 12
    call $allocate_or_abort_207
    local.tee 1
    local.get 2
    i32.store offset=8
    local.get 1
    i32.const 1
    i32.store offset=4
    local.get 1
    i32.const 940792
    i32.store
    local.get 0
    local.get 1
    i32.store)
  ;; Function 9354
  ;; Public source: SkEmbossMaskFilter::getTypeName() const | src/effects/SkEmbossMaskFilter.cpp | match: exact
  ;; Initial table slot: 3353
  (func $fn_9354 (type 1) (param i32) (result i32)
    i32.const 40221)
  ;; Function 9355
  ;; Initial table slot: 3352
  (func $fn_9355 (type 1) (param i32) (result i32)
    i32.const 3350)
  ;; Function 9356
  ;; Initial table slot: 3360
  (func $fn_9356 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 f32 i64)
    global.get 0
    i32.const 160
    i32.sub
    local.tee 2
    global.set 0
    local.get 1
    f32.load offset=24
    local.set 7
    local.get 2
    i32.const 0
    i32.store8 offset=152
    local.get 2
    i32.const 0
    i32.store8 offset=136
    local.get 2
    i32.const 0
    i32.store offset=92
    local.get 2
    i32.const 156
    i32.add
    local.get 7
    local.get 7
    i32.const 3
    local.get 2
    i32.const 92
    i32.add
    local.get 2
    i32.const 136
    i32.add
    call $fn_2041
    block  ;; label = @1
      local.get 2
      i32.load offset=92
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
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 2
    local.get 3
    v128.load offset=24 align=4
    v128.store offset=136 align=8
    local.get 2
    i32.const 0
    i32.store offset=128
    local.get 2
    i32.const 132
    i32.add
    local.get 2
    i32.const 136
    i32.add
    local.get 2
    i32.const 128
    i32.add
    call $fn_971
    block  ;; label = @1
      local.get 2
      i32.load offset=128
      local.tee 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 4
      call $free
    end
    block  ;; label = @1
      local.get 3
      i32.load offset=4
      local.tee 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      if  ;; label = @2
        local.get 4
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
      end
      local.get 2
      i32.const 124
      i32.add
      local.tee 5
      local.get 4
      i32.store
      local.get 2
      local.get 2
      i32.load offset=132
      i32.store offset=120
      local.get 2
      i32.const 0
      i32.store offset=132
      local.get 2
      i32.const 136
      i32.add
      i32.const 6
      local.get 5
      local.get 2
      i32.const 120
      i32.add
      call $via_shader_make_blend_1495
      local.get 2
      i32.load offset=136
      local.set 5
      local.get 2
      i32.const 0
      i32.store offset=136
      local.get 2
      i32.load offset=132
      local.set 4
      local.get 2
      local.get 5
      i32.store offset=132
      block  ;; label = @2
        local.get 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 4
          local.get 4
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        local.get 2
        i32.load offset=136
        local.tee 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 4
        local.get 4
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      block  ;; label = @2
        local.get 2
        i32.load offset=120
        local.tee 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 4
        local.get 4
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      local.get 2
      i32.load offset=124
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
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 2
    i32.load offset=132
    local.set 5
    local.get 3
    i32.load offset=12
    local.tee 4
    if  ;; label = @1
      local.get 4
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 2
    i32.const 116
    i32.add
    local.tee 6
    local.get 4
    i32.store
    local.get 2
    i32.const 136
    i32.add
    local.get 5
    local.get 6
    call $fn_3621
    local.get 2
    i32.load offset=136
    local.set 5
    local.get 2
    i32.const 0
    i32.store offset=136
    local.get 2
    i32.load offset=132
    local.set 4
    local.get 2
    local.get 5
    i32.store offset=132
    block  ;; label = @1
      local.get 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 4
        local.get 4
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      local.get 2
      i32.load offset=136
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
      i32.load offset=8
      call_indirect (type 0)
    end
    block  ;; label = @1
      local.get 2
      i32.load offset=116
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
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 2
    i32.load offset=132
    local.set 4
    local.get 2
    i32.const 0
    i32.store offset=132
    local.get 2
    local.get 4
    i32.store offset=108
    local.get 3
    i32.load offset=48
    local.set 3
    local.get 2
    i32.const 0
    i32.store8 offset=152
    local.get 2
    i32.const 0
    i32.store8 offset=136
    local.get 2
    i32.const 112
    i32.add
    local.get 2
    i32.const 108
    i32.add
    local.get 3
    i32.const 2
    i32.and
    i32.const 1
    i32.shr_u
    local.get 2
    i32.const 136
    i32.add
    call $via_image_filter_make_shader_2028
    block  ;; label = @1
      local.get 2
      i32.load offset=108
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
    local.get 1
    i32.load8_u offset=22
    local.set 3
    local.get 2
    i32.const 1065353216
    i32.store offset=104
    local.get 2
    local.get 3
    f32.convert_i32_u
    f32.const 0x1.fep+7 (;=255;)
    f32.div
    local.tee 7
    f32.store offset=100
    local.get 2
    local.get 7
    f32.store offset=96
    local.get 2
    local.get 7
    f32.store offset=92
    local.get 2
    i32.const 0
    i32.store offset=80
    local.get 2
    i32.const 84
    i32.add
    local.get 2
    i32.const 92
    i32.add
    local.get 2
    i32.const 80
    i32.add
    call $fn_971
    local.get 2
    i32.const 0
    i32.store8 offset=152
    local.get 2
    i32.const 0
    i32.store8 offset=136
    local.get 2
    i32.load offset=84
    local.set 3
    local.get 2
    i32.const 0
    i32.store offset=84
    local.get 2
    local.get 3
    i32.store offset=68
    local.get 2
    i32.const 88
    i32.add
    local.get 2
    i32.const 68
    i32.add
    i32.const 0
    local.get 2
    i32.const 136
    i32.add
    call $via_image_filter_make_shader_2028
    block  ;; label = @1
      local.get 2
      i32.load offset=68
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
    block  ;; label = @1
      local.get 2
      i32.load offset=84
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
    block  ;; label = @1
      local.get 2
      i32.load offset=80
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 3
      call $free
    end
    local.get 1
    i64.load offset=8 align=4
    local.set 8
    local.get 2
    local.get 1
    f32.load offset=16
    f32.store offset=76
    local.get 2
    local.get 8
    i64.store offset=68 align=4
    local.get 2
    i32.load offset=156
    local.tee 3
    if  ;; label = @1
      local.get 3
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 2
    local.get 3
    i32.store offset=60
    local.get 2
    i32.const 0
    i32.store8 offset=152
    local.get 2
    i32.const 0
    i32.store8 offset=136
    global.get 0
    i32.const -64
    i32.add
    local.tee 3
    global.set 0
    local.get 3
    i32.const 0
    i32.store offset=40
    local.get 3
    i64.const 0
    i64.store offset=32 align=4
    local.get 3
    i32.const -1
    i32.store offset=28
    local.get 3
    i32.const 0
    i32.store offset=24
    local.get 3
    local.get 2
    i64.load offset=68 align=4
    i64.store offset=44 align=4
    local.get 2
    i32.load offset=76
    local.set 4
    local.get 3
    i64.const 0
    i64.store offset=56 align=4
    local.get 3
    local.get 4
    i32.store offset=52
    local.get 3
    i32.const 0
    i32.store offset=20
    local.get 3
    f32.const 0x1p+0 (;=1;)
    f32.store offset=16
    local.get 3
    f32.const -0x1.fep+2 (;=-7.96875;)
    f32.store offset=12
    local.get 3
    i32.const 0
    i32.store offset=8
    local.get 2
    i32.load offset=60
    local.set 4
    local.get 2
    i32.const 0
    i32.store offset=60
    local.get 3
    local.get 4
    i32.store offset=4
    local.get 2
    i32.const -64
    i32.sub
    local.get 3
    i32.const 24
    i32.add
    local.get 3
    i32.const 8
    i32.add
    local.get 3
    i32.const 4
    i32.add
    local.get 2
    i32.const 136
    i32.add
    call $fn_2027
    block  ;; label = @1
      local.get 3
      i32.load offset=4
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
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 3
    i32.const -64
    i32.sub
    global.set 0
    block  ;; label = @1
      local.get 2
      i32.load offset=60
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
    local.get 2
    i32.load offset=64
    local.tee 3
    if  ;; label = @1
      local.get 3
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 2
    local.get 3
    i32.store offset=52
    local.get 2
    i32.load offset=88
    local.tee 3
    if  ;; label = @1
      local.get 3
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 2
    local.get 3
    i32.store offset=48
    local.get 2
    i32.const 0
    i32.store8 offset=152
    local.get 2
    i32.const 0
    i32.store8 offset=136
    local.get 2
    i32.const 56
    i32.add
    i32.const 12
    local.get 2
    i32.const 52
    i32.add
    local.get 2
    i32.const 48
    i32.add
    local.get 2
    i32.const 136
    i32.add
    call $via_image_filter_make_blend_1216
    block  ;; label = @1
      local.get 2
      i32.load offset=48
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
    block  ;; label = @1
      local.get 2
      i32.load offset=52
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
    local.get 2
    i32.load offset=112
    local.tee 3
    if  ;; label = @1
      local.get 3
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 2
    local.get 3
    i32.store offset=40
    local.get 2
    i32.load offset=56
    local.tee 3
    if  ;; label = @1
      local.get 3
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 2
    local.get 3
    i32.store offset=36
    local.get 2
    i32.const 0
    i32.store8 offset=152
    local.get 2
    i32.const 0
    i32.store8 offset=136
    local.get 2
    i32.const 44
    i32.add
    i32.const 13
    local.get 2
    i32.const 40
    i32.add
    local.get 2
    i32.const 36
    i32.add
    local.get 2
    i32.const 136
    i32.add
    call $via_image_filter_make_blend_1216
    block  ;; label = @1
      local.get 2
      i32.load offset=36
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
    block  ;; label = @1
      local.get 2
      i32.load offset=40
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
    local.get 1
    i32.load8_u offset=23
    i32.const 4
    i32.shr_u
    i32.const 1
    i32.add
    f32.convert_i32_u
    local.set 7
    local.get 2
    i32.load offset=156
    local.tee 1
    if  ;; label = @1
      local.get 1
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 2
    local.get 1
    i32.store offset=28
    global.get 0
    i32.const 80
    i32.sub
    local.tee 1
    global.set 0
    local.get 1
    i32.const 0
    i32.store offset=56
    local.get 1
    i64.const 0
    i64.store offset=48 align=4
    local.get 1
    i32.const -1
    i32.store offset=44
    local.get 1
    i32.const 0
    i32.store offset=40
    local.get 1
    local.get 2
    i64.load offset=68 align=4
    i64.store offset=60 align=4
    local.get 2
    i32.load offset=76
    local.set 3
    local.get 1
    i64.const 0
    i64.store offset=72 align=4
    local.get 1
    local.get 3
    i32.store offset=68
    local.get 1
    local.get 7
    f32.store offset=36
    local.get 1
    f32.const 0x1p+0 (;=1;)
    f32.store offset=32
    local.get 1
    f32.const -0x1.fep+2 (;=-7.96875;)
    f32.store offset=28
    local.get 1
    i32.const 2
    i32.store offset=24
    local.get 2
    i32.load offset=28
    local.set 3
    local.get 2
    i32.const 0
    i32.store offset=28
    local.get 1
    local.get 3
    i32.store offset=20
    local.get 1
    i32.const 0
    i32.store8 offset=16
    local.get 1
    i32.const 0
    i32.store8
    local.get 2
    i32.const 32
    i32.add
    local.get 1
    i32.const 40
    i32.add
    local.get 1
    i32.const 24
    i32.add
    local.get 1
    i32.const 20
    i32.add
    local.get 1
    call $fn_2027
    block  ;; label = @1
      local.get 1
      i32.load offset=20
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
    local.get 1
    i32.const 80
    i32.add
    global.set 0
    block  ;; label = @1
      local.get 2
      i32.load offset=28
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
    local.get 2
    i32.load offset=44
    local.tee 1
    if  ;; label = @1
      local.get 1
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 2
    local.get 1
    i32.store offset=20
    local.get 2
    i32.load offset=32
    local.tee 1
    if  ;; label = @1
      local.get 1
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 2
    local.get 1
    i32.store offset=16
    local.get 2
    i32.const 0
    i32.store8 offset=152
    local.get 2
    i32.const 0
    i32.store8 offset=136
    local.get 2
    i32.const 24
    i32.add
    i32.const 12
    local.get 2
    i32.const 20
    i32.add
    local.get 2
    i32.const 16
    i32.add
    local.get 2
    i32.const 136
    i32.add
    call $via_image_filter_make_blend_1216
    block  ;; label = @1
      local.get 2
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
    block  ;; label = @1
      local.get 2
      i32.load offset=20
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
    local.get 2
    i32.load offset=24
    local.tee 1
    if  ;; label = @1
      local.get 1
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 2
    i32.const 0
    i32.store offset=4
    local.get 2
    local.get 1
    i32.store offset=8
    local.get 2
    i32.const 0
    i32.store8 offset=152
    local.get 2
    i32.const 0
    i32.store8 offset=136
    local.get 2
    i32.const 12
    i32.add
    i32.const 6
    local.get 2
    i32.const 8
    i32.add
    local.get 2
    i32.const 4
    i32.add
    local.get 2
    i32.const 136
    i32.add
    call $via_image_filter_make_blend_1216
    local.get 2
    i32.load offset=12
    local.set 1
    local.get 2
    i32.const 0
    i32.store offset=12
    local.get 0
    i32.const 1
    i32.store8 offset=4
    local.get 0
    local.get 1
    i32.store
    block  ;; label = @1
      local.get 2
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
    block  ;; label = @1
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
    block  ;; label = @1
      local.get 2
      i32.load offset=24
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
      local.get 2
      i32.load offset=32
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
      local.get 2
      i32.load offset=44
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
      local.get 2
      i32.load offset=56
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
      local.get 2
      i32.load offset=64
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
      local.get 2
      i32.load offset=88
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
      local.get 2
      i32.load offset=112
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
      local.get 2
      i32.load offset=132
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
      local.get 2
      i32.load offset=156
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
    i32.const 160
    i32.add
    global.set 0)
  ;; Function 9357
  ;; Public source: SkEmbossMaskFilter::flatten(SkWriteBuffer&) const | src/effects/SkEmbossMaskFilter.cpp | match: exact
  ;; Initial table slot: 3354
  (func $fn_9357 (type 2) (param i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    local.get 0
    v128.load offset=8 align=4
    v128.store align=8
    local.get 2
    i32.const 0
    i32.store16 offset=12
    local.get 1
    local.get 2
    i32.const 16
    local.get 1
    i32.load
    i32.load offset=12
    call_indirect (type 4)
    local.get 1
    local.get 0
    f32.load offset=24
    local.get 1
    i32.load
    i32.load offset=20
    call_indirect (type 20)
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 9358
  ;; Initial table slot: 3350
  (func $fn_9358 (type 2) (param i32 i32)
    (local i32 i32 f32 f32 f32 f32 f32 f32 f64 f64 f64 f64 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      local.get 1
      local.get 2
      i32.const 4
      i32.add
      i32.const 16
      i32.const 1
      call $fn_751
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.const 0
      i32.store16 offset=16
      local.get 1
      call $fn_293
      local.tee 7
      f32.const 0x0p+0 (;=0;)
      f32.le
      br_if 0 (;@1;)
      local.get 7
      local.get 7
      f32.sub
      local.tee 4
      local.get 4
      f32.ne
      br_if 0 (;@1;)
      local.get 2
      local.get 2
      f32.load offset=4
      f32.store offset=20
      local.get 2
      local.get 2
      i64.load offset=8 align=4
      i64.store offset=24 align=4
      block (result i32)  ;; label = @2
        local.get 2
        f32.load offset=20
        local.tee 4
        local.get 4
        f32.mul
        local.get 2
        f32.load offset=24
        local.tee 5
        local.get 5
        f32.mul
        f32.add
        local.get 2
        f32.load offset=28
        local.tee 6
        local.get 6
        f32.mul
        f32.add
        local.tee 8
        f32.const 0x1p-24 (;=5.96046e-08;)
        f32.le
        i32.eqz
        if  ;; label = @3
          local.get 2
          f64.const 0x1p+0 (;=1;)
          block (result f64)  ;; label = @4
            local.get 8
            local.get 8
            f32.sub
            local.tee 9
            local.get 9
            f32.eq
            if  ;; label = @5
              local.get 6
              f64.promote_f32
              local.set 10
              local.get 5
              f64.promote_f32
              local.set 11
              local.get 4
              f64.promote_f32
              local.set 12
              local.get 8
              f64.promote_f32
              br 1 (;@4;)
            end
            local.get 4
            f64.promote_f32
            local.tee 12
            local.get 12
            f64.mul
            local.get 5
            f64.promote_f32
            local.tee 11
            local.get 11
            f64.mul
            f64.add
            local.get 6
            f64.promote_f32
            local.tee 10
            local.get 10
            f64.mul
            f64.add
          end
          f64.sqrt
          f64.div
          local.tee 13
          local.get 10
          f64.mul
          f32.demote_f64
          local.tee 5
          f32.store offset=28
          local.get 2
          local.get 13
          local.get 11
          f64.mul
          f32.demote_f64
          local.tee 6
          f32.store offset=24
          local.get 2
          local.get 13
          local.get 12
          f64.mul
          f32.demote_f64
          local.tee 4
          f32.store offset=20
          i32.const 1
          local.get 4
          local.get 4
          f32.sub
          local.get 6
          f32.mul
          local.get 5
          f32.mul
          local.tee 4
          local.get 4
          f32.eq
          br_if 1 (;@2;)
          drop
        end
        local.get 2
        i32.const 0
        i32.store offset=28
        local.get 2
        i64.const 0
        i64.store offset=20 align=4
        i32.const 0
      end
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i64.load offset=20 align=4
      local.set 14
      local.get 2
      f32.load offset=28
      local.set 4
      local.get 2
      i32.load offset=16
      local.set 1
      i32.const 28
      call $allocate_or_abort_207
      local.tee 3
      local.get 7
      f32.store offset=24
      local.get 3
      local.get 1
      i32.store offset=20
      local.get 3
      local.get 4
      f32.store offset=16
      local.get 3
      local.get 14
      i64.store offset=8 align=4
      local.get 3
      i32.const 1
      i32.store offset=4
      local.get 3
      i32.const 940724
      i32.store
    end
    local.get 0
    local.get 3
    i32.store
    local.get 2
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 9359
  ;; Initial table slot: 3356
  (func $fn_9359 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 f32 f32 i64 f64 f64 f64 v128)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 8
    global.set 0
    block  ;; label = @1
      local.get 2
      i32.load8_u offset=24
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      local.get 2
      local.get 3
      local.get 0
      f32.load offset=24
      call $fn_692
      local.tee 30
      i32.const 3
      i32.const 0
      call $fn_5242
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const 2
      i32.store8 offset=24
      local.get 4
      if  ;; label = @2
        local.get 4
        local.get 30
        f32.const 0x1.8p+1 (;=3;)
        f32.mul
        f32.ceil
        local.tee 30
        f32.const 0x1.fffffep+30 (;=2.14748e+09;)
        local.get 30
        f32.const 0x1.fffffep+30 (;=2.14748e+09;)
        f32.lt
        select
        local.tee 30
        f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
        local.get 30
        f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
        f32.gt
        select
        i32.trunc_sat_f32_s
        local.tee 6
        i32.store offset=4
        local.get 4
        local.get 6
        i32.store
      end
      local.get 2
      i32.load
      i32.eqz
      if  ;; label = @2
        i32.const 1
        local.set 19
        br 1 (;@1;)
      end
      local.get 1
      i32.load
      local.set 5
      local.get 1
      call $fn_2675
      local.tee 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i64.load32_s offset=20
      local.get 1
      i32.load offset=16
      local.get 1
      i32.load offset=8
      i32.sub
      i64.extend_i32_s
      i64.mul
      local.tee 33
      i32.wrap_i64
      i32.const 0
      local.get 33
      i64.const 1
      i64.sub
      i64.const 2147483647
      i64.lt_u
      select
      local.set 6
      local.get 1
      local.get 4
      i32.const 0
      call $fn_1248
      local.tee 4
      i32.store
      local.get 6
      if  ;; label = @2
        local.get 4
        local.get 5
        local.get 6
        memory.copy
      end
      local.get 5
      call $free_if_nonzero_208
      local.get 0
      v128.load offset=8 align=4
      local.set 37
      i32.const 1
      local.set 19
      local.get 8
      i32.const 1
      i32.store offset=28
      local.get 8
      i32.const 1
      i32.store offset=20
      local.get 8
      local.get 0
      i32.const 8
      i32.add
      i32.store offset=16
      local.get 8
      local.get 37
      v128.store offset=32 align=8
      local.get 8
      local.get 8
      i32.const 32
      i32.add
      local.tee 6
      i32.store offset=24
      local.get 8
      local.get 8
      i64.load offset=24 align=4
      i64.store offset=8
      local.get 8
      local.get 8
      i64.load offset=16 align=4
      i64.store
      local.get 3
      local.get 8
      i32.const 8
      i32.add
      local.get 8
      call $via_picture_recorder_finish_587
      local.get 8
      f32.load offset=32
      local.set 31
      local.get 8
      f32.load offset=36
      local.set 30
      local.get 6
      block (result f32)  ;; label = @2
        f32.const 0x0p+0 (;=0;)
        local.get 0
        f32.load offset=8
        local.get 0
        f32.load offset=12
        call $fn_330
        f64.promote_f32
        local.get 31
        f64.promote_f32
        local.tee 34
        local.get 34
        f64.mul
        local.get 30
        f64.promote_f32
        local.tee 35
        local.get 35
        f64.mul
        f64.add
        f64.sqrt
        f64.div
        local.tee 36
        local.get 34
        f64.mul
        f32.demote_f64
        local.tee 30
        local.get 30
        f32.sub
        local.get 36
        local.get 35
        f64.mul
        f32.demote_f64
        local.tee 32
        f32.mul
        local.tee 31
        local.get 31
        f32.ne
        br_if 0 (;@2;)
        drop
        local.get 30
        f32.const 0x0p+0 (;=0;)
        f32.eq
        if  ;; label = @3
          f32.const 0x0p+0 (;=0;)
          local.get 32
          f32.const 0x0p+0 (;=0;)
          f32.eq
          br_if 1 (;@2;)
          drop
        end
        local.get 30
        local.set 29
        local.get 32
      end
      f32.store offset=4
      local.get 6
      local.get 29
      f32.store
      i32.const 0
      local.set 4
      local.get 6
      f32.load offset=8
      local.set 29
      local.get 6
      f32.load offset=4
      local.set 31
      local.get 6
      f32.load
      local.set 30
      local.get 6
      i32.load8_u offset=14
      local.set 3
      local.get 6
      i32.load8_u offset=15
      local.set 20
      local.get 1
      i64.load32_s offset=20
      local.get 1
      i32.load offset=16
      local.get 1
      i32.load offset=8
      i32.sub
      local.tee 15
      i64.extend_i32_s
      i64.mul
      local.tee 33
      i32.wrap_i64
      i32.const 0
      local.get 33
      i64.const 1
      i64.sub
      i64.const 2147483647
      i64.lt_u
      select
      local.set 5
      block  ;; label = @2
        local.get 15
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=12
        local.get 1
        i32.load offset=4
        i32.sub
        local.tee 21
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 29
        f32.const 0x1p+16 (;=65536;)
        f32.mul
        local.tee 29
        f32.const 0x1.fffffep+30 (;=2.14748e+09;)
        local.get 29
        f32.const 0x1.fffffep+30 (;=2.14748e+09;)
        f32.lt
        select
        local.tee 29
        f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
        local.get 29
        f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
        f32.gt
        select
        i32.trunc_sat_f32_s
        local.tee 0
        i32.const 8
        i32.shr_s
        local.set 22
        local.get 0
        i32.const 5
        i32.shl
        local.set 23
        local.get 31
        f32.const 0x1p+16 (;=65536;)
        f32.mul
        local.tee 29
        f32.const 0x1.fffffep+30 (;=2.14748e+09;)
        local.get 29
        f32.const 0x1.fffffep+30 (;=2.14748e+09;)
        f32.lt
        select
        local.tee 29
        f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
        local.get 29
        f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
        f32.gt
        select
        i32.trunc_sat_f32_s
        local.set 24
        local.get 30
        f32.const 0x1p+16 (;=65536;)
        f32.mul
        local.tee 29
        f32.const 0x1.fffffep+30 (;=2.14748e+09;)
        local.get 29
        f32.const 0x1.fffffep+30 (;=2.14748e+09;)
        f32.lt
        select
        local.tee 29
        f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
        local.get 29
        f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
        f32.gt
        select
        i32.trunc_sat_f32_s
        local.set 25
        local.get 21
        i32.const 1
        i32.sub
        local.set 26
        local.get 15
        i32.const 1
        i32.sub
        local.set 27
        local.get 1
        i32.load offset=20
        local.set 6
        local.get 20
        i32.const 240
        i32.and
        i32.const 4
        i32.shr_u
        local.set 0
        local.get 1
        i32.load
        local.tee 13
        local.get 5
        i32.add
        local.tee 16
        local.get 5
        i32.add
        local.set 17
        loop  ;; label = @3
          local.get 6
          i32.const 0
          local.get 14
          local.get 27
          i32.lt_s
          select
          local.set 28
          i32.const 0
          local.set 10
          loop  ;; label = @4
            i32.const 0
            local.set 12
            block  ;; label = @5
              local.get 10
              local.get 13
              i32.add
              local.tee 5
              local.get 10
              local.get 26
              i32.lt_s
              i32.add
              i32.load8_u
              local.get 5
              local.get 10
              i32.const 0
              i32.ne
              i32.sub
              i32.load8_u
              i32.sub
              local.tee 9
              local.get 25
              i32.mul
              local.get 23
              i32.add
              local.get 5
              local.get 28
              i32.add
              i32.load8_u
              local.get 13
              local.get 10
              local.get 4
              i32.sub
              i32.add
              i32.load8_u
              i32.sub
              local.tee 7
              local.get 24
              i32.mul
              i32.add
              local.tee 5
              i32.const 0
              i32.le_s
              if  ;; label = @6
                local.get 3
                local.set 5
                br 1 (;@5;)
              end
              i32.const 255
              local.get 5
              local.get 9
              local.get 9
              i32.mul
              local.get 7
              local.get 7
              i32.mul
              i32.add
              i32.const 1024
              i32.add
              local.set 5
              i32.const 0
              local.set 7
              i32.const 0
              local.set 11
              i32.const 15
              local.set 18
              loop  ;; label = @6
                local.get 7
                i32.const 2
                i32.shl
                local.tee 9
                i32.const -1
                i32.xor
                i32.const 0
                local.get 11
                i32.const 2
                i32.shl
                local.get 5
                i32.const 30
                i32.shr_u
                i32.or
                local.tee 11
                local.get 9
                i32.gt_u
                local.tee 9
                select
                local.get 11
                i32.add
                local.set 11
                local.get 7
                i32.const 1
                i32.shl
                local.get 9
                i32.or
                local.set 7
                local.get 5
                i32.const 2
                i32.shl
                local.set 5
                local.get 18
                i32.const 0
                i32.gt_s
                local.get 18
                i32.const 1
                i32.sub
                local.set 18
                br_if 0 (;@6;)
              end
              local.get 7
              i32.div_s
              i32.const 8
              i32.shr_s
              local.tee 7
              local.get 3
              i32.add
              local.tee 5
              local.get 5
              i32.const 255
              i32.ge_s
              select
              local.set 5
              local.get 7
              i32.const 1
              i32.shl
              local.get 22
              i32.sub
              local.get 22
              i32.mul
              i32.const 8
              i32.shr_s
              local.tee 7
              i32.const 0
              i32.le_s
              br_if 0 (;@5;)
              i32.const 255
              local.get 7
              local.get 7
              i32.const 255
              i32.ge_u
              select
              local.set 12
              local.get 20
              i32.const 15
              i32.le_u
              br_if 0 (;@5;)
              local.get 12
              i32.const 65793
              i32.mul
              local.set 11
              local.get 0
              local.set 7
              loop  ;; label = @6
                local.get 11
                local.get 12
                i32.mul
                i32.const 24
                i32.shr_u
                local.set 12
                local.get 7
                i32.const 1
                i32.gt_s
                local.get 7
                i32.const 1
                i32.sub
                local.set 7
                br_if 0 (;@6;)
              end
            end
            local.get 10
            local.get 16
            i32.add
            local.get 5
            i32.store8
            local.get 10
            local.get 17
            i32.add
            local.get 12
            i32.store8
            local.get 10
            i32.const 1
            i32.add
            local.tee 10
            local.get 21
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 6
          local.get 17
          i32.add
          local.set 17
          local.get 6
          local.get 16
          i32.add
          local.set 16
          local.get 6
          local.get 13
          i32.add
          local.set 13
          local.get 6
          local.set 4
          local.get 14
          i32.const 1
          i32.add
          local.tee 14
          local.get 15
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 2
      i32.load
      local.set 3
      local.get 1
      i32.load
      local.get 2
      i64.load32_s offset=20
      local.get 2
      i32.load offset=16
      local.get 2
      i32.load offset=8
      i32.sub
      i64.extend_i32_s
      i64.mul
      local.tee 33
      i32.wrap_i64
      i32.const 0
      local.get 33
      i64.const 1
      i64.sub
      i64.const 2147483647
      i64.lt_u
      select
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      local.get 0
      memory.copy
    end
    local.get 8
    i32.const 48
    i32.add
    global.set 0
    local.get 19)
  ;; Function 9360
  ;; Public source: (anonymous namespace)::SkLightingImageFilter::onGetInputLayerBounds(skif::Mapping const&, skif::LayerSpace<SkIRect> const&, std::__2::optional<skif::LayerSpace<SkIRect>>) const | src/effects/imagefilters/SkLightingImageFilter.cpp | match: exact
  ;; Initial table slot: 3348
  (func $fn_9360 (type 9) (param i32 i32 i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    local.get 3
    v128.load align=4
    v128.store offset=32
    local.get 5
    local.get 5
    v128.load offset=32
    v128.const i32x4 0x80000002 0x80000002 0x80000002 0x80000002
    i32x4.max_s
    local.get 5
    v128.load64_zero offset=40
    v128.const i32x4 0x7ffffffe 0x7ffffffe 0x7ffffffe 0x7ffffffe
    i32x4.min_s
    i8x16.shuffle 0 1 2 3 4 5 6 7 16 17 18 19 20 21 22 23
    v128.const i32x4 0xffffffff 0xffffffff 0x00000001 0x00000001
    i32x4.add
    v128.store offset=32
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
    local.get 2
    local.get 5
    i32.const 32
    i32.add
    local.get 5
    i32.const 8
    i32.add
    call $fn_666
    local.get 5
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 9361
  ;; Public source: (anonymous namespace)::SkLightingImageFilter::onFilterImage(skif::Context const&) const | src/effects/imagefilters/SkLightingImageFilter.cpp | match: likely
  ;; Initial table slot: 3347
  (func $fn_9361 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 v128 v128 v128 i64 i64 f64)
    global.get 0
    i32.const 720
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    local.get 1
    f32.load offset=84
    local.tee 13
    f32.store offset=404
    local.get 3
    local.get 13
    f32.store offset=400
    local.get 2
    f32.load offset=68
    local.set 13
    local.get 2
    f32.load offset=84
    local.set 20
    local.get 2
    f32.load offset=116
    local.set 11
    local.get 2
    f32.load offset=72
    local.set 12
    local.get 2
    f32.load offset=88
    local.set 21
    local.get 2
    f32.load offset=120
    local.set 14
    local.get 2
    f32.load offset=80
    local.set 15
    local.get 2
    f32.load offset=96
    local.set 16
    local.get 2
    f32.load offset=128
    local.set 17
    local.get 3
    i32.const 128
    i32.store offset=120
    local.get 3
    local.get 17
    f32.store offset=116
    local.get 3
    local.get 16
    f32.store offset=112
    local.get 3
    local.get 15
    f32.store offset=108
    local.get 3
    local.get 14
    f32.store offset=104
    local.get 3
    local.get 21
    f32.store offset=100
    local.get 3
    local.get 12
    f32.store offset=96
    local.get 3
    local.get 11
    f32.store offset=92
    local.get 3
    local.get 20
    f32.store offset=88
    local.get 3
    local.get 13
    f32.store offset=84
    local.get 3
    i32.const 512
    i32.add
    local.tee 7
    local.get 3
    i32.const 400
    i32.add
    local.tee 8
    local.get 3
    i32.const 84
    i32.add
    local.tee 4
    call $fn_2034
    local.get 3
    f32.load offset=512
    local.set 13
    local.get 3
    f32.load offset=516
    local.set 20
    local.get 2
    f32.load offset=68
    local.set 11
    local.get 2
    f32.load offset=84
    local.set 12
    local.get 2
    f32.load offset=116
    local.set 21
    local.get 2
    f32.load offset=72
    local.set 14
    local.get 2
    f32.load offset=88
    local.set 15
    local.get 2
    f32.load offset=120
    local.set 16
    local.get 2
    f32.load offset=80
    local.set 17
    local.get 2
    f32.load offset=96
    local.set 18
    local.get 2
    f32.load offset=128
    local.set 19
    local.get 3
    i32.const 128
    i32.store offset=120
    local.get 3
    local.get 19
    f32.store offset=116
    local.get 3
    local.get 18
    f32.store offset=112
    local.get 3
    local.get 17
    f32.store offset=108
    local.get 3
    local.get 16
    f32.store offset=104
    local.get 3
    local.get 15
    f32.store offset=100
    local.get 3
    local.get 14
    f32.store offset=96
    local.get 3
    local.get 21
    f32.store offset=92
    local.get 3
    local.get 12
    f32.store offset=88
    local.get 3
    local.get 11
    f32.store offset=84
    local.get 3
    i32.const 504
    i32.add
    local.set 6
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    local.get 1
    i64.load offset=48 align=4
    local.set 27
    local.get 4
    i32.load offset=36
    local.tee 9
    i32.const 192
    i32.and
    i32.const 128
    i32.eq
    if  ;; label = @1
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
      local.tee 9
      i32.store offset=36
    end
    block  ;; label = @1
      local.get 9
      i32.const 8
      i32.and
      if  ;; label = @2
        local.get 5
        local.get 27
        i64.store
        local.get 5
        local.get 27
        i64.store offset=8
        local.get 6
        local.get 4
        local.get 5
        call $fn_377
        br 1 (;@1;)
      end
      local.get 6
      local.get 4
      f32.load offset=8
      local.get 4
      f32.load
      local.get 27
      i32.wrap_i64
      f32.reinterpret_i32
      local.tee 11
      f32.mul
      local.get 4
      f32.load offset=4
      local.get 27
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      f32.reinterpret_i32
      local.tee 12
      f32.mul
      f32.add
      f32.add
      f32.store
      local.get 6
      local.get 4
      f32.load offset=20
      local.get 4
      f32.load offset=12
      local.get 11
      f32.mul
      local.get 4
      f32.load offset=16
      local.get 12
      f32.mul
      f32.add
      f32.add
      f32.store offset=4
    end
    local.get 5
    i32.const 16
    i32.add
    global.set 0
    local.get 3
    local.get 1
    f32.load offset=56
    local.tee 11
    f32.store offset=404
    local.get 3
    local.get 11
    f32.store offset=400
    local.get 2
    f32.load offset=68
    local.set 11
    local.get 2
    f32.load offset=84
    local.set 12
    local.get 2
    f32.load offset=116
    local.set 21
    local.get 2
    f32.load offset=72
    local.set 14
    local.get 2
    f32.load offset=88
    local.set 15
    local.get 2
    f32.load offset=120
    local.set 16
    local.get 2
    f32.load offset=80
    local.set 17
    local.get 2
    f32.load offset=96
    local.set 18
    local.get 2
    f32.load offset=128
    local.set 19
    local.get 3
    i32.const 128
    i32.store offset=120
    local.get 3
    local.get 19
    f32.store offset=116
    local.get 3
    local.get 18
    f32.store offset=112
    local.get 3
    local.get 17
    f32.store offset=108
    local.get 3
    local.get 16
    f32.store offset=104
    local.get 3
    local.get 15
    f32.store offset=100
    local.get 3
    local.get 14
    f32.store offset=96
    local.get 3
    local.get 21
    f32.store offset=92
    local.get 3
    local.get 12
    f32.store offset=88
    local.get 3
    local.get 11
    f32.store offset=84
    local.get 7
    local.get 8
    local.get 4
    call $fn_2034
    local.get 3
    f32.load offset=512
    local.set 12
    local.get 3
    f32.load offset=516
    local.set 21
    local.get 2
    f32.load offset=68
    local.set 11
    local.get 2
    f32.load offset=84
    local.set 14
    local.get 2
    f32.load offset=116
    local.set 15
    local.get 2
    f32.load offset=72
    local.set 16
    local.get 2
    f32.load offset=88
    local.set 17
    local.get 2
    f32.load offset=120
    local.set 18
    local.get 2
    f32.load offset=80
    local.set 19
    local.get 2
    f32.load offset=96
    local.set 22
    local.get 2
    f32.load offset=128
    local.set 23
    local.get 3
    i32.const 128
    i32.store offset=120
    local.get 3
    local.get 23
    f32.store offset=116
    local.get 3
    local.get 22
    f32.store offset=112
    local.get 3
    local.get 19
    f32.store offset=108
    local.get 3
    local.get 18
    f32.store offset=104
    local.get 3
    local.get 17
    f32.store offset=100
    local.get 3
    local.get 16
    f32.store offset=96
    local.get 3
    local.get 15
    f32.store offset=92
    local.get 3
    local.get 14
    f32.store offset=88
    local.get 3
    local.get 11
    f32.store offset=84
    local.get 3
    i32.const 496
    i32.add
    local.get 1
    i32.const 60
    i32.add
    local.get 4
    call $fn_2034
    local.get 3
    local.get 1
    f32.load offset=68
    local.tee 11
    f32.store offset=404
    local.get 3
    local.get 11
    f32.store offset=400
    local.get 2
    f32.load offset=68
    local.set 11
    local.get 2
    f32.load offset=84
    local.set 14
    local.get 2
    f32.load offset=116
    local.set 15
    local.get 2
    f32.load offset=72
    local.set 16
    local.get 2
    f32.load offset=88
    local.set 17
    local.get 2
    f32.load offset=120
    local.set 18
    local.get 2
    f32.load offset=80
    local.set 19
    local.get 2
    f32.load offset=96
    local.set 22
    local.get 2
    f32.load offset=128
    local.set 23
    local.get 3
    i32.const 128
    i32.store offset=120
    local.get 3
    local.get 23
    f32.store offset=116
    local.get 3
    local.get 22
    f32.store offset=112
    local.get 3
    local.get 19
    f32.store offset=108
    local.get 3
    local.get 18
    f32.store offset=104
    local.get 3
    local.get 17
    f32.store offset=100
    local.get 3
    local.get 16
    f32.store offset=96
    local.get 3
    local.get 15
    f32.store offset=92
    local.get 3
    local.get 14
    f32.store offset=88
    local.get 3
    local.get 11
    f32.store offset=84
    local.get 7
    local.get 8
    local.get 4
    call $fn_2034
    local.get 3
    f32.load offset=512
    local.set 14
    local.get 3
    f32.load offset=516
    local.set 15
    local.get 2
    i32.load offset=204
    local.set 4
    local.get 2
    v128.load64_zero offset=196 align=4
    local.get 2
    i32.load offset=208
    local.set 5
    local.get 2
    i32.load
    local.tee 6
    if  ;; label = @1
      local.get 6
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 3
    local.get 6
    i32.store offset=84
    local.get 3
    i32.const 88
    i32.add
    local.get 2
    i32.const 4
    i32.add
    i32.const 192
    memory.copy
    local.get 2
    i32.load offset=212
    local.tee 6
    if  ;; label = @1
      local.get 6
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 3
    local.get 6
    i32.store offset=296
    local.get 3
    i32.const 300
    i32.add
    local.get 2
    i32.const 216
    i32.add
    i32.const 72
    memory.copy
    local.get 2
    i32.load offset=288
    local.tee 6
    if  ;; label = @1
      local.get 6
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    v128.const i32x4 0x80000002 0x80000002 0x80000002 0x80000002
    i32x4.max_s
    local.tee 26
    i32.const 2147483646
    local.get 4
    local.get 4
    i32.const 2147483646
    i32.ge_s
    select
    local.tee 7
    i32x4.replace_lane 2
    i32.const 2147483646
    local.get 5
    local.get 5
    i32.const 2147483646
    i32.ge_s
    select
    local.tee 5
    i32x4.replace_lane 3
    v128.const i32x4 0xffffffff 0xffffffff 0x00000001 0x00000001
    i32x4.add
    local.set 24
    local.get 3
    local.get 6
    i32.store offset=372
    local.get 3
    local.get 2
    v128.load offset=292 align=4
    v128.store offset=376 align=4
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
    i32.store offset=392
    local.get 2
    i32.load offset=312
    local.set 4
    local.get 3
    local.get 24
    v128.store offset=280 align=4
    local.get 3
    local.get 4
    i32.store offset=396
    local.get 3
    i32.const 400
    i32.add
    local.get 1
    i32.const 0
    local.get 3
    i32.const 84
    i32.add
    call $fn_716
    block  ;; label = @1
      local.get 3
      i32.load offset=392
      local.tee 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 4
      call $free
    end
    block  ;; label = @1
      local.get 3
      i32.load offset=372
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
      i32.load offset=8
      call_indirect (type 0)
    end
    block  ;; label = @1
      local.get 3
      i32.load offset=296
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
      i32.load offset=8
      call_indirect (type 0)
    end
    block  ;; label = @1
      local.get 3
      i32.load offset=84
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
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 3
    v128.load offset=480 align=4
    local.set 25
    block  ;; label = @1
      block  ;; label = @2
        local.get 24
        i32x4.extract_lane 2
        i64.extend_i32_s
        local.get 24
        i32x4.extract_lane 0
        i64.extend_i32_s
        i64.sub
        local.tee 27
        i64.const 0
        i64.le_s
        br_if 0 (;@2;)
        local.get 24
        i32x4.extract_lane 3
        i64.extend_i32_s
        local.get 24
        i32x4.extract_lane 1
        i64.extend_i32_s
        i64.sub
        local.tee 28
        i64.const 0
        i64.le_s
        br_if 0 (;@2;)
        local.get 27
        local.get 28
        i64.or
        i64.const 2147483647
        i64.gt_u
        br_if 0 (;@2;)
        local.get 25
        i32x4.extract_lane 2
        local.tee 4
        local.get 7
        i32.le_s
        br_if 0 (;@2;)
        local.get 25
        i32x4.extract_lane 1
        local.tee 6
        local.get 26
        i32x4.extract_lane 1
        i32.ge_s
        br_if 0 (;@2;)
        local.get 25
        i32x4.extract_lane 0
        local.tee 7
        local.get 26
        i32x4.extract_lane 0
        i32.ge_s
        br_if 0 (;@2;)
        local.get 4
        i64.extend_i32_s
        local.get 7
        i64.extend_i32_s
        i64.sub
        local.tee 27
        i64.const 0
        i64.le_s
        br_if 0 (;@2;)
        local.get 25
        i32x4.extract_lane 3
        local.tee 4
        i64.extend_i32_s
        local.get 6
        i64.extend_i32_s
        i64.sub
        local.tee 28
        i64.const 0
        i64.le_s
        br_if 0 (;@2;)
        local.get 27
        local.get 28
        i64.or
        i64.const 2147483647
        i64.gt_u
        br_if 0 (;@2;)
        local.get 4
        local.get 5
        i32.gt_s
        br_if 1 (;@1;)
      end
      local.get 2
      v128.load offset=196 align=4
      local.tee 26
      local.get 24
      local.get 25
      local.get 26
      i32x4.eq
      v128.bitselect
      local.set 24
    end
    local.get 3
    i32.const 84
    i32.add
    local.get 2
    call $fn_1214
    local.set 6
    local.get 3
    i32.load offset=400
    local.tee 2
    if  ;; label = @1
      local.get 2
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 3
    local.get 2
    i32.store offset=512
    local.get 3
    i32.const 516
    i32.add
    local.get 3
    i32.const 404
    i32.add
    i32.const 72
    memory.copy
    local.get 3
    i32.load offset=476
    local.tee 2
    if  ;; label = @1
      local.get 2
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 3
    local.get 2
    i32.store offset=588
    local.get 3
    v128.load offset=480 align=4
    local.set 25
    local.get 3
    i32.const 362396
    v128.load align=4
    v128.store offset=640 align=4
    local.get 3
    i32.const 1
    i32.store offset=628
    local.get 3
    i32.const 1
    i32.store8 offset=624
    local.get 3
    local.get 24
    v128.store offset=608 align=4
    local.get 3
    i32.const 362388
    i64.load align=4
    i64.store offset=632 align=4
    local.get 3
    local.get 25
    v128.store offset=592 align=4
    local.get 6
    i32.const 148
    i32.add
    local.get 3
    i32.const 512
    i32.add
    call $fn_1032
    block  ;; label = @1
      local.get 3
      i32.load offset=588
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 2
      local.get 2
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    block  ;; label = @1
      local.get 3
      i32.load offset=512
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 2
      local.get 2
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 3
    i32.const 0
    i32.store8 offset=680
    local.get 3
    local.get 3
    i64.load offset=672
    i64.store offset=72
    local.get 3
    local.get 3
    i32.load offset=680
    i32.store offset=80
    local.get 3
    i32.const 0
    i32.store8 offset=664
    local.get 3
    local.get 3
    i64.load offset=664
    i64.store offset=64
    local.get 3
    i32.const 692
    i32.add
    local.get 6
    local.get 3
    i32.const -64
    i32.sub
    call $fn_1504
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 3
            i32.load offset=700
            local.get 3
            i32.load offset=692
            i32.gt_s
            if  ;; label = @5
              local.get 3
              i32.load offset=704
              local.get 3
              i32.load offset=696
              i32.gt_s
              br_if 1 (;@4;)
            end
            local.get 0
            i64.const 0
            i64.store align=4
            local.get 0
            i32.const 3
            i32.store offset=32
            local.get 0
            i32.const 362388
            i64.load align=4
            i64.store offset=8 align=4
            local.get 0
            i32.const 362396
            v128.load align=4
            v128.store offset=16 align=4
            local.get 3
            i64.const 69784829952
            i64.store offset=544
            local.get 3
            v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
            v128.store offset=528
            local.get 3
            v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
            v128.store offset=512
            local.get 3
            i32.const 512
            i32.add
            local.tee 1
            f32.const 0x0p+0 (;=0;)
            f32.const 0x0p+0 (;=0;)
            call $fn_292
            local.get 0
            local.get 3
            i64.load offset=544
            i64.store offset=68 align=4
            local.get 0
            local.get 3
            v128.load offset=528
            v128.store offset=52 align=4
            local.get 0
            local.get 3
            v128.load offset=512
            v128.store offset=36 align=4
            local.get 0
            i32.const 0
            i32.store offset=76
            local.get 3
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=512 align=8
            local.get 0
            i32.const 80
            i32.add
            local.get 0
            i32.const 36
            i32.add
            local.get 1
            call $fn_583
            br 1 (;@3;)
          end
          local.get 3
          i32.const 684
          i32.add
          local.get 6
          local.get 3
          i32.const 692
          i32.add
          i32.const 0
          call $fn_1505
          local.get 3
          i32.load offset=688
          i32.eqz
          br_if 1 (;@2;)
          local.get 3
          i32.load offset=684
          local.tee 2
          i32.load
          local.set 4
          local.get 2
          i32.const 0
          i32.store
          i32.const 522
          call $fn_755
          local.tee 2
          if  ;; label = @4
            local.get 2
            i32.const 1
            i32.atomic.rmw.add offset=4
            drop
          end
          local.get 3
          local.get 2
          i32.store offset=512
          local.get 3
          i32.const 516
          i32.add
          local.get 2
          call $fn_361
          call $fn_964
          local.get 3
          i32.load offset=512
          local.tee 7
          i32.load offset=52
          local.set 2
          local.get 7
          i32.load offset=48
          local.set 5
          local.get 3
          i32.const 0
          i32.store offset=528
          local.get 3
          i64.const 0
          i64.store offset=520 align=4
          local.get 2
          local.get 5
          i32.ne
          if  ;; label = @4
            local.get 2
            local.get 5
            i32.sub
            local.tee 2
            i32.const 4
            i32.shr_s
            local.tee 8
            i32.const 1073741824
            i32.ge_u
            br_if 3 (;@1;)
            local.get 3
            local.get 2
            i32.const 2
            i32.shr_s
            local.tee 2
            call $allocate_or_abort_207
            local.tee 5
            i32.store offset=520
            local.get 3
            local.get 5
            local.get 8
            i32.const 2
            i32.shl
            i32.add
            i32.store offset=528
            local.get 2
            if  ;; label = @5
              local.get 5
              i32.const 0
              local.get 2
              memory.fill
            end
            local.get 3
            local.get 2
            local.get 5
            i32.add
            i32.store offset=524
          end
          local.get 13
          f64.promote_f32
          local.get 20
          f64.promote_f32
          f64.add
          local.get 3
          i32.const 8
          i32.store offset=716
          local.get 3
          i32.const 45778
          i32.store offset=712
          local.get 3
          local.get 3
          i64.load offset=712 align=4
          i64.store offset=56
          block  ;; label = @4
            block  ;; label = @5
              local.get 7
              local.get 3
              i32.const 56
              i32.add
              call $fn_719
              local.tee 2
              if  ;; label = @6
                local.get 3
                i32.load offset=520
                local.get 2
                i32.load offset=12
                i32.const 2
                i32.shl
                i32.add
                local.tee 5
                i32.load
                local.set 2
                local.get 5
                local.get 4
                i32.store
                local.get 2
                i32.eqz
                br_if 2 (;@4;)
                local.get 2
                i32.const -1
                i32.atomic.rmw.add offset=4
                i32.const 1
                i32.eq
                br_if 1 (;@5;)
                br 2 (;@4;)
              end
              local.get 4
              i32.eqz
              br_if 1 (;@4;)
              local.get 4
              local.tee 2
              i32.const -1
              i32.atomic.rmw.add offset=4
              i32.const 1
              i32.ne
              br_if 1 (;@4;)
            end
            local.get 2
            local.get 2
            i32.load
            i32.load offset=8
            call_indirect (type 0)
          end
          f64.const 0x1p-1 (;=0.5;)
          f64.mul
          local.get 3
          i32.const 10
          i32.store offset=716
          local.get 3
          i32.const 37106
          i32.store offset=712
          local.get 3
          local.get 3
          i64.load offset=712 align=4
          i64.store offset=48
          block  ;; label = @4
            local.get 3
            i32.load offset=512
            local.get 3
            i32.const 48
            i32.add
            call $fn_529
            local.tee 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            i32.load offset=12
            local.tee 4
            i32.const 11
            i32.ge_u
            if  ;; label = @5
              unreachable
            end
            local.get 2
            i32.load offset=16
            local.get 4
            i32.const 2
            i32.shl
            i32.const 361280
            i32.add
            i32.load
            i32.mul
            i32.const 16
            i32.ne
            br_if 0 (;@4;)
            local.get 3
            i32.const 512
            i32.add
            call $fn_528
            local.get 2
            i32.load offset=8
            i32.add
            local.get 24
            f32x4.convert_i32x4_s
            v128.const i32x4 0x3f000000 0x3f000000 0xbf000000 0xbf000000
            f32x4.add
            v128.store align=1
          end
          f32.demote_f64
          local.set 11
          local.get 3
          i32.const 15
          i32.store offset=716
          local.get 3
          i32.const 54468
          i32.store offset=712
          local.get 3
          local.get 3
          i64.load offset=712 align=4
          i64.store offset=40
          block  ;; label = @4
            local.get 3
            i32.load offset=512
            local.get 3
            i32.const 40
            i32.add
            call $fn_529
            local.tee 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            i32.load offset=12
            local.tee 4
            i32.const 11
            i32.ge_u
            if  ;; label = @5
              unreachable
            end
            local.get 2
            i32.load offset=16
            local.get 4
            i32.const 2
            i32.shl
            i32.const 361280
            i32.add
            i32.load
            i32.mul
            i32.const 4
            i32.ne
            br_if 0 (;@4;)
            local.get 3
            i32.const 512
            i32.add
            call $fn_528
            local.get 2
            i32.load offset=8
            i32.add
            local.get 11
            f32.neg
            f32.store align=1
          end
          local.get 3
          i32.const 708
          i32.add
          local.get 3
          i32.const 512
          i32.add
          call $fn_965
          local.get 3
          i32.load offset=520
          local.tee 5
          if  ;; label = @4
            local.get 5
            local.tee 4
            local.get 3
            i32.load offset=524
            local.tee 2
            i32.ne
            if  ;; label = @5
              loop  ;; label = @6
                block  ;; label = @7
                  local.get 2
                  i32.const 4
                  i32.sub
                  local.tee 2
                  i32.load
                  local.tee 4
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 4
                  i32.const -1
                  i32.atomic.rmw.add offset=4
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 4
                  local.get 4
                  i32.load
                  i32.load offset=8
                  call_indirect (type 0)
                end
                local.get 2
                local.get 5
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 3
              i32.load offset=520
              local.set 4
            end
            local.get 3
            local.get 5
            i32.store offset=524
            local.get 3
            i32.load offset=528
            drop
            local.get 4
            call $free
          end
          block  ;; label = @4
            local.get 3
            i32.load offset=516
            local.tee 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            i32.const -1
            i32.atomic.rmw.add
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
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
          block  ;; label = @4
            local.get 3
            i32.load offset=512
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
            local.get 2
            i32.load
            i32.load offset=8
            call_indirect (type 0)
          end
          local.get 3
          i32.load offset=708
          local.set 4
          local.get 3
          i32.const 0
          i32.store offset=708
          local.get 1
          f32.load offset=92
          local.set 16
          local.get 1
          f32.load offset=88
          local.set 17
          local.get 1
          i32.load offset=80
          local.set 9
          local.get 1
          f32.load offset=76
          local.set 18
          local.get 1
          f32.load offset=72
          local.set 19
          local.get 1
          i32.load offset=44
          local.set 5
          local.get 1
          i32.load offset=40
          local.set 7
          local.get 3
          f32.load offset=504
          local.set 22
          local.get 3
          f32.load offset=508
          local.set 23
          local.get 3
          f32.load offset=496
          local.set 13
          local.get 3
          f32.load offset=500
          local.set 20
          i32.const 516
          call $fn_755
          local.tee 1
          if  ;; label = @4
            local.get 1
            i32.const 1
            i32.atomic.rmw.add offset=4
            drop
          end
          local.get 3
          local.get 1
          i32.store offset=512
          local.get 3
          i32.const 516
          i32.add
          local.get 1
          call $fn_361
          call $fn_964
          local.get 3
          i32.load offset=512
          local.tee 8
          i32.load offset=52
          local.set 1
          local.get 8
          i32.load offset=48
          local.set 2
          local.get 3
          i32.const 0
          i32.store offset=528
          local.get 3
          i64.const 0
          i64.store offset=520 align=4
          local.get 1
          local.get 2
          i32.ne
          if  ;; label = @4
            local.get 1
            local.get 2
            i32.sub
            local.tee 1
            i32.const 4
            i32.shr_s
            local.tee 10
            i32.const 1073741824
            i32.ge_u
            br_if 3 (;@1;)
            local.get 3
            local.get 1
            i32.const 2
            i32.shr_s
            local.tee 1
            call $allocate_or_abort_207
            local.tee 2
            i32.store offset=520
            local.get 3
            local.get 2
            local.get 10
            i32.const 2
            i32.shl
            i32.add
            i32.store offset=528
            local.get 1
            if  ;; label = @5
              local.get 2
              i32.const 0
              local.get 1
              memory.fill
            end
            local.get 3
            local.get 1
            local.get 2
            i32.add
            i32.store offset=524
          end
          local.get 3
          i32.const 9
          i32.store offset=716
          local.get 3
          i32.const 45760
          i32.store offset=712
          local.get 3
          local.get 3
          i64.load offset=712 align=4
          i64.store offset=32
          block  ;; label = @4
            block  ;; label = @5
              local.get 8
              local.get 3
              i32.const 32
              i32.add
              call $fn_719
              local.tee 1
              if  ;; label = @6
                local.get 3
                i32.load offset=520
                local.get 1
                i32.load offset=12
                i32.const 2
                i32.shl
                i32.add
                local.tee 1
                i32.load
                local.set 2
                local.get 1
                local.get 4
                i32.store
                local.get 2
                i32.eqz
                br_if 2 (;@4;)
                local.get 2
                i32.const -1
                i32.atomic.rmw.add offset=4
                i32.const 1
                i32.eq
                br_if 1 (;@5;)
                br 2 (;@4;)
              end
              local.get 4
              i32.eqz
              br_if 1 (;@4;)
              local.get 4
              local.tee 2
              i32.const -1
              i32.atomic.rmw.add offset=4
              i32.const 1
              i32.ne
              br_if 1 (;@4;)
            end
            local.get 2
            local.get 2
            i32.load
            i32.load offset=8
            call_indirect (type 0)
          end
          local.get 3
          i32.const 20
          i32.store offset=716
          local.get 3
          i32.const 60040
          i32.store offset=712
          local.get 3
          local.get 3
          i64.load offset=712 align=4
          i64.store offset=24
          block  ;; label = @4
            local.get 3
            i32.load offset=512
            local.get 3
            i32.const 24
            i32.add
            call $fn_529
            local.tee 1
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            i32.load offset=12
            local.tee 2
            i32.const 11
            i32.ge_u
            if  ;; label = @5
              unreachable
            end
            local.get 1
            i32.load offset=16
            local.get 2
            i32.const 2
            i32.shl
            i32.const 361280
            i32.add
            i32.load
            i32.mul
            i32.const 16
            i32.ne
            br_if 0 (;@4;)
            local.get 3
            i32.const 512
            i32.add
            call $fn_528
            local.get 1
            i32.load offset=8
            i32.add
            local.tee 1
            f32.const 0x0p+0 (;=0;)
            f32.const 0x1p+0 (;=1;)
            f32.const -0x1p+0 (;=-1;)
            local.get 7
            select
            local.get 7
            i32.const 1
            i32.eq
            select
            f32.store offset=12 align=1
            local.get 1
            local.get 9
            f32.convert_i32_s
            f32.store offset=8 align=1
            local.get 1
            local.get 16
            f32.store offset=4 align=1
            local.get 1
            local.get 11
            f32.store align=1
          end
          local.get 3
          i32.const 22
          i32.store offset=716
          local.get 3
          i32.const 57839
          i32.store offset=712
          local.get 3
          local.get 3
          i64.load offset=712 align=4
          i64.store offset=16
          block  ;; label = @4
            local.get 3
            i32.load offset=512
            local.get 3
            i32.const 16
            i32.add
            call $fn_529
            local.tee 1
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            i32.load offset=12
            local.tee 2
            i32.const 11
            i32.ge_u
            if  ;; label = @5
              unreachable
            end
            local.get 1
            i32.load offset=16
            local.get 2
            i32.const 2
            i32.shl
            i32.const 361280
            i32.add
            i32.load
            i32.mul
            i32.const 16
            i32.ne
            br_if 0 (;@4;)
            local.get 3
            i32.const 512
            i32.add
            call $fn_528
            local.get 1
            i32.load offset=8
            i32.add
            local.tee 1
            local.get 19
            f32.store offset=12 align=1
            local.get 1
            local.get 12
            f64.promote_f32
            local.get 21
            f64.promote_f32
            f64.add
            f64.const 0x1p-1 (;=0.5;)
            f64.mul
            f32.demote_f64
            f32.store offset=8 align=1
            local.get 1
            local.get 23
            f32.store offset=4 align=1
            local.get 1
            local.get 22
            f32.store align=1
          end
          local.get 3
          i32.const 21
          i32.store offset=716
          local.get 3
          i32.const 57817
          i32.store offset=712
          local.get 3
          local.get 3
          i64.load offset=712 align=4
          i64.store offset=8
          block  ;; label = @4
            local.get 3
            i32.load offset=512
            local.get 3
            i32.const 8
            i32.add
            call $fn_529
            local.tee 1
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            i32.load offset=12
            local.tee 2
            i32.const 11
            i32.ge_u
            if  ;; label = @5
              unreachable
            end
            local.get 1
            i32.load offset=16
            local.get 2
            i32.const 2
            i32.shl
            i32.const 361280
            i32.add
            i32.load
            i32.mul
            i32.const 16
            i32.ne
            br_if 0 (;@4;)
            local.get 3
            i32.const 512
            i32.add
            call $fn_528
            local.get 1
            i32.load offset=8
            i32.add
            local.tee 1
            local.get 18
            f32.store offset=12 align=1
            local.get 1
            f32.const 0x1p+0 (;=1;)
            local.get 14
            f64.promote_f32
            local.get 15
            f64.promote_f32
            f64.add
            f64.const 0x1p-1 (;=0.5;)
            f64.mul
            f32.demote_f64
            local.tee 11
            local.get 11
            f32.mul
            local.get 13
            local.get 13
            f32.mul
            local.get 20
            local.get 20
            f32.mul
            f32.add
            f32.add
            local.tee 12
            f32.sqrt
            f32.div
            f32.const 0x0p+0 (;=0;)
            local.get 12
            f32.const 0x0p+0 (;=0;)
            f32.ne
            select
            local.tee 12
            local.get 11
            f32.mul
            f32.store offset=8 align=1
            local.get 1
            local.get 20
            local.get 12
            f32.mul
            f32.store offset=4 align=1
            local.get 1
            local.get 13
            local.get 12
            f32.mul
            f32.store align=1
          end
          local.get 3
          i32.const 10
          i32.store offset=716
          local.get 3
          i32.const 39222
          i32.store offset=712
          local.get 3
          local.get 3
          i64.load offset=712 align=4
          i64.store
          block  ;; label = @4
            local.get 3
            i32.load offset=512
            local.get 3
            call $fn_529
            local.tee 1
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            i32.load offset=12
            local.tee 2
            i32.const 11
            i32.ge_u
            if  ;; label = @5
              unreachable
            end
            local.get 1
            i32.load offset=16
            local.get 2
            i32.const 2
            i32.shl
            i32.const 361280
            i32.add
            i32.load
            i32.mul
            i32.const 12
            i32.ne
            br_if 0 (;@4;)
            local.get 3
            i32.const 512
            i32.add
            call $fn_528
            local.get 1
            i32.load offset=8
            i32.add
            local.tee 1
            local.get 17
            f32.const 0x1.fep+7 (;=255;)
            f32.div
            local.tee 13
            local.get 5
            i32.const 255
            i32.and
            f32.convert_i32_u
            f32.mul
            f32.store offset=8 align=1
            local.get 1
            local.get 13
            local.get 5
            i32.const 8
            i32.shr_u
            i32.const 255
            i32.and
            f32.convert_i32_u
            f32.mul
            f32.store offset=4 align=1
            local.get 1
            local.get 13
            local.get 5
            i32.const 16
            i32.shr_u
            i32.const 255
            i32.and
            f32.convert_i32_u
            f32.mul
            f32.store align=1
          end
          local.get 3
          i32.const 712
          i32.add
          local.get 3
          i32.const 512
          i32.add
          call $fn_965
          local.get 3
          i32.load offset=520
          local.tee 1
          if  ;; label = @4
            local.get 1
            local.tee 4
            local.get 3
            i32.load offset=524
            local.tee 2
            i32.ne
            if  ;; label = @5
              loop  ;; label = @6
                block  ;; label = @7
                  local.get 2
                  i32.const 4
                  i32.sub
                  local.tee 2
                  i32.load
                  local.tee 4
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 4
                  i32.const -1
                  i32.atomic.rmw.add offset=4
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 4
                  local.get 4
                  i32.load
                  i32.load offset=8
                  call_indirect (type 0)
                end
                local.get 1
                local.get 2
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 3
              i32.load offset=520
              local.set 4
            end
            local.get 3
            local.get 1
            i32.store offset=524
            local.get 3
            i32.load offset=528
            drop
            local.get 4
            call $free
          end
          block  ;; label = @4
            local.get 3
            i32.load offset=516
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
            i32.load offset=4
            local.tee 2
            if  ;; label = @5
              local.get 1
              i32.load offset=12
              local.get 1
              i32.load offset=8
              local.get 2
              call_indirect (type 2)
            end
            local.get 1
            call $free
          end
          block  ;; label = @4
            local.get 3
            i32.load offset=512
            local.tee 1
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 1
            local.get 1
            i32.load
            i32.load offset=8
            call_indirect (type 0)
          end
          block  ;; label = @4
            local.get 3
            i32.load offset=708
            local.tee 1
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 1
            local.get 1
            i32.load
            i32.load offset=8
            call_indirect (type 0)
          end
          local.get 0
          local.get 6
          local.get 3
          i32.const 712
          i32.add
          local.get 3
          i32.const 692
          i32.add
          i32.const 0
          call $fn_1503
          local.get 3
          i32.load offset=712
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
        local.get 6
        call $fn_1213
        block  ;; label = @3
          local.get 3
          i32.load offset=476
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
        block  ;; label = @3
          local.get 3
          i32.load offset=400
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
        local.get 3
        i32.const 720
        i32.add
        global.set 0
        return
      end
      unreachable
    end
    call $fn_225
    unreachable)
  ;; Function 9362
  ;; Public source: (anonymous namespace)::SkLightingImageFilter::flatten(SkWriteBuffer&) const | src/effects/imagefilters/SkLightingImageFilter.cpp | match: exact
  ;; Initial table slot: 3344
  (func $fn_9362 (type 2) (param i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    local.get 1
    call $fn_859
    local.get 1
    local.get 0
    i32.load offset=40
    local.get 1
    i32.load
    i32.load offset=28
    call_indirect (type 2)
    local.get 1
    local.get 0
    i32.load offset=44
    local.get 1
    i32.load
    i32.load offset=48
    call_indirect (type 2)
    local.get 2
    local.get 0
    i64.load offset=48
    i64.store offset=8
    local.get 1
    local.get 2
    i32.const 8
    i32.add
    local.tee 3
    local.get 1
    i32.load
    i32.load offset=64
    call_indirect (type 2)
    local.get 1
    local.get 0
    f32.load offset=56
    local.get 1
    i32.load
    i32.load offset=20
    call_indirect (type 20)
    local.get 2
    local.get 0
    i64.load offset=60 align=4
    i64.store offset=8 align=4
    local.get 1
    local.get 3
    local.get 1
    i32.load
    i32.load offset=64
    call_indirect (type 2)
    local.get 1
    local.get 0
    f32.load offset=68
    local.get 1
    i32.load
    i32.load offset=20
    call_indirect (type 20)
    local.get 1
    local.get 0
    f32.load offset=72
    local.get 1
    i32.load
    i32.load offset=20
    call_indirect (type 20)
    local.get 1
    local.get 0
    f32.load offset=76
    local.get 1
    i32.load
    i32.load offset=20
    call_indirect (type 20)
    local.get 1
    local.get 0
    i32.load offset=80
    local.get 1
    i32.load
    i32.load offset=28
    call_indirect (type 2)
    local.get 1
    local.get 0
    f32.load offset=84
    local.get 1
    i32.load
    i32.load offset=20
    call_indirect (type 20)
    local.get 1
    local.get 0
    f32.load offset=88
    local.get 1
    i32.load
    i32.load offset=20
    call_indirect (type 20)
    local.get 1
    local.get 0
    f32.load offset=92
    local.get 1
    i32.load
    i32.load offset=20
    call_indirect (type 20)
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 9363
  ;; Public source: (anonymous namespace)::SkLightingImageFilter::getTypeName() const | src/effects/imagefilters/SkLightingImageFilter.cpp | match: exact
  ;; Initial table slot: 3343
  (func $fn_9363 (type 1) (param i32) (result i32)
    i32.const 40595)
  ;; Function 9364
  ;; Initial table slot: 3342
  (func $fn_9364 (type 1) (param i32) (result i32)
    i32.const 3338)
  ;; Function 9365
  ;; Initial table slot: 3340
  (func $fn_9365 (type 2) (param i32 i32)
    (local i32 i32 f32 f32)
    global.get 0
    i32.const 128
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i32.const 0
    i32.store8 offset=104
    local.get 2
    i32.const 0
    i32.store8 offset=88
    local.get 2
    i64.const 17179869184
    i64.store offset=120 align=4
    local.get 2
    local.get 2
    i32.const 108
    i32.add
    i32.store offset=116
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.const 88
        i32.add
        local.get 1
        i32.const 1
        call $fn_644
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.const 0
          i32.store
          br 1 (;@2;)
        end
        local.get 2
        i32.const 48
        i32.add
        local.get 1
        call $fn_5172
        local.get 1
        call $fn_293
        local.set 4
        local.get 1
        call $fn_293
        local.set 5
        local.get 2
        local.get 1
        call $fn_293
        f32.store offset=44
        local.get 2
        local.get 5
        f32.store offset=40
        local.get 2
        local.get 4
        f32.store offset=36
        local.get 2
        i32.const 1
        i32.store offset=32
        local.get 2
        i32.load offset=120
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 2
        i32.load offset=116
        i32.load
        local.tee 1
        if  ;; label = @3
          local.get 1
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
        end
        local.get 2
        local.get 1
        i32.store offset=24
        local.get 2
        local.get 2
        i32.load8_u offset=104
        i32.store8 offset=16
        local.get 2
        local.get 2
        v128.load offset=88 align=4
        v128.store align=8
        local.get 2
        i32.const 28
        i32.add
        local.get 2
        i32.const 48
        i32.add
        local.get 2
        i32.const 32
        i32.add
        local.get 2
        i32.const 24
        i32.add
        local.get 2
        call $fn_2027
        local.get 2
        i32.load offset=28
        local.set 1
        local.get 2
        i32.const 0
        i32.store offset=28
        local.get 0
        local.get 1
        i32.store
        local.get 2
        i32.load offset=24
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
      i32.load offset=120
      local.tee 0
      if  ;; label = @2
        local.get 2
        i32.load offset=116
        local.tee 1
        local.get 0
        i32.const 2
        i32.shl
        i32.add
        local.set 3
        loop  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.load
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
          local.get 1
          i32.const 4
          i32.add
          local.tee 1
          local.get 3
          i32.lt_u
          br_if 0 (;@3;)
        end
      end
      local.get 2
      i32.load8_u offset=124
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 2
        i32.load offset=116
        call $free_if_nonzero_208
      end
      local.get 2
      i32.const 128
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 9366
  ;; Initial table slot: 3339
  (func $fn_9366 (type 2) (param i32 i32)
    (local i32 i32 f32 f32)
    global.get 0
    i32.const 128
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i32.const 0
    i32.store8 offset=104
    local.get 2
    i32.const 0
    i32.store8 offset=88
    local.get 2
    i64.const 17179869184
    i64.store offset=120 align=4
    local.get 2
    local.get 2
    i32.const 108
    i32.add
    i32.store offset=116
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.const 88
        i32.add
        local.get 1
        i32.const 1
        call $fn_644
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.const 0
          i32.store
          br 1 (;@2;)
        end
        local.get 2
        i32.const 48
        i32.add
        local.get 1
        call $fn_5172
        local.get 1
        call $fn_293
        local.set 4
        local.get 1
        call $fn_293
        local.set 5
        local.get 2
        i32.const 0
        i32.store offset=44
        local.get 2
        local.get 5
        f32.store offset=40
        local.get 2
        local.get 4
        f32.store offset=36
        local.get 2
        i32.const 0
        i32.store offset=32
        local.get 2
        i32.load offset=120
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 2
        i32.load offset=116
        i32.load
        local.tee 1
        if  ;; label = @3
          local.get 1
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
        end
        local.get 2
        local.get 1
        i32.store offset=24
        local.get 2
        local.get 2
        i32.load8_u offset=104
        i32.store8 offset=16
        local.get 2
        local.get 2
        v128.load offset=88 align=4
        v128.store align=8
        local.get 2
        i32.const 28
        i32.add
        local.get 2
        i32.const 48
        i32.add
        local.get 2
        i32.const 32
        i32.add
        local.get 2
        i32.const 24
        i32.add
        local.get 2
        call $fn_2027
        local.get 2
        i32.load offset=28
        local.set 1
        local.get 2
        i32.const 0
        i32.store offset=28
        local.get 0
        local.get 1
        i32.store
        local.get 2
        i32.load offset=24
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
      i32.load offset=120
      local.tee 0
      if  ;; label = @2
        local.get 2
        i32.load offset=116
        local.tee 1
        local.get 0
        i32.const 2
        i32.shl
        i32.add
        local.set 3
        loop  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.load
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
          local.get 1
          i32.const 4
          i32.add
          local.tee 1
          local.get 3
          i32.lt_u
          br_if 0 (;@3;)
        end
      end
      local.get 2
      i32.load8_u offset=124
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 2
        i32.load offset=116
        call $free_if_nonzero_208
      end
      local.get 2
      i32.const 128
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 9367
  ;; Initial table slot: 3338
  (func $fn_9367 (type 2) (param i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 160
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i32.const 0
    i32.store8 offset=136
    local.get 2
    i32.const 0
    i32.store8 offset=120
    local.get 2
    i64.const 17179869184
    i64.store offset=152 align=4
    local.get 2
    local.get 2
    i32.const 140
    i32.add
    i32.store offset=148
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.const 120
        i32.add
        local.get 1
        i32.const 1
        call $fn_644
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.const 0
          i32.store
          br 1 (;@2;)
        end
        local.get 1
        call $fn_269
        local.tee 3
        i32.const 3
        i32.ge_u
        if  ;; label = @3
          local.get 1
          i32.load8_u offset=97
          i32.eqz
          if  ;; label = @4
            local.get 1
            i32.const 1
            i32.store8 offset=97
            local.get 1
            local.get 1
            i32.load offset=4
            i32.store
          end
        end
        local.get 2
        i32.const 0
        local.get 3
        local.get 1
        i32.load8_u offset=97
        select
        i32.store offset=80
        local.get 2
        local.get 1
        call $fn_269
        i32.store offset=84
        local.get 1
        local.get 2
        i32.const -64
        i32.sub
        call $fn_2463
        local.get 2
        local.get 2
        i64.load offset=64
        i64.store offset=88 align=4
        local.get 2
        local.get 2
        i32.load offset=72
        i32.store offset=96
        local.get 1
        local.get 2
        i32.const 48
        i32.add
        call $fn_2463
        local.get 2
        local.get 2
        i64.load offset=48
        i64.store offset=100 align=4
        local.get 2
        local.get 2
        i32.load offset=56
        i32.store offset=108
        local.get 2
        local.get 1
        call $fn_293
        f32.store offset=112
        local.get 2
        local.get 1
        call $fn_293
        f32.store offset=116
        local.get 1
        call $fn_269
        local.tee 3
        i32.const 3
        i32.ge_u
        if  ;; label = @3
          local.get 1
          i32.load8_u offset=97
          i32.eqz
          if  ;; label = @4
            local.get 1
            i32.const 1
            i32.store8 offset=97
            local.get 1
            local.get 1
            i32.load offset=4
            i32.store
          end
        end
        local.get 2
        i32.const 0
        local.get 3
        local.get 1
        i32.load8_u offset=97
        select
        i32.store offset=32
        local.get 2
        local.get 1
        call $fn_293
        f32.store offset=36
        local.get 2
        local.get 1
        call $fn_293
        f32.store offset=40
        local.get 2
        local.get 1
        call $fn_293
        f32.store offset=44
        local.get 1
        i32.load8_u offset=97
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 0
          i32.const 0
          i32.store
          br 1 (;@2;)
        end
        local.get 2
        i32.load offset=152
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 2
        i32.load offset=148
        i32.load
        local.tee 1
        if  ;; label = @3
          local.get 1
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
        end
        local.get 2
        local.get 1
        i32.store offset=24
        local.get 2
        local.get 2
        i32.load8_u offset=136
        i32.store8 offset=16
        local.get 2
        local.get 2
        v128.load offset=120 align=4
        v128.store align=8
        local.get 2
        i32.const 28
        i32.add
        local.get 2
        i32.const 80
        i32.add
        local.get 2
        i32.const 32
        i32.add
        local.get 2
        i32.const 24
        i32.add
        local.get 2
        call $fn_2027
        local.get 2
        i32.load offset=28
        local.set 1
        local.get 2
        i32.const 0
        i32.store offset=28
        local.get 0
        local.get 1
        i32.store
        local.get 2
        i32.load offset=24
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
      i32.load offset=152
      local.tee 0
      if  ;; label = @2
        local.get 2
        i32.load offset=148
        local.tee 1
        local.get 0
        i32.const 2
        i32.shl
        i32.add
        local.set 3
        loop  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.load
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
          local.get 1
          i32.const 4
          i32.add
          local.tee 1
          local.get 3
          i32.lt_u
          br_if 0 (;@3;)
        end
      end
      local.get 2
      i32.load8_u offset=156
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 2
        i32.load offset=148
        call $free_if_nonzero_208
      end
      local.get 2
      i32.const 160
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 9368
  ;; Initial table slot: 3335
  (func $fn_9368 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    local.get 1
    i32.load8_u offset=44
    local.set 3
    local.get 1
    i32.load offset=40
    local.tee 1
    if  ;; label = @1
      local.get 1
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 5
    local.get 1
    i32.store offset=12
    global.get 0
    i32.const 2784
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    i32.const 68
    i32.add
    local.get 2
    local.get 2
    i32.const 196
    i32.add
    local.get 3
    i32.const 1
    i32.and
    local.tee 6
    i32.eqz
    i32.const 1
    i32.const 0
    call $fn_1347
    local.tee 2
    i32.load8_u offset=2692
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 4
      i32.const 16
      i32.add
      local.tee 1
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store align=4
      local.get 1
      i32.const 0
      i32.store offset=48
      local.get 1
      i64.const 4647714815446351872
      i64.store offset=40 align=4
      local.get 1
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=16 align=4
      local.get 1
      i64.const 4575657221408423936
      i64.store offset=32 align=4
      local.get 5
      i32.load offset=12
      local.tee 3
      if  ;; label = @2
        local.get 3
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
      end
      local.get 4
      local.get 3
      i32.store offset=12
      local.get 1
      local.get 4
      i32.const 12
      i32.add
      call $fn_436
      block  ;; label = @2
        local.get 4
        i32.load offset=12
        local.tee 3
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
      local.get 1
      local.get 1
      i32.load offset=48
      i32.const -3
      i32.and
      i32.const 2
      i32.const 0
      local.get 6
      select
      i32.or
      i32.store offset=48
      local.get 1
      i32.const 1
      call $fn_519
      local.get 2
      local.get 1
      local.get 2
      i32.load
      i32.load offset=88
      call_indirect (type 2)
      local.get 1
      call $fn_249
      drop
    end
    local.get 0
    local.get 2
    call $fn_1346
    local.get 2
    i32.load8_u offset=2692
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 2
      call $fn_542
      drop
    end
    local.get 4
    i32.const 2784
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
  ;; Function 9369
  ;; Public source: (anonymous namespace)::SkShaderImageFilter::flatten(SkWriteBuffer&) const | src/effects/imagefilters/SkShaderImageFilter.cpp | match: exact
  ;; Initial table slot: 3331
  (func $fn_9369 (type 2) (param i32 i32)
    local.get 0
    local.get 1
    call $fn_859
    local.get 1
    local.get 0
    i32.load offset=40
    local.get 1
    i32.load
    i32.load offset=44
    call_indirect (type 2)
    local.get 1
    local.get 0
    i32.load8_u offset=44
    local.get 1
    i32.load
    i32.load offset=16
    call_indirect (type 2))
  ;; Function 9370
  ;; Public source: (anonymous namespace)::SkShaderImageFilter::getTypeName() const | src/effects/imagefilters/SkShaderImageFilter.cpp | match: exact
  ;; Initial table slot: 3330
  (func $fn_9370 (type 1) (param i32) (result i32)
    i32.const 40438)
  ;; Function 9371
  ;; Initial table slot: 3329
  (func $fn_9371 (type 1) (param i32) (result i32)
    i32.const 3326)
  ;; Function 9372
  ;; Initial table slot: 3326
  (func $fn_9372 (type 2) (param i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 128
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i32.const 0
    i32.store8 offset=104
    local.get 2
    i32.const 0
    i32.store8 offset=88
    local.get 2
    i64.const 17179869184
    i64.store offset=120 align=4
    local.get 2
    local.get 2
    i32.const 108
    i32.add
    i32.store offset=116
    block  ;; label = @1
      local.get 2
      i32.const 88
      i32.add
      local.get 1
      i32.const 0
      call $fn_644
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 1
        i32.load offset=24
        i32.const 1
        i32.sub
        i32.const 93
        i32.le_u
        if  ;; label = @3
          local.get 2
          i32.const 32
          i32.add
          local.get 1
          call $fn_5148
          block  ;; label = @4
            local.get 2
            i32.load offset=36
            local.tee 1
            if  ;; label = @5
              local.get 1
              if  ;; label = @6
                local.get 1
                i32.const 1
                i32.atomic.rmw.add offset=4
                drop
              end
              local.get 2
              local.get 1
              i32.store offset=28
              local.get 2
              i32.load offset=28
              local.set 3
              br 1 (;@4;)
            end
            local.get 2
            local.get 2
            v128.load offset=56 align=4
            v128.store offset=8 align=8
            local.get 2
            i32.const 0
            i32.store offset=4
            local.get 2
            i32.const 28
            i32.add
            local.get 2
            i32.const 8
            i32.add
            local.get 2
            i32.const 4
            i32.add
            call $fn_971
            local.get 2
            i32.load offset=28
            local.set 3
            local.get 2
            i32.const 0
            i32.store offset=28
            local.get 2
            i32.load offset=4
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
          local.get 2
          i32.load offset=80
          i32.const 2
          i32.and
          i32.const 1
          i32.shr_u
          local.set 1
          local.get 2
          i32.const 32
          i32.add
          call $fn_249
          drop
          br 1 (;@2;)
        end
        local.get 1
        i32.const 7
        call $fn_459
        local.set 3
        local.get 1
        call $fn_541
        local.set 1
      end
      local.get 2
      local.get 3
      i32.store
      local.get 2
      local.get 2
      i32.load8_u offset=104
      i32.store8 offset=48
      local.get 2
      local.get 2
      v128.load offset=88 align=4
      v128.store offset=32 align=8
      local.get 2
      i32.const 8
      i32.add
      local.get 2
      local.get 1
      local.get 2
      i32.const 32
      i32.add
      call $via_image_filter_make_shader_2028
      local.get 2
      i32.load offset=8
      local.set 1
      local.get 2
      i32.const 0
      i32.store offset=8
      local.get 0
      local.get 1
      i32.store
      local.get 2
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
    i32.load offset=120
    local.tee 0
    if  ;; label = @1
      local.get 2
      i32.load offset=116
      local.tee 1
      local.get 0
      i32.const 2
      i32.shl
      i32.add
      local.set 3
      loop  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.load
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
        local.get 1
        i32.const 4
        i32.add
        local.tee 1
        local.get 3
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 2
    i32.load8_u offset=124
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 2
      i32.load offset=116
      call $free_if_nonzero_208
    end
    local.get 2
    i32.const 128
    i32.add
    global.set 0)
  ;; Function 9373
  ;; Public source: SkTableColorFilter::getTypeName() const | src/effects/colorfilters/SkTableColorFilter.cpp | match: exact
  ;; Initial table slot: 3322
  (func $fn_9373 (type 1) (param i32) (result i32)
    i32.const 40118)
  ;; Function 9374
  ;; Initial table slot: 3321
  (func $fn_9374 (type 1) (param i32) (result i32)
    i32.const 3318)
  ;; Function 9375
  ;; Initial table slot: 3318
  (func $fn_9375 (type 2) (param i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i32.const 12
    i32.add
    local.set 4
    global.get 0
    i32.const 1024
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      local.get 1
      local.get 2
      i32.const 1024
      i32.const 1
      call $fn_751
      if  ;; label = @2
        local.get 4
        local.get 2
        local.get 2
        i32.const 256
        i32.add
        local.get 2
        i32.const 512
        i32.add
        local.get 2
        i32.const 768
        i32.add
        call $fn_5175
        br 1 (;@1;)
      end
      local.get 4
      i32.const 0
      i32.store
    end
    local.get 2
    i32.const 1024
    i32.add
    global.set 0
    block  ;; label = @1
      local.get 3
      i32.load offset=12
      local.tee 1
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      i32.const 12
      call $allocate_or_abort_207
      local.set 2
      local.get 3
      i32.const 0
      i32.store offset=12
      local.get 2
      i32.const 940524
      i32.store
      local.get 2
      i32.const 1
      i32.store offset=4
      local.get 1
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
      local.get 2
      local.get 1
      i32.store offset=8
      local.get 1
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 1
        local.get 1
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      local.get 3
      i32.load offset=12
      local.set 1
      local.get 0
      local.get 2
      i32.store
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
      local.get 1
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 9376
  ;; Initial table slot: 3323
  (func $fn_9376 (type 2) (param i32 i32)
    local.get 1
    local.get 0
    i32.load offset=8
    i32.load offset=12
    i32.const 1024
    local.get 1
    i32.load
    i32.load offset=12
    call_indirect (type 4))
  ;; Function 9377
  ;; Public source: SkTableColorFilter::appendStages(SkStageRec const&, bool) const | src/effects/colorfilters/SkTableColorFilter.cpp | match: exact
  ;; Initial table slot: 3324
  (func $fn_9377 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32)
    local.get 1
    i32.load
    local.set 4
    local.get 2
    i32.eqz
    if  ;; label = @1
      local.get 4
      i32.const 115
      i32.const 0
      call $via_image_encode_to_bytes_227
    end
    i32.const 0
    local.get 1
    i32.load offset=4
    local.tee 3
    i32.load offset=4
    local.tee 1
    i32.sub
    i32.const 3
    i32.and
    local.tee 5
    i32.const 16
    i32.or
    local.get 3
    i32.load offset=8
    local.get 1
    i32.sub
    i32.gt_u
    if  ;; label = @1
      local.get 3
      i32.const 16
      i32.const 4
      call $fn_232
      i32.const 0
      local.get 3
      i32.load offset=4
      local.tee 1
      i32.sub
      i32.const 3
      i32.and
      local.set 5
    end
    local.get 3
    local.get 1
    local.get 5
    i32.add
    local.tee 1
    i32.const 16
    i32.add
    i32.store offset=4
    local.get 1
    local.get 0
    i32.load offset=8
    local.tee 3
    i32.load offset=12
    local.tee 0
    i32.store offset=12
    local.get 1
    local.get 0
    local.get 3
    i32.load offset=16
    local.tee 3
    i32.add
    i32.store
    local.get 1
    local.get 0
    local.get 3
    i32.const 3
    i32.mul
    i32.add
    i32.store offset=8
    local.get 1
    local.get 0
    local.get 3
    i32.const 1
    i32.shl
    i32.add
    i32.store offset=4
    local.get 4
    i32.const 172
    local.get 1
    call $via_image_encode_to_bytes_227
    block  ;; label = @1
      local.get 2
      if  ;; label = @2
        local.get 1
        i32.load offset=12
        i32.load8_u offset=255
        i32.const 255
        i32.eq
        br_if 1 (;@1;)
      end
      local.get 4
      i32.const 6
      i32.const 0
      call $via_image_encode_to_bytes_227
    end
    i32.const 1)
  ;; Function 9378
  ;; Initial table slot: 3317
  (func $fn_9378 (type 0) (param i32)
    local.get 0
    i32.const 940504
    i32.store
    local.get 0
    i32.const 8
    i32.add
    call $fn_246
    local.get 0
    call $free)
  ;; Function 9379
  ;; Initial table slot: 3316
  (func $fn_9379 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 940504
    i32.store
    local.get 0
    i32.const 8
    i32.add
    call $fn_246
    local.get 0)
  ;; Function 9380
  ;; Public source: SkWorkingFormatColorFilter::getTypeName() const | src/effects/colorfilters/SkWorkingFormatColorFilter.cpp | match: exact
  ;; Initial table slot: 3308
  (func $fn_9380 (type 1) (param i32) (result i32)
    i32.const 39998)
  ;; Function 9381
  ;; Initial table slot: 3307
  (func $fn_9381 (type 1) (param i32) (result i32)
    i32.const 3304)
  ;; Function 9382
  ;; Initial table slot: 3304
  (func $fn_9382 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 112
    i32.sub
    local.tee 2
    global.set 0
    local.get 1
    i32.const 0
    call $fn_459
    local.set 5
    local.get 1
    call $fn_541
    local.set 6
    local.get 1
    call $fn_541
    local.set 7
    local.get 1
    call $fn_541
    local.get 6
    i32.eqz
    if  ;; label = @1
      local.get 2
      i32.const 7
      i32.store offset=40
      local.get 2
      local.get 2
      i32.const 84
      i32.add
      i32.store offset=36
      local.get 2
      local.get 2
      i64.load offset=36 align=4
      i64.store offset=16
      local.get 1
      local.get 2
      i32.const 16
      i32.add
      call $fn_1725
      drop
    end
    local.get 7
    i32.eqz
    if  ;; label = @1
      local.get 2
      i32.const 9
      i32.store offset=32
      local.get 2
      local.get 2
      i32.const 48
      i32.add
      i32.store offset=28
      local.get 2
      local.get 2
      i64.load offset=28 align=4
      i64.store offset=8
      local.get 1
      local.get 2
      i32.const 8
      i32.add
      call $fn_1725
      drop
    end
    i32.eqz
    if  ;; label = @1
      local.get 1
      call $fn_269
      local.tee 4
      i32.const 4
      i32.ge_u
      if  ;; label = @2
        local.get 1
        i32.load8_u offset=97
        i32.eqz
        if  ;; label = @3
          local.get 1
          i32.const 1
          i32.store8 offset=97
          local.get 1
          local.get 1
          i32.load offset=4
          i32.store
        end
      end
      local.get 2
      i32.const 0
      local.get 4
      local.get 1
      i32.load8_u offset=97
      select
      i32.store offset=44
      local.get 2
      i32.const 44
      i32.add
      local.set 4
    end
    local.get 5
    if  ;; label = @1
      i32.const 92
      call $allocate_or_abort_207
      local.tee 3
      i32.const 1
      i32.store8 offset=88
      local.get 3
      i32.const 1
      i32.store8 offset=80
      local.get 3
      i32.const 1
      i32.store8 offset=40
      local.get 3
      i32.const 1
      i32.store offset=4
      local.get 3
      i32.const 940440
      i32.store
      local.get 6
      i32.eqz
      if  ;; label = @2
        local.get 3
        local.get 2
        v128.load offset=84 align=4
        v128.store offset=12 align=4
        local.get 3
        local.get 2
        i32.load offset=108
        i32.store offset=36
        local.get 3
        local.get 2
        i64.load offset=100 align=4
        i64.store offset=28 align=4
        local.get 3
        i32.const 0
        i32.store8 offset=40
      end
      local.get 7
      i32.eqz
      if  ;; label = @2
        local.get 3
        local.get 2
        v128.load offset=48 align=4
        v128.store offset=44 align=4
        local.get 3
        local.get 2
        i32.load offset=80
        i32.store offset=76
        local.get 3
        local.get 2
        i32.const -64
        i32.sub
        v128.load align=4
        v128.store offset=60 align=4
        local.get 3
        i32.const 0
        i32.store8 offset=80
      end
      local.get 4
      if  ;; label = @2
        local.get 4
        i32.load
        local.set 1
        local.get 3
        i32.const 0
        i32.store8 offset=88
        local.get 3
        local.get 1
        i32.store offset=84
      end
      local.get 3
      local.get 5
      i32.store offset=8
    end
    local.get 0
    local.get 3
    i32.store
    local.get 2
    i32.const 112
    i32.add
    global.set 0)
  ;; Function 9383
  ;; Public source: SkWorkingFormatColorFilter::flatten(SkWriteBuffer&) const | src/effects/colorfilters/SkWorkingFormatColorFilter.cpp | match: exact
  ;; Initial table slot: 3309
  (func $fn_9383 (type 2) (param i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    local.get 1
    local.get 0
    i32.load offset=8
    local.get 1
    i32.load
    i32.load offset=44
    call_indirect (type 2)
    local.get 1
    local.get 0
    i32.load8_u offset=40
    local.get 1
    i32.load
    i32.load offset=16
    call_indirect (type 2)
    local.get 1
    local.get 0
    i32.load8_u offset=80
    local.get 1
    i32.load
    i32.load offset=16
    call_indirect (type 2)
    local.get 1
    local.get 0
    i32.load8_u offset=88
    local.get 1
    i32.load
    i32.load offset=16
    call_indirect (type 2)
    local.get 0
    i32.load8_u offset=40
    i32.eqz
    if  ;; label = @1
      local.get 2
      i32.const 7
      i32.store offset=28
      local.get 2
      local.get 0
      i32.const 12
      i32.add
      i32.store offset=24
      local.get 1
      i32.load
      i32.load offset=24
      local.set 3
      local.get 2
      local.get 2
      i64.load offset=24 align=4
      i64.store offset=8
      local.get 1
      local.get 2
      i32.const 8
      i32.add
      local.get 3
      call_indirect (type 2)
    end
    local.get 0
    i32.load8_u offset=80
    i32.eqz
    if  ;; label = @1
      local.get 2
      i32.const 9
      i32.store offset=20
      local.get 2
      local.get 0
      i32.const 44
      i32.add
      i32.store offset=16
      local.get 1
      i32.load
      i32.load offset=24
      local.set 3
      local.get 2
      local.get 2
      i64.load offset=16 align=4
      i64.store
      local.get 1
      local.get 2
      local.get 3
      call_indirect (type 2)
    end
    local.get 0
    i32.load8_u offset=88
    i32.eqz
    if  ;; label = @1
      local.get 1
      local.get 0
      i32.load offset=84
      local.get 1
      i32.load
      i32.load offset=28
      call_indirect (type 2)
    end
    local.get 2
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 9384
  ;; Initial table slot: 3314
  (func $fn_9384 (type 3) (param i32 i32) (result i32)
    local.get 0
    i32.load offset=8
    local.tee 0
    local.get 1
    local.get 0
    i32.load
    i32.load offset=48
    call_indirect (type 3))
  ;; Function 9385
  ;; Initial table slot: 3315
  (func $fn_9385 (type 5) (param i32 i32 i32) (result i32)
    local.get 0
    i32.load offset=8
    local.tee 0
    local.get 1
    local.get 2
    local.get 0
    i32.load
    i32.load offset=52
    call_indirect (type 5))
  ;; Function 9386
  ;; Initial table slot: 3311
  (func $fn_9386 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=8
    local.tee 0
    local.get 0
    i32.load
    i32.load offset=32
    call_indirect (type 1))
  ;; Function 9387
  ;; Initial table slot: 3313
  (func $fn_9387 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 192
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      local.get 3
      if  ;; label = @2
        local.get 3
        i32.const 1
        i32.atomic.rmw.add
        drop
        br 1 (;@1;)
      end
      local.get 4
      call $fn_414
      local.get 4
      i32.load
      local.set 3
    end
    block  ;; label = @1
      local.get 1
      i32.load8_u offset=40
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 3
        local.get 4
        i32.const 160
        i32.add
        call $fn_3314
        br 1 (;@1;)
      end
      local.get 4
      local.get 1
      i32.load offset=36
      i32.store offset=184
      local.get 4
      local.get 1
      i64.load offset=28 align=4
      i64.store offset=176
      local.get 4
      local.get 1
      v128.load offset=12 align=4
      v128.store offset=160 align=8
    end
    block  ;; label = @1
      local.get 1
      i32.load8_u offset=80
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 4
        local.get 3
        v128.load offset=40 align=4
        v128.store align=4
        local.get 4
        local.get 3
        i32.load offset=72
        i32.store offset=32
        local.get 4
        local.get 3
        v128.load offset=56 align=4
        v128.store offset=16 align=4
        br 1 (;@1;)
      end
      local.get 4
      local.get 1
      i32.load offset=76
      i32.store offset=32
      local.get 4
      local.get 1
      v128.load offset=60 align=4
      v128.store offset=16 align=8
      local.get 4
      local.get 1
      v128.load offset=44 align=4
      v128.store align=8
    end
    local.get 1
    i32.load8_u offset=88
    local.set 7
    local.get 1
    i32.load offset=84
    local.set 8
    local.get 4
    i32.const 156
    i32.add
    local.get 4
    i32.const 160
    i32.add
    local.get 4
    call $fn_509
    local.get 3
    if  ;; label = @1
      local.get 3
      i32.const 1
      i32.atomic.rmw.add
      drop
    end
    local.get 4
    local.get 3
    i32.store offset=152
    local.get 4
    i32.load offset=152
    local.set 5
    local.get 4
    i32.const 0
    i32.store offset=152
    local.get 4
    i32.const 160
    i32.add
    local.tee 6
    i32.const 2
    i32.store offset=8
    local.get 6
    i32.const 0
    i32.store offset=4
    local.get 6
    local.get 5
    i32.store
    block  ;; label = @1
      local.get 4
      i32.load offset=152
      local.tee 5
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 5
      call $free
    end
    local.get 4
    i32.load offset=156
    local.tee 5
    if  ;; label = @1
      local.get 5
      i32.const 1
      i32.atomic.rmw.add
      drop
    end
    local.get 4
    local.get 5
    i32.store offset=136
    local.get 4
    i32.load offset=136
    local.set 9
    local.get 4
    i32.const 0
    i32.store offset=136
    local.get 4
    i32.const 140
    i32.add
    local.tee 5
    i32.const 2
    local.get 8
    local.get 7
    select
    i32.store offset=8
    local.get 5
    i32.const 0
    i32.store offset=4
    local.get 5
    local.get 9
    i32.store
    block  ;; label = @1
      local.get 4
      i32.load offset=136
      local.tee 7
      i32.eqz
      br_if 0 (;@1;)
      local.get 7
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 7
      call $free
    end
    local.get 0
    local.get 2
    v128.load align=4
    v128.store align=4
    local.get 4
    local.get 6
    i32.load
    local.get 6
    i32.load offset=8
    local.get 5
    i32.load
    local.get 5
    i32.load offset=8
    call $fn_428
    local.get 0
    call $fn_629
    local.get 4
    local.get 1
    i32.load offset=8
    local.tee 1
    local.get 0
    local.get 5
    i32.load
    local.get 1
    i32.load
    i32.load offset=44
    call_indirect (type 6)
    local.get 0
    local.get 4
    v128.load align=4
    v128.store align=4
    local.get 4
    local.get 5
    i32.load
    local.get 5
    i32.load offset=8
    local.get 6
    i32.load
    local.get 6
    i32.load offset=8
    call $fn_428
    local.get 0
    call $fn_629
    local.get 5
    call $fn_211
    drop
    local.get 6
    call $fn_211
    drop
    block  ;; label = @1
      local.get 4
      i32.load offset=156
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
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 3
      call $free
    end
    local.get 4
    i32.const 192
    i32.add
    global.set 0)
  ;; Function 9388
  ;; Initial table slot: 3310
  (func $fn_9388 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 112
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.load offset=12
      local.tee 7
      if  ;; label = @2
        local.get 7
        i32.const 1
        i32.atomic.rmw.add
        drop
        br 1 (;@1;)
      end
      local.get 3
      call $fn_414
      local.get 3
      i32.load
      local.set 7
    end
    block  ;; label = @1
      local.get 0
      i32.load8_u offset=40
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 7
        local.get 3
        i32.const 80
        i32.add
        call $fn_3314
        br 1 (;@1;)
      end
      local.get 3
      local.get 0
      i32.load offset=36
      i32.store offset=104
      local.get 3
      local.get 0
      i64.load offset=28 align=4
      i64.store offset=96
      local.get 3
      local.get 0
      v128.load offset=12 align=4
      v128.store offset=80 align=8
    end
    block  ;; label = @1
      local.get 0
      i32.load8_u offset=80
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 3
        local.get 7
        v128.load offset=40 align=4
        v128.store align=4
        local.get 3
        local.get 7
        i32.load offset=72
        i32.store offset=32
        local.get 3
        local.get 7
        v128.load offset=56 align=4
        v128.store offset=16 align=4
        br 1 (;@1;)
      end
      local.get 3
      local.get 0
      i32.load offset=76
      i32.store offset=32
      local.get 3
      local.get 0
      v128.load offset=60 align=4
      v128.store offset=16 align=8
      local.get 3
      local.get 0
      v128.load offset=44 align=4
      v128.store align=8
    end
    local.get 0
    i32.load8_u offset=88
    local.set 4
    local.get 0
    i32.load offset=84
    local.set 8
    local.get 3
    i32.const 76
    i32.add
    local.get 3
    i32.const 80
    i32.add
    local.get 3
    call $fn_509
    local.get 1
    i32.load offset=8
    local.set 5
    local.get 7
    if  ;; label = @1
      local.get 7
      i32.const 1
      i32.atomic.rmw.add
      drop
    end
    local.get 3
    local.get 7
    i32.store offset=72
    local.get 3
    i32.load offset=72
    local.set 6
    local.get 3
    i32.const 0
    i32.store offset=72
    local.get 3
    i32.const 80
    i32.add
    local.tee 9
    i32.const 2
    i32.store offset=8
    local.get 9
    local.get 5
    i32.store offset=4
    local.get 9
    local.get 6
    i32.store
    block  ;; label = @1
      local.get 3
      i32.load offset=72
      local.tee 5
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 5
      call $free
    end
    local.get 1
    i32.load offset=8
    local.set 6
    local.get 3
    i32.load offset=76
    local.tee 5
    if  ;; label = @1
      local.get 5
      i32.const 1
      i32.atomic.rmw.add
      drop
    end
    local.get 3
    local.get 5
    i32.store offset=56
    local.get 3
    i32.load offset=56
    local.set 10
    local.get 3
    i32.const 0
    i32.store offset=56
    local.get 3
    i32.const 60
    i32.add
    local.tee 5
    i32.const 2
    local.get 8
    local.get 4
    select
    i32.store offset=8
    local.get 5
    local.get 6
    i32.store offset=4
    local.get 5
    local.get 10
    i32.store
    block  ;; label = @1
      local.get 3
      i32.load offset=56
      local.tee 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 4
      call $free
    end
    i32.const 0
    local.get 1
    i32.load offset=4
    local.tee 6
    i32.load offset=4
    local.tee 4
    i32.sub
    i32.const 3
    i32.and
    local.tee 8
    i32.const 132
    i32.or
    local.get 6
    i32.load offset=8
    local.get 4
    i32.sub
    i32.gt_u
    if  ;; label = @1
      local.get 6
      i32.const 132
      i32.const 4
      call $fn_232
      i32.const 0
      local.get 6
      i32.load offset=4
      local.tee 4
      i32.sub
      i32.const 3
      i32.and
      local.set 8
    end
    local.get 6
    local.get 4
    local.get 8
    i32.add
    local.tee 4
    i32.const 132
    i32.add
    i32.store offset=4
    local.get 4
    local.get 9
    i32.load
    local.get 9
    i32.load offset=8
    local.get 5
    i32.load
    local.get 5
    i32.load offset=8
    call $fn_428
    i32.const 0
    local.get 1
    i32.load offset=4
    local.tee 6
    i32.load offset=4
    local.tee 4
    i32.sub
    i32.const 3
    i32.and
    local.tee 8
    i32.const 132
    i32.or
    local.get 6
    i32.load offset=8
    local.get 4
    i32.sub
    i32.gt_u
    if  ;; label = @1
      local.get 6
      i32.const 132
      i32.const 4
      call $fn_232
      i32.const 0
      local.get 6
      i32.load offset=4
      local.tee 4
      i32.sub
      i32.const 3
      i32.and
      local.set 8
    end
    local.get 6
    local.get 4
    local.get 8
    i32.add
    local.tee 4
    i32.const 132
    i32.add
    i32.store offset=4
    local.get 4
    local.get 5
    i32.load
    local.get 5
    i32.load offset=8
    local.get 9
    i32.load
    local.get 9
    i32.load offset=8
    call $fn_428
    local.set 4
    local.get 3
    local.get 1
    i32.load
    local.tee 8
    i32.store
    local.get 3
    local.get 1
    i32.load offset=4
    i32.store offset=4
    local.get 3
    local.get 1
    i32.load offset=8
    i32.store offset=8
    local.get 3
    local.get 3
    i32.load offset=76
    i32.store offset=12
    local.get 3
    local.get 1
    v128.load offset=16 align=4
    v128.store offset=16 align=4
    local.get 3
    local.get 1
    i32.load offset=32
    i32.store offset=32
    local.get 3
    local.get 1
    v128.load offset=36 align=4
    v128.store offset=36 align=4
    local.get 8
    call $via_image_encode_to_bytes_983
    local.get 0
    i32.load offset=8
    local.tee 0
    local.get 3
    local.get 2
    local.get 0
    i32.load
    i32.load offset=28
    call_indirect (type 5)
    local.tee 2
    if  ;; label = @1
      local.get 4
      local.get 1
      i32.load
      call $via_image_encode_to_bytes_983
    end
    local.get 5
    call $fn_211
    drop
    local.get 9
    call $fn_211
    drop
    block  ;; label = @1
      local.get 3
      i32.load offset=76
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
      local.get 7
      i32.eqz
      br_if 0 (;@1;)
      local.get 7
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 7
      call $free
    end
    local.get 3
    i32.const 112
    i32.add
    global.set 0
    local.get 2)
  ;; Function 9389
  ;; Public source: SkColorSpaceXformColorFilter::getTypeName() const | src/effects/colorfilters/SkColorSpaceXformColorFilter.cpp | match: exact
  ;; Initial table slot: 3299
  (func $fn_9389 (type 1) (param i32) (result i32)
    i32.const 40047)
  ;; Function 9390
  ;; Initial table slot: 3298
  (func $fn_9390 (type 1) (param i32) (result i32)
    i32.const 3294)
  ;; Function 9391
  ;; Initial table slot: 3297
  (func $fn_9391 (type 0) (param i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=12
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      call $free
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=8
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      call $free
    end
    local.get 0
    call $free)
  ;; Function 9392
  ;; Initial table slot: 3296
  (func $fn_9392 (type 1) (param i32) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=12
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      call $free
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=8
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      call $free
    end
    local.get 0)
  ;; Function 9393
  ;; Initial table slot: 3294
  (func $fn_9393 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i32.const 12
    i32.add
    local.get 1
    call $fn_905
    local.get 3
    i32.load offset=12
    local.tee 2
    i32.eqz
    if  ;; label = @1
      local.get 1
      i32.load8_u offset=97
      i32.eqz
      if  ;; label = @2
        local.get 1
        i32.const 1
        i32.store8 offset=97
        local.get 1
        local.get 1
        i32.load offset=4
        i32.store
      end
      local.get 3
      i32.load offset=12
      local.set 2
    end
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load8_u offset=97
        br_if 0 (;@2;)
        local.get 3
        i32.const 8
        i32.add
        local.get 2
        i32.load offset=12
        local.get 2
        i32.load offset=16
        call $fn_1735
        local.get 3
        i32.load offset=8
        local.tee 4
        i32.eqz
        if  ;; label = @3
          local.get 1
          i32.load8_u offset=97
          i32.eqz
          if  ;; label = @4
            local.get 1
            i32.const 1
            i32.store8 offset=97
            local.get 1
            local.get 1
            i32.load offset=4
            i32.store
          end
        end
        local.get 3
        i32.load offset=12
        local.set 2
        local.get 1
        i32.load8_u offset=97
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 2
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
          local.tee 6
          if  ;; label = @4
            local.get 2
            i32.load offset=12
            local.get 2
            i32.load offset=8
            local.get 6
            call_indirect (type 2)
          end
          local.get 2
          call $free
        end
        local.get 3
        i32.const 12
        i32.add
        local.get 1
        call $fn_905
        local.get 3
        i32.load offset=12
        local.tee 2
        i32.eqz
        if  ;; label = @3
          local.get 1
          i32.load8_u offset=97
          i32.eqz
          if  ;; label = @4
            local.get 1
            i32.const 1
            i32.store8 offset=97
            local.get 1
            local.get 1
            i32.load offset=4
            i32.store
          end
          local.get 3
          i32.load offset=12
          local.set 2
        end
        local.get 1
        i32.load8_u offset=97
        br_if 0 (;@2;)
        local.get 3
        i32.const 8
        i32.add
        local.get 2
        i32.load offset=12
        local.get 2
        i32.load offset=16
        call $fn_1735
        local.get 3
        i32.load offset=8
        local.tee 5
        i32.eqz
        if  ;; label = @3
          local.get 1
          i32.load8_u offset=97
          i32.eqz
          if  ;; label = @4
            local.get 1
            i32.const 1
            i32.store8 offset=97
            local.get 1
            local.get 1
            i32.load offset=4
            i32.store
          end
        end
        local.get 3
        i32.load offset=12
        local.set 2
        local.get 1
        i32.load8_u offset=97
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 2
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
          local.tee 1
          if  ;; label = @4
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
        i32.const 148
        call $allocate_or_abort_207
        local.tee 1
        local.get 5
        i32.store offset=12
        local.get 1
        local.get 4
        i32.store offset=8
        local.get 1
        i32.const 1
        i32.store offset=4
        local.get 1
        i32.const 940376
        i32.store
        local.get 1
        i32.const 16
        i32.add
        local.get 4
        i32.const 3
        local.get 5
        i32.const 3
        call $fn_428
        drop
        local.get 0
        local.get 1
        i32.store
        br 1 (;@1;)
      end
      local.get 0
      i32.const 0
      i32.store
      block  ;; label = @2
        local.get 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.const -1
        i32.atomic.rmw.add
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 2
        i32.load offset=4
        local.tee 0
        if  ;; label = @3
          local.get 2
          i32.load offset=12
          local.get 2
          i32.load offset=8
          local.get 0
          call_indirect (type 2)
        end
        local.get 2
        call $free
      end
      block  ;; label = @2
        local.get 5
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        i32.const -1
        i32.atomic.rmw.add
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 5
        call $free
      end
      local.get 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 4
      call $free
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 9394
  ;; Initial table slot: 3295
  (func $fn_9394 (type 2) (param i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 1
    call $fn_269
    local.tee 3
    i32.const 2
    i32.ge_u
    if  ;; label = @1
      local.get 1
      i32.load8_u offset=97
      i32.eqz
      if  ;; label = @2
        local.get 1
        i32.const 1
        i32.store8 offset=97
        local.get 1
        local.get 1
        i32.load offset=4
        i32.store
      end
    end
    block  ;; label = @1
      local.get 1
      i32.load8_u offset=97
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      local.get 3
      i32.eqz
      if  ;; label = @2
        local.get 2
        i32.const 12
        i32.add
        call $via_color_filter_make_linear_to_srgb_5177
        local.get 0
        local.get 2
        i32.load offset=12
        i32.store
        br 1 (;@1;)
      end
      local.get 2
      i32.const 8
      i32.add
      call $via_color_filter_make_srgb_to_linear_5176
      local.get 0
      local.get 2
      i32.load offset=8
      i32.store
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 9395
  ;; Initial table slot: 3300
  (func $fn_9395 (type 2) (param i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i32.const 12
    i32.add
    local.get 0
    i32.load offset=8
    call $fn_2024
    block  ;; label = @1
      local.get 3
      i32.load offset=12
      local.tee 2
      i32.eqz
      if  ;; label = @2
        local.get 1
        i32.const 0
        local.get 1
        i32.load
        i32.load offset=28
        call_indirect (type 2)
        br 1 (;@1;)
      end
      local.get 1
      local.get 2
      i32.load offset=12
      local.get 2
      i32.load offset=16
      local.get 1
      i32.load
      i32.load offset=12
      call_indirect (type 4)
    end
    block  ;; label = @1
      local.get 3
      i32.load offset=12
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
      local.tee 4
      if  ;; label = @2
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
    i32.const 8
    i32.add
    local.get 0
    i32.load offset=12
    call $fn_2024
    block  ;; label = @1
      local.get 3
      i32.load offset=8
      local.tee 0
      i32.eqz
      if  ;; label = @2
        local.get 1
        i32.const 0
        local.get 1
        i32.load
        i32.load offset=28
        call_indirect (type 2)
        br 1 (;@1;)
      end
      local.get 1
      local.get 0
      i32.load offset=12
      local.get 0
      i32.load offset=16
      local.get 1
      i32.load
      i32.load offset=12
      call_indirect (type 4)
    end
    block  ;; label = @1
      local.get 3
      i32.load offset=8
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
      i32.load offset=4
      local.tee 1
      if  ;; label = @2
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
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 9396
  ;; Public source: SkColorSpaceXformColorFilter::appendStages(SkStageRec const&, bool) const | src/effects/colorfilters/SkColorSpaceXformColorFilter.cpp | match: exact
  ;; Initial table slot: 3301
  (func $fn_9396 (type 5) (param i32 i32 i32) (result i32)
    local.get 2
    i32.eqz
    if  ;; label = @1
      local.get 1
      i32.load
      i32.const 115
      i32.const 0
      call $via_image_encode_to_bytes_227
      local.get 0
      i32.const 16
      i32.add
      local.get 1
      i32.load
      call $via_image_encode_to_bytes_983
      local.get 1
      i32.load
      i32.const 6
      i32.const 0
      call $via_image_encode_to_bytes_227
      i32.const 1
      return
    end
    local.get 0
    i32.const 16
    i32.add
    local.get 1
    i32.load
    call $via_image_encode_to_bytes_983
    i32.const 1)
  ;; Function 9397
  ;; Initial table slot: 3291
  (func $fn_9397 (type 1) (param i32) (result i32)
    local.get 0
    i32.load8_u offset=88)
  ;; Function 9398
  ;; Public source: SkMatrixColorFilter::getTypeName() const | src/effects/colorfilters/SkMatrixColorFilter.cpp | match: exact
  ;; Initial table slot: 3288
  (func $fn_9398 (type 1) (param i32) (result i32)
    i32.const 39978)
  ;; Function 9399
  ;; Initial table slot: 3287
  (func $fn_9399 (type 1) (param i32) (result i32)
    i32.const 3285)
