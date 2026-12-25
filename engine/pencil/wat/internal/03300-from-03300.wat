  ;; Function 3300
  ;; Public source: SkCanvas::onClipPath(SkPath const&, SkClipOp, SkCanvas::ClipEdgeStyle) | src/core/SkCanvas.cpp | match: exact
  ;; Initial table slot: 3609
  (func $fn_3300 (type 6) (param i32 i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 4
    global.set 0
    local.get 0
    i32.load offset=2596
    i32.load offset=4
    local.tee 5
    local.get 1
    local.get 2
    local.get 3
    i32.const 1
    i32.eq
    local.get 5
    i32.load
    i32.load offset=36
    call_indirect (type 6)
    block  ;; label = @1
      local.get 0
      i32.load offset=2596
      i32.load offset=4
      local.tee 1
      local.get 1
      i32.load
      i32.load offset=52
      call_indirect (type 1)
      if  ;; label = @2
        local.get 4
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store
        br 1 (;@1;)
      end
      local.get 4
      i32.const 16
      i32.add
      local.get 1
      local.get 1
      i32.load
      i32.load offset=16
      call_indirect (type 2)
      local.get 4
      local.get 4
      v128.load offset=16
      f32x4.convert_i32x4_s
      v128.store offset=32
      local.get 4
      local.get 1
      i32.const 108
      i32.add
      local.get 4
      i32.const 32
      i32.add
      call $fn_699
      local.get 4
      local.get 4
      v128.load
      v128.const i32x4 0xbf800000 0xbf800000 0x3f800000 0x3f800000
      f32x4.add
      v128.store
    end
    local.get 0
    local.get 4
    v128.load
    v128.store offset=2652 align=4
    local.get 4
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 3301
  ;; Public source: SkCanvas::onClipRRect(SkRRect const&, SkClipOp, SkCanvas::ClipEdgeStyle) | src/core/SkCanvas.cpp | match: exact
  ;; Initial table slot: 3608
  (func $fn_3301 (type 6) (param i32 i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 4
    global.set 0
    local.get 0
    i32.load offset=2596
    i32.load offset=4
    local.tee 5
    local.get 1
    local.get 2
    local.get 3
    i32.const 1
    i32.eq
    local.get 5
    i32.load
    i32.load offset=32
    call_indirect (type 6)
    block  ;; label = @1
      local.get 0
      i32.load offset=2596
      i32.load offset=4
      local.tee 1
      local.get 1
      i32.load
      i32.load offset=52
      call_indirect (type 1)
      if  ;; label = @2
        local.get 4
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store
        br 1 (;@1;)
      end
      local.get 4
      i32.const 16
      i32.add
      local.get 1
      local.get 1
      i32.load
      i32.load offset=16
      call_indirect (type 2)
      local.get 4
      local.get 4
      v128.load offset=16
      f32x4.convert_i32x4_s
      v128.store offset=32
      local.get 4
      local.get 1
      i32.const 108
      i32.add
      local.get 4
      i32.const 32
      i32.add
      call $fn_699
      local.get 4
      local.get 4
      v128.load
      v128.const i32x4 0xbf800000 0xbf800000 0x3f800000 0x3f800000
      f32x4.add
      v128.store
    end
    local.get 0
    local.get 4
    v128.load
    v128.store offset=2652 align=4
    local.get 4
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 3302
  ;; Direct callers in the API: pencil_canvas_clip_rrect
  (func $fn_3302 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32)
    local.get 0
    i32.load offset=2596
    i32.load offset=76
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 0
      local.get 0
      i32.load
      i32.load offset=52
      call_indirect (type 0)
      local.get 0
      i32.load offset=2596
      local.tee 4
      local.get 4
      i32.load offset=76
      i32.const 1
      i32.sub
      i32.store offset=76
      local.get 0
      i32.const 2564
      i32.add
      call $fn_670
      local.set 4
      local.get 0
      i32.load offset=2596
      local.set 5
      local.get 4
      i32.const 0
      i32.store
      local.get 5
      i32.load offset=4
      local.set 6
      local.get 4
      i32.const 0
      i32.store offset=8
      local.get 4
      local.get 6
      i32.store offset=4
      local.get 4
      local.get 5
      v128.load offset=12 align=4
      v128.store offset=12 align=4
      local.get 4
      local.get 5
      v128.load offset=28 align=4
      v128.store offset=28 align=4
      local.get 4
      local.get 5
      v128.load offset=44 align=4
      v128.store offset=44 align=4
      local.get 4
      local.get 5
      v128.load offset=60 align=4
      v128.store offset=60 align=4
      local.get 4
      i32.const 0
      i32.store offset=76
      local.get 0
      local.get 4
      i32.store offset=2596
      local.get 6
      local.get 6
      i32.load
      i32.load offset=20
      call_indirect (type 0)
    end
    local.get 0
    local.get 1
    local.get 2
    local.get 3
    local.get 0
    i32.load
    i32.const 188
    i32.const 192
    local.get 1
    i32.load offset=48
    i32.const 1
    i32.eq
    select
    i32.add
    i32.load
    call_indirect (type 6))
  ;; Function 3303
  ;; Public source: SkCanvas::onResetClip() | src/core/SkCanvas.cpp | match: close
  ;; Initial table slot: 3612
  (func $fn_3303 (type 0) (param i32)
    (local i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 1
    global.set 0
    local.get 0
    i32.load offset=2596
    i32.load offset=4
    local.set 2
    local.get 1
    i64.const 0
    i64.store align=4
    local.get 1
    local.get 2
    i32.load offset=20
    i32.store offset=8
    local.get 1
    local.get 2
    i32.load offset=24
    i32.store offset=12
    block  ;; label = @1
      local.get 0
      i32.load offset=2648
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 2
      local.get 0
      i32.load offset=2600
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      local.get 0
      i32.const 2632
      i32.add
      call $fn_248
      br_if 0 (;@1;)
      local.get 1
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store align=8
    end
    local.get 0
    i32.load offset=2596
    i32.load offset=4
    local.tee 2
    local.get 1
    local.get 2
    i32.load
    i32.load offset=44
    call_indirect (type 2)
    block  ;; label = @1
      local.get 0
      i32.load offset=2596
      i32.load offset=4
      local.tee 2
      local.get 2
      i32.load
      i32.load offset=52
      call_indirect (type 1)
      if  ;; label = @2
        local.get 1
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=16
        br 1 (;@1;)
      end
      local.get 1
      i32.const 32
      i32.add
      local.get 2
      local.get 2
      i32.load
      i32.load offset=16
      call_indirect (type 2)
      local.get 1
      local.get 1
      v128.load offset=32
      f32x4.convert_i32x4_s
      v128.store offset=48
      local.get 1
      i32.const 16
      i32.add
      local.get 2
      i32.const 108
      i32.add
      local.get 1
      i32.const 48
      i32.add
      call $fn_699
      local.get 1
      local.get 1
      v128.load offset=16
      v128.const i32x4 0xbf800000 0xbf800000 0x3f800000 0x3f800000
      f32x4.add
      v128.store offset=16
    end
    local.get 0
    local.get 1
    v128.load offset=16
    v128.store offset=2652 align=4
    local.get 1
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 3304
  ;; Public source: SkCanvas::internal_private_resetClip() | src/core/SkCanvas.cpp | match: close
  (func $fn_3304 (type 0) (param i32)
    (local i32 i32 i32)
    local.get 0
    i32.load offset=2596
    i32.load offset=76
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 0
      local.get 0
      i32.load
      i32.load offset=52
      call_indirect (type 0)
      local.get 0
      i32.load offset=2596
      local.tee 1
      local.get 1
      i32.load offset=76
      i32.const 1
      i32.sub
      i32.store offset=76
      local.get 0
      i32.const 2564
      i32.add
      call $fn_670
      local.set 1
      local.get 0
      i32.load offset=2596
      local.set 2
      local.get 1
      i32.const 0
      i32.store
      local.get 2
      i32.load offset=4
      local.set 3
      local.get 1
      i32.const 0
      i32.store offset=8
      local.get 1
      local.get 3
      i32.store offset=4
      local.get 1
      local.get 2
      v128.load offset=12 align=4
      v128.store offset=12 align=4
      local.get 1
      local.get 2
      v128.load offset=28 align=4
      v128.store offset=28 align=4
      local.get 1
      local.get 2
      v128.load offset=44 align=4
      v128.store offset=44 align=4
      local.get 1
      local.get 2
      v128.load offset=60 align=4
      v128.store offset=60 align=4
      local.get 1
      i32.const 0
      i32.store offset=76
      local.get 0
      local.get 1
      i32.store offset=2596
      local.get 3
      local.get 3
      i32.load
      i32.load offset=20
      call_indirect (type 0)
    end
    local.get 0
    local.get 0
    i32.load
    i32.load offset=208
    call_indirect (type 0))
  ;; Function 3305
  ;; Public source: SkCanvas::onClipRect(SkRect const&, SkClipOp, SkCanvas::ClipEdgeStyle) | src/core/SkCanvas.cpp | match: exact
  ;; Initial table slot: 3607
  (func $fn_3305 (type 6) (param i32 i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 4
    global.set 0
    local.get 0
    i32.load offset=2596
    i32.load offset=4
    local.tee 5
    local.get 1
    local.get 2
    local.get 3
    i32.const 1
    i32.eq
    local.get 5
    i32.load
    i32.load offset=28
    call_indirect (type 6)
    block  ;; label = @1
      local.get 0
      i32.load offset=2596
      i32.load offset=4
      local.tee 1
      local.get 1
      i32.load
      i32.load offset=52
      call_indirect (type 1)
      if  ;; label = @2
        local.get 4
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store
        br 1 (;@1;)
      end
      local.get 4
      i32.const 16
      i32.add
      local.get 1
      local.get 1
      i32.load
      i32.load offset=16
      call_indirect (type 2)
      local.get 4
      local.get 4
      v128.load offset=16
      f32x4.convert_i32x4_s
      v128.store offset=32
      local.get 4
      local.get 1
      i32.const 108
      i32.add
      local.get 4
      i32.const 32
      i32.add
      call $fn_699
      local.get 4
      local.get 4
      v128.load
      v128.const i32x4 0xbf800000 0xbf800000 0x3f800000 0x3f800000
      f32x4.add
      v128.store
    end
    local.get 0
    local.get 4
    v128.load
    v128.store offset=2652 align=4
    local.get 4
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 3306
  ;; Public source: SkCanvas::setMatrix(SkMatrix const&) | src/core/SkCanvas.cpp | match: close
  (func $fn_3306 (type 2) (param i32 i32)
    (local i32 i32 i32 f32 f32 f32 f32 f32 f32 f32 f32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 2
    global.set 0
    local.get 1
    f32.load
    local.set 5
    local.get 1
    f32.load offset=12
    local.set 6
    local.get 1
    f32.load offset=24
    local.set 7
    local.get 1
    f32.load offset=4
    local.set 8
    local.get 1
    f32.load offset=16
    local.set 9
    local.get 1
    f32.load offset=28
    local.set 10
    local.get 1
    f32.load offset=8
    local.set 11
    local.get 1
    f32.load offset=20
    local.set 12
    local.get 2
    local.get 1
    f32.load offset=32
    f32.store offset=60
    local.get 2
    i32.const 0
    i32.store offset=56
    local.get 2
    local.get 12
    f32.store offset=52
    local.get 2
    local.get 11
    f32.store offset=48
    local.get 2
    v128.const i32x4 0x00000000 0x00000000 0x3f800000 0x00000000
    v128.store offset=32 align=4
    local.get 2
    local.get 10
    f32.store offset=28
    local.get 2
    i32.const 0
    i32.store offset=24
    local.get 2
    local.get 9
    f32.store offset=20
    local.get 2
    local.get 8
    f32.store offset=16
    local.get 2
    local.get 7
    f32.store offset=12
    local.get 2
    i32.const 0
    i32.store offset=8
    local.get 2
    local.get 6
    f32.store offset=4
    local.get 2
    local.get 5
    f32.store
    local.get 0
    i32.load offset=2596
    local.tee 1
    i32.load offset=76
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 0
      local.get 0
      i32.load
      i32.load offset=52
      call_indirect (type 0)
      local.get 0
      i32.load offset=2596
      local.tee 1
      local.get 1
      i32.load offset=76
      i32.const 1
      i32.sub
      i32.store offset=76
      local.get 0
      i32.const 2564
      i32.add
      call $fn_670
      local.set 1
      local.get 0
      i32.load offset=2596
      local.set 3
      local.get 1
      i32.const 0
      i32.store
      local.get 3
      i32.load offset=4
      local.set 4
      local.get 1
      i32.const 0
      i32.store offset=8
      local.get 1
      local.get 4
      i32.store offset=4
      local.get 1
      local.get 3
      v128.load offset=12 align=4
      v128.store offset=12 align=4
      local.get 1
      local.get 3
      v128.load offset=28 align=4
      v128.store offset=28 align=4
      local.get 1
      local.get 3
      v128.load offset=44 align=4
      v128.store offset=44 align=4
      local.get 1
      local.get 3
      v128.load offset=60 align=4
      v128.store offset=60 align=4
      local.get 1
      i32.const 0
      i32.store offset=76
      local.get 0
      local.get 1
      i32.store offset=2596
      local.get 4
      local.get 4
      i32.load
      i32.load offset=20
      call_indirect (type 0)
      local.get 0
      i32.load offset=2596
      local.set 1
    end
    local.get 1
    local.get 2
    v128.load align=4
    v128.store offset=12 align=4
    local.get 1
    local.get 2
    v128.load offset=48 align=4
    v128.store offset=60 align=4
    local.get 1
    local.get 2
    v128.load offset=32 align=4
    v128.store offset=44 align=4
    local.get 1
    local.get 2
    v128.load offset=16 align=4
    v128.store offset=28 align=4
    local.get 0
    i32.load offset=2596
    local.tee 1
    i32.load offset=4
    local.get 1
    i32.const 12
    i32.add
    call $fn_1349
    local.get 0
    local.get 2
    local.get 0
    i32.load
    i32.load offset=76
    call_indirect (type 2)
    local.get 2
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 3307
  ;; Public source: get_layer_mapping_and_bounds(SkSpan<sk_sp<SkImageFilter>, 4294967295ul>, SkM44 const&, skif::DeviceSpace<SkIRect> const&, std::__2::optional<skif::ParameterSpace<SkRect>>, float) | src/core/SkCanvas.cpp | match: close
  (func $fn_3307 (type 140) (param i32 i32 i32 i32 i32 f32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128 v128 v128 f32 f32 f32 f32 f32 f32 f32 f32 f32 i64 i64 i64 i64)
    global.get 0
    i32.const 624
    i32.sub
    local.tee 6
    global.set 0
    local.get 6
    i32.const 362372
    v128.load align=4
    v128.store offset=568 align=8
    local.get 6
    i32.const 362356
    v128.load align=4
    v128.store offset=552 align=8
    local.get 6
    i32.const 362340
    v128.load align=4
    v128.store offset=536 align=8
    local.get 6
    i32.const 362324
    v128.load align=4
    v128.store offset=520 align=8
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        f32.load
        local.tee 19
        local.get 19
        f32.sub
        local.get 2
        f32.load offset=4
        f32.mul
        local.get 2
        f32.load offset=8
        f32.mul
        local.get 2
        f32.load offset=12
        f32.mul
        local.get 2
        f32.load offset=16
        f32.mul
        local.get 2
        f32.load offset=20
        f32.mul
        local.get 2
        f32.load offset=24
        f32.mul
        local.get 2
        f32.load offset=28
        f32.mul
        local.get 2
        f32.load offset=32
        f32.mul
        local.get 2
        f32.load offset=36
        f32.mul
        local.get 2
        f32.load offset=40
        f32.mul
        local.get 2
        f32.load offset=44
        f32.mul
        local.get 2
        f32.load offset=48
        f32.mul
        local.get 2
        f32.load offset=52
        f32.mul
        local.get 2
        f32.load offset=56
        f32.mul
        local.get 2
        f32.load offset=60
        f32.mul
        local.tee 19
        local.get 19
        f32.eq
        if  ;; label = @3
          local.get 2
          local.get 6
          i32.const 520
          i32.add
          call $fn_2130
          br_if 1 (;@2;)
        end
        local.get 0
        i32.const 0
        i32.store8 offset=208
        local.get 0
        i32.const 0
        i32.store8
        br 1 (;@1;)
      end
      block (result v128)  ;; label = @2
        local.get 4
        i32.load8_u offset=16
        i32.const 1
        i32.and
        local.tee 7
        if  ;; label = @3
          local.get 4
          v128.load64_zero align=4
          local.set 16
          local.get 4
          v128.load64_zero offset=8 align=4
          br 1 (;@2;)
        end
        local.get 3
        v128.load64_zero align=4
        f32x4.convert_i32x4_s
        local.set 16
        local.get 3
        v128.load64_zero offset=8 align=4
        f32x4.convert_i32x4_s
      end
      local.set 17
      local.get 16
      f64x2.promote_low_f32x4
      local.get 17
      f64x2.promote_low_f32x4
      f64x2.add
      v128.const i32x4 0x00000000 0x3fe00000 0x00000000 0x3fe00000
      f64x2.mul
      local.tee 16
      f64x2.extract_lane 0
      f32.demote_f64
      f32x4.splat
      local.get 16
      f64x2.extract_lane 1
      f32.demote_f64
      f32x4.replace_lane 1
      local.set 16
      local.get 7
      i32.eqz
      if  ;; label = @2
        local.get 6
        local.get 16
        f32x4.extract_lane 0
        f32x4.splat
        local.get 6
        v128.load offset=520 align=4
        f32x4.mul
        local.get 16
        f32x4.extract_lane 1
        f32x4.splat
        local.get 6
        v128.load offset=536 align=4
        f32x4.mul
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        local.get 6
        v128.load offset=552 align=4
        f32x4.mul
        v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
        local.get 6
        v128.load offset=568 align=4
        f32x4.mul
        f32x4.add
        f32x4.add
        f32x4.add
        v128.store offset=320 align=4
        local.get 6
        v128.load64_zero offset=320
        local.get 6
        v128.load32_splat offset=332
        f32x4.div
        local.set 16
      end
      local.get 6
      local.get 16
      f32x4.extract_lane 1
      f32.store offset=516
      local.get 6
      local.get 16
      f32x4.extract_lane 0
      f32.store offset=512
      local.get 6
      i32.const 362372
      v128.load align=4
      local.tee 16
      v128.store offset=496 align=8
      local.get 6
      i32.const 362356
      v128.load align=4
      local.tee 17
      v128.store offset=480 align=8
      local.get 6
      i32.const 362340
      v128.load align=4
      local.tee 18
      v128.store offset=464 align=8
      local.get 6
      local.get 16
      v128.store offset=368 align=8
      local.get 6
      local.get 17
      v128.store offset=352 align=8
      local.get 6
      local.get 18
      v128.store offset=336 align=8
      local.get 6
      local.get 18
      v128.store offset=400 align=8
      local.get 6
      local.get 17
      v128.store offset=416 align=8
      local.get 6
      local.get 16
      v128.store offset=432 align=8
      local.get 6
      i32.const 362324
      v128.load align=4
      local.tee 16
      v128.store offset=448 align=8
      local.get 6
      local.get 16
      v128.store offset=320 align=8
      local.get 6
      local.get 16
      v128.store offset=384 align=8
      i32.const 2
      local.set 7
      local.get 1
      i32.load
      local.tee 10
      local.get 1
      i32.load offset=4
      local.tee 9
      i32.const 2
      i32.shl
      i32.add
      local.set 14
      local.get 9
      if  ;; label = @2
        local.get 10
        local.set 1
        loop  ;; label = @3
          local.get 1
          i32.load
          local.tee 8
          if  ;; label = @4
            local.get 8
            call $fn_3319
            local.tee 8
            local.get 7
            local.get 7
            local.get 8
            i32.gt_s
            select
            local.set 7
          end
          local.get 1
          i32.const 4
          i32.add
          local.tee 1
          local.get 14
          i32.ne
          br_if 0 (;@3;)
        end
      end
      f32.const 0x0p+0 (;=0;)
      local.set 19
      i32.const 0
      local.set 8
      global.get 0
      i32.const 144
      i32.sub
      local.tee 1
      global.set 0
      block (result v128)  ;; label = @2
        local.get 7
        i32.eqz
        if  ;; label = @3
          local.get 1
          local.get 2
          v128.load offset=48 align=4
          v128.store offset=128 align=8
          local.get 1
          local.get 2
          v128.load offset=32 align=4
          v128.store offset=112 align=8
          local.get 1
          local.get 2
          v128.load offset=16 align=4
          v128.store offset=96 align=8
          local.get 1
          local.get 2
          v128.load align=4
          v128.store offset=80 align=8
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x3f800000
          local.set 16
          f32.const 0x1p+0 (;=1;)
          local.set 24
          f32.const 0x1p+0 (;=1;)
          local.set 25
          v128.const i32x4 0x00000000 0x00000000 0x3f800000 0x00000000
          br 1 (;@2;)
        end
        local.get 2
        f32.load offset=28
        local.set 19
        local.get 2
        f32.load offset=16
        local.set 21
        local.get 2
        f32.load offset=12
        local.set 22
        block  ;; label = @3
          local.get 2
          f32.load offset=4
          local.tee 26
          f32.const 0x0p+0 (;=0;)
          f32.ne
          br_if 0 (;@3;)
          local.get 22
          f32.const 0x0p+0 (;=0;)
          f32.ne
          br_if 0 (;@3;)
          local.get 21
          f32.const 0x0p+0 (;=0;)
          f32.ne
          br_if 0 (;@3;)
          local.get 19
          f32.const 0x0p+0 (;=0;)
          f32.ne
          br_if 0 (;@3;)
          local.get 2
          f32.load offset=60
          f32.const 0x1p+0 (;=1;)
          f32.eq
          local.set 8
        end
        local.get 8
        i32.eqz
        local.get 7
        i32.const 2
        i32.ne
        i32.and
        i32.eqz
        if  ;; label = @3
          local.get 1
          i32.const 361776
          v128.load align=4
          v128.store offset=128 align=8
          local.get 1
          i32.const 361760
          v128.load align=4
          v128.store offset=112 align=8
          local.get 1
          i32.const 361744
          v128.load align=4
          v128.store offset=96 align=8
          local.get 1
          i32.const 361728
          v128.load align=4
          v128.store offset=80 align=8
          local.get 2
          v128.load offset=48 align=4
          local.set 16
          local.get 2
          f32.load offset=24
          local.set 23
          local.get 2
          f32.load offset=20
          local.set 25
          local.get 2
          f32.load offset=8
          local.set 20
          local.get 2
          f32.load
          local.set 24
          local.get 2
          v128.load offset=32 align=4
          br 1 (;@2;)
        end
        local.get 1
        i32.const 0
        i32.store offset=16
        local.get 1
        i64.const 1065353216
        i64.store offset=8 align=4
        local.get 2
        f32.load offset=48
        local.set 20
        local.get 2
        f32.load
        local.set 23
        local.get 2
        f32.load offset=20
        local.set 24
        local.get 2
        f32.load offset=52
        local.set 25
        local.get 2
        f32.load offset=60
        local.set 27
        local.get 1
        i32.const 128
        i32.store offset=116
        local.get 1
        local.get 27
        f32.store offset=112
        local.get 1
        local.get 19
        f32.store offset=108
        local.get 1
        local.get 22
        f32.store offset=104
        local.get 1
        local.get 25
        f32.store offset=100
        local.get 1
        local.get 24
        f32.store offset=96
        local.get 1
        local.get 26
        f32.store offset=92
        local.get 1
        local.get 20
        f32.store offset=88
        local.get 1
        local.get 21
        f32.store offset=84
        local.get 1
        local.get 23
        f32.store offset=80
        local.get 1
        local.get 6
        i64.load offset=512 align=4
        local.tee 28
        i64.store
        local.get 1
        local.get 28
        i64.store offset=72
        local.get 1
        i32.const 80
        i32.add
        local.get 1
        i32.const 0
        local.get 1
        i32.const 8
        i32.add
        call $fn_5198
        local.get 1
        local.get 2
        v128.load offset=16 align=4
        v128.store offset=96 align=8
        local.get 1
        local.get 2
        v128.load offset=32 align=4
        v128.store offset=112 align=8
        local.get 1
        local.get 2
        v128.load offset=48 align=4
        v128.store offset=128 align=8
        local.get 1
        local.get 2
        v128.load align=4
        v128.store offset=80 align=8
        local.get 1
        i32.const 40
        i32.add
        local.get 1
        i32.const 28
        i32.add
        local.get 1
        i32.const 16
        i32.add
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.load32_lane 0
        v128.load32_lane 1
        v128.load32_lane 3
        local.set 16
        local.get 1
        f32.load offset=12
        local.set 21
        local.get 1
        f32.load offset=20
        local.set 26
        local.get 1
        f32.load offset=32
        local.set 22
        local.get 1
        f32.load offset=36
        local.set 19
        f32.const 0x1p+0 (;=1;)
        local.get 1
        f32.load offset=24
        local.tee 25
        f32.div
        local.set 20
        local.get 1
        f32.const 0x1p+0 (;=1;)
        local.get 1
        f32.load offset=8
        local.tee 24
        f32.div
        f32x4.splat
        local.get 1
        v128.load offset=80 align=4
        f32x4.mul
        v128.store offset=80 align=4
        local.get 1
        local.get 20
        f32x4.splat
        local.get 1
        v128.load offset=96 align=4
        f32x4.mul
        v128.store offset=96 align=4
        f32.const 0x0p+0 (;=0;)
        local.set 20
        f32.const 0x0p+0 (;=0;)
        local.set 23
        v128.const i32x4 0x00000000 0x00000000 0x3f800000 0x00000000
      end
      local.set 17
      local.get 1
      i32.const 361776
      v128.load align=4
      v128.store offset=56 align=8
      local.get 1
      i32.const 361760
      v128.load align=4
      v128.store offset=40 align=8
      local.get 1
      i32.const 361744
      v128.load align=4
      v128.store offset=24 align=8
      local.get 1
      i32.const 361728
      v128.load align=4
      v128.store offset=8 align=8
      local.get 1
      i32.const 80
      i32.add
      local.get 1
      i32.const 8
      i32.add
      call $fn_2130
      local.tee 2
      if  ;; label = @2
        local.get 6
        local.get 16
        v128.store offset=432 align=4
        local.get 6
        local.get 17
        v128.store offset=416 align=4
        local.get 6
        local.get 19
        f32.store offset=412
        local.get 6
        local.get 23
        f32.store offset=408
        local.get 6
        local.get 25
        f32.store offset=404
        local.get 6
        local.get 21
        f32.store offset=400
        local.get 6
        local.get 22
        f32.store offset=396
        local.get 6
        local.get 20
        f32.store offset=392
        local.get 6
        local.get 26
        f32.store offset=388
        local.get 6
        local.get 24
        f32.store offset=384
        local.get 6
        local.get 1
        v128.load offset=128 align=8
        v128.store offset=368 align=4
        local.get 6
        local.get 1
        v128.load offset=112 align=8
        v128.store offset=352 align=4
        local.get 6
        local.get 1
        v128.load offset=96 align=8
        v128.store offset=336 align=4
        local.get 6
        local.get 1
        v128.load offset=80 align=8
        v128.store offset=320 align=4
        local.get 6
        local.get 1
        v128.load offset=8 align=8
        v128.store offset=448 align=4
        local.get 6
        local.get 1
        v128.load offset=24 align=8
        v128.store offset=464 align=4
        local.get 6
        local.get 1
        v128.load offset=40 align=8
        v128.store offset=480 align=4
        local.get 6
        local.get 1
        v128.load offset=56 align=8
        v128.store offset=496 align=4
      end
      local.get 1
      i32.const 144
      i32.add
      global.set 0
      local.get 2
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store8 offset=208
        local.get 0
        i32.const 0
        i32.store8
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 5
        f32.const 0x1p+0 (;=1;)
        f32.eq
        br_if 0 (;@2;)
        local.get 6
        local.get 5
        f32.store offset=112
        local.get 6
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=116 align=4
        local.get 6
        local.get 5
        f32.store offset=132
        local.get 6
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=136 align=4
        local.get 6
        i32.const 1065353216
        i32.store offset=152
        local.get 6
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=156 align=4
        local.get 6
        i32.const 1065353216
        i32.store offset=172
        local.get 6
        i32.const 320
        i32.add
        local.get 6
        i32.const 112
        i32.add
        call $fn_5197
        br_if 0 (;@2;)
        local.get 0
        i32.const 0
        i32.store8 offset=208
        local.get 0
        i32.const 0
        i32.store8
        br 1 (;@1;)
      end
      local.get 3
      i64.load32_s offset=8
      local.set 28
      local.get 3
      i64.load32_s
      local.set 29
      local.get 3
      i64.load32_s offset=12
      local.set 30
      local.get 3
      i64.load32_s offset=4
      local.set 31
      local.get 6
      i32.const 128
      i32.store offset=620
      local.get 6
      local.get 6
      f32.load offset=380
      f32.store offset=616
      local.get 6
      local.get 6
      f32.load offset=348
      f32.store offset=612
      local.get 6
      local.get 6
      f32.load offset=332
      f32.store offset=608
      local.get 6
      local.get 6
      f32.load offset=372
      f32.store offset=604
      local.get 6
      local.get 6
      f32.load offset=340
      f32.store offset=600
      local.get 6
      local.get 6
      f32.load offset=324
      f32.store offset=596
      local.get 6
      local.get 6
      f32.load offset=368
      f32.store offset=592
      local.get 6
      local.get 6
      f32.load offset=336
      f32.store offset=588
      local.get 6
      local.get 6
      f32.load offset=320
      f32.store offset=584
      i64.const -2147483647
      i64.const 2147483647
      local.get 28
      local.get 29
      i64.sub
      local.tee 28
      local.get 30
      local.get 31
      i64.sub
      local.tee 29
      local.get 28
      local.get 29
      i64.gt_s
      select
      i64.const 1
      i64.shl
      local.tee 28
      local.get 28
      i64.const 2147483647
      i64.ge_s
      select
      local.tee 28
      local.get 28
      i64.const -2147483647
      i64.le_s
      select
      i32.wrap_i64
      local.set 1
      local.get 6
      i32.const 112
      i32.add
      local.tee 2
      local.get 6
      i32.const 584
      i32.add
      local.tee 7
      call $fn_303
      block  ;; label = @2
        local.get 6
        i32.load8_u offset=152
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 7
          local.get 3
          local.get 2
          call $fn_415
          br 1 (;@2;)
        end
        local.get 6
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=584 align=8
      end
      local.get 1
      i32.const 2048
      i32.gt_s
      local.set 7
      block  ;; label = @2
        local.get 4
        i32.load8_u offset=16
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 6
        i32.const 128
        i32.store offset=148
        local.get 6
        local.get 6
        f32.load offset=444
        f32.store offset=144
        local.get 6
        local.get 6
        f32.load offset=412
        f32.store offset=140
        local.get 6
        local.get 6
        f32.load offset=396
        f32.store offset=136
        local.get 6
        local.get 6
        f32.load offset=436
        f32.store offset=132
        local.get 6
        local.get 6
        f32.load offset=404
        f32.store offset=128
        local.get 6
        local.get 6
        f32.load offset=388
        f32.store offset=124
        local.get 6
        local.get 6
        f32.load offset=432
        f32.store offset=120
        local.get 6
        local.get 6
        f32.load offset=400
        f32.store offset=116
        local.get 6
        local.get 6
        f32.load offset=384
        f32.store offset=112
        local.get 6
        i32.const 304
        i32.add
        local.get 4
        local.get 6
        i32.const 112
        i32.add
        local.tee 2
        call $fn_1114
        local.get 6
        local.get 6
        v128.load offset=304 align=4
        v128.store offset=80 align=8
        local.get 2
        local.get 6
        i32.const 80
        i32.add
        call $fn_913
        local.get 6
        i32.const 584
        i32.add
        local.tee 8
        local.get 8
        local.get 2
        call $fn_248
        br_if 0 (;@2;)
        local.get 6
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=584 align=8
      end
      local.get 1
      i32.const 2048
      local.get 7
      select
      local.set 7
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 9
              if  ;; label = @6
                block  ;; label = @7
                  local.get 9
                  i32.const 0
                  i32.le_s
                  if  ;; label = @8
                    local.get 6
                    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                    v128.store offset=304 align=8
                    br 1 (;@7;)
                  end
                  block  ;; label = @8
                    local.get 10
                    i32.load
                    local.tee 1
                    if  ;; label = @9
                      local.get 6
                      local.get 4
                      i32.load offset=16
                      i32.store offset=72
                      local.get 6
                      local.get 4
                      v128.load align=4
                      v128.store offset=56 align=8
                      local.get 6
                      i32.const 304
                      i32.add
                      local.get 1
                      local.get 6
                      i32.const 320
                      i32.add
                      local.get 3
                      local.get 6
                      i32.const 56
                      i32.add
                      call $fn_3320
                      br 1 (;@8;)
                    end
                    local.get 6
                    local.get 6
                    v128.load offset=584 align=8
                    v128.store offset=304 align=8
                  end
                  i32.const 1
                  local.set 1
                  local.get 9
                  i32.const 1
                  i32.eq
                  br_if 0 (;@7;)
                  loop  ;; label = @8
                    local.get 1
                    local.get 9
                    i32.eq
                    br_if 4 (;@4;)
                    block  ;; label = @9
                      local.get 10
                      local.get 1
                      i32.const 2
                      i32.shl
                      i32.add
                      i32.load
                      local.tee 2
                      if  ;; label = @10
                        local.get 6
                        local.get 4
                        i32.load offset=16
                        i32.store offset=48
                        local.get 6
                        local.get 4
                        v128.load align=4
                        v128.store offset=32 align=8
                        local.get 6
                        i32.const 112
                        i32.add
                        local.get 2
                        local.get 6
                        i32.const 320
                        i32.add
                        local.get 3
                        local.get 6
                        i32.const 32
                        i32.add
                        call $fn_3320
                        br 1 (;@9;)
                      end
                      local.get 6
                      local.get 6
                      v128.load offset=584 align=8
                      v128.store offset=112 align=8
                    end
                    local.get 6
                    i32.const 304
                    i32.add
                    local.get 6
                    i32.const 112
                    i32.add
                    call $fn_576
                    local.get 1
                    i32.const 1
                    i32.add
                    local.tee 1
                    local.get 9
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                local.get 7
                local.get 6
                i32.load offset=312
                local.tee 9
                local.get 6
                i32.load offset=304
                local.tee 8
                i32.sub
                local.tee 13
                i32.ge_s
                local.get 7
                local.get 6
                i32.load offset=316
                local.tee 2
                local.get 6
                i32.load offset=308
                local.tee 11
                i32.sub
                local.tee 1
                i32.ge_s
                i32.and
                br_if 1 (;@5;)
                local.get 6
                i32.const 362372
                v128.load align=4
                v128.store offset=160 align=8
                local.get 6
                i32.const 362356
                v128.load align=4
                v128.store offset=144 align=8
                local.get 6
                i32.const 362340
                v128.load align=4
                v128.store offset=128 align=8
                local.get 6
                i32.const 362324
                v128.load align=4
                v128.store offset=112 align=8
                local.get 6
                local.get 6
                v128.load offset=400 align=4
                v128.store offset=192 align=8
                local.get 6
                local.get 6
                v128.load offset=416 align=4
                v128.store offset=208 align=8
                local.get 6
                local.get 6
                v128.load offset=432 align=4
                v128.store offset=224 align=8
                local.get 6
                local.get 6
                v128.load offset=384 align=4
                v128.store offset=176 align=8
                local.get 6
                i32.const 362340
                v128.load align=4
                v128.store offset=256 align=8
                local.get 6
                i32.const 362356
                v128.load align=4
                v128.store offset=272 align=8
                local.get 6
                i32.const 362372
                v128.load align=4
                v128.store offset=288 align=8
                local.get 6
                i32.const 362324
                v128.load align=4
                v128.store offset=240 align=8
                loop  ;; label = @7
                  local.get 10
                  i32.load
                  local.tee 12
                  if  ;; label = @8
                    local.get 6
                    local.get 4
                    i32.load offset=16
                    i32.store offset=24
                    local.get 6
                    local.get 4
                    v128.load align=4
                    v128.store offset=8 align=8
                    local.get 6
                    i32.const 304
                    i32.add
                    local.get 12
                    local.get 6
                    i32.const 112
                    i32.add
                    local.get 3
                    local.get 6
                    i32.const 8
                    i32.add
                    call $fn_3320
                    local.get 6
                    i32.load offset=312
                    local.get 6
                    i32.load offset=304
                    i32.sub
                    local.tee 12
                    local.get 6
                    i32.load offset=316
                    local.get 6
                    i32.load offset=308
                    i32.sub
                    local.tee 15
                    local.get 12
                    local.get 15
                    i32.gt_s
                    select
                    local.tee 12
                    local.get 7
                    local.get 7
                    local.get 12
                    i32.lt_s
                    select
                    local.set 7
                  end
                  local.get 10
                  i32.const 4
                  i32.add
                  local.tee 10
                  local.get 14
                  i32.ne
                  br_if 0 (;@7;)
                end
                br 1 (;@5;)
              end
              local.get 6
              i32.load offset=592
              local.tee 9
              local.get 6
              i32.load offset=584
              local.tee 8
              i32.le_s
              br_if 2 (;@3;)
              local.get 6
              i32.load offset=596
              local.tee 2
              local.get 6
              i32.load offset=588
              local.tee 11
              i32.le_s
              br_if 2 (;@3;)
              local.get 2
              local.get 11
              i32.sub
              local.set 1
              local.get 9
              local.get 8
              i32.sub
              local.set 13
            end
            local.get 1
            local.get 7
            i32.le_s
            local.get 7
            local.get 13
            i32.ge_s
            i32.and
            i32.eqz
            if  ;; label = @5
              local.get 6
              local.get 2
              f32.convert_i32_s
              f32.store offset=316
              local.get 6
              local.get 9
              f32.convert_i32_s
              f32.store offset=312
              local.get 6
              local.get 11
              f32.convert_i32_s
              f32.store offset=308
              local.get 6
              local.get 8
              f32.convert_i32_s
              f32.store offset=304
              local.get 6
              local.get 7
              local.get 1
              local.get 1
              local.get 7
              i32.gt_s
              select
              local.tee 2
              f32.convert_i32_s
              f32.store offset=108
              local.get 6
              local.get 13
              local.get 7
              local.get 7
              local.get 13
              i32.gt_s
              select
              local.tee 9
              f32.convert_i32_s
              f32.store offset=104
              local.get 6
              i64.const 0
              i64.store offset=96 align=4
              local.get 6
              i32.const 112
              i32.add
              local.tee 1
              local.get 6
              i32.const 304
              i32.add
              local.get 6
              i32.const 96
              i32.add
              call $fn_5889
              local.get 6
              i32.const 320
              i32.add
              local.get 1
              call $fn_5197
              i32.eqz
              br_if 3 (;@2;)
              i32.const 0
              local.set 11
              i32.const 0
              local.set 8
            end
            local.get 0
            local.get 6
            i32.const 320
            i32.add
            i32.const 192
            memory.copy
            local.get 0
            i32.const 1
            i32.store8 offset=208
            local.get 0
            local.get 2
            i32.store offset=204
            local.get 0
            local.get 9
            i32.store offset=200
            local.get 0
            local.get 11
            i32.store offset=196
            local.get 0
            local.get 8
            i32.store offset=192
            br 3 (;@1;)
          end
          unreachable
        end
        local.get 0
        i32.const 0
        i32.store8 offset=208
        local.get 0
        i32.const 0
        i32.store8
        br 1 (;@1;)
      end
      local.get 0
      i32.const 0
      i32.store8 offset=208
      local.get 0
      i32.const 0
      i32.store8
    end
    local.get 6
    i32.const 624
    i32.add
    global.set 0)
  ;; Function 3308
  ;; Public source: SkCanvas::internalSaveLayer(SkCanvas::SaveLayerRec const&, SkCanvas::SaveLayerStrategy, bool) | src/core/SkCanvas.cpp | match: likely
  (func $fn_3308 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 v128 v128 v128 f32)
    global.get 0
    i32.const 784
    i32.sub
    local.tee 4
    global.set 0
    local.get 0
    i32.const 2564
    i32.add
    call $fn_670
    local.set 5
    local.get 0
    i32.load offset=2596
    local.set 6
    local.get 5
    i32.const 0
    i32.store
    local.get 6
    i32.load offset=4
    local.set 8
    local.get 5
    i32.const 0
    i32.store offset=8
    local.get 5
    local.get 8
    i32.store offset=4
    local.get 5
    local.get 6
    v128.load offset=12 align=4
    v128.store offset=12 align=4
    local.get 5
    local.get 6
    v128.load offset=28 align=4
    v128.store offset=28 align=4
    local.get 5
    local.get 6
    v128.load offset=44 align=4
    v128.store offset=44 align=4
    local.get 5
    local.get 6
    v128.load offset=60 align=4
    v128.store offset=60 align=4
    local.get 5
    i32.const 0
    i32.store offset=76
    local.get 0
    local.get 5
    i32.store offset=2596
    local.get 8
    local.get 8
    i32.load
    i32.load offset=20
    call_indirect (type 0)
    local.get 0
    local.get 0
    i32.load
    i32.load offset=24
    call_indirect (type 1)
    i32.eqz
    if  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load offset=4
        local.tee 5
        if  ;; label = @3
          local.get 4
          i32.const 716
          i32.add
          local.get 5
          call $fn_286
          drop
          br 1 (;@2;)
        end
        local.get 4
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=716 align=4
        local.get 4
        i32.const 0
        i32.store offset=764
        local.get 4
        i64.const 4647714815446351872
        i64.store offset=756 align=4
        local.get 4
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=732 align=4
        local.get 4
        i64.const 4575657221408423936
        i64.store offset=748 align=4
      end
      local.get 4
      i32.const 716
      i32.add
      local.tee 5
      local.get 5
      i32.load offset=48
      i32.const -193
      i32.and
      i32.store offset=48
      local.get 4
      i32.const 0
      i32.store offset=712
      local.get 5
      local.get 4
      i32.const 712
      i32.add
      call $fn_626
      block  ;; label = @2
        local.get 4
        i32.load offset=712
        local.tee 5
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 5
        local.get 5
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      local.get 4
      i32.const 0
      i32.store offset=708
      local.get 4
      i32.const 716
      i32.add
      local.get 4
      i32.const 708
      i32.add
      call $fn_602
      block  ;; label = @2
        local.get 4
        i32.load offset=708
        local.tee 5
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 5
        local.get 5
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      local.get 4
      i32.const 0
      i32.store offset=704
      local.get 4
      i32.const 716
      i32.add
      local.get 4
      i32.const 704
      i32.add
      call $fn_1029
      block  ;; label = @2
        local.get 4
        i32.load offset=704
        local.tee 5
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 5
        local.get 5
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      i32.const 1
      local.set 10
      local.get 4
      local.get 4
      i32.load offset=764
      i32.const 1
      i32.or
      i32.store offset=764
      block (result i32)  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.load offset=4
          local.tee 5
          i32.eqz
          if  ;; label = @4
            local.get 4
            i32.const 0
            i32.store offset=700
            br 1 (;@3;)
          end
          local.get 5
          i32.load offset=16
          local.tee 5
          if  ;; label = @4
            local.get 5
            i32.const 1
            i32.atomic.rmw.add offset=4
            drop
          end
          local.get 4
          i32.const 700
          i32.add
          local.tee 6
          local.get 5
          i32.store
          local.get 6
          local.get 4
          i32.load offset=700
          br_if 1 (;@2;)
          drop
        end
        i32.const 16
        local.get 1
        i32.load offset=12
        local.tee 5
        local.get 5
        i32.const 16
        i32.ge_u
        select
        local.set 10
        local.get 1
        i32.load offset=8
      end
      local.set 14
      local.get 1
      i32.load offset=16
      local.set 8
      local.get 4
      i32.load offset=736
      local.set 5
      local.get 4
      i32.load offset=728
      local.set 6
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.load8_u offset=28
          i32.const 4
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          i32.const 1
          local.set 7
          local.get 10
          br_if 0 (;@3;)
          local.get 6
          br_if 0 (;@3;)
          local.get 5
          br_if 0 (;@3;)
          i32.const 1
          local.set 11
          local.get 4
          f32.load offset=752
          f32.const 0x1p+0 (;=1;)
          f32.lt
          local.get 8
          i32.or
          i32.eqz
          local.set 8
          br 1 (;@2;)
        end
        local.get 7
        local.get 8
        i32.const 0
        i32.ne
        i32.or
        i32.eqz
        local.set 8
        local.get 10
        if  ;; label = @3
          i32.const 1
          local.set 7
          br 1 (;@2;)
        end
        block  ;; label = @3
          local.get 6
          i32.eqz
          br_if 0 (;@3;)
          i32.const 0
          local.set 7
          local.get 4
          i32.const 260
          i32.add
          local.get 6
          i32.const 362412
          i32.const 0
          i32.const 0
          call $fn_1026
          block  ;; label = @4
            block  ;; label = @5
              local.get 4
              f32.load offset=272
              f32.const 0x0p+0 (;=0;)
              f32.ne
              br_if 0 (;@5;)
              local.get 4
              f32.load offset=260
              f32.const 0x0p+0 (;=0;)
              f32.ne
              br_if 0 (;@5;)
              local.get 4
              f32.load offset=264
              f32.const 0x0p+0 (;=0;)
              f32.eq
              br_if 1 (;@4;)
            end
            i32.const 1
            local.set 11
            br 2 (;@2;)
          end
          local.get 4
          f32.load offset=268
          f32.const 0x0p+0 (;=0;)
          f32.eq
          br_if 0 (;@3;)
          i32.const 1
          local.set 11
          br 1 (;@2;)
        end
        i32.const 1
        local.set 11
        local.get 5
        i32.eqz
        if  ;; label = @3
          i32.const 1
          local.set 7
          br 1 (;@2;)
        end
        local.get 5
        call $fn_5092
        i32.const 1
        i32.xor
        local.set 7
      end
      local.get 0
      i32.load offset=2596
      i32.load offset=4
      local.set 6
      local.get 4
      i32.const 362372
      v128.load align=4
      local.tee 20
      v128.store offset=552 align=8
      local.get 4
      i32.const 362356
      v128.load align=4
      local.tee 21
      v128.store offset=536 align=8
      local.get 4
      i32.const 362340
      v128.load align=4
      local.tee 22
      v128.store offset=520 align=8
      local.get 4
      local.get 22
      v128.store offset=584 align=8
      local.get 4
      local.get 21
      v128.store offset=600 align=8
      local.get 4
      local.get 20
      v128.store offset=616 align=8
      local.get 4
      i32.const 362324
      v128.load align=4
      local.tee 20
      v128.store offset=504 align=8
      local.get 4
      local.get 20
      v128.store offset=568 align=8
      local.get 4
      i32.const 260
      i32.add
      local.get 6
      local.get 6
      i32.load
      i32.load offset=16
      call_indirect (type 2)
      local.get 4
      local.get 4
      v128.load offset=260 align=4
      v128.store offset=488 align=8
      i32.const 0
      local.set 5
      block (result i32)  ;; label = @2
        i32.const 0
        local.get 1
        i32.load
        local.tee 9
        i32.eqz
        br_if 0 (;@2;)
        drop
        i32.const 0
        local.get 8
        i32.eqz
        br_if 0 (;@2;)
        drop
        i32.const 0
        local.get 7
        i32.eqz
        br_if 0 (;@2;)
        drop
        local.get 9
        i32.load8_u
        local.set 5
        local.get 4
        local.get 9
        i64.load offset=1 align=1
        i64.store offset=472
        local.get 4
        local.get 9
        i64.load offset=8 align=1
        i64.store offset=479 align=1
        i32.const 1
      end
      local.set 7
      local.get 4
      local.get 4
      i64.load offset=479 align=1
      i64.store offset=240 align=1
      local.get 4
      local.get 7
      i32.store8 offset=248
      local.get 4
      local.get 4
      i64.load offset=472
      i64.store offset=233 align=1
      local.get 4
      local.get 4
      i64.load offset=240 align=4
      i64.store offset=32
      local.get 4
      local.get 4
      i32.load offset=248
      i32.store offset=40
      local.get 4
      local.get 10
      i32.store offset=256
      local.get 4
      local.get 14
      i32.store offset=252
      local.get 4
      local.get 5
      i32.store8 offset=232
      local.get 4
      local.get 4
      i64.load offset=252 align=4
      i64.store offset=48
      local.get 4
      local.get 4
      i64.load offset=232 align=4
      i64.store offset=24
      local.get 4
      i32.const 260
      i32.add
      local.get 4
      i32.const 48
      i32.add
      local.get 6
      i32.const 44
      i32.add
      local.get 4
      i32.const 488
      i32.add
      local.get 4
      i32.const 24
      i32.add
      f32.const 0x1p+0 (;=1;)
      call $fn_3307
      block  ;; label = @2
        local.get 4
        i32.load8_u offset=468
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.load offset=2596
          i32.load offset=4
          local.set 1
          local.get 4
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=144 align=8
          local.get 1
          local.get 4
          i32.const 144
          i32.add
          i32.const 1
          i32.const 0
          local.get 1
          i32.load
          i32.load offset=28
          call_indirect (type 6)
          br 1 (;@2;)
        end
        local.get 4
        i32.const 504
        i32.add
        local.get 4
        i32.const 260
        i32.add
        i32.const 192
        memory.copy
        block  ;; label = @3
          local.get 4
          i32.load offset=460
          local.tee 7
          local.get 4
          i32.load offset=452
          local.tee 9
          i32.gt_s
          if  ;; label = @4
            local.get 4
            i32.load offset=464
            local.tee 12
            local.get 4
            i32.load offset=456
            local.tee 8
            i32.gt_s
            br_if 1 (;@3;)
          end
          block  ;; label = @4
            local.get 11
            br_if 0 (;@4;)
            local.get 6
            local.get 6
            i32.load
            i32.load offset=76
            call_indirect (type 1)
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=2628
            local.tee 2
            if  ;; label = @5
              local.get 2
              i32.const 1
              call $fn_510
              i32.eqz
              br_if 1 (;@4;)
            end
            local.get 6
            i32.load offset=8
            local.tee 3
            if  ;; label = @5
              local.get 3
              i32.const 1
              i32.atomic.rmw.add
              drop
            end
            local.get 4
            i32.const 144
            i32.add
            local.tee 2
            local.get 3
            i32.store
            local.get 2
            local.get 6
            i64.load offset=12 align=4
            i64.store offset=4 align=4
            block  ;; label = @5
              local.get 1
              i32.load offset=24
              local.tee 1
              i32.eqz
              br_if 0 (;@5;)
              local.get 1
              i32.const 1
              i32.atomic.rmw.add
              drop
              local.get 4
              local.get 1
              i32.store offset=228
              local.get 4
              i32.load offset=228
              local.set 3
              local.get 2
              i64.load offset=4 align=4
              local.set 19
              local.get 4
              i32.const 0
              i32.store offset=228
              local.get 4
              i32.const 80
              i32.add
              local.tee 1
              local.get 19
              i64.store offset=4 align=4
              local.get 1
              local.get 3
              i32.store
              local.get 2
              local.get 1
              call $fn_390
              local.get 1
              call $fn_211
              drop
              local.get 4
              i32.load offset=228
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
            local.get 4
            local.get 10
            i32.store offset=224
            local.get 4
            local.get 14
            i32.store offset=220
            local.get 4
            local.get 4
            i64.load offset=220 align=4
            i64.store
            local.get 0
            i32.const 0
            local.get 6
            local.get 4
            local.get 4
            i32.const 716
            i32.add
            i32.const 0
            local.get 2
            f32.const 0x1p+0 (;=1;)
            i32.const 3
            i32.const 0
            call $fn_3309
            local.get 2
            call $fn_211
            drop
          end
          local.get 0
          i32.load offset=2596
          i32.load offset=4
          local.set 1
          local.get 4
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=144 align=8
          local.get 1
          local.get 4
          i32.const 144
          i32.add
          i32.const 1
          i32.const 0
          local.get 1
          i32.load
          i32.load offset=28
          call_indirect (type 6)
          br 1 (;@2;)
        end
        i32.const 0
        local.set 5
        block (result i32)  ;; label = @3
          i32.const 0
          local.get 11
          br_if 0 (;@3;)
          drop
          i32.const 0
          local.get 9
          i32.const -2147483646
          i32.lt_s
          br_if 0 (;@3;)
          drop
          i32.const 0
          local.get 8
          i32.const -2147483646
          i32.lt_s
          br_if 0 (;@3;)
          drop
          i32.const 0
          local.get 7
          i32.const 2147483647
          i32.eq
          br_if 0 (;@3;)
          drop
          i32.const 0
          local.get 12
          i32.const 2147483647
          i32.eq
          br_if 0 (;@3;)
          drop
          local.get 9
          i32.const 1
          i32.sub
          local.set 9
          local.get 8
          i32.const 1
          i32.sub
          local.set 8
          local.get 7
          i32.const 1
          i32.add
          local.set 7
          local.get 12
          i32.const 1
          i32.add
          local.set 12
          i32.const 1
        end
        local.set 16
        local.get 2
        i32.eqz
        if  ;; label = @3
          i32.const 1
          local.set 5
          block  ;; label = @4
            local.get 3
            br_if 0 (;@4;)
            i32.const 16
            local.set 5
            local.get 1
            i32.load8_u offset=28
            i32.const 16
            i32.and
            br_if 0 (;@4;)
            i32.const 4
            local.set 5
            local.get 6
            i32.load offset=12
            local.tee 2
            i32.const 30
            i32.ge_u
            if  ;; label = @5
              unreachable
            end
            local.get 2
            i32.const 2
            i32.shl
            i32.const 129996
            i32.add
            i32.load
            i32.const 4
            i32.le_s
            if  ;; label = @5
              local.get 2
              i32.const 21
              i32.gt_u
              br_if 1 (;@4;)
              i32.const 1
              local.get 2
              i32.shl
              i32.const 2097232
              i32.and
              i32.eqz
              br_if 1 (;@4;)
            end
            local.get 2
            local.set 5
          end
          local.get 12
          local.get 8
          i32.sub
          local.set 13
          local.get 7
          local.get 9
          i32.sub
          local.set 15
          block  ;; label = @4
            local.get 1
            i32.load offset=24
            local.tee 2
            if  ;; label = @5
              local.get 2
              i32.const 1
              i32.atomic.rmw.add
              drop
              br 1 (;@4;)
            end
            local.get 6
            i32.load offset=8
            local.tee 2
            if  ;; label = @5
              local.get 2
              i32.const 1
              i32.atomic.rmw.add
              drop
            end
          end
          local.get 4
          local.get 2
          i32.store offset=216
          local.get 4
          i32.const 80
          i32.add
          local.get 15
          local.get 13
          local.get 5
          i32.const 2
          local.get 4
          i32.const 216
          i32.add
          call $fn_752
          block  ;; label = @4
            local.get 4
            i32.load offset=216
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
            call $free
          end
          local.get 0
          i32.load offset=2608
          local.set 15
          local.get 1
          i32.load offset=28
          local.set 17
          local.get 0
          i32.load offset=2624
          local.set 18
          local.get 4
          i32.const 80
          i32.add
          local.tee 13
          i32.load
          local.tee 5
          if  ;; label = @4
            local.get 5
            i32.const 1
            i32.atomic.rmw.add
            drop
          end
          local.get 4
          i32.const 144
          i32.add
          local.tee 2
          local.get 5
          i32.store
          local.get 2
          local.get 13
          i64.load offset=4 align=4
          i64.store offset=4 align=4
          local.get 4
          i64.load offset=92 align=4
          local.set 19
          local.get 2
          local.get 18
          i32.store offset=24
          local.get 2
          local.get 15
          local.get 17
          i32.const 30
          i32.shl
          i32.const 31
          i32.shr_s
          i32.and
          i32.store offset=20
          local.get 2
          local.get 19
          i64.store offset=12 align=4
          local.get 4
          i32.const 768
          i32.add
          local.get 6
          local.get 2
          local.get 1
          i32.load offset=4
          local.get 6
          i32.load
          i32.load offset=112
          call_indirect (type 6)
          local.get 4
          i32.load offset=768
          local.set 5
          local.get 2
          call $fn_211
          drop
          local.get 13
          call $fn_211
          drop
        end
        block (result i32)  ;; label = @3
          local.get 5
          if  ;; label = @4
            local.get 1
            i32.load offset=16
            local.get 1
            i32.load offset=28
            i32.const 4
            i32.and
            i32.or
            i32.const 0
            i32.ne
            br 1 (;@3;)
          end
          local.get 4
          i64.const 0
          i64.store offset=80 align=4
          local.get 4
          local.get 12
          local.get 8
          i32.sub
          i32.store offset=92
          local.get 4
          local.get 7
          local.get 9
          i32.sub
          i32.store offset=88
          local.get 4
          i32.const 144
          i32.add
          local.get 0
          local.get 0
          i32.load
          i32.load offset=44
          call_indirect (type 2)
          local.get 4
          i32.load offset=144
          local.tee 2
          if  ;; label = @4
            local.get 2
            i32.const 1
            i32.atomic.rmw.add
            drop
          end
          local.get 4
          local.get 2
          i32.store offset=212
          i32.const 388
          call $allocate_or_abort_207
          local.get 4
          local.get 4
          i32.load offset=212
          i32.store offset=768
          local.get 4
          i32.const 0
          i32.store offset=212
          local.get 4
          i32.const 80
          i32.add
          local.get 0
          i32.const 2604
          i32.add
          local.get 4
          i32.const 768
          i32.add
          call $fn_3337
          local.set 5
          block  ;; label = @4
            local.get 4
            i32.load offset=768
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
            call $free
          end
          block  ;; label = @4
            local.get 4
            i32.load offset=212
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
            call $free
          end
          local.get 4
          i32.const 144
          i32.add
          call $fn_211
          drop
          i32.const 0
        end
        local.get 16
        if  ;; label = @3
          local.get 4
          i32.const 80
          i32.add
          local.get 5
          local.get 5
          i32.load
          i32.load offset=16
          call_indirect (type 2)
          local.get 4
          local.get 4
          v128.load64_zero offset=80
          v128.const i32x4 0x7ffffffe 0x7ffffffe 0x7ffffffe 0x7ffffffe
          i32x4.min_s
          local.get 4
          v128.load64_zero offset=88
          v128.const i32x4 0x80000002 0x80000002 0x80000002 0x80000002
          i32x4.max_s
          i8x16.shuffle 0 1 2 3 4 5 6 7 16 17 18 19 20 21 22 23
          v128.const i32x4 0x00000001 0x00000001 0xffffffff 0xffffffff
          i32x4.add
          f32x4.convert_i32x4_s
          v128.store offset=144
          local.get 5
          local.get 4
          i32.const 144
          i32.add
          i32.const 1
          i32.const 0
          local.get 5
          i32.load
          i32.load offset=28
          call_indirect (type 6)
        end
        local.get 4
        i32.const 144
        i32.add
        local.tee 2
        local.get 6
        i32.const 108
        i32.add
        local.get 4
        i32.const 504
        i32.add
        call $fn_700
        local.get 4
        i32.const 80
        i32.add
        local.tee 12
        local.get 4
        i32.const 632
        i32.add
        local.get 6
        i32.const 172
        i32.add
        call $fn_700
        local.get 5
        local.get 2
        local.get 12
        local.get 4
        i32.const 568
        i32.add
        local.get 9
        local.get 8
        call $fn_3343
        if  ;; label = @3
          local.get 2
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
          local.get 1
          i32.load offset=16
          local.tee 7
          if (result i32)  ;; label = @4
            local.get 7
            i32.const 1
            i32.atomic.rmw.add offset=4
            drop
            local.get 1
            i32.load offset=16
            i32.eqz
          else
            i32.const 1
          end
          local.set 8
          local.get 4
          local.get 7
          i32.store offset=80
          local.get 1
          f32.load offset=32
          local.set 23
          local.get 4
          local.get 7
          i32.const 0
          i32.ne
          i32.store offset=76
          local.get 4
          local.get 4
          i32.const 80
          i32.add
          i32.const 0
          local.get 7
          select
          i32.store offset=72
          local.get 1
          i32.load offset=20
          local.set 1
          local.get 4
          local.get 4
          i64.load offset=72 align=4
          i64.store offset=16
          local.get 0
          local.get 6
          local.get 5
          local.get 4
          i32.const 16
          i32.add
          local.get 2
          local.get 8
          local.get 11
          i32.and
          local.get 23
          f32.const 0x1p+0 (;=1;)
          f32.eq
          i32.and
          local.get 5
          i32.const 8
          i32.add
          local.get 23
          local.get 1
          i32.const 0
          call $fn_3309
          block  ;; label = @4
            local.get 4
            i32.load offset=80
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
          local.get 2
          call $fn_249
          drop
        end
        local.get 0
        i32.load offset=2596
        local.set 6
        local.get 4
        local.get 10
        i32.store offset=64
        local.get 4
        local.get 14
        i32.store offset=60
        local.get 4
        local.get 5
        i32.store offset=68
        local.get 4
        local.get 4
        i64.load offset=60 align=4
        i64.store offset=8
        local.get 4
        i32.const 716
        i32.add
        local.set 10
        global.get 0
        i32.const 32
        i32.sub
        local.tee 2
        global.set 0
        i32.const 80
        call $allocate_or_abort_207
        local.set 1
        local.get 4
        i32.load offset=68
        local.set 5
        local.get 4
        i32.const 0
        i32.store offset=68
        local.get 4
        i64.load offset=8 align=4
        local.set 19
        local.get 1
        i64.const 0
        i64.store offset=12 align=4
        local.get 1
        local.get 5
        i32.store
        block  ;; label = @3
          block  ;; label = @4
            local.get 19
            i64.const 32
            i64.shr_u
            i32.wrap_i64
            local.tee 5
            i32.const 3
            i32.ge_s
            if  ;; label = @5
              local.get 2
              i64.const 1073741823
              i64.store offset=24
              local.get 2
              i32.const 4
              i32.store offset=16
              local.get 2
              i32.const 8
              i32.add
              local.get 2
              i32.const 16
              i32.add
              local.get 5
              f64.const 0x1p+0 (;=1;)
              call $fn_220
              local.get 2
              i32.load offset=12
              local.set 7
              local.get 1
              local.get 2
              i32.load offset=8
              i32.store offset=12
              local.get 1
              local.get 5
              i32.store offset=16
              local.get 1
              local.get 7
              i32.const 1
              i32.shr_u
              i32.const 1
              i32.or
              i32.store offset=20
              br 1 (;@4;)
            end
            local.get 1
            i32.const 4
            i32.store offset=20
            local.get 1
            local.get 5
            i32.store offset=16
            local.get 1
            local.get 1
            i32.const 4
            i32.add
            i32.store offset=12
            local.get 5
            i32.const 0
            i32.le_s
            br_if 1 (;@3;)
          end
          local.get 19
          i32.wrap_i64
          local.set 11
          i32.const 0
          local.set 7
          loop  ;; label = @4
            local.get 7
            i32.const 2
            i32.shl
            local.tee 8
            local.get 1
            i32.load offset=12
            i32.add
            local.get 8
            local.get 11
            i32.add
            i32.load
            local.tee 8
            if  ;; label = @5
              local.get 8
              i32.const 1
              i32.atomic.rmw.add offset=4
              drop
              local.get 1
              i32.load offset=16
              local.set 5
            end
            local.get 8
            i32.store
            local.get 7
            i32.const 1
            i32.add
            local.tee 7
            local.get 5
            i32.lt_s
            br_if 0 (;@4;)
          end
        end
        local.get 1
        i32.const 24
        i32.add
        local.get 10
        call $fn_286
        drop
        local.get 1
        local.get 16
        i32.store8 offset=78
        local.get 1
        i32.const 0
        i32.store8 offset=77
        local.get 1
        local.get 3
        i32.store8 offset=76
        local.get 6
        local.get 1
        call $fn_5147
        local.get 6
        local.get 6
        i32.load
        i32.load
        i32.store offset=4
        local.get 2
        i32.const 32
        i32.add
        global.set 0
        block  ;; label = @3
          local.get 4
          i32.load offset=68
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
      end
      block  ;; label = @2
        local.get 0
        i32.load offset=2596
        i32.load offset=4
        local.tee 1
        local.get 1
        i32.load
        i32.load offset=52
        call_indirect (type 1)
        if  ;; label = @3
          local.get 4
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=768
          br 1 (;@2;)
        end
        local.get 4
        i32.const 80
        i32.add
        local.get 1
        local.get 1
        i32.load
        i32.load offset=16
        call_indirect (type 2)
        local.get 4
        local.get 4
        v128.load offset=80
        f32x4.convert_i32x4_s
        v128.store offset=144
        local.get 4
        i32.const 768
        i32.add
        local.get 1
        i32.const 108
        i32.add
        local.get 4
        i32.const 144
        i32.add
        call $fn_699
        local.get 4
        local.get 4
        v128.load offset=768
        v128.const i32x4 0xbf800000 0xbf800000 0x3f800000 0x3f800000
        f32x4.add
        v128.store offset=768
      end
      local.get 0
      local.get 4
      v128.load offset=768
      v128.store offset=2652 align=4
      block  ;; label = @2
        local.get 4
        i32.load offset=700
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
      local.get 4
      i32.const 716
      i32.add
      call $fn_249
      drop
    end
    local.get 4
    i32.const 784
    i32.add
    global.set 0)
  ;; Function 3309
  ;; Public source: SkCanvas::internalDrawDeviceWithFilter(SkDevice*, SkDevice*, SkSpan<sk_sp<SkImageFilter>, 4294967295ul>, SkPaint const&, SkCanvas::DeviceCompatibleWithFilter, SkColorInfo const&, float, SkTileMode, bool) | src/core/SkCanvas.cpp | match: likely
  (func $fn_3309 (type 201) (param i32 i32 i32 i32 i32 i32 i32 f32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i64 v128 v128 v128)
    global.get 0
    i32.const 1664
    i32.sub
    local.tee 10
    global.set 0
    local.get 6
    i32.load
    local.tee 11
    if  ;; label = @1
      local.get 11
      i32.const 1
      i32.atomic.rmw.add
      drop
    end
    local.get 10
    i32.const 1660
    i32.add
    local.get 11
    i32.store
    i32.const 1
    local.set 11
    block  ;; label = @1
      local.get 9
      br_if 0 (;@1;)
      i32.const 4
      local.set 11
      local.get 6
      i32.load offset=4
      local.tee 6
      i32.const 30
      i32.ge_u
      if  ;; label = @2
        unreachable
      end
      local.get 6
      i32.const 2
      i32.shl
      i32.const 129996
      i32.add
      i32.load
      i32.const 4
      i32.le_s
      if  ;; label = @2
        local.get 6
        i32.const 21
        i32.gt_u
        br_if 1 (;@1;)
        i32.const 1
        local.get 6
        i32.shl
        i32.const 2097232
        i32.and
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 6
      local.set 11
    end
    block (result i32)  ;; label = @1
      local.get 1
      if  ;; label = @2
        local.get 10
        i32.const 1592
        i32.add
        local.get 1
        i32.const 172
        i32.add
        local.get 0
        i32.load offset=2596
        i32.const 12
        i32.add
        call $fn_700
        local.get 1
        i64.load offset=20 align=4
        local.tee 18
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        local.set 0
        local.get 18
        i32.wrap_i64
        br 1 (;@1;)
      end
      local.get 10
      i32.const 1640
      i32.add
      i32.const 362372
      v128.load align=4
      v128.store align=8
      local.get 10
      i32.const 1624
      i32.add
      i32.const 362356
      v128.load align=4
      v128.store align=8
      local.get 10
      i32.const 1608
      i32.add
      i32.const 362340
      v128.load align=4
      v128.store align=8
      local.get 10
      i32.const 362324
      v128.load align=4
      v128.store offset=1592 align=8
      i32.const 0
      local.set 0
      i32.const 0
    end
    local.set 6
    local.get 10
    i64.const 69784829952
    i64.store offset=1584
    local.get 10
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store offset=1568
    local.get 10
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store offset=1552
    local.get 10
    i32.const 1408
    i32.add
    i32.const 362372
    v128.load align=4
    local.tee 19
    v128.store align=8
    local.get 10
    i32.const 1392
    i32.add
    i32.const 362356
    v128.load align=4
    local.tee 20
    v128.store align=8
    local.get 10
    i32.const 1376
    i32.add
    i32.const 362340
    v128.load align=4
    local.tee 21
    v128.store align=8
    local.get 10
    i32.const 1440
    i32.add
    local.get 21
    v128.store align=8
    local.get 10
    i32.const 1456
    i32.add
    local.get 20
    v128.store align=8
    local.get 10
    i32.const 1472
    i32.add
    local.get 19
    v128.store align=8
    local.get 10
    i32.const 362324
    v128.load align=4
    local.tee 19
    v128.store offset=1360 align=8
    local.get 10
    local.get 19
    v128.store offset=1424 align=8
    local.get 10
    i32.const 1504
    i32.add
    i32.const 362340
    v128.load align=4
    v128.store align=8
    local.get 10
    i32.const 1520
    i32.add
    i32.const 362356
    v128.load align=4
    v128.store align=8
    local.get 10
    i32.const 1536
    i32.add
    i32.const 362372
    v128.load align=4
    v128.store align=8
    local.get 10
    i32.const 362324
    v128.load align=4
    v128.store offset=1488 align=8
    local.get 10
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=1344 align=8
    local.get 10
    i32.const 944
    i32.add
    local.tee 12
    local.get 2
    local.get 2
    i32.load
    i32.load offset=16
    call_indirect (type 2)
    local.get 10
    local.get 10
    v128.load offset=944 align=4
    v128.store offset=1328 align=8
    block  ;; label = @1
      local.get 10
      i32.const 1296
      i32.add
      local.get 2
      block (result i32)  ;; label = @2
        local.get 5
        if  ;; label = @3
          local.get 10
          i32.const 416
          i32.add
          local.get 1
          local.get 2
          call $fn_3342
          local.get 10
          i32.const 1072
          i32.add
          local.get 2
          local.get 1
          call $fn_3342
          local.get 10
          local.get 10
          v128.load offset=464 align=4
          v128.store offset=992 align=8
          local.get 10
          local.get 10
          v128.load offset=448 align=4
          v128.store offset=976 align=8
          local.get 10
          local.get 10
          v128.load offset=432 align=4
          v128.store offset=960 align=8
          local.get 10
          i32.const 1024
          i32.add
          local.get 10
          i32.const 1608
          i32.add
          v128.load align=8
          v128.store align=8
          local.get 10
          i32.const 1040
          i32.add
          local.get 10
          i32.const 1624
          i32.add
          v128.load align=8
          v128.store align=8
          local.get 10
          i32.const 1056
          i32.add
          local.get 10
          i32.const 1640
          i32.add
          v128.load align=8
          v128.store align=8
          local.get 10
          local.get 10
          v128.load offset=416 align=4
          v128.store offset=944 align=8
          local.get 10
          local.get 10
          v128.load offset=1592 align=8
          v128.store offset=1008 align=8
          local.get 10
          i32.const 1360
          i32.add
          local.get 12
          i32.const 192
          memory.copy
          local.get 10
          local.get 0
          i32.store offset=1356
          local.get 10
          local.get 6
          i32.store offset=1352
          local.get 10
          i64.const 0
          i64.store offset=1344
          i32.const 908652
          v128.load align=4
          local.set 19
          i32.const 908636
          v128.load align=4
          local.set 20
          local.get 10
          i32.const 1584
          i32.add
          i32.const 908668
          i64.load align=4
          i64.store
          local.get 10
          i32.const 1568
          i32.add
          local.get 19
          v128.store
          local.get 10
          local.get 20
          v128.store offset=1552
          local.get 1
          br 1 (;@2;)
        end
        local.get 3
        i64.load align=4
        local.set 18
        local.get 10
        i32.const 1316
        i32.add
        local.tee 0
        i32.const 0
        i32.store8
        local.get 10
        local.get 10
        i32.const 1308
        i32.add
        i64.load align=4
        i64.store offset=32
        local.get 10
        local.get 0
        i32.load
        i32.store offset=40
        local.get 10
        i32.const 0
        i32.store8 offset=1300
        local.get 10
        local.get 18
        i64.store offset=1320
        local.get 10
        local.get 18
        i64.store offset=48
        local.get 10
        local.get 10
        i64.load offset=1300 align=4
        i64.store offset=24
        local.get 10
        i32.const 944
        i32.add
        local.tee 0
        local.get 10
        i32.const 48
        i32.add
        local.get 2
        i32.const 44
        i32.add
        local.get 10
        i32.const 1328
        i32.add
        local.get 10
        i32.const 24
        i32.add
        f32.const 0x1p+0 (;=1;)
        local.get 7
        local.get 7
        f32.const 0x1p+0 (;=1;)
        f32.gt
        select
        local.tee 7
        f32.const 0x0p+0 (;=0;)
        local.get 7
        f32.const 0x0p+0 (;=0;)
        f32.gt
        select
        call $fn_3307
        local.get 10
        i32.load8_u offset=1152
        i32.const 1
        i32.ne
        br_if 1 (;@1;)
        local.get 10
        i32.const 1360
        i32.add
        local.get 0
        i32.const 192
        memory.copy
        local.get 10
        local.get 10
        v128.load offset=1136 align=4
        v128.store offset=1344 align=8
        local.get 1
        if  ;; label = @3
          block  ;; label = @4
            local.get 10
            i32.load offset=1352
            local.get 10
            i32.load offset=1344
            i32.le_s
            br_if 0 (;@4;)
            local.get 10
            i32.load offset=1356
            local.get 10
            i32.load offset=1348
            i32.le_s
            br_if 0 (;@4;)
            local.get 10
            i32.const 362372
            v128.load align=4
            v128.store offset=464 align=8
            local.get 10
            i32.const 362356
            v128.load align=4
            v128.store offset=448 align=8
            local.get 10
            i32.const 362340
            v128.load align=4
            v128.store offset=432 align=8
            local.get 10
            i32.const 362324
            v128.load align=4
            v128.store offset=416 align=8
            local.get 10
            i32.const 1592
            i32.add
            local.get 10
            i32.const 416
            i32.add
            local.tee 0
            call $fn_2130
            i32.eqz
            br_if 3 (;@1;)
            local.get 10
            i32.const 160
            i32.add
            local.get 10
            i32.const 1424
            i32.add
            local.get 0
            call $fn_700
            local.get 10
            i32.const 128
            i32.store offset=1588
            local.get 10
            local.get 10
            f32.load offset=220
            f32.store offset=1584
            local.get 10
            local.get 10
            f32.load offset=188
            f32.store offset=1580
            local.get 10
            local.get 10
            f32.load offset=172
            f32.store offset=1576
            local.get 10
            local.get 10
            f32.load offset=212
            f32.store offset=1572
            local.get 10
            local.get 10
            f32.load offset=180
            f32.store offset=1568
            local.get 10
            local.get 10
            f32.load offset=164
            f32.store offset=1564
            local.get 10
            local.get 10
            f32.load offset=208
            f32.store offset=1560
            local.get 10
            local.get 10
            f32.load offset=176
            f32.store offset=1556
            local.get 10
            local.get 10
            f32.load offset=160
            f32.store offset=1552
          end
          local.get 1
          br 1 (;@2;)
        end
        local.get 10
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=1344 align=8
        local.get 2
      end
      i32.const 28
      i32.add
      local.get 11
      local.get 2
      i32.load
      i32.load offset=236
      call_indirect (type 6)
      i32.const 0
      local.set 11
      local.get 10
      i32.const 1288
      i32.add
      i32.const 0
      i32.store
      local.get 10
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=1272 align=8
      local.get 10
      i32.load offset=1296
      local.set 12
      local.get 10
      i32.const 0
      i32.store offset=1296
      local.get 10
      i32.const 362396
      v128.load align=4
      v128.store offset=432 align=4
      local.get 10
      i64.const 0
      i64.store offset=416 align=4
      local.get 10
      i32.const 362388
      i64.load align=4
      i64.store offset=424 align=4
      local.get 10
      i32.const 3
      i32.store offset=448
      local.get 10
      i64.const 69784829952
      i64.store offset=976
      local.get 10
      v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
      v128.store offset=960
      local.get 10
      v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
      v128.store offset=944
      local.get 10
      i32.const 944
      i32.add
      f32.const 0x0p+0 (;=0;)
      f32.const 0x0p+0 (;=0;)
      call $fn_292
      local.get 10
      local.get 10
      i64.load offset=976
      i64.store offset=484 align=4
      local.get 10
      local.get 10
      v128.load offset=960
      v128.store offset=468 align=4
      local.get 10
      local.get 10
      v128.load offset=944
      v128.store offset=452 align=4
      local.get 10
      i32.const 0
      i32.store offset=492
      i32.const 0
      local.set 0
      local.get 10
      i32.load offset=416
      local.tee 6
      if  ;; label = @2
        local.get 6
        i32.load offset=20
        local.get 6
        i32.load offset=12
        i32.sub
        local.set 11
        local.get 6
        i32.load offset=16
        local.get 6
        i32.load offset=8
        i32.sub
        local.set 0
      end
      local.get 10
      local.get 11
      i32.store offset=172
      local.get 10
      local.get 0
      i32.store offset=168
      local.get 10
      i64.const 0
      i64.store offset=160 align=4
      local.get 10
      i32.const 496
      i32.add
      local.get 10
      i32.const 452
      i32.add
      local.get 10
      i32.const 160
      i32.add
      call $fn_583
      local.get 10
      local.get 12
      i32.store offset=944
      local.get 10
      i32.load offset=1660
      local.set 0
      local.get 10
      i32.const 948
      i32.add
      local.tee 12
      local.get 10
      i32.const 1360
      i32.add
      i32.const 192
      memory.copy
      local.get 10
      local.get 10
      v128.load offset=1344 align=8
      v128.store offset=1140 align=4
      local.get 10
      i32.load offset=416
      local.tee 6
      if  ;; label = @2
        local.get 6
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
      end
      local.get 10
      local.get 6
      i32.store offset=1156
      local.get 10
      i32.const 1160
      i32.add
      local.tee 13
      local.get 10
      i32.const 420
      i32.add
      i32.const 72
      memory.copy
      local.get 10
      i32.load offset=492
      local.tee 6
      if  ;; label = @2
        local.get 6
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
      end
      local.get 10
      local.get 6
      i32.store offset=1232
      local.get 10
      local.get 10
      v128.load offset=496 align=4
      v128.store offset=1236 align=4
      local.get 0
      if  ;; label = @2
        local.get 0
        i32.const 1
        i32.atomic.rmw.add
        drop
      end
      local.get 10
      local.get 0
      i32.store offset=1252
      local.get 10
      local.get 10
      i32.const 1272
      i32.add
      i32.store offset=1256
      block  ;; label = @2
        local.get 10
        i32.load offset=492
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
        local.get 10
        i32.load offset=416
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
      local.get 10
      i32.const 362396
      v128.load align=4
      v128.store offset=864 align=4
      local.get 10
      i64.const 0
      i64.store offset=848 align=4
      local.get 10
      i32.const 3
      i32.store offset=880
      local.get 10
      i32.const 362388
      i64.load align=4
      i64.store offset=856 align=4
      local.get 10
      i64.const 69784829952
      i64.store offset=448
      local.get 10
      v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
      v128.store offset=432
      local.get 10
      v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
      v128.store offset=416
      local.get 10
      i32.const 416
      i32.add
      f32.const 0x0p+0 (;=0;)
      f32.const 0x0p+0 (;=0;)
      call $fn_292
      local.get 10
      local.get 10
      i64.load offset=448
      i64.store offset=916 align=4
      local.get 10
      local.get 10
      v128.load offset=432
      v128.store offset=900 align=4
      local.get 10
      local.get 10
      v128.load offset=416
      v128.store offset=884 align=4
      i32.const 0
      local.set 11
      local.get 10
      i32.const 0
      i32.store offset=924
      i32.const 0
      local.set 0
      local.get 10
      i32.load offset=848
      local.tee 6
      if  ;; label = @2
        local.get 6
        i32.load offset=20
        local.get 6
        i32.load offset=12
        i32.sub
        local.set 11
        local.get 6
        i32.load offset=16
        local.get 6
        i32.load offset=8
        i32.sub
        local.set 0
      end
      local.get 10
      i32.const 1236
      i32.add
      local.set 14
      local.get 10
      local.get 11
      i32.store offset=428
      local.get 10
      local.get 0
      i32.store offset=424
      local.get 10
      i64.const 0
      i64.store offset=416 align=4
      local.get 10
      i32.const 928
      i32.add
      local.get 10
      i32.const 884
      i32.add
      local.get 10
      i32.const 416
      i32.add
      call $fn_583
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 10
          i32.load offset=1352
          local.get 10
          i32.load offset=1344
          i32.le_s
          br_if 0 (;@3;)
          local.get 10
          i32.load offset=1356
          local.get 10
          i32.load offset=1348
          i32.le_s
          br_if 0 (;@3;)
          local.get 10
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=376 align=8
          local.get 10
          i32.const 1552
          i32.add
          local.get 10
          i32.const 1344
          i32.add
          local.get 10
          i32.const 376
          i32.add
          call $fn_2031
          i32.eqz
          br_if 1 (;@2;)
          local.get 10
          i32.load offset=1256
          local.tee 0
          if  ;; label = @4
            local.get 0
            local.get 0
            i32.load offset=8
            i32.const 1
            i32.add
            i32.store offset=8
          end
          local.get 10
          local.get 1
          i64.load offset=20 align=4
          local.tee 18
          i64.store32 offset=424
          local.get 10
          i64.const 0
          i64.store offset=416 align=4
          local.get 10
          local.get 10
          v128.load offset=376 align=8
          v128.store offset=8 align=8
          local.get 10
          local.get 18
          i64.const 32
          i64.shr_u
          i64.store32 offset=428
          local.get 10
          i32.const 136
          i32.add
          local.get 10
          i32.const 416
          i32.add
          local.tee 0
          local.get 10
          i32.const 8
          i32.add
          local.get 8
          call $fn_5196
          local.get 10
          local.get 10
          i32.const 1584
          i32.add
          i64.load
          i64.store offset=448
          local.get 10
          local.get 10
          i32.const 1568
          i32.add
          v128.load
          v128.store offset=432 align=8
          local.get 10
          local.get 10
          v128.load offset=1552
          v128.store offset=416 align=8
          block  ;; label = @4
            local.get 10
            i32.load offset=452
            local.tee 6
            i32.const 128
            i32.and
            if (result i32)  ;; label = @5
              local.get 0
              call $fn_252
            else
              local.get 6
            end
            i32.const 12
            i32.and
            br_if 0 (;@4;)
            local.get 10
            i32.const 736
            i32.add
            local.get 10
            i32.const 1552
            i32.add
            local.get 10
            i32.const 136
            i32.add
            call $fn_583
            local.get 10
            i32.load offset=748
            local.get 10
            i32.load offset=740
            i32.sub
            local.set 0
            block  ;; label = @5
              local.get 10
              i32.load offset=744
              local.get 10
              i32.load offset=736
              i32.sub
              local.tee 6
              local.get 10
              i32.load offset=144
              local.get 10
              i32.load offset=136
              i32.sub
              i32.ne
              br_if 0 (;@5;)
              local.get 0
              local.get 10
              i32.load offset=148
              local.get 10
              i32.load offset=140
              i32.sub
              i32.ne
              br_if 0 (;@5;)
              local.get 10
              local.get 10
              v128.load offset=136 align=8
              v128.store offset=160 align=8
              local.get 10
              i32.const 844
              i32.add
              local.tee 0
              local.get 1
              local.get 10
              i32.const 160
              i32.add
              i32.const 0
              local.get 1
              i32.load
              i32.load offset=212
              call_indirect (type 6)
              local.get 10
              local.get 10
              i64.load offset=736
              i64.store offset=88
              local.get 10
              i32.const 848
              i32.add
              local.get 10
              i32.const 416
              i32.add
              local.get 0
              local.get 10
              i32.const 88
              i32.add
              call $fn_5142
              local.tee 0
              call $fn_1732
              local.get 0
              call $fn_1025
              local.get 10
              i32.load offset=844
              local.tee 0
              i32.eqz
              br_if 1 (;@4;)
              local.get 0
              i32.const -1
              i32.atomic.rmw.add offset=4
              i32.const 1
              i32.ne
              br_if 1 (;@4;)
              local.get 0
              local.get 0
              i32.load
              i32.load offset=8
              call_indirect (type 0)
              br 1 (;@4;)
            end
            local.get 10
            local.get 10
            v128.load offset=136 align=8
            v128.store offset=88 align=8
            local.get 10
            local.get 6
            i64.extend_i32_u
            local.get 0
            i64.extend_i32_u
            i64.const 32
            i64.shl
            i64.or
            i64.store offset=400
            local.get 10
            i32.const 840
            i32.add
            local.get 1
            local.get 10
            i32.const 88
            i32.add
            local.get 10
            i32.const 400
            i32.add
            local.get 1
            i32.load
            i32.load offset=216
            call_indirect (type 6)
            local.get 10
            i32.const 362396
            v128.load align=4
            v128.store offset=432 align=4
            local.get 10
            i32.const 0
            i32.store offset=420
            local.get 10
            i32.const 3
            i32.store offset=448
            local.get 10
            i32.load offset=840
            local.set 0
            local.get 10
            i32.const 0
            i32.store offset=840
            local.get 10
            local.get 0
            i32.store offset=416
            local.get 10
            i32.const 362388
            i64.load align=4
            i64.store offset=424 align=4
            local.get 10
            i64.load offset=736
            local.set 18
            local.get 10
            i64.const 69784829952
            i64.store offset=192
            local.get 10
            v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
            v128.store offset=176
            local.get 10
            v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
            v128.store offset=160
            local.get 10
            i32.const 160
            i32.add
            local.get 18
            i32.wrap_i64
            f32.convert_i32_s
            local.get 18
            i64.const 32
            i64.shr_u
            i32.wrap_i64
            f32.convert_i32_s
            call $fn_292
            local.get 10
            local.get 10
            i64.load offset=192
            i64.store offset=484 align=4
            local.get 10
            local.get 10
            v128.load offset=176
            v128.store offset=468 align=4
            local.get 10
            local.get 10
            v128.load offset=160
            v128.store offset=452 align=4
            local.get 10
            i32.const 0
            i32.store offset=492
            i32.const 0
            local.set 11
            i32.const 0
            local.set 6
            local.get 10
            i32.load offset=416
            local.tee 0
            if  ;; label = @5
              local.get 0
              i32.load offset=20
              local.get 0
              i32.load offset=12
              i32.sub
              local.set 11
              local.get 0
              i32.load offset=16
              local.get 0
              i32.load offset=8
              i32.sub
              local.set 6
            end
            local.get 10
            local.get 11
            i32.store offset=172
            local.get 10
            local.get 6
            i32.store offset=168
            local.get 10
            i64.const 0
            i64.store offset=160 align=4
            local.get 10
            i32.const 496
            i32.add
            local.get 10
            i32.const 452
            i32.add
            local.get 10
            i32.const 160
            i32.add
            call $fn_583
            local.get 10
            i32.load offset=416
            local.set 6
            local.get 10
            i32.const 0
            i32.store offset=416
            local.get 10
            i32.load offset=848
            local.set 0
            local.get 10
            local.get 6
            i32.store offset=848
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
            local.get 10
            local.get 10
            i32.load offset=420
            i32.store offset=852
            local.get 10
            local.get 10
            i64.load offset=440 align=4
            i64.store offset=872 align=4
            local.get 10
            local.get 10
            v128.load offset=424 align=4
            v128.store offset=856 align=4
            local.get 10
            local.get 10
            i32.load offset=488
            i32.store offset=920
            local.get 10
            local.get 10
            i64.load offset=480 align=4
            i64.store offset=912 align=4
            local.get 10
            local.get 10
            v128.load offset=464 align=4
            v128.store offset=896 align=4
            local.get 10
            local.get 10
            v128.load offset=448 align=4
            v128.store offset=880 align=4
            local.get 10
            i32.load offset=492
            local.set 6
            local.get 10
            i32.const 0
            i32.store offset=492
            local.get 10
            i32.load offset=924
            local.set 0
            local.get 10
            local.get 6
            i32.store offset=924
            block  ;; label = @5
              local.get 0
              i32.eqz
              if  ;; label = @6
                local.get 10
                local.get 10
                v128.load offset=496 align=4
                v128.store offset=928 align=4
                br 1 (;@5;)
              end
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
              local.get 10
              i32.load offset=492
              local.set 0
              local.get 10
              local.get 10
              v128.load offset=496 align=4
              v128.store offset=928 align=4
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
            block  ;; label = @5
              local.get 10
              i32.load offset=416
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
              local.get 10
              i32.load offset=840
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
            i32.load offset=1256
            local.tee 0
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            local.get 0
            i32.load offset=8
            i32.const 1
            i32.add
            i32.store offset=8
          end
          block  ;; label = @4
            block  ;; label = @5
              local.get 5
              i32.const 1
              i32.sub
              br_table 2 (;@3;) 0 (;@5;) 1 (;@4;)
            end
            local.get 10
            i32.const 416
            i32.add
            local.set 1
            i32.const 0
            local.set 6
            global.get 0
            i32.const 48
            i32.sub
            local.tee 0
            global.set 0
            block  ;; label = @5
              local.get 10
              i32.const 848
              i32.add
              local.tee 5
              i32.load
              i32.eqz
              if  ;; label = @6
                local.get 1
                i64.const 0
                i64.store align=4
                local.get 1
                i32.const 3
                i32.store offset=32
                local.get 1
                i32.const 362388
                i64.load align=4
                i64.store offset=8 align=4
                local.get 1
                i32.const 362396
                v128.load align=4
                v128.store offset=16 align=4
                local.get 0
                i64.const 69784829952
                i64.store offset=32
                local.get 0
                v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                v128.store offset=16
                local.get 0
                v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                v128.store
                local.get 0
                f32.const 0x0p+0 (;=0;)
                f32.const 0x0p+0 (;=0;)
                call $fn_292
                local.get 1
                local.get 0
                i64.load offset=32
                i64.store offset=68 align=4
                local.get 1
                local.get 0
                v128.load offset=16
                v128.store offset=52 align=4
                local.get 1
                local.get 0
                v128.load
                v128.store offset=36 align=4
                local.get 1
                i32.const 0
                i32.store offset=76
                local.get 0
                local.get 1
                i32.load
                local.tee 5
                if (result i32)  ;; label = @7
                  local.get 5
                  i32.load offset=16
                  local.get 5
                  i32.load offset=8
                  i32.sub
                  local.set 6
                  local.get 5
                  i32.load offset=20
                  local.get 5
                  i32.load offset=12
                  i32.sub
                else
                  i32.const 0
                end
                i32.store offset=12
                local.get 0
                local.get 6
                i32.store offset=8
                local.get 0
                i64.const 0
                i64.store align=4
                local.get 1
                i32.const 80
                i32.add
                local.get 0
                local.get 1
                i32.const 36
                i32.add
                call $fn_415
                br 1 (;@5;)
              end
              local.get 0
              local.get 5
              v128.load offset=80 align=4
              v128.store
              local.get 0
              local.get 0
              v128.load
              v128.const i32x4 0x7ffffffe 0x7ffffffe 0x7ffffffe 0x7ffffffe
              i32x4.min_s
              local.get 0
              v128.load64_zero offset=8
              v128.const i32x4 0x80000002 0x80000002 0x80000002 0x80000002
              i32x4.max_s
              i8x16.shuffle 0 1 2 3 4 5 6 7 16 17 18 19 20 21 22 23
              v128.const i32x4 0x00000001 0x00000001 0xffffffff 0xffffffff
              i32x4.add
              v128.store
              local.get 0
              local.get 5
              i64.load offset=80 align=4
              i64.store offset=40
              local.get 1
              local.get 5
              local.get 0
              i32.const 40
              i32.add
              local.get 0
              i32.const 0
              call $fn_1741
              local.get 1
              i32.const 1
              i32.store offset=4
            end
            local.get 0
            i32.const 48
            i32.add
            global.set 0
            local.get 10
            i32.load offset=416
            local.set 1
            local.get 10
            i32.const 0
            i32.store offset=416
            local.get 10
            i32.load offset=848
            local.set 0
            local.get 10
            local.get 1
            i32.store offset=848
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
            local.get 10
            local.get 10
            i32.load offset=420
            i32.store offset=852
            local.get 10
            local.get 10
            v128.load offset=424 align=4
            v128.store offset=856 align=4
            local.get 10
            local.get 10
            i64.load offset=440 align=4
            i64.store offset=872 align=4
            local.get 10
            local.get 10
            i32.load offset=488
            i32.store offset=920
            local.get 10
            local.get 10
            i64.load offset=480 align=4
            i64.store offset=912 align=4
            local.get 10
            local.get 10
            v128.load offset=464 align=4
            v128.store offset=896 align=4
            local.get 10
            local.get 10
            v128.load offset=448 align=4
            v128.store offset=880 align=4
            local.get 10
            i32.load offset=492
            local.set 1
            local.get 10
            i32.const 0
            i32.store offset=492
            local.get 10
            i32.load offset=924
            local.set 0
            local.get 10
            local.get 1
            i32.store offset=924
            block  ;; label = @5
              local.get 0
              i32.eqz
              if  ;; label = @6
                local.get 10
                local.get 10
                v128.load offset=496 align=4
                v128.store offset=928 align=4
                br 1 (;@5;)
              end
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
              local.get 10
              i32.load offset=492
              local.set 0
              local.get 10
              local.get 10
              v128.load offset=496 align=4
              v128.store offset=928 align=4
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
            local.get 10
            i32.load offset=416
            local.tee 0
            i32.eqz
            br_if 1 (;@3;)
            local.get 0
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.ne
            br_if 1 (;@3;)
            local.get 0
            local.get 0
            i32.load
            i32.load offset=8
            call_indirect (type 0)
            br 1 (;@3;)
          end
          local.get 10
          i32.load offset=848
          if  ;; label = @4
            local.get 10
            local.get 10
            v128.load offset=928 align=4
            v128.store offset=160 align=8
            local.get 10
            i32.const 416
            i32.add
            local.get 10
            i32.const 848
            i32.add
            local.get 10
            i32.const 944
            i32.add
            local.get 10
            i32.const 160
            i32.add
            local.get 8
            call $fn_2030
            local.get 10
            i32.load offset=416
            local.set 1
            local.get 10
            i32.const 0
            i32.store offset=416
            local.get 10
            i32.load offset=848
            local.set 0
            local.get 10
            local.get 1
            i32.store offset=848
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
            local.get 10
            local.get 10
            i32.load offset=420
            i32.store offset=852
            local.get 10
            local.get 10
            v128.load offset=424 align=4
            v128.store offset=856 align=4
            local.get 10
            local.get 10
            i64.load offset=440 align=4
            i64.store offset=872 align=4
            local.get 10
            local.get 10
            i32.load offset=488
            i32.store offset=920
            local.get 10
            local.get 10
            i64.load offset=480 align=4
            i64.store offset=912 align=4
            local.get 10
            local.get 10
            v128.load offset=464 align=4
            v128.store offset=896 align=4
            local.get 10
            local.get 10
            v128.load offset=448 align=4
            v128.store offset=880 align=4
            local.get 10
            i32.load offset=492
            local.set 1
            local.get 10
            i32.const 0
            i32.store offset=492
            local.get 10
            i32.load offset=924
            local.set 0
            local.get 10
            local.get 1
            i32.store offset=924
            block  ;; label = @5
              local.get 0
              i32.eqz
              if  ;; label = @6
                local.get 10
                local.get 10
                v128.load offset=496 align=4
                v128.store offset=928 align=4
                br 1 (;@5;)
              end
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
              local.get 10
              i32.load offset=492
              local.set 0
              local.get 10
              local.get 10
              v128.load offset=496 align=4
              v128.store offset=928 align=4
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
            local.get 10
            i32.load offset=416
            local.tee 0
            i32.eqz
            br_if 1 (;@3;)
            local.get 0
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.ne
            br_if 1 (;@3;)
            local.get 0
            local.get 0
            i32.load
            i32.load offset=8
            call_indirect (type 0)
            br 1 (;@3;)
          end
          local.get 10
          i32.load offset=1352
          local.get 10
          i32.load offset=1344
          i32.le_s
          br_if 0 (;@3;)
          local.get 10
          i32.load offset=1356
          local.get 10
          i32.load offset=1348
          i32.le_s
          br_if 0 (;@3;)
          local.get 10
          local.get 10
          v128.load offset=136 align=8
          v128.store offset=160 align=8
          local.get 10
          i32.const 836
          i32.add
          local.tee 0
          local.get 1
          local.get 10
          i32.const 160
          i32.add
          i32.const 0
          local.get 1
          i32.load
          i32.load offset=212
          call_indirect (type 6)
          local.get 10
          local.get 10
          i64.load offset=136
          i64.store offset=736
          local.get 10
          i32.const 848
          i32.add
          local.get 10
          i32.const 416
          i32.add
          local.get 0
          local.get 10
          i32.const 736
          i32.add
          call $fn_5142
          local.tee 0
          call $fn_1732
          local.get 0
          call $fn_1025
          block  ;; label = @4
            local.get 10
            i32.load offset=836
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
          local.get 10
          i32.load offset=944
          local.tee 0
          if  ;; label = @4
            local.get 0
            i32.const 1
            i32.atomic.rmw.add offset=4
            drop
          end
          local.get 10
          local.get 0
          i32.store offset=416
          local.get 10
          i32.const 420
          i32.add
          local.get 12
          i32.const 192
          memory.copy
          local.get 10
          i32.load offset=1156
          local.tee 0
          if  ;; label = @4
            local.get 0
            i32.const 1
            i32.atomic.rmw.add offset=4
            drop
          end
          local.get 10
          local.get 0
          i32.store offset=628
          local.get 10
          i32.const 632
          i32.add
          local.get 13
          i32.const 72
          memory.copy
          local.get 10
          i32.load offset=1232
          local.tee 0
          if  ;; label = @4
            local.get 0
            i32.const 1
            i32.atomic.rmw.add offset=4
            drop
          end
          local.get 10
          local.get 0
          i32.store offset=704
          local.get 10
          local.get 14
          v128.load align=4
          v128.store offset=708 align=4
          local.get 10
          i32.load offset=1252
          local.tee 0
          if  ;; label = @4
            local.get 0
            i32.const 1
            i32.atomic.rmw.add
            drop
          end
          local.get 10
          local.get 0
          i32.store offset=724
          local.get 10
          local.get 10
          i32.load offset=1256
          i32.store offset=728
          local.get 10
          local.get 10
          v128.load offset=376 align=8
          v128.store offset=612 align=4
          local.get 10
          local.get 10
          v128.load offset=928 align=4
          v128.store offset=400 align=8
          local.get 10
          i32.const 736
          i32.add
          local.tee 0
          local.get 10
          i32.const 848
          i32.add
          local.tee 5
          local.get 10
          i32.const 416
          i32.add
          local.tee 6
          local.get 10
          i32.const 400
          i32.add
          local.get 8
          call $fn_2030
          local.get 10
          i64.const 1
          i64.store offset=104 align=4
          local.get 10
          i64.const 0
          i64.store offset=96 align=4
          local.get 10
          i32.const 0
          i32.store8 offset=92
          local.get 10
          i32.const 0
          i32.store offset=88
          local.get 10
          i32.const 160
          i32.add
          local.tee 1
          local.get 0
          local.get 10
          i32.const 944
          i32.add
          local.get 10
          i32.const 1552
          i32.add
          local.get 10
          i32.const 88
          i32.add
          call $fn_1740
          local.get 5
          local.get 1
          call $fn_1732
          local.get 1
          call $fn_1025
          local.get 0
          call $fn_1025
          local.get 6
          call $fn_2476
        end
        local.get 10
        i32.const 128
        i32.store offset=196
        local.get 10
        local.get 10
        f32.load offset=1420
        f32.store offset=192
        local.get 10
        local.get 10
        f32.load offset=1388
        f32.store offset=188
        local.get 10
        local.get 10
        f32.load offset=1372
        f32.store offset=184
        local.get 10
        local.get 10
        f32.load offset=1412
        f32.store offset=180
        local.get 10
        local.get 10
        f32.load offset=1380
        f32.store offset=176
        local.get 10
        local.get 10
        f32.load offset=1364
        f32.store offset=172
        local.get 10
        local.get 10
        f32.load offset=1408
        f32.store offset=168
        local.get 10
        local.get 10
        f32.load offset=1376
        f32.store offset=164
        local.get 10
        local.get 10
        f32.load offset=1360
        f32.store offset=160
        local.get 10
        i32.const 416
        i32.add
        local.tee 0
        local.get 10
        i32.const 160
        i32.add
        call $fn_303
        block  ;; label = @3
          local.get 10
          i32.load8_u offset=456
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 10
            i32.const 56
            i32.add
            local.get 10
            i32.const 1328
            i32.add
            local.get 0
            call $fn_415
            br 1 (;@3;)
          end
          local.get 10
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=56 align=8
        end
        local.get 10
        i32.load offset=944
        local.tee 5
        if  ;; label = @3
          local.get 5
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
        end
        local.get 10
        i32.const 160
        i32.add
        local.get 12
        i32.const 192
        memory.copy
        local.get 10
        i32.load offset=1156
        local.tee 0
        if  ;; label = @3
          local.get 0
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
        end
        local.get 10
        local.get 10
        i32.const 1180
        i32.add
        i64.load align=4
        i64.store offset=152
        local.get 10
        local.get 10
        i32.const 1196
        i32.add
        v128.load align=4
        v128.store offset=96 align=8
        local.get 10
        local.get 10
        i32.const 1212
        i32.add
        v128.load align=4
        v128.store offset=112 align=8
        local.get 10
        local.get 10
        i32.const 1228
        i32.add
        i32.load
        i32.store offset=128
        local.get 10
        local.get 10
        v128.load offset=1164 align=4
        v128.store offset=136 align=8
        local.get 10
        local.get 10
        i64.load offset=1188 align=4
        i64.store offset=88
        local.get 10
        i32.load offset=1232
        local.tee 1
        if  ;; label = @3
          local.get 1
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
        end
        local.get 10
        local.get 14
        v128.load align=4
        v128.store offset=72 align=8
        local.get 10
        i32.load offset=1252
        local.tee 6
        if  ;; label = @3
          local.get 6
          i32.const 1
          i32.atomic.rmw.add
          drop
        end
        local.get 10
        local.get 10
        v128.load offset=56 align=8
        v128.store offset=352 align=8
        local.get 10
        i32.load offset=1256
        local.set 16
        local.get 5
        if  ;; label = @3
          local.get 5
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
        end
        local.get 10
        i32.const 416
        i32.add
        local.get 10
        i32.const 160
        i32.add
        i32.const 208
        memory.copy
        local.get 0
        if  ;; label = @3
          local.get 0
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
        end
        local.get 10
        local.get 10
        i64.load offset=152
        i64.store offset=392
        local.get 10
        local.get 10
        v128.load offset=96 align=8
        v128.store offset=744 align=8
        local.get 10
        local.get 10
        v128.load offset=112 align=8
        v128.store offset=760 align=8
        local.get 10
        local.get 10
        i32.load offset=128
        i32.store offset=776
        local.get 10
        local.get 10
        v128.load offset=136 align=8
        v128.store offset=376 align=8
        local.get 10
        local.get 10
        i64.load offset=88
        i64.store offset=736
        local.get 1
        if  ;; label = @3
          local.get 1
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
        end
        local.get 10
        local.get 10
        v128.load offset=72 align=8
        v128.store offset=400 align=8
        local.get 6
        if  ;; label = @3
          local.get 6
          i32.const 1
          i32.atomic.rmw.add
          drop
        end
        local.get 10
        i32.load offset=848
        local.tee 13
        if  ;; label = @3
          local.get 13
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
        end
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
        local.get 10
        local.get 10
        v128.load offset=864 align=4
        v128.store offset=384 align=8
        local.get 10
        local.get 10
        i64.load offset=856 align=4
        i64.store offset=376
        local.get 10
        local.get 10
        v128.load offset=904 align=4
        v128.store offset=760 align=8
        local.get 10
        local.get 10
        v128.load offset=888 align=4
        v128.store offset=744 align=8
        local.get 10
        local.get 10
        i32.load offset=920
        i32.store offset=776
        local.get 10
        local.get 10
        i64.load offset=880 align=4
        i64.store offset=736
        local.get 10
        i32.load offset=852
        local.set 17
        local.get 10
        i32.load offset=924
        local.tee 15
        if  ;; label = @3
          local.get 15
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
        end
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
          i32.load offset=8
          call_indirect (type 0)
        end
        local.get 10
        local.get 10
        v128.load offset=928 align=4
        v128.store offset=400 align=8
        local.get 10
        i32.load offset=944
        local.set 8
        local.get 10
        local.get 5
        i32.store offset=944
        block  ;; label = @3
          local.get 8
          i32.eqz
          br_if 0 (;@3;)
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
        local.get 12
        local.get 10
        i32.const 416
        i32.add
        i32.const 208
        memory.copy
        local.get 10
        i32.const 1188
        i32.add
        local.set 8
        local.get 10
        i32.const 1164
        i32.add
        local.set 12
        local.get 10
        i32.load offset=1156
        local.set 11
        local.get 10
        local.get 13
        i32.store offset=1156
        block  ;; label = @3
          local.get 11
          i32.eqz
          br_if 0 (;@3;)
          local.get 11
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 11
          local.get 11
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        local.get 10
        local.get 17
        i32.store offset=1160
        local.get 12
        local.get 10
        v128.load offset=376 align=8
        v128.store align=4
        local.get 12
        local.get 10
        i64.load offset=392
        i64.store offset=16 align=4
        local.get 8
        local.get 10
        i32.load offset=776
        i32.store offset=40
        local.get 8
        local.get 10
        i64.load offset=768
        i64.store offset=32 align=4
        local.get 8
        local.get 10
        v128.load offset=752 align=8
        v128.store offset=16 align=4
        local.get 8
        local.get 10
        v128.load offset=736 align=8
        v128.store align=4
        local.get 10
        i32.load offset=1232
        local.set 8
        local.get 10
        local.get 15
        i32.store offset=1232
        block  ;; label = @3
          local.get 8
          i32.eqz
          br_if 0 (;@3;)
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
        local.get 14
        local.get 10
        v128.load offset=400 align=8
        v128.store align=4
        local.get 10
        i32.load offset=1252
        local.set 8
        local.get 10
        local.get 6
        i32.store offset=1252
        block  ;; label = @3
          local.get 8
          i32.eqz
          br_if 0 (;@3;)
          local.get 8
          i32.const -1
          i32.atomic.rmw.add
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 8
          call $free
        end
        local.get 10
        local.get 16
        i32.store offset=1256
        block  ;; label = @3
          local.get 6
          i32.eqz
          br_if 0 (;@3;)
          local.get 6
          i32.const -1
          i32.atomic.rmw.add
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 6
          call $free
        end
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
          i32.load offset=8
          call_indirect (type 0)
        end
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
        block  ;; label = @3
          local.get 5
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
        local.get 10
        i32.const 852
        i32.add
        local.set 5
        local.get 10
        i32.const 0
        i32.store offset=136
        local.get 3
        i32.load
        local.get 10
        i32.const 136
        i32.add
        local.get 3
        i32.load offset=4
        local.tee 0
        select
        local.tee 1
        i32.const 1
        local.get 0
        local.get 0
        i32.const 1
        i32.le_u
        select
        i32.const 2
        i32.shl
        i32.add
        local.set 6
        local.get 10
        i32.const 420
        i32.add
        local.set 8
        loop  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.load
            local.tee 0
            if  ;; label = @5
              local.get 10
              i32.const 416
              i32.add
              local.get 0
              local.get 10
              i32.const 944
              i32.add
              call $fn_3321
              br 1 (;@4;)
            end
            local.get 10
            i32.load offset=848
            local.tee 0
            if  ;; label = @5
              local.get 0
              i32.const 1
              i32.atomic.rmw.add offset=4
              drop
            end
            local.get 10
            local.get 0
            i32.store offset=416
            local.get 8
            local.get 5
            i32.const 72
            memory.copy
            local.get 10
            i32.load offset=924
            local.tee 0
            if  ;; label = @5
              local.get 0
              i32.const 1
              i32.atomic.rmw.add offset=4
              drop
            end
            local.get 10
            local.get 0
            i32.store offset=492
            local.get 10
            local.get 10
            v128.load offset=928 align=4
            v128.store offset=496 align=4
          end
          block  ;; label = @4
            local.get 9
            if  ;; label = @5
              global.get 0
              i32.const 112
              i32.sub
              local.tee 0
              global.set 0
              local.get 0
              local.get 10
              i32.const 944
              i32.add
              local.tee 3
              v128.load offset=196 align=4
              v128.store align=8
              local.get 0
              i32.const 16
              i32.add
              local.get 10
              i32.const 416
              i32.add
              local.get 3
              local.get 0
              i32.const 0
              call $fn_1506
              local.get 0
              i64.load offset=96 align=4
              local.set 18
              local.get 0
              i32.load offset=16
              local.tee 3
              if  ;; label = @6
                local.get 3
                i32.const 1
                i32.atomic.rmw.add offset=4
                drop
              end
              local.get 10
              local.get 18
              i64.store offset=380 align=4
              local.get 10
              local.get 3
              i32.store offset=376
              block  ;; label = @6
                local.get 0
                i32.load offset=92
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
              block  ;; label = @6
                local.get 0
                i32.load offset=16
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
              local.get 0
              i32.const 112
              i32.add
              global.set 0
              local.get 10
              i32.load offset=376
              i32.eqz
              br_if 1 (;@4;)
              local.get 10
              local.get 10
              i32.const 1408
              i32.add
              v128.load align=8
              v128.store offset=208 align=8
              local.get 10
              local.get 10
              i32.const 1392
              i32.add
              v128.load align=8
              v128.store offset=192 align=8
              local.get 10
              local.get 10
              i32.const 1376
              i32.add
              v128.load align=8
              v128.store offset=176 align=8
              local.get 10
              local.get 10
              v128.load offset=1360 align=8
              v128.store offset=160 align=8
              local.get 10
              i32.const 160
              i32.add
              local.get 10
              i32.load offset=380
              f32.convert_i32_s
              local.get 10
              i32.load offset=384
              f32.convert_i32_s
              call $fn_3618
              local.get 10
              i32.load offset=376
              local.set 0
              local.get 10
              i32.const 128
              i32.store offset=772
              local.get 10
              local.get 10
              f32.load offset=220
              f32.store offset=768
              local.get 10
              local.get 10
              f32.load offset=188
              f32.store offset=764
              local.get 10
              local.get 10
              f32.load offset=172
              f32.store offset=760
              local.get 10
              local.get 10
              f32.load offset=212
              f32.store offset=756
              local.get 10
              local.get 10
              f32.load offset=180
              f32.store offset=752
              local.get 10
              local.get 10
              f32.load offset=164
              f32.store offset=748
              local.get 10
              local.get 10
              f32.load offset=208
              f32.store offset=744
              local.get 10
              local.get 10
              f32.load offset=176
              f32.store offset=740
              local.get 10
              local.get 10
              f32.load offset=160
              f32.store offset=736
              local.get 10
              local.get 10
              i64.load offset=440 align=4
              i64.store offset=104
              local.get 10
              local.get 10
              v128.load offset=424 align=4
              v128.store offset=88 align=8
              local.get 2
              local.get 0
              local.get 10
              i32.const 736
              i32.add
              local.get 10
              i32.const 88
              i32.add
              local.get 4
              local.get 2
              i32.load
              i32.load offset=228
              call_indirect (type 9)
              local.get 10
              i32.load offset=376
              local.tee 0
              i32.eqz
              br_if 1 (;@4;)
              local.get 0
              i32.const -1
              i32.atomic.rmw.add offset=4
              i32.const 1
              i32.ne
              br_if 1 (;@4;)
              local.get 0
              local.get 0
              i32.load
              i32.load offset=8
              call_indirect (type 0)
              br 1 (;@4;)
            end
            local.get 10
            i32.const 160
            i32.add
            local.get 10
            i32.const 944
            i32.add
            local.get 10
            i32.const 416
            i32.add
            local.get 4
            call $fn_5141
            local.get 10
            i32.load offset=160
            local.set 3
            local.get 10
            i32.const 0
            i32.store offset=160
            local.get 10
            i32.load offset=416
            local.set 0
            local.get 10
            local.get 3
            i32.store offset=416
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
            local.get 10
            local.get 10
            i32.load offset=164
            i32.store offset=420
            local.get 10
            local.get 10
            i64.load offset=184 align=4
            i64.store offset=440 align=4
            local.get 10
            local.get 10
            v128.load offset=168 align=4
            v128.store offset=424 align=4
            local.get 10
            local.get 10
            i32.load offset=232
            i32.store offset=488
            local.get 10
            local.get 10
            i64.load offset=224 align=4
            i64.store offset=480 align=4
            local.get 10
            local.get 10
            v128.load offset=208 align=4
            v128.store offset=464 align=4
            local.get 10
            local.get 10
            v128.load offset=192 align=4
            v128.store offset=448 align=4
            local.get 10
            i32.load offset=236
            local.set 3
            local.get 10
            i32.const 0
            i32.store offset=236
            local.get 10
            i32.load offset=492
            local.set 0
            local.get 10
            local.get 3
            i32.store offset=492
            block  ;; label = @5
              local.get 0
              i32.eqz
              if  ;; label = @6
                local.get 10
                local.get 10
                v128.load offset=240 align=4
                v128.store offset=496 align=4
                br 1 (;@5;)
              end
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
              local.get 10
              i32.load offset=236
              local.set 0
              local.get 10
              local.get 10
              v128.load offset=240 align=4
              v128.store offset=496 align=4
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
            block  ;; label = @5
              local.get 10
              i32.load offset=160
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
            i32.const 416
            i32.add
            local.get 10
            i32.const 944
            i32.add
            local.get 2
            local.get 4
            i32.load offset=20
            call $fn_5194
          end
          block  ;; label = @4
            local.get 10
            i32.load offset=492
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
          block  ;; label = @4
            local.get 10
            i32.load offset=416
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
          local.get 6
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 10
        i32.load offset=136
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
        local.get 10
        i32.load offset=924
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
        local.get 10
        i32.load offset=848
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
        local.get 10
        i32.load offset=1252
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
      block  ;; label = @2
        local.get 10
        i32.load offset=1232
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
        local.get 10
        i32.load offset=1156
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
        local.get 10
        i32.load offset=944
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
      local.get 10
      i32.load offset=1296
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
      local.get 10
      i32.load offset=1660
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
    local.get 10
    i32.const 1664
    i32.add
    global.set 0)
  ;; Function 3310
  (func $fn_3310 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i64 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    i32.const 942264
    i32.store
    local.get 0
    i32.const 2564
    i32.add
    i32.const 80
    local.get 0
    i32.const 4
    i32.add
    i32.const 2560
    i32.const 1
    call $fn_1799
    drop
    local.get 0
    i32.const 0
    i32.store offset=2600
    local.get 0
    i32.const 2604
    i32.add
    local.tee 3
    i64.const 1056964608
    i64.store offset=8 align=4
    local.get 3
    i64.const 0
    i64.store align=4
    local.get 0
    i32.const 0
    i32.store offset=2624
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=2632 align=4
    local.get 0
    i32.const -1
    i32.store offset=2648
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=2652 align=4
    local.get 0
    local.get 0
    i32.const 2668
    i32.add
    i32.store offset=2676
    local.get 0
    i32.const 0
    i32.store offset=2688
    local.get 0
    i64.const 17179869184
    i64.store offset=2680 align=4
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i64.load32_s offset=8
          local.get 1
          i64.load32_s
          i64.sub
          local.tee 4
          i64.const 0
          i64.le_s
          br_if 0 (;@3;)
          local.get 1
          i64.load32_s offset=12
          local.get 1
          i64.load32_s offset=4
          i64.sub
          local.tee 5
          i64.const 0
          i64.le_s
          br_if 0 (;@3;)
          local.get 4
          local.get 5
          i64.or
          i64.const 2147483648
          i64.lt_u
          br_if 1 (;@2;)
        end
        local.get 2
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=16 align=8
        br 1 (;@1;)
      end
      local.get 2
      local.get 1
      v128.load align=4
      v128.store offset=16 align=8
    end
    local.get 2
    i32.const 388
    call $allocate_or_abort_207
    local.get 2
    i32.const 16
    i32.add
    local.get 3
    call $fn_5226
    i32.store offset=12
    local.get 0
    local.get 2
    i32.const 12
    i32.add
    call $fn_2023
    block  ;; label = @1
      local.get 2
      i32.load offset=12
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
    i32.const 32
    i32.add
    global.set 0
    local.get 0)
  ;; Function 3311
  ;; Direct callers in the API: pencil_image_filter_make_drop_shadow, pencil_image_filter_make_drop_shadow_only
  (func $fn_3311 (type 202) (param i32 f32 f32 f32 f32 i32 i32 i32 i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 96
    i32.sub
    local.tee 10
    global.set 0
    local.get 8
    i32.load
    local.tee 11
    if  ;; label = @1
      local.get 11
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 0
    i32.const 0
    i32.store
    local.get 10
    i32.const 0
    i32.store8 offset=48
    local.get 10
    i32.const 0
    i32.store8 offset=32
    local.get 10
    local.get 11
    i32.store offset=8
    local.get 10
    i32.const 92
    i32.add
    local.get 3
    local.get 4
    i32.const 3
    local.get 10
    i32.const 8
    i32.add
    local.get 10
    i32.const 32
    i32.add
    call $fn_2041
    block  ;; label = @1
      local.get 10
      i32.load offset=8
      local.tee 11
      i32.eqz
      br_if 0 (;@1;)
      local.get 11
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 11
      local.get 11
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 10
    i32.load offset=92
    local.set 12
    local.get 10
    i32.const 0
    i32.store offset=92
    local.get 0
    i32.load
    local.set 11
    local.get 0
    local.get 12
    i32.store
    block  ;; label = @1
      local.get 11
      i32.eqz
      br_if 0 (;@1;)
      local.get 11
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 11
        local.get 11
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      local.get 10
      i32.load offset=92
      local.tee 11
      i32.eqz
      br_if 0 (;@1;)
      local.get 11
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 11
      local.get 11
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 6
    i32.load
    local.set 11
    local.get 6
    i32.const 0
    i32.store
    local.get 10
    local.get 11
    i32.store offset=84
    local.get 10
    i32.const 88
    i32.add
    local.tee 6
    local.get 5
    local.get 10
    i32.const 84
    i32.add
    i32.const 5
    call $fn_1738
    local.get 10
    local.get 0
    i32.load
    i32.store offset=80
    local.get 10
    i32.const 0
    i32.store8 offset=48
    local.get 10
    i32.const 0
    i32.store8 offset=32
    local.get 10
    i32.const 8
    i32.add
    local.get 6
    local.get 10
    i32.const 80
    i32.add
    local.get 10
    i32.const 32
    i32.add
    call $fn_2482
    local.get 10
    i32.load offset=8
    local.set 5
    local.get 10
    i32.const 0
    i32.store offset=8
    local.get 0
    local.get 5
    i32.store
    block  ;; label = @1
      local.get 10
      i32.load offset=80
      local.tee 5
      i32.eqz
      br_if 0 (;@1;)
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
    block  ;; label = @1
      local.get 10
      i32.load offset=88
      local.tee 5
      i32.eqz
      br_if 0 (;@1;)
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
    block  ;; label = @1
      local.get 10
      i32.load offset=84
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
    local.get 10
    i64.const 69784829952
    i64.store offset=64
    local.get 10
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store offset=48
    local.get 10
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store offset=32
    local.get 10
    i32.const 32
    i32.add
    local.tee 5
    local.get 1
    local.get 2
    call $fn_292
    local.get 10
    i64.const 1
    i64.store offset=24 align=4
    local.get 10
    i64.const 0
    i64.store offset=16 align=4
    local.get 10
    i32.const 0
    i32.store8 offset=12
    local.get 10
    i32.const 0
    i32.store offset=8
    local.get 10
    local.get 0
    i32.load
    i32.store offset=4
    local.get 10
    i32.const 92
    i32.add
    local.get 5
    local.get 10
    i32.const 8
    i32.add
    local.get 10
    i32.const 4
    i32.add
    call $fn_3313
    local.get 10
    i32.load offset=92
    local.set 5
    local.get 10
    i32.const 0
    i32.store offset=92
    local.get 0
    local.get 5
    i32.store
    block  ;; label = @1
      local.get 10
      i32.load offset=4
      local.tee 5
      i32.eqz
      br_if 0 (;@1;)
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
    block  ;; label = @1
      local.get 7
      br_if 0 (;@1;)
      local.get 0
      i32.load
      local.set 5
      local.get 0
      i32.const 0
      i32.store
      local.get 8
      i32.load
      local.set 6
      local.get 8
      i32.const 0
      i32.store
      local.get 10
      i32.const 0
      i32.store8 offset=48
      local.get 10
      i32.const 0
      i32.store8 offset=32
      local.get 10
      local.get 6
      i32.store offset=12
      local.get 10
      local.get 5
      i32.store offset=8
      local.get 10
      i32.const 92
      i32.add
      local.get 10
      i32.const 8
      i32.add
      i32.const 2
      local.get 10
      i32.const 32
      i32.add
      call $fn_5161
      block  ;; label = @2
        local.get 10
        i32.load offset=12
        local.tee 5
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 5
        local.get 5
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      block  ;; label = @2
        local.get 10
        i32.load offset=8
        local.tee 5
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 5
        local.get 5
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      local.get 10
      i32.load offset=92
      local.set 6
      local.get 10
      i32.const 0
      i32.store offset=92
      local.get 0
      i32.load
      local.set 5
      local.get 0
      local.get 6
      i32.store
      local.get 5
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 5
        local.get 5
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      local.get 10
      i32.load offset=92
      local.tee 5
      i32.eqz
      br_if 0 (;@1;)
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
    block  ;; label = @1
      local.get 9
      i32.load8_u offset=16
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load
      local.set 5
      local.get 0
      i32.const 0
      i32.store
      local.get 10
      local.get 5
      i32.store offset=32
      local.get 10
      i32.const 8
      i32.add
      local.get 9
      i32.const 3
      local.get 10
      i32.const 32
      i32.add
      call $fn_784
      block  ;; label = @2
        local.get 10
        i32.load offset=32
        local.tee 5
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 5
        local.get 5
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      local.get 10
      i32.load offset=8
      local.set 6
      local.get 10
      i32.const 0
      i32.store offset=8
      local.get 0
      i32.load
      local.set 5
      local.get 0
      local.get 6
      i32.store
      local.get 5
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 5
        local.get 5
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      local.get 10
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
    local.get 10
    i32.const 96
    i32.add
    global.set 0)
  ;; Function 3312
  (func $fn_3312 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 1
      i32.load
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 1
      i32.atomic.rmw.sub
      i32.const 0
      i32.le_s
      if  ;; label = @2
        local.get 0
        call $fn_253
      end
      local.get 0
      i32.const 20
      i32.add
      local.set 5
      local.get 0
      i32.load offset=24
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        loop  ;; label = @3
          local.get 0
          i32.load offset=24
          local.set 3
          local.get 2
          i32.const 2
          i32.shl
          local.tee 6
          local.get 0
          i32.load offset=20
          i32.add
          i32.load
          i32.atomic.load8_u offset=8
          i32.const 1
          i32.and
          if  ;; label = @4
            local.get 3
            i32.const 1
            i32.sub
            local.set 3
            block  ;; label = @5
              local.get 5
              i32.load
              local.get 6
              i32.add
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
            local.get 2
            local.get 3
            i32.ne
            if  ;; label = @5
              local.get 5
              i32.load
              local.tee 4
              local.get 6
              i32.add
              local.get 4
              local.get 3
              i32.const 2
              i32.shl
              i32.add
              i32.load align=1
              i32.store align=1
            end
            local.get 0
            local.get 3
            i32.store offset=24
            local.get 2
            i32.const 1
            i32.sub
            local.set 2
          end
          local.get 2
          i32.const 1
          i32.add
          local.tee 2
          local.get 3
          i32.lt_s
          br_if 0 (;@3;)
        end
      end
      local.get 5
      local.get 1
      call $fn_311
      drop
      local.get 0
      i32.const 1
      i32.atomic.rmw.add
      i32.const 0
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.const 1
      call $fn_255
    end)
  ;; Function 3313
  ;; Direct callers in the API: pencil_image_filter_make_matrix
  (func $fn_3313 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 4
    global.set 0
    local.get 4
    i32.const 20
    i32.add
    local.get 1
    call $fn_303
    block  ;; label = @1
      local.get 4
      i32.load8_u offset=60
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      i32.const 104
      call $allocate_or_abort_207
      local.get 3
      i32.load
      local.set 6
      local.get 3
      i32.const 0
      i32.store
      local.get 4
      local.get 6
      i32.store offset=16
      local.get 4
      i32.const 0
      i32.store16 offset=14
      local.get 4
      i32.const 0
      i32.store16 offset=20 align=1
      local.get 4
      i32.const 16
      i32.add
      i32.const 1
      local.get 4
      i32.const 14
      i32.add
      call $fn_582
      local.tee 3
      i32.const 941840
      i32.store
      local.get 3
      local.get 1
      i64.load align=4
      i64.store offset=40 align=4
      local.get 3
      local.get 1
      v128.load offset=8 align=4
      v128.store offset=48 align=4
      local.get 3
      i32.const -64
      i32.sub
      local.get 1
      v128.load offset=24 align=4
      v128.store align=4
      local.get 3
      local.get 2
      v128.load offset=8 align=4
      v128.store offset=88 align=4
      local.get 3
      local.get 2
      i64.load align=4
      i64.store offset=80 align=4
      local.get 3
      i32.load8_u offset=76
      i32.const 128
      i32.and
      if  ;; label = @2
        local.get 3
        local.get 3
        i32.const 40
        i32.add
        call $fn_252
        i32.store offset=76
      end
      local.get 0
      local.get 3
      i32.store
      local.get 4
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
    local.get 4
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 3314
  (func $fn_3314 (type 2) (param i32 i32)
    local.get 1
    local.get 0
    v128.load offset=12 align=4
    v128.store align=4
    local.get 1
    local.get 0
    i32.load offset=36
    i32.store offset=24
    local.get 1
    local.get 0
    i64.load offset=28 align=4
    i64.store offset=16 align=4
    local.get 1
    i32.const 0
    i32.const 0
    call $fn_603
    drop)
  ;; Function 3315
  ;; Initial table slot: 3336, 3488, 3548
  (func $fn_3315 (type 9) (param i32 i32 i32 i32 i32)
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=4)
  ;; Function 3316
  ;; Initial table slot: 3332, 3345, 3505
  (func $fn_3316 (type 4) (param i32 i32 i32)
    local.get 0
    v128.const i32x4 0xce000000 0xce000000 0x4e000000 0x4e000000
    v128.store align=4)
  ;; Function 3317
  (func $fn_3317 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 3
        i32.load
        if  ;; label = @3
          local.get 2
          i32.load
          local.tee 5
          br_if 1 (;@2;)
        end
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      local.get 1
      i32.load
      local.tee 6
      i32.eqz
      if  ;; label = @2
        local.get 2
        i32.const 0
        i32.store
        local.get 3
        i32.load
        local.set 2
        local.get 3
        i32.const 0
        i32.store
        local.get 2
        if  ;; label = @3
          i32.const 20
          call $allocate_or_abort_207
          local.tee 1
          i32.const 1
          i32.store offset=4
          local.get 1
          i32.const 939912
          i32.store
          local.get 1
          i32.const 3
          i32.store offset=16
          local.get 1
          local.get 2
          i32.store offset=12
          local.get 1
          local.get 5
          i32.store offset=8
          local.get 1
          i32.const 939984
          i32.store
          local.get 0
          local.get 1
          i32.store
          br 2 (;@1;)
        end
        local.get 0
        i32.const 0
        i32.store
        local.get 5
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.ne
        br_if 1 (;@1;)
        local.get 5
        local.get 5
        i32.load
        i32.load offset=8
        call_indirect (type 0)
        br 1 (;@1;)
      end
      local.get 4
      i32.const 20
      i32.add
      local.get 6
      local.get 6
      i32.load
      i32.load offset=28
      call_indirect (type 2)
      local.get 4
      i32.load8_u offset=24
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 2
        i32.load
        local.set 1
        local.get 4
        i32.load offset=20
        local.set 5
        local.get 2
        i32.const 0
        i32.store
        local.get 3
        i32.load
        local.set 2
        local.get 3
        i32.const 0
        i32.store
        block  ;; label = @3
          block  ;; label = @4
            local.get 2
            i32.eqz
            if  ;; label = @5
              local.get 0
              i32.const 0
              i32.store
              br 1 (;@4;)
            end
            block  ;; label = @5
              local.get 1
              if  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 5
                        br_table 0 (;@10;) 2 (;@8;) 1 (;@9;) 3 (;@7;)
                      end
                      local.get 0
                      i32.const 0
                      call $via_shader_make_blend_1540
                      br 4 (;@5;)
                    end
                    local.get 0
                    local.get 1
                    i32.store
                    i32.const 0
                    local.set 1
                    br 3 (;@5;)
                  end
                  local.get 0
                  local.get 2
                  i32.store
                  br 4 (;@3;)
                end
                i32.const 20
                call $allocate_or_abort_207
                local.tee 3
                i32.const 1
                i32.store offset=4
                local.get 3
                i32.const 939912
                i32.store
                local.get 3
                local.get 5
                i32.store offset=16
                local.get 3
                local.get 2
                i32.store offset=12
                local.get 3
                local.get 1
                i32.store offset=8
                local.get 3
                i32.const 939984
                i32.store
                local.get 0
                local.get 3
                i32.store
                br 5 (;@1;)
              end
              i32.const 0
              local.set 1
              local.get 0
              i32.const 0
              i32.store
            end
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
          local.get 1
          i32.eqz
          br_if 2 (;@1;)
        end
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
      i32.const 513
      call $fn_755
      local.set 5
      local.get 3
      i32.load
      local.set 6
      local.get 3
      i32.const 0
      i32.store
      local.get 4
      local.get 6
      i32.store offset=20
      local.get 2
      i32.load
      local.set 3
      local.get 2
      i32.const 0
      i32.store
      local.get 4
      local.get 3
      i32.store offset=24
      local.get 1
      i32.load
      local.set 2
      local.get 1
      i32.const 0
      i32.store
      local.get 4
      i32.const 3
      i32.store offset=12
      local.get 4
      i32.const 0
      i32.store offset=16
      local.get 4
      local.get 2
      i32.store offset=28
      local.get 4
      local.get 4
      i32.const 20
      i32.add
      i32.store offset=8
      local.get 4
      local.get 4
      i64.load offset=8 align=4
      i64.store
      local.get 0
      local.get 5
      local.get 4
      i32.const 16
      i32.add
      local.get 4
      i32.const 0
      call $fn_2524
      block  ;; label = @2
        local.get 4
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
        i32.load offset=4
        local.tee 1
        if  ;; label = @3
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
      block  ;; label = @2
        local.get 4
        i32.load offset=28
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
        local.get 4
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
      local.get 4
      i32.load offset=20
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
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 3318
  ;; Public source: CheckFastPath(SkPaint const&, bool) | src/core/SkBlendMode.cpp | match: exact
  (func $fn_3318 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 f32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i32.const 8
    i32.add
    local.set 2
    block  ;; label = @1
      local.get 0
      i32.load offset=20
      local.tee 4
      if  ;; label = @2
        local.get 2
        local.get 4
        local.get 4
        i32.load
        i32.load offset=28
        call_indirect (type 2)
        br 1 (;@1;)
      end
      local.get 2
      i32.const 1
      i32.store8 offset=4
      local.get 2
      i32.const 3
      i32.store
    end
    i32.const 1
    local.set 2
    block  ;; label = @1
      block  ;; label = @2
        local.get 3
        i32.load8_u offset=12
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 3
                  i32.load offset=8
                  i32.const 1
                  i32.sub
                  br_table 0 (;@7;) 1 (;@6;) 6 (;@1;) 2 (;@5;) 3 (;@4;) 4 (;@3;) 5 (;@2;)
                end
                local.get 0
                f32.load offset=36
                f32.const 0x1.fep+7 (;=255;)
                f32.mul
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
                i32.const 255
                i32.and
                i32.const 255
                i32.ne
                br_if 4 (;@2;)
                i32.const 0
                local.set 2
                local.get 0
                i32.load offset=12
                br_if 5 (;@1;)
                local.get 0
                i32.load offset=4
                i32.eqz
                local.set 2
                br 5 (;@1;)
              end
              i32.const 2
              local.set 2
              br 4 (;@1;)
            end
            i32.const 2
            i32.const 0
            local.get 1
            select
            local.set 2
            br 3 (;@1;)
          end
          local.get 1
          i32.eqz
          br_if 1 (;@2;)
          local.get 0
          f32.load offset=36
          f32.const 0x1.fep+7 (;=255;)
          f32.mul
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
          i32.const 255
          i32.and
          i32.const 255
          i32.ne
          br_if 1 (;@2;)
          local.get 0
          i32.load offset=12
          br_if 1 (;@2;)
          local.get 0
          i32.load offset=4
          i32.eqz
          br_if 2 (;@1;)
          br 1 (;@2;)
        end
        local.get 0
        f32.load offset=36
        f32.const 0x1.fep+7 (;=255;)
        f32.mul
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
        i32.const 255
        i32.and
        i32.const 255
        i32.ne
        br_if 0 (;@2;)
        i32.const 0
        local.set 2
        local.get 0
        i32.load offset=12
        br_if 1 (;@1;)
        i32.const 0
        i32.const 2
        local.get 0
        i32.load offset=4
        select
        local.set 2
        br 1 (;@1;)
      end
      i32.const 0
      local.set 2
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0
    local.get 2)
  ;; Function 3319
  ;; Public source: SkImageFilter_Base::getCTMCapability() const | src/core/SkImageFilter.cpp | match: exact
  (func $fn_3319 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32)
    local.get 0
    local.get 0
    i32.load
    i32.load offset=36
    call_indirect (type 1)
    local.set 1
    block  ;; label = @1
      local.get 0
      i32.load offset=24
      local.tee 4
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        loop  ;; label = @3
          local.get 2
          local.get 0
          i32.load offset=24
          i32.ge_s
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=8
          local.get 2
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.tee 3
          if  ;; label = @4
            local.get 3
            call $fn_3319
            local.tee 3
            local.get 1
            local.get 1
            local.get 3
            i32.gt_s
            select
            local.set 1
          end
          local.get 2
          i32.const 1
          i32.add
          local.tee 2
          local.get 4
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 1
      return
    end
    unreachable)
  ;; Function 3320
  ;; Public source: SkImageFilter_Base::getInputBounds(skif::Mapping const&, skif::DeviceSpace<SkIRect> const&, std::__2::optional<skif::ParameterSpace<SkRect>>) const | src/core/SkImageFilter.cpp | match: exact
  (func $fn_3320 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 f32 f32 f32 f32 f32 f32 f32 f32 f32)
    global.get 0
    i32.const 192
    i32.sub
    local.tee 5
    global.set 0
    local.get 2
    f32.load
    local.set 8
    local.get 2
    f32.load offset=16
    local.set 9
    local.get 2
    f32.load offset=48
    local.set 10
    local.get 2
    f32.load offset=4
    local.set 11
    local.get 2
    f32.load offset=20
    local.set 12
    local.get 2
    f32.load offset=52
    local.set 13
    local.get 2
    f32.load offset=12
    local.set 14
    local.get 2
    f32.load offset=28
    local.set 15
    local.get 2
    f32.load offset=60
    local.set 16
    local.get 5
    i32.const 128
    i32.store offset=140
    local.get 5
    local.get 16
    f32.store offset=136
    local.get 5
    local.get 15
    f32.store offset=132
    local.get 5
    local.get 14
    f32.store offset=128
    local.get 5
    local.get 13
    f32.store offset=124
    local.get 5
    local.get 12
    f32.store offset=120
    local.get 5
    local.get 11
    f32.store offset=116
    local.get 5
    local.get 10
    f32.store offset=112
    local.get 5
    local.get 9
    f32.store offset=108
    local.get 5
    local.get 8
    f32.store offset=104
    local.get 5
    i32.const 148
    i32.add
    local.tee 6
    local.get 5
    i32.const 104
    i32.add
    local.tee 7
    call $fn_303
    block  ;; label = @1
      local.get 5
      i32.load8_u offset=188
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 7
        local.get 3
        local.get 6
        call $fn_415
        br 1 (;@1;)
      end
      local.get 5
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=104 align=8
    end
    i32.const 0
    local.set 3
    i32.const 0
    local.set 6
    local.get 4
    i32.load8_u offset=16
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 2
      f32.load offset=64
      local.set 8
      local.get 2
      f32.load offset=80
      local.set 9
      local.get 2
      f32.load offset=112
      local.set 10
      local.get 2
      f32.load offset=68
      local.set 11
      local.get 2
      f32.load offset=84
      local.set 12
      local.get 2
      f32.load offset=116
      local.set 13
      local.get 2
      f32.load offset=76
      local.set 14
      local.get 2
      f32.load offset=92
      local.set 15
      local.get 2
      f32.load offset=124
      local.set 16
      local.get 5
      i32.const 128
      i32.store offset=184
      local.get 5
      local.get 16
      f32.store offset=180
      local.get 5
      local.get 15
      f32.store offset=176
      local.get 5
      local.get 14
      f32.store offset=172
      local.get 5
      local.get 13
      f32.store offset=168
      local.get 5
      local.get 12
      f32.store offset=164
      local.get 5
      local.get 11
      f32.store offset=160
      local.get 5
      local.get 10
      f32.store offset=156
      local.get 5
      local.get 9
      f32.store offset=152
      local.get 5
      local.get 8
      f32.store offset=148
      local.get 5
      i32.const 72
      i32.add
      local.get 4
      local.get 5
      i32.const 148
      i32.add
      local.tee 3
      call $fn_1114
      local.get 5
      local.get 5
      v128.load offset=72 align=4
      v128.store offset=32 align=8
      local.get 3
      local.get 5
      i32.const 32
      i32.add
      call $fn_913
      local.get 5
      local.get 5
      i64.load offset=149 align=1
      i64.store offset=88
      local.get 5
      local.get 5
      i64.load offset=156 align=1
      i64.store offset=95 align=1
      local.get 5
      i32.load8_u offset=148
      local.set 6
      i32.const 1
      local.set 3
    end
    local.get 5
    local.get 5
    i64.load offset=95 align=1
    i64.store offset=60 align=1
    local.get 5
    local.get 3
    i32.store8 offset=68
    local.get 5
    local.get 5
    i64.load offset=88
    i64.store offset=53 align=1
    local.get 5
    local.get 6
    i32.store8 offset=52
    local.get 1
    i32.load
    i32.load offset=52
    local.set 3
    local.get 5
    local.get 5
    i32.load offset=68
    i32.store offset=24
    local.get 5
    local.get 5
    v128.load offset=52 align=4
    v128.store offset=8 align=8
    local.get 0
    local.get 1
    local.get 2
    local.get 5
    i32.const 104
    i32.add
    local.get 5
    i32.const 8
    i32.add
    local.get 3
    call_indirect (type 9)
    local.get 5
    i32.const 192
    i32.add
    global.set 0)
  ;; Function 3321
  ;; Public source: SkImageFilter_Base::filterImage(skif::Context const&) const | src/core/SkImageFilter.cpp | match: close
  (func $fn_3321 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 v128 i64)
    global.get 0
    i32.const 192
    i32.sub
    local.tee 3
    global.set 0
    local.get 2
    i32.load offset=312
    local.tee 4
    if  ;; label = @1
      local.get 4
      local.get 4
      i32.load
      i32.const 1
      i32.add
      i32.store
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
    i64.store offset=32
    local.get 3
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store offset=16
    local.get 3
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store
    local.get 3
    f32.const 0x0p+0 (;=0;)
    f32.const 0x0p+0 (;=0;)
    call $fn_292
    local.get 0
    local.get 3
    i64.load offset=32
    i64.store offset=68 align=4
    local.get 0
    local.get 3
    v128.load offset=16
    v128.store offset=52 align=4
    local.get 0
    local.get 3
    v128.load
    v128.store offset=36 align=4
    local.get 0
    i32.const 0
    i32.store offset=76
    local.get 3
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=8
    local.get 0
    i32.const 80
    i32.add
    local.get 0
    i32.const 36
    i32.add
    local.get 3
    call $fn_583
    block  ;; label = @1
      local.get 2
      i32.load offset=204
      local.get 2
      i32.load offset=196
      i32.le_s
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=208
      local.get 2
      i32.load offset=200
      i32.le_s
      br_if 0 (;@1;)
      local.get 2
      f32.load offset=68
      local.tee 6
      local.get 6
      f32.sub
      local.get 2
      f32.load offset=72
      local.tee 7
      f32.mul
      local.get 2
      f32.load offset=76
      f32.mul
      local.get 2
      f32.load offset=80
      local.tee 8
      f32.mul
      local.get 2
      f32.load offset=84
      local.tee 9
      f32.mul
      local.get 2
      f32.load offset=88
      local.tee 10
      f32.mul
      local.get 2
      f32.load offset=92
      f32.mul
      local.get 2
      f32.load offset=96
      local.tee 11
      f32.mul
      local.get 2
      f32.load offset=100
      f32.mul
      local.get 2
      f32.load offset=104
      f32.mul
      local.get 2
      f32.load offset=108
      f32.mul
      local.get 2
      f32.load offset=112
      f32.mul
      local.get 2
      f32.load offset=116
      local.tee 12
      f32.mul
      local.get 2
      f32.load offset=120
      local.tee 13
      f32.mul
      local.get 2
      f32.load offset=124
      f32.mul
      local.get 2
      f32.load offset=128
      local.tee 14
      f32.mul
      local.tee 15
      local.get 15
      f32.ne
      br_if 0 (;@1;)
      block (result i32)  ;; label = @2
        i32.const 0
        local.get 1
        i32.load8_u offset=28
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        drop
        i32.const 0
        local.get 2
        i32.load offset=212
        local.tee 5
        i32.eqz
        br_if 0 (;@2;)
        drop
        local.get 5
        v128.load offset=8 align=4
        local.set 16
        local.get 5
        i32.load offset=24
      end
      local.set 4
      local.get 1
      i64.load offset=32
      local.set 17
      local.get 3
      local.get 2
      v128.load offset=196 align=4
      v128.store offset=152 align=8
      local.get 3
      i32.const 0
      i32.store offset=188
      local.get 3
      local.get 16
      v128.store offset=172 align=4
      local.get 3
      local.get 4
      i32.store offset=168
      local.get 3
      i32.const 128
      i32.store offset=148
      local.get 3
      local.get 14
      f32.store offset=144
      local.get 3
      local.get 11
      f32.store offset=140
      local.get 3
      local.get 8
      f32.store offset=136
      local.get 3
      local.get 13
      f32.store offset=132
      local.get 3
      local.get 10
      f32.store offset=128
      local.get 3
      local.get 7
      f32.store offset=124
      local.get 3
      local.get 12
      f32.store offset=120
      local.get 3
      local.get 9
      f32.store offset=116
      local.get 3
      local.get 6
      f32.store offset=112
      local.get 3
      local.get 17
      i64.store offset=104
      local.get 3
      local.get 3
      i32.const 112
      i32.add
      call $fn_252
      i32.store offset=148
      block  ;; label = @2
        local.get 2
        i32.load
        i32.load offset=8
        local.tee 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        local.get 3
        i32.const 104
        i32.add
        local.get 0
        local.get 4
        i32.load
        i32.load offset=12
        call_indirect (type 5)
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.load offset=312
        local.tee 0
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        local.get 0
        i32.load offset=4
        i32.const 1
        i32.add
        i32.store offset=4
        br 1 (;@1;)
      end
      local.get 3
      local.get 1
      local.get 2
      local.get 1
      i32.load
      i32.load offset=48
      call_indirect (type 4)
      local.get 3
      i32.load
      local.set 5
      local.get 3
      i32.const 0
      i32.store
      local.get 0
      i32.load
      local.set 4
      local.get 0
      local.get 5
      i32.store
      block  ;; label = @2
        local.get 4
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
      local.get 0
      local.get 3
      i32.load offset=4
      i32.store offset=4
      local.get 0
      local.get 3
      i64.load offset=24 align=4
      i64.store offset=24 align=4
      local.get 0
      local.get 3
      v128.load offset=8 align=4
      v128.store offset=8 align=4
      local.get 0
      local.get 3
      i32.load offset=72
      i32.store offset=72
      local.get 0
      local.get 3
      i32.const -64
      i32.sub
      i64.load align=4
      i64.store offset=64 align=4
      local.get 0
      local.get 3
      v128.load offset=48 align=4
      v128.store offset=48 align=4
      local.get 0
      local.get 3
      v128.load offset=32 align=4
      v128.store offset=32 align=4
      local.get 3
      i32.load offset=76
      local.set 5
      local.get 3
      i32.const 0
      i32.store offset=76
      local.get 0
      i32.load offset=76
      local.set 4
      local.get 0
      local.get 5
      i32.store offset=76
      block  ;; label = @2
        local.get 4
        i32.eqz
        if  ;; label = @3
          local.get 0
          local.get 3
          v128.load offset=80 align=4
          v128.store offset=80 align=4
          br 1 (;@2;)
        end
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
        local.get 3
        i32.load offset=76
        local.set 4
        local.get 0
        local.get 3
        v128.load offset=80 align=4
        v128.store offset=80 align=4
        local.get 4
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
        local.get 3
        i32.load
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
      i32.load
      i32.load offset=8
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      local.get 3
      i32.const 104
      i32.add
      local.get 1
      local.get 0
      local.get 2
      i32.load
      i32.load offset=16
      call_indirect (type 6)
    end
    local.get 3
    i32.const 192
    i32.add
    global.set 0)
  ;; Function 3322
  ;; Public source: SkImageFilter_Base::affectsTransparentBlack() const | src/core/SkImageFilter.cpp | match: exact
  ;; Direct call path from pencil_picture_recorder_finish
  (func $via_picture_recorder_finish_3322 (type 1) (param i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    local.get 0
    i32.load
    i32.load offset=40
    call_indirect (type 1)
    if  ;; label = @1
      i32.const 1
      return
    end
    block  ;; label = @1
      local.get 0
      local.get 0
      i32.load
      i32.load offset=44
      call_indirect (type 1)
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=24
      local.tee 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 0
        i32.load offset=8
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.tee 3
        if  ;; label = @3
          local.get 3
          call $via_picture_recorder_finish_3322
          if  ;; label = @4
            i32.const 1
            return
          end
          local.get 0
          i32.load offset=24
          local.set 2
        end
        local.get 1
        i32.const 1
        i32.add
        local.tee 1
        local.get 2
        i32.lt_s
        br_if 0 (;@2;)
      end
    end
    i32.const 0)
  ;; Function 3323
  ;; Public source: SkImageFilter::computeFastBounds(SkRect const&) const | src/core/SkImageFilter.cpp | match: exact
  ;; Initial table slot: 3230
  (func $fn_3323 (type 4) (param i32 i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load offset=24
        local.tee 3
        i32.eqz
        if  ;; label = @3
          local.get 0
          local.get 2
          v128.load align=4
          v128.store align=4
          br 1 (;@2;)
        end
        local.get 3
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        block  ;; label = @3
          local.get 1
          i32.load offset=8
          i32.load
          local.tee 4
          if  ;; label = @4
            local.get 0
            local.get 4
            local.get 2
            local.get 4
            i32.load
            i32.load offset=28
            call_indirect (type 4)
            local.get 1
            i32.load offset=24
            local.set 3
            br 1 (;@3;)
          end
          local.get 0
          local.get 2
          v128.load align=4
          v128.store align=4
        end
        local.get 3
        i32.const 2
        i32.lt_s
        br_if 0 (;@2;)
        i32.const 1
        local.set 3
        loop  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.load offset=8
            local.get 3
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.tee 4
            if  ;; label = @5
              local.get 5
              local.get 4
              local.get 2
              local.get 4
              i32.load
              i32.load offset=28
              call_indirect (type 4)
              local.get 0
              local.get 5
              call $fn_338
              br 1 (;@4;)
            end
            local.get 0
            local.get 2
            call $fn_338
          end
          local.get 3
          i32.const 1
          i32.add
          local.tee 3
          local.get 1
          i32.load offset=24
          i32.lt_s
          br_if 0 (;@3;)
        end
      end
      local.get 5
      i32.const 16
      i32.add
      global.set 0
      return
    end
    unreachable)
