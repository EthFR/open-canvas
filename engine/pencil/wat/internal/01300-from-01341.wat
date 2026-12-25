  ;; Function 1341
  (func $fn_1341 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i64)
    local.get 4
    i32.load
    local.set 5
    local.get 1
    i64.load align=4
    local.set 6
    local.get 4
    i32.const 0
    i32.store
    local.get 0
    local.get 6
    i64.store offset=12 align=4
    local.get 0
    local.get 5
    i32.store
    local.get 0
    local.get 2
    i64.extend_i32_u
    local.get 3
    i64.extend_i32_u
    i64.const 32
    i64.shl
    i64.or
    i64.store offset=4 align=4)
  ;; Function 1342
  ;; Public source: SkCanvas::clipRect(SkRect const&, SkClipOp, bool) | src/core/SkCanvas.cpp | match: close
  ;; Direct callers in the API: pencil_canvas_clip_rect
  (func $fn_1342 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 f32 f32 f32 f32 f32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    local.get 1
    f32.load
    local.tee 8
    local.get 8
    f32.sub
    local.get 1
    f32.load offset=4
    local.tee 9
    f32.mul
    local.get 1
    f32.load offset=8
    local.tee 10
    f32.mul
    local.get 1
    f32.load offset=12
    local.tee 11
    f32.mul
    local.tee 12
    local.get 12
    f32.eq
    if  ;; label = @1
      local.get 0
      i32.load offset=2596
      i32.load offset=76
      i32.const 0
      i32.gt_s
      if  ;; label = @2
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
        local.set 6
        local.get 4
        i32.const 0
        i32.store
        local.get 6
        i32.load offset=4
        local.set 7
        local.get 4
        i32.const 0
        i32.store offset=8
        local.get 4
        local.get 7
        i32.store offset=4
        local.get 4
        local.get 6
        v128.load offset=12 align=4
        v128.store offset=12 align=4
        local.get 4
        local.get 6
        v128.load offset=28 align=4
        v128.store offset=28 align=4
        local.get 4
        local.get 6
        v128.load offset=44 align=4
        v128.store offset=44 align=4
        local.get 4
        local.get 6
        v128.load offset=60 align=4
        v128.store offset=60 align=4
        local.get 4
        i32.const 0
        i32.store offset=76
        local.get 0
        local.get 4
        i32.store offset=2596
        local.get 7
        local.get 7
        i32.load
        i32.load offset=20
        call_indirect (type 0)
        local.get 1
        f32.load offset=4
        local.set 9
        local.get 1
        f32.load offset=12
        local.set 11
        local.get 1
        f32.load offset=8
        local.set 10
        local.get 1
        f32.load
        local.set 8
      end
      local.get 5
      local.get 11
      local.get 9
      local.get 9
      local.get 11
      f32.lt
      select
      f32.store offset=12
      local.get 5
      local.get 10
      local.get 8
      local.get 8
      local.get 10
      f32.lt
      select
      f32.store offset=8
      local.get 5
      local.get 11
      local.get 9
      local.get 9
      local.get 11
      f32.gt
      select
      f32.store offset=4
      local.get 5
      local.get 10
      local.get 8
      local.get 8
      local.get 10
      f32.gt
      select
      f32.store
      local.get 0
      local.get 5
      local.get 2
      local.get 3
      local.get 0
      i32.load
      i32.load offset=188
      call_indirect (type 6)
    end
    local.get 5
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 1343
  (func $fn_1343 (type 4) (param i32 i32 i32)
    (local i32 i64 i64)
    local.get 2
    i32.load
    local.set 3
    local.get 1
    i64.load offset=12 align=4
    local.set 4
    local.get 2
    i32.const 0
    i32.store
    local.get 1
    i64.load offset=4 align=4
    local.set 5
    local.get 0
    local.get 4
    i64.store offset=12 align=4
    local.get 0
    local.get 5
    i64.store offset=4 align=4
    local.get 0
    local.get 3
    i32.store)
  ;; Function 1344
  ;; Public source: SkCanvas::saveLayer(SkRect const*, SkPaint const*) | src/core/SkCanvas.cpp | match: exact
  ;; Direct callers in the API: pencil_canvas_save_layer, pencil_canvas_save_layer_paint_only
  (func $fn_1344 (type 5) (param i32 i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=28 align=4
    local.get 3
    i64.const 0
    i64.store offset=20 align=4
    local.get 3
    local.get 2
    i32.store offset=16
    local.get 3
    local.get 1
    i32.store offset=12
    local.get 3
    i32.const 1065353216
    i32.store offset=44
    local.get 0
    local.get 3
    i32.const 12
    i32.add
    call $fn_2477
    local.get 3
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 1345
  ;; Public source: skif::FilterResult::analyzeBounds(SkMatrix const&, SkIRect const&, skif::FilterResult::BoundsScope) const | src/core/SkImageFilterTypes.cpp | match: close
  (func $fn_1345 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 f32 f32 f32 f32 f32 f32 f32 i64 i64 i64)
    global.get 0
    i32.const 240
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=32
      i32.const 3
      i32.ne
      if  ;; label = @2
        i32.const 1
        local.set 7
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=76
      local.tee 5
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      i32.const 48
      i32.add
      local.get 5
      i32.const 361712
      i32.const 0
      i32.const 0
      call $fn_1026
      i32.const 1
      local.set 7
      local.get 4
      f32.load offset=60
      f32.const 0x0p+0 (;=0;)
      f32.ne
      br_if 0 (;@1;)
      local.get 4
      f32.load offset=48
      f32.const 0x0p+0 (;=0;)
      f32.ne
      br_if 0 (;@1;)
      local.get 4
      f32.load offset=52
      f32.const 0x0p+0 (;=0;)
      f32.ne
      br_if 0 (;@1;)
      local.get 4
      f32.load offset=56
      f32.const 0x0p+0 (;=0;)
      f32.ne
      local.set 7
    end
    local.get 4
    local.get 2
    v128.load align=4
    f32x4.convert_i32x4_s
    v128.store offset=176
    local.get 4
    local.get 0
    v128.load offset=80 align=4
    v128.store offset=48 align=8
    block (result i32)  ;; label = @1
      global.get 0
      i32.const 112
      i32.sub
      local.tee 5
      global.set 0
      local.get 1
      f32.load
      local.set 12
      local.get 1
      f32.load offset=12
      local.set 14
      local.get 1
      f32.load offset=24
      local.set 13
      local.get 1
      f32.load offset=4
      local.set 15
      local.get 1
      f32.load offset=16
      local.set 16
      local.get 1
      f32.load offset=28
      local.set 17
      local.get 1
      f32.load offset=8
      local.set 18
      local.get 1
      f32.load offset=20
      local.set 19
      local.get 5
      local.get 1
      f32.load offset=32
      f32.store offset=92
      local.get 5
      i32.const 0
      i32.store offset=88
      local.get 5
      local.get 19
      f32.store offset=84
      local.get 5
      local.get 18
      f32.store offset=80
      local.get 5
      v128.const i32x4 0x00000000 0x00000000 0x3f800000 0x00000000
      v128.store offset=64 align=4
      local.get 5
      local.get 17
      f32.store offset=60
      local.get 5
      i32.const 0
      i32.store offset=56
      local.get 5
      local.get 16
      f32.store offset=52
      local.get 5
      local.get 15
      f32.store offset=48
      local.get 5
      local.get 13
      f32.store offset=44
      local.get 5
      i32.const 0
      i32.store offset=40
      local.get 5
      local.get 14
      f32.store offset=36
      local.get 5
      local.get 12
      f32.store offset=32
      local.get 5
      local.get 4
      i32.const 48
      i32.add
      local.tee 8
      v128.load align=4
      f32x4.convert_i32x4_s
      v128.store offset=16
      local.get 5
      local.get 2
      v128.load align=4
      f32x4.convert_i32x4_s
      v128.store
      local.get 5
      i32.const 96
      i32.add
      local.get 5
      i32.const 32
      i32.add
      local.get 5
      i32.const 16
      i32.add
      local.get 5
      call $fn_3071
      block  ;; label = @2
        local.get 5
        i32.load offset=96
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        i32.load offset=100
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        i32.load offset=104
        i32.const 0
        i32.ne
        local.get 5
        i32.load offset=108
        i32.const 0
        i32.ne
        i32.and
        local.set 6
      end
      local.get 5
      i32.const 112
      i32.add
      global.set 0
      i32.const 0
      local.get 6
      br_if 0 (;@1;)
      drop
      block  ;; label = @2
        local.get 7
        br_if 0 (;@2;)
        local.get 0
        i32.load
        local.tee 2
        i32.load offset=8
        local.set 5
        local.get 2
        i32.load offset=16
        local.set 6
        local.get 4
        local.get 2
        i32.load offset=20
        local.get 2
        i32.load offset=12
        i32.sub
        i32.store offset=60
        local.get 4
        local.get 6
        local.get 5
        i32.sub
        i32.store offset=56
        local.get 4
        i64.const 0
        i64.store offset=48 align=4
        local.get 4
        i32.const 192
        i32.add
        local.get 8
        local.get 0
        i32.const 36
        i32.add
        call $fn_415
        local.get 4
        i32.load offset=200
        local.tee 2
        i64.extend_i32_s
        local.get 4
        i32.load offset=192
        local.tee 5
        i64.extend_i32_s
        i64.sub
        local.tee 21
        i64.const 0
        i64.le_s
        br_if 0 (;@2;)
        local.get 4
        i32.load offset=204
        local.tee 6
        i64.extend_i32_s
        local.get 4
        i32.load offset=196
        local.tee 8
        i64.extend_i32_s
        i64.sub
        local.tee 22
        i64.const 0
        i64.le_s
        br_if 0 (;@2;)
        local.get 21
        local.get 22
        i64.or
        i64.const 2147483648
        i64.ge_u
        br_if 0 (;@2;)
        local.get 6
        local.get 0
        i32.load offset=92
        local.tee 9
        i32.gt_s
        br_if 0 (;@2;)
        local.get 2
        local.get 0
        i32.load offset=88
        local.tee 6
        i32.gt_s
        br_if 0 (;@2;)
        local.get 8
        local.get 0
        i32.load offset=84
        local.tee 2
        i32.lt_s
        br_if 0 (;@2;)
        local.get 5
        local.get 0
        i32.load offset=80
        local.tee 8
        i32.lt_s
        br_if 0 (;@2;)
        local.get 6
        i64.extend_i32_s
        local.get 8
        i64.extend_i32_s
        i64.sub
        local.tee 21
        i64.const 0
        i64.le_s
        br_if 0 (;@2;)
        local.get 9
        i64.extend_i32_s
        local.get 2
        i64.extend_i32_s
        i64.sub
        local.tee 22
        i64.const 0
        i64.le_s
        br_if 0 (;@2;)
        i32.const 0
        local.get 21
        local.get 22
        i64.or
        i64.const 2147483648
        i64.lt_u
        br_if 1 (;@1;)
        drop
      end
      local.get 4
      local.get 0
      v128.load offset=80 align=4
      v128.store offset=192 align=8
      local.get 4
      i32.const 48
      i32.add
      local.get 4
      i32.const 192
      i32.add
      local.tee 2
      local.get 1
      call $fn_415
      local.get 4
      local.get 4
      v128.load offset=48
      f32x4.convert_i32x4_s
      v128.store offset=192
      local.get 4
      i32.const 176
      i32.add
      local.get 2
      call $fn_329
      drop
      i32.const 4
    end
    local.set 5
    local.get 0
    i32.load
    local.tee 2
    i32.load offset=8
    local.set 6
    local.get 2
    i32.load offset=16
    local.set 8
    local.get 2
    i32.load offset=12
    local.set 9
    local.get 2
    i32.load offset=20
    local.set 2
    local.get 4
    i64.const 0
    i64.store offset=160 align=4
    local.get 4
    local.get 2
    local.get 9
    i32.sub
    f32.convert_i32_s
    f32.store offset=172
    local.get 4
    local.get 8
    local.get 6
    i32.sub
    f32.convert_i32_s
    f32.store offset=168
    local.get 4
    local.get 0
    i64.load offset=68 align=4
    i64.store offset=152
    local.get 4
    local.get 0
    v128.load offset=52 align=4
    v128.store offset=136 align=8
    local.get 4
    local.get 0
    v128.load offset=36 align=4
    v128.store offset=120 align=8
    local.get 4
    local.get 1
    i64.load offset=32 align=4
    i64.store offset=224
    local.get 4
    local.get 1
    v128.load offset=16 align=4
    v128.store offset=208 align=8
    local.get 4
    local.get 1
    v128.load align=4
    v128.store offset=192 align=8
    local.get 4
    i64.const 69784829952
    i64.store offset=80
    local.get 4
    i32.const -64
    i32.sub
    local.tee 1
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store
    local.get 4
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store offset=48
    local.get 4
    i32.const 48
    i32.add
    local.get 4
    i32.const 192
    i32.add
    local.get 4
    i32.const 120
    i32.add
    call $fn_406
    local.get 4
    local.get 4
    i64.load offset=80
    i64.store offset=152
    local.get 4
    local.get 1
    v128.load
    v128.store offset=136 align=8
    local.get 4
    local.get 4
    v128.load offset=48
    v128.store offset=120 align=8
    local.get 4
    local.get 4
    f32.load offset=152
    local.tee 12
    f32.store offset=108
    local.get 4
    i32.const 0
    i32.store offset=104
    local.get 4
    local.get 4
    f32.load offset=140
    local.tee 14
    f32.store offset=100
    local.get 4
    local.get 4
    f32.load offset=128
    local.tee 13
    f32.store offset=96
    local.get 4
    v128.const i32x4 0x00000000 0x00000000 0x3f800000 0x00000000
    v128.store offset=80 align=4
    local.get 4
    local.get 4
    f32.load offset=148
    local.tee 15
    f32.store offset=76
    local.get 4
    i32.const 0
    i32.store offset=72
    local.get 4
    local.get 4
    f32.load offset=136
    local.tee 16
    f32.store offset=68
    local.get 4
    local.get 4
    f32.load offset=124
    local.tee 17
    f32.store offset=64
    local.get 4
    local.get 4
    f32.load offset=144
    local.tee 18
    f32.store offset=60
    local.get 4
    i32.const 0
    i32.store offset=56
    local.get 4
    local.get 4
    f32.load offset=132
    local.tee 19
    f32.store offset=52
    local.get 4
    local.get 4
    f32.load offset=120
    local.tee 20
    f32.store offset=48
    block  ;; label = @1
      local.get 18
      f32.const 0x1p+0 (;=1;)
      local.get 12
      f32.div
      local.tee 12
      f32.mul
      f32.abs
      f32.const 0x1.0624dep-10 (;=0.001;)
      f32.le
      i32.eqz
      if  ;; label = @2
        i32.const 0
        local.set 6
        br 1 (;@1;)
      end
      i32.const 0
      local.set 6
      local.get 15
      local.get 12
      f32.mul
      f32.abs
      f32.const 0x1.0624dep-10 (;=0.001;)
      f32.le
      i32.eqz
      br_if 0 (;@1;)
      block (result i32)  ;; label = @2
        i32.const 0
        f32.const 0x1p+0 (;=1;)
        local.get 20
        local.get 12
        f32.mul
        f32.sub
        f32.abs
        f32.const 0x1.0624dep-10 (;=0.001;)
        f32.le
        i32.eqz
        br_if 0 (;@2;)
        drop
        i32.const 0
        f32.const 0x0p+0 (;=0;)
        local.get 17
        local.get 12
        f32.mul
        f32.sub
        f32.abs
        f32.const 0x1.0624dep-10 (;=0.001;)
        f32.le
        i32.eqz
        br_if 0 (;@2;)
        drop
        local.get 13
        local.get 12
        f32.mul
        local.tee 13
        f64.promote_f32
        f64.const 0x1p-1 (;=0.5;)
        f64.add
        f64.floor
        f32.demote_f64
        local.get 13
        f32.sub
        f32.abs
        f32.const 0x1.0624dep-10 (;=0.001;)
        f32.le
      end
      local.set 10
      f32.const 0x0p+0 (;=0;)
      local.get 19
      local.get 12
      f32.mul
      f32.sub
      f32.abs
      f32.const 0x1.0624dep-10 (;=0.001;)
      f32.le
      i32.eqz
      br_if 0 (;@1;)
      f32.const 0x1p+0 (;=1;)
      local.get 16
      local.get 12
      f32.mul
      f32.sub
      f32.abs
      f32.const 0x1.0624dep-10 (;=0.001;)
      f32.le
      i32.eqz
      br_if 0 (;@1;)
      local.get 14
      local.get 12
      f32.mul
      local.tee 12
      f64.promote_f32
      f64.const 0x1p-1 (;=0.5;)
      f64.add
      f64.floor
      f32.demote_f64
      local.get 12
      f32.sub
      f32.abs
      f32.const 0x1.0624dep-10 (;=0.001;)
      f32.le
      local.set 6
    end
    local.get 6
    local.get 10
    i32.and
    local.set 8
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 3
        i32.const 3
        i32.ne
        if  ;; label = @3
          local.get 0
          i32.load offset=32
          i32.const 3
          i32.eq
          br_if 1 (;@2;)
        end
        local.get 0
        i32.load offset=24
        local.set 2
        local.get 0
        f32.load offset=20
        local.set 12
        local.get 0
        f32.load offset=16
        local.set 14
        local.get 0
        i32.load offset=8
        local.set 9
        local.get 0
        i32.load8_u offset=12
        local.set 1
        i32.const 0
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=24
      local.set 2
      local.get 0
      f32.load offset=20
      local.set 12
      local.get 0
      f32.load offset=16
      local.set 14
      local.get 0
      i32.load8_u offset=12
      local.set 1
      block (result i32)  ;; label = @2
        i32.const 1
        local.get 0
        i32.load offset=8
        local.tee 9
        br_if 0 (;@2;)
        drop
        i32.const 1
        local.get 1
        i32.const 255
        i32.and
        br_if 0 (;@2;)
        drop
        i32.const 1
        local.get 14
        f32.const 0x0p+0 (;=0;)
        f32.ne
        br_if 0 (;@2;)
        drop
        i32.const 1
        local.get 12
        f32.const 0x0p+0 (;=0;)
        f32.ne
        br_if 0 (;@2;)
        drop
        i32.const 1
        local.get 2
        br_if 0 (;@2;)
        drop
        local.get 0
        i32.load offset=28
        i32.const 0
        i32.ne
      end
      local.get 8
      i32.const 1
      i32.xor
      i32.and
    end
    local.set 11
    local.get 4
    local.get 4
    f32.load offset=172
    f32.const 0x1.8p+0 (;=1.5;)
    f32.const 0x1p-1 (;=0.5;)
    local.get 1
    i32.const 1
    i32.and
    select
    local.tee 13
    f32.sub
    local.tee 15
    f32.store offset=44
    local.get 4
    local.get 4
    f32.load offset=168
    local.get 13
    f32.sub
    local.tee 16
    f32.store offset=40
    local.get 4
    local.get 13
    local.get 4
    f32.load offset=164
    f32.add
    local.tee 17
    f32.store offset=36
    local.get 4
    local.get 13
    local.get 4
    f32.load offset=160
    f32.add
    local.tee 13
    f32.store offset=32
    block  ;; label = @1
      local.get 9
      br_if 0 (;@1;)
      local.get 1
      i32.const 255
      i32.and
      br_if 0 (;@1;)
      local.get 14
      f32.const 0x0p+0 (;=0;)
      f32.ne
      br_if 0 (;@1;)
      local.get 12
      f32.const 0x0p+0 (;=0;)
      f32.ne
      br_if 0 (;@1;)
      local.get 2
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 8
      local.get 0
      i32.load offset=28
      i32.or
      br_if 0 (;@1;)
      local.get 4
      local.get 15
      f32.const 0x0p+0 (;=0;)
      f32.const 0x1.0624dep-10 (;=0.001;)
      local.get 6
      select
      local.tee 12
      f32.sub
      f32.store offset=44
      local.get 4
      local.get 16
      f32.const 0x0p+0 (;=0;)
      f32.const 0x1.0624dep-10 (;=0.001;)
      local.get 10
      select
      local.tee 14
      f32.sub
      f32.store offset=40
      local.get 4
      local.get 12
      local.get 17
      f32.add
      f32.store offset=36
      local.get 4
      local.get 14
      local.get 13
      f32.add
      f32.store offset=32
    end
    i32.const 0
    local.set 6
    local.get 0
    i32.load offset=4
    local.tee 9
    i32.const 0
    i32.ne
    local.set 1
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    local.get 4
    i32.const 48
    i32.add
    local.get 4
    i32.const 32
    i32.add
    local.get 4
    i32.const 160
    i32.add
    local.get 11
    select
    local.get 4
    i32.const 176
    i32.add
    call $fn_3071
    i32.const 0
    local.set 10
    block  ;; label = @1
      local.get 2
      i32.load
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=4
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=8
      i32.const 0
      i32.ne
      local.get 2
      i32.load offset=12
      i32.const 0
      i32.ne
      i32.and
      local.set 10
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    block  ;; label = @1
      local.get 10
      if  ;; label = @2
        i32.const 0
        local.set 2
        br 1 (;@1;)
      end
      local.get 5
      i32.const 3
      i32.const 1
      local.get 7
      select
      i32.or
      local.set 5
      local.get 11
      i32.eqz
      if  ;; label = @2
        i32.const 0
        local.set 2
        br 1 (;@1;)
      end
      local.get 4
      local.get 4
      i64.load offset=152
      i64.store offset=224
      local.get 4
      local.get 4
      v128.load offset=136 align=8
      v128.store offset=208 align=8
      local.get 4
      local.get 4
      v128.load offset=120 align=8
      v128.store offset=192 align=8
      block  ;; label = @2
        local.get 4
        i32.const 192
        i32.add
        local.get 4
        i32.const 24
        i32.add
        call $fn_2569
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        f32.load offset=24
        f32.const -0x1p+0 (;=-1;)
        f32.add
        f32.abs
        f32.const 0x1.99999ap-3 (;=0.2;)
        f32.le
        i32.eqz
        br_if 0 (;@2;)
        i32.const 1
        local.set 6
        local.get 4
        f32.load offset=28
        f32.const -0x1p+0 (;=-1;)
        f32.add
        f32.abs
        f32.const 0x1.99999ap-3 (;=0.2;)
        f32.le
        i32.eqz
        br_if 0 (;@2;)
        i32.const 1
        local.set 2
        br 1 (;@1;)
      end
      i32.const 1
      local.set 6
      local.get 0
      i32.load offset=4
      i32.const 1
      i32.ne
      local.get 9
      i32.const 0
      i32.ne
      i32.and
      local.set 1
      local.get 5
      i32.const 16
      i32.or
      local.set 5
    end
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          br_table 2 (;@1;) 0 (;@3;) 1 (;@2;)
        end
        local.get 5
        i32.const 2
        i32.and
        br_if 0 (;@2;)
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 1
              i32.eqz
              if  ;; label = @6
                local.get 0
                i32.load offset=8
                local.set 7
                br 1 (;@5;)
              end
              local.get 0
              i32.load offset=8
              local.set 7
              local.get 0
              i32.load offset=32
              i32.const 3
              i32.ne
              br_if 0 (;@5;)
              local.get 0
              i32.load offset=4
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 5
              i32.const 16
              i32.and
              br_if 0 (;@5;)
              i32.const 0
              local.set 10
              i32.const 0
              local.set 3
              local.get 7
              br_if 2 (;@3;)
              local.get 0
              i32.load8_u offset=12
              br_if 1 (;@4;)
              local.get 0
              f32.load offset=16
              f32.const 0x0p+0 (;=0;)
              f32.ne
              br_if 1 (;@4;)
              local.get 0
              f32.load offset=20
              f32.const 0x0p+0 (;=0;)
              f32.ne
              br_if 1 (;@4;)
              local.get 0
              i32.load offset=24
              i32.const 1
              i32.ne
              br_if 1 (;@4;)
              local.get 0
              i32.load offset=28
              i32.eqz
              local.set 10
              br 1 (;@4;)
            end
            i32.const 0
            local.set 10
            i32.const 0
            local.set 3
            local.get 7
            br_if 1 (;@3;)
          end
          i32.const 1
          local.set 3
          local.get 0
          i32.load offset=28
          local.set 7
          local.get 0
          i32.load offset=24
          local.set 9
          block  ;; label = @4
            local.get 0
            i32.load8_u offset=12
            i32.eqz
            local.get 0
            f32.load offset=16
            f32.const 0x0p+0 (;=0;)
            f32.eq
            local.get 0
            f32.load offset=20
            f32.const 0x0p+0 (;=0;)
            f32.eq
            i32.and
            i32.and
            local.tee 11
            i32.eqz
            br_if 0 (;@4;)
            local.get 9
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 7
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 7
          i32.eqz
          local.get 11
          local.get 9
          i32.eqz
          i32.and
          i32.and
          local.set 3
        end
        local.get 10
        br_if 1 (;@1;)
        local.get 3
        local.get 8
        i32.and
        br_if 1 (;@1;)
        local.get 1
        local.get 3
        i32.and
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 6
        if (result i32)  ;; label = @3
          local.get 2
        else
          local.get 4
          local.get 4
          i64.load offset=152
          i64.store offset=224
          local.get 4
          local.get 4
          v128.load offset=136 align=8
          v128.store offset=208 align=8
          local.get 4
          local.get 4
          v128.load offset=120 align=8
          v128.store offset=192 align=8
          local.get 4
          i32.const 192
          i32.add
          local.get 4
          i32.const 24
          i32.add
          call $fn_2569
        end
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        f32.load offset=24
        local.tee 12
        f32.const 0x1p+0 (;=1;)
        f32.ge
        i32.eqz
        br_if 0 (;@2;)
        local.get 12
        local.get 0
        i32.load
        local.tee 2
        i32.load offset=16
        local.get 2
        i32.load offset=8
        i32.sub
        f32.convert_i32_s
        f32.mul
        f32.const 0x1p+0 (;=1;)
        f32.ge
        i32.eqz
        br_if 0 (;@2;)
        local.get 12
        local.get 2
        i32.load offset=20
        local.get 2
        i32.load offset=12
        i32.sub
        f32.convert_i32_s
        f32.mul
        f32.const 0x1p+0 (;=1;)
        f32.ge
        br_if 1 (;@1;)
      end
      local.get 1
      if  ;; label = @2
        local.get 4
        local.get 4
        v128.load offset=32
        v128.const i32x4 0xbf800000 0xbf800000 0x3f800000 0x3f800000
        f32x4.add
        v128.store offset=32
      end
      local.get 4
      local.get 4
      v128.load offset=176
      v128.const i32x4 0x3f000000 0x3f000000 0xbf000000 0xbf000000
      f32x4.add
      v128.store offset=176
      local.get 4
      i32.const 192
      i32.add
      local.get 4
      i32.const 48
      i32.add
      local.get 4
      i32.const 32
      i32.add
      local.get 4
      i32.const 176
      i32.add
      call $fn_3071
      block  ;; label = @2
        local.get 4
        i32.load offset=192
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        i32.load offset=196
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        i32.load offset=200
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        i32.load offset=204
        br_if 1 (;@1;)
      end
      local.get 0
      i32.load
      local.tee 1
      i32.load offset=12
      local.set 2
      local.get 1
      i32.load offset=16
      local.set 3
      local.get 4
      i32.const 16
      i32.add
      local.get 1
      local.get 1
      i32.load
      i32.load offset=12
      call_indirect (type 2)
      local.get 0
      i32.load
      local.tee 1
      i32.load offset=20
      local.set 7
      local.get 4
      i32.load offset=16
      local.set 6
      local.get 4
      i32.const 8
      i32.add
      local.get 1
      local.get 1
      i32.load
      i32.load offset=12
      call_indirect (type 2)
      block  ;; label = @2
        local.get 4
        i32.load offset=192
        local.get 7
        local.get 4
        i32.load offset=12
        i32.eq
        i64.extend_i32_u
        i64.const 0
        i64.const 4294967296
        local.get 0
        i32.load
        i32.load offset=8
        select
        i64.or
        local.tee 21
        local.get 2
        i32.eqz
        i64.extend_i32_u
        i64.const 4294967296
        i64.const 0
        local.get 3
        local.get 6
        i32.eq
        select
        i64.or
        local.tee 22
        i64.and
        local.tee 23
        local.get 22
        local.get 0
        i32.load offset=32
        i32.const 1
        i32.sub
        local.tee 0
        i32.const 2
        i32.lt_u
        select
        local.tee 22
        i32.wrap_i64
        i32.or
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        i32.load offset=196
        local.get 22
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        i32.or
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        i32.load offset=200
        local.get 23
        local.get 21
        local.get 0
        i32.const 2
        i32.lt_u
        select
        local.tee 21
        i32.wrap_i64
        i32.or
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        i32.load offset=204
        local.get 21
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        i32.or
        br_if 1 (;@1;)
      end
      local.get 5
      i32.const 8
      i32.or
      local.set 5
    end
    local.get 4
    i32.const 240
    i32.add
    global.set 0
    local.get 5)
  ;; Function 1346
  ;; Public source: skif::FilterResult::AutoSurface::snap() | src/core/SkImageFilterTypes.cpp | match: likely
  (func $fn_1346 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i64 i64)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.load8_u offset=2692
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 1
        i32.const 0
        call $fn_578
        local.get 1
        i32.load offset=2596
        i32.load offset=4
        local.tee 3
        local.get 3
        i32.load
        i32.load offset=104
        call_indirect (type 0)
        local.get 1
        i32.load offset=2696
        local.set 3
        local.get 1
        i32.load offset=2704
        local.set 4
        local.get 1
        i32.load offset=2700
        local.set 6
        local.get 1
        i32.load offset=2708
        local.set 5
        local.get 2
        i64.const 0
        i64.store offset=16 align=4
        local.get 2
        local.get 5
        local.get 6
        i32.sub
        i32.store offset=28
        local.get 2
        local.get 4
        local.get 3
        i32.sub
        i32.store offset=24
        local.get 2
        i32.const 12
        i32.add
        local.get 1
        i32.load offset=2596
        i32.load offset=4
        local.tee 3
        local.get 2
        i32.const 16
        i32.add
        i32.const 0
        local.get 3
        i32.load
        i32.load offset=212
        call_indirect (type 6)
        local.get 1
        i32.load8_u offset=2692
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 1
          call $fn_542
          drop
          local.get 1
          i32.const 0
          i32.store8 offset=2692
        end
        block  ;; label = @3
          local.get 2
          i32.load offset=12
          local.tee 3
          if  ;; label = @4
            local.get 1
            i32.load offset=2712
            if  ;; label = @5
              local.get 3
              i32.load offset=12
              local.set 4
              local.get 3
              i32.load offset=20
              local.set 6
              local.get 3
              i32.load offset=8
              local.set 5
              local.get 3
              i32.load offset=16
              local.set 7
              local.get 2
              i64.const 4294967297
              i64.store offset=16 align=4
              local.get 2
              i32.const -2147483646
              local.get 7
              local.get 5
              i32.sub
              local.tee 5
              local.get 5
              i32.const -2147483646
              i32.le_s
              select
              i32.const 1
              i32.sub
              local.tee 5
              i32.store offset=24
              local.get 2
              i32.const -2147483646
              local.get 6
              local.get 4
              i32.sub
              local.tee 4
              local.get 4
              i32.const -2147483646
              i32.le_s
              select
              i32.const 1
              i32.sub
              local.tee 4
              i32.store offset=28
              local.get 1
              i32.load offset=2696
              local.set 6
              local.get 1
              i32.load offset=2700
              local.set 7
              local.get 3
              i64.load32_s offset=8
              local.set 8
              local.get 2
              i64.const 2147483646
              local.get 3
              i64.load32_s offset=12
              local.tee 9
              local.get 9
              i64.const 2147483646
              i64.ge_s
              select
              i32.wrap_i64
              i32.const 1
              i32.add
              i32.store offset=36
              local.get 2
              i64.const 2147483646
              local.get 8
              local.get 8
              i64.const 2147483646
              i64.ge_s
              select
              i32.wrap_i64
              i32.const 1
              i32.add
              i32.store offset=32
              local.get 2
              i64.const -2147483647
              i64.const 2147483647
              local.get 9
              local.get 4
              i64.extend_i32_s
              i64.add
              local.tee 9
              local.get 9
              i64.const 2147483647
              i64.ge_s
              select
              local.tee 9
              local.get 9
              i64.const -2147483647
              i64.le_s
              select
              i64.store32 offset=44
              local.get 2
              i64.const -2147483647
              i64.const 2147483647
              local.get 8
              local.get 5
              i64.extend_i32_s
              i64.add
              local.tee 8
              local.get 8
              i64.const 2147483647
              i64.ge_s
              select
              local.tee 8
              local.get 8
              i64.const -2147483647
              i64.le_s
              select
              i64.store32 offset=40
              local.get 2
              i32.const 8
              i32.add
              local.get 3
              local.get 2
              i32.const 32
              i32.add
              local.tee 4
              local.get 3
              i32.load
              i32.load offset=40
              call_indirect (type 4)
              local.get 1
              i32.load offset=2712
              local.set 1
              local.get 2
              i32.load offset=8
              local.set 3
              local.get 2
              i32.const 0
              i32.store offset=8
              local.get 0
              local.get 1
              i32.store offset=4
              local.get 0
              local.get 3
              i32.store
              local.get 0
              i32.const 362388
              i64.load align=4
              i64.store offset=8 align=4
              local.get 0
              i32.const 362396
              v128.load align=4
              v128.store offset=16 align=4
              local.get 0
              i32.const 3
              i32.store offset=32
              local.get 2
              i32.const -64
              i32.sub
              local.tee 1
              i64.const 69784829952
              i64.store
              local.get 2
              v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
              v128.store offset=48
              local.get 2
              v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
              v128.store offset=32
              local.get 4
              local.get 6
              i32.const 1
              i32.add
              f32.convert_i32_s
              local.get 7
              i32.const 1
              i32.add
              f32.convert_i32_s
              call $fn_292
              local.get 0
              local.get 1
              i64.load
              i64.store offset=68 align=4
              local.get 0
              local.get 2
              v128.load offset=48
              v128.store offset=52 align=4
              local.get 0
              local.get 2
              v128.load offset=32
              v128.store offset=36 align=4
              local.get 0
              i32.const 0
              i32.store offset=76
              i32.const 0
              local.set 4
              local.get 2
              local.get 0
              i32.load
              local.tee 1
              if (result i32)  ;; label = @6
                local.get 1
                i32.load offset=16
                local.get 1
                i32.load offset=8
                i32.sub
                local.set 4
                local.get 1
                i32.load offset=20
                local.get 1
                i32.load offset=12
                i32.sub
              else
                i32.const 0
              end
              i32.store offset=44
              local.get 2
              local.get 4
              i32.store offset=40
              local.get 2
              i64.const 0
              i64.store offset=32 align=4
              local.get 0
              i32.const 80
              i32.add
              local.get 2
              i32.const 32
              i32.add
              local.get 0
              i32.const 36
              i32.add
              call $fn_415
              local.get 2
              i32.load offset=8
              local.tee 0
              i32.eqz
              br_if 2 (;@3;)
              local.get 0
              i32.const -1
              i32.atomic.rmw.add offset=4
              i32.const 1
              i32.ne
              br_if 2 (;@3;)
              local.get 0
              local.get 0
              i32.load
              i32.load offset=8
              call_indirect (type 0)
              br 2 (;@3;)
            end
            local.get 3
            i32.const 1
            i32.atomic.rmw.add offset=4
            drop
          end
          local.get 1
          i64.load offset=2696 align=4
          local.set 8
          i32.const 0
          local.set 4
          local.get 0
          i32.const 0
          i32.store offset=4
          local.get 0
          local.get 3
          i32.store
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
          local.get 2
          i32.const -64
          i32.sub
          local.tee 1
          i64.const 69784829952
          i64.store
          local.get 2
          v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
          v128.store offset=48
          local.get 2
          v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
          v128.store offset=32
          local.get 2
          i32.const 32
          i32.add
          local.get 8
          i32.wrap_i64
          f32.convert_i32_s
          local.get 8
          i64.const 32
          i64.shr_u
          i32.wrap_i64
          f32.convert_i32_s
          call $fn_292
          local.get 0
          local.get 1
          i64.load
          i64.store offset=68 align=4
          local.get 0
          local.get 2
          v128.load offset=48
          v128.store offset=52 align=4
          local.get 0
          local.get 2
          v128.load offset=32
          v128.store offset=36 align=4
          local.get 0
          i32.const 0
          i32.store offset=76
          i32.const 0
          local.set 1
          local.get 0
          i32.load
          local.tee 3
          if  ;; label = @4
            local.get 3
            i32.load offset=20
            local.get 3
            i32.load offset=12
            i32.sub
            local.set 4
            local.get 3
            i32.load offset=16
            local.get 3
            i32.load offset=8
            i32.sub
            local.set 1
          end
          local.get 2
          local.get 4
          i32.store offset=44
          local.get 2
          local.get 1
          i32.store offset=40
          local.get 2
          i64.const 0
          i64.store offset=32 align=4
          local.get 0
          i32.const 80
          i32.add
          local.get 2
          i32.const 32
          i32.add
          local.get 0
          i32.const 36
          i32.add
          call $fn_415
        end
        local.get 2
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
      local.get 2
      i32.const -64
      i32.sub
      local.tee 1
      i64.const 69784829952
      i64.store
      local.get 2
      v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
      v128.store offset=48
      local.get 2
      v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
      v128.store offset=32
      local.get 2
      i32.const 32
      i32.add
      f32.const 0x0p+0 (;=0;)
      f32.const 0x0p+0 (;=0;)
      call $fn_292
      local.get 0
      local.get 1
      i64.load
      i64.store offset=68 align=4
      local.get 0
      local.get 2
      v128.load offset=48
      v128.store offset=52 align=4
      local.get 0
      local.get 2
      v128.load offset=32
      v128.store offset=36 align=4
      local.get 0
      i32.const 0
      i32.store offset=76
      local.get 2
      local.get 0
      i32.load
      local.tee 1
      if (result i32)  ;; label = @2
        local.get 1
        i32.load offset=16
        local.get 1
        i32.load offset=8
        i32.sub
        local.set 4
        local.get 1
        i32.load offset=20
        local.get 1
        i32.load offset=12
        i32.sub
      else
        i32.const 0
      end
      i32.store offset=44
      local.get 2
      local.get 4
      i32.store offset=40
      local.get 2
      i64.const 0
      i64.store offset=32 align=4
      local.get 0
      i32.const 80
      i32.add
      local.get 2
      i32.const 32
      i32.add
      local.get 0
      i32.const 36
      i32.add
      call $fn_415
    end
    local.get 2
    i32.const 80
    i32.add
    global.set 0)
  ;; Function 1347
  ;; Public source: skif::FilterResult::AutoSurface::AutoSurface(skif::Context const&, skif::LayerSpace<SkIRect> const&, skif::FilterResult::PixelBoundary, bool, SkSurfaceProps const*) | src/core/SkImageFilterTypes.cpp | match: likely
  (func $fn_1347 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 6
    global.set 0
    local.get 0
    i32.const 0
    i32.store8 offset=2692
    local.get 0
    i32.const 0
    i32.store8
    local.get 0
    local.get 2
    v128.load align=4
    v128.store offset=2696 align=4
    local.get 0
    local.get 3
    i32.store offset=2712
    block  ;; label = @1
      local.get 2
      i32.load offset=8
      local.get 2
      i32.load
      i32.le_s
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=12
      local.get 2
      i32.load offset=4
      i32.le_s
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 3
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.load offset=2700
          local.set 3
          local.get 0
          i32.load offset=2708
          local.set 7
          local.get 0
          i32.load offset=2696
          local.set 9
          local.get 0
          i32.load offset=2704
          local.set 10
          br 1 (;@2;)
        end
        local.get 0
        i32.const -2147483646
        local.get 0
        i32.load offset=2696
        local.tee 3
        local.get 3
        i32.const -2147483646
        i32.le_s
        select
        local.tee 8
        i32.const 1
        i32.sub
        local.tee 9
        i32.store offset=2696
        local.get 0
        i32.const -2147483646
        local.get 0
        i32.load offset=2700
        local.tee 3
        local.get 3
        i32.const -2147483646
        i32.le_s
        select
        local.tee 11
        i32.const 1
        i32.sub
        local.tee 3
        i32.store offset=2700
        local.get 0
        i32.const 2147483646
        local.get 0
        i32.load offset=2704
        local.tee 7
        local.get 7
        i32.const 2147483646
        i32.ge_s
        select
        local.tee 12
        i32.const 1
        i32.add
        local.tee 10
        i32.store offset=2704
        local.get 0
        i32.const 2147483646
        local.get 0
        i32.load offset=2708
        local.tee 7
        local.get 7
        i32.const 2147483646
        i32.ge_s
        select
        local.tee 13
        i32.const 1
        i32.add
        local.tee 7
        i32.store offset=2708
        local.get 8
        local.get 2
        i32.load
        i32.gt_s
        br_if 1 (;@1;)
        local.get 12
        local.get 2
        i32.load offset=8
        i32.lt_s
        br_if 1 (;@1;)
        local.get 11
        local.get 2
        i32.load offset=4
        i32.gt_s
        br_if 1 (;@1;)
        local.get 13
        local.get 2
        i32.load offset=12
        i32.lt_s
        br_if 1 (;@1;)
      end
      local.get 1
      i32.load
      local.set 8
      local.get 6
      local.get 10
      local.get 9
      i32.sub
      i64.extend_i32_u
      local.get 7
      local.get 3
      i32.sub
      i64.extend_i32_u
      i64.const 32
      i64.shl
      i64.or
      i64.store offset=24
      local.get 1
      i32.load offset=308
      local.tee 3
      if  ;; label = @2
        local.get 3
        i32.const 1
        i32.atomic.rmw.add
        drop
      end
      local.get 6
      local.get 3
      i32.store offset=20
      local.get 8
      i32.load
      i32.load offset=12
      local.set 3
      local.get 6
      local.get 6
      i64.load offset=24
      i64.store offset=8
      local.get 6
      i32.const 32
      i32.add
      local.get 8
      local.get 6
      i32.const 8
      i32.add
      local.get 6
      i32.const 20
      i32.add
      local.get 5
      local.get 3
      call_indirect (type 9)
      local.get 6
      i32.load offset=32
      local.set 3
      local.get 6
      i32.const 0
      i32.store offset=32
      block  ;; label = @2
        local.get 6
        i32.load offset=20
        local.tee 5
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
      local.get 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=312
      local.tee 5
      if  ;; label = @2
        local.get 5
        local.get 5
        i32.load offset=8
        i32.const 1
        i32.add
        i32.store offset=8
      end
      local.get 0
      i32.load8_u offset=2692
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 0
        call $fn_542
        drop
        local.get 0
        i32.const 0
        i32.store8 offset=2692
      end
      local.get 6
      local.get 3
      i32.store offset=32
      local.get 0
      local.get 6
      i32.const 32
      i32.add
      call $fn_1208
      local.set 3
      block  ;; label = @2
        local.get 6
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
      local.get 0
      i32.const 1
      i32.store8 offset=2692
      local.get 3
      i32.const 0
      local.get 0
      i32.load offset=2696
      i32.sub
      f32.convert_i32_s
      i32.const 0
      local.get 0
      i32.load offset=2700
      i32.sub
      f32.convert_i32_s
      call $fn_783
      local.get 3
      i32.const 361712
      i32.const 1
      call $fn_907
      block  ;; label = @2
        local.get 0
        i32.load offset=2712
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 6
          local.get 2
          v128.load align=4
          f32x4.convert_i32x4_s
          v128.store offset=32
          br 1 (;@2;)
        end
        local.get 6
        local.get 0
        i32.const 2696
        i32.add
        v128.load align=4
        f32x4.convert_i32x4_s
        v128.store offset=32
      end
      local.get 3
      local.get 6
      i32.const 32
      i32.add
      i32.const 1
      i32.const 0
      call $fn_1342
      local.get 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      local.get 1
      i32.const 68
      i32.add
      call $fn_2020
    end
    local.get 6
    i32.const 48
    i32.add
    global.set 0
    local.get 0)
  ;; Function 1348
  (func $fn_1348 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 f32 f32 f32 f32 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 4
    global.set 0
    local.get 0
    i64.const 0
    i64.store offset=4 align=4
    local.get 0
    local.get 1
    i32.store
    local.get 0
    i32.const 12
    i32.add
    local.tee 5
    local.tee 1
    i64.const 0
    i64.store offset=4 align=4
    local.get 1
    i32.const 0
    i32.store
    local.get 1
    i64.const 0
    i64.store offset=12 align=4
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=32 align=4
    local.get 0
    i32.const 48
    i32.add
    call $fn_728
    drop
    local.get 0
    i32.const 0
    i32.store8 offset=136
    local.get 0
    i32.const 0
    i32.store8 offset=96
    local.get 0
    i32.const 140
    i32.add
    call $fn_1390
    local.set 1
    local.get 0
    i32.const 0
    i32.store8 offset=196
    local.get 0
    i32.load
    local.get 0
    i32.const 4
    i32.add
    local.tee 3
    call $fn_1509
    i32.eqz
    if  ;; label = @1
      local.get 3
      local.get 0
      i32.load
      i32.const 8
      i32.add
      i32.const 0
      i32.const 0
      call $fn_628
    end
    local.get 4
    local.get 0
    i32.load
    local.tee 6
    i32.load offset=328
    local.tee 3
    local.get 3
    i32.load offset=16
    i32.add
    local.tee 3
    i32.const 0
    i32.const 20
    local.get 3
    i32.load8_u offset=40
    select
    i32.add
    local.tee 3
    i64.load offset=8 align=4
    local.tee 11
    i64.store offset=24
    local.get 4
    local.get 3
    i64.load align=4
    i64.store offset=16
    block (result i32)  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 11
          i32.wrap_i64
          i32.const 8192
          i32.ge_s
          if  ;; label = @4
            local.get 0
            i32.const 1
            i32.store8 offset=197
            br 1 (;@3;)
          end
          local.get 0
          local.get 4
          i32.load offset=28
          local.tee 3
          i32.const 8191
          i32.gt_s
          i32.store8 offset=197
          local.get 3
          i32.const 8192
          i32.lt_s
          br_if 1 (;@2;)
        end
        local.get 0
        i32.const 32
        i32.add
        local.set 3
        block  ;; label = @3
          block  ;; label = @4
            local.get 2
            if  ;; label = @5
              local.get 4
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store align=8
              local.get 6
              i32.const 236
              i32.add
              local.get 4
              local.get 2
              call $fn_259
              drop
              local.get 4
              f32.load offset=8
              local.set 7
              local.get 4
              f32.load
              local.set 9
              local.get 4
              f32.load offset=4
              local.set 10
              local.get 0
              local.get 4
              f32.load offset=12
              f32.ceil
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
              i32.store offset=44
              local.get 0
              local.get 7
              f32.ceil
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
              i32.store offset=40
              local.get 0
              local.get 10
              f32.floor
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
              i32.store offset=36
              local.get 0
              local.get 9
              f32.floor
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
              i32.store offset=32
              local.get 3
              local.get 3
              local.get 4
              i32.const 16
              i32.add
              call $fn_248
              br_if 1 (;@4;)
              local.get 0
              i32.const 1
              i32.store16 offset=196
              br 3 (;@2;)
            end
            local.get 3
            local.get 4
            v128.load offset=16 align=8
            v128.store align=4
            br 1 (;@3;)
          end
          local.get 0
          local.get 0
          i32.load offset=40
          i32.const 8191
          i32.gt_s
          local.get 0
          i32.load offset=44
          i32.const 8191
          i32.gt_s
          i32.or
          local.tee 2
          i32.store8 offset=197
          local.get 2
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 0
        i32.load
        local.set 2
        local.get 0
        i32.load offset=36
        local.set 3
        local.get 0
        i32.load offset=32
        i32.const 8191
        i32.sub
        br 1 (;@1;)
      end
      local.get 0
      local.get 0
      i64.load offset=4 align=4
      i64.store offset=52 align=4
      local.get 0
      i32.const 60
      i32.add
      local.get 5
      call $fn_360
      local.get 0
      local.get 0
      i64.load offset=24 align=4
      i64.store offset=72 align=4
      local.get 0
      local.get 0
      i32.load
      local.tee 2
      i32.const 236
      i32.add
      i32.store offset=84
      local.get 2
      i32.load offset=328
      local.tee 1
      local.get 1
      i32.load offset=16
      i32.add
      local.set 1
      i32.const 0
      local.set 3
      i32.const 0
    end
    local.set 5
    local.get 0
    local.get 3
    i32.store offset=192
    local.get 0
    local.get 5
    i32.store offset=188
    local.get 0
    local.get 1
    i32.store offset=88
    local.get 0
    local.get 2
    i32.const 28
    i32.add
    i32.store offset=92
    local.get 4
    i32.const 32
    i32.add
    global.set 0
    local.get 0)
  ;; Function 1349
  ;; Public source: SkDevice::setGlobalCTM(SkM44 const&) | src/core/SkDevice.cpp | match: close
  ;; Direct callers in the API: pencil_canvas_reset_matrix
  (func $fn_1349 (type 2) (param i32 i32)
    local.get 0
    local.get 1
    v128.load align=4
    v128.store offset=44 align=4
    local.get 0
    local.get 1
    v128.load offset=48 align=4
    v128.store offset=92 align=4
    local.get 0
    local.get 1
    v128.load offset=32 align=4
    v128.store offset=76 align=4
    local.get 0
    local.get 1
    v128.load offset=16 align=4
    v128.store offset=60 align=4
    local.get 0
    i32.const 44
    i32.add
    local.tee 1
    call $fn_2680
    local.get 1
    local.get 0
    i32.const 172
    i32.add
    local.get 1
    call $fn_700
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
    f32.store offset=236)
  ;; Function 1350
  (func $fn_1350 (type 0) (param i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    global.set 0
    i32.const 64
    call $allocate_or_abort_207
    local.get 1
    i32.const 0
    i32.store offset=8
    local.get 1
    i32.const 0
    i32.store16 offset=6
    local.get 1
    i32.const 0
    i32.store16 offset=14 align=1
    local.get 1
    i32.const 8
    i32.add
    i32.const 1
    local.get 1
    i32.const 6
    i32.add
    call $fn_582
    local.tee 2
    i32.const 937488
    i32.store
    local.get 2
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=40 align=8
    local.get 2
    i32.const 3
    i32.store offset=56
    local.get 0
    local.get 2
    i32.store
    block  ;; label = @1
      local.get 1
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
    local.get 1
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 1351
  ;; Public source: GrStyledShape::writeUnstyledKey(unsigned int*) const | src/gpu/ganesh/geometry/GrStyledShape.cpp | match: exact
  (func $fn_1351 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=176
      local.tee 2
      if  ;; label = @2
        local.get 2
        i32.const 2
        i32.shl
        local.tee 2
        i32.eqz
        br_if 1 (;@1;)
        local.get 1
        local.get 0
        i32.load offset=136
        local.get 2
        memory.copy
        br 1 (;@1;)
      end
      local.get 1
      local.get 0
      i32.load8_u offset=52
      local.tee 2
      i32.const 2
      i32.shl
      local.get 0
      i32.const 4
      i32.const 55
      local.get 2
      i32.const 4
      i32.eq
      select
      i32.add
      i32.load8_u
      i32.or
      local.get 0
      i32.load8_u offset=53
      i32.const 5
      i32.shl
      i32.or
      local.get 0
      i32.load8_u offset=54
      i32.const 8
      i32.shl
      i32.or
      i32.store
      local.get 1
      i32.const 4
      i32.add
      local.set 2
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 0
                  i32.load8_u offset=52
                  i32.const 1
                  i32.sub
                  br_table 1 (;@6;) 2 (;@5;) 3 (;@4;) 0 (;@7;) 4 (;@3;) 5 (;@2;) 6 (;@1;)
                end
                local.get 3
                i32.const 24
                i32.add
                local.tee 4
                local.get 0
                i32.load
                i64.load offset=52 align=4
                i64.store align=4
                block  ;; label = @7
                  local.get 3
                  i32.load offset=28
                  local.tee 5
                  i32.const 10
                  i32.gt_s
                  br_if 0 (;@7;)
                  local.get 4
                  local.get 0
                  i32.load
                  i64.load offset=36 align=4
                  i64.store align=4
                  local.get 3
                  i32.load offset=28
                  local.set 6
                  local.get 4
                  local.get 0
                  i32.load
                  i64.load offset=44 align=4
                  i64.store align=4
                  local.get 3
                  i32.load offset=28
                  local.get 6
                  i32.const 1
                  i32.shl
                  local.get 5
                  i32.const 3
                  i32.add
                  i32.const 2
                  i32.shr_s
                  i32.add
                  i32.add
                  i32.const 1
                  i32.add
                  i32.const 0
                  i32.lt_s
                  br_if 0 (;@7;)
                  local.get 4
                  local.get 0
                  i32.load
                  i64.load offset=52 align=4
                  i64.store align=4
                  local.get 3
                  local.get 0
                  i32.load
                  i64.load offset=36 align=4
                  i64.store offset=16 align=4
                  local.get 3
                  local.get 0
                  i32.load
                  i64.load offset=44 align=4
                  i64.store offset=8 align=4
                  local.get 1
                  local.get 3
                  i32.load offset=28
                  local.tee 0
                  i32.store offset=4
                  local.get 1
                  i32.const 8
                  i32.add
                  local.set 1
                  local.get 0
                  if  ;; label = @8
                    local.get 1
                    local.get 3
                    i32.load offset=24
                    local.get 0
                    memory.copy
                  end
                  local.get 0
                  i32.const 3
                  i32.add
                  i32.const -4
                  i32.and
                  local.tee 2
                  local.get 0
                  i32.sub
                  local.tee 4
                  if  ;; label = @8
                    local.get 0
                    local.get 1
                    i32.add
                    i32.const 222
                    local.get 4
                    memory.fill
                  end
                  local.get 1
                  local.get 2
                  i32.add
                  local.set 0
                  local.get 3
                  i32.load offset=20
                  i32.const 3
                  i32.shl
                  local.tee 1
                  if  ;; label = @8
                    local.get 0
                    local.get 3
                    i32.load offset=16
                    local.get 1
                    memory.copy
                  end
                  local.get 3
                  i32.load offset=12
                  i32.const 2
                  i32.shl
                  local.tee 2
                  i32.eqz
                  br_if 6 (;@1;)
                  local.get 2
                  i32.eqz
                  br_if 6 (;@1;)
                  local.get 0
                  local.get 1
                  i32.add
                  local.get 3
                  i32.load offset=8
                  local.get 2
                  memory.copy
                  br 6 (;@1;)
                end
                local.get 2
                local.get 0
                i64.load offset=112
                i64.store align=4
                br 5 (;@1;)
              end
              local.get 2
              local.get 0
              i64.load
              i64.store align=4
              br 4 (;@1;)
            end
            local.get 2
            local.get 0
            v128.load align=4
            v128.store align=4
            br 3 (;@1;)
          end
          local.get 2
          local.get 0
          v128.load align=1
          v128.store align=1
          local.get 2
          local.get 0
          v128.load offset=32 align=1
          v128.store offset=32 align=1
          local.get 2
          local.get 0
          v128.load offset=16 align=1
          v128.store offset=16 align=1
          br 2 (;@1;)
        end
        local.get 2
        local.get 0
        v128.load align=4
        v128.store align=4
        local.get 2
        local.get 0
        i64.load offset=16 align=4
        i64.store offset=16 align=4
        local.get 1
        local.get 0
        i32.load8_u offset=24
        i32.store offset=28
        br 1 (;@1;)
      end
      local.get 2
      local.get 0
      v128.load align=4
      v128.store align=4
    end
    local.get 3
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 1352
  (func $fn_1352 (type 0) (param i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=4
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
    call $via_contour_measure_iter_dispose_5255
    drop)
  ;; Function 1353
  (func $fn_1353 (type 108) (param i32 i32 i32 f32) (result i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 0
    local.get 1
    local.get 2
    local.get 3
    call $via_contour_measure_iter_make_5256
    local.tee 0
    i32.const 0
    i32.store offset=4
    local.get 4
    i32.const 12
    i32.add
    local.get 0
    call $via_contour_measure_iter_next_3351
    local.get 4
    i32.load offset=12
    local.set 2
    local.get 4
    i32.const 0
    i32.store offset=12
    local.get 0
    i32.load offset=4
    local.set 1
    local.get 0
    local.get 2
    i32.store offset=4
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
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
      local.get 4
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
    local.get 4
    i32.const 16
    i32.add
    global.set 0
    local.get 0)
  ;; Function 1354
  ;; Public source: ActiveEdge::intersect(SkPoint const&, SkPoint const&, unsigned short, unsigned short) const | src/utils/SkPolyUtils.cpp | match: exact
  (func $fn_1354 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load16_u offset=16
      local.tee 19
      local.get 3
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      i32.load16_u offset=18
      local.tee 20
      local.get 4
      i32.eq
      br_if 0 (;@1;)
      local.get 4
      local.get 19
      i32.eq
      br_if 0 (;@1;)
      local.get 3
      local.get 20
      i32.eq
      br_if 0 (;@1;)
      local.get 1
      f32.load offset=4
      local.tee 7
      local.get 2
      f32.load offset=4
      local.tee 11
      f32.add
      local.set 16
      local.get 1
      f32.load
      local.tee 5
      local.get 2
      f32.load
      local.tee 12
      f32.add
      local.set 8
      local.get 0
      f32.load offset=4
      local.tee 9
      local.get 0
      f32.load offset=12
      local.tee 13
      f32.add
      local.set 17
      local.get 0
      f32.load
      local.tee 6
      local.get 0
      f32.load offset=8
      local.tee 14
      f32.add
      local.set 10
      local.get 5
      local.get 6
      f32.gt
      if  ;; label = @2
        i32.const 0
        i32.const 1
        i32.const -1
        local.get 14
        local.get 7
        local.get 9
        f32.sub
        f32.mul
        local.get 13
        local.get 5
        local.get 6
        f32.sub
        f32.mul
        f32.sub
        local.tee 15
        f32.const 0x0p+0 (;=0;)
        f32.gt
        select
        local.get 15
        f32.abs
        f32.const 0x1p-24 (;=5.96046e-08;)
        f32.le
        select
        local.set 0
        local.get 8
        local.get 10
        f32.lt
        if  ;; label = @3
          i32.const 0
          i32.const 1
          i32.const -1
          local.get 14
          local.get 16
          local.get 9
          f32.sub
          f32.mul
          local.get 13
          local.get 8
          local.get 6
          f32.sub
          f32.mul
          f32.sub
          local.tee 5
          f32.const 0x0p+0 (;=0;)
          f32.gt
          select
          local.get 5
          f32.abs
          f32.const 0x1p-24 (;=5.96046e-08;)
          f32.le
          select
          local.get 0
          i32.mul
          i32.const 31
          i32.shr_u
          return
        end
        local.get 0
        i32.const 0
        i32.const 1
        i32.const -1
        local.get 12
        local.get 17
        local.get 7
        f32.sub
        f32.mul
        local.get 10
        local.get 5
        f32.sub
        local.get 11
        f32.mul
        f32.sub
        local.tee 5
        f32.const 0x0p+0 (;=0;)
        f32.gt
        select
        local.get 5
        f32.abs
        f32.const 0x1p-24 (;=5.96046e-08;)
        f32.le
        select
        i32.mul
        i32.const 0
        i32.gt_s
        return
      end
      i32.const 0
      i32.const 1
      i32.const -1
      local.get 12
      local.get 9
      local.get 7
      f32.sub
      f32.mul
      local.get 6
      local.get 5
      f32.sub
      local.get 11
      f32.mul
      f32.sub
      local.tee 15
      f32.const 0x0p+0 (;=0;)
      f32.gt
      select
      local.get 15
      f32.abs
      f32.const 0x1p-24 (;=5.96046e-08;)
      f32.le
      select
      local.set 0
      local.get 8
      local.get 10
      f32.gt
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.const 1
        i32.const -1
        local.get 12
        local.get 17
        local.get 7
        f32.sub
        f32.mul
        local.get 10
        local.get 5
        f32.sub
        local.get 11
        f32.mul
        f32.sub
        local.tee 5
        f32.const 0x0p+0 (;=0;)
        f32.gt
        select
        local.get 5
        f32.abs
        f32.const 0x1p-24 (;=5.96046e-08;)
        f32.le
        select
        i32.mul
        i32.const 31
        i32.shr_u
        return
      end
      i32.const 0
      i32.const 1
      i32.const -1
      local.get 14
      local.get 16
      local.get 9
      f32.sub
      f32.mul
      local.get 13
      local.get 8
      local.get 6
      f32.sub
      f32.mul
      f32.sub
      local.tee 5
      f32.const 0x0p+0 (;=0;)
      f32.gt
      select
      local.get 5
      f32.abs
      f32.const 0x1p-24 (;=5.96046e-08;)
      f32.le
      select
      local.get 0
      i32.mul
      i32.const 0
      i32.gt_s
      local.set 18
    end
    local.get 18)
  ;; Function 1355
  ;; Public source: skia_private::THashTable<int, int, skia_private::THashSet<int, SkGoodHash>::Traits>::resize(int) | modules/skparagraph/src/OneLineShaper.cpp (shared by several files) | match: exact
  (func $fn_1355 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    local.get 0
    i32.const 0
    i32.store
    local.get 0
    i32.load offset=4
    local.set 11
    local.get 0
    local.get 1
    i32.store offset=4
    local.get 0
    i32.load offset=8
    local.set 7
    i32.const -1
    local.get 1
    i32.const 3
    i32.shl
    local.tee 8
    i32.const 4
    i32.or
    local.get 1
    i32.const 536870911
    i32.gt_u
    select
    call $allocate_or_abort_207
    local.tee 3
    local.get 1
    i32.store
    local.get 3
    i32.const 4
    i32.add
    local.set 3
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      local.set 2
      local.get 1
      i32.const 7
      i32.and
      local.tee 5
      if  ;; label = @2
        loop  ;; label = @3
          local.get 2
          i32.const 0
          i32.store
          local.get 2
          i32.const 8
          i32.add
          local.set 2
          local.get 4
          i32.const 1
          i32.add
          local.tee 4
          local.get 5
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 1
      i32.const 1
      i32.sub
      i32.const 536870911
      i32.and
      i32.const 7
      i32.lt_u
      br_if 0 (;@1;)
      local.get 3
      local.get 8
      i32.add
      local.set 5
      loop  ;; label = @2
        local.get 2
        i32.const 0
        i32.store offset=56
        local.get 2
        i32.const 0
        i32.store offset=48
        local.get 2
        i32.const 0
        i32.store offset=40
        local.get 2
        i32.const 0
        i32.store offset=32
        local.get 2
        i32.const 0
        i32.store offset=24
        local.get 2
        i32.const 0
        i32.store offset=16
        local.get 2
        i32.const 0
        i32.store offset=8
        local.get 2
        i32.const 0
        i32.store
        local.get 2
        i32.const -64
        i32.sub
        local.tee 2
        local.get 5
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 0
    local.get 3
    i32.store offset=8
    local.get 11
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 1
      i32.const 1
      i32.sub
      local.set 8
      loop  ;; label = @2
        block  ;; label = @3
          local.get 7
          local.get 12
          i32.const 3
          i32.shl
          i32.add
          local.tee 2
          i32.load
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          i32.const 1
          local.get 2
          i32.load offset=4
          local.tee 9
          i32.const 16
          i32.shr_u
          local.get 9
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
          local.tee 10
          local.get 8
          i32.and
          local.set 2
          i32.const 0
          local.set 4
          loop  ;; label = @4
            local.get 3
            local.get 2
            i32.const 3
            i32.shl
            i32.add
            local.tee 6
            i32.load
            local.tee 5
            i32.eqz
            if  ;; label = @5
              local.get 6
              local.get 10
              i32.store
              local.get 6
              local.get 9
              i32.store offset=4
              local.get 0
              local.get 13
              i32.const 1
              i32.add
              local.tee 13
              i32.store
              br 2 (;@3;)
            end
            block  ;; label = @5
              local.get 5
              local.get 10
              i32.ne
              br_if 0 (;@5;)
              local.get 9
              local.get 6
              i32.load offset=4
              i32.ne
              br_if 0 (;@5;)
              local.get 6
              local.get 10
              i32.store
              br 2 (;@3;)
            end
            local.get 2
            local.get 1
            i32.const 0
            local.get 2
            i32.const 0
            i32.le_s
            select
            i32.add
            i32.const 1
            i32.sub
            local.set 2
            local.get 4
            i32.const 1
            i32.add
            local.tee 4
            local.get 1
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 12
        i32.const 1
        i32.add
        local.tee 12
        local.get 11
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 7
    if  ;; label = @1
      block  ;; label = @2
        local.get 7
        i32.const 4
        i32.sub
        local.tee 9
        i32.load
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 7
        local.get 0
        i32.const 3
        i32.shl
        i32.add
        local.set 2
        local.get 0
        i32.const 1
        i32.sub
        i32.const 536870911
        i32.and
        local.tee 0
        i32.const 3
        i32.ge_u
        if  ;; label = @3
          local.get 2
          i32.const 32
          i32.sub
          local.set 10
          local.get 2
          i32.const 24
          i32.sub
          local.set 11
          local.get 2
          i32.const 16
          i32.sub
          local.set 12
          local.get 2
          i32.const 8
          i32.sub
          local.set 8
          local.get 2
          local.get 0
          i32.const 1
          i32.add
          local.tee 5
          i32.const 1073741820
          i32.and
          local.tee 6
          i32.const 3
          i32.shl
          i32.sub
          local.set 2
          i32.const 0
          local.set 4
          loop  ;; label = @4
            local.get 10
            local.get 4
            i32.const 3
            i32.shl
            local.tee 0
            i32.sub
            local.tee 13
            local.get 11
            local.get 0
            i32.sub
            local.tee 3
            local.get 12
            local.get 0
            i32.sub
            local.tee 1
            local.get 8
            local.get 0
            i32.sub
            local.tee 0
            v128.load32_zero
            v128.load32_lane 1
            v128.load32_lane 2
            v128.load32_lane 3
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            i32x4.ne
            local.tee 14
            i32x4.extract_lane 0
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 0
              i32.const 0
              i32.store
            end
            local.get 14
            i32x4.extract_lane 1
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 1
              i32.const 0
              i32.store
            end
            local.get 14
            i32x4.extract_lane 2
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 3
              i32.const 0
              i32.store
            end
            local.get 14
            i32x4.extract_lane 3
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 13
              i32.const 0
              i32.store
            end
            local.get 4
            i32.const 4
            i32.add
            local.tee 4
            local.get 6
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 5
          local.get 6
          i32.eq
          br_if 1 (;@2;)
        end
        loop  ;; label = @3
          local.get 2
          i32.const 8
          i32.sub
          local.tee 2
          i32.load
          if  ;; label = @4
            local.get 2
            i32.const 0
            i32.store
          end
          local.get 2
          local.get 7
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 9
      call $free
    end)
  ;; Function 1356
  ;; Public source: SkSL::RP::Builder::push_clone_from_stack(SkSL::RP::SlotRange, int, int) | src/sksl/codegen/SkSLRasterPipelineBuilder.cpp | match: exact
  (func $fn_1356 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 4
    global.set 0
    local.get 3
    local.get 1
    i32.load
    i32.sub
    local.set 7
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=4
        local.tee 3
        i32.const 0
        i32.le_s
        if  ;; label = @3
          local.get 0
          i32.load offset=20
          local.set 3
          br 1 (;@2;)
        end
        local.get 0
        i32.load
        local.get 3
        i32.const 5
        i32.shl
        i32.add
        local.tee 5
        i32.const 4
        i32.sub
        i32.load
        local.tee 6
        local.get 0
        i32.load offset=20
        local.tee 3
        i32.ne
        br_if 0 (;@2;)
        local.get 5
        i32.const 32
        i32.sub
        i32.load
        i32.const 535
        i32.ne
        if  ;; label = @3
          local.get 6
          local.set 3
          br 1 (;@2;)
        end
        local.get 2
        local.get 5
        i32.const 16
        i32.sub
        i32.load
        i32.ne
        if  ;; label = @3
          local.get 6
          local.set 3
          br 1 (;@2;)
        end
        local.get 6
        local.set 3
        local.get 5
        i32.const 12
        i32.sub
        i32.load
        local.get 5
        i32.const 20
        i32.sub
        local.tee 6
        i32.load
        local.tee 5
        i32.sub
        local.get 7
        i32.ne
        br_if 0 (;@2;)
        local.get 6
        local.get 1
        i32.load offset=4
        local.get 5
        i32.add
        i32.store
        br 1 (;@1;)
      end
      local.get 1
      i32.load offset=4
      local.set 1
      local.get 4
      local.get 3
      i32.store offset=28
      local.get 4
      i32.const 0
      i32.store offset=24
      local.get 4
      local.get 7
      i32.store offset=20
      local.get 4
      local.get 2
      i32.store offset=16
      local.get 4
      local.get 1
      i32.store offset=12
      local.get 4
      i32.const -1
      i32.store offset=8
      local.get 4
      i64.const -4294966761
      i64.store align=4
      local.get 0
      local.get 4
      call $fn_337
    end
    local.get 4
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 1357
  ;; Public source: SkSL::RP::Builder::push_slots_or_immutable(SkSL::RP::SlotRange, SkSL::RP::BuilderOp) | src/sksl/codegen/SkSLRasterPipelineBuilder.cpp | match: exact
  (func $fn_1357 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=4
      local.tee 5
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      i32.load
      local.get 5
      i32.const 5
      i32.shl
      i32.add
      local.tee 4
      i32.const 4
      i32.sub
      i32.load
      local.get 0
      i32.load offset=20
      i32.ne
      br_if 0 (;@1;)
      local.get 4
      i32.const 32
      i32.sub
      i32.load
      local.get 2
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      i32.load
      local.get 4
      i32.const 20
      i32.sub
      local.tee 6
      i32.load
      local.tee 7
      local.get 4
      i32.const 28
      i32.sub
      i32.load
      i32.add
      i32.ne
      br_if 0 (;@1;)
      local.get 6
      local.get 1
      i32.load offset=4
      local.get 7
      i32.add
      i32.store
      local.get 1
      i32.const 0
      i32.store offset=4
    end
    local.get 1
    i32.load offset=4
    local.tee 4
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 1
      i32.load
      local.set 1
      local.get 3
      i32.const 0
      i32.store offset=24
      local.get 3
      i64.const 0
      i64.store offset=16 align=4
      local.get 3
      local.get 4
      i32.store offset=12
      local.get 3
      i32.const -1
      i32.store offset=8
      local.get 3
      local.get 1
      i32.store offset=4
      local.get 3
      local.get 2
      i32.store
      local.get 3
      local.get 0
      i32.load offset=20
      i32.store offset=28
      local.get 0
      local.get 3
      call $fn_337
      local.get 0
      i32.load offset=4
      local.set 5
    end
    block  ;; label = @1
      local.get 5
      i32.const 3
      i32.lt_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=20
      local.tee 2
      local.get 0
      i32.load
      local.get 5
      i32.const 5
      i32.shl
      i32.add
      local.tee 1
      i32.const 4
      i32.sub
      i32.load
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      i32.const 32
      i32.sub
      local.tee 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const 36
      i32.sub
      i32.load
      local.get 2
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      i32.const -64
      i32.add
      local.tee 6
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const 68
      i32.sub
      i32.load
      local.get 2
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      i32.const 96
      i32.sub
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      i32.load
      i32.const 540
      i32.ne
      br_if 0 (;@1;)
      local.get 6
      i32.load
      i32.const 551
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      i32.const 20
      i32.sub
      i32.load
      local.tee 4
      local.get 1
      i32.const 52
      i32.sub
      i32.load
      i32.ne
      br_if 0 (;@1;)
      local.get 2
      i32.load
      i32.const -2
      i32.and
      i32.const 544
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      i32.const 92
      i32.sub
      i32.load
      local.get 1
      i32.const 28
      i32.sub
      i32.load
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      i32.const 84
      i32.sub
      i32.load
      local.get 4
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      local.get 5
      i32.const 2
      i32.sub
      i32.store offset=4
    end
    local.get 3
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 1358
  ;; Public source: SkSL::InlineCandidateAnalyzer::visitStatement(std::__2::unique_ptr<SkSL::Statement, std::__2::default_delete<SkSL::Statement>>*, bool) | src/sksl/SkSLInliner.cpp | match: exact
  (func $fn_1358 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 12
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load
        local.tee 3
        if  ;; label = @3
          block  ;; label = @4
            block (result i32)  ;; label = @5
              local.get 0
              i32.const 4
              i32.add
              local.set 10
              local.get 12
              i32.const 12
              i32.add
              local.tee 8
              i32.const 0
              i32.store
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 3
                    i32.eqz
                    br_if 0 (;@8;)
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 3
                          i32.load offset=8
                          i32.const 12
                          i32.sub
                          br_table 0 (;@11;) 3 (;@8;) 3 (;@8;) 3 (;@8;) 3 (;@8;) 3 (;@8;) 1 (;@10;) 3 (;@8;)
                        end
                        local.get 3
                        i32.load offset=12
                        local.tee 7
                        i32.eqz
                        br_if 2 (;@8;)
                        local.get 0
                        i32.load offset=8
                        local.tee 3
                        local.get 0
                        i32.load offset=12
                        local.tee 4
                        i32.lt_u
                        if  ;; label = @11
                          local.get 3
                          local.get 7
                          i32.store
                          local.get 0
                          local.get 3
                          i32.const 4
                          i32.add
                          i32.store offset=8
                          br 2 (;@9;)
                        end
                        local.get 3
                        local.get 0
                        i32.load offset=4
                        local.tee 3
                        i32.sub
                        local.tee 6
                        i32.const 2
                        i32.shr_s
                        local.tee 13
                        i32.const 1
                        i32.add
                        local.tee 5
                        i32.const 1073741824
                        i32.ge_u
                        br_if 3 (;@7;)
                        local.get 6
                        i32.const 1073741823
                        local.get 4
                        local.get 3
                        i32.sub
                        local.tee 4
                        i32.const 1
                        i32.shr_s
                        local.tee 11
                        local.get 5
                        local.get 5
                        local.get 11
                        i32.lt_u
                        select
                        local.get 4
                        i32.const 2147483644
                        i32.ge_u
                        select
                        local.tee 5
                        if (result i32)  ;; label = @11
                          local.get 5
                          i32.const 1073741824
                          i32.ge_u
                          br_if 5 (;@6;)
                          local.get 5
                          i32.const 2
                          i32.shl
                          call $allocate_or_abort_207
                        else
                          i32.const 0
                        end
                        local.tee 11
                        i32.add
                        local.tee 4
                        local.get 7
                        i32.store
                        local.get 4
                        local.get 13
                        i32.const 2
                        i32.shl
                        i32.sub
                        local.set 7
                        local.get 6
                        if  ;; label = @11
                          local.get 7
                          local.get 3
                          local.get 6
                          memory.copy
                        end
                        local.get 0
                        local.get 11
                        local.get 5
                        i32.const 2
                        i32.shl
                        i32.add
                        i32.store offset=12
                        local.get 0
                        local.get 4
                        i32.const 4
                        i32.add
                        local.tee 6
                        i32.store offset=8
                        local.get 0
                        local.get 7
                        i32.store offset=4
                        local.get 3
                        if  ;; label = @11
                          local.get 3
                          call $free
                        end
                        local.get 0
                        local.get 6
                        i32.store offset=8
                        br 1 (;@9;)
                      end
                      local.get 3
                      i32.load offset=24
                      local.tee 7
                      i32.eqz
                      br_if 1 (;@8;)
                      block  ;; label = @10
                        local.get 0
                        i32.load offset=8
                        local.tee 3
                        local.get 0
                        i32.load offset=12
                        local.tee 4
                        i32.lt_u
                        if  ;; label = @11
                          local.get 3
                          local.get 7
                          i32.store
                          local.get 3
                          i32.const 4
                          i32.add
                          local.set 6
                          br 1 (;@10;)
                        end
                        local.get 3
                        local.get 0
                        i32.load offset=4
                        local.tee 3
                        i32.sub
                        local.tee 6
                        i32.const 2
                        i32.shr_s
                        local.tee 13
                        i32.const 1
                        i32.add
                        local.tee 5
                        i32.const 1073741824
                        i32.ge_u
                        br_if 3 (;@7;)
                        local.get 6
                        i32.const 1073741823
                        local.get 4
                        local.get 3
                        i32.sub
                        local.tee 4
                        i32.const 1
                        i32.shr_s
                        local.tee 11
                        local.get 5
                        local.get 5
                        local.get 11
                        i32.lt_u
                        select
                        local.get 4
                        i32.const 2147483644
                        i32.ge_u
                        select
                        local.tee 5
                        if (result i32)  ;; label = @11
                          local.get 5
                          i32.const 1073741824
                          i32.ge_u
                          br_if 5 (;@6;)
                          local.get 5
                          i32.const 2
                          i32.shl
                          call $allocate_or_abort_207
                        else
                          i32.const 0
                        end
                        local.tee 11
                        i32.add
                        local.tee 4
                        local.get 7
                        i32.store
                        local.get 4
                        local.get 13
                        i32.const 2
                        i32.shl
                        i32.sub
                        local.set 7
                        local.get 6
                        if  ;; label = @11
                          local.get 7
                          local.get 3
                          local.get 6
                          memory.copy
                        end
                        local.get 0
                        local.get 11
                        local.get 5
                        i32.const 2
                        i32.shl
                        i32.add
                        i32.store offset=12
                        local.get 0
                        local.get 4
                        i32.const 4
                        i32.add
                        local.tee 6
                        i32.store offset=8
                        local.get 0
                        local.get 7
                        i32.store offset=4
                        local.get 3
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 3
                        call $free
                      end
                      local.get 0
                      local.get 6
                      i32.store offset=8
                    end
                    local.get 8
                    local.get 10
                    i32.store
                  end
                  local.get 8
                  br 2 (;@5;)
                end
                call $fn_225
                unreachable
              end
              call $fn_237
              unreachable
            end
            local.tee 7
            i32.load
            if  ;; label = @5
              local.get 0
              i32.load offset=4
              i32.load
              local.tee 3
              local.get 0
              i32.load offset=8
              i32.const 4
              i32.sub
              i32.load
              local.tee 6
              local.get 6
              i32.load offset=24
              local.get 3
              i32.load offset=24
              i32.gt_u
              local.tee 5
              select
              local.tee 8
              i32.load offset=28
              local.tee 10
              i32.const 0
              i32.le_s
              if (result i32)  ;; label = @6
                i32.const 0
              else
                local.get 8
                i32.load offset=32
                local.set 13
                local.get 6
                local.get 3
                local.get 5
                select
                local.set 8
                i32.const 0
                local.set 3
                loop  ;; label = @7
                  block  ;; label = @8
                    local.get 13
                    local.get 9
                    i32.const 20
                    i32.mul
                    i32.add
                    local.tee 4
                    i32.load
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 3
                    if  ;; label = @9
                      i32.const 1
                      local.set 3
                      br 1 (;@8;)
                    end
                    local.get 8
                    i32.load offset=28
                    local.tee 5
                    i32.const 0
                    i32.le_s
                    if  ;; label = @9
                      i32.const 0
                      local.set 3
                      br 1 (;@8;)
                    end
                    i32.const 1
                    local.get 4
                    i32.load offset=12
                    local.tee 3
                    local.get 3
                    i32.const 1
                    i32.le_u
                    select
                    local.tee 11
                    local.get 5
                    i32.const 1
                    i32.sub
                    i32.and
                    local.set 6
                    local.get 4
                    i64.load offset=4 align=4
                    local.tee 18
                    i64.const 32
                    i64.shr_u
                    local.tee 19
                    i32.wrap_i64
                    local.set 14
                    local.get 18
                    i32.wrap_i64
                    local.set 15
                    local.get 8
                    i32.load offset=32
                    local.set 16
                    i32.const 0
                    local.set 4
                    loop  ;; label = @9
                      local.get 16
                      local.get 6
                      i32.const 20
                      i32.mul
                      i32.add
                      local.tee 3
                      i32.load
                      local.tee 17
                      i32.eqz
                      if  ;; label = @10
                        i32.const 0
                        local.set 3
                        br 2 (;@8;)
                      end
                      block  ;; label = @10
                        local.get 11
                        local.get 17
                        i32.ne
                        br_if 0 (;@10;)
                        local.get 19
                        local.get 3
                        i64.load offset=4 align=4
                        local.tee 18
                        i64.const 32
                        i64.shr_u
                        i64.ne
                        br_if 0 (;@10;)
                        local.get 15
                        local.get 18
                        i32.wrap_i64
                        local.get 14
                        call $fn_219
                        br_if 0 (;@10;)
                        i32.const 1
                        local.set 3
                        br 2 (;@8;)
                      end
                      i32.const 0
                      local.set 3
                      local.get 6
                      local.get 5
                      i32.const 0
                      local.get 6
                      i32.const 0
                      i32.le_s
                      select
                      i32.add
                      i32.const 1
                      i32.sub
                      local.set 6
                      local.get 4
                      i32.const 1
                      i32.add
                      local.tee 4
                      local.get 5
                      i32.ne
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 9
                  i32.const 1
                  i32.add
                  local.tee 9
                  local.get 10
                  i32.ne
                  br_if 0 (;@7;)
                end
                local.get 3
              end
              br_if 1 (;@4;)
            end
            local.get 0
            i32.load offset=20
            local.tee 3
            local.get 0
            i32.load offset=16
            local.tee 5
            i32.sub
            local.tee 8
            i32.const 2
            i32.shr_s
            local.set 6
            local.get 2
            if  ;; label = @5
              block  ;; label = @6
                local.get 0
                i32.load offset=24
                local.tee 4
                local.get 3
                i32.gt_u
                if  ;; label = @7
                  local.get 3
                  local.get 1
                  i32.store
                  local.get 3
                  i32.const 4
                  i32.add
                  local.set 3
                  br 1 (;@6;)
                end
                local.get 6
                i32.const 1
                i32.add
                local.tee 3
                i32.const 1073741824
                i32.ge_u
                br_if 4 (;@2;)
                i32.const 1073741823
                local.get 4
                local.get 5
                i32.sub
                local.tee 4
                i32.const 1
                i32.shr_s
                local.tee 9
                local.get 3
                local.get 3
                local.get 9
                i32.lt_u
                select
                local.get 4
                i32.const 2147483644
                i32.ge_u
                select
                local.tee 3
                if (result i32)  ;; label = @7
                  local.get 3
                  i32.const 1073741824
                  i32.ge_u
                  br_if 6 (;@1;)
                  local.get 3
                  i32.const 2
                  i32.shl
                  call $allocate_or_abort_207
                else
                  i32.const 0
                end
                local.tee 10
                local.get 8
                i32.add
                local.tee 4
                local.get 1
                i32.store
                local.get 4
                local.get 6
                i32.const 2
                i32.shl
                i32.sub
                local.set 9
                local.get 8
                if  ;; label = @7
                  local.get 9
                  local.get 5
                  local.get 8
                  memory.copy
                end
                local.get 0
                local.get 10
                local.get 3
                i32.const 2
                i32.shl
                i32.add
                i32.store offset=24
                local.get 0
                local.get 4
                i32.const 4
                i32.add
                local.tee 3
                i32.store offset=20
                local.get 0
                local.get 9
                i32.store offset=16
                local.get 5
                i32.eqz
                br_if 0 (;@6;)
                local.get 5
                call $free
              end
              local.get 0
              local.get 3
              i32.store offset=20
            end
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                local.get 1
                                i32.load
                                local.tee 1
                                i32.load offset=8
                                i32.const 12
                                i32.sub
                                br_table 0 (;@14;) 9 (;@5;) 9 (;@5;) 9 (;@5;) 8 (;@6;) 1 (;@13;) 2 (;@12;) 3 (;@11;) 9 (;@5;) 4 (;@10;) 5 (;@9;) 7 (;@7;) 6 (;@8;) 7 (;@7;)
                              end
                              local.get 1
                              i32.load offset=28
                              local.tee 3
                              i32.eqz
                              br_if 8 (;@5;)
                              local.get 1
                              i32.load offset=24
                              local.tee 1
                              local.get 3
                              i32.const 2
                              i32.shl
                              i32.add
                              local.set 3
                              loop  ;; label = @14
                                local.get 0
                                local.get 1
                                local.get 2
                                call $fn_1358
                                local.get 1
                                i32.const 4
                                i32.add
                                local.tee 1
                                local.get 3
                                i32.ne
                                br_if 0 (;@14;)
                              end
                              br 8 (;@5;)
                            end
                            local.get 0
                            local.get 1
                            i32.const 12
                            i32.add
                            call $fn_1119
                            br 7 (;@5;)
                          end
                          local.get 7
                          i32.load
                          if  ;; label = @12
                            local.get 0
                            local.get 0
                            i32.load offset=8
                            i32.const 4
                            i32.sub
                            i32.store offset=8
                          end
                          local.get 0
                          local.get 1
                          i32.const 28
                          i32.add
                          i32.const 0
                          call $fn_1358
                          local.get 7
                          i32.load
                          if  ;; label = @12
                            local.get 12
                            local.get 1
                            i32.load offset=24
                            i32.store offset=8
                            block  ;; label = @13
                              local.get 0
                              i32.load offset=8
                              local.tee 2
                              local.get 0
                              i32.load offset=12
                              local.tee 4
                              i32.lt_u
                              if  ;; label = @14
                                local.get 2
                                local.get 12
                                i32.load offset=8
                                i32.store
                                local.get 0
                                local.get 2
                                i32.const 4
                                i32.add
                                i32.store offset=8
                                br 1 (;@13;)
                              end
                              block  ;; label = @14
                                local.get 2
                                local.get 0
                                i32.load offset=4
                                local.tee 2
                                i32.sub
                                local.tee 3
                                i32.const 2
                                i32.shr_s
                                local.tee 9
                                i32.const 1
                                i32.add
                                local.tee 5
                                i32.const 1073741824
                                i32.lt_u
                                if  ;; label = @15
                                  local.get 3
                                  i32.const 1073741823
                                  local.get 4
                                  local.get 2
                                  i32.sub
                                  local.tee 4
                                  i32.const 1
                                  i32.shr_s
                                  local.tee 10
                                  local.get 5
                                  local.get 5
                                  local.get 10
                                  i32.lt_u
                                  select
                                  local.get 4
                                  i32.const 2147483644
                                  i32.ge_u
                                  select
                                  local.tee 5
                                  if (result i32)  ;; label = @16
                                    local.get 5
                                    i32.const 1073741824
                                    i32.ge_u
                                    br_if 2 (;@14;)
                                    local.get 5
                                    i32.const 2
                                    i32.shl
                                    call $allocate_or_abort_207
                                  else
                                    i32.const 0
                                  end
                                  local.tee 10
                                  i32.add
                                  local.tee 4
                                  local.get 12
                                  i32.load offset=8
                                  i32.store
                                  local.get 4
                                  local.get 9
                                  i32.const 2
                                  i32.shl
                                  i32.sub
                                  local.set 9
                                  local.get 3
                                  if  ;; label = @16
                                    local.get 9
                                    local.get 2
                                    local.get 3
                                    memory.copy
                                  end
                                  local.get 0
                                  local.get 10
                                  local.get 5
                                  i32.const 2
                                  i32.shl
                                  i32.add
                                  i32.store offset=12
                                  local.get 0
                                  local.get 4
                                  i32.const 4
                                  i32.add
                                  local.tee 3
                                  i32.store offset=8
                                  local.get 0
                                  local.get 9
                                  i32.store offset=4
                                  local.get 2
                                  if  ;; label = @16
                                    local.get 2
                                    call $free
                                  end
                                  local.get 0
                                  local.get 3
                                  i32.store offset=8
                                  br 2 (;@13;)
                                end
                                call $fn_225
                                unreachable
                              end
                              call $fn_237
                              unreachable
                            end
                          end
                          local.get 0
                          local.get 1
                          i32.const 40
                          i32.add
                          i32.const 1
                          call $fn_1358
                          br 6 (;@5;)
                        end
                        local.get 0
                        local.get 1
                        i32.const 12
                        i32.add
                        call $fn_1119
                        local.get 0
                        local.get 1
                        i32.const 16
                        i32.add
                        i32.const 1
                        call $fn_1358
                        local.get 0
                        local.get 1
                        i32.const 20
                        i32.add
                        i32.const 1
                        call $fn_1358
                        br 5 (;@5;)
                      end
                      local.get 0
                      local.get 1
                      i32.const 12
                      i32.add
                      call $fn_1119
                      br 4 (;@5;)
                    end
                    local.get 0
                    local.get 1
                    i32.const 12
                    i32.add
                    call $fn_1119
                    local.get 1
                    i32.load offset=16
                    local.tee 1
                    i32.load offset=28
                    local.tee 2
                    i32.eqz
                    br_if 3 (;@5;)
                    local.get 1
                    i32.load offset=24
                    local.tee 1
                    local.get 2
                    i32.const 2
                    i32.shl
                    i32.add
                    local.set 2
                    loop  ;; label = @9
                      local.get 0
                      local.get 1
                      i32.load
                      i32.const 24
                      i32.add
                      i32.const 1
                      call $fn_1358
                      local.get 1
                      i32.const 4
                      i32.add
                      local.tee 1
                      local.get 2
                      i32.ne
                      br_if 0 (;@9;)
                    end
                    br 3 (;@5;)
                  end
                  local.get 0
                  local.get 1
                  i32.const 24
                  i32.add
                  call $fn_1119
                  br 2 (;@5;)
                end
                unreachable
              end
              local.get 0
              local.get 1
              i32.const 12
              i32.add
              i32.const 1
              call $fn_1358
            end
            local.get 0
            i32.load offset=20
            local.get 0
            i32.load offset=16
            local.tee 2
            i32.sub
            i32.const 2
            i32.shr_s
            local.tee 1
            local.get 6
            i32.lt_u
            if  ;; label = @5
              local.get 0
              i32.const 16
              i32.add
              local.get 6
              local.get 1
              i32.sub
              call $fn_2567
              br 1 (;@4;)
            end
            local.get 1
            local.get 6
            i32.le_u
            br_if 0 (;@4;)
            local.get 0
            local.get 2
            local.get 8
            i32.add
            i32.store offset=20
          end
          local.get 7
          i32.load
          local.tee 0
          if  ;; label = @4
            local.get 0
            local.get 0
            i32.load offset=4
            i32.const 4
            i32.sub
            i32.store offset=4
          end
        end
        local.get 12
        i32.const 16
        i32.add
        global.set 0
        return
      end
      call $fn_225
      unreachable
    end
    call $fn_237
    unreachable)
  ;; Function 1359
  ;; Public source: SkSL::Intrinsics::(anonymous namespace)::evaluate_mul(SkSL::Context const&, std::__2::array<SkSL::Expression const*, 3ul> const&) | src/sksl/ir/SkSLFunctionCall.cpp | match: exact
  (func $fn_1359 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 f64 f64 f64)
    global.get 0
    i32.const 176
    i32.sub
    local.tee 3
    global.set 0
    block (result i32)  ;; label = @1
      local.get 1
      i32.load offset=12
      local.tee 6
      local.get 6
      i32.load
      i32.load offset=40
      call_indirect (type 1)
      local.tee 5
      local.get 5
      i32.load
      i32.load offset=32
      call_indirect (type 1)
      if  ;; label = @2
        i32.const 0
        local.get 5
        local.get 5
        i32.load
        i32.load offset=32
        call_indirect (type 1)
        i32.const 1
        i32.sub
        i32.const 255
        i32.and
        i32.const 1
        i32.gt_u
        br_if 1 (;@1;)
        drop
      end
      local.get 6
      local.get 6
      i32.load
      i32.load offset=40
      call_indirect (type 1)
      local.tee 4
      local.get 4
      i32.load
      i32.load offset=56
      call_indirect (type 28)
      local.set 12
      local.get 6
      local.get 6
      i32.load
      i32.load offset=40
      call_indirect (type 1)
      local.tee 4
      local.get 4
      i32.load
      i32.load offset=60
      call_indirect (type 28)
      local.set 13
      block  ;; label = @2
        block  ;; label = @3
          local.get 6
          local.get 6
          i32.load
          i32.load offset=64
          call_indirect (type 1)
          local.tee 10
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          i32.const 0
          local.set 5
          local.get 2
          i32.eqz
          if  ;; label = @4
            i32.const 0
            local.set 2
            loop  ;; label = @5
              local.get 3
              i32.const 32
              i32.add
              local.get 1
              local.get 2
              local.get 1
              i32.load
              i32.load offset=20
              call_indirect (type 4)
              local.get 1
              i32.load offset=12
              local.tee 4
              local.get 4
              i32.load
              i32.load offset=92
              call_indirect (type 1)
              local.set 4
              local.get 3
              i32.const 48
              i32.add
              local.get 5
              i32.const 3
              i32.shl
              i32.add
              local.get 3
              f64.load offset=32
              f64.const 0x0p+0 (;=0;)
              f64.mul
              local.tee 11
              f64.store
              local.get 11
              local.get 12
              f64.ge
              i32.eqz
              br_if 3 (;@2;)
              local.get 11
              local.get 13
              f64.le
              i32.eqz
              br_if 3 (;@2;)
              local.get 2
              local.get 4
              i32.const 1
              i32.xor
              i32.add
              local.set 2
              local.get 5
              i32.const 1
              i32.add
              local.tee 5
              local.get 10
              i32.ne
              br_if 0 (;@5;)
            end
            br 1 (;@3;)
          end
          i32.const 0
          local.set 4
          loop  ;; label = @4
            local.get 3
            i32.const 32
            i32.add
            local.get 1
            local.get 7
            local.get 1
            i32.load
            i32.load offset=20
            call_indirect (type 4)
            local.get 1
            i32.load offset=12
            local.tee 8
            local.get 8
            i32.load
            i32.load offset=92
            call_indirect (type 1)
            local.set 8
            local.get 3
            i32.const 16
            i32.add
            local.get 2
            local.get 4
            local.get 2
            i32.load
            i32.load offset=20
            call_indirect (type 4)
            local.get 3
            f64.load offset=16
            local.set 11
            local.get 2
            i32.load offset=12
            local.tee 9
            local.get 9
            i32.load
            i32.load offset=92
            call_indirect (type 1)
            local.set 9
            local.get 3
            i32.const 48
            i32.add
            local.get 5
            i32.const 3
            i32.shl
            i32.add
            local.get 11
            local.get 3
            f64.load offset=32
            f64.mul
            local.tee 11
            f64.store
            local.get 11
            local.get 12
            f64.ge
            i32.eqz
            br_if 2 (;@2;)
            local.get 11
            local.get 13
            f64.le
            i32.eqz
            br_if 2 (;@2;)
            local.get 7
            local.get 8
            i32.const 1
            i32.xor
            i32.add
            local.set 7
            local.get 4
            local.get 9
            i32.const 1
            i32.xor
            i32.add
            local.set 4
            local.get 5
            i32.const 1
            i32.add
            local.tee 5
            local.get 10
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 3
        local.get 1
        i32.load offset=4
        local.tee 1
        i32.store offset=12
        local.get 3
        local.get 1
        i32.store offset=32
        local.get 0
        local.get 3
        i32.const 12
        i32.add
        local.get 6
        local.get 3
        i32.const 48
        i32.add
        call $fn_523
        br 1 (;@1;)
      end
      i32.const 0
    end
    local.get 3
    i32.const 176
    i32.add
    global.set 0)
  ;; Function 1360
  (func $fn_1360 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 0
    i32.const 0
    i32.store offset=4
    local.get 0
    i32.const 908796
    i32.store
    block  ;; label = @1
      local.get 3
      if  ;; label = @2
        local.get 4
        i32.const 12
        i32.add
        local.get 1
        local.get 2
        call $fn_395
        br 1 (;@1;)
      end
      local.get 4
      i32.const 12
      i32.add
      local.get 1
      local.get 2
      i32.const 14
      i32.const 0
      call $fn_687
    end
    local.get 4
    i32.load offset=12
    local.set 2
    local.get 4
    i32.const 0
    i32.store offset=12
    local.get 0
    i32.load offset=4
    local.set 1
    local.get 0
    local.get 2
    i32.store offset=4
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 1
        i32.load offset=4
        local.tee 2
        if  ;; label = @3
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
      local.get 4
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
      i32.load offset=4
      local.tee 2
      if  ;; label = @2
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
    local.get 0
    i32.const 0
    i32.store offset=8
    local.get 4
    i32.const 16
    i32.add
    global.set 0
    local.get 0)
  ;; Function 1361
  ;; Public source: SkSL::ExpressionStatement::Make(SkSL::Context const&, std::__2::unique_ptr<SkSL::Expression, std::__2::default_delete<SkSL::Expression>>) | src/sksl/ir/SkSLExpressionStatement.cpp | match: exact
  (func $fn_1361 (type 3) (param i32 i32) (result i32)
    (local i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=4
        i32.load8_u offset=28
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 1
        call $fn_691
        i32.eqz
        br_if 1 (;@1;)
        local.get 1
        i32.load offset=8
        i32.const 25
        i32.ne
        br_if 0 (;@2;)
        local.get 1
        call $fn_5464
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load8_u offset=20
        i32.const 2
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        i32.const 1
        i32.store8 offset=20
      end
      i32.const 16
      call $fn_245
      local.set 0
      local.get 1
      i32.load offset=4
      local.set 2
      local.get 0
      i32.const 17
      i32.store offset=8
      local.get 0
      local.get 2
      i32.store offset=4
      local.get 0
      local.get 1
      i32.store offset=12
      local.get 0
      i32.const 934532
      i32.store
      local.get 0
      return
    end
    i32.const 12
    call $fn_245
    local.tee 0
    i64.const 85916123135
    i64.store offset=4 align=4
    local.get 0
    i32.const 935440
    i32.store
    local.get 1
    local.get 1
    i32.load
    i32.load offset=4
    call_indirect (type 0)
    local.get 0)
  ;; Function 1362
  ;; Direct call path from pencil_path_to_svg
  ;; Direct callers in the API: pencil_path_to_svg
  (func $via_path_to_svg_1362 (type 20) (param i32 f32)
    (local i32 i32 i32 i32 i32 f32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    local.get 0
    local.get 5
    i32.const 1
    i32.add
    local.tee 2
    global.get 0
    i32.const 32
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      local.get 1
      local.get 1
      f32.ne
      if  ;; label = @2
        local.get 2
        i32.const 7233902
        i32.store align=1
        local.get 2
        i32.const 3
        i32.add
        local.set 3
        br 1 (;@1;)
      end
      local.get 1
      local.get 1
      f32.sub
      local.tee 7
      local.get 7
      f32.ne
      if  ;; label = @2
        local.get 1
        f32.const 0x0p+0 (;=0;)
        f32.gt
        if  ;; label = @3
          local.get 2
          i32.const 6712937
          i32.store align=1
          local.get 2
          i32.const 3
          i32.add
          local.set 3
          br 2 (;@1;)
        end
        local.get 2
        i32.const 57673
        i32.load align=1
        i32.store align=1
        local.get 2
        i32.const 4
        i32.add
        local.tee 3
        i32.const 57677
        i32.load8_u
        i32.store8
        br 1 (;@1;)
      end
      local.get 4
      local.get 1
      f64.promote_f32
      f64.store
      local.get 4
      i32.const 16
      i32.add
      local.tee 3
      i32.const 16
      i32.const 126304
      local.get 4
      call $via_path_to_svg_796
      local.tee 6
      if  ;; label = @2
        local.get 2
        local.get 3
        local.get 6
        memory.copy
      end
      local.get 2
      local.get 6
      i32.add
      local.set 3
    end
    local.get 4
    i32.const 32
    i32.add
    global.set 0
    local.get 3
    local.get 2
    i32.sub
    local.get 0
    i32.load
    i32.load offset=8
    call_indirect (type 5)
    drop
    local.get 5
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 1363
  ;; Public source: skia_private::THashMap<SkSL::FunctionDeclaration const*, int, SkGoodHash>::operator[](SkSL::FunctionDeclaration const* const&) | src/sksl/SkSLInliner.cpp | match: exact
  (func $fn_1363 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    i32.const 1
    local.get 1
    i32.load
    local.tee 5
    i32.const 16
    i32.shr_u
    local.get 5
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
    local.set 4
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=4
        local.tee 3
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 4
        local.get 3
        i32.const 1
        i32.sub
        i32.and
        local.set 1
        local.get 0
        i32.load offset=8
        local.set 7
        loop  ;; label = @3
          local.get 7
          local.get 1
          i32.const 12
          i32.mul
          i32.add
          local.tee 2
          i32.load
          local.tee 8
          i32.eqz
          br_if 1 (;@2;)
          local.get 4
          local.get 8
          i32.eq
          if  ;; label = @4
            local.get 2
            i32.load offset=4
            local.get 5
            i32.eq
            br_if 3 (;@1;)
          end
          local.get 1
          local.get 3
          i32.const 0
          local.get 1
          i32.const 0
          i32.le_s
          select
          i32.add
          i32.const 1
          i32.sub
          local.set 1
          local.get 6
          i32.const 1
          i32.add
          local.tee 6
          local.get 3
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 3
      i32.const 3
      i32.mul
      local.get 0
      i32.load
      i32.const 2
      i32.shl
      i32.le_s
      if  ;; label = @2
        local.get 0
        i32.const 4
        local.get 3
        i32.const 1
        i32.shl
        local.get 3
        i32.const 0
        i32.le_s
        select
        call $fn_1387
        local.get 0
        i32.load offset=4
        local.set 3
      end
      local.get 0
      i32.load offset=8
      local.tee 7
      local.get 3
      i32.const 1
      i32.sub
      local.get 4
      i32.and
      local.tee 1
      i32.const 12
      i32.mul
      i32.add
      local.tee 2
      i32.load
      local.tee 6
      if  ;; label = @2
        loop  ;; label = @3
          block  ;; label = @4
            local.get 4
            local.get 6
            i32.ne
            br_if 0 (;@4;)
            local.get 2
            i32.load offset=4
            local.get 5
            i32.ne
            br_if 0 (;@4;)
            local.get 2
            i32.const 0
            i32.store offset=8
            local.get 2
            local.get 5
            i32.store offset=4
            local.get 2
            local.get 4
            i32.store
            br 3 (;@1;)
          end
          local.get 7
          local.get 1
          local.get 3
          i32.const 0
          local.get 1
          i32.const 0
          i32.le_s
          select
          i32.add
          i32.const 1
          i32.sub
          local.tee 1
          i32.const 12
          i32.mul
          i32.add
          local.tee 2
          i32.load
          local.tee 6
          br_if 0 (;@3;)
        end
      end
      local.get 2
      i32.const 0
      i32.store offset=8
      local.get 2
      local.get 5
      i32.store offset=4
      local.get 2
      local.get 4
      i32.store
      local.get 0
      local.get 0
      i32.load
      i32.const 1
      i32.add
      i32.store
    end
    local.get 2
    i32.const 8
    i32.add)
  ;; Function 1364
  ;; Public source: SkSL::AliasType::resolve() const | src/sksl/ir/SkSLType.cpp | match: likely
  ;; Initial table slot: 2299, 2329, 2354, 2359, 2367, 2410, 2418, 8925
  (func $fn_1364 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=32)
  ;; Function 1365
  (func $fn_1365 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32)
    i32.const 40
    call $fn_245
    local.set 4
    local.get 0
    call $fn_218
    local.set 5
    local.get 4
    i32.const 10
    i32.store8 offset=28
    local.get 4
    i64.const 360777252864
    i64.store offset=20 align=4
    local.get 4
    local.get 5
    i32.store offset=16
    local.get 4
    local.get 0
    i32.store offset=12
    local.get 4
    i64.const 42966450175
    i64.store offset=4 align=4
    local.get 4
    local.get 3
    i32.store8 offset=39
    local.get 4
    local.get 2
    i32.store8 offset=38
    local.get 4
    i32.const 0
    i32.store8 offset=37
    local.get 4
    i32.const 0
    i32.store8 offset=36
    local.get 4
    local.get 1
    i32.store offset=32
    local.get 4
    i32.const 933440
    i32.store
    local.get 4)
  ;; Function 1366
  ;; Public source: SkSL::Type::MakeSpecialType(char const*, char const*, SkSL::Type::TypeKind) | src/sksl/ir/SkSLType.cpp | match: exact
  (func $fn_1366 (type 5) (param i32 i32 i32) (result i32)
    (local i32)
    i32.const 32
    call $fn_245
    local.tee 3
    local.get 0
    call $fn_218
    i32.store offset=16
    local.get 3
    local.get 0
    i32.store offset=12
    local.get 3
    i64.const 42966450175
    i64.store offset=4 align=4
    local.get 3
    local.get 2
    i32.store8 offset=28
    local.get 3
    i64.const 0
    i64.store offset=20 align=4
    local.get 3
    i32.const 931760
    i32.store
    local.get 3
    i32.const 24
    i32.add
    local.get 1
    call $fn_443
    drop
    local.get 3)
  ;; Function 1367
  ;; Public source: SkRegion::writeToMemory(void*) const | src/core/SkRegion.cpp | match: exact
  (func $fn_1367 (type 3) (param i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.eqz
        if  ;; label = @3
          i32.const 4
          local.set 1
          block  ;; label = @4
            local.get 0
            i32.load offset=16
            local.tee 0
            i32.const 1
            i32.add
            br_table 3 (;@1;) 2 (;@2;) 0 (;@4;)
          end
          local.get 0
          i32.load offset=4
          i32.const 2
          i32.shl
          i32.const 28
          i32.add
          local.set 1
          br 2 (;@1;)
        end
        local.get 2
        i32.const 0
        i32.store offset=8
        local.get 2
        local.get 1
        i32.store offset=4
        local.get 2
        local.get 1
        i32.store
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 0
                i32.load offset=16
                local.tee 1
                i32.const 1
                i32.add
                br_table 0 (;@6;) 2 (;@4;) 1 (;@5;)
              end
              local.get 2
              i32.const -1
              i32.store offset=12
              local.get 2
              local.get 2
              i32.const 12
              i32.add
              i32.const 4
              call $via_path_write_to_memory_735
              br 2 (;@3;)
            end
            local.get 2
            local.get 1
            i32.load offset=4
            i32.store offset=12
            local.get 2
            local.get 2
            i32.const 12
            i32.add
            local.tee 1
            i32.const 4
            call $via_path_write_to_memory_735
            local.get 2
            local.get 0
            i32.const 16
            call $via_path_write_to_memory_735
            local.get 2
            local.get 0
            i32.load offset=16
            i32.load offset=8
            i32.store offset=12
            local.get 2
            local.get 1
            i32.const 4
            call $via_path_write_to_memory_735
            local.get 2
            local.get 0
            i32.load offset=16
            i32.load offset=12
            i32.store offset=12
            local.get 2
            local.get 1
            i32.const 4
            call $via_path_write_to_memory_735
            local.get 0
            i32.load offset=16
            local.tee 0
            i32.load offset=4
            i32.const 2
            i32.shl
            local.tee 1
            i32.eqz
            br_if 1 (;@3;)
            local.get 2
            local.get 0
            i32.const 16
            i32.add
            local.get 1
            call $via_path_write_to_memory_735
            br 1 (;@3;)
          end
          local.get 2
          i32.const 0
          i32.store offset=12
          local.get 2
          local.get 2
          i32.const 12
          i32.add
          i32.const 4
          call $via_path_write_to_memory_735
          local.get 2
          local.get 0
          i32.const 16
          call $via_path_write_to_memory_735
        end
        local.get 2
        i32.load offset=4
        local.get 2
        i32.load
        i32.sub
        local.set 1
        br 1 (;@1;)
      end
      i32.const 20
      local.set 1
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    local.get 1)
  ;; Function 1368
  ;; Public source: SkRegion::Oper(SkRegion const&, SkRegion const&, SkRegion::Op, SkRegion*) | src/core/SkRegion.cpp | match: likely
  (func $fn_1368 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 v128)
    global.get 0
    i32.const 1168
    i32.sub
    local.tee 4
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
                          local.get 2
                          i32.const 4
                          i32.sub
                          br_table 1 (;@10;) 0 (;@11;) 2 (;@9;)
                        end
                        block  ;; label = @11
                          local.get 3
                          i32.eqz
                          if  ;; label = @12
                            local.get 1
                            local.set 3
                            br 1 (;@11;)
                          end
                          local.get 1
                          local.get 3
                          i32.eq
                          br_if 0 (;@11;)
                          block  ;; label = @12
                            local.get 3
                            i32.load offset=16
                            local.tee 0
                            i32.const 1
                            i32.add
                            i32.const 2
                            i32.lt_u
                            br_if 0 (;@12;)
                            local.get 0
                            i32.const 1
                            i32.atomic.rmw.sub
                            i32.const 1
                            i32.ne
                            br_if 0 (;@12;)
                            local.get 3
                            i32.load offset=16
                            call $free_if_nonzero_208
                          end
                          local.get 3
                          local.get 1
                          v128.load align=4
                          v128.store align=4
                          local.get 3
                          local.get 1
                          i32.load offset=16
                          local.tee 0
                          i32.store offset=16
                          local.get 0
                          i32.const 1
                          i32.add
                          i32.const 2
                          i32.lt_u
                          br_if 0 (;@11;)
                          local.get 0
                          i32.const 1
                          i32.atomic.rmw.add
                          drop
                        end
                        local.get 3
                        i32.load offset=16
                        i32.const -1
                        i32.ne
                        local.set 5
                        br 9 (;@1;)
                      end
                      local.get 4
                      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                      v128.store offset=1112 align=8
                      local.get 1
                      i32.load offset=16
                      i32.const -1
                      i32.eq
                      br_if 1 (;@8;)
                      local.get 0
                      i32.const 16
                      i32.add
                      local.set 8
                      local.get 1
                      i32.const 16
                      i32.add
                      local.set 13
                      local.get 0
                      i32.load offset=16
                      local.tee 2
                      i32.const -1
                      i32.eq
                      local.set 5
                      local.get 2
                      i32.eqz
                      local.set 7
                      local.get 0
                      local.set 2
                      local.get 1
                      local.set 0
                      br 6 (;@3;)
                    end
                    local.get 4
                    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                    v128.store offset=1112 align=8
                    local.get 1
                    i32.const 16
                    i32.add
                    local.set 8
                    local.get 1
                    i32.load offset=16
                    local.set 6
                    local.get 0
                    i32.load offset=16
                    local.set 7
                    block  ;; label = @9
                      local.get 2
                      br_table 0 (;@9;) 2 (;@7;) 3 (;@6;) 4 (;@5;) 8 (;@1;)
                    end
                    local.get 7
                    i32.const -1
                    i32.eq
                    br_if 0 (;@8;)
                    local.get 0
                    i32.const 16
                    i32.add
                    local.set 13
                    local.get 6
                    i32.const -1
                    i32.eq
                    local.set 5
                    local.get 6
                    i32.eqz
                    local.set 7
                    local.get 1
                    local.set 2
                    br 5 (;@3;)
                  end
                  local.get 3
                  i32.eqz
                  br_if 6 (;@1;)
                  block  ;; label = @8
                    local.get 3
                    i32.load offset=16
                    local.tee 0
                    i32.const 1
                    i32.add
                    i32.const 2
                    i32.lt_u
                    br_if 0 (;@8;)
                    local.get 0
                    i32.const 1
                    i32.atomic.rmw.sub
                    i32.const 1
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 3
                    i32.load offset=16
                    call $free_if_nonzero_208
                  end
                  local.get 3
                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                  v128.store align=4
                  local.get 3
                  i32.const -1
                  i32.store offset=16
                  br 6 (;@1;)
                end
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 7
                    i32.const -1
                    i32.eq
                    br_if 0 (;@8;)
                    local.get 6
                    i32.const -1
                    i32.eq
                    br_if 0 (;@8;)
                    local.get 4
                    i32.const 1112
                    i32.add
                    local.get 0
                    local.get 1
                    call $fn_248
                    br_if 1 (;@7;)
                  end
                  local.get 3
                  i32.eqz
                  br_if 6 (;@1;)
                  block  ;; label = @8
                    local.get 3
                    i32.load offset=16
                    local.tee 0
                    i32.const 1
                    i32.add
                    i32.const 2
                    i32.lt_u
                    br_if 0 (;@8;)
                    local.get 0
                    i32.const 1
                    i32.atomic.rmw.sub
                    i32.const 1
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 3
                    i32.load offset=16
                    call $free_if_nonzero_208
                  end
                  local.get 3
                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                  v128.store align=4
                  local.get 3
                  i32.const -1
                  i32.store offset=16
                  br 6 (;@1;)
                end
                local.get 6
                local.get 7
                i32.or
                i32.eqz
                if  ;; label = @7
                  local.get 4
                  i32.const 1112
                  i32.add
                  local.tee 0
                  i32.load offset=8
                  local.tee 6
                  i64.extend_i32_s
                  local.get 0
                  i64.load32_s
                  i64.sub
                  local.tee 16
                  i64.const 0
                  i64.gt_s
                  local.get 0
                  i32.load offset=12
                  local.tee 5
                  i64.extend_i32_s
                  local.get 0
                  i64.load32_s offset=4
                  i64.sub
                  local.tee 17
                  i64.const 0
                  i64.gt_s
                  i32.and
                  local.get 16
                  local.get 17
                  i64.or
                  i64.const 2147483648
                  i64.lt_u
                  i32.and
                  local.set 2
                  local.get 3
                  if  ;; label = @8
                    local.get 3
                    i32.load offset=16
                    local.set 1
                    local.get 3
                    block (result i32)  ;; label = @9
                      local.get 6
                      i32.const 2147483647
                      i32.ne
                      local.get 5
                      i32.const 2147483647
                      i32.ne
                      i32.and
                      local.get 2
                      i32.and
                      local.tee 2
                      i32.eqz
                      if  ;; label = @10
                        block  ;; label = @11
                          local.get 1
                          i32.const 1
                          i32.add
                          i32.const 2
                          i32.lt_u
                          br_if 0 (;@11;)
                          local.get 1
                          i32.const 1
                          i32.atomic.rmw.sub
                          i32.const 1
                          i32.ne
                          br_if 0 (;@11;)
                          local.get 3
                          i32.load offset=16
                          call $free_if_nonzero_208
                        end
                        local.get 3
                        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                        v128.store align=4
                        i32.const -1
                        br 1 (;@9;)
                      end
                      block  ;; label = @10
                        local.get 1
                        i32.const 1
                        i32.add
                        i32.const 2
                        i32.lt_u
                        br_if 0 (;@10;)
                        local.get 1
                        i32.const 1
                        i32.atomic.rmw.sub
                        i32.const 1
                        i32.ne
                        br_if 0 (;@10;)
                        local.get 3
                        i32.load offset=16
                        call $free_if_nonzero_208
                      end
                      local.get 3
                      local.get 0
                      v128.load align=4
                      v128.store align=4
                      i32.const 0
                    end
                    i32.store offset=16
                  end
                  local.get 2
                  local.set 5
                  br 6 (;@1;)
                end
                block  ;; label = @7
                  local.get 7
                  br_if 0 (;@7;)
                  local.get 0
                  local.get 1
                  call $fn_1526
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 3
                  local.get 1
                  call $fn_2559
                  local.set 5
                  br 6 (;@1;)
                end
                i32.const 1
                local.set 9
                local.get 6
                br_if 2 (;@4;)
                local.get 1
                local.get 0
                call $fn_1526
                i32.eqz
                br_if 2 (;@4;)
                local.get 3
                local.get 0
                call $fn_2559
                local.set 5
                br 5 (;@1;)
              end
              local.get 7
              i32.const -1
              i32.eq
              if  ;; label = @6
                block  ;; label = @7
                  local.get 3
                  i32.eqz
                  if  ;; label = @8
                    local.get 1
                    local.set 3
                    br 1 (;@7;)
                  end
                  local.get 1
                  local.get 3
                  i32.eq
                  br_if 0 (;@7;)
                  block  ;; label = @8
                    local.get 3
                    i32.load offset=16
                    local.tee 0
                    i32.const 1
                    i32.add
                    i32.const 2
                    i32.lt_u
                    br_if 0 (;@8;)
                    local.get 0
                    i32.const 1
                    i32.atomic.rmw.sub
                    i32.const 1
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 3
                    i32.load offset=16
                    call $free_if_nonzero_208
                  end
                  local.get 3
                  local.get 1
                  v128.load align=4
                  v128.store align=4
                  local.get 3
                  local.get 1
                  i32.load offset=16
                  local.tee 0
                  i32.store offset=16
                  local.get 0
                  i32.const 1
                  i32.add
                  i32.const 2
                  i32.lt_u
                  br_if 0 (;@7;)
                  local.get 0
                  i32.const 1
                  i32.atomic.rmw.add
                  drop
                end
                local.get 3
                i32.load offset=16
                i32.const -1
                i32.ne
                local.set 5
                br 5 (;@1;)
              end
              local.get 6
              i32.const -1
              i32.eq
              if  ;; label = @6
                block  ;; label = @7
                  local.get 3
                  i32.eqz
                  if  ;; label = @8
                    local.get 0
                    local.set 3
                    br 1 (;@7;)
                  end
                  local.get 0
                  local.get 3
                  i32.eq
                  br_if 0 (;@7;)
                  block  ;; label = @8
                    local.get 3
                    i32.load offset=16
                    local.tee 1
                    i32.const 1
                    i32.add
                    i32.const 2
                    i32.lt_u
                    br_if 0 (;@8;)
                    local.get 1
                    i32.const 1
                    i32.atomic.rmw.sub
                    i32.const 1
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 3
                    i32.load offset=16
                    call $free_if_nonzero_208
                  end
                  local.get 3
                  local.get 0
                  v128.load align=4
                  v128.store align=4
                  local.get 3
                  local.get 0
                  i32.load offset=16
                  local.tee 0
                  i32.store offset=16
                  local.get 0
                  i32.const 1
                  i32.add
                  i32.const 2
                  i32.lt_u
                  br_if 0 (;@7;)
                  local.get 0
                  i32.const 1
                  i32.atomic.rmw.add
                  drop
                end
                local.get 3
                i32.load offset=16
                i32.const -1
                i32.ne
                local.set 5
                br 5 (;@1;)
              end
              block  ;; label = @6
                local.get 7
                br_if 0 (;@6;)
                local.get 0
                local.get 1
                call $fn_1526
                i32.eqz
                br_if 0 (;@6;)
                local.get 3
                local.get 0
                call $fn_2559
                local.set 5
                br 5 (;@1;)
              end
              i32.const 2
              local.set 9
              local.get 6
              br_if 1 (;@4;)
              local.get 1
              local.get 0
              call $fn_1526
              i32.eqz
              br_if 1 (;@4;)
              local.get 3
              local.get 1
              call $fn_2559
              local.set 5
              br 4 (;@1;)
            end
            local.get 7
            i32.const -1
            i32.eq
            if  ;; label = @5
              block  ;; label = @6
                local.get 3
                i32.eqz
                if  ;; label = @7
                  local.get 1
                  local.set 3
                  br 1 (;@6;)
                end
                local.get 1
                local.get 3
                i32.eq
                br_if 0 (;@6;)
                block  ;; label = @7
                  local.get 3
                  i32.load offset=16
                  local.tee 0
                  i32.const 1
                  i32.add
                  i32.const 2
                  i32.lt_u
                  br_if 0 (;@7;)
                  local.get 0
                  i32.const 1
                  i32.atomic.rmw.sub
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 3
                  i32.load offset=16
                  call $free_if_nonzero_208
                end
                local.get 3
                local.get 1
                v128.load align=4
                v128.store align=4
                local.get 3
                local.get 1
                i32.load offset=16
                local.tee 0
                i32.store offset=16
                local.get 0
                i32.const 1
                i32.add
                i32.const 2
                i32.lt_u
                br_if 0 (;@6;)
                local.get 0
                i32.const 1
                i32.atomic.rmw.add
                drop
              end
              local.get 3
              i32.load offset=16
              i32.const -1
              i32.ne
              local.set 5
              br 4 (;@1;)
            end
            i32.const 3
            local.set 9
            local.get 6
            i32.const -1
            i32.ne
            br_if 0 (;@4;)
            block  ;; label = @5
              local.get 3
              i32.eqz
              if  ;; label = @6
                local.get 0
                local.set 3
                br 1 (;@5;)
              end
              local.get 0
              local.get 3
              i32.eq
              br_if 0 (;@5;)
              block  ;; label = @6
                local.get 3
                i32.load offset=16
                local.tee 1
                i32.const 1
                i32.add
                i32.const 2
                i32.lt_u
                br_if 0 (;@6;)
                local.get 1
                i32.const 1
                i32.atomic.rmw.sub
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 3
                i32.load offset=16
                call $free_if_nonzero_208
              end
              local.get 3
              local.get 0
              v128.load align=4
              v128.store align=4
              local.get 3
              local.get 0
              i32.load offset=16
              local.tee 0
              i32.store offset=16
              local.get 0
              i32.const 1
              i32.add
              i32.const 2
              i32.lt_u
              br_if 0 (;@5;)
              local.get 0
              i32.const 1
              i32.atomic.rmw.add
              drop
            end
            local.get 3
            i32.load offset=16
            i32.const -1
            i32.ne
            local.set 5
            br 3 (;@1;)
          end
          local.get 1
          local.set 2
          br 1 (;@2;)
        end
        block  ;; label = @3
          local.get 5
          i32.eqz
          if  ;; label = @4
            local.get 4
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store align=8
            local.get 4
            local.get 0
            local.get 2
            call $fn_248
            br_if 1 (;@3;)
          end
          block  ;; label = @4
            local.get 3
            i32.eqz
            if  ;; label = @5
              local.get 0
              local.set 3
              br 1 (;@4;)
            end
            local.get 0
            local.get 3
            i32.eq
            br_if 0 (;@4;)
            block  ;; label = @5
              local.get 3
              i32.load offset=16
              local.tee 1
              i32.const 1
              i32.add
              i32.const 2
              i32.lt_u
              br_if 0 (;@5;)
              local.get 1
              i32.const 1
              i32.atomic.rmw.sub
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 3
              i32.load offset=16
              call $free_if_nonzero_208
            end
            local.get 3
            local.get 0
            v128.load align=4
            v128.store align=4
            local.get 3
            local.get 13
            i32.load
            local.tee 0
            i32.store offset=16
            local.get 0
            i32.const 1
            i32.add
            i32.const 2
            i32.lt_u
            br_if 0 (;@4;)
            local.get 0
            i32.const 1
            i32.atomic.rmw.add
            drop
          end
          local.get 3
          i32.load offset=16
          i32.const -1
          i32.ne
          local.set 5
          br 2 (;@1;)
        end
        local.get 7
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.load
        local.get 0
        i32.load
        i32.gt_s
        br_if 0 (;@2;)
        local.get 2
        i32.load offset=4
        local.get 0
        i32.load offset=4
        i32.gt_s
        br_if 0 (;@2;)
        local.get 2
        i32.load offset=8
        local.get 0
        i32.load offset=8
        i32.lt_s
        br_if 0 (;@2;)
        local.get 2
        i32.load offset=12
        local.get 0
        i32.load offset=12
        i32.lt_s
        br_if 0 (;@2;)
        local.get 3
        if  ;; label = @3
          block  ;; label = @4
            local.get 3
            i32.load offset=16
            local.tee 0
            i32.const 1
            i32.add
            i32.const 2
            i32.lt_u
            br_if 0 (;@4;)
            local.get 0
            i32.const 1
            i32.atomic.rmw.sub
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 3
            i32.load offset=16
            call $free_if_nonzero_208
          end
          local.get 3
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store align=4
          local.get 3
          i32.const -1
          i32.store offset=16
        end
        i32.const 0
        local.set 5
        br 1 (;@1;)
      end
      block (result i32)  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              i32.load offset=16
              local.tee 1
              i32.const 1
              i32.add
              br_table 0 (;@5;) 1 (;@4;) 2 (;@3;)
            end
            local.get 4
            i32.const 2147483647
            i32.store offset=1072
            local.get 4
            i32.const 1072
            i32.add
            br 2 (;@2;)
          end
          local.get 4
          local.get 0
          i32.load offset=4
          i32.store offset=1072
          local.get 0
          i32.load offset=12
          local.set 1
          local.get 4
          i32.const 1
          i32.store offset=1080
          local.get 4
          local.get 1
          i32.store offset=1076
          local.get 4
          local.get 0
          i32.load
          i32.store offset=1084
          local.get 0
          i32.load offset=8
          local.set 0
          local.get 4
          i64.const 9223372034707292159
          i64.store offset=1092 align=4
          local.get 4
          local.get 0
          i32.store offset=1088
          local.get 4
          i32.const 1072
          i32.add
          br 1 (;@2;)
        end
        local.get 1
        i32.const 16
        i32.add
      end
      local.set 6
      block (result i32)  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 8
              i32.load
              local.tee 0
              i32.const 1
              i32.add
              br_table 0 (;@5;) 1 (;@4;) 2 (;@3;)
            end
            i32.const 2147483647
            local.set 1
            local.get 4
            i32.const 2147483647
            i32.store offset=1040
            local.get 4
            i32.const 1040
            i32.add
            br 2 (;@2;)
          end
          local.get 4
          local.get 2
          i32.load offset=4
          local.tee 1
          i32.store offset=1040
          local.get 2
          i32.load offset=12
          local.set 0
          local.get 4
          i32.const 1
          i32.store offset=1048
          local.get 4
          local.get 0
          i32.store offset=1044
          local.get 4
          local.get 2
          i32.load
          i32.store offset=1052
          local.get 2
          i32.load offset=8
          local.set 0
          local.get 4
          i64.const 9223372034707292159
          i64.store offset=1060 align=4
          local.get 4
          local.get 0
          i32.store offset=1056
          local.get 4
          i32.const 1040
          i32.add
          br 1 (;@2;)
        end
        local.get 0
        i32.load offset=16
        local.set 1
        local.get 0
        i32.const 16
        i32.add
      end
      local.set 5
      local.get 4
      i64.const 1099511627776
      i64.store offset=1024 align=4
      i32.const 126528
      v128.load
      local.set 18
      local.get 4
      local.get 4
      i32.store offset=1032
      local.get 4
      local.get 18
      v128.store offset=1152
      local.get 5
      i32.load offset=4
      local.set 8
      local.get 6
      i32.load offset=4
      local.set 2
      local.get 6
      i32.load
      local.set 0
      i32.const 0
      local.set 7
      local.get 4
      i32.const 0
      i32.store offset=1144
      local.get 4
      i64.const 4294967296
      i64.store offset=1136 align=4
      local.get 4
      local.get 9
      i32.const 1
      i32.shl
      i32.const 126544
      i32.add
      i32.load16_u align=1
      i32.store16 offset=1128
      local.get 4
      local.get 1
      local.get 0
      local.get 0
      local.get 1
      i32.gt_s
      select
      local.tee 10
      i32.store offset=1148
      local.get 4
      local.get 4
      i32.store offset=1132
      block (result i32)  ;; label = @2
        block (result i32)  ;; label = @3
          local.get 2
          i32.const 2147483647
          i32.eq
          if  ;; label = @4
            local.get 4
            local.get 8
            i32.const 2147483647
            i32.eq
            br_if 1 (;@3;)
            drop
          end
          local.get 4
          i32.const 1152
          i32.add
          i32.const 8
          i32.or
          local.set 11
          local.get 6
          i32.const 12
          i32.add
          local.set 9
          local.get 5
          i32.const 12
          i32.add
          local.set 12
          i32.const 2147483647
          local.set 13
          loop  ;; label = @4
            block (result i32)  ;; label = @5
              local.get 0
              local.get 1
              i32.lt_s
              if  ;; label = @6
                local.get 1
                local.get 2
                i32.ge_s
                if  ;; label = @7
                  i32.const 0
                  local.set 14
                  i32.const 1
                  local.set 10
                  local.get 0
                  local.tee 6
                  local.set 7
                  local.get 2
                  local.set 5
                  local.get 9
                  local.set 0
                  local.get 11
                  br 2 (;@5;)
                end
                i32.const 0
                local.set 10
                local.get 0
                local.set 7
                local.get 1
                local.tee 6
                local.set 5
                local.get 9
                local.set 0
                i32.const 0
                local.set 14
                local.get 11
                br 1 (;@5;)
              end
              block (result i32)  ;; label = @6
                local.get 0
                local.get 1
                i32.gt_s
                if  ;; label = @7
                  local.get 0
                  local.get 8
                  i32.ge_s
                  if  ;; label = @8
                    i32.const 1
                    local.set 14
                    i32.const 0
                    local.set 10
                    local.get 0
                    local.set 6
                    local.get 1
                    local.set 7
                    local.get 8
                    local.set 5
                    local.get 11
                    br 2 (;@6;)
                  end
                  i32.const 0
                  local.set 10
                  local.get 1
                  local.set 7
                  local.get 0
                  local.tee 6
                  local.tee 1
                  local.set 5
                  local.get 11
                  local.set 0
                  i32.const 0
                  local.set 14
                  local.get 12
                  br 2 (;@5;)
                end
                local.get 2
                local.get 1
                local.get 2
                local.get 8
                i32.le_s
                local.tee 10
                select
                local.set 1
                block (result i32)  ;; label = @7
                  local.get 2
                  local.get 8
                  i32.lt_s
                  if  ;; label = @8
                    i32.const 0
                    local.set 14
                    local.get 0
                    local.tee 6
                    local.set 7
                    local.get 2
                    i32.const 0
                    local.get 10
                    select
                    br 1 (;@7;)
                  end
                  i32.const 1
                  local.set 14
                  local.get 0
                  local.set 7
                  local.get 8
                  local.tee 6
                end
                local.set 5
                local.get 9
              end
              local.set 0
              local.get 12
            end
            local.set 15
            local.get 7
            local.get 13
            i32.gt_s
            if  ;; label = @5
              local.get 4
              i32.const 1128
              i32.add
              local.get 7
              local.get 11
              local.get 11
              call $fn_5451
            end
            local.get 4
            i32.const 1128
            i32.add
            local.get 5
            local.get 0
            local.get 15
            call $fn_5451
            local.get 4
            i32.load offset=1144
            local.set 7
            block  ;; label = @5
              local.get 3
              br_if 0 (;@5;)
              local.get 7
              i32.eqz
              br_if 0 (;@5;)
              i32.const 1
              br 3 (;@2;)
            end
            block  ;; label = @5
              local.get 10
              i32.eqz
              if  ;; label = @6
                local.get 6
                local.set 0
                br 1 (;@5;)
              end
              i32.const 2147483647
              local.get 2
              local.get 9
              local.get 9
              i32.const 4
              i32.sub
              i32.load
              i32.const 3
              i32.shl
              i32.add
              local.tee 6
              i32.load offset=4
              local.tee 2
              i32.const 2147483647
              i32.eq
              select
              local.set 0
              local.get 6
              i32.const 12
              i32.add
              local.set 9
            end
            local.get 14
            if  ;; label = @5
              i32.const 2147483647
              local.get 8
              local.get 12
              local.get 12
              i32.const 4
              i32.sub
              i32.load
              i32.const 3
              i32.shl
              i32.add
              local.tee 6
              i32.load offset=4
              local.tee 8
              i32.const 2147483647
              i32.eq
              select
              local.set 1
              local.get 6
              i32.const 12
              i32.add
              local.set 12
            end
            local.get 5
            local.set 13
            local.get 2
            i32.const 2147483647
            i32.ne
            br_if 0 (;@4;)
            local.get 8
            i32.const 2147483647
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 4
          i32.load offset=1136
          local.set 12
          local.get 4
          i32.load offset=1148
          local.set 10
          local.get 4
          i32.load offset=1132
          i32.load offset=1032
        end
        local.set 0
        local.get 0
        local.get 12
        i32.const 2
        i32.shl
        i32.add
        local.get 10
        i32.store
        local.get 0
        local.get 4
        i32.load offset=1140
        i32.const 2
        i32.shl
        i32.add
        local.get 7
        i32.const 2
        i32.shl
        i32.add
        i32.const 2147483647
        i32.store
        local.get 7
        local.get 4
        i32.load offset=1140
        i32.add
        local.get 4
        i32.load offset=1136
        i32.sub
        i32.const 1
        i32.add
        local.set 0
        local.get 3
        if  ;; label = @3
          block (result i32)  ;; label = @4
            local.get 4
            i32.load offset=1032
            local.set 1
            i32.const 0
            local.set 11
            i32.const 0
            local.set 13
            global.get 0
            i32.const 16
            i32.sub
            local.tee 9
            global.set 0
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 0
                  i32.const 2
                  i32.le_s
                  if  ;; label = @8
                    local.get 3
                    i32.load offset=16
                    local.tee 0
                    i32.const 1
                    i32.add
                    i32.const 2
                    i32.lt_u
                    br_if 1 (;@7;)
                    local.get 0
                    i32.const 1
                    i32.atomic.rmw.sub
                    i32.const 1
                    i32.ne
                    br_if 1 (;@7;)
                    local.get 3
                    i32.load offset=16
                    call $free_if_nonzero_208
                    br 1 (;@7;)
                  end
                  local.get 0
                  i32.const 8
                  i32.ge_u
                  if  ;; label = @8
                    local.get 1
                    local.get 0
                    i32.const 2
                    i32.shl
                    i32.add
                    local.set 0
                    local.get 1
                    i32.load offset=12
                    i32.const 2147483647
                    i32.eq
                    if  ;; label = @9
                      local.get 1
                      local.get 1
                      i32.load offset=4
                      i32.store offset=12
                      local.get 1
                      i32.const 12
                      i32.add
                      local.set 1
                    end
                    local.get 0
                    i32.const 20
                    i32.sub
                    i32.load
                    i32.const 2147483647
                    i32.eq
                    if (result i32)  ;; label = @9
                      local.get 0
                      i32.const 16
                      i32.sub
                      i32.const 2147483647
                      i32.store
                      local.get 0
                      i32.const 12
                      i32.sub
                    else
                      local.get 0
                    end
                    local.get 1
                    i32.sub
                    i32.const 2
                    i32.shr_s
                    local.set 0
                  end
                  local.get 0
                  i32.const 7
                  i32.eq
                  if  ;; label = @8
                    local.get 1
                    i32.load offset=12
                    local.set 2
                    local.get 1
                    i32.load
                    local.set 6
                    local.get 1
                    i32.load offset=16
                    local.set 0
                    local.get 3
                    local.get 1
                    i32.load offset=4
                    local.tee 5
                    i32.store offset=12
                    local.get 3
                    local.get 0
                    i32.store offset=8
                    local.get 3
                    local.get 6
                    i32.store offset=4
                    local.get 3
                    local.get 2
                    i32.store
                    local.get 3
                    i32.load offset=16
                    local.set 1
                    local.get 0
                    i64.extend_i32_s
                    local.get 2
                    i64.extend_i32_s
                    i64.sub
                    local.tee 16
                    i64.const 0
                    i64.gt_s
                    local.get 5
                    i64.extend_i32_s
                    local.get 6
                    i64.extend_i32_s
                    i64.sub
                    local.tee 17
                    i64.const 0
                    i64.gt_s
                    i32.and
                    local.get 16
                    local.get 17
                    i64.or
                    i64.const 2147483648
                    i64.lt_u
                    i32.and
                    local.get 0
                    i32.const 2147483647
                    i32.ne
                    i32.and
                    local.get 5
                    i32.const 2147483647
                    i32.ne
                    i32.and
                    local.tee 0
                    i32.eqz
                    if  ;; label = @9
                      block  ;; label = @10
                        local.get 1
                        i32.const 1
                        i32.add
                        i32.const 2
                        i32.lt_u
                        br_if 0 (;@10;)
                        local.get 1
                        i32.const 1
                        i32.atomic.rmw.sub
                        i32.const 1
                        i32.ne
                        br_if 0 (;@10;)
                        local.get 3
                        i32.load offset=16
                        call $free_if_nonzero_208
                      end
                      local.get 3
                      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                      v128.store align=4
                      local.get 3
                      i32.const -1
                      i32.store offset=16
                      br 3 (;@6;)
                    end
                    block  ;; label = @9
                      local.get 1
                      i32.const 1
                      i32.add
                      i32.const 2
                      i32.lt_u
                      br_if 0 (;@9;)
                      local.get 1
                      i32.const 1
                      i32.atomic.rmw.sub
                      i32.const 1
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 3
                      i32.load offset=16
                      call $free_if_nonzero_208
                    end
                    local.get 3
                    i32.const 0
                    i32.store offset=16
                    br 2 (;@6;)
                  end
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 3
                      i32.load offset=16
                      local.tee 2
                      i32.const 1
                      i32.add
                      i32.const 2
                      i32.lt_u
                      br_if 0 (;@9;)
                      local.get 2
                      i32.load offset=4
                      local.get 0
                      i32.eq
                      br_if 1 (;@8;)
                      local.get 2
                      i32.const 1
                      i32.add
                      i32.const 2
                      i32.lt_u
                      br_if 0 (;@9;)
                      local.get 2
                      i32.const 1
                      i32.atomic.rmw.sub
                      i32.const 1
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 3
                      i32.load offset=16
                      call $free_if_nonzero_208
                    end
                    i32.const 0
                    local.set 2
                    local.get 0
                    i32.const 7
                    i32.ge_s
                    if  ;; label = @9
                      local.get 0
                      i32.const 536870908
                      i32.ge_u
                      br_if 4 (;@5;)
                      local.get 0
                      i32.const 2
                      i32.shl
                      i32.const 16
                      i32.add
                      i32.const 2
                      call $fn_313
                      local.tee 2
                      i32.const 1
                      i32.atomic.store
                      local.get 2
                      i64.const 0
                      i64.store offset=8 align=4
                      local.get 2
                      local.get 0
                      i32.store offset=4
                    end
                    local.get 3
                    local.get 2
                    i32.store offset=16
                  end
                  local.get 3
                  local.get 2
                  call $fn_5461
                  local.tee 2
                  i32.store offset=16
                  local.get 0
                  i32.const 2
                  i32.shl
                  local.tee 0
                  if  ;; label = @8
                    local.get 2
                    i32.const 16
                    i32.add
                    local.get 1
                    local.get 0
                    memory.copy
                  end
                  local.get 3
                  local.get 3
                  i32.load offset=16
                  local.tee 5
                  i32.load offset=16
                  local.tee 10
                  i32.store offset=4
                  local.get 5
                  i32.const 20
                  i32.add
                  local.set 2
                  i32.const -2147483647
                  local.set 7
                  i32.const 2147483647
                  local.set 8
                  loop  ;; label = @8
                    local.get 2
                    local.tee 6
                    i32.const 8
                    i32.add
                    local.set 1
                    block  ;; label = @9
                      local.get 2
                      i32.load offset=4
                      local.tee 2
                      i32.const 0
                      i32.le_s
                      if  ;; label = @10
                        local.get 1
                        local.set 0
                        br 1 (;@9;)
                      end
                      local.get 7
                      local.get 1
                      local.get 2
                      i32.const 3
                      i32.shl
                      i32.add
                      local.tee 0
                      i32.const 4
                      i32.sub
                      i32.load
                      local.tee 12
                      local.get 7
                      local.get 12
                      i32.gt_s
                      select
                      local.set 7
                      local.get 8
                      local.get 1
                      i32.load
                      local.tee 1
                      local.get 1
                      local.get 8
                      i32.gt_s
                      select
                      local.set 8
                      local.get 2
                      local.get 11
                      i32.add
                      local.set 11
                    end
                    local.get 13
                    i32.const 1
                    i32.add
                    local.set 13
                    local.get 0
                    i32.const 4
                    i32.add
                    local.set 2
                    local.get 0
                    i32.load offset=4
                    i32.const 2147483647
                    i32.ne
                    br_if 0 (;@8;)
                  end
                  local.get 6
                  i32.load
                  local.set 0
                  local.get 5
                  local.get 11
                  i32.store offset=12
                  local.get 5
                  local.get 13
                  i32.store offset=8
                  local.get 3
                  local.get 0
                  i32.store offset=12
                  local.get 3
                  local.get 7
                  i32.store offset=8
                  local.get 3
                  local.get 8
                  i32.store
                  block  ;; label = @8
                    local.get 7
                    i64.extend_i32_s
                    local.get 8
                    i64.extend_i32_s
                    i64.sub
                    local.tee 16
                    i64.const 0
                    i64.le_s
                    br_if 0 (;@8;)
                    local.get 0
                    i64.extend_i32_s
                    local.get 10
                    i64.extend_i32_s
                    i64.sub
                    local.tee 17
                    i64.const 0
                    i64.le_s
                    br_if 0 (;@8;)
                    i32.const 1
                    local.set 0
                    local.get 16
                    local.get 17
                    i64.or
                    i64.const 2147483648
                    i64.lt_u
                    br_if 2 (;@6;)
                  end
                  block  ;; label = @8
                    local.get 5
                    i32.const 1
                    i32.add
                    i32.const 2
                    i32.lt_u
                    br_if 0 (;@8;)
                    local.get 5
                    i32.const 1
                    i32.atomic.rmw.sub
                    i32.const 1
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 3
                    i32.load offset=16
                    call $free_if_nonzero_208
                  end
                end
                local.get 3
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store align=4
                local.get 3
                i32.const -1
                i32.store offset=16
                i32.const 0
                local.set 0
              end
              local.get 9
              i32.const 16
              i32.add
              global.set 0
              local.get 0
              br 1 (;@4;)
            end
            local.get 9
            i32.const 88
            i32.store offset=4
            local.get 9
            i32.const 56146
            i32.store
            i32.const 122359
            local.get 9
            call $fn_231
            unreachable
          end
          br 1 (;@2;)
        end
        local.get 0
        i32.const -1
        i32.eq
        local.get 0
        i32.const 2
        i32.gt_s
        i32.or
      end
      local.set 5
      local.get 4
      i32.load offset=1024
      local.set 0
      local.get 4
      i32.const 0
      i32.store offset=1024
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      call $free_if_nonzero_208
    end
    local.get 4
    i32.const 1168
    i32.add
    global.set 0
    local.get 5)
  ;; Function 1369
  ;; Public source: SkSL::ConstructorCompound::Make(SkSL::Context const&, SkSL::Position, SkSL::Type const&, SkSL::ExpressionArray) | src/sksl/ir/SkSLConstructorCompound.cpp | match: exact
  (func $fn_1369 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const -64
    i32.add
    local.tee 5
    global.set 0
    local.get 3
    i32.const 8
    i32.add
    local.set 10
    block  ;; label = @1
      block  ;; label = @2
        local.get 3
        i32.load offset=12
        local.tee 9
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 10
          i32.load
          i32.load
          local.set 4
          block  ;; label = @4
            local.get 2
            local.get 2
            i32.load
            i32.load offset=92
            call_indirect (type 1)
            i32.eqz
            if  ;; label = @5
              local.get 2
              local.get 2
              i32.load
              i32.load offset=104
              call_indirect (type 1)
              i32.eqz
              br_if 1 (;@4;)
              local.get 4
              i32.load offset=12
              local.tee 4
              local.get 2
              local.get 4
              i32.load
              i32.load offset=28
              call_indirect (type 3)
              i32.eqz
              br_if 1 (;@4;)
            end
            local.get 3
            i32.load offset=12
            i32.eqz
            br_if 3 (;@1;)
            local.get 3
            i32.load offset=8
            i32.load
            local.get 1
            i32.load
            i32.store offset=4
            local.get 3
            i32.load offset=12
            i32.eqz
            br_if 3 (;@1;)
            local.get 10
            i32.load
            local.tee 0
            i32.load
            local.set 4
            local.get 0
            i32.const 0
            i32.store
            br 2 (;@2;)
          end
          local.get 3
          i32.load offset=12
          local.set 9
        end
        local.get 10
        i32.load
        local.set 7
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load offset=4
            i32.load8_u offset=28
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 9
            i32.eqz
            br_if 1 (;@3;)
            local.get 9
            i32.const 1
            i32.sub
            i32.const 1073741823
            i32.and
            local.tee 8
            i32.const 1
            i32.add
            local.tee 12
            i32.const 3
            i32.and
            local.set 15
            local.get 7
            local.set 4
            local.get 8
            i32.const 3
            i32.ge_u
            if  ;; label = @5
              local.get 12
              i32.const 2147483644
              i32.and
              local.set 16
              i32.const 0
              local.set 12
              loop  ;; label = @6
                i32.const 1
                local.set 8
                i32.const 1
                local.set 14
                local.get 4
                i32.load
                local.tee 11
                i32.load offset=8
                i32.const 29
                i32.eq
                if  ;; label = @7
                  local.get 11
                  i32.load offset=28
                  local.set 14
                end
                local.get 4
                i32.load offset=4
                local.tee 11
                i32.load offset=8
                i32.const 29
                i32.eq
                if (result i32)  ;; label = @7
                  local.get 11
                  i32.load offset=28
                else
                  i32.const 1
                end
                local.get 6
                local.get 14
                i32.add
                i32.add
                local.set 14
                i32.const 1
                local.set 6
                local.get 4
                i32.load offset=8
                local.tee 11
                i32.load offset=8
                i32.const 29
                i32.eq
                if  ;; label = @7
                  local.get 11
                  i32.load offset=28
                  local.set 8
                end
                local.get 4
                i32.load offset=12
                local.tee 11
                i32.load offset=8
                i32.const 29
                i32.eq
                if  ;; label = @7
                  local.get 11
                  i32.load offset=28
                  local.set 6
                end
                local.get 4
                i32.const 16
                i32.add
                local.set 4
                local.get 8
                local.get 14
                i32.add
                local.get 6
                i32.add
                local.set 6
                local.get 12
                i32.const 4
                i32.add
                local.tee 12
                local.get 16
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 15
            if  ;; label = @5
              loop  ;; label = @6
                i32.const 1
                local.set 8
                local.get 4
                i32.load
                local.tee 12
                i32.load offset=8
                i32.const 29
                i32.eq
                if  ;; label = @7
                  local.get 12
                  i32.load offset=28
                  local.set 8
                end
                local.get 4
                i32.const 4
                i32.add
                local.set 4
                local.get 6
                local.get 8
                i32.add
                local.set 6
                local.get 13
                i32.const 1
                i32.add
                local.tee 13
                local.get 15
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 6
            local.get 9
            i32.le_s
            br_if 0 (;@4;)
            local.get 5
            i64.const 17179869184
            i64.store offset=32 align=4
            local.get 5
            local.get 5
            i32.const 20
            i32.add
            local.tee 8
            i32.store offset=28
            block  ;; label = @5
              local.get 6
              i32.const 0
              i32.le_s
              br_if 0 (;@5;)
              local.get 5
              i32.const 20
              i32.add
              local.set 8
              local.get 6
              i32.const 3
              i32.lt_u
              br_if 0 (;@5;)
              i32.const 0
              local.set 4
              local.get 6
              i32.const 1073741824
              i32.ge_u
              if  ;; label = @6
                call $fn_230
                local.get 5
                i32.load offset=32
                local.set 4
              end
              local.get 5
              i64.const 1073741823
              i64.store offset=56
              local.get 5
              i32.const 4
              i32.store offset=48
              local.get 5
              i32.const 40
              i32.add
              local.get 5
              i32.const 48
              i32.add
              local.get 4
              local.get 6
              i32.add
              f64.const 0x1p+0 (;=1;)
              call $fn_220
              local.get 5
              i32.load offset=44
              local.set 7
              local.get 5
              i32.load offset=40
              local.set 8
              block  ;; label = @6
                local.get 5
                i32.load offset=32
                i32.const 2
                i32.shl
                local.tee 4
                i32.eqz
                br_if 0 (;@6;)
                local.get 4
                i32.eqz
                br_if 0 (;@6;)
                local.get 8
                local.get 5
                i32.load offset=28
                local.get 4
                memory.copy
              end
              local.get 5
              i32.load8_u offset=36
              i32.const 1
              i32.and
              if  ;; label = @6
                local.get 5
                i32.load offset=28
                call $free_if_nonzero_208
              end
              local.get 5
              local.get 8
              i32.store offset=28
              local.get 5
              local.get 7
              i32.const 1
              i32.shr_u
              i32.const 1
              i32.or
              i32.store offset=36
              local.get 3
              i32.load offset=12
              local.set 9
              local.get 3
              i32.load offset=8
              local.set 7
            end
            local.get 9
            if  ;; label = @5
              local.get 7
              local.get 9
              i32.const 2
              i32.shl
              i32.add
              local.set 9
              loop  ;; label = @6
                block  ;; label = @7
                  local.get 7
                  i32.load
                  local.tee 6
                  i32.load offset=8
                  i32.const 29
                  i32.ne
                  if  ;; label = @8
                    block  ;; label = @9
                      local.get 5
                      i32.load offset=32
                      local.tee 4
                      local.get 5
                      i32.load offset=36
                      i32.const 1
                      i32.shr_u
                      i32.lt_s
                      if  ;; label = @10
                        local.get 7
                        i32.const 0
                        i32.store
                        local.get 8
                        local.get 4
                        i32.const 2
                        i32.shl
                        i32.add
                        local.get 6
                        i32.store
                        br 1 (;@9;)
                      end
                      local.get 4
                      i32.const 1073741823
                      i32.ge_u
                      if  ;; label = @10
                        call $fn_230
                        local.get 5
                        i32.load offset=32
                        local.set 4
                      end
                      local.get 5
                      i64.const 1073741823
                      i64.store offset=56
                      local.get 5
                      i32.const 4
                      i32.store offset=48
                      local.get 5
                      i32.const 40
                      i32.add
                      local.get 5
                      i32.const 48
                      i32.add
                      local.get 4
                      i32.const 1
                      i32.add
                      f64.const 0x1.8p+0 (;=1.5;)
                      call $fn_220
                      local.get 7
                      i32.load
                      local.set 6
                      local.get 5
                      i32.load offset=40
                      local.get 5
                      i32.load offset=32
                      local.get 7
                      i32.const 0
                      i32.store
                      i32.const 2
                      i32.shl
                      local.tee 4
                      i32.add
                      local.get 6
                      i32.store
                      local.get 5
                      i64.load offset=40
                      local.set 17
                      block  ;; label = @10
                        local.get 4
                        i32.eqz
                        local.tee 8
                        br_if 0 (;@10;)
                        local.get 8
                        br_if 0 (;@10;)
                        local.get 17
                        i32.wrap_i64
                        local.get 5
                        i32.load offset=28
                        local.get 4
                        memory.copy
                      end
                      local.get 5
                      i32.load8_u offset=36
                      i32.const 1
                      i32.and
                      if  ;; label = @10
                        local.get 5
                        i32.load offset=28
                        call $free_if_nonzero_208
                      end
                      local.get 5
                      local.get 17
                      i32.wrap_i64
                      local.tee 8
                      i32.store offset=28
                      local.get 5
                      local.get 17
                      i64.const 33
                      i64.shr_u
                      i32.wrap_i64
                      i32.const 1
                      i32.or
                      i32.store offset=36
                      local.get 5
                      i32.load offset=32
                      local.set 4
                    end
                    local.get 5
                    local.get 4
                    i32.const 1
                    i32.add
                    i32.store offset=32
                    br 1 (;@7;)
                  end
                  local.get 6
                  i32.load offset=28
                  local.tee 4
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 6
                  i32.load offset=24
                  local.tee 6
                  local.get 4
                  i32.const 2
                  i32.shl
                  i32.add
                  local.set 15
                  local.get 5
                  i32.load offset=32
                  local.set 4
                  loop  ;; label = @8
                    block  ;; label = @9
                      local.get 4
                      local.get 5
                      i32.load offset=36
                      i32.const 1
                      i32.shr_u
                      i32.lt_s
                      if  ;; label = @10
                        local.get 6
                        i32.load
                        local.set 13
                        local.get 6
                        i32.const 0
                        i32.store
                        local.get 8
                        local.get 4
                        i32.const 2
                        i32.shl
                        i32.add
                        local.get 13
                        i32.store
                        br 1 (;@9;)
                      end
                      local.get 4
                      i32.const 1073741823
                      i32.ge_u
                      if  ;; label = @10
                        call $fn_230
                        local.get 5
                        i32.load offset=32
                        local.set 4
                      end
                      local.get 5
                      i64.const 1073741823
                      i64.store offset=56
                      local.get 5
                      i32.const 4
                      i32.store offset=48
                      local.get 5
                      i32.const 40
                      i32.add
                      local.get 5
                      i32.const 48
                      i32.add
                      local.get 4
                      i32.const 1
                      i32.add
                      f64.const 0x1.8p+0 (;=1.5;)
                      call $fn_220
                      local.get 6
                      i32.load
                      local.set 8
                      local.get 5
                      i32.load offset=40
                      local.get 5
                      i32.load offset=32
                      local.get 6
                      i32.const 0
                      i32.store
                      i32.const 2
                      i32.shl
                      local.tee 4
                      i32.add
                      local.get 8
                      i32.store
                      local.get 5
                      i64.load offset=40
                      local.set 17
                      block  ;; label = @10
                        local.get 4
                        i32.eqz
                        local.tee 8
                        br_if 0 (;@10;)
                        local.get 8
                        br_if 0 (;@10;)
                        local.get 17
                        i32.wrap_i64
                        local.get 5
                        i32.load offset=28
                        local.get 4
                        memory.copy
                      end
                      local.get 5
                      i32.load8_u offset=36
                      i32.const 1
                      i32.and
                      if  ;; label = @10
                        local.get 5
                        i32.load offset=28
                        call $free_if_nonzero_208
                      end
                      local.get 5
                      local.get 17
                      i32.wrap_i64
                      local.tee 8
                      i32.store offset=28
                      local.get 5
                      local.get 17
                      i64.const 33
                      i64.shr_u
                      i32.wrap_i64
                      i32.const 1
                      i32.or
                      i32.store offset=36
                      local.get 5
                      i32.load offset=32
                      local.set 4
                    end
                    local.get 5
                    local.get 4
                    i32.const 1
                    i32.add
                    local.tee 4
                    i32.store offset=32
                    local.get 6
                    i32.const 4
                    i32.add
                    local.tee 6
                    local.get 15
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                local.get 7
                i32.const 4
                i32.add
                local.tee 7
                local.get 9
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 10
            local.get 5
            i32.const 28
            i32.add
            call $fn_342
            local.get 5
            i32.load offset=32
            local.tee 7
            if  ;; label = @5
              local.get 5
              i32.load offset=28
              local.tee 4
              local.get 7
              i32.const 2
              i32.shl
              i32.add
              local.set 6
              loop  ;; label = @6
                local.get 4
                i32.load
                local.set 7
                local.get 4
                i32.const 0
                i32.store
                local.get 7
                if  ;; label = @7
                  local.get 7
                  local.get 7
                  i32.load
                  i32.load offset=4
                  call_indirect (type 0)
                end
                local.get 4
                i32.const 4
                i32.add
                local.tee 4
                local.get 6
                i32.lt_u
                br_if 0 (;@6;)
              end
            end
            local.get 5
            i32.load8_u offset=36
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 5
              i32.load offset=28
              call $free_if_nonzero_208
            end
            local.get 3
            i32.load offset=12
            local.set 9
            local.get 3
            i32.load offset=8
            local.set 7
          end
          local.get 9
          i32.eqz
          br_if 0 (;@3;)
          local.get 7
          local.get 9
          i32.const 2
          i32.shl
          i32.add
          local.set 6
          local.get 1
          i32.load
          local.set 8
          loop  ;; label = @4
            local.get 5
            local.get 8
            i32.store offset=16
            local.get 7
            i32.load
            local.set 4
            local.get 7
            i32.const 0
            i32.store
            local.get 5
            local.get 5
            i32.load offset=16
            i32.store offset=8
            local.get 5
            i32.const 8
            i32.add
            local.get 4
            call $fn_1766
            local.set 9
            local.get 7
            i32.load
            local.set 4
            local.get 7
            local.get 9
            i32.store
            local.get 4
            if  ;; label = @5
              local.get 4
              local.get 4
              i32.load
              i32.load offset=4
              call_indirect (type 0)
            end
            local.get 7
            i32.const 4
            i32.add
            local.tee 7
            local.get 6
            i32.ne
            br_if 0 (;@4;)
          end
        end
        block  ;; label = @3
          local.get 0
          i32.load offset=4
          i32.load8_u offset=28
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          local.get 2
          i32.load
          i32.load offset=108
          call_indirect (type 1)
          br_if 0 (;@3;)
          local.get 3
          i32.load offset=12
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          local.get 3
          i32.load offset=8
          i32.load
          i32.load offset=12
          local.tee 4
          local.get 4
          i32.load
          i32.load offset=92
          call_indirect (type 1)
          local.set 7
          local.get 3
          i32.load offset=12
          local.set 4
          block (result i32)  ;; label = @4
            local.get 7
            i32.eqz
            if  ;; label = @5
              local.get 4
              i32.const 0
              i32.le_s
              br_if 4 (;@1;)
              local.get 10
              i32.load
              i32.load
              local.tee 7
              i32.load offset=8
              i32.const 34
              i32.ne
              br_if 2 (;@3;)
              local.get 7
              i32.const 16
              i32.add
              br 1 (;@4;)
            end
            local.get 4
            i32.const 0
            i32.le_s
            br_if 3 (;@1;)
            local.get 10
            i32.load
          end
          i32.load
          local.set 7
          block  ;; label = @4
            local.get 4
            i32.const 2
            i32.ge_u
            if  ;; label = @5
              i32.const 1
              local.set 4
              loop  ;; label = @6
                local.get 4
                i32.const 2
                i32.shl
                local.tee 6
                local.get 3
                i32.load offset=8
                i32.add
                i32.load
                i32.load offset=12
                local.tee 8
                local.get 8
                i32.load
                i32.load offset=92
                call_indirect (type 1)
                local.set 9
                local.get 3
                i32.load offset=12
                local.set 8
                block (result i32)  ;; label = @7
                  local.get 9
                  if  ;; label = @8
                    local.get 4
                    local.get 8
                    i32.ge_s
                    br_if 7 (;@1;)
                    local.get 10
                    i32.load
                    local.get 6
                    i32.add
                    br 1 (;@7;)
                  end
                  local.get 4
                  local.get 8
                  i32.ge_s
                  br_if 6 (;@1;)
                  local.get 10
                  i32.load
                  local.get 6
                  i32.add
                  i32.load
                  local.tee 6
                  i32.load offset=8
                  i32.const 34
                  i32.ne
                  br_if 4 (;@3;)
                  local.get 6
                  i32.const 16
                  i32.add
                end
                i32.load
                local.get 7
                call $fn_1370
                i32.eqz
                br_if 3 (;@3;)
                local.get 4
                i32.const 1
                i32.add
                local.tee 4
                local.get 3
                i32.load offset=12
                i32.lt_s
                br_if 0 (;@6;)
              end
              br 1 (;@4;)
            end
            local.get 7
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 5
          local.get 1
          i32.load
          i32.store offset=12
          local.get 5
          local.get 7
          i32.load offset=4
          local.tee 1
          i32.store offset=20
          local.get 7
          i32.load
          i32.load offset=24
          local.set 3
          local.get 5
          local.get 1
          i32.store offset=4
          local.get 7
          local.get 5
          i32.const 4
          i32.add
          local.get 3
          call_indirect (type 3)
          local.set 1
          local.get 5
          local.get 5
          i32.load offset=12
          i32.store
          local.get 5
          local.get 2
          local.get 1
          call $fn_1225
          local.set 4
          br 1 (;@2;)
        end
        local.get 1
        local.get 2
        local.get 3
        call $fn_5463
        local.set 4
      end
      local.get 5
      i32.const -64
      i32.sub
      global.set 0
      local.get 4
      return
    end
    unreachable)
  ;; Function 1370
  ;; Public source: SkSL::Analysis::IsSameExpressionTree(SkSL::Expression const&, SkSL::Expression const&) | src/sksl/analysis/SkSLIsSameExpressionTree.cpp | match: exact
  (func $fn_1370 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=8
      local.get 1
      i32.load offset=8
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.const 8
      i32.add
      local.set 5
      loop  ;; label = @2
        local.get 0
        i32.load offset=12
        local.tee 2
        local.get 1
        i32.load offset=12
        local.get 2
        i32.load
        i32.load offset=28
        call_indirect (type 3)
        i32.eqz
        br_if 1 (;@1;)
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 5
                          i32.load
                          local.tee 2
                          i32.const 27
                          i32.sub
                          br_table 1 (;@10;) 1 (;@10;) 1 (;@10;) 1 (;@10;) 1 (;@10;) 1 (;@10;) 1 (;@10;) 1 (;@10;) 1 (;@10;) 10 (;@1;) 2 (;@9;) 10 (;@1;) 10 (;@1;) 3 (;@8;) 0 (;@11;) 10 (;@1;) 10 (;@1;) 10 (;@1;) 4 (;@7;) 10 (;@1;) 5 (;@6;) 10 (;@1;) 10 (;@1;) 6 (;@5;) 10 (;@1;)
                        end
                        local.get 0
                        f64.load offset=16
                        local.get 1
                        f64.load offset=16
                        f64.eq
                        local.set 4
                        br 9 (;@1;)
                      end
                      local.get 2
                      local.get 1
                      i32.load offset=8
                      i32.ne
                      br_if 8 (;@1;)
                      local.get 3
                      i32.const 8
                      i32.add
                      local.get 0
                      local.get 0
                      i32.load
                      i32.load offset=36
                      call_indirect (type 2)
                      local.get 3
                      local.get 1
                      local.get 1
                      i32.load
                      i32.load offset=36
                      call_indirect (type 2)
                      local.get 3
                      i32.load offset=12
                      local.tee 0
                      local.get 3
                      i32.load offset=4
                      i32.ne
                      br_if 8 (;@1;)
                      local.get 0
                      i32.eqz
                      if  ;; label = @10
                        i32.const 1
                        local.set 4
                        br 9 (;@1;)
                      end
                      i32.const 0
                      local.set 0
                      loop  ;; label = @10
                        local.get 0
                        local.get 3
                        i32.load offset=4
                        i32.ge_u
                        br_if 6 (;@4;)
                        local.get 0
                        i32.const 2
                        i32.shl
                        local.tee 1
                        local.get 3
                        i32.load offset=8
                        i32.add
                        i32.load
                        local.get 3
                        i32.load
                        local.get 1
                        i32.add
                        i32.load
                        call $fn_1370
                        local.tee 4
                        i32.eqz
                        br_if 9 (;@1;)
                        local.get 0
                        i32.const 1
                        i32.add
                        local.tee 0
                        local.get 3
                        i32.load offset=12
                        i32.lt_u
                        br_if 0 (;@10;)
                      end
                      br 8 (;@1;)
                    end
                    local.get 0
                    i32.load offset=16
                    local.get 1
                    i32.load offset=16
                    i32.ne
                    br_if 7 (;@1;)
                    i32.const 24
                    local.set 2
                    br 5 (;@3;)
                  end
                  local.get 0
                  i32.load offset=20
                  local.get 1
                  i32.load offset=20
                  call $fn_1370
                  i32.eqz
                  br_if 6 (;@1;)
                  i32.const 16
                  local.set 2
                  br 4 (;@3;)
                end
                local.get 0
                i32.load8_u offset=16
                local.get 1
                i32.load8_u offset=16
                i32.ne
                br_if 5 (;@1;)
                i32.const 20
                local.set 2
                br 3 (;@3;)
              end
              local.get 0
              i32.load8_u offset=24
              local.tee 2
              local.get 1
              i32.load8_u offset=24
              i32.ne
              br_if 4 (;@1;)
              local.get 0
              i32.const 20
              i32.add
              local.get 1
              i32.const 20
              i32.add
              local.get 2
              call $fn_219
              br_if 4 (;@1;)
              i32.const 16
              local.set 2
              br 2 (;@3;)
            end
            local.get 0
            i32.load offset=16
            local.get 1
            i32.load offset=16
            i32.eq
            local.set 4
            br 3 (;@1;)
          end
          unreachable
        end
        local.get 0
        local.get 2
        i32.add
        i32.load
        local.tee 0
        i32.const 8
        i32.add
        local.set 5
        local.get 0
        i32.load offset=8
        local.get 1
        local.get 2
        i32.add
        i32.load
        local.tee 1
        i32.load offset=8
        i32.eq
        br_if 0 (;@2;)
      end
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0
    local.get 4)
  ;; Function 1371
  ;; Direct callers in the API: pencil_text_blob_make_from_rsxform
  (func $fn_1371 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 384
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=304
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load8_u offset=32
        i32.const 3
        i32.and
        i32.eqz
        if  ;; label = @3
          local.get 1
          local.get 1
          i32.const 36
          i32.add
          local.get 1
          i32.load offset=20
          i32.const 1
          i32.shl
          i32.const 3
          local.get 2
          i32.const 304
          i32.add
          call $fn_2572
          drop
          local.get 0
          local.get 1
          v128.load64_splat offset=24 align=4
          local.get 2
          v128.load offset=304
          f32x4.add
          v128.store align=4
          br 1 (;@2;)
        end
        local.get 1
        i32.load offset=20
        local.set 3
        local.get 2
        i32.const 0
        i32.store offset=300
        local.get 2
        i32.const 0
        i32.store offset=40
        block (result i32)  ;; label = @3
          i32.const 0
          local.get 3
          i32.eqz
          br_if 0 (;@3;)
          drop
          i32.const 0
          call $free_if_nonzero_208
          block  ;; label = @4
            local.get 3
            i32.const 17
            i32.ge_s
            if  ;; label = @5
              local.get 3
              i32.const 16
              call $fn_277
              local.set 4
              local.get 2
              local.get 3
              i32.store offset=300
              local.get 2
              local.get 4
              i32.store offset=40
              br 1 (;@4;)
            end
            local.get 2
            local.get 3
            i32.store offset=300
            local.get 2
            local.get 2
            i32.const 44
            i32.add
            local.tee 4
            i32.const 0
            local.get 3
            i32.const 0
            i32.gt_s
            local.tee 6
            select
            i32.store offset=40
            local.get 6
            br_if 0 (;@4;)
            local.get 3
            br 1 (;@3;)
          end
          local.get 4
          i32.const -1
          i32.xor
          local.get 3
          i32.const 4
          i32.shl
          local.get 4
          i32.add
          local.tee 3
          local.get 4
          i32.const 16
          i32.add
          local.tee 5
          local.get 3
          local.get 5
          i32.gt_u
          select
          i32.add
          i32.const -16
          i32.and
          i32.const 16
          i32.add
          local.tee 3
          if  ;; label = @4
            local.get 4
            i32.const 0
            local.get 3
            memory.fill
          end
          local.get 2
          i32.load offset=40
          local.set 5
          local.get 2
          i32.load offset=300
        end
        local.set 4
        local.get 2
        local.get 1
        i32.load offset=20
        i32.store offset=340
        local.get 2
        local.get 1
        i32.const 36
        i32.add
        local.tee 6
        i32.store offset=336
        local.get 2
        local.get 4
        i32.store offset=332
        local.get 2
        local.get 5
        i32.store offset=328
        local.get 2
        i64.const 0
        i64.store offset=8
        local.get 2
        i64.const 0
        i64.store offset=24 align=4
        local.get 2
        local.get 2
        i64.load offset=336 align=4
        i64.store offset=16
        local.get 2
        local.get 2
        i64.load offset=328 align=4
        i64.store
        local.get 1
        local.get 2
        i32.const 16
        i32.add
        local.get 2
        i32.const 8
        i32.add
        local.get 2
        i32.const 0
        call $fn_924
        block  ;; label = @3
          local.get 1
          i32.load offset=32
          i32.const 3
          i32.and
          local.tee 7
          i32.const 3
          i32.eq
          if  ;; label = @4
            local.get 2
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=304
            local.get 1
            i32.load offset=20
            local.tee 4
            i32.eqz
            br_if 1 (;@3;)
            local.get 6
            local.get 4
            i32.const 1
            i32.shl
            i32.const 3
            i32.add
            i32.const -4
            i32.and
            i32.add
            local.set 4
            i32.const 0
            local.set 3
            loop  ;; label = @5
              local.get 3
              local.get 2
              i32.load offset=300
              i32.ge_s
              br_if 4 (;@1;)
              local.get 2
              i32.load offset=40
              local.set 5
              local.get 2
              i64.const 69784829952
              i64.store offset=368
              local.get 2
              v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
              v128.store offset=352
              local.get 2
              v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
              v128.store offset=336
              local.get 2
              i32.const 336
              i32.add
              local.get 4
              local.get 3
              i32.const 4
              i32.shl
              local.tee 6
              i32.add
              call $fn_1774
              local.get 2
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=24 align=8
              local.get 2
              i32.const 24
              i32.add
              local.tee 7
              local.get 5
              local.get 6
              i32.add
              call $fn_259
              drop
              local.get 2
              i32.const 304
              i32.add
              local.get 7
              call $fn_338
              local.get 3
              i32.const 1
              i32.add
              local.tee 3
              local.get 1
              i32.load offset=20
              i32.lt_u
              br_if 0 (;@5;)
            end
            br 1 (;@3;)
          end
          i32.const 0
          local.set 3
          local.get 2
          i32.const 0
          i32.store offset=24
          local.get 1
          i32.load offset=20
          local.set 4
          local.get 2
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=304
          local.get 4
          i32.eqz
          br_if 0 (;@3;)
          local.get 6
          local.get 4
          i32.const 1
          i32.shl
          i32.const 3
          i32.add
          i32.const -4
          i32.and
          i32.add
          local.tee 5
          i32.const 4
          i32.add
          local.get 2
          i32.const 24
          i32.add
          local.get 7
          i32.const 2
          i32.eq
          local.tee 6
          select
          local.set 4
          local.get 7
          i32.const 316432
          i32.add
          i32.load8_u
          local.tee 7
          i32.const 0
          local.get 6
          select
          i32.const 2
          i32.shl
          local.set 6
          loop  ;; label = @4
            local.get 3
            local.get 2
            i32.load offset=300
            i32.ge_s
            br_if 3 (;@1;)
            local.get 2
            local.get 4
            local.get 5
            v128.load32_zero
            v128.load32_lane 1
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            i8x16.shuffle 0 1 2 3 4 5 6 7 0 1 2 3 4 5 6 7
            local.get 2
            i32.load offset=40
            local.get 3
            i32.const 4
            i32.shl
            i32.add
            v128.load align=4
            f32x4.add
            v128.store offset=336
            local.get 4
            local.get 6
            i32.add
            local.set 4
            local.get 5
            local.get 7
            i32.const 2
            i32.shl
            i32.add
            local.set 5
            local.get 2
            i32.const 304
            i32.add
            local.get 2
            i32.const 336
            i32.add
            call $fn_338
            local.get 3
            i32.const 1
            i32.add
            local.tee 3
            local.get 1
            i32.load offset=20
            i32.lt_u
            br_if 0 (;@4;)
          end
        end
        local.get 0
        local.get 1
        v128.load64_splat offset=24 align=4
        local.get 2
        v128.load offset=304
        f32x4.add
        v128.store align=4
        local.get 2
        i32.load offset=300
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.load offset=40
        local.tee 0
        local.get 2
        i32.const 44
        i32.add
        i32.eq
        br_if 0 (;@2;)
        local.get 0
        call $free_if_nonzero_208
      end
      local.get 2
      i32.const 384
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 1372
  ;; Public source: SkFont::SkFont() | src/core/SkFont.cpp | match: likely
  ;; Direct call path from pencil_font_make_default
  ;; Direct callers in the API: pencil_font_make_default
  (func $via_font_make_default_1372 (type 1) (param i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    i32.const 2
    i32.store8 offset=18
    local.get 0
    i32.const 288
    i32.store16 offset=16
    local.get 0
    i32.const 0
    i32.store offset=12
    local.get 0
    i64.const 4575657222503137280
    i64.store offset=4 align=4
    local.get 0
    i32.const 0
    i32.store
    local.get 2
    i32.const 12
    i32.add
    call $fn_3439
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
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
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
    i32.const 16
    i32.add
    global.set 0
    local.get 0)
  ;; Function 1373
  ;; Public source: png_read_finish_row | third_party/externals/libpng/pngrutil.c | match: exact
  (func $fn_1373 (type 0) (param i32)
    (local i32 i32 i32 i32 i32 i32)
    local.get 0
    local.get 0
    i32.load offset=376
    i32.const 1
    i32.add
    local.tee 4
    i32.store offset=376
    block  ;; label = @1
      local.get 4
      local.get 0
      i32.load offset=360
      i32.lt_u
      br_if 0 (;@1;)
      local.get 0
      i32.load8_u offset=428
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store offset=376
        local.get 0
        i32.load offset=368
        i32.const 1
        i32.add
        local.tee 4
        if  ;; label = @3
          local.get 0
          i32.load offset=384
          i32.const 0
          local.get 4
          memory.fill
        end
        block  ;; label = @3
          local.get 0
          i32.load8_u offset=429
          local.tee 5
          i32.const 1
          i32.add
          local.tee 4
          i32.const 255
          i32.and
          local.tee 1
          i32.const 6
          i32.gt_u
          br_if 0 (;@3;)
          local.get 0
          local.get 1
          i32.const 314264
          i32.add
          i32.load8_u
          local.tee 2
          local.get 0
          i32.load offset=352
          i32.add
          local.get 1
          i32.const 314271
          i32.add
          i32.load8_u
          i32.const -1
          i32.xor
          i32.add
          local.tee 6
          local.get 2
          i32.div_u
          i32.store offset=372
          block  ;; label = @4
            local.get 0
            i32.load8_u offset=216
            i32.const 2
            i32.and
            br_if 0 (;@4;)
            local.get 0
            local.get 1
            i32.const 314278
            i32.add
            i32.load8_u
            local.tee 3
            local.get 0
            i32.load offset=356
            i32.add
            local.get 1
            i32.const 314285
            i32.add
            i32.load8_u
            i32.const -1
            i32.xor
            i32.add
            local.tee 1
            local.get 3
            i32.div_u
            i32.store offset=360
            local.get 2
            local.get 6
            i32.le_u
            local.get 1
            local.get 3
            i32.ge_u
            i32.and
            br_if 0 (;@4;)
            local.get 5
            i32.const 2
            i32.add
            local.tee 4
            i32.const 255
            i32.and
            local.tee 1
            i32.const 6
            i32.gt_u
            br_if 1 (;@3;)
            local.get 0
            local.get 1
            i32.const 314264
            i32.add
            i32.load8_u
            local.tee 2
            local.get 0
            i32.load offset=352
            i32.add
            local.get 1
            i32.const 314271
            i32.add
            i32.load8_u
            i32.const -1
            i32.xor
            i32.add
            local.tee 6
            local.get 2
            i32.div_u
            i32.store offset=372
            local.get 0
            i32.load8_u offset=216
            i32.const 2
            i32.and
            br_if 0 (;@4;)
            local.get 0
            local.get 1
            i32.const 314278
            i32.add
            i32.load8_u
            local.tee 3
            local.get 0
            i32.load offset=356
            i32.add
            local.get 1
            i32.const 314285
            i32.add
            i32.load8_u
            i32.const -1
            i32.xor
            i32.add
            local.tee 1
            local.get 3
            i32.div_u
            i32.store offset=360
            local.get 2
            local.get 6
            i32.le_u
            local.get 1
            local.get 3
            i32.ge_u
            i32.and
            br_if 0 (;@4;)
            local.get 5
            i32.const 3
            i32.add
            local.tee 4
            i32.const 255
            i32.and
            local.tee 1
            i32.const 6
            i32.gt_u
            br_if 1 (;@3;)
            local.get 0
            local.get 1
            i32.const 314264
            i32.add
            i32.load8_u
            local.tee 2
            local.get 0
            i32.load offset=352
            i32.add
            local.get 1
            i32.const 314271
            i32.add
            i32.load8_u
            i32.const -1
            i32.xor
            i32.add
            local.tee 6
            local.get 2
            i32.div_u
            i32.store offset=372
            local.get 0
            i32.load8_u offset=216
            i32.const 2
            i32.and
            br_if 0 (;@4;)
            local.get 0
            local.get 1
            i32.const 314278
            i32.add
            i32.load8_u
            local.tee 3
            local.get 0
            i32.load offset=356
            i32.add
            local.get 1
            i32.const 314285
            i32.add
            i32.load8_u
            i32.const -1
            i32.xor
            i32.add
            local.tee 1
            local.get 3
            i32.div_u
            i32.store offset=360
            local.get 2
            local.get 6
            i32.le_u
            local.get 1
            local.get 3
            i32.ge_u
            i32.and
            br_if 0 (;@4;)
            local.get 5
            i32.const 4
            i32.add
            local.tee 4
            i32.const 255
            i32.and
            local.tee 1
            i32.const 6
            i32.gt_u
            br_if 1 (;@3;)
            local.get 0
            local.get 1
            i32.const 314264
            i32.add
            i32.load8_u
            local.tee 2
            local.get 0
            i32.load offset=352
            i32.add
            local.get 1
            i32.const 314271
            i32.add
            i32.load8_u
            i32.const -1
            i32.xor
            i32.add
            local.tee 6
            local.get 2
            i32.div_u
            i32.store offset=372
            local.get 0
            i32.load8_u offset=216
            i32.const 2
            i32.and
            br_if 0 (;@4;)
            local.get 0
            local.get 1
            i32.const 314278
            i32.add
            i32.load8_u
            local.tee 3
            local.get 0
            i32.load offset=356
            i32.add
            local.get 1
            i32.const 314285
            i32.add
            i32.load8_u
            i32.const -1
            i32.xor
            i32.add
            local.tee 1
            local.get 3
            i32.div_u
            i32.store offset=360
            local.get 2
            local.get 6
            i32.le_u
            local.get 1
            local.get 3
            i32.ge_u
            i32.and
            br_if 0 (;@4;)
            local.get 5
            i32.const 5
            i32.add
            local.tee 4
            i32.const 255
            i32.and
            local.tee 1
            i32.const 6
            i32.gt_u
            br_if 1 (;@3;)
            local.get 0
            local.get 1
            i32.const 314264
            i32.add
            i32.load8_u
            local.tee 2
            local.get 0
            i32.load offset=352
            i32.add
            local.get 1
            i32.const 314271
            i32.add
            i32.load8_u
            i32.const -1
            i32.xor
            i32.add
            local.tee 6
            local.get 2
            i32.div_u
            i32.store offset=372
            local.get 0
            i32.load8_u offset=216
            i32.const 2
            i32.and
            br_if 0 (;@4;)
            local.get 0
            local.get 1
            i32.const 314278
            i32.add
            i32.load8_u
            local.tee 3
            local.get 0
            i32.load offset=356
            i32.add
            local.get 1
            i32.const 314285
            i32.add
            i32.load8_u
            i32.const -1
            i32.xor
            i32.add
            local.tee 1
            local.get 3
            i32.div_u
            i32.store offset=360
            local.get 2
            local.get 6
            i32.le_u
            local.get 1
            local.get 3
            i32.ge_u
            i32.and
            br_if 0 (;@4;)
            local.get 5
            i32.const 6
            i32.add
            local.tee 4
            i32.const 255
            i32.and
            local.tee 1
            i32.const 6
            i32.gt_u
            br_if 1 (;@3;)
            local.get 0
            local.get 1
            i32.const 314264
            i32.add
            i32.load8_u
            local.tee 2
            local.get 0
            i32.load offset=352
            i32.add
            local.get 1
            i32.const 314271
            i32.add
            i32.load8_u
            i32.const -1
            i32.xor
            i32.add
            local.tee 6
            local.get 2
            i32.div_u
            i32.store offset=372
            local.get 0
            i32.load8_u offset=216
            i32.const 2
            i32.and
            br_if 0 (;@4;)
            local.get 0
            local.get 1
            i32.const 314278
            i32.add
            i32.load8_u
            local.tee 3
            local.get 0
            i32.load offset=356
            i32.add
            local.get 1
            i32.const 314285
            i32.add
            i32.load8_u
            i32.const -1
            i32.xor
            i32.add
            local.tee 1
            local.get 3
            i32.div_u
            i32.store offset=360
            local.get 2
            local.get 6
            i32.le_u
            local.get 1
            local.get 3
            i32.ge_u
            i32.and
            br_if 0 (;@4;)
            local.get 5
            i32.const 7
            i32.add
            local.set 4
            local.get 5
            i32.const 249
            i32.lt_u
            br_if 1 (;@3;)
            local.get 0
            local.get 4
            i32.const 255
            i32.and
            local.tee 1
            i32.const 314264
            i32.add
            i32.load8_u
            local.tee 2
            local.get 0
            i32.load offset=352
            i32.add
            local.get 1
            i32.const 314271
            i32.add
            i32.load8_u
            i32.const -1
            i32.xor
            i32.add
            local.tee 6
            local.get 2
            i32.div_u
            i32.store offset=372
            local.get 0
            i32.load8_u offset=216
            i32.const 2
            i32.and
            br_if 0 (;@4;)
            local.get 0
            local.get 1
            i32.const 314278
            i32.add
            i32.load8_u
            local.tee 3
            local.get 0
            i32.load offset=356
            i32.add
            local.get 1
            i32.const 314285
            i32.add
            i32.load8_u
            i32.const -1
            i32.xor
            i32.add
            local.tee 1
            local.get 3
            i32.div_u
            i32.store offset=360
            local.get 2
            local.get 6
            i32.le_u
            local.get 1
            local.get 3
            i32.ge_u
            i32.and
            br_if 0 (;@4;)
            local.get 5
            i32.const 8
            i32.add
            local.tee 4
            i32.const 255
            i32.and
            local.tee 5
            i32.const 6
            i32.gt_u
            br_if 1 (;@3;)
            local.get 0
            local.get 5
            i32.const 314264
            i32.add
            i32.load8_u
            local.tee 1
            local.get 0
            i32.load offset=352
            i32.add
            local.get 5
            i32.const 314271
            i32.add
            i32.load8_u
            i32.const -1
            i32.xor
            i32.add
            local.get 1
            i32.div_u
            i32.store offset=372
            local.get 0
            i32.load8_u offset=216
            i32.const 2
            i32.and
            br_if 0 (;@4;)
            local.get 0
            local.get 5
            i32.const 314278
            i32.add
            i32.load8_u
            local.tee 1
            local.get 0
            i32.load offset=356
            i32.add
            local.get 5
            i32.const 314285
            i32.add
            i32.load8_u
            i32.const -1
            i32.xor
            i32.add
            local.get 1
            i32.div_u
            i32.store offset=360
          end
          local.get 0
          local.get 4
          i32.store8 offset=429
          return
        end
        local.get 0
        local.get 4
        i32.store8 offset=429
      end
      block  ;; label = @2
        local.get 0
        i32.load8_u offset=212
        i32.const 8
        i32.and
        br_if 0 (;@2;)
        local.get 0
        i32.const 0
        i32.const 0
        call $fn_3465
        local.get 0
        i32.const 0
        i32.store offset=236
        local.get 0
        i32.load offset=212
        local.tee 4
        i32.const 8
        i32.and
        br_if 0 (;@2;)
        local.get 0
        local.get 4
        i32.const 8
        i32.or
        i32.store offset=212
        local.get 0
        local.get 0
        i32.load offset=208
        i32.const 8
        i32.or
        i32.store offset=208
      end
      local.get 0
      i32.load offset=220
      i32.const 1229209940
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.const 0
      i32.store offset=228
      local.get 0
      i64.const 0
      i64.store offset=220 align=4
      local.get 0
      local.get 0
      i32.load offset=404
      i32.const 0
      call $fn_343
      drop
    end)
  ;; Function 1374
  ;; Public source: png_gamma_correct | third_party/externals/libpng/png.c | match: close
  (func $fn_1374 (type 5) (param i32 i32 i32) (result i32)
    (local i32)
    local.get 1
    i32.const 1
    i32.sub
    local.set 3
    block  ;; label = @1
      local.get 0
      i32.load8_u offset=432
      i32.const 8
      i32.eq
      if  ;; label = @2
        local.get 3
        i32.const 253
        i32.le_u
        if (result i32)  ;; label = @3
          local.get 1
          f64.convert_i32_u
          f64.const 0x1.fep+7 (;=255;)
          f64.div
          local.get 2
          f64.convert_i32_s
          f64.const 0x1.4f8b588e368f1p-17 (;=1e-05;)
          f64.mul
          call $via_image_encode_to_bytes_334
          f64.const 0x1.fep+7 (;=255;)
          f64.mul
          f64.const 0x1p-1 (;=0.5;)
          f64.add
          f64.floor
          i32.trunc_sat_f64_u
        else
          local.get 1
        end
        i32.const 255
        i32.and
        local.set 1
        br 1 (;@1;)
      end
      local.get 3
      i32.const 65533
      i32.gt_u
      br_if 0 (;@1;)
      local.get 1
      f64.convert_i32_u
      f64.const 0x1.fffep+15 (;=65535;)
      f64.div
      local.get 2
      f64.convert_i32_s
      f64.const 0x1.4f8b588e368f1p-17 (;=1e-05;)
      f64.mul
      call $via_image_encode_to_bytes_334
      f64.const 0x1.fffep+15 (;=65535;)
      f64.mul
      f64.const 0x1p-1 (;=0.5;)
      f64.add
      f64.floor
      i32.trunc_sat_f64_u
      local.set 1
    end
    local.get 1
    i32.const 65535
    i32.and)
  ;; Function 1375
  ;; Public source: SkString::reset() | src/core/SkString.cpp | match: likely
  (func $fn_1375 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.load
    local.set 1
    local.get 0
    i32.const 1853300
    i32.store
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const 1853300
      i32.eq
      br_if 0 (;@1;)
      local.get 1
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      call $free
    end)
  ;; Function 1376
  ;; Public source: SkPathBuilder::addRRect(SkRRect const&, SkPathDirection, unsigned int) | src/core/SkPathBuilder.cpp | match: close
  ;; Direct callers in the API: pencil_path_builder_add_rrect
  (func $fn_1376 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 160
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.load offset=48
            br_table 0 (;@4;) 0 (;@4;) 1 (;@3;) 2 (;@2;)
          end
          local.get 0
          local.get 1
          local.get 2
          local.get 3
          i32.const 1
          i32.add
          i32.const 1
          i32.shr_u
          call $fn_1045
          drop
          br 2 (;@1;)
        end
        local.get 0
        local.get 1
        local.get 2
        local.get 3
        i32.const 1
        i32.shr_u
        call $fn_2074
        br 1 (;@1;)
      end
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              i32.load offset=304
              br_table 2 (;@3;) 0 (;@5;) 1 (;@4;)
            end
            local.get 0
            i32.load offset=300
            i32.load8_u
            local.get 0
            local.get 4
            i32.const 4
            i32.add
            local.get 1
            local.get 2
            local.get 3
            call $fn_2136
            i32.const 1
            call $fn_977
            drop
            i32.eqz
            br_if 2 (;@2;)
            br 3 (;@1;)
          end
          local.get 0
          local.get 4
          i32.const 4
          i32.add
          local.get 1
          local.get 2
          local.get 3
          call $fn_2136
          i32.const 1
          call $fn_977
          drop
          br 2 (;@1;)
        end
        local.get 0
        local.get 4
        i32.const 4
        i32.add
        local.get 1
        local.get 2
        local.get 3
        call $fn_2136
        i32.const 1
        call $fn_977
        drop
      end
      local.get 0
      local.get 2
      i32.store8 offset=406
      local.get 0
      i32.const 2
      i32.store8 offset=404
      local.get 0
      local.get 3
      i32.const 7
      i32.and
      i32.store8 offset=405
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 2
            br_table 2 (;@2;) 1 (;@3;) 0 (;@4;)
          end
          unreachable
        end
        i32.const 1
        local.set 2
      end
      local.get 0
      local.get 2
      i32.store offset=392
    end
    local.get 4
    i32.const 160
    i32.add
    global.set 0
    local.get 0)
  ;; Function 1377
  ;; Public source: png_benign_error | third_party/externals/libpng/pngerror.c | match: close
  (func $fn_1377 (type 2) (param i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 224
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    i32.load offset=208
    i32.const 32768
    i32.and
    local.set 2
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load8_u offset=214
          i32.const 16
          i32.and
          if  ;; label = @4
            block  ;; label = @5
              local.get 2
              i32.eqz
              br_if 0 (;@5;)
              local.get 0
              i32.load offset=380
              local.tee 2
              i32.eqz
              br_if 0 (;@5;)
              local.get 2
              local.get 3
              local.get 1
              call $fn_2077
              local.get 0
              i32.load offset=172
              local.tee 1
              br_if 2 (;@3;)
              local.get 3
              call $via_image_encode_to_bytes_869
              br 3 (;@2;)
            end
            local.get 0
            i32.load offset=172
            local.tee 2
            i32.eqz
            if  ;; label = @5
              local.get 1
              call $via_image_encode_to_bytes_869
              br 3 (;@2;)
            end
            local.get 0
            local.get 1
            local.get 2
            call_indirect (type 2)
            br 2 (;@2;)
          end
          local.get 2
          if  ;; label = @4
            local.get 0
            i32.load offset=380
            br_if 3 (;@1;)
          end
          local.get 0
          local.get 1
          call $fn_284
          unreachable
        end
        local.get 0
        local.get 3
        local.get 1
        call_indirect (type 2)
      end
      local.get 3
      i32.const 224
      i32.add
      global.set 0
      return
    end
    local.get 0
    local.get 1
    call $fn_758
    unreachable)
  ;; Function 1378
  ;; Public source: cf2_glyphpath_curveTo | third_party/externals/freetype/src/psaux/psaux.c | match: exact
  (func $fn_1378 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i64 i64 i64 i64)
    global.get 0
    i32.const -64
    i32.add
    local.tee 7
    global.set 0
    local.get 0
    local.get 0
    i32.load offset=11716
    local.get 0
    i32.load offset=11720
    local.get 1
    local.get 2
    local.get 7
    i32.const 20
    i32.add
    local.get 7
    i32.const 16
    i32.add
    call $fn_3494
    local.get 0
    local.get 3
    local.get 4
    local.get 5
    local.get 6
    local.get 7
    i32.const 12
    i32.add
    local.get 7
    i32.const 8
    i32.add
    call $fn_3494
    local.get 0
    i32.load offset=4
    local.tee 9
    local.get 9
    i32.load offset=16
    local.get 4
    local.get 2
    i32.sub
    i32.const 16
    i32.shr_s
    local.get 1
    i32.const 16
    i32.shr_s
    i32.mul
    local.get 3
    local.get 1
    i32.sub
    i32.const 16
    i32.shr_s
    local.get 2
    i32.const 16
    i32.shr_s
    i32.mul
    i32.sub
    i32.add
    i32.store offset=16
    local.get 7
    local.get 7
    i32.load offset=20
    local.tee 8
    local.get 0
    i32.load offset=11716
    i32.add
    local.tee 10
    i32.store
    local.get 7
    local.get 7
    i32.load offset=16
    local.tee 13
    local.get 0
    i32.load offset=11720
    i32.add
    local.tee 9
    i32.store offset=4
    local.get 7
    i32.load offset=8
    local.set 11
    local.get 7
    i32.load offset=12
    local.set 12
    local.get 2
    local.get 13
    i32.add
    local.set 2
    local.get 1
    local.get 8
    i32.add
    local.set 1
    local.get 0
    i32.load8_u offset=11663
    if  ;; label = @1
      local.get 7
      i32.const 1
      i32.store offset=56
      local.get 7
      local.get 0
      i64.load offset=11724 align=4
      i64.store offset=24
      local.get 0
      i32.load8_u offset=20
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 0
        i32.load offset=11732
        local.get 0
        i32.load offset=11736
        call $fn_1786
      end
      local.get 0
      i64.load32_s offset=11640
      local.set 14
      local.get 0
      i64.load32_s offset=11644
      local.set 15
      local.get 0
      i32.const 8
      i32.add
      local.get 9
      call $fn_1231
      local.set 8
      local.get 7
      local.get 0
      i32.load offset=11652
      local.get 8
      i64.extend_i32_s
      local.tee 16
      local.get 0
      i32.load
      local.tee 8
      i64.load32_s offset=72
      i64.mul
      local.tee 17
      local.get 17
      i64.const 63
      i64.shr_s
      i64.add
      i64.const 32768
      i64.add
      i64.const 16
      i64.shr_u
      i32.wrap_i64
      i32.add
      local.get 15
      local.get 9
      i64.extend_i32_s
      i64.mul
      local.tee 15
      local.get 15
      i64.const 63
      i64.shr_s
      i64.add
      i64.const 32768
      i64.add
      i64.const 16
      i64.shr_u
      local.get 14
      local.get 10
      i64.extend_i32_s
      i64.mul
      local.tee 14
      local.get 14
      i64.const 63
      i64.shr_s
      i64.add
      i64.const 32768
      i64.add
      i64.const 16
      i64.shr_u
      i64.add
      i64.extend32_s
      local.tee 14
      local.get 8
      i64.load32_s offset=64
      i64.mul
      local.tee 15
      local.get 15
      i64.const 63
      i64.shr_s
      i64.add
      i64.const 32768
      i64.add
      i64.const 16
      i64.shr_u
      i32.wrap_i64
      i32.add
      i32.store offset=32
      local.get 7
      local.get 8
      i64.load32_s offset=76
      local.get 16
      i64.mul
      local.tee 15
      local.get 15
      i64.const 63
      i64.shr_s
      i64.add
      i64.const 32768
      i64.add
      i64.const 16
      i64.shr_u
      i32.wrap_i64
      local.get 0
      i32.load offset=11656
      local.get 14
      local.get 8
      i64.load32_s offset=68
      i64.mul
      local.tee 14
      local.get 14
      i64.const 63
      i64.shr_s
      i64.add
      i64.const 32768
      i64.add
      i64.const 16
      i64.shr_u
      i32.wrap_i64
      i32.add
      i32.add
      i32.store offset=36
      local.get 0
      i32.load offset=4
      local.tee 8
      local.get 7
      i32.const 24
      i32.add
      local.get 8
      i32.load
      call_indirect (type 2)
      local.get 7
      i64.load offset=32
      local.set 14
      local.get 0
      local.get 10
      i64.extend_i32_u
      local.get 9
      i64.extend_i32_u
      i64.const 32
      i64.shl
      i64.or
      i64.store offset=11700 align=4
      local.get 0
      local.get 14
      i64.store offset=11724 align=4
      local.get 0
      local.get 1
      i64.extend_i32_u
      local.get 2
      i64.extend_i32_u
      i64.const 32
      i64.shl
      i64.or
      i64.store offset=11708 align=4
      local.get 0
      i32.const 1
      i32.store8 offset=11660
      local.get 0
      i32.const 0
      i32.store8 offset=11663
    end
    local.get 0
    i32.load8_u offset=11740
    if  ;; label = @1
      local.get 0
      local.get 0
      i32.const 8
      i32.add
      local.get 7
      local.get 1
      local.get 2
      i32.const 0
      call $fn_2082
    end
    local.get 0
    i32.const 4
    i32.store offset=11744
    local.get 0
    i32.const 1
    i32.store8 offset=11740
    local.get 7
    i64.load
    local.set 14
    local.get 0
    local.get 6
    local.get 11
    i32.add
    i32.store offset=11776
    local.get 0
    local.get 5
    local.get 12
    i32.add
    i32.store offset=11772
    local.get 0
    local.get 4
    local.get 11
    i32.add
    i32.store offset=11768
    local.get 0
    local.get 3
    local.get 12
    i32.add
    i32.store offset=11764
    local.get 0
    local.get 14
    i64.store offset=11748 align=4
    local.get 0
    local.get 1
    i64.extend_i32_u
    local.get 2
    i64.extend_i32_u
    i64.const 32
    i64.shl
    i64.or
    i64.store offset=11756 align=4
    local.get 0
    i32.load offset=11672
    local.tee 1
    i32.load8_u offset=5
    if  ;; label = @1
      local.get 0
      i32.const 8
      i32.add
      local.get 0
      i32.load offset=11664
      local.get 0
      i32.load offset=11668
      local.get 1
      local.get 0
      i32.load offset=11676
      i32.const 0
      call $fn_2081
    end
    local.get 0
    local.get 6
    i32.store offset=11720
    local.get 0
    local.get 5
    i32.store offset=11716
    local.get 7
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 1379
  ;; Public source: ps_parser_to_token | third_party/externals/freetype/src/psaux/psaux.c | match: exact
  ;; Initial table slot: 1660
  (func $fn_1379 (type 2) (param i32 i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 1
    i64.const 0
    i64.store align=4
    local.get 1
    i32.const 0
    i32.store offset=8
    local.get 0
    local.get 0
    i32.load offset=8
    call $fn_608
    local.get 3
    local.get 0
    i32.load
    local.tee 2
    i32.store offset=12
    local.get 0
    i32.load offset=8
    local.tee 5
    local.get 2
    i32.gt_u
    if  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 2
                    i32.load8_u
                    local.tee 4
                    i32.const 123
                    i32.ne
                    if  ;; label = @9
                      local.get 4
                      i32.const 91
                      i32.eq
                      br_if 1 (;@8;)
                      local.get 4
                      i32.const 40
                      i32.ne
                      br_if 2 (;@7;)
                      local.get 1
                      local.get 2
                      i32.store
                      local.get 1
                      i32.const 2
                      i32.store offset=8
                      local.get 3
                      i32.const 12
                      i32.add
                      local.get 5
                      call $fn_3496
                      br_if 3 (;@6;)
                      br 4 (;@5;)
                    end
                    local.get 1
                    local.get 2
                    i32.store
                    local.get 1
                    i32.const 3
                    i32.store offset=8
                    local.get 3
                    i32.const 12
                    i32.add
                    local.get 5
                    call $fn_5645
                    i32.eqz
                    br_if 3 (;@5;)
                    br 2 (;@6;)
                  end
                  local.get 1
                  local.get 2
                  i32.store
                  local.get 1
                  i32.const 3
                  i32.store offset=8
                  local.get 0
                  local.get 2
                  i32.const 1
                  i32.add
                  i32.store
                  local.get 0
                  local.get 5
                  call $fn_608
                  block  ;; label = @8
                    local.get 0
                    i32.load
                    local.tee 2
                    local.get 5
                    i32.ge_u
                    br_if 0 (;@8;)
                    i32.const 1
                    local.set 4
                    loop  ;; label = @9
                      local.get 0
                      i32.load offset=12
                      br_if 1 (;@8;)
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            local.get 2
                            i32.load8_u
                            i32.const 91
                            i32.sub
                            br_table 1 (;@11;) 2 (;@10;) 0 (;@12;) 2 (;@10;)
                          end
                          local.get 4
                          i32.const 1
                          i32.gt_s
                          if  ;; label = @12
                            local.get 4
                            i32.const 1
                            i32.sub
                            local.set 4
                            br 2 (;@10;)
                          end
                          local.get 3
                          local.get 2
                          i32.const 1
                          i32.add
                          local.tee 2
                          i32.store offset=12
                          local.get 1
                          local.get 2
                          i32.store offset=4
                          br 9 (;@2;)
                        end
                        local.get 4
                        i32.const 1
                        i32.add
                        local.set 4
                      end
                      local.get 0
                      call $fn_3497
                      local.get 0
                      local.get 0
                      i32.load offset=8
                      call $fn_608
                      local.get 0
                      i32.load
                      local.tee 2
                      local.get 5
                      i32.lt_u
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 3
                  local.get 2
                  i32.store offset=12
                  br 1 (;@6;)
                end
                local.get 1
                local.get 2
                i32.store
                local.get 1
                i32.const 4
                i32.const 1
                local.get 2
                i32.load8_u
                i32.const 47
                i32.eq
                select
                i32.store offset=8
                local.get 0
                call $fn_3497
                local.get 3
                local.get 0
                i32.load
                local.tee 2
                i32.store offset=12
                local.get 0
                i32.load offset=12
                i32.eqz
                br_if 2 (;@4;)
              end
              local.get 1
              i32.load offset=4
              local.set 2
              br 2 (;@3;)
            end
            local.get 3
            i32.load offset=12
            local.set 2
          end
          local.get 1
          local.get 2
          i32.store offset=4
        end
        local.get 2
        br_if 0 (;@2;)
        local.get 1
        i32.const 0
        i32.store offset=8
        local.get 1
        i32.const 0
        i32.store
      end
      local.get 0
      local.get 3
      i32.load offset=12
      i32.store
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 1380
  ;; Public source: cff_index_init | third_party/externals/freetype/src/cff/cff.c | match: exact
  (func $fn_1380 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    local.get 1
    i32.load offset=28
    local.set 10
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=20 align=4
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=4 align=4
    local.get 0
    local.get 1
    i32.store
    local.get 0
    local.get 1
    i32.load offset=8
    i32.store offset=4
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        block (result i32)  ;; label = @3
          local.get 3
          if  ;; label = @4
            local.get 1
            local.get 5
            i32.const 12
            i32.add
            call $fn_496
            local.set 6
            local.get 5
            i32.load offset=12
            br_if 2 (;@2;)
            i32.const 5
            br 1 (;@3;)
          end
          local.get 1
          local.get 5
          i32.const 12
          i32.add
          call $fn_332
          local.set 6
          local.get 5
          i32.load offset=12
          br_if 1 (;@2;)
          i32.const 3
        end
        i32.store offset=8
        i32.const 0
        local.set 3
        local.get 6
        i32.eqz
        br_if 1 (;@1;)
        local.get 1
        local.get 5
        i32.const 12
        i32.add
        local.tee 12
        call $fn_564
        local.set 4
        local.get 5
        i32.load offset=12
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 4
          i32.const 5
          i32.sub
          i32.const 255
          i32.and
          i32.const 252
          i32.lt_u
          br_if 0 (;@3;)
          local.get 0
          local.get 4
          i32.store8 offset=16
          local.get 0
          local.get 6
          i32.store offset=12
          local.get 0
          local.get 0
          i32.load offset=8
          local.get 0
          i32.load offset=4
          local.get 6
          i32.const 1
          i32.add
          local.get 4
          i32.mul
          i32.add
          i32.add
          i32.store offset=20
          local.get 5
          local.get 1
          local.get 4
          local.get 6
          i32.mul
          call $fn_695
          local.tee 4
          i32.store offset=12
          local.get 4
          br_if 1 (;@2;)
          global.get 0
          i32.const 16
          i32.sub
          local.tee 8
          global.set 0
          block  ;; label = @4
            local.get 0
            i32.load
            local.get 8
            i32.const 12
            i32.add
            local.get 0
            i32.load8_u offset=16
            call $fn_760
            local.tee 13
            br_if 0 (;@4;)
            local.get 0
            i32.load8_u offset=16
            local.tee 9
            i32.eqz
            br_if 0 (;@4;)
            i32.const 0
            local.set 6
            local.get 9
            i32.const 4
            i32.ge_u
            if  ;; label = @5
              local.get 9
              i32.const 252
              i32.and
              local.set 14
              loop  ;; label = @6
                local.get 6
                local.tee 4
                i32.const 4
                i32.add
                local.set 6
                local.get 7
                i32.const 4
                i32.add
                local.tee 7
                local.get 14
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 8
              i32.const 12
              i32.add
              local.get 4
              i32.add
              local.tee 4
              i32.load8_u
              i32.const 16
              i32.shl
              local.get 4
              i32.load8_u offset=1
              i32.const 8
              i32.shl
              i32.or
              local.get 4
              i32.load8_u offset=2
              i32.or
              i32.const 8
              i32.shl
              local.get 4
              i32.load8_u offset=3
              i32.or
              local.set 7
            end
            local.get 9
            i32.const 3
            i32.and
            local.tee 4
            i32.eqz
            br_if 0 (;@4;)
            loop  ;; label = @5
              local.get 8
              i32.const 12
              i32.add
              local.get 6
              i32.add
              i32.load8_u
              local.get 7
              i32.const 8
              i32.shl
              i32.or
              local.set 7
              local.get 6
              i32.const 1
              i32.add
              local.set 6
              local.get 11
              i32.const 1
              i32.add
              local.tee 11
              local.get 4
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 12
          local.get 13
          i32.store
          local.get 8
          i32.const 16
          i32.add
          global.set 0
          local.get 5
          i32.load offset=12
          br_if 1 (;@2;)
          local.get 7
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          local.get 7
          i32.const 1
          i32.sub
          local.tee 4
          i32.store offset=24
          local.get 5
          block (result i32)  ;; label = @4
            local.get 2
            if  ;; label = @5
              local.get 1
              local.get 4
              local.get 0
              i32.const 32
              i32.add
              call $fn_726
              br 1 (;@4;)
            end
            local.get 1
            local.get 4
            call $fn_695
          end
          local.tee 1
          i32.store offset=12
          local.get 1
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 5
        i32.const 8
        i32.store offset=12
      end
      local.get 0
      i32.load offset=28
      local.tee 1
      if  ;; label = @2
        local.get 10
        local.get 1
        local.get 10
        i32.load offset=8
        call_indirect (type 2)
      end
      local.get 0
      i32.const 0
      i32.store offset=28
      local.get 5
      i32.load offset=12
      local.set 3
    end
    local.get 5
    i32.const 16
    i32.add
    global.set 0
    local.get 3)
  ;; Function 1381
  (func $fn_1381 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32)
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load8_u
        local.tee 3
        i32.const 255
        i32.ne
        if  ;; label = @3
          local.get 3
          i32.const 30
          i32.ne
          br_if 1 (;@2;)
          local.get 1
          local.get 0
          i32.load offset=8
          local.get 2
          i32.const 0
          call $fn_2602
          return
        end
        local.get 1
        i32.load8_u offset=1
        i32.const 24
        i32.shl
        local.tee 0
        local.get 1
        i32.load8_u offset=4
        local.get 1
        i32.load8_u offset=2
        i32.const 16
        i32.shl
        i32.or
        local.get 1
        i32.load8_u offset=3
        i32.const 8
        i32.shl
        i32.or
        i32.or
        local.tee 1
        local.get 2
        i32.eqz
        br_if 1 (;@1;)
        drop
        local.get 2
        i32.const 2
        i32.shl
        local.tee 2
        i32.const 159616
        i32.add
        i32.load
        i32.const 0
        local.get 1
        i32.sub
        local.get 1
        local.get 0
        i32.const 0
        i32.lt_s
        select
        i32.lt_s
        if  ;; label = @3
          i32.const 2147483647
          i32.const -2147483647
          local.get 1
          i32.const 0
          i32.gt_s
          select
          return
        end
        local.get 2
        i32.const 159568
        i32.add
        i32.load
        local.get 1
        i32.mul
        return
      end
      local.get 1
      i32.const 1
      i32.add
      local.set 4
      local.get 0
      i32.load offset=8
      local.set 0
      block (result i32)  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 3
              i32.const 28
              i32.sub
              br_table 0 (;@5;) 1 (;@4;) 2 (;@3;)
            end
            block  ;; label = @5
              local.get 1
              i32.const 3
              i32.add
              local.get 0
              i32.le_u
              br_if 0 (;@5;)
              local.get 0
              local.get 4
              i32.lt_u
              br_if 0 (;@5;)
              i32.const 0
              br 3 (;@2;)
            end
            local.get 1
            i32.load16_u offset=1 align=1
            local.tee 0
            i32.const 8
            i32.shl
            local.get 0
            i32.const 8
            i32.shr_u
            i32.or
            i32.extend16_s
            br 2 (;@2;)
          end
          block  ;; label = @4
            local.get 1
            i32.const 5
            i32.add
            local.get 0
            i32.le_u
            br_if 0 (;@4;)
            local.get 0
            local.get 4
            i32.lt_u
            br_if 0 (;@4;)
            i32.const 0
            br 2 (;@2;)
          end
          local.get 1
          i32.load offset=1 align=1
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
          br 1 (;@2;)
        end
        local.get 3
        i32.const 139
        i32.sub
        local.get 3
        i32.const 246
        i32.le_u
        br_if 0 (;@2;)
        drop
        local.get 0
        local.get 4
        i32.lt_u
        local.get 1
        i32.const 2
        i32.add
        local.get 0
        i32.le_u
        i32.or
        local.set 0
        local.get 3
        i32.const 250
        i32.le_u
        if  ;; label = @3
          i32.const 0
          local.get 0
          i32.eqz
          br_if 1 (;@2;)
          drop
          local.get 4
          i32.load8_u
          local.get 3
          i32.const 8
          i32.shl
          i32.or
          i32.const 63124
          i32.sub
          br 1 (;@2;)
        end
        i32.const 0
        local.get 0
        i32.eqz
        br_if 0 (;@2;)
        drop
        i32.const 64148
        local.get 4
        i32.load8_u
        local.get 3
        i32.const 8
        i32.shl
        i32.or
        i32.sub
      end
      local.set 0
      local.get 2
      if  ;; label = @2
        local.get 2
        i32.const 2
        i32.shl
        local.tee 1
        i32.const 159616
        i32.add
        i32.load
        local.get 0
        local.get 0
        i32.const 31
        i32.shr_s
        local.tee 2
        i32.xor
        local.get 2
        i32.sub
        i32.const 16
        i32.shl
        i32.lt_s
        if  ;; label = @3
          i32.const 2147483647
          i32.const -2147483647
          local.get 0
          i32.const 0
          i32.gt_s
          select
          return
        end
        local.get 1
        i32.const 159568
        i32.add
        i32.load
        local.get 0
        i32.mul
        local.set 0
      end
      i32.const 2147483647
      local.get 0
      i32.const 32767
      i32.gt_s
      br_if 0 (;@1;)
      drop
      i32.const -2147483647
      local.get 0
      i32.const 16
      i32.shl
      local.get 0
      i32.const -32767
      i32.lt_s
      select
    end)
  ;; Function 1382
  ;; Public source: Compute_Funcs | third_party/externals/freetype/src/truetype/truetype.c | match: likely
  (func $fn_1382 (type 0) (param i32)
    (local i32 i32 i32 i32 i32)
    local.get 0
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 0
        block (result i32)  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load16_s offset=252
            local.tee 3
            local.get 0
            i32.load16_s offset=248
            local.tee 5
            i32.mul
            local.get 0
            i32.load16_s offset=254
            local.tee 2
            local.get 0
            i32.load16_s offset=250
            local.tee 4
            i32.mul
            i32.add
            i32.const -8192
            i32.sub
            i32.const 14
            i32.shr_s
            local.tee 1
            i32.const 16381
            i32.le_s
            if  ;; label = @5
              local.get 1
              i32.const 5460
              i32.add
              i32.const 10920
              i32.gt_u
              br_if 1 (;@4;)
              local.get 0
              i32.const 0
              i32.store offset=468
              i32.const 0
              br 2 (;@3;)
            end
            local.get 0
            local.get 2
            i32.const 2
            i32.shl
            i32.store offset=472
            local.get 0
            local.get 3
            i32.const 2
            i32.shl
            i32.store offset=468
            local.get 3
            i32.const 16384
            i32.eq
            if  ;; label = @5
              i32.const 1526
              local.set 1
              i32.const 1525
              br 4 (;@1;)
            end
            local.get 2
            i32.const 16384
            i32.ne
            br_if 2 (;@2;)
            i32.const 1528
            local.set 1
            i32.const 1527
            br 3 (;@1;)
          end
          local.get 0
          local.get 3
          i32.const 16
          i32.shl
          local.get 1
          i32.div_s
          i32.store offset=468
          local.get 2
          i32.const 16
          i32.shl
          local.get 1
          i32.div_s
        end
        i32.store offset=472
      end
      i32.const 1530
      local.set 1
      i32.const 1529
    end
    i32.store offset=492
    local.get 0
    local.get 1
    i32.store offset=488
    block  ;; label = @1
      local.get 5
      i32.const 16384
      i32.eq
      if  ;; label = @2
        local.get 0
        i32.const 1531
        i32.store offset=476
        br 1 (;@1;)
      end
      local.get 4
      i32.const 16384
      i32.eq
      if  ;; label = @2
        local.get 0
        i32.const 1532
        i32.store offset=476
        br 1 (;@1;)
      end
      local.get 0
      i32.const 1533
      i32.store offset=476
    end
    block  ;; label = @1
      local.get 0
      i32.load16_u offset=244
      i32.const 16384
      i32.eq
      if  ;; label = @2
        local.get 0
        i32.const 1531
        i32.store offset=480
        br 1 (;@1;)
      end
      local.get 0
      i32.load16_u offset=246
      i32.const 16384
      i32.eq
      if  ;; label = @2
        local.get 0
        i32.const 1532
        i32.store offset=480
        br 1 (;@1;)
      end
      local.get 0
      i32.const 1534
      i32.store offset=480
    end
    block (result i32)  ;; label = @1
      i32.const 0
      local.get 2
      local.get 4
      i32.or
      br_if 0 (;@1;)
      drop
      i32.const 0
      local.get 0
      i32.load offset=516
      br_if 0 (;@1;)
      drop
      i32.const 0
      local.get 0
      i32.load
      local.tee 2
      i32.load offset=96
      i32.load offset=56
      i32.const 40
      i32.ne
      br_if 0 (;@1;)
      drop
      i32.const 0
      local.get 0
      i32.load offset=308
      i32.const 3
      i32.ne
      br_if 0 (;@1;)
      drop
      i32.const 0
      local.get 0
      i32.load offset=520
      i32.const 2
      i32.eq
      br_if 0 (;@1;)
      drop
      local.get 2
      i32.load8_u offset=9
      i32.const 32
      i32.and
      i32.eqz
    end
    local.set 3
    local.get 0
    i32.const 0
    i32.store offset=220
    local.get 0
    local.get 3
    i32.store8 offset=513)
  ;; Function 1383
  ;; Public source: skcpu::Draw::drawRect(SkRect const&, SkPaint const&, SkMatrix const*, SkRect const*) const | src/core/SkDraw.cpp | match: likely
  (func $fn_1383 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 v128 v128 v128 i64)
    global.get 0
    i32.const 2928
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=40
      i32.load8_u offset=41
      br_if 0 (;@1;)
      local.get 5
      local.get 0
      i32.load offset=36
      local.tee 6
      i32.store offset=2900
      local.get 5
      i32.const 0
      i32.store8 offset=2896
      local.get 5
      i32.const 0
      i32.store8 offset=2856
      local.get 3
      if  ;; label = @2
        local.get 5
        i32.const 2888
        i32.add
        local.get 6
        i64.load offset=32 align=4
        i64.store
        local.get 5
        i32.const 2872
        i32.add
        local.get 6
        v128.load offset=16 align=4
        v128.store align=8
        local.get 5
        local.get 6
        v128.load align=4
        v128.store offset=2856 align=8
        local.get 5
        i32.const 1
        i32.store8 offset=2896
        local.get 5
        local.get 5
        i32.const 2856
        i32.add
        local.tee 6
        i32.store offset=2900
        local.get 6
        local.get 3
        call $via_picture_recorder_finish_589
        local.get 0
        i32.load offset=36
        local.set 6
      end
      local.get 5
      i32.const 2848
      i32.add
      local.set 9
      global.get 0
      i32.const 48
      i32.sub
      local.tee 8
      global.set 0
      block  ;; label = @2
        local.get 2
        i32.load
        local.get 2
        i32.load offset=8
        i32.or
        if  ;; label = @3
          i32.const 3
          local.set 7
          br 1 (;@2;)
        end
        local.get 2
        i32.load8_u offset=48
        i32.const 6
        i32.shr_u
        local.tee 10
        i32.const 2
        i32.eq
        local.get 2
        f32.load offset=40
        local.tee 12
        f32.const 0x0p+0 (;=0;)
        f32.eq
        i32.and
        local.set 11
        local.get 6
        i32.load offset=36
        local.tee 7
        i32.const 128
        i32.and
        if  ;; label = @3
          local.get 6
          local.get 6
          call $fn_252
          local.tee 7
          i32.store offset=36
        end
        i32.const 0
        local.get 10
        local.get 11
        select
        local.tee 10
        i32.const 2
        i32.eq
        if  ;; label = @3
          i32.const 3
          local.set 7
          br 1 (;@2;)
        end
        local.get 7
        i32.const 16
        i32.and
        i32.eqz
        if  ;; label = @3
          i32.const 3
          local.set 7
          br 1 (;@2;)
        end
        local.get 10
        i32.eqz
        local.set 7
        local.get 12
        f32.const 0x0p+0 (;=0;)
        f32.eq
        br_if 0 (;@2;)
        local.get 7
        br_if 0 (;@2;)
        local.get 1
        f32.load
        local.get 1
        f32.load offset=8
        f32.lt
        i32.eqz
        if  ;; label = @3
          i32.const 3
          local.set 7
          br 1 (;@2;)
        end
        local.get 1
        f32.load offset=4
        local.get 1
        f32.load offset=12
        f32.lt
        i32.eqz
        if  ;; label = @3
          i32.const 3
          local.set 7
          br 1 (;@2;)
        end
        local.get 2
        i32.load8_u offset=48
        i32.const 48
        i32.and
        if  ;; label = @3
          i32.const 3
          local.set 7
          br 1 (;@2;)
        end
        i32.const 3
        local.set 7
        local.get 2
        f32.load offset=44
        f32.const 0x1.6a09e6p+0 (;=1.41421;)
        f32.lt
        br_if 0 (;@2;)
        local.get 8
        local.get 2
        f32.load offset=40
        local.tee 12
        f32.store offset=28
        local.get 8
        local.get 12
        f32.store offset=24
        local.get 8
        i32.const 1
        i32.store offset=36
        local.get 8
        local.get 8
        i32.const 24
        i32.add
        local.tee 7
        i64.extend_i32_u
        i64.const 4294967296
        i64.or
        local.tee 27
        i64.store offset=16
        local.get 8
        local.get 27
        i64.store offset=40
        local.get 8
        local.get 7
        i32.store offset=32
        local.get 8
        local.get 8
        i64.load offset=32 align=4
        i64.store offset=8
        local.get 6
        local.get 8
        i32.const 16
        i32.add
        local.get 8
        i32.const 8
        i32.add
        call $via_picture_recorder_finish_587
        local.get 8
        f32.load offset=24
        local.set 12
        local.get 9
        local.get 8
        f32.load offset=28
        f32.abs
        f32.store offset=4
        local.get 9
        local.get 12
        f32.abs
        f32.store
        i32.const 2
        local.set 7
      end
      local.get 8
      i32.const 48
      i32.add
      global.set 0
      local.get 7
      local.tee 6
      i32.const 3
      i32.eq
      if  ;; label = @2
        local.get 5
        i32.load offset=2900
        local.set 6
        local.get 5
        i32.const 916276
        i32.store offset=40
        local.get 5
        local.get 0
        i64.load offset=4 align=4
        i64.store offset=44 align=4
        local.get 5
        i32.const 52
        i32.add
        local.set 3
        local.get 0
        i32.load offset=12
        local.tee 4
        if  ;; label = @3
          local.get 4
          i32.const 1
          i32.atomic.rmw.add
          drop
        end
        local.get 3
        local.get 4
        i32.store
        local.get 3
        local.get 0
        i64.load offset=16 align=4
        i64.store offset=4 align=4
        local.get 5
        local.get 0
        i64.load offset=24 align=4
        i64.store offset=64 align=4
        local.get 5
        local.get 0
        i64.load offset=40 align=4
        i64.store offset=80 align=4
        local.get 5
        local.get 0
        i64.load offset=32 align=4
        i64.store offset=72 align=4
        local.get 5
        local.get 6
        i32.store offset=76
        local.get 5
        i32.const 2904
        i32.add
        local.tee 0
        local.get 1
        i32.const 0
        i32.const 0
        call $fn_653
        local.get 5
        i32.const 40
        i32.add
        local.get 0
        local.get 2
        i32.const 0
        i32.const 0
        call $fn_832
        local.get 0
        call $fn_217
        drop
        local.get 5
        i32.const 916276
        i32.store offset=40
        local.get 3
        call $fn_211
        drop
        br 1 (;@1;)
      end
      local.get 5
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=2832 align=8
      local.get 0
      i32.load offset=36
      local.get 5
      i32.const 2
      i32.store offset=2828
      local.get 5
      i32.const 2
      i32.store offset=2820
      local.get 5
      local.get 4
      local.get 1
      local.get 3
      select
      i32.store offset=2816
      local.get 5
      local.get 5
      i32.const 2832
      i32.add
      i32.store offset=2824
      local.get 5
      local.get 5
      i64.load offset=2824 align=4
      i64.store offset=32
      local.get 5
      local.get 5
      i64.load offset=2816 align=4
      i64.store offset=24
      local.get 5
      i32.const 32
      i32.add
      local.get 5
      i32.const 24
      i32.add
      call $fn_362
      block  ;; label = @2
        local.get 5
        f32.load offset=2832
        local.tee 13
        local.get 5
        i32.const 2840
        i32.add
        f32.load
        local.tee 12
        f32.gt
        i32.eqz
        if  ;; label = @3
          local.get 12
          local.set 15
          local.get 13
          local.set 12
          br 1 (;@2;)
        end
        local.get 5
        local.get 13
        f32.store offset=2840
        local.get 5
        local.get 12
        f32.store offset=2832
        local.get 13
        local.set 15
      end
      block  ;; label = @2
        local.get 5
        f32.load offset=2836
        local.tee 14
        local.get 5
        f32.load offset=2844
        local.tee 13
        f32.gt
        i32.eqz
        if  ;; label = @3
          local.get 13
          local.set 16
          local.get 14
          local.set 13
          br 1 (;@2;)
        end
        local.get 5
        local.get 14
        f32.store offset=2844
        local.get 5
        local.get 13
        f32.store offset=2836
        local.get 14
        local.set 16
      end
      local.get 15
      f32x4.splat
      local.get 16
      f32x4.replace_lane 1
      local.set 24
      block (result v128)  ;; label = @2
        local.get 12
        f32x4.splat
        local.get 13
        f32x4.replace_lane 1
        local.tee 25
        local.get 2
        i32.load8_u offset=48
        i32.const 192
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        drop
        local.get 2
        f32.load offset=40
        local.tee 12
        f32.const 0x0p+0 (;=0;)
        f32.eq
        if  ;; label = @3
          local.get 24
          v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
          f32x4.add
          local.set 24
          local.get 25
          v128.const i32x4 0xbf800000 0xbf800000 0xbf800000 0xbf800000
          f32x4.add
          br 1 (;@2;)
        end
        local.get 24
        block (result v128)  ;; label = @3
          local.get 6
          i32.const 2
          i32.eq
          if  ;; label = @4
            local.get 5
            v128.load64_zero offset=2848
            br 1 (;@3;)
          end
          local.get 0
          i32.load offset=36
          local.get 5
          local.get 12
          f32.store offset=2804
          local.get 5
          local.get 12
          f32.store offset=2800
          local.get 5
          i32.const 1
          i32.store offset=2908
          local.get 5
          local.get 5
          i32.const 2800
          i32.add
          local.tee 4
          i64.extend_i32_u
          i64.const 4294967296
          i64.or
          local.tee 27
          i64.store offset=16
          local.get 5
          local.get 27
          i64.store offset=40
          local.get 5
          local.get 4
          i32.store offset=2904
          local.get 5
          local.get 5
          i64.load offset=2904 align=4
          i64.store offset=8
          local.get 5
          i32.const 16
          i32.add
          local.get 5
          i32.const 8
          i32.add
          call $via_picture_recorder_finish_587
          local.get 5
          v128.load64_zero offset=2800
          f32x4.abs
        end
        v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
        f32x4.mul
        local.tee 26
        f32x4.add
        local.set 24
        local.get 25
        local.get 26
        f32x4.sub
      end
      local.tee 25
      f32x4.extract_lane 0
      local.tee 12
      f32.const -0x1.fffffep+125 (;=-8.50706e+37;)
      f32.ge
      i32.eqz
      br_if 0 (;@1;)
      local.get 25
      f32x4.extract_lane 1
      local.tee 13
      f32.const -0x1.fffffep+125 (;=-8.50706e+37;)
      f32.ge
      i32.eqz
      br_if 0 (;@1;)
      local.get 24
      v128.const i32x4 0x7e7fffff 0x7e7fffff 0x7e7fffff 0x7e7fffff
      f32x4.le
      v128.not
      i64x2.extend_low_i32x4_s
      local.tee 25
      i32x4.extract_lane 0
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      local.get 25
      i32x4.extract_lane 2
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 0
      local.set 3
      block  ;; label = @2
        local.get 12
        f32.neg
        local.get 12
        local.get 12
        f32.const 0x0p+0 (;=0;)
        f32.lt
        select
        f32.const 0x1.fffcp+14 (;=32767;)
        f32.le
        i32.eqz
        br_if 0 (;@2;)
        local.get 13
        f32.neg
        local.get 13
        local.get 13
        f32.const 0x0p+0 (;=0;)
        f32.lt
        select
        f32.const 0x1.fffcp+14 (;=32767;)
        f32.le
        i32.eqz
        br_if 0 (;@2;)
        local.get 24
        f32x4.extract_lane 0
        local.tee 14
        f32.neg
        local.get 14
        local.get 14
        f32.const 0x0p+0 (;=0;)
        f32.lt
        select
        f32.const 0x1.fffcp+14 (;=32767;)
        f32.le
        i32.eqz
        br_if 0 (;@2;)
        local.get 24
        f32x4.extract_lane 1
        local.tee 14
        f32.neg
        local.get 14
        local.get 14
        f32.const 0x0p+0 (;=0;)
        f32.lt
        select
        f32.const 0x1.fffcp+14 (;=32767;)
        f32.le
        local.set 3
      end
      block  ;; label = @2
        local.get 6
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        br_if 0 (;@2;)
        local.get 5
        i32.load offset=2900
        local.set 6
        local.get 5
        i32.const 916276
        i32.store offset=40
        local.get 5
        local.get 0
        i64.load offset=4 align=4
        i64.store offset=44 align=4
        local.get 5
        i32.const 52
        i32.add
        local.set 3
        local.get 0
        i32.load offset=12
        local.tee 4
        if  ;; label = @3
          local.get 4
          i32.const 1
          i32.atomic.rmw.add
          drop
        end
        local.get 3
        local.get 4
        i32.store
        local.get 3
        local.get 0
        i64.load offset=16 align=4
        i64.store offset=4 align=4
        local.get 5
        local.get 0
        i64.load offset=24 align=4
        i64.store offset=64 align=4
        local.get 5
        local.get 0
        i64.load offset=40 align=4
        i64.store offset=80 align=4
        local.get 5
        local.get 0
        i64.load offset=32 align=4
        i64.store offset=72 align=4
        local.get 5
        local.get 6
        i32.store offset=76
        local.get 5
        i32.const 2904
        i32.add
        local.tee 0
        local.get 1
        i32.const 0
        i32.const 0
        call $fn_653
        local.get 5
        i32.const 40
        i32.add
        local.get 0
        local.get 2
        i32.const 0
        i32.const 0
        call $fn_832
        local.get 0
        call $fn_217
        drop
        local.get 5
        i32.const 916276
        i32.store offset=40
        local.get 3
        call $fn_211
        drop
        br 1 (;@1;)
      end
      local.get 5
      local.get 13
      f32.floor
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
      i32.store offset=2804
      local.get 5
      local.get 12
      f32.floor
      local.tee 12
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      local.get 12
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      f32.lt
      select
      local.tee 12
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      local.get 12
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      f32.gt
      select
      i32.trunc_sat_f32_s
      i32.store offset=2800
      local.get 5
      local.get 24
      f32x4.extract_lane 1
      f32.ceil
      local.tee 12
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      local.get 12
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      f32.lt
      select
      local.tee 12
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      local.get 12
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      f32.gt
      select
      i32.trunc_sat_f32_s
      i32.store offset=2812
      local.get 5
      local.get 24
      f32x4.extract_lane 0
      f32.ceil
      local.tee 12
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      local.get 12
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      f32.lt
      select
      local.tee 12
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      local.get 12
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      f32.gt
      select
      i32.trunc_sat_f32_s
      i32.store offset=2808
      local.get 0
      i32.load offset=40
      local.tee 1
      i32.load8_u offset=40
      local.set 3
      local.get 5
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=40 align=8
      local.get 5
      i32.const 40
      i32.add
      local.get 1
      i32.const 0
      i32.const 20
      local.get 3
      select
      i32.add
      local.get 5
      i32.const 2800
      i32.add
      call $fn_248
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      i32.const 0
      i32.store offset=40
      local.get 5
      i32.load offset=2900
      local.set 1
      local.get 5
      i32.const 2780
      i32.add
      local.get 5
      i32.const 44
      i32.add
      i32.const 2736
      i32.const 2736
      call $fn_375
      local.set 8
      local.get 0
      i32.load offset=36
      local.set 4
      local.get 0
      i32.load offset=32
      local.set 7
      local.get 0
      i32.load offset=40
      i32.load offset=44
      local.tee 3
      if  ;; label = @2
        local.get 3
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
      end
      local.get 0
      i32.const 4
      i32.add
      local.set 9
      local.get 1
      local.get 4
      local.get 1
      select
      local.set 1
      local.get 5
      local.get 3
      i32.store offset=2924
      block  ;; label = @2
        local.get 0
        i32.load offset=44
        local.tee 3
        if  ;; label = @3
          local.get 5
          local.get 3
          v128.load align=4
          v128.store offset=2904 align=8
          br 1 (;@2;)
        end
        local.get 5
        i32.const 2904
        i32.add
        local.tee 3
        i64.const 1056964608
        i64.store offset=8 align=4
        local.get 3
        i64.const 0
        i64.store align=4
      end
      local.get 5
      local.get 9
      local.get 1
      local.get 2
      local.get 8
      i32.const 0
      local.get 5
      i32.const 2924
      i32.add
      local.get 5
      i32.const 2904
      i32.add
      local.get 5
      i32.const 2832
      i32.add
      local.get 7
      call_indirect (type 15)
      i32.store offset=40
      block  ;; label = @2
        local.get 5
        i32.load offset=2924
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
      local.get 2
      i32.load offset=48
      i32.const 1
      i32.and
      local.set 2
      local.get 0
      i32.load offset=40
      local.set 0
      local.get 5
      i32.load offset=40
      local.set 1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 6
              i32.const 1
              i32.sub
              br_table 0 (;@5;) 1 (;@4;) 2 (;@3;)
            end
            local.get 2
            if  ;; label = @5
              local.get 5
              i32.const 2832
              i32.add
              local.set 2
              global.get 0
              i32.const 1120
              i32.sub
              local.tee 3
              global.set 0
              block  ;; label = @6
                local.get 0
                i32.load8_u offset=40
                i32.const 1
                i32.eq
                if  ;; label = @7
                  local.get 2
                  local.get 0
                  local.get 1
                  call $fn_5765
                  br 1 (;@6;)
                end
                local.get 2
                local.get 3
                local.get 0
                local.get 1
                call $fn_1244
                local.tee 0
                i32.load offset=1112
                local.get 0
                i32.load offset=1116
                call $fn_5765
                local.get 0
                i32.const 24
                i32.add
                call $fn_654
                drop
                local.get 0
                call $via_picture_recorder_finish_368
              end
              local.get 3
              i32.const 1120
              i32.add
              global.set 0
              br 3 (;@2;)
            end
            local.get 5
            i32.const 2832
            i32.add
            local.get 0
            local.get 1
            call $fn_1801
            br 2 (;@2;)
          end
          local.get 2
          if  ;; label = @4
            local.get 5
            i32.const 2832
            i32.add
            local.set 2
            local.get 5
            i32.const 2848
            i32.add
            local.set 3
            global.get 0
            i32.const 1120
            i32.sub
            local.tee 4
            global.set 0
            block  ;; label = @5
              local.get 0
              i32.load8_u offset=40
              i32.const 1
              i32.eq
              if  ;; label = @6
                local.get 2
                local.get 3
                local.get 0
                local.get 1
                call $fn_5764
                br 1 (;@5;)
              end
              local.get 2
              local.get 3
              local.get 4
              local.get 0
              local.get 1
              call $fn_1244
              local.tee 0
              i32.load offset=1112
              local.get 0
              i32.load offset=1116
              call $fn_5764
              local.get 0
              i32.const 24
              i32.add
              call $fn_654
              drop
              local.get 0
              call $via_picture_recorder_finish_368
            end
            local.get 4
            i32.const 1120
            i32.add
            global.set 0
            br 2 (;@2;)
          end
          local.get 5
          i32.const 2832
          i32.add
          local.set 3
          local.get 0
          local.set 2
          global.get 0
          i32.const 32
          i32.sub
          local.tee 0
          global.set 0
          block  ;; label = @4
            local.get 5
            i32.const 2848
            i32.add
            local.tee 4
            f32.load
            local.tee 12
            f32.const 0x0p+0 (;=0;)
            f32.lt
            br_if 0 (;@4;)
            local.get 4
            f32.load offset=4
            local.tee 13
            f32.const 0x0p+0 (;=0;)
            f32.lt
            br_if 0 (;@4;)
            local.get 3
            f32.load
            local.set 14
            local.get 3
            f32.load offset=4
            local.set 15
            local.get 3
            f32.load offset=8
            local.set 16
            local.get 0
            local.get 13
            f32.const 0x1p-1 (;=0.5;)
            f32.mul
            local.tee 17
            local.get 3
            f32.load offset=12
            local.tee 20
            f32.add
            local.tee 21
            f32.store offset=28
            local.get 0
            local.get 16
            local.get 12
            f32.const 0x1p-1 (;=0.5;)
            f32.mul
            local.tee 18
            f32.add
            local.tee 19
            f32.store offset=24
            local.get 0
            local.get 15
            local.get 17
            f32.sub
            local.tee 22
            f32.store offset=20
            local.get 0
            local.get 14
            local.get 18
            f32.sub
            local.tee 17
            f32.store offset=16
            block  ;; label = @5
              local.get 16
              local.get 14
              f32.sub
              local.tee 18
              local.get 12
              f32.le
              local.get 20
              local.get 15
              f32.sub
              local.tee 23
              local.get 13
              f32.le
              i32.or
              if  ;; label = @6
                local.get 18
                f32.const 0x0p+0 (;=0;)
                f32.eq
                if  ;; label = @7
                  local.get 0
                  local.get 20
                  f32.store offset=28
                  local.get 0
                  local.get 15
                  f32.store offset=20
                end
                local.get 0
                i32.const 16
                i32.add
                local.set 3
                local.get 23
                f32.const 0x0p+0 (;=0;)
                f32.ne
                br_if 1 (;@5;)
                local.get 0
                local.get 16
                f32.store offset=24
                local.get 0
                local.get 14
                f32.store offset=16
                br 1 (;@5;)
              end
              local.get 0
              local.get 19
              f32.store offset=8
              local.get 0
              local.get 17
              f32.store
              local.get 0
              local.get 22
              f32.store offset=4
              local.get 0
              local.get 13
              local.get 22
              f32.add
              local.tee 14
              f32.store offset=12
              local.get 0
              local.get 2
              local.get 1
              call $fn_1801
              local.get 0
              local.get 21
              f32.store offset=12
              local.get 0
              local.get 21
              local.get 13
              f32.sub
              local.tee 13
              f32.store offset=4
              local.get 0
              local.get 2
              local.get 1
              call $fn_1801
              local.get 0
              local.get 13
              f32.store offset=12
              local.get 0
              local.get 12
              local.get 17
              f32.add
              f32.store offset=8
              local.get 0
              local.get 14
              f32.store offset=4
              local.get 0
              local.get 17
              f32.store
              local.get 0
              local.get 2
              local.get 1
              call $fn_1801
              local.get 0
              local.get 19
              f32.store offset=8
              local.get 0
              local.get 19
              local.get 12
              f32.sub
              f32.store
              local.get 0
              local.set 3
            end
            local.get 3
            local.get 2
            local.get 1
            call $fn_1801
          end
          local.get 0
          i32.const 32
          i32.add
          global.set 0
          br 1 (;@2;)
        end
        local.get 2
        if  ;; label = @3
          global.get 0
          i32.const -64
          i32.add
          local.tee 2
          global.set 0
          local.get 5
          i32.const 2832
          i32.add
          local.tee 3
          f32.load
          local.set 12
          local.get 2
          local.get 3
          f32.load offset=4
          local.tee 14
          f32.store offset=20
          local.get 2
          local.get 12
          f32.store offset=16
          local.get 3
          f32.load offset=8
          local.set 13
          local.get 2
          local.get 14
          f32.store offset=28
          local.get 2
          local.get 13
          f32.store offset=24
          local.get 3
          f32.load offset=12
          local.set 14
          local.get 2
          i32.const 5
          i32.store offset=12
          local.get 2
          local.get 14
          f32.store offset=44
          local.get 2
          local.get 12
          f32.store offset=40
          local.get 2
          local.get 14
          f32.store offset=36
          local.get 2
          local.get 13
          f32.store offset=32
          local.get 2
          local.get 2
          i64.load offset=16
          i64.store offset=48
          local.get 2
          local.get 2
          i32.const 16
          i32.add
          i32.store offset=8
          local.get 2
          local.get 2
          i64.load offset=8 align=4
          i64.store
          local.get 2
          local.get 0
          local.get 1
          call $fn_3555
          local.get 2
          i32.const -64
          i32.sub
          global.set 0
          br 1 (;@2;)
        end
        global.get 0
        i32.const 1216
        i32.sub
        local.tee 2
        global.set 0
        local.get 2
        i32.const 80
        i32.add
        call $fn_1245
        local.set 3
        local.get 2
        i64.const 0
        i64.store offset=32 align=4
        local.get 2
        i32.const 913844
        i32.store offset=16
        local.get 2
        i64.const 0
        i64.store offset=20 align=4
        local.get 2
        i32.const 913628
        i32.store offset=28
        local.get 2
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=44 align=4
        local.get 2
        i64.const 0
        i64.store offset=64 align=4
        local.get 2
        i32.const 913688
        i32.store offset=60
        local.get 5
        i32.const 2832
        i32.add
        local.tee 4
        f32.load offset=8
        local.set 12
        local.get 4
        f32.load offset=12
        local.set 13
        local.get 4
        f32.load
        local.set 14
        local.get 2
        local.get 4
        f32.load offset=4
        f32.floor
        local.tee 15
        f32.const 0x1.fffffep+30 (;=2.14748e+09;)
        local.get 15
        f32.const 0x1.fffffep+30 (;=2.14748e+09;)
        f32.lt
        select
        local.tee 15
        f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
        local.get 15
        f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
        f32.gt
        select
        i32.trunc_sat_f32_s
        i32.store offset=4
        local.get 2
        local.get 14
        f32.floor
        local.tee 14
        f32.const 0x1.fffffep+30 (;=2.14748e+09;)
        local.get 14
        f32.const 0x1.fffffep+30 (;=2.14748e+09;)
        f32.lt
        select
        local.tee 14
        f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
        local.get 14
        f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
        f32.gt
        select
        i32.trunc_sat_f32_s
        i32.store
        local.get 2
        local.get 13
        f32.const 0x1p+0 (;=1;)
        f32.add
        f32.floor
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
        i32.store offset=12
        local.get 2
        local.get 12
        f32.const 0x1p+0 (;=1;)
        f32.add
        f32.floor
        local.tee 12
        f32.const 0x1.fffffep+30 (;=2.14748e+09;)
        local.get 12
        f32.const 0x1.fffffep+30 (;=2.14748e+09;)
        f32.lt
        select
        local.tee 12
        f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
        local.get 12
        f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
        f32.gt
        select
        i32.trunc_sat_f32_s
        i32.store offset=8
        local.get 2
        local.get 0
        i32.const 0
        i32.const 20
        local.get 0
        i32.load8_u offset=40
        select
        i32.add
        local.tee 4
        v128.load64_zero align=4
        v128.const i32x4 0x80000002 0x80000002 0x80000002 0x80000002
        i32x4.max_s
        local.get 4
        v128.load64_zero offset=8 align=4
        v128.const i32x4 0x7ffffffe 0x7ffffffe 0x7ffffffe 0x7ffffffe
        i32x4.min_s
        i8x16.shuffle 0 1 2 3 4 5 6 7 16 17 18 19 20 21 22 23
        v128.const i32x4 0xffffffff 0xffffffff 0x00000001 0x00000001
        i32x4.add
        v128.store offset=1200
        local.get 2
        i32.const 60
        i32.add
        local.get 2
        i32.const 28
        i32.add
        local.set 11
        block  ;; label = @3
          local.get 2
          local.get 2
          local.get 2
          i32.const 1200
          i32.add
          local.tee 4
          call $fn_248
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load8_u offset=40
          local.set 6
          local.get 2
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=1200 align=8
          local.get 4
          local.get 0
          i32.const 0
          i32.const 20
          local.get 6
          select
          i32.add
          local.get 2
          call $fn_248
          i32.eqz
          br_if 0 (;@3;)
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              i32.load8_u offset=40
              i32.const 1
              i32.eq
              if  ;; label = @6
                local.get 2
                i32.load
                local.tee 4
                local.get 2
                i32.load offset=8
                local.tee 6
                i32.ge_s
                br_if 1 (;@5;)
                local.get 2
                i32.load offset=4
                local.tee 7
                local.get 2
                i32.load offset=12
                local.tee 9
                i32.ge_s
                br_if 1 (;@5;)
                local.get 0
                i32.load offset=16
                br_if 1 (;@5;)
                local.get 0
                i32.load
                local.get 4
                i32.gt_s
                br_if 1 (;@5;)
                local.get 0
                i32.load offset=4
                local.get 7
                i32.gt_s
                br_if 1 (;@5;)
                local.get 0
                i32.load offset=8
                local.get 6
                i32.lt_s
                br_if 1 (;@5;)
                local.get 0
                i32.load offset=12
                local.get 9
                i32.lt_s
                br_if 1 (;@5;)
                br 2 (;@4;)
              end
              local.get 0
              i32.const 20
              i32.add
              local.get 2
              i32.load
              local.get 2
              i32.load offset=4
              local.get 2
              i32.load offset=8
              local.get 2
              i32.load offset=12
              call $fn_932
              br_if 1 (;@4;)
              local.get 0
              i32.load8_u offset=40
              i32.const 1
              i32.and
              br_if 0 (;@5;)
              local.get 3
              local.get 0
              local.get 1
              call $fn_1243
              local.get 3
              i32.load offset=1116
              local.set 1
              local.get 3
              i32.load offset=1112
              local.set 0
            end
            local.get 2
            i32.const 16
            i32.add
            local.get 1
            local.get 0
            i32.const 0
            call $fn_3608
            local.set 1
          end
          local.get 2
          i32.load offset=12
          local.get 2
          i32.load offset=4
          local.tee 6
          i32.sub
          local.tee 4
          local.get 2
          i32.load offset=8
          local.get 2
          i32.load
          local.tee 7
          i32.sub
          local.tee 0
          i32.or
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.load
          local.set 9
          local.get 4
          i32.const 2
          i32.gt_s
          local.get 0
          i32.const 3
          i32.ge_s
          i32.and
          i32.eqz
          if  ;; label = @4
            local.get 1
            local.get 7
            local.get 6
            local.get 0
            local.get 4
            local.get 9
            i32.load offset=20
            call_indirect (type 9)
            br 1 (;@3;)
          end
          local.get 1
          local.get 7
          local.get 6
          local.get 0
          local.get 9
          i32.load offset=8
          call_indirect (type 6)
          local.get 1
          local.get 2
          i32.load
          local.get 2
          i32.load offset=4
          i32.const 1
          i32.add
          i32.const 1
          local.get 4
          i32.const 2
          i32.sub
          local.tee 4
          local.get 1
          i32.load
          i32.load offset=20
          call_indirect (type 9)
          local.get 1
          local.get 2
          i32.load offset=8
          i32.const 1
          i32.sub
          local.get 2
          i32.load offset=4
          i32.const 1
          i32.add
          i32.const 1
          local.get 4
          local.get 1
          i32.load
          i32.load offset=20
          call_indirect (type 9)
          local.get 1
          local.get 2
          i32.load
          local.get 2
          i32.load offset=12
          i32.const 1
          i32.sub
          local.get 0
          local.get 1
          i32.load
          i32.load offset=8
          call_indirect (type 6)
        end
        call $fn_410
        drop
        local.get 11
        call $fn_410
        drop
        local.get 2
        i32.const 16
        i32.add
        call $fn_410
        drop
        local.get 3
        i32.const 24
        i32.add
        call $fn_654
        drop
        local.get 3
        call $via_picture_recorder_finish_368
        local.get 2
        i32.const 1216
        i32.add
        global.set 0
      end
      local.get 8
      call $fn_280
      drop
    end
    local.get 5
    i32.const 2928
    i32.add
    global.set 0)
  ;; Function 1384
  ;; Direct callers in the API: pencil_canvas_draw_simple_text
  (func $fn_1384 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    local.get 1
    i32.load
    local.set 3
    local.get 2
    i32.load offset=4
    local.tee 4
    local.get 1
    i32.load offset=88
    i32.ne
    if  ;; label = @1
      local.get 1
      i32.const 4
      i32.add
      local.tee 5
      local.get 3
      i32.ne
      if  ;; label = @2
        local.get 3
        call $free_if_nonzero_208
      end
      block (result i32)  ;; label = @2
        local.get 4
        i32.const 22
        i32.ge_s
        if  ;; label = @3
          local.get 4
          i32.const 4
          call $fn_277
          br 1 (;@2;)
        end
        local.get 5
        i32.const 0
        local.get 4
        i32.const 0
        i32.gt_s
        select
      end
      local.set 3
      local.get 1
      local.get 4
      i32.store offset=88
      local.get 1
      local.get 3
      i32.store
    end
    local.get 1
    i32.load offset=92
    local.set 1
    local.get 6
    local.get 2
    i64.load align=4
    local.tee 10
    i64.store
    local.get 6
    local.get 10
    i64.store offset=8
    local.get 0
    local.set 4
    local.get 3
    local.set 0
    i32.const 0
    local.set 3
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    local.get 1
    i32.const 236
    i32.add
    local.set 7
    local.get 1
    i32.const 1
    i32.atomic.rmw.sub offset=236
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 7
      call $fn_253
    end
    local.get 1
    i32.const 0
    i32.store offset=276
    local.get 6
    i64.load align=4
    local.tee 10
    i64.const 32
    i64.shr_u
    i32.wrap_i64
    local.set 8
    local.get 10
    i64.const 4294967296
    i64.ge_u
    if  ;; label = @1
      local.get 10
      i32.wrap_i64
      local.tee 3
      local.get 8
      i32.const 1
      i32.shl
      i32.add
      local.set 9
      local.get 0
      local.set 2
      loop  ;; label = @2
        local.get 5
        local.get 1
        i32.const 0
        local.get 3
        i32.load16_u
        i32.const 2
        i32.shl
        call $fn_1051
        local.get 2
        local.get 1
        i32.load offset=260
        local.get 5
        i64.load32_u
        local.get 5
        i64.load8_u offset=4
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
        local.get 2
        i32.const 4
        i32.add
        local.set 2
        local.get 3
        i32.const 2
        i32.add
        local.tee 3
        local.get 9
        i32.ne
        br_if 0 (;@2;)
      end
      local.get 1
      i32.load offset=276
      local.set 3
    end
    local.get 4
    local.get 8
    i32.store offset=4
    local.get 4
    local.get 0
    i32.store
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
    block  ;; label = @1
      local.get 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=232
      local.tee 2
      i32.const 4
      i32.add
      local.set 0
      local.get 2
      i32.const 1
      i32.atomic.rmw.sub offset=4
      i32.const 0
      i32.le_s
      if  ;; label = @2
        local.get 0
        call $fn_253
      end
      local.get 1
      local.get 1
      i32.load offset=308
      local.get 3
      i32.add
      i32.store offset=308
      local.get 1
      i32.load8_u offset=312
      i32.eqz
      if  ;; label = @2
        local.get 1
        i32.load offset=232
        local.tee 1
        local.get 1
        i32.load offset=40
        local.get 3
        i32.add
        i32.store offset=40
      end
      local.get 0
      i32.const 1
      i32.atomic.rmw.add
      i32.const 0
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.const 1
      call $fn_255
    end
    local.get 5
    i32.const 16
    i32.add
    global.set 0
    local.get 6
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 1385
  (func $fn_1385 (type 2) (param i32 i32)
    local.get 0
    local.get 1
    call $fn_911
    local.get 0
    local.get 1
    i32.load offset=52
    i32.store offset=52
    local.get 0
    local.get 1
    i32.load offset=56
    i32.store offset=56
    local.get 1
    i32.const 0
    i32.store offset=56)
  ;; Function 1386
  ;; Direct callers in the API: pencil_color_filter_make_compose
  (func $fn_1386 (type 4) (param i32 i32 i32)
    (local i32 i32)
    local.get 2
    i32.load
    i32.eqz
    if  ;; label = @1
      local.get 1
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
      local.get 0
      local.get 1
      i32.store
      return
    end
    i32.const 16
    call $allocate_or_abort_207
    local.set 3
    local.get 1
    i32.const 1
    i32.atomic.rmw.add offset=4
    drop
    local.get 2
    i32.load
    local.set 4
    local.get 2
    i32.const 0
    i32.store
    local.get 3
    local.get 4
    i32.store offset=12
    local.get 3
    local.get 1
    i32.store offset=8
    local.get 3
    i32.const 915408
    i32.store
    local.get 3
    i32.const 1
    i32.store offset=4
    local.get 0
    local.get 3
    i32.store)
  ;; Function 1387
  ;; Public source: skia_private::THashTable<skia_private::THashMap<SkSL::FunctionDeclaration const*, bool, SkGoodHash>::Pair, SkSL::FunctionDeclaration const*, skia_private::THashMap<SkSL::FunctionDeclaration const*, bool, SkGoodHash>::Pair>::resize(int) | src/sksl/SkSLInliner.cpp | match: exact
  (func $fn_1387 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 v128)
    local.get 0
    i32.const 0
    i32.store
    local.get 0
    i32.load offset=4
    local.set 11
    local.get 0
    local.get 1
    i32.store offset=4
    local.get 0
    i32.load offset=8
    local.set 7
    i32.const -1
    i32.const -1
    local.get 1
    i64.extend_i32_u
    i64.const 12
    i64.mul
    local.tee 14
    i32.wrap_i64
    local.tee 2
    i32.const 4
    i32.add
    local.tee 3
    local.get 2
    local.get 3
    i32.gt_u
    select
    local.get 14
    i64.const 32
    i64.shr_u
    i32.wrap_i64
    select
    call $allocate_or_abort_207
    local.tee 3
    local.get 1
    i32.store
    local.get 3
    i32.const 4
    i32.add
    local.set 3
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      local.set 2
      local.get 1
      i32.const 12
      i32.mul
      local.tee 5
      i32.const 12
      i32.sub
      local.tee 6
      i32.const 12
      i32.div_u
      local.tee 1
      i32.const 7
      i32.and
      i32.const 7
      i32.ne
      if  ;; label = @2
        local.get 1
        i32.const 1
        i32.add
        i32.const 7
        i32.and
        local.set 1
        loop  ;; label = @3
          local.get 2
          i32.const 0
          i32.store
          local.get 2
          i32.const 12
          i32.add
          local.set 2
          local.get 8
          i32.const 1
          i32.add
          local.tee 8
          local.get 1
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 6
      i32.const 84
      i32.lt_u
      br_if 0 (;@1;)
      local.get 3
      local.get 5
      i32.add
      local.set 1
      loop  ;; label = @2
        local.get 2
        i32.const 0
        i32.store offset=84
        local.get 2
        i32.const 0
        i32.store offset=72
        local.get 2
        i32.const 0
        i32.store offset=60
        local.get 2
        i32.const 0
        i32.store offset=48
        local.get 2
        i32.const 0
        i32.store offset=36
        local.get 2
        i32.const 0
        i32.store offset=24
        local.get 2
        i32.const 0
        i32.store offset=12
        local.get 2
        i32.const 0
        i32.store
        local.get 2
        i32.const 96
        i32.add
        local.tee 2
        local.get 1
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 0
    local.get 3
    i32.store offset=8
    local.get 11
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      loop  ;; label = @2
        block  ;; label = @3
          local.get 7
          local.get 12
          i32.const 12
          i32.mul
          i32.add
          local.tee 9
          i32.load
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=4
          local.tee 10
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          i32.const 1
          local.get 9
          i32.load offset=4
          local.tee 6
          i32.const 16
          i32.shr_u
          local.get 6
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
          local.tee 5
          local.get 10
          i32.const 1
          i32.sub
          i32.and
          local.set 2
          local.get 0
          i32.load offset=8
          local.set 8
          i32.const 0
          local.set 1
          loop  ;; label = @4
            local.get 8
            local.get 2
            i32.const 12
            i32.mul
            i32.add
            local.tee 4
            i32.load
            local.tee 3
            i32.eqz
            if  ;; label = @5
              local.get 9
              i64.load offset=4 align=4
              local.set 14
              local.get 4
              local.get 5
              i32.store
              local.get 4
              local.get 14
              i64.store offset=4 align=4
              local.get 0
              local.get 0
              i32.load
              i32.const 1
              i32.add
              i32.store
              br 2 (;@3;)
            end
            block  ;; label = @5
              local.get 3
              local.get 5
              i32.ne
              br_if 0 (;@5;)
              local.get 4
              i32.load offset=4
              local.get 6
              i32.ne
              br_if 0 (;@5;)
              local.get 4
              i32.const 0
              i32.store
              local.get 9
              i64.load offset=4 align=4
              local.set 14
              local.get 4
              local.get 5
              i32.store
              local.get 4
              local.get 14
              i64.store offset=4 align=4
              br 2 (;@3;)
            end
            local.get 2
            local.get 10
            i32.const 0
            local.get 2
            i32.const 0
            i32.le_s
            select
            i32.add
            i32.const 1
            i32.sub
            local.set 2
            local.get 1
            i32.const 1
            i32.add
            local.tee 1
            local.get 10
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 12
        i32.const 1
        i32.add
        local.tee 12
        local.get 11
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 7
    if  ;; label = @1
      block  ;; label = @2
        local.get 7
        i32.const 4
        i32.sub
        local.tee 4
        i32.load
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 7
        local.get 0
        i32.const 12
        i32.mul
        local.tee 0
        i32.add
        local.set 2
        local.get 0
        i32.const 12
        i32.sub
        local.tee 1
        i32.const 12
        i32.div_u
        local.set 0
        local.get 1
        i32.const 36
        i32.ge_u
        if  ;; label = @3
          local.get 2
          i32.const 48
          i32.sub
          local.set 9
          local.get 2
          i32.const 36
          i32.sub
          local.set 10
          local.get 2
          i32.const 24
          i32.sub
          local.set 11
          local.get 2
          i32.const 12
          i32.sub
          local.set 12
          local.get 2
          local.get 0
          i32.const 1
          i32.add
          local.tee 5
          i32.const 1073741820
          i32.and
          local.tee 13
          i32.const -12
          i32.mul
          i32.add
          local.set 2
          i32.const 0
          local.set 1
          loop  ;; label = @4
            local.get 9
            local.get 1
            i32.const -12
            i32.mul
            local.tee 0
            i32.add
            local.tee 6
            local.get 0
            local.get 10
            i32.add
            local.tee 8
            local.get 0
            local.get 11
            i32.add
            local.tee 3
            local.get 0
            local.get 12
            i32.add
            local.tee 0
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
              local.get 0
              i32.const 0
              i32.store
            end
            local.get 15
            i32x4.extract_lane 1
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 3
              i32.const 0
              i32.store
            end
            local.get 15
            i32x4.extract_lane 2
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 8
              i32.const 0
              i32.store
            end
            local.get 15
            i32x4.extract_lane 3
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 6
              i32.const 0
              i32.store
            end
            local.get 1
            i32.const 4
            i32.add
            local.tee 1
            local.get 13
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 5
          local.get 13
          i32.eq
          br_if 1 (;@2;)
        end
        loop  ;; label = @3
          local.get 2
          i32.const 12
          i32.sub
          local.tee 2
          i32.load
          if  ;; label = @4
            local.get 2
            i32.const 0
            i32.store
          end
          local.get 2
          local.get 7
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 4
      call $free
    end)
  ;; Function 1388
  ;; Public source: SkTMaskGamma_build_correcting_lut(unsigned char*, unsigned int, float, SkColorSpaceLuminance const&, float) | src/core/SkMaskGamma.cpp | match: exact
  (func $fn_1388 (type 176) (param i32 i32 f32 i32 f32)
    (local f32 f32 f32 f32 f32 f32)
    local.get 3
    local.get 4
    local.get 1
    f32.convert_i32_u
    f32.const 0x1.fep+7 (;=255;)
    f32.div
    local.tee 5
    local.get 3
    i32.load
    i32.load offset=8
    call_indirect (type 54)
    local.set 8
    local.get 2
    local.get 3
    local.get 4
    f32.const 0x1p+0 (;=1;)
    local.get 5
    f32.sub
    local.tee 6
    local.get 3
    i32.load
    i32.load offset=8
    call_indirect (type 54)
    local.tee 9
    f32.mul
    local.set 7
    i32.const 0
    local.set 1
    f32.const 0x0p+0 (;=0;)
    local.set 2
    block  ;; label = @1
      local.get 5
      local.get 6
      f32.sub
      local.tee 10
      f32.abs
      f32.const 0x1p-8 (;=0.00390625;)
      f32.lt
      if  ;; label = @2
        loop  ;; label = @3
          local.get 0
          local.get 1
          i32.add
          local.get 2
          f32.const 0x1.fep+7 (;=255;)
          f32.div
          local.tee 4
          local.get 4
          local.get 7
          f32.const 0x1p+0 (;=1;)
          local.get 4
          f32.sub
          f32.mul
          f32.mul
          f32.add
          f32.const 0x1.fep+7 (;=255;)
          f32.mul
          f64.promote_f32
          f64.const 0x1p-1 (;=0.5;)
          f64.add
          f64.floor
          f32.demote_f64
          local.tee 4
          f32.const 0x1.fffffep+30 (;=2.14748e+09;)
          local.get 4
          f32.const 0x1.fffffep+30 (;=2.14748e+09;)
          f32.lt
          select
          local.tee 4
          f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
          local.get 4
          f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
          f32.gt
          select
          i32.trunc_sat_f32_s
          i32.store8
          local.get 2
          f32.const 0x1p+0 (;=1;)
          f32.add
          local.set 2
          local.get 1
          i32.const 1
          i32.add
          local.tee 1
          i32.const 256
          i32.ne
          br_if 0 (;@3;)
          br 2 (;@1;)
        end
        unreachable
      end
      loop  ;; label = @2
        local.get 0
        local.get 1
        i32.add
        local.get 3
        local.get 4
        local.get 8
        local.get 2
        f32.const 0x1.fep+7 (;=255;)
        f32.div
        local.tee 5
        local.get 5
        local.get 7
        f32.const 0x1p+0 (;=1;)
        local.get 5
        f32.sub
        f32.mul
        f32.mul
        f32.add
        local.tee 5
        f32.mul
        local.get 9
        f32.const 0x1p+0 (;=1;)
        local.get 5
        f32.sub
        f32.mul
        f32.add
        local.get 3
        i32.load
        i32.load offset=12
        call_indirect (type 54)
        local.get 6
        f32.sub
        local.get 10
        f32.div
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
        i32.store8
        local.get 2
        f32.const 0x1p+0 (;=1;)
        f32.add
        local.set 2
        local.get 1
        i32.const 1
        i32.add
        local.tee 1
        i32.const 256
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 1389
  ;; Public source: SkMaskFilterBase::getFlattenableType() const | src/core/SkBlurMaskFilterImpl.cpp (shared by several files) | match: likely
  ;; Initial table slot: 1158, 2946, 3292, 4309, 5978, 7236, 7291, 8058
  (func $fn_1389 (type 1) (param i32) (result i32)
    i32.const 5)
  ;; Function 1390
  ;; Public source: SkRasterClip::SkRasterClip() | src/core/SkRasterClip.cpp | match: exact
  (func $fn_1390 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=4
    local.get 0
    i32.const -1
    i32.store offset=16
    local.get 0
    i32.const 20
    i32.add
    local.tee 1
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=4
    local.get 1
    i32.const 0
    i32.store offset=16
    local.get 0
    i32.const 0
    i32.store8 offset=42
    local.get 0
    i32.const 257
    i32.store16 offset=40
    local.get 0
    i32.const 0
    i32.store offset=44
    local.get 0)
  ;; Function 1391
  ;; Public source: SkRasterClip::SkRasterClip(SkRasterClip const&) | src/core/SkRasterClip.cpp | match: likely
  (func $fn_1391 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=4
    local.get 0
    i32.const -1
    i32.store offset=16
    local.get 0
    i32.const 20
    i32.add
    local.tee 2
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=4
    local.get 2
    i32.const 0
    i32.store offset=16
    local.get 2
    local.get 0
    local.get 1
    i32.load8_u offset=40
    local.tee 4
    i32.store8 offset=40
    local.get 0
    local.get 1
    i32.load8_u offset=41
    i32.store8 offset=41
    local.get 0
    local.get 1
    i32.load8_u offset=42
    i32.store8 offset=42
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load offset=44
        local.tee 2
        if  ;; label = @3
          local.get 2
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
          local.get 0
          local.get 2
          i32.store offset=44
          local.get 0
          i32.load8_u offset=40
          i32.const 1
          i32.and
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 0
        local.get 2
        i32.store offset=44
        local.get 4
        i32.const 1
        i32.and
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 0
      local.get 1
      call $fn_1530
      local.get 0
      return
    end
    local.get 1
    i32.const 20
    i32.add
    call $fn_5845
    local.get 0)
  ;; Function 1392
  ;; Public source: std::__2::basic_string<char, std::__2::char_traits<char>, std::__2::allocator<char>>::__assign_external(char const*, unsigned long) | match: likely
  (func $fn_1392 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32)
    local.get 0
    i32.load offset=8
    local.tee 5
    i32.const 2147483647
    i32.and
    i32.const 1
    i32.sub
    i32.const 10
    local.get 0
    i32.load8_s offset=11
    local.tee 6
    i32.const 0
    i32.lt_s
    local.tee 3
    select
    local.tee 4
    local.get 2
    i32.ge_u
    if  ;; label = @1
      local.get 0
      i32.load
      local.get 0
      local.get 3
      select
      local.set 3
      block  ;; label = @2
        local.get 2
        if (result i32)  ;; label = @3
          local.get 2
          if  ;; label = @4
            local.get 3
            local.get 1
            local.get 2
            memory.copy
          end
          local.get 0
          i32.load8_s offset=11
        else
          local.get 5
          i32.const 24
          i32.shr_u
        end
        i32.extend8_s
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 0
          local.get 2
          i32.store offset=4
          br 1 (;@2;)
        end
        local.get 0
        local.get 2
        i32.const 127
        i32.and
        i32.store8 offset=11
      end
      local.get 2
      local.get 3
      i32.add
      i32.const 0
      i32.store8
      return
    end
    local.get 0
    local.get 4
    local.get 2
    local.get 4
    i32.sub
    local.get 0
    i32.load offset=4
    local.get 6
    local.get 3
    select
    local.tee 0
    i32.const 0
    local.get 0
    local.get 2
    local.get 1
    call $fn_2133)
  ;; Function 1393
  ;; Initial table slot: 9288, 9289, 9298, 9299, 9308, 9309, 9318, 9319
  (func $fn_1393 (type 2) (param i32 i32)
    local.get 0
    i32.const 67109634
    i32.store align=1)
  ;; Function 1394
  (func $fn_1394 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 7
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      i32.load offset=12
      local.set 9
      local.get 2
      local.get 1
      i32.sub
      i32.const 2
      i32.shr_s
      local.tee 6
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        local.get 0
        local.get 1
        local.get 6
        local.get 0
        i32.load
        i32.load offset=48
        call_indirect (type 5)
        local.get 6
        i32.ne
        br_if 1 (;@1;)
      end
      local.get 3
      local.get 1
      i32.sub
      i32.const 2
      i32.shr_s
      local.tee 1
      local.get 9
      i32.lt_s
      if  ;; label = @2
        local.get 7
        i32.const 4
        i32.add
        local.tee 6
        local.get 9
        local.get 1
        i32.sub
        local.tee 1
        local.get 5
        call $fn_5951
        local.get 0
        local.get 7
        i32.load offset=4
        local.get 6
        local.get 7
        i32.load8_s offset=15
        i32.const 0
        i32.lt_s
        select
        local.get 1
        local.get 0
        i32.load
        i32.load offset=48
        call_indirect (type 5)
        local.set 5
        local.get 6
        call $fn_296
        drop
        local.get 1
        local.get 5
        i32.ne
        br_if 1 (;@1;)
      end
      local.get 3
      local.get 2
      i32.sub
      i32.const 2
      i32.shr_s
      local.tee 1
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        local.get 0
        local.get 2
        local.get 1
        local.get 0
        i32.load
        i32.load offset=48
        call_indirect (type 5)
        local.get 1
        i32.ne
        br_if 1 (;@1;)
      end
      local.get 4
      i32.const 0
      i32.store offset=12
      local.get 0
      local.set 8
    end
    local.get 7
    i32.const 16
    i32.add
    global.set 0
    local.get 8)
  ;; Function 1395
  (func $fn_1395 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    local.get 3
    i32.store offset=12
    i32.const 1853172
    i32.load
    local.set 3
    local.get 1
    if  ;; label = @1
      i32.const 1853172
      i32.const 1871736
      local.get 1
      local.get 1
      i32.const -1
      i32.eq
      select
      i32.store
    end
    i32.const -1
    local.get 3
    local.get 3
    i32.const 1871736
    i32.eq
    select
    local.set 1
    local.get 0
    i32.const 30
    local.get 2
    local.get 4
    i32.load offset=12
    call $fn_1256
    local.get 1
    if  ;; label = @1
      i32.const 1853172
      i32.load
      drop
      local.get 1
      if  ;; label = @2
        i32.const 1853172
        i32.const 1871736
        local.get 1
        local.get 1
        i32.const -1
        i32.eq
        select
        i32.store
      end
    end
    local.get 4
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 1396
  (func $fn_1396 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 7
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      i32.load offset=12
      local.set 9
      local.get 2
      local.get 1
      i32.sub
      local.tee 6
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        local.get 0
        local.get 1
        local.get 6
        local.get 0
        i32.load
        i32.load offset=48
        call_indirect (type 5)
        local.get 6
        i32.ne
        br_if 1 (;@1;)
      end
      local.get 3
      local.get 1
      i32.sub
      local.tee 1
      local.get 9
      i32.lt_s
      if  ;; label = @2
        local.get 7
        i32.const 4
        i32.add
        local.tee 6
        local.get 9
        local.get 1
        i32.sub
        local.tee 1
        local.get 5
        call $fn_5955
        local.get 0
        local.get 7
        i32.load offset=4
        local.get 6
        local.get 7
        i32.load8_s offset=15
        i32.const 0
        i32.lt_s
        select
        local.get 1
        local.get 0
        i32.load
        i32.load offset=48
        call_indirect (type 5)
        local.set 5
        local.get 6
        call $fn_296
        drop
        local.get 1
        local.get 5
        i32.ne
        br_if 1 (;@1;)
      end
      local.get 3
      local.get 2
      i32.sub
      local.tee 1
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        local.get 0
        local.get 2
        local.get 1
        local.get 0
        i32.load
        i32.load offset=48
        call_indirect (type 5)
        local.get 1
        i32.ne
        br_if 1 (;@1;)
      end
      local.get 4
      i32.const 0
      i32.store offset=12
      local.get 0
      local.set 8
    end
    local.get 7
    i32.const 16
    i32.add
    global.set 0
    local.get 8)
  ;; Function 1397
  ;; Public source: SkRasterPipeline::appendConstantColor(SkArenaAlloc*, float const*) | src/core/SkRasterPipeline.cpp | match: exact
  (func $fn_1397 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 f32 f32 v128)
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        f32.load
        local.tee 7
        f32.const 0x0p+0 (;=0;)
        f32.ne
        br_if 0 (;@2;)
        local.get 2
        f32.load offset=4
        f32.const 0x0p+0 (;=0;)
        f32.ne
        br_if 0 (;@2;)
        local.get 2
        f32.load offset=8
        f32.const 0x0p+0 (;=0;)
        f32.ne
        br_if 0 (;@2;)
        local.get 2
        f32.load offset=12
        f32.const 0x1p+0 (;=1;)
        f32.ne
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=8
        local.set 4
        i32.const 0
        local.get 0
        i32.load
        local.tee 2
        i32.load offset=4
        local.tee 1
        i32.sub
        i32.const 3
        i32.and
        local.tee 3
        i32.const 12
        i32.or
        local.get 2
        i32.load offset=8
        local.get 1
        i32.sub
        i32.gt_u
        if  ;; label = @3
          local.get 2
          i32.const 12
          i32.const 4
          call $fn_232
          i32.const 0
          local.get 2
          i32.load offset=4
          local.tee 1
          i32.sub
          i32.const 3
          i32.and
          local.set 3
        end
        local.get 2
        local.get 1
        local.get 3
        i32.add
        local.tee 1
        i32.const 12
        i32.add
        i32.store offset=4
        local.get 1
        i64.const 13
        i64.store offset=4 align=4
        local.get 1
        local.get 4
        i32.store
        local.get 0
        local.get 1
        i32.store offset=8
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 7
        f32.const 0x1p+0 (;=1;)
        f32.ne
        br_if 0 (;@2;)
        local.get 2
        f32.load offset=4
        f32.const 0x1p+0 (;=1;)
        f32.ne
        br_if 0 (;@2;)
        local.get 2
        f32.load offset=8
        f32.const 0x1p+0 (;=1;)
        f32.ne
        br_if 0 (;@2;)
        local.get 2
        f32.load offset=12
        f32.const 0x1p+0 (;=1;)
        f32.ne
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=8
        local.set 4
        i32.const 0
        local.get 0
        i32.load
        local.tee 2
        i32.load offset=4
        local.tee 1
        i32.sub
        i32.const 3
        i32.and
        local.tee 3
        i32.const 12
        i32.or
        local.get 2
        i32.load offset=8
        local.get 1
        i32.sub
        i32.gt_u
        if  ;; label = @3
          local.get 2
          i32.const 12
          i32.const 4
          call $fn_232
          i32.const 0
          local.get 2
          i32.load offset=4
          local.tee 1
          i32.sub
          i32.const 3
          i32.and
          local.set 3
        end
        local.get 2
        local.get 1
        local.get 3
        i32.add
        local.tee 1
        i32.const 12
        i32.add
        i32.store offset=4
        local.get 1
        i64.const 14
        i64.store offset=4 align=4
        local.get 1
        local.get 4
        i32.store
        local.get 0
        local.get 1
        i32.store offset=8
        br 1 (;@1;)
      end
      local.get 1
      i32.const 0
      local.get 1
      i32.load offset=4
      local.tee 3
      i32.sub
      i32.const 3
      i32.and
      local.tee 4
      i32.const 24
      i32.or
      local.get 1
      i32.load offset=8
      local.get 3
      i32.sub
      i32.gt_u
      if (result i32)  ;; label = @2
        local.get 1
        i32.const 24
        i32.const 4
        call $fn_232
        i32.const 0
        local.get 1
        i32.load offset=4
        local.tee 3
        i32.sub
        i32.const 3
        i32.and
      else
        local.get 4
      end
      local.get 3
      i32.add
      local.tee 1
      i32.const 24
      i32.add
      i32.store offset=4
      local.get 1
      local.get 2
      v128.load align=1
      local.tee 8
      v128.store align=1
      block  ;; label = @2
        local.get 2
        f32.load
        local.tee 6
        f32.const 0x0p+0 (;=0;)
        f32.ge
        i32.eqz
        br_if 0 (;@2;)
        local.get 6
        local.get 2
        f32.load offset=12
        local.tee 7
        f32.le
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        f32.load offset=4
        local.tee 6
        f32.const 0x0p+0 (;=0;)
        f32.ge
        i32.eqz
        br_if 0 (;@2;)
        local.get 6
        local.get 7
        f32.le
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        f32.load offset=8
        local.tee 6
        f32.const 0x0p+0 (;=0;)
        f32.ge
        i32.eqz
        br_if 0 (;@2;)
        local.get 6
        local.get 7
        f32.le
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        local.get 8
        f32x4.extract_lane 3
        f32.const 0x1.fep+7 (;=255;)
        f32.mul
        f32.const 0x1p-1 (;=0.5;)
        f32.add
        i32.trunc_sat_f32_u
        i32.store16 offset=22
        local.get 1
        local.get 8
        f32x4.extract_lane 2
        f32.const 0x1.fep+7 (;=255;)
        f32.mul
        f32.const 0x1p-1 (;=0.5;)
        f32.add
        i32.trunc_sat_f32_u
        i32.store16 offset=20
        local.get 1
        local.get 8
        f32x4.extract_lane 1
        f32.const 0x1.fep+7 (;=255;)
        f32.mul
        f32.const 0x1p-1 (;=0.5;)
        f32.add
        i32.trunc_sat_f32_u
        i32.store16 offset=18
        local.get 1
        local.get 8
        f32x4.extract_lane 0
        f32.const 0x1.fep+7 (;=255;)
        f32.mul
        f32.const 0x1p-1 (;=0.5;)
        f32.add
        i32.trunc_sat_f32_u
        i32.store16 offset=16
        local.get 0
        i32.load offset=8
        local.set 5
        i32.const 0
        local.get 0
        i32.load
        local.tee 3
        i32.load offset=4
        local.tee 2
        i32.sub
        i32.const 3
        i32.and
        local.tee 4
        i32.const 12
        i32.or
        local.get 3
        i32.load offset=8
        local.get 2
        i32.sub
        i32.gt_u
        if  ;; label = @3
          local.get 3
          i32.const 12
          i32.const 4
          call $fn_232
          i32.const 0
          local.get 3
          i32.load offset=4
          local.tee 2
          i32.sub
          i32.const 3
          i32.and
          local.set 4
        end
        local.get 3
        local.get 2
        local.get 4
        i32.add
        local.tee 2
        i32.const 12
        i32.add
        i32.store offset=4
        local.get 2
        local.get 1
        i32.store offset=8
        local.get 2
        i32.const 15
        i32.store offset=4
        local.get 2
        local.get 5
        i32.store
        local.get 0
        local.get 2
        i32.store offset=8
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=8
      local.set 5
      i32.const 0
      local.get 0
      i32.load
      local.tee 3
      i32.load offset=4
      local.tee 2
      i32.sub
      i32.const 3
      i32.and
      local.tee 4
      i32.const 12
      i32.or
      local.get 3
      i32.load offset=8
      local.get 2
      i32.sub
      i32.gt_u
      if  ;; label = @2
        local.get 3
        i32.const 12
        i32.const 4
        call $fn_232
        i32.const 0
        local.get 3
        i32.load offset=4
        local.tee 2
        i32.sub
        i32.const 3
        i32.and
        local.set 4
      end
      local.get 3
      local.get 2
      local.get 4
      i32.add
      local.tee 2
      i32.const 12
      i32.add
      i32.store offset=4
      local.get 2
      local.get 1
      i32.store offset=8
      local.get 2
      i32.const 114
      i32.store offset=4
      local.get 2
      local.get 5
      i32.store
      local.get 0
      local.get 2
      i32.store offset=8
    end
    local.get 0
    local.get 0
    i32.load offset=16
    i32.const 1
    i32.add
    i32.store offset=16)
  ;; Function 1398
  (func $fn_1398 (type 1) (param i32) (result i32)
    local.get 0
    i32.load
    call $fn_835
    drop
    local.get 0)
  ;; Function 1399
  (func $fn_1399 (type 1) (param i32) (result i32)
    local.get 0
    i32.load
    call $fn_794
    drop
    local.get 0)
