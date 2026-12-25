  ;; Function 9400
  ;; Public source: SkMatrixColorFilter::appendStages(SkStageRec const&, bool) const | src/effects/colorfilters/SkMatrixColorFilter.cpp | match: exact
  ;; Initial table slot: 3290
  (func $fn_9400 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    i32.load8_u offset=88
    local.set 3
    local.get 1
    i32.load
    local.set 1
    local.get 0
    i32.load8_u offset=90
    local.set 4
    local.get 0
    i32.load8_u offset=89
    local.set 5
    local.get 2
    i32.eqz
    if  ;; label = @1
      local.get 1
      i32.const 115
      i32.const 0
      call $via_image_encode_to_bytes_227
    end
    local.get 2
    local.get 3
    i32.and
    block  ;; label = @1
      local.get 5
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 1
        i32.const 190
        i32.const 0
        call $via_image_encode_to_bytes_227
        local.get 1
        i32.const 182
        local.get 0
        i32.const 8
        i32.add
        call $via_image_encode_to_bytes_227
        local.get 1
        i32.const 191
        i32.const 0
        call $via_image_encode_to_bytes_227
        br 1 (;@1;)
      end
      local.get 1
      i32.const 182
      local.get 0
      i32.const 8
      i32.add
      call $via_image_encode_to_bytes_227
    end
    local.get 1
    i32.const 3
    i32.const 4
    local.get 4
    i32.const 1
    i32.and
    select
    i32.const 0
    call $via_image_encode_to_bytes_227
    i32.eqz
    if  ;; label = @1
      local.get 1
      i32.const 6
      i32.const 0
      call $via_image_encode_to_bytes_227
    end
    i32.const 1)
  ;; Function 9401
  ;; Public source: SkMatrixColorFilter::onAsAColorMatrix(float*) const | src/effects/colorfilters/SkMatrixColorFilter.cpp | match: exact
  ;; Initial table slot: 3293
  (func $fn_9401 (type 3) (param i32 i32) (result i32)
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 0
      i32.const 8
      i32.add
      i32.const 80
      memory.copy
    end
    i32.const 1)
  ;; Function 9402
  ;; Initial table slot: 3285
  (func $fn_9402 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 f32 f32 f32 f32 f32 f32)
    global.get 0
    i32.const 96
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i32.const 20
    i32.store offset=12
    local.get 2
    local.get 2
    i32.const 16
    i32.add
    i32.store offset=8
    local.get 2
    local.get 2
    i64.load offset=8 align=4
    i64.store
    block  ;; label = @1
      local.get 1
      local.get 2
      call $fn_1725
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      call $fn_541
      local.set 4
      i32.const 1
      local.set 5
      local.get 1
      i32.load offset=24
      i32.const 1
      i32.sub
      i32.const 104
      i32.ge_u
      if  ;; label = @2
        local.get 1
        call $fn_541
        local.set 5
      end
      local.get 2
      f32.load offset=16
      local.tee 6
      local.get 6
      f32.sub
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
      local.get 2
      f32.load offset=64
      f32.mul
      local.get 2
      f32.load offset=68
      f32.mul
      local.get 2
      f32.load offset=72
      f32.mul
      local.get 2
      f32.load offset=76
      local.tee 7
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
      local.tee 11
      f32.mul
      local.set 6
      block  ;; label = @2
        local.get 4
        if  ;; label = @3
          local.get 6
          local.get 6
          f32.ne
          br_if 2 (;@1;)
          i32.const 92
          call $allocate_or_abort_207
          local.tee 3
          i32.const 1
          i32.store offset=4
          local.get 3
          i32.const 940312
          i32.store
          i32.const 0
          local.set 1
          local.get 7
          f32.abs
          f32.const 0x1p-12 (;=0.000244141;)
          f32.le
          i32.eqz
          if  ;; label = @4
            i32.const 0
            local.set 4
            br 2 (;@2;)
          end
          local.get 8
          f32.abs
          f32.const 0x1p-12 (;=0.000244141;)
          f32.le
          i32.eqz
          if  ;; label = @4
            i32.const 0
            local.set 4
            br 2 (;@2;)
          end
          local.get 9
          f32.abs
          f32.const 0x1p-12 (;=0.000244141;)
          f32.le
          i32.eqz
          if  ;; label = @4
            i32.const 0
            local.set 4
            br 2 (;@2;)
          end
          i32.const 0
          local.set 4
          local.get 10
          f32.const -0x1p+0 (;=-1;)
          f32.add
          f32.abs
          f32.const 0x1p-12 (;=0.000244141;)
          f32.le
          i32.eqz
          if  ;; label = @4
            br 2 (;@2;)
          end
          local.get 11
          f32.abs
          f32.const 0x1p-12 (;=0.000244141;)
          f32.le
          local.set 1
          br 1 (;@2;)
        end
        local.get 6
        local.get 6
        f32.ne
        br_if 1 (;@1;)
        i32.const 1
        local.set 4
        i32.const 92
        call $allocate_or_abort_207
        local.tee 3
        i32.const 1
        i32.store offset=4
        local.get 3
        i32.const 940312
        i32.store
        i32.const 0
        local.set 1
        block  ;; label = @3
          local.get 7
          f32.abs
          f32.const 0x1p-12 (;=0.000244141;)
          f32.le
          i32.eqz
          br_if 0 (;@3;)
          local.get 8
          f32.abs
          f32.const 0x1p-12 (;=0.000244141;)
          f32.le
          i32.eqz
          br_if 0 (;@3;)
          local.get 9
          f32.abs
          f32.const 0x1p-12 (;=0.000244141;)
          f32.le
          i32.eqz
          br_if 0 (;@3;)
          local.get 10
          f32.const -0x1p+0 (;=-1;)
          f32.add
          f32.abs
          f32.const 0x1p-12 (;=0.000244141;)
          f32.le
          i32.eqz
          br_if 0 (;@3;)
          local.get 11
          f32.abs
          f32.const 0x1p-12 (;=0.000244141;)
          f32.le
          local.set 1
        end
        i32.const 1
        local.set 5
      end
      local.get 3
      local.get 5
      i32.store8 offset=90
      local.get 3
      local.get 4
      i32.store8 offset=89
      local.get 3
      local.get 1
      i32.store8 offset=88
      local.get 3
      i32.const 8
      i32.add
      local.get 2
      i32.const 16
      i32.add
      i32.const 80
      memory.copy
    end
    local.get 0
    local.get 3
    i32.store
    local.get 2
    i32.const 96
    i32.add
    global.set 0)
  ;; Function 9403
  ;; Public source: SkMatrixColorFilter::flatten(SkWriteBuffer&) const | src/effects/colorfilters/SkMatrixColorFilter.cpp | match: exact
  ;; Initial table slot: 3289
  (func $fn_9403 (type 2) (param i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i32.const 20
    i32.store offset=12
    local.get 2
    local.get 0
    i32.const 8
    i32.add
    i32.store offset=8
    local.get 1
    i32.load
    i32.load offset=24
    local.set 3
    local.get 2
    local.get 2
    i64.load offset=8 align=4
    i64.store
    local.get 1
    local.get 2
    local.get 3
    call_indirect (type 2)
    local.get 1
    local.get 0
    i32.load8_u offset=89
    i32.eqz
    local.get 1
    i32.load
    i32.load offset=16
    call_indirect (type 2)
    local.get 1
    local.get 0
    i32.load8_u offset=90
    local.get 1
    i32.load
    i32.load offset=16
    call_indirect (type 2)
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 9404
  ;; Public source: SkPerlinNoiseShader::getTypeName() const | src/shaders/SkPerlinNoiseShaderImpl.cpp | match: exact
  ;; Initial table slot: 3280
  (func $fn_9404 (type 1) (param i32) (result i32)
    i32.const 42033)
  ;; Function 9405
  ;; Initial table slot: 3279
  (func $fn_9405 (type 1) (param i32) (result i32)
    i32.const 3276)
  ;; Function 9406
  ;; Initial table slot: 3278
  (func $fn_9406 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.load offset=40
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=40
    local.get 0
    i32.const 940240
    i32.store
    local.get 1
    if  ;; label = @1
      local.get 1
      i32.const 4420
      i32.add
      call $fn_246
      local.get 1
      i32.const 4388
      i32.add
      call $fn_246
      local.get 1
      call $free
    end
    local.get 0
    call $free)
  ;; Function 9407
  ;; Initial table slot: 3277
  (func $fn_9407 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=40
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=40
    local.get 0
    i32.const 940240
    i32.store
    local.get 1
    if  ;; label = @1
      local.get 1
      i32.const 4420
      i32.add
      call $fn_246
      local.get 1
      i32.const 4388
      i32.add
      call $fn_246
      local.get 1
      call $free
    end
    local.get 0)
  ;; Function 9408
  ;; Initial table slot: 3284
  (func $fn_9408 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 176
    i32.sub
    local.tee 4
    global.set 0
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
    i32.const 48
    i32.add
    local.get 2
    local.get 1
    local.get 4
    call $fn_1737
    local.get 4
    i32.load8_u offset=172
    local.tee 6
    i32.const 1
    i32.eq
    if  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.atomic.load8_u offset=37
            br_table 0 (;@4;) 1 (;@3;) 2 (;@2;) 1 (;@3;)
          end
          local.get 0
          i32.const 0
          i32.const 1
          i32.atomic.rmw8.cmpxchg_u offset=37
          br_if 0 (;@3;)
          local.get 0
          call $fn_5179
          local.set 3
          local.get 0
          i32.load offset=40
          local.set 2
          local.get 0
          local.get 3
          i32.store offset=40
          local.get 2
          if  ;; label = @4
            local.get 2
            i32.const 4420
            i32.add
            call $fn_246
            local.get 2
            i32.const 4388
            i32.add
            call $fn_246
            local.get 2
            call $free
          end
          local.get 0
          i32.const 2
          i32.atomic.store8 offset=37
          br 1 (;@2;)
        end
        loop  ;; label = @3
          local.get 0
          i32.atomic.load8_u offset=37
          i32.const 2
          i32.ne
          br_if 0 (;@3;)
        end
      end
      i32.const 0
      local.get 1
      i32.load offset=4
      local.tee 3
      i32.load offset=4
      local.tee 2
      i32.sub
      i32.const 3
      i32.and
      local.tee 5
      i32.const 36
      i32.or
      local.get 3
      i32.load offset=8
      local.get 2
      i32.sub
      i32.gt_u
      if  ;; label = @2
        local.get 3
        i32.const 36
        i32.const 4
        call $fn_232
        i32.const 0
        local.get 3
        i32.load offset=4
        local.tee 2
        i32.sub
        i32.const 3
        i32.and
        local.set 5
      end
      local.get 3
      local.get 2
      local.get 5
      i32.add
      local.tee 2
      i32.const 36
      i32.add
      i32.store offset=4
      local.get 2
      local.get 0
      i32.load offset=8
      i32.store
      local.get 2
      local.get 0
      i32.load offset=40
      local.tee 3
      f32.load offset=4364
      f32.store offset=4
      local.get 2
      local.get 3
      f32.load offset=4368
      f32.store offset=8
      local.get 2
      local.get 3
      i32.load offset=4372
      f32.convert_i32_s
      f32.store offset=12
      local.get 2
      local.get 3
      i32.load offset=4380
      f32.convert_i32_s
      f32.store offset=16
      local.get 2
      local.get 0
      i32.load8_u offset=36
      i32.store8 offset=20
      local.get 0
      i32.load offset=20
      local.set 0
      local.get 2
      local.get 3
      i32.const 260
      i32.add
      i32.store offset=32
      local.get 2
      local.get 3
      i32.const 4
      i32.add
      i32.store offset=28
      local.get 2
      local.get 0
      i32.store offset=24
      local.get 1
      i32.load
      i32.const 221
      local.get 2
      call $via_image_encode_to_bytes_227
    end
    local.get 4
    i32.const 176
    i32.add
    global.set 0
    local.get 6)
  ;; Function 9409
  ;; Public source: SkPerlinNoiseShader::flatten(SkWriteBuffer&) const | src/shaders/SkPerlinNoiseShaderImpl.cpp | match: exact
  ;; Initial table slot: 3281
  (func $fn_9409 (type 2) (param i32 i32)
    local.get 1
    local.get 0
    i32.load offset=8
    local.get 1
    i32.load
    i32.load offset=28
    call_indirect (type 2)
    local.get 1
    local.get 0
    f32.load offset=12
    local.get 1
    i32.load
    i32.load offset=20
    call_indirect (type 20)
    local.get 1
    local.get 0
    f32.load offset=16
    local.get 1
    i32.load
    i32.load offset=20
    call_indirect (type 20)
    local.get 1
    local.get 0
    i32.load offset=20
    local.get 1
    i32.load
    i32.load offset=28
    call_indirect (type 2)
    local.get 1
    local.get 0
    f32.load offset=24
    local.get 1
    i32.load
    i32.load offset=20
    call_indirect (type 20)
    local.get 1
    local.get 0
    i32.load offset=28
    local.get 1
    i32.load
    i32.load offset=28
    call_indirect (type 2)
    local.get 1
    local.get 0
    i32.load offset=32
    local.get 1
    i32.load
    i32.load offset=28
    call_indirect (type 2))
  ;; Function 9410
  ;; Initial table slot: 3276
  (func $fn_9410 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 f32 f32 f32)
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
    i32.const 0
    local.get 3
    local.get 1
    i32.load8_u offset=97
    select
    local.set 4
    local.get 1
    call $fn_293
    local.set 6
    local.get 1
    call $fn_293
    local.set 7
    local.get 1
    call $fn_269
    local.tee 3
    i32.const 256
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
    local.get 1
    i32.load8_u offset=97
    local.set 5
    local.get 1
    call $fn_293
    local.set 8
    local.get 2
    local.get 1
    call $fn_269
    i32.store offset=8
    local.get 2
    local.get 1
    call $fn_269
    i32.store offset=12
    i32.const 0
    local.get 3
    local.get 5
    select
    local.set 3
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 4
            br_table 0 (;@4;) 1 (;@3;) 2 (;@2;)
          end
          local.get 2
          i32.const 4
          i32.add
          local.get 6
          local.get 7
          local.get 3
          local.get 8
          local.get 2
          i32.const 8
          i32.add
          call $via_shader_make_fractal_noise_5181
          local.get 0
          local.get 2
          i32.load offset=4
          i32.store
          br 2 (;@1;)
        end
        local.get 2
        i32.const 4
        i32.add
        local.get 6
        local.get 7
        local.get 3
        local.get 8
        local.get 2
        i32.const 8
        i32.add
        call $via_shader_make_turbulence_5180
        local.get 0
        local.get 2
        i32.load offset=4
        i32.store
        br 1 (;@1;)
      end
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
      local.get 0
      i32.const 0
      i32.store
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 9411
  ;; Public source: (anonymous namespace)::ImageFromPictureRec::getCategory() const | src/shaders/SkPictureShader.cpp | match: exact
  ;; Initial table slot: 3274
  (func $fn_9411 (type 1) (param i32) (result i32)
    i32.const 41807)
  ;; Function 9412
  ;; Public source: (anonymous namespace)::ImageFromPictureRec::bytesUsed() const | src/shaders/SkPictureShader.cpp | match: exact
  ;; Initial table slot: 3273
  (func $fn_9412 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=84
    local.tee 0
    i32.load offset=20
    local.get 0
    i32.load offset=24
    i32.mul
    i32.const 2
    i32.shl
    i32.const 72
    i32.add)
  ;; Function 9413
  ;; Initial table slot: 3271
  (func $fn_9413 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.const 940200
    i32.store
    block  ;; label = @1
      local.get 0
      i32.load offset=84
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
  ;; Function 9414
  ;; Initial table slot: 3270
  (func $fn_9414 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 940200
    i32.store
    block  ;; label = @1
      local.get 0
      i32.load offset=84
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
  ;; Function 9415
  ;; Initial table slot: 3268
  (func $fn_9415 (type 1) (param i32) (result i32)
    i32.const 10)
  ;; Function 9416
  ;; Public source: SkPictureShader::getTypeName() const | src/shaders/SkPictureShader.cpp | match: exact
  ;; Initial table slot: 3265
  (func $fn_9416 (type 1) (param i32) (result i32)
    i32.const 42053)
  ;; Function 9417
  ;; Initial table slot: 3264
  (func $fn_9417 (type 1) (param i32) (result i32)
    i32.const 3261)
  ;; Function 9418
  ;; Initial table slot: 3263
  (func $fn_9418 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.const 940128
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
  ;; Function 9419
  ;; Initial table slot: 3262
  (func $fn_9419 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 940128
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
  ;; Function 9420
  ;; Initial table slot: 3260
  (func $fn_9420 (type 1) (param i32) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.const 9
      i32.sub
      local.tee 1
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
    local.get 1)
  ;; Function 9421
  ;; Initial table slot: 3269
  (func $fn_9421 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 v128)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 6
    global.set 0
    local.get 1
    i32.load offset=4
    local.tee 3
    i32.const 9
    i32.const 4
    call $fn_261
    local.set 7
    local.get 3
    i32.load offset=4
    local.set 4
    local.get 3
    local.get 7
    i32.const 4
    i32.add
    i32.store offset=4
    local.get 3
    i32.const 3260
    local.get 7
    local.get 4
    i32.sub
    call $fn_262
    local.get 7
    i32.const 0
    i32.store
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
    local.get 2
    local.get 2
    i32.const 40
    i32.add
    call $fn_406
    local.get 6
    i32.const 44
    i32.add
    local.set 8
    local.get 1
    i32.load offset=8
    local.set 4
    local.get 1
    i32.load offset=12
    local.set 5
    local.get 1
    i32.load offset=32
    local.set 9
    global.get 0
    i32.const 240
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i32.const 152
    i32.add
    local.get 0
    i32.const 12
    i32.add
    local.get 6
    local.get 4
    local.get 5
    i32.const 0
    local.get 9
    call $fn_5183
    block  ;; label = @1
      local.get 3
      i32.load8_u offset=152
      i32.eqz
      if  ;; label = @2
        local.get 8
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      local.get 3
      i32.const 204
      i32.add
      local.tee 4
      i32.load
      i64.load offset=4 align=4
      local.set 11
      local.get 0
      i32.load offset=8
      i64.load32_u offset=8
      local.set 12
      local.get 3
      local.get 3
      i32.load offset=208
      i32.store offset=108
      local.get 3
      local.get 11
      i64.const 32
      i64.rotl
      i64.store offset=100 align=4
      local.get 0
      v128.load offset=12 align=4
      local.set 13
      local.get 3
      local.get 3
      i64.load offset=156 align=4
      i64.store offset=128 align=4
      local.get 3
      local.get 3
      v128.load offset=224 align=4
      v128.store offset=136 align=4
      local.get 3
      local.get 13
      v128.store offset=112 align=4
      local.get 3
      i32.const 80
      i32.add
      local.tee 5
      i32.const 1854552
      local.get 12
      i64.const 8100114754669903872
      i64.or
      i32.const 52
      call $fn_961
      local.get 3
      i32.const 0
      i32.store offset=76
      block  ;; label = @2
        local.get 5
        i32.const 3259
        local.get 3
        i32.const 76
        i32.add
        call $fn_1207
        br_if 0 (;@2;)
        local.get 3
        i32.const 72
        i32.add
        local.get 4
        local.get 3
        i32.const 224
        i32.add
        call $fn_1031
        i32.const 0
        local.set 5
        local.get 3
        i32.load offset=72
        local.tee 4
        if  ;; label = @3
          local.get 0
          i32.load offset=8
          local.set 5
          local.get 4
          call $via_surface_get_canvas_860
          local.tee 4
          local.get 3
          i32.const 164
          i32.add
          call $canvas_concat_matrix_469
          local.get 4
          local.get 5
          i32.const 0
          i32.const 0
          call $fn_1112
          local.get 3
          i32.const 32
          i32.add
          local.get 3
          i32.load offset=72
          local.tee 4
          local.get 4
          i32.load
          i32.load offset=48
          call_indirect (type 2)
          local.get 3
          i32.load offset=32
          local.set 5
        end
        local.get 3
        i32.const 0
        i32.store offset=32
        local.get 3
        i32.load offset=76
        local.set 4
        local.get 3
        local.get 5
        i32.store offset=76
        block  ;; label = @3
          local.get 4
          i32.eqz
          br_if 0 (;@3;)
          local.get 4
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 4
            local.get 4
            i32.load
            i32.load offset=8
            call_indirect (type 0)
          end
          local.get 3
          i32.load offset=32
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
        block  ;; label = @3
          local.get 3
          i32.load offset=72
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
        i32.load offset=76
        local.tee 5
        i32.eqz
        if  ;; label = @3
          local.get 8
          i32.const 0
          i32.store
          br 2 (;@1;)
        end
        i32.const 88
        call $allocate_or_abort_207
        local.set 4
        local.get 5
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
        local.get 4
        i32.const 940200
        i32.store
        local.get 4
        i64.const 0
        i64.store offset=4 align=4
        local.get 4
        i32.const 12
        i32.add
        local.get 3
        i32.const 80
        i32.add
        i32.const 72
        memory.copy
        local.get 4
        local.get 5
        i32.store offset=84
        local.get 4
        i32.const 0
        call $fn_1206
        local.get 0
        i32.load offset=8
        local.tee 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        i32.const 1
        i32.atomic.store8 offset=44
      end
      local.get 3
      i64.const 69784829952
      i64.store offset=64
      local.get 3
      v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
      v128.store offset=48
      local.get 3
      v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
      v128.store offset=32
      local.get 3
      i32.const 32
      i32.add
      local.tee 4
      f32.const 0x1p+0 (;=1;)
      local.get 3
      f32.load offset=156
      f32.div
      f32.const 0x1p+0 (;=1;)
      local.get 3
      f32.load offset=160
      f32.div
      call $fn_462
      local.get 0
      i32.load offset=32
      local.set 5
      local.get 0
      i32.load offset=28
      local.set 9
      local.get 3
      i32.load offset=76
      local.set 10
      local.get 0
      i32.load offset=36
      local.set 0
      local.get 3
      i32.const 0
      i32.store offset=28
      local.get 3
      local.get 0
      i32.store offset=24
      local.get 3
      i64.const 0
      i64.store offset=16 align=4
      local.get 3
      i32.const 0
      i32.store8 offset=12
      local.get 3
      i32.const 0
      i32.store offset=8
      local.get 8
      local.get 10
      local.get 9
      local.get 5
      local.get 3
      i32.const 8
      i32.add
      local.get 4
      call $fn_2120
      local.get 3
      i32.load offset=76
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
    i32.const 204
    i32.add
    call $fn_211
    drop
    local.get 3
    i32.const 240
    i32.add
    global.set 0
    local.get 6
    i32.load offset=44
    local.set 3
    local.get 6
    i32.const 0
    i32.store offset=44
    local.get 7
    i32.load
    local.set 0
    local.get 7
    local.get 3
    i32.store
    block  ;; label = @1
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
    block  ;; label = @1
      local.get 6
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
    local.get 7
    i32.load
    local.tee 0
    if (result i32)  ;; label = @1
      local.get 0
      local.get 1
      local.get 2
      local.get 0
      i32.load
      i32.load offset=44
      call_indirect (type 5)
    else
      i32.const 0
    end
    local.get 6
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 9422
  ;; Initial table slot: 3259
  (func $fn_9422 (type 3) (param i32 i32) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 1
      local.get 0
      i32.const 84
      i32.add
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=84
      local.tee 2
      if  ;; label = @2
        local.get 2
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
      end
      local.get 1
      i32.load
      local.set 0
      local.get 1
      local.get 2
      i32.store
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
    i32.const 1)
  ;; Function 9423
  ;; Initial table slot: 3266
  (func $fn_9423 (type 2) (param i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 1
    local.get 0
    i32.load offset=28
    local.get 1
    i32.load
    i32.load offset=28
    call_indirect (type 2)
    local.get 1
    local.get 0
    i32.load offset=32
    local.get 1
    i32.load
    i32.load offset=28
    call_indirect (type 2)
    local.get 1
    local.get 0
    i32.const 12
    i32.add
    local.get 1
    i32.load
    i32.load offset=88
    call_indirect (type 2)
    local.get 1
    local.get 0
    i32.load offset=36
    local.get 1
    i32.load
    i32.load offset=28
    call_indirect (type 2)
    local.get 0
    i32.load offset=8
    local.tee 0
    if  ;; label = @1
      local.get 0
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 2
    local.get 0
    i32.store offset=12
    local.get 2
    i32.const 12
    i32.add
    local.get 1
    call $fn_3567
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
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 9424
  ;; Initial table slot: 3261
  (func $fn_9424 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 v128)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i64.const 69784829952
    i64.store offset=64
    local.get 2
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store offset=48
    local.get 2
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store offset=32
    local.get 1
    i32.load offset=24
    i32.const 1
    i32.sub
    i32.const 92
    i32.le_u
    if  ;; label = @1
      local.get 1
      local.get 2
      i32.const 32
      i32.add
      call $fn_822
    end
    local.get 1
    call $fn_269
    local.tee 4
    i32.const 4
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
    local.get 1
    i32.load8_u offset=97
    local.set 6
    local.get 1
    call $fn_269
    local.tee 7
    i32.const 4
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
    local.get 1
    i32.load8_u offset=97
    local.set 8
    local.get 2
    i32.const 16
    i32.add
    local.get 1
    call $fn_2013
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block (result i32)  ;; label = @6
                local.get 1
                i32.load offset=24
                local.tee 3
                i32.const 1
                i32.sub
                i32.const 83
                i32.le_u
                if  ;; label = @7
                  local.get 3
                  i32.const 81
                  i32.le_u
                  if  ;; label = @8
                    local.get 1
                    call $fn_541
                    i32.eqz
                    br_if 4 (;@4;)
                    local.get 2
                    i32.const 12
                    i32.add
                    local.get 1
                    call $fn_2114
                    br 3 (;@5;)
                  end
                  local.get 1
                  call $fn_269
                  local.set 3
                  local.get 2
                  i32.const 12
                  i32.add
                  local.get 1
                  call $fn_2114
                  local.get 3
                  i32.const 0
                  local.get 3
                  i32.const 2
                  i32.lt_u
                  select
                  br 1 (;@6;)
                end
                local.get 1
                call $fn_269
                local.tee 3
                i32.const 2
                i32.ge_u
                if  ;; label = @7
                  local.get 1
                  i32.load8_u offset=97
                  i32.eqz
                  if  ;; label = @8
                    local.get 1
                    i32.const 1
                    i32.store8 offset=97
                    local.get 1
                    local.get 1
                    i32.load offset=4
                    i32.store
                  end
                end
                local.get 1
                i32.load8_u offset=97
                local.set 5
                local.get 2
                i32.const 12
                i32.add
                local.get 1
                call $fn_2114
                i32.const 0
                local.get 3
                local.get 5
                select
              end
              local.set 5
            end
            local.get 2
            i32.load offset=12
            local.tee 1
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            i32.const 1
            i32.atomic.rmw.add offset=4
            drop
            i32.const 0
            local.set 3
            local.get 1
            f32.load offset=12
            local.get 1
            f32.load offset=20
            f32.lt
            i32.eqz
            br_if 1 (;@3;)
            local.get 1
            f32.load offset=16
            local.get 1
            f32.load offset=24
            f32.lt
            i32.eqz
            br_if 1 (;@3;)
            local.get 2
            f32.load offset=16
            local.get 2
            f32.load offset=24
            f32.lt
            i32.eqz
            br_if 1 (;@3;)
            local.get 2
            f32.load offset=20
            local.get 2
            f32.load offset=28
            f32.lt
            i32.eqz
            br_if 1 (;@3;)
            i32.const 40
            call $allocate_or_abort_207
            local.tee 3
            i32.const 1
            i32.store offset=4
            local.get 3
            i32.const 939912
            i32.store
            local.get 3
            local.get 1
            i32.store offset=8
            local.get 3
            i32.const 940128
            i32.store
            local.get 2
            v128.load offset=16 align=4
            local.set 9
            local.get 3
            local.get 5
            i32.store offset=36
            local.get 3
            i32.const 0
            local.get 7
            local.get 8
            select
            i32.store offset=32
            local.get 3
            i32.const 0
            local.get 4
            local.get 6
            select
            i32.store offset=28
            local.get 3
            local.get 9
            v128.store offset=12 align=4
            local.get 2
            i32.const 12
            i32.add
            local.get 3
            local.get 2
            i32.const 32
            i32.add
            call $fn_701
            local.get 3
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.eq
            if  ;; label = @5
              local.get 3
              local.get 3
              i32.load
              i32.load offset=8
              call_indirect (type 0)
            end
            local.get 0
            local.get 2
            i32.load offset=12
            i32.store
            br 2 (;@2;)
          end
          i32.const 1
          local.set 3
          i32.const 0
          local.set 1
        end
        local.get 2
        i32.const 12
        i32.add
        call $fn_1807
        local.get 2
        i32.load offset=12
        local.set 4
        local.get 2
        i32.const 0
        i32.store offset=12
        local.get 0
        local.get 4
        i32.store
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
        local.get 3
        br_if 1 (;@1;)
      end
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
    i32.const 80
    i32.add
    global.set 0)
  ;; Function 9425
  ;; Public source: SkCoordClampShader::getTypeName() const | src/shaders/SkCoordClampShader.cpp | match: exact
  ;; Initial table slot: 3254
  (func $fn_9425 (type 1) (param i32) (result i32)
    i32.const 41945)
  ;; Function 9426
  ;; Initial table slot: 3253
  (func $fn_9426 (type 1) (param i32) (result i32)
    i32.const 3250)
  ;; Function 9427
  ;; Public source: SkCoordClampShader::appendStages(SkStageRec const&, SkShaders::MatrixRec const&) const | src/shaders/SkCoordClampShader.cpp | match: exact
  ;; Initial table slot: 3258
  (func $fn_9427 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32)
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
      i32.const 0
      local.get 1
      i32.load offset=4
      local.tee 2
      i32.load offset=4
      local.tee 4
      i32.sub
      i32.const 3
      i32.and
      local.tee 5
      i32.const 16
      i32.or
      local.get 2
      i32.load offset=8
      local.get 4
      i32.sub
      i32.gt_u
      if  ;; label = @2
        local.get 2
        i32.const 16
        i32.const 4
        call $fn_232
        i32.const 0
        local.get 2
        i32.load offset=4
        local.tee 4
        i32.sub
        i32.const 3
        i32.and
        local.set 5
      end
      local.get 2
      local.get 4
      local.get 5
      i32.add
      local.tee 2
      i32.const 16
      i32.add
      i32.store offset=4
      local.get 2
      local.get 0
      v128.load offset=12 align=4
      v128.store align=4
      local.get 1
      i32.load
      i32.const 92
      local.get 2
      call $via_image_encode_to_bytes_227
      local.get 0
      i32.load offset=8
      local.tee 0
      local.get 1
      local.get 3
      i32.const 48
      i32.add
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
  ;; Function 9428
  ;; Public source: SkCoordClampShader::flatten(SkWriteBuffer&) const | src/shaders/SkCoordClampShader.cpp | match: exact
  ;; Initial table slot: 3255
  (func $fn_9428 (type 2) (param i32 i32)
    local.get 1
    local.get 0
    i32.load offset=8
    local.get 1
    i32.load
    i32.load offset=44
    call_indirect (type 2)
    local.get 1
    local.get 0
    i32.const 12
    i32.add
    local.get 1
    i32.load
    i32.load offset=88
    call_indirect (type 2))
  ;; Function 9429
  ;; Initial table slot: 3250
  (func $fn_9429 (type 2) (param i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 1
    i32.const 7
    call $fn_459
    local.set 2
    local.get 3
    local.get 1
    call $fn_2013
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 2
            if  ;; label = @5
              local.get 1
              i32.load8_u offset=97
              br_if 2 (;@3;)
              local.get 3
              f32.load
              local.get 3
              f32.load offset=8
              f32.le
              i32.eqz
              br_if 1 (;@4;)
              local.get 3
              f32.load offset=4
              local.get 3
              f32.load offset=12
              f32.le
              i32.eqz
              br_if 1 (;@4;)
              i32.const 28
              call $allocate_or_abort_207
              local.tee 1
              i32.const 1
              i32.store offset=4
              local.get 1
              i32.const 939912
              i32.store
              local.get 1
              local.tee 4
              local.get 2
              i32.store offset=8
              local.get 1
              i32.const 940056
              i32.store
              local.get 1
              local.get 3
              v128.load align=4
              v128.store offset=12 align=4
              br 3 (;@2;)
            end
            local.get 1
            i32.load8_u offset=97
            i32.eqz
            if  ;; label = @5
              local.get 1
              i32.const 1
              i32.store8 offset=97
              local.get 1
              local.get 1
              i32.load offset=4
              i32.store
            end
            local.get 1
            i32.load8_u offset=97
            i32.const 1
            i32.ne
            br_if 2 (;@2;)
            local.get 0
            i32.const 0
            i32.store
            br 3 (;@1;)
          end
          local.get 0
          i32.const 0
          i32.store
          local.get 2
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 2 (;@1;)
          local.get 2
          local.get 2
          i32.load
          i32.load offset=8
          call_indirect (type 0)
          br 2 (;@1;)
        end
        local.get 0
        i32.const 0
        i32.store
        local.get 2
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.ne
        br_if 1 (;@1;)
        local.get 2
        local.get 2
        i32.load
        i32.load offset=8
        call_indirect (type 0)
        br 1 (;@1;)
      end
      local.get 0
      local.get 4
      i32.store
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 9430
  ;; Public source: SkBlendShader::getTypeName() const | src/shaders/SkBlendShader.cpp | match: exact
  ;; Initial table slot: 3245
  (func $fn_9430 (type 1) (param i32) (result i32)
    i32.const 42157)
  ;; Function 9431
  ;; Initial table slot: 3244
  (func $fn_9431 (type 1) (param i32) (result i32)
    i32.const 3241)
  ;; Function 9432
  ;; Public source: SkBlendShader::appendStages(SkStageRec const&, SkShaders::MatrixRec const&) const | src/shaders/SkBlendShader.cpp | match: exact
  ;; Initial table slot: 3249
  (func $fn_9432 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=12
    local.set 7
    local.get 0
    i32.load offset=8
    local.set 5
    i32.const 0
    local.get 1
    i32.load offset=4
    local.tee 3
    i32.load offset=4
    local.tee 4
    i32.sub
    i32.const 3
    i32.and
    local.tee 6
    i32.const 384
    i32.or
    local.get 3
    i32.load offset=8
    local.get 4
    i32.sub
    i32.gt_u
    if  ;; label = @1
      local.get 3
      i32.const 384
      i32.const 4
      call $fn_232
      i32.const 0
      local.get 3
      i32.load offset=4
      local.tee 4
      i32.sub
      i32.const 3
      i32.and
      local.set 6
    end
    local.get 3
    local.get 4
    local.get 6
    i32.add
    local.tee 3
    i32.const 384
    i32.add
    i32.store offset=4
    local.get 2
    i32.load8_u offset=121
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 1
      i32.load
      i32.const 170
      local.get 3
      call $via_image_encode_to_bytes_227
    end
    i32.const 0
    local.set 4
    block  ;; label = @1
      local.get 5
      local.get 1
      local.get 2
      local.get 5
      i32.load
      i32.load offset=44
      call_indirect (type 5)
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load
      i32.const 48
      local.get 3
      i32.const 128
      i32.add
      local.tee 5
      call $via_image_encode_to_bytes_227
      local.get 2
      i32.load8_u offset=121
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 1
        i32.load
        i32.const 171
        local.get 3
        call $via_image_encode_to_bytes_227
      end
      local.get 7
      local.get 1
      local.get 2
      local.get 7
      i32.load
      i32.load offset=44
      call_indirect (type 5)
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load
      i32.const 50
      local.get 5
      call $via_image_encode_to_bytes_227
      local.get 0
      i32.load offset=16
      local.get 1
      i32.load
      call $fn_2488
      i32.const 1
      local.set 4
    end
    local.get 4)
  ;; Function 9433
  ;; Public source: SkBlendShader::flatten(SkWriteBuffer&) const | src/shaders/SkBlendShader.cpp | match: exact
  ;; Initial table slot: 3246
  (func $fn_9433 (type 2) (param i32 i32)
    local.get 1
    local.get 0
    i32.load offset=8
    local.get 1
    i32.load
    i32.load offset=44
    call_indirect (type 2)
    local.get 1
    local.get 0
    i32.load offset=12
    local.get 1
    i32.load
    i32.load offset=44
    call_indirect (type 2)
    local.get 1
    local.get 0
    i32.load offset=16
    local.get 1
    i32.load
    i32.load offset=28
    call_indirect (type 2))
  ;; Function 9434
  ;; Public source: SkBlendShader::isOpaque() const | src/shaders/SkBlendShader.cpp | match: exact
  ;; Initial table slot: 3247
  (func $fn_9434 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=16
      local.get 2
      i32.const 12
      i32.add
      local.get 2
      i32.const 8
      i32.add
      call $fn_1497
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=12
      local.tee 1
      local.get 1
      i32.load
      i32.load offset=28
      call_indirect (type 1)
      local.set 4
      local.get 0
      i32.load offset=8
      local.tee 0
      local.get 0
      i32.load
      i32.load offset=28
      call_indirect (type 1)
      local.set 0
      block  ;; label = @2
        local.get 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.load offset=12
        local.tee 3
        i32.const 8
        i32.gt_u
        br_if 0 (;@2;)
        i32.const 1
        local.set 1
        i32.const 1
        local.get 3
        i32.shl
        local.tee 3
        i32.const 70
        i32.and
        br_if 1 (;@1;)
        local.get 3
        i32.const 272
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        local.set 1
        br 1 (;@1;)
      end
      i32.const 0
      local.set 1
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1
      local.set 1
      local.get 2
      i32.load offset=8
      local.tee 0
      i32.const 1
      i32.eq
      br_if 0 (;@1;)
      local.get 4
      local.get 0
      i32.const -5
      i32.and
      i32.const 2
      i32.eq
      i32.and
      br_if 0 (;@1;)
      local.get 0
      i32.const 4
      i32.sub
      i32.const -5
      i32.and
      i32.eqz
      local.set 1
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    local.get 1)
  ;; Function 9435
  ;; Initial table slot: 3241
  (func $fn_9435 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 1
    i32.const 7
    call $fn_459
    local.tee 3
    i32.const 0
    local.get 1
    i32.const 7
    call $fn_459
    local.tee 4
    select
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
    end
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load8_u offset=97
        br_if 0 (;@2;)
        local.get 1
        call $fn_269
        local.tee 6
        i32.const 255
        i32.eq
        if  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.const 1
            call $fn_459
            local.tee 5
            if  ;; label = @5
              local.get 1
              i32.load8_u offset=97
              i32.eqz
              br_if 1 (;@4;)
              local.get 5
              i32.const -1
              i32.atomic.rmw.add offset=4
              i32.const 1
              i32.ne
              br_if 3 (;@2;)
              local.get 5
              local.get 5
              i32.load
              i32.load offset=8
              call_indirect (type 0)
              br 3 (;@2;)
            end
            local.get 1
            i32.load8_u offset=97
            i32.eqz
            if  ;; label = @5
              local.get 1
              i32.const 1
              i32.store8 offset=97
              local.get 1
              local.get 1
              i32.load offset=4
              i32.store
            end
            local.get 1
            i32.load8_u offset=97
            br_if 2 (;@2;)
          end
          local.get 2
          local.get 5
          i32.store offset=8
          local.get 2
          local.get 3
          i32.store offset=4
          local.get 2
          local.get 4
          i32.store
          local.get 2
          i32.const 12
          i32.add
          local.get 2
          i32.const 8
          i32.add
          local.get 2
          i32.const 4
          i32.add
          local.get 2
          call $fn_3317
          local.get 2
          i32.load offset=12
          local.set 1
          local.get 2
          i32.const 0
          i32.store offset=12
          local.get 0
          local.get 1
          i32.store
          block  ;; label = @4
            local.get 2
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
          block  ;; label = @4
            local.get 2
            i32.load offset=4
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
          local.get 2
          i32.load offset=8
          local.tee 0
          i32.eqz
          br_if 2 (;@1;)
          local.get 0
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 2 (;@1;)
          local.get 0
          local.get 0
          i32.load
          i32.load offset=8
          call_indirect (type 0)
          br 2 (;@1;)
        end
        local.get 6
        i32.const 29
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
        local.get 1
        i32.load8_u offset=97
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 4
          i32.eqz
          if  ;; label = @4
            local.get 2
            i32.const 0
            i32.store offset=12
            local.get 0
            i32.const 0
            i32.store
            br 1 (;@3;)
          end
          i32.const 0
          local.set 1
          block  ;; label = @4
            local.get 3
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            local.set 5
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 6
                  br_table 2 (;@5;) 1 (;@6;) 3 (;@4;) 0 (;@7;)
                end
                i32.const 20
                call $allocate_or_abort_207
                local.tee 1
                i32.const 1
                i32.store offset=4
                local.get 1
                i32.const 939912
                i32.store
                local.get 1
                local.get 6
                i32.store offset=16
                local.get 1
                local.get 4
                i32.store offset=12
                local.get 1
                local.get 3
                i32.store offset=8
                local.get 1
                i32.const 939984
                i32.store
                i32.const 0
                local.set 3
                local.get 1
                local.set 4
              end
              local.get 2
              i32.const 0
              i32.store offset=12
              local.get 0
              local.get 4
              i32.store
              br 2 (;@3;)
            end
            local.get 2
            i32.const 12
            i32.add
            i32.const 0
            call $via_shader_make_blend_1540
            local.get 2
            i32.load offset=12
            local.set 5
            local.get 3
            local.set 1
          end
          local.get 2
          i32.const 0
          i32.store offset=12
          local.get 0
          local.get 5
          i32.store
          local.get 4
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 4
            local.get 4
            i32.load
            i32.load offset=8
            call_indirect (type 0)
          end
          local.get 1
          local.set 3
        end
        local.get 3
        i32.eqz
        br_if 1 (;@1;)
        local.get 3
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.ne
        br_if 1 (;@1;)
        local.get 3
        local.get 3
        i32.load
        i32.load offset=8
        call_indirect (type 0)
        br 1 (;@1;)
      end
      local.get 0
      i32.const 0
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
      local.get 3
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
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 9436
  ;; Public source: SkBlendModeColorFilter::getTypeName() const | src/effects/colorfilters/SkBlendModeColorFilter.cpp | match: exact
  ;; Initial table slot: 3234
  (func $fn_9436 (type 1) (param i32) (result i32)
    i32.const 40155)
  ;; Function 9437
  ;; Initial table slot: 3233
  (func $fn_9437 (type 1) (param i32) (result i32)
    i32.const 3231)
  ;; Function 9438
  ;; Public source: SkBlendModeColorFilter::appendStages(SkStageRec const&, bool) const | src/effects/colorfilters/SkBlendModeColorFilter.cpp | match: exact
  ;; Initial table slot: 3236
  (func $fn_9438 (type 5) (param i32 i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 160
    i32.sub
    local.tee 2
    global.set 0
    local.get 1
    i32.load
    i32.const 0
    i32.const 0
    call $via_image_encode_to_bytes_227
    local.get 2
    local.get 0
    v128.load offset=8 align=4
    v128.store offset=144 align=8
    local.get 2
    i32.const 12
    i32.add
    call $fn_508
    i32.const 3
    local.get 1
    i32.load offset=12
    i32.const 2
    call $fn_428
    local.get 2
    i32.const 144
    i32.add
    local.tee 3
    call $fn_629
    local.get 1
    i32.load
    local.get 1
    i32.load offset=4
    local.get 3
    call $fn_1397
    local.get 0
    i32.load offset=24
    local.get 1
    i32.load
    call $fn_2488
    local.get 2
    i32.const 160
    i32.add
    global.set 0
    i32.const 1)
  ;; Function 9439
  ;; Initial table slot: 3231
  (func $fn_9439 (type 2) (param i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.load offset=24
      i32.const 1
      i32.sub
      i32.const 91
      i32.le_u
      if  ;; label = @2
        local.get 1
        call $fn_269
        local.set 3
        local.get 1
        call $fn_269
        local.set 1
        local.get 2
        i32.const 12
        i32.add
        local.tee 4
        local.get 3
        call $fn_537
        local.get 2
        i32.const 0
        i32.store offset=8
        local.get 2
        i32.const 28
        i32.add
        local.get 4
        local.get 2
        i32.const 8
        i32.add
        local.get 1
        call $fn_1738
        br 1 (;@1;)
      end
      local.get 1
      local.get 2
      i32.const 12
      i32.add
      local.tee 3
      call $fn_518
      local.get 1
      call $fn_269
      local.set 1
      local.get 2
      i32.const 0
      i32.store offset=4
      local.get 2
      i32.const 28
      i32.add
      local.get 3
      local.get 2
      i32.const 4
      i32.add
      local.get 1
      call $fn_1738
    end
    local.get 0
    local.get 2
    i32.load offset=28
    i32.store
    local.get 2
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 9440
  ;; Public source: SkBlendModeColorFilter::flatten(SkWriteBuffer&) const | src/effects/colorfilters/SkBlendModeColorFilter.cpp | match: exact
  ;; Initial table slot: 3235
  (func $fn_9440 (type 2) (param i32 i32)
    local.get 1
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    i32.load
    i32.load offset=56
    call_indirect (type 2)
    local.get 1
    local.get 0
    i32.load offset=24
    local.get 1
    i32.load
    i32.load offset=36
    call_indirect (type 2))
  ;; Function 9441
  ;; Initial table slot: 3237
  (func $fn_9441 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=24
    local.tee 0
    i32.const 2
    i32.eq
    local.get 0
    i32.const 9
    i32.eq
    i32.or)
  ;; Function 9442
  ;; Public source: SkBlendModeColorFilter::onAsAColorMode(unsigned int*, SkBlendMode*) const | src/effects/colorfilters/SkBlendModeColorFilter.cpp | match: exact
  ;; Initial table slot: 3239
  (func $fn_9442 (type 5) (param i32 i32 i32) (result i32)
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 0
      i32.const 8
      i32.add
      call $fn_853
      i32.store
    end
    local.get 2
    if  ;; label = @1
      local.get 2
      local.get 0
      i32.load offset=24
      i32.store
    end
    i32.const 1)
  ;; Function 9443
  ;; Initial table slot: 3227
  (func $fn_9443 (type 1) (param i32) (result i32)
    i32.const 939328)
  ;; Function 9444
  ;; Initial table slot: 3226
  (func $fn_9444 (type 4) (param i32 i32 i32)
    local.get 0
    local.get 2
    call $fn_873)
  ;; Function 9445
  ;; Initial table slot: 3225
  (func $fn_9445 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i64 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    local.get 3
    i32.load
    local.tee 3
    if  ;; label = @1
      local.get 3
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 5
    local.get 3
    i32.store offset=12
    local.get 0
    local.set 3
    global.get 0
    i32.const 32
    i32.sub
    local.tee 0
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 5
          i32.load offset=12
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i64.load32_s offset=8
          local.get 2
          i64.load32_s
          i64.sub
          local.tee 7
          i64.const 0
          i64.le_s
          br_if 0 (;@3;)
          local.get 2
          i64.load32_s offset=12
          local.get 2
          i64.load32_s offset=4
          i64.sub
          local.tee 8
          i64.const 0
          i64.le_s
          br_if 0 (;@3;)
          local.get 7
          local.get 8
          i64.or
          i64.const 2147483648
          i64.lt_u
          br_if 1 (;@2;)
        end
        local.get 3
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      local.get 0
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
      block  ;; label = @2
        local.get 5
        i32.load offset=12
        local.tee 6
        i32.const 0
        local.get 0
        i32.const 0
        local.get 6
        i32.load
        i32.load offset=88
        call_indirect (type 8)
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load
        i32.eqz
        br_if 0 (;@2;)
        i32.const 88
        call $allocate_or_abort_207
        local.set 4
        local.get 0
        call $fn_1111
        local.set 6
        local.get 4
        i32.const 938648
        i32.store
        local.get 4
        i32.const 1
        i32.store offset=4
        local.get 4
        local.get 2
        v128.load align=4
        v128.store offset=8 align=4
        local.get 4
        local.get 6
        if (result i32)  ;; label = @3
          local.get 6
        else
          call $fn_1205
        end
        i32.store offset=24
        local.get 0
        i32.load offset=12
        local.tee 2
        if  ;; label = @3
          local.get 2
          i32.const 1
          i32.atomic.rmw.add
          drop
        end
        local.get 4
        local.get 2
        i32.store offset=28
        local.get 4
        local.get 0
        i64.load offset=16 align=4
        i64.store offset=32 align=4
        local.get 4
        local.get 1
        v128.load offset=12 align=4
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
      local.get 3
      local.get 4
      i32.store
      local.get 0
      call $fn_246
    end
    local.get 0
    i32.const 32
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
  ;; Function 9446
  ;; Initial table slot: 3224
  (func $fn_9446 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    local.get 2
    i64.load align=4
    i64.store offset=16
    local.get 1
    i32.load offset=28
    local.set 2
    local.get 3
    i32.load
    local.set 6
    local.get 3
    i32.const 0
    i32.store
    local.get 5
    local.get 6
    i32.store offset=12
    local.get 5
    local.get 5
    i64.load offset=16
    i64.store
    local.get 5
    i32.const 28
    i32.add
    local.get 5
    local.get 2
    i32.const 2
    local.get 5
    i32.const 12
    i32.add
    call $fn_1341
    block  ;; label = @1
      local.get 5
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
      call $free
    end
    local.get 5
    i32.const 8
    i32.add
    local.get 5
    i32.const 28
    i32.add
    local.tee 2
    local.get 4
    local.get 1
    i32.const 12
    i32.add
    local.get 4
    select
    i32.const 0
    call $fn_2499
    local.get 0
    local.get 5
    i32.load offset=8
    i32.store
    local.get 2
    call $fn_211
    drop
    local.get 5
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 9447
  ;; Initial table slot: 3223
  (func $fn_9447 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.const 939700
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
  ;; Function 9448
  ;; Public source: (anonymous namespace)::A8Pass::blurSegment(int, void const*, int, void*, int) | src/core/SkBlurEngine.cpp | match: exact
  ;; Initial table slot: 3220
  (func $fn_9448 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    local.get 1
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 0
      i32.load offset=60
      local.set 11
      local.get 0
      i32.load offset=56
      local.set 9
      local.get 0
      i32.load offset=52
      local.set 10
      local.get 0
      i32.load offset=48
      local.set 6
      local.get 0
      i32.load offset=44
      local.set 7
      local.get 0
      i32.load offset=40
      local.set 8
      block  ;; label = @2
        local.get 2
        local.get 4
        i32.or
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.load offset=20
          local.set 3
          local.get 0
          i32.load offset=28
          local.set 4
          local.get 0
          i32.load offset=36
          local.set 5
          loop  ;; label = @4
            local.get 6
            i32.load
            local.set 12
            local.get 6
            local.get 9
            local.get 10
            i32.add
            local.tee 2
            i32.store
            local.get 7
            i32.load
            local.set 9
            local.get 0
            i32.load offset=32
            local.set 13
            local.get 7
            local.get 10
            i32.store
            local.get 8
            i32.load
            local.set 14
            local.get 0
            i32.load offset=24
            local.set 15
            local.get 8
            i32.const 0
            i32.store
            local.get 6
            i32.const 4
            i32.add
            local.tee 6
            local.get 13
            local.get 5
            local.get 6
            i32.gt_u
            select
            local.set 6
            local.get 7
            i32.const 4
            i32.add
            local.tee 7
            local.get 15
            local.get 4
            local.get 7
            i32.gt_u
            select
            local.set 7
            local.get 8
            i32.const 4
            i32.add
            local.tee 8
            local.get 0
            i32.load offset=16
            local.get 3
            local.get 8
            i32.gt_u
            select
            local.set 8
            local.get 2
            local.get 11
            i32.add
            local.get 12
            i32.sub
            local.set 11
            local.get 2
            local.get 9
            i32.sub
            local.set 9
            local.get 10
            local.get 14
            i32.sub
            local.set 10
            local.get 1
            i32.const 1
            i32.gt_u
            local.get 1
            i32.const 1
            i32.sub
            local.set 1
            br_if 0 (;@4;)
          end
          br 1 (;@2;)
        end
        block  ;; label = @3
          local.get 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 4
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=20
          local.set 12
          local.get 0
          i32.load offset=28
          local.set 13
          local.get 0
          i32.load offset=36
          local.set 14
          loop  ;; label = @4
            local.get 6
            i32.load
            local.set 15
            local.get 6
            local.get 9
            local.get 10
            local.get 2
            i32.load8_u
            local.tee 9
            i32.add
            local.tee 4
            i32.add
            local.tee 5
            i32.store
            local.get 7
            i32.load
            local.set 10
            local.get 0
            i32.load offset=32
            local.set 16
            local.get 7
            local.get 4
            i32.store
            local.get 8
            i32.load
            local.set 17
            local.get 0
            i32.load offset=24
            local.set 18
            local.get 8
            local.get 9
            i32.store
            local.get 6
            i32.const 4
            i32.add
            local.tee 6
            local.get 16
            local.get 6
            local.get 14
            i32.lt_u
            select
            local.set 6
            local.get 7
            i32.const 4
            i32.add
            local.tee 7
            local.get 18
            local.get 7
            local.get 13
            i32.lt_u
            select
            local.set 7
            local.get 8
            i32.const 4
            i32.add
            local.tee 8
            local.get 0
            i32.load offset=16
            local.get 8
            local.get 12
            i32.lt_u
            select
            local.set 8
            local.get 11
            local.get 15
            i32.sub
            local.get 5
            i32.add
            local.set 11
            local.get 2
            local.get 3
            i32.add
            local.set 2
            local.get 5
            local.get 10
            i32.sub
            local.set 9
            local.get 4
            local.get 17
            i32.sub
            local.set 10
            local.get 1
            i32.const 1
            i32.gt_u
            local.get 1
            i32.const 1
            i32.sub
            local.set 1
            br_if 0 (;@4;)
          end
          br 1 (;@2;)
        end
        block  ;; label = @3
          local.get 2
          br_if 0 (;@3;)
          local.get 4
          i32.eqz
          br_if 0 (;@3;)
          loop  ;; label = @4
            local.get 6
            i32.load
            local.set 3
            local.get 0
            i64.load offset=8
            local.set 21
            local.get 6
            local.get 9
            local.get 10
            i32.add
            local.tee 2
            i32.store
            local.get 7
            i32.load
            local.set 9
            local.get 0
            i32.load offset=32
            local.set 12
            local.get 0
            i32.load offset=36
            local.set 13
            local.get 7
            local.get 10
            i32.store
            local.get 8
            i32.load
            local.set 14
            local.get 0
            i32.load offset=24
            local.set 15
            local.get 0
            i32.load offset=28
            local.set 16
            local.get 8
            i32.const 0
            i32.store
            local.get 0
            i32.load offset=16
            local.set 17
            local.get 0
            i32.load offset=20
            local.set 18
            local.get 4
            local.get 21
            local.get 2
            local.get 11
            i32.add
            local.tee 11
            i64.extend_i32_u
            i64.mul
            i64.const 2147483648
            i64.add
            i64.const 32
            i64.shr_u
            i64.store8
            local.get 6
            i32.const 4
            i32.add
            local.tee 6
            local.get 12
            local.get 6
            local.get 13
            i32.lt_u
            select
            local.set 6
            local.get 7
            i32.const 4
            i32.add
            local.tee 7
            local.get 15
            local.get 7
            local.get 16
            i32.lt_u
            select
            local.set 7
            local.get 8
            i32.const 4
            i32.add
            local.tee 8
            local.get 17
            local.get 8
            local.get 18
            i32.lt_u
            select
            local.set 8
            local.get 4
            local.get 5
            i32.add
            local.set 4
            local.get 11
            local.get 3
            i32.sub
            local.set 11
            local.get 2
            local.get 9
            i32.sub
            local.set 9
            local.get 10
            local.get 14
            i32.sub
            local.set 10
            local.get 1
            i32.const 1
            i32.gt_u
            local.get 1
            i32.const 1
            i32.sub
            local.set 1
            br_if 0 (;@4;)
          end
          br 1 (;@2;)
        end
        local.get 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        i32.eqz
        br_if 0 (;@2;)
        loop  ;; label = @3
          local.get 6
          i32.load
          local.set 12
          local.get 0
          i64.load offset=8
          local.set 21
          local.get 6
          local.get 10
          local.get 2
          i32.load8_u
          local.tee 13
          i32.add
          local.tee 10
          local.get 9
          i32.add
          local.tee 9
          i32.store
          local.get 7
          i32.load
          local.set 14
          local.get 0
          i32.load offset=32
          local.set 15
          local.get 0
          i32.load offset=36
          local.set 16
          local.get 7
          local.get 10
          i32.store
          local.get 8
          i32.load
          local.set 17
          local.get 0
          i32.load offset=24
          local.set 18
          local.get 0
          i32.load offset=28
          local.set 19
          local.get 8
          local.get 13
          i32.store
          local.get 0
          i32.load offset=16
          local.set 13
          local.get 0
          i32.load offset=20
          local.set 20
          local.get 4
          local.get 21
          local.get 9
          local.get 11
          i32.add
          local.tee 11
          i64.extend_i32_u
          i64.mul
          i64.const 2147483648
          i64.add
          i64.const 32
          i64.shr_u
          i64.store8
          local.get 6
          i32.const 4
          i32.add
          local.tee 6
          local.get 15
          local.get 6
          local.get 16
          i32.lt_u
          select
          local.set 6
          local.get 7
          i32.const 4
          i32.add
          local.tee 7
          local.get 18
          local.get 7
          local.get 19
          i32.lt_u
          select
          local.set 7
          local.get 8
          i32.const 4
          i32.add
          local.tee 8
          local.get 13
          local.get 8
          local.get 20
          i32.lt_u
          select
          local.set 8
          local.get 4
          local.get 5
          i32.add
          local.set 4
          local.get 2
          local.get 3
          i32.add
          local.set 2
          local.get 11
          local.get 12
          i32.sub
          local.set 11
          local.get 9
          local.get 14
          i32.sub
          local.set 9
          local.get 10
          local.get 17
          i32.sub
          local.set 10
          local.get 1
          i32.const 1
          i32.gt_u
          local.get 1
          i32.const 1
          i32.sub
          local.set 1
          br_if 0 (;@3;)
        end
      end
      local.get 0
      local.get 11
      i32.store offset=60
      local.get 0
      local.get 9
      i32.store offset=56
      local.get 0
      local.get 10
      i32.store offset=52
      local.get 0
      local.get 6
      i32.store offset=48
      local.get 0
      local.get 7
      i32.store offset=44
      local.get 0
      local.get 8
      i32.store offset=40
    end)
  ;; Function 9449
  ;; Public source: (anonymous namespace)::A8Pass::startBlur() | src/core/SkBlurEngine.cpp | match: exact
  ;; Initial table slot: 3219
  (func $fn_9449 (type 0) (param i32)
    (local i32 i32)
    local.get 0
    i32.const 0
    i32.store offset=60
    local.get 0
    i64.const 0
    i64.store offset=52 align=4
    local.get 0
    local.get 0
    i32.load offset=36
    local.tee 1
    local.get 0
    i32.load offset=16
    local.tee 2
    i32.ne
    if (result i32)  ;; label = @1
      local.get 1
      local.get 2
      i32.sub
      local.tee 1
      if  ;; label = @2
        local.get 2
        i32.const 0
        local.get 1
        memory.fill
      end
      local.get 0
      i32.load offset=16
    else
      local.get 2
    end
    i32.store offset=40
    local.get 0
    local.get 0
    i32.load offset=24
    i32.store offset=44
    local.get 0
    local.get 0
    i32.load offset=32
    i32.store offset=48)
  ;; Function 9450
  ;; Public source: (anonymous namespace)::A8Pass::MakeMaker(float, SkArenaAlloc*)::Maker::bufferSizeBytes() const | src/core/SkBlurEngine.cpp | match: exact
  ;; Initial table slot: 3217
  (func $fn_9450 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 0
    i32.const 1
    i32.sub
    local.tee 1
    local.get 0
    local.get 0
    i32.const 1
    i32.and
    select
    i32.const 2
    i32.shl
    local.get 1
    i32.const 3
    i32.shl
    i32.add)
  ;; Function 9451
  ;; Initial table slot: 3216
  (func $fn_9451 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    i32.load offset=4
    local.set 3
    local.get 2
    i32.const 69
    i32.const 8
    call $fn_261
    local.set 0
    local.get 2
    i32.load offset=4
    local.set 4
    local.get 2
    local.get 0
    i32.const -64
    i32.sub
    i32.store offset=4
    local.get 2
    i32.const 3171
    local.get 0
    local.get 4
    i32.sub
    call $fn_262
    local.get 0
    local.get 1
    local.get 3
    i32.const 1
    i32.sub
    local.tee 2
    i32.const 2
    i32.shl
    local.tee 5
    i32.add
    local.tee 4
    local.get 5
    i32.add
    local.tee 5
    i32.store offset=32
    local.get 0
    local.get 5
    i32.store offset=28
    local.get 0
    local.get 4
    i32.store offset=24
    local.get 0
    local.get 4
    i32.store offset=20
    local.get 0
    local.get 1
    i32.store offset=16
    local.get 0
    i32.const 939676
    i32.store
    local.get 0
    local.get 2
    local.get 2
    local.get 3
    local.get 3
    i32.const 1
    i32.and
    local.tee 1
    select
    local.tee 2
    i32.const 1
    i32.shr_s
    i32.add
    i32.store offset=4
    local.get 0
    local.get 5
    local.get 2
    i32.const 2
    i32.shl
    i32.add
    i32.store offset=36
    local.get 0
    f64.const 0x1p+0 (;=1;)
    i32.const 0
    local.get 3
    local.get 3
    i32.mul
    local.tee 2
    local.get 1
    select
    local.get 2
    local.get 3
    i32.mul
    i32.add
    f64.convert_i32_s
    f64.div
    f64.const 0x1p+32 (;=4.29497e+09;)
    f64.mul
    call $fn_429
    i64.trunc_sat_f64_u
    i64.store offset=8
    local.get 0)
  ;; Function 9452
  ;; Public source: (anonymous namespace)::GaussianPass<unsigned char>::blurSegment(int, void const*, int, void*, int) | src/core/SkBlurEngine.cpp | match: exact
  ;; Initial table slot: 3214
  (func $fn_9452 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 f32)
    local.get 0
    i32.load offset=20
    local.set 8
    local.get 1
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      loop  ;; label = @2
        f32.const 0x0p+0 (;=0;)
        local.set 15
        local.get 0
        i32.load offset=16
        local.tee 9
        local.get 8
        local.get 0
        i32.load offset=8
        local.tee 6
        i32.add
        i32.const 1
        i32.sub
        local.get 6
        i32.rem_s
        i32.const 2
        i32.shl
        i32.add
        local.get 2
        if (result f32)  ;; label = @3
          local.get 2
          i32.load8_u
          f32.convert_i32_u
          f32.const 0x1.010102p-8 (;=0.00392157;)
          f32.mul
        else
          f32.const 0x0p+0 (;=0;)
        end
        f32.store
        local.get 4
        if (result i32)  ;; label = @3
          local.get 4
          f32.const 0x1.fep+7 (;=255;)
          local.get 6
          i32.const 0
          i32.le_s
          if (result f32)  ;; label = @4
            f32.const 0x1p-1 (;=0.5;)
          else
            local.get 6
            i32.const 1
            i32.and
            local.get 0
            i32.load offset=12
            local.set 10
            block  ;; label = @5
              local.get 6
              i32.const 1
              i32.eq
              if  ;; label = @6
                i32.const 0
                local.set 7
                br 1 (;@5;)
              end
              local.get 6
              i32.const 2147483646
              i32.and
              local.set 13
              i32.const 0
              local.set 7
              i32.const 0
              local.set 11
              loop  ;; label = @6
                local.get 15
                local.get 10
                local.get 7
                i32.const 2
                i32.shl
                i32.add
                f32.load
                local.get 9
                local.get 7
                local.get 8
                i32.add
                local.get 6
                i32.rem_s
                i32.const 2
                i32.shl
                i32.add
                f32.load
                f32.mul
                f32.add
                local.get 10
                local.get 7
                i32.const 1
                i32.or
                local.tee 14
                i32.const 2
                i32.shl
                i32.add
                f32.load
                local.get 9
                local.get 8
                local.get 14
                i32.add
                local.get 6
                i32.rem_s
                i32.const 2
                i32.shl
                i32.add
                f32.load
                f32.mul
                f32.add
                local.set 15
                local.get 7
                i32.const 2
                i32.add
                local.set 7
                local.get 11
                i32.const 2
                i32.add
                local.tee 11
                local.get 13
                i32.ne
                br_if 0 (;@6;)
              end
            end
            if (result f32)  ;; label = @5
              local.get 15
              local.get 10
              local.get 7
              i32.const 2
              i32.shl
              i32.add
              f32.load
              local.get 9
              local.get 7
              local.get 8
              i32.add
              local.get 6
              i32.rem_s
              i32.const 2
              i32.shl
              i32.add
              f32.load
              f32.mul
              f32.add
            else
              local.get 15
            end
            f32.const 0x1.fep+7 (;=255;)
            f32.mul
            f32.const 0x1p-1 (;=0.5;)
            f32.add
          end
          local.tee 15
          local.get 15
          f32.const 0x1.fep+7 (;=255;)
          f32.gt
          select
          local.tee 15
          f32.const 0x0p+0 (;=0;)
          local.get 15
          f32.const 0x0p+0 (;=0;)
          f32.gt
          select
          i32.trunc_sat_f32_u
          i32.store8
          local.get 0
          i32.load offset=8
          local.set 6
          local.get 4
          local.get 5
          i32.add
        else
          i32.const 0
        end
        local.set 4
        local.get 2
        local.get 3
        i32.add
        i32.const 0
        local.get 2
        select
        local.set 2
        local.get 8
        i32.const 1
        i32.add
        local.get 6
        i32.rem_s
        local.set 8
        local.get 1
        i32.const 1
        i32.gt_u
        local.get 1
        i32.const 1
        i32.sub
        local.set 1
        br_if 0 (;@2;)
      end
    end
    local.get 0
    local.get 8
    i32.store offset=20)
  ;; Function 9453
  ;; Public source: (anonymous namespace)::GaussianPass<unsigned char>::startBlur() | src/core/SkBlurEngine.cpp | match: exact
  ;; Initial table slot: 3213
  (func $fn_9453 (type 0) (param i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=8
      i32.const 2
      i32.shl
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=16
      i32.const 0
      local.get 1
      memory.fill
    end
    local.get 0
    i32.const 0
    i32.store offset=20)
  ;; Function 9454
  ;; Initial table slot: 3211
  (func $fn_9454 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=4
    i32.const 3
    i32.shl)
  ;; Function 9455
  ;; Initial table slot: 3210
  (func $fn_9455 (type 5) (param i32 i32 i32) (result i32)
    (local f32 f32 f32 i32 i32 i32 i32 i32 i32 i32 v128)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              f32.load offset=8
              local.tee 3
              f32.const 0x1.eb851ep-6 (;=0.03;)
              f32.le
              if  ;; label = @6
                local.get 1
                i32.const 4
                i32.add
                local.set 8
                f32.const 0x1p+0 (;=1;)
                local.set 4
                i32.const 1
                local.set 12
                br 1 (;@5;)
              end
              local.get 1
              local.get 3
              f32.const 0x1.8p+1 (;=3;)
              f32.mul
              f32.ceil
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
              local.tee 9
              i32.const 1
              i32.shl
              local.tee 6
              i32.const 1
              i32.or
              local.tee 12
              i32.const 2
              i32.shl
              i32.add
              local.set 8
              local.get 9
              i32.const 0
              i32.gt_s
              if  ;; label = @6
                f32.const 0x1p+0 (;=1;)
                local.get 3
                local.get 3
                local.get 3
                f32.add
                f32.mul
                f32.div
                local.set 4
                br 2 (;@4;)
              end
              f32.const 0x1p+0 (;=1;)
              local.set 4
              local.get 9
              i32.const 0
              i32.lt_s
              br_if 2 (;@3;)
            end
            i32.const 0
            local.set 9
          end
          i32.const 0
          local.set 0
          local.get 6
          i32.const 0
          local.get 6
          i32.const 0
          i32.gt_s
          select
          local.set 7
          local.get 6
          i32.const 1
          i32.or
          local.set 10
          f32.const 0x0p+0 (;=0;)
          local.set 3
          loop  ;; label = @4
            local.get 0
            local.get 10
            i32.eq
            br_if 3 (;@1;)
            local.get 8
            local.get 0
            i32.const 2
            i32.shl
            i32.add
            local.get 4
            local.get 0
            local.get 9
            i32.sub
            f32.convert_i32_s
            local.tee 5
            local.get 5
            f32.mul
            f32.mul
            f32.const 0x0p+0 (;=0;)
            f32.add
            f32.neg
            call $via_image_encode_to_bytes_404
            local.tee 5
            f32.store
            local.get 3
            local.get 5
            f32.add
            local.set 3
            local.get 0
            local.get 7
            i32.eq
            local.get 0
            i32.const 1
            i32.add
            local.set 0
            i32.eqz
            br_if 0 (;@4;)
          end
          br 1 (;@2;)
        end
        f32.const 0x0p+0 (;=0;)
        local.set 3
      end
      f32.const 0x1p+0 (;=1;)
      local.get 3
      f32.div
      local.set 3
      i32.const 0
      local.set 0
      block  ;; label = @2
        local.get 6
        i32.const 3
        i32.ge_u
        if  ;; label = @3
          local.get 6
          i32.const 1
          i32.add
          local.tee 10
          i32.const -4
          i32.and
          local.set 0
          local.get 3
          f32x4.splat
          local.set 13
          i32.const 0
          local.set 7
          loop  ;; label = @4
            local.get 8
            local.get 7
            i32.const 2
            i32.shl
            i32.add
            local.tee 11
            local.get 13
            local.get 11
            v128.load align=4
            f32x4.mul
            v128.store align=4
            local.get 7
            i32.const 4
            i32.add
            local.tee 7
            local.get 0
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 0
          local.get 10
          i32.eq
          br_if 1 (;@2;)
        end
        loop  ;; label = @3
          local.get 8
          local.get 0
          i32.const 2
          i32.shl
          i32.add
          local.tee 7
          local.get 3
          local.get 7
          f32.load
          f32.mul
          f32.store
          local.get 0
          local.get 6
          i32.ne
          local.get 0
          i32.const 1
          i32.add
          local.set 0
          br_if 0 (;@3;)
        end
      end
      local.get 2
      i32.const 29
      i32.const 4
      call $fn_261
      local.set 0
      local.get 2
      i32.load offset=4
      local.set 6
      local.get 2
      local.get 0
      i32.const 24
      i32.add
      i32.store offset=4
      local.get 2
      i32.const 3170
      local.get 0
      local.get 6
      i32.sub
      call $fn_262
      local.get 0
      i32.const 0
      i32.store offset=20
      local.get 0
      local.get 1
      i32.store offset=16
      local.get 0
      local.get 8
      i32.store offset=12
      local.get 0
      local.get 12
      i32.store offset=8
      local.get 0
      i32.const 939628
      i32.store
      local.get 0
      local.get 9
      i32.store offset=4
      local.get 0
      return
    end
    unreachable)
  ;; Function 9456
  ;; Public source: (anonymous namespace)::TentPass::blurSegment(int, void const*, int, void*, int) | src/core/SkBlurEngine.cpp | match: exact
  ;; Initial table slot: 3208
  (func $fn_9456 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 112
    i32.sub
    local.tee 6
    global.set 0
    local.get 6
    local.get 0
    i32.load offset=60
    i32.store offset=108
    local.get 6
    local.get 0
    i32.load offset=64
    i32.store offset=104
    local.get 6
    local.get 0
    v128.load offset=28 align=4
    v128.store offset=80
    local.get 6
    local.get 0
    v128.load offset=44 align=4
    v128.store offset=64
    local.get 6
    local.get 0
    i32.store offset=52
    local.get 6
    local.get 6
    i32.const 108
    i32.add
    i32.store offset=60
    local.get 6
    local.get 6
    i32.const 104
    i32.add
    i32.store offset=56
    local.get 6
    local.get 6
    i32.const -64
    i32.sub
    i32.store offset=48
    local.get 6
    local.get 6
    i32.const 80
    i32.add
    i32.store offset=44
    block  ;; label = @1
      local.get 2
      local.get 4
      i32.or
      i32.eqz
      if  ;; label = @2
        local.get 1
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        loop  ;; label = @3
          local.get 6
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=16
          local.get 1
          i32.const 1
          i32.gt_u
          local.get 6
          i32.const 12
          i32.add
          local.get 6
          i32.const 44
          i32.add
          local.get 6
          i32.const 16
          i32.add
          call $fn_2494
          local.get 1
          i32.const 1
          i32.sub
          local.set 1
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        br_if 0 (;@2;)
        local.get 1
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 3
        i32.const 2
        i32.shl
        local.set 4
        loop  ;; label = @3
          local.get 6
          local.get 2
          i32.load align=1
          local.tee 3
          i32.const 8
          i32.shr_u
          i32.const 255
          i32.and
          i32x4.splat
          local.get 3
          i32.const 24
          i32.shr_u
          i32x4.replace_lane 2
          i32.const 32
          i64x2.shl
          local.get 3
          i32x4.splat
          local.get 3
          i32.const 16
          i32.shr_u
          i32x4.replace_lane 1
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          i64x2.extend_low_i32x4_u
          v128.or
          v128.store offset=16
          local.get 2
          local.get 4
          i32.add
          local.set 2
          local.get 1
          i32.const 1
          i32.gt_u
          local.get 6
          i32.const 12
          i32.add
          local.get 6
          i32.const 44
          i32.add
          local.get 6
          i32.const 16
          i32.add
          call $fn_2494
          local.get 1
          i32.const 1
          i32.sub
          local.set 1
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 2
        br_if 0 (;@2;)
        local.get 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 5
        i32.const 2
        i32.shl
        local.set 2
        loop  ;; label = @3
          local.get 6
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=16
          local.get 6
          i32.const 12
          i32.add
          local.get 6
          i32.const 44
          i32.add
          local.get 6
          i32.const 16
          i32.add
          call $fn_2494
          local.get 4
          local.get 6
          i32.load offset=12
          i32.store align=1
          local.get 2
          local.get 4
          i32.add
          local.set 4
          local.get 1
          i32.const 1
          i32.gt_u
          local.get 1
          i32.const 1
          i32.sub
          local.set 1
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 6
        local.get 2
        i32.load align=1
        local.tee 7
        i32.const 8
        i32.shr_u
        i32.const 255
        i32.and
        i32x4.splat
        local.get 7
        i32.const 24
        i32.shr_u
        i32x4.replace_lane 2
        i32.const 32
        i64x2.shl
        local.get 7
        i32x4.splat
        local.get 7
        i32.const 16
        i32.shr_u
        i32x4.replace_lane 1
        v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
        v128.and
        i64x2.extend_low_i32x4_u
        v128.or
        v128.store offset=16
        local.get 6
        i32.const 12
        i32.add
        local.get 6
        i32.const 44
        i32.add
        local.get 6
        i32.const 16
        i32.add
        call $fn_2494
        local.get 4
        local.get 6
        i32.load offset=12
        i32.store align=1
        local.get 4
        local.get 5
        i32.const 2
        i32.shl
        i32.add
        local.set 4
        local.get 2
        local.get 3
        i32.const 2
        i32.shl
        i32.add
        local.set 2
        local.get 1
        i32.const 1
        i32.gt_u
        local.get 1
        i32.const 1
        i32.sub
        local.set 1
        br_if 0 (;@2;)
      end
    end
    local.get 0
    local.get 6
    i32.load offset=108
    i32.store offset=60
    local.get 0
    local.get 6
    i32.load offset=104
    i32.store offset=64
    local.get 0
    local.get 6
    v128.load offset=80
    v128.store offset=28 align=4
    local.get 0
    local.get 6
    v128.load offset=64
    v128.store offset=44 align=4
    local.get 6
    i32.const 112
    i32.add
    global.set 0)
  ;; Function 9457
  ;; Public source: (anonymous namespace)::TentPass::startBlur() | src/core/SkBlurEngine.cpp | match: exact
  ;; Initial table slot: 3207
  (func $fn_9457 (type 0) (param i32)
    (local i64 i32 i32)
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=28 align=4
    local.get 0
    local.get 0
    i64.load32_u offset=24
    local.tee 1
    i64.const 32
    i64.shl
    local.get 1
    i64.or
    local.tee 1
    i64.store offset=52 align=4
    local.get 0
    local.get 1
    i64.store offset=44 align=4
    local.get 0
    local.get 0
    i32.load offset=16
    local.tee 2
    local.get 0
    i32.load offset=8
    local.tee 3
    i32.ne
    if (result i32)  ;; label = @1
      local.get 2
      local.get 3
      i32.sub
      local.tee 2
      if  ;; label = @2
        local.get 3
        i32.const 0
        local.get 2
        memory.fill
      end
      local.get 0
      i32.load offset=8
    else
      local.get 3
    end
    i32.store offset=60
    local.get 0
    local.get 0
    i32.load offset=12
    i32.store offset=64)
  ;; Function 9458
  ;; Initial table slot: 3205
  (func $fn_9458 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=4
    i32.const 5
    i32.shl
    i32.const 32
    i32.sub)
  ;; Function 9459
  ;; Initial table slot: 3169
  (func $fn_9459 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 73
    i32.sub)
  ;; Function 9460
  ;; Initial table slot: 3204
  (func $fn_9460 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    i32.load offset=4
    local.tee 0
    i32.const 4104
    i32.le_s
    if  ;; label = @1
      local.get 2
      i32.const 73
      i32.const 4
      call $fn_261
      local.set 3
      local.get 2
      i32.load offset=4
      local.set 4
      local.get 2
      local.get 3
      i32.const 68
      i32.add
      i32.store offset=4
      local.get 2
      i32.const 3169
      local.get 3
      local.get 4
      i32.sub
      call $fn_262
      local.get 3
      local.get 0
      local.get 0
      i32.mul
      local.tee 2
      i32.const 1
      i32.add
      i32.const 1
      i32.shr_u
      i32.store offset=24
      local.get 3
      local.get 1
      local.get 0
      i32.const 1
      i32.sub
      local.tee 0
      i32.const 4
      i32.shl
      local.tee 4
      i32.add
      local.tee 5
      local.get 4
      i32.add
      i32.store offset=16
      local.get 3
      local.get 5
      i32.store offset=12
      local.get 3
      local.get 1
      i32.store offset=8
      local.get 3
      i32.const 939580
      i32.store
      local.get 3
      local.get 0
      i32.store offset=4
      local.get 3
      f64.const 0x1p+0 (;=1;)
      local.get 2
      f64.convert_i32_u
      f64.div
      f64.const 0x1p+32 (;=4.29497e+09;)
      f64.mul
      call $fn_429
      i32.trunc_sat_f64_u
      i32.store offset=20
    end
    local.get 3)
  ;; Function 9461
  ;; Public source: (anonymous namespace)::ThreeBoxApproxPass::blurSegment(int, void const*, int, void*, int) | src/core/SkBlurEngine.cpp | match: exact
  ;; Initial table slot: 3202
  (func $fn_9461 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 128
    i32.sub
    local.tee 6
    global.set 0
    local.get 6
    local.get 0
    i32.load offset=80
    i32.store offset=124
    local.get 6
    local.get 0
    i32.load offset=84
    i32.store offset=120
    local.get 6
    local.get 0
    i32.load offset=88
    i32.store offset=116
    local.get 6
    local.get 0
    v128.load offset=32 align=4
    v128.store offset=96
    local.get 6
    local.get 0
    v128.load offset=48 align=4
    v128.store offset=80
    local.get 6
    local.get 0
    v128.load offset=64 align=4
    v128.store offset=64
    local.get 6
    local.get 0
    i32.store offset=48
    local.get 0
    i32.const -64
    i32.sub
    local.get 6
    local.get 6
    i32.const 124
    i32.add
    i32.store offset=60
    local.get 6
    local.get 6
    i32.const 120
    i32.add
    i32.store offset=56
    local.get 6
    local.get 6
    i32.const 116
    i32.add
    i32.store offset=52
    local.get 6
    local.get 6
    i32.const -64
    i32.sub
    i32.store offset=44
    local.get 6
    local.get 6
    i32.const 80
    i32.add
    i32.store offset=40
    local.get 6
    local.get 6
    i32.const 96
    i32.add
    i32.store offset=36
    block  ;; label = @1
      local.get 2
      local.get 4
      i32.or
      i32.eqz
      if  ;; label = @2
        local.get 1
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        loop  ;; label = @3
          local.get 6
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=16
          local.get 1
          i32.const 1
          i32.gt_u
          local.get 6
          i32.const 12
          i32.add
          local.get 6
          i32.const 36
          i32.add
          local.get 6
          i32.const 16
          i32.add
          call $fn_2496
          local.get 1
          i32.const 1
          i32.sub
          local.set 1
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        br_if 0 (;@2;)
        local.get 1
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 3
        i32.const 2
        i32.shl
        local.set 4
        loop  ;; label = @3
          local.get 6
          local.get 2
          i32.load align=1
          local.tee 3
          i32.const 8
          i32.shr_u
          i32.const 255
          i32.and
          i32x4.splat
          local.get 3
          i32.const 24
          i32.shr_u
          i32x4.replace_lane 2
          i32.const 32
          i64x2.shl
          local.get 3
          i32x4.splat
          local.get 3
          i32.const 16
          i32.shr_u
          i32x4.replace_lane 1
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          i64x2.extend_low_i32x4_u
          v128.or
          v128.store offset=16
          local.get 2
          local.get 4
          i32.add
          local.set 2
          local.get 1
          i32.const 1
          i32.gt_u
          local.get 6
          i32.const 12
          i32.add
          local.get 6
          i32.const 36
          i32.add
          local.get 6
          i32.const 16
          i32.add
          call $fn_2496
          local.get 1
          i32.const 1
          i32.sub
          local.set 1
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 2
        br_if 0 (;@2;)
        local.get 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 5
        i32.const 2
        i32.shl
        local.set 2
        loop  ;; label = @3
          local.get 6
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=16
          local.get 6
          i32.const 12
          i32.add
          local.get 6
          i32.const 36
          i32.add
          local.get 6
          i32.const 16
          i32.add
          call $fn_2496
          local.get 4
          local.get 6
          i32.load offset=12
          i32.store align=1
          local.get 2
          local.get 4
          i32.add
          local.set 4
          local.get 1
          i32.const 1
          i32.gt_u
          local.get 1
          i32.const 1
          i32.sub
          local.set 1
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 6
        local.get 2
        i32.load align=1
        local.tee 7
        i32.const 8
        i32.shr_u
        i32.const 255
        i32.and
        i32x4.splat
        local.get 7
        i32.const 24
        i32.shr_u
        i32x4.replace_lane 2
        i32.const 32
        i64x2.shl
        local.get 7
        i32x4.splat
        local.get 7
        i32.const 16
        i32.shr_u
        i32x4.replace_lane 1
        v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
        v128.and
        i64x2.extend_low_i32x4_u
        v128.or
        v128.store offset=16
        local.get 6
        i32.const 12
        i32.add
        local.get 6
        i32.const 36
        i32.add
        local.get 6
        i32.const 16
        i32.add
        call $fn_2496
        local.get 4
        local.get 6
        i32.load offset=12
        i32.store align=1
        local.get 4
        local.get 5
        i32.const 2
        i32.shl
        i32.add
        local.set 4
        local.get 2
        local.get 3
        i32.const 2
        i32.shl
        i32.add
        local.set 2
        local.get 1
        i32.const 1
        i32.gt_u
        local.get 1
        i32.const 1
        i32.sub
        local.set 1
        br_if 0 (;@2;)
      end
    end
    local.get 0
    local.get 6
    i32.load offset=124
    i32.store offset=80
    local.get 0
    local.get 6
    i32.load offset=120
    i32.store offset=84
    local.get 0
    local.get 6
    i32.load offset=116
    i32.store offset=88
    local.get 0
    local.get 6
    v128.load offset=96
    v128.store offset=32 align=4
    local.get 0
    local.get 6
    v128.load offset=80
    v128.store offset=48 align=4
    local.get 6
    v128.load offset=64
    v128.store align=4
    local.get 6
    i32.const 128
    i32.add
    global.set 0)
  ;; Function 9462
  ;; Public source: (anonymous namespace)::ThreeBoxApproxPass::startBlur() | src/core/SkBlurEngine.cpp | match: exact
  ;; Initial table slot: 3201
  (func $fn_9462 (type 0) (param i32)
    (local i64 i32 i32)
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=32 align=4
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=48 align=4
    local.get 0
    local.get 0
    i64.load32_u offset=28
    local.tee 1
    i64.const 32
    i64.shl
    local.get 1
    i64.or
    local.tee 1
    i64.store offset=72 align=4
    local.get 0
    local.get 1
    i64.store offset=64 align=4
    local.get 0
    local.get 0
    i32.load offset=20
    local.tee 2
    local.get 0
    i32.load offset=8
    local.tee 3
    i32.ne
    if (result i32)  ;; label = @1
      local.get 2
      local.get 3
      i32.sub
      local.tee 2
      if  ;; label = @2
        local.get 3
        i32.const 0
        local.get 2
        memory.fill
      end
      local.get 0
      i32.load offset=8
    else
      local.get 3
    end
    i32.store offset=80
    local.get 0
    local.get 0
    i64.load offset=12 align=4
    i64.store offset=84 align=4)
  ;; Function 9463
  ;; Public source: (anonymous namespace)::ThreeBoxApproxPass::MakeMaker(float, SkArenaAlloc*)::Maker::bufferSizeBytes() const | src/core/SkBlurEngine.cpp | match: exact
  ;; Initial table slot: 3199
  (func $fn_9463 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=4
    local.tee 0
    i32.const 3
    i32.mul
    local.get 0
    i32.const 1
    i32.and
    i32.sub
    i32.const 4
    i32.shl
    i32.const 32
    i32.sub)
  ;; Function 9464
  ;; Initial table slot: 3168
  (func $fn_9464 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 97
    i32.sub)
  ;; Function 9465
  ;; Initial table slot: 3198
  (func $fn_9465 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    i32.load offset=4
    local.set 3
    local.get 2
    i32.const 97
    i32.const 4
    call $fn_261
    local.set 0
    local.get 2
    i32.load offset=4
    local.set 4
    local.get 2
    local.get 0
    i32.const 92
    i32.add
    i32.store offset=4
    local.get 2
    i32.const 3168
    local.get 0
    local.get 4
    i32.sub
    call $fn_262
    local.get 0
    local.get 1
    local.get 3
    i32.const 1
    i32.sub
    local.tee 2
    i32.const 4
    i32.shl
    local.tee 4
    i32.add
    local.tee 5
    local.get 4
    i32.add
    local.tee 4
    i32.store offset=16
    local.get 0
    local.get 5
    i32.store offset=12
    local.get 0
    local.get 1
    i32.store offset=8
    local.get 0
    i32.const 939532
    i32.store
    local.get 0
    local.get 2
    local.get 2
    local.get 3
    local.get 3
    i32.const 1
    i32.and
    local.tee 1
    select
    local.tee 2
    i32.const 1
    i32.shr_s
    i32.add
    i32.store offset=4
    local.get 0
    i32.const 0
    local.get 3
    local.get 3
    i32.mul
    local.tee 5
    local.get 1
    select
    local.get 3
    local.get 5
    i32.mul
    i32.add
    local.tee 1
    i32.const 1
    i32.add
    i32.const 1
    i32.shr_u
    i32.store offset=28
    local.get 0
    local.get 4
    local.get 2
    i32.const 4
    i32.shl
    i32.add
    i32.store offset=20
    local.get 0
    f64.const 0x1p+0 (;=1;)
    local.get 1
    f64.convert_i32_u
    f64.div
    f64.const 0x1p+32 (;=4.29497e+09;)
    f64.mul
    call $fn_429
    i32.trunc_sat_f64_u
    i32.store offset=24
    local.get 0)
  ;; Function 9466
  ;; Public source: (anonymous namespace)::GaussianPass<unsigned int>::blurSegment(int, void const*, int, void*, int) | src/core/SkBlurEngine.cpp | match: exact
  ;; Initial table slot: 3196
  (func $fn_9466 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local f32 f32 f32 f32 v128 i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=20
    local.set 11
    local.get 1
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 3
      i32.const 2
      i32.shl
      local.set 12
      local.get 5
      i32.const 2
      i32.shl
      local.set 13
      loop  ;; label = @2
        f32.const 0x0p+0 (;=0;)
        local.set 6
        f32.const 0x0p+0 (;=0;)
        local.set 7
        f32.const 0x0p+0 (;=0;)
        local.set 8
        f32.const 0x0p+0 (;=0;)
        local.set 9
        local.get 2
        if  ;; label = @3
          local.get 2
          i32.load align=1
          local.tee 3
          i32.const 24
          i32.shr_u
          f32.convert_i32_u
          f32.const 0x1.010102p-8 (;=0.00392157;)
          f32.mul
          local.set 9
          local.get 3
          i32.const 16
          i32.shr_u
          i32.const 255
          i32.and
          f32.convert_i32_u
          f32.const 0x1.010102p-8 (;=0.00392157;)
          f32.mul
          local.set 8
          local.get 3
          i32.const 8
          i32.shr_u
          i32.const 255
          i32.and
          f32.convert_i32_u
          f32.const 0x1.010102p-8 (;=0.00392157;)
          f32.mul
          local.set 7
          local.get 3
          i32.const 255
          i32.and
          f32.convert_i32_u
          f32.const 0x1.010102p-8 (;=0.00392157;)
          f32.mul
          local.set 6
        end
        local.get 0
        i32.load offset=16
        local.tee 14
        local.get 11
        local.get 0
        i32.load offset=8
        local.tee 3
        i32.add
        i32.const 1
        i32.sub
        local.get 3
        i32.rem_s
        i32.const 4
        i32.shl
        i32.add
        local.tee 5
        local.get 9
        f32.store offset=12
        local.get 5
        local.get 8
        f32.store offset=8
        local.get 5
        local.get 7
        f32.store offset=4
        local.get 5
        local.get 6
        f32.store
        local.get 4
        if (result i32)  ;; label = @3
          local.get 4
          f32.const 0x1.fep+7 (;=255;)
          local.get 3
          i32.const 0
          i32.le_s
          if (result v128)  ;; label = @4
            v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
          else
            local.get 0
            i32.load offset=12
            local.set 15
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.set 10
            i32.const 0
            local.set 5
            loop  ;; label = @5
              local.get 10
              local.get 15
              local.get 5
              i32.const 2
              i32.shl
              i32.add
              v128.load32_splat
              local.get 14
              local.get 5
              local.get 11
              i32.add
              local.get 3
              i32.rem_s
              i32.const 4
              i32.shl
              i32.add
              v128.load align=4
              f32x4.mul
              f32x4.add
              local.set 10
              local.get 5
              i32.const 1
              i32.add
              local.tee 5
              local.get 3
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 10
            v128.const i32x4 0x437f0000 0x437f0000 0x437f0000 0x437f0000
            f32x4.mul
            v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
            f32x4.add
          end
          local.tee 10
          f32x4.extract_lane 3
          local.tee 6
          local.get 6
          f32.const 0x1.fep+7 (;=255;)
          f32.gt
          select
          local.tee 6
          f32.const 0x0p+0 (;=0;)
          local.get 6
          f32.const 0x0p+0 (;=0;)
          f32.gt
          select
          i32.trunc_sat_f32_u
          i32.const 24
          i32.shl
          f32.const 0x1.fep+7 (;=255;)
          local.get 10
          f32x4.extract_lane 2
          local.tee 6
          local.get 6
          f32.const 0x1.fep+7 (;=255;)
          f32.gt
          select
          local.tee 6
          f32.const 0x0p+0 (;=0;)
          local.get 6
          f32.const 0x0p+0 (;=0;)
          f32.gt
          select
          i32.trunc_sat_f32_u
          i32.const 16
          i32.shl
          i32.or
          f32.const 0x1.fep+7 (;=255;)
          local.get 10
          f32x4.extract_lane 0
          local.tee 6
          local.get 6
          f32.const 0x1.fep+7 (;=255;)
          f32.gt
          select
          local.tee 6
          f32.const 0x0p+0 (;=0;)
          local.get 6
          f32.const 0x0p+0 (;=0;)
          f32.gt
          select
          i32.trunc_sat_f32_u
          f32.const 0x1.fep+7 (;=255;)
          local.get 10
          f32x4.extract_lane 1
          local.tee 6
          local.get 6
          f32.const 0x1.fep+7 (;=255;)
          f32.gt
          select
          local.tee 6
          f32.const 0x0p+0 (;=0;)
          local.get 6
          f32.const 0x0p+0 (;=0;)
          f32.gt
          select
          i32.trunc_sat_f32_u
          i32.const 8
          i32.shl
          i32.or
          i32.or
          i32.store align=1
          local.get 0
          i32.load offset=8
          local.set 3
          local.get 4
          local.get 13
          i32.add
        else
          i32.const 0
        end
        local.set 4
        local.get 2
        local.get 12
        i32.add
        i32.const 0
        local.get 2
        select
        local.set 2
        local.get 11
        i32.const 1
        i32.add
        local.get 3
        i32.rem_s
        local.set 11
        local.get 1
        i32.const 1
        i32.gt_u
        local.get 1
        i32.const 1
        i32.sub
        local.set 1
        br_if 0 (;@2;)
      end
    end
    local.get 0
    local.get 11
    i32.store offset=20)
  ;; Function 9467
  ;; Public source: (anonymous namespace)::GaussianPass<unsigned int>::startBlur() | src/core/SkBlurEngine.cpp | match: exact
  ;; Initial table slot: 3195
  (func $fn_9467 (type 0) (param i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=8
      i32.const 4
      i32.shl
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=16
      i32.const 0
      local.get 1
      memory.fill
    end
    local.get 0
    i32.const 0
    i32.store offset=20)
  ;; Function 9468
  ;; Initial table slot: 3192
  (func $fn_9468 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=4
    i32.const 20
    i32.mul)
  ;; Function 9469
  ;; Initial table slot: 3191
  (func $fn_9469 (type 5) (param i32 i32 i32) (result i32)
    (local f32 f32 f32 i32 i32 i32 i32 i32 i32 i32 v128)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              f32.load offset=8
              local.tee 3
              f32.const 0x1.eb851ep-6 (;=0.03;)
              f32.le
              if  ;; label = @6
                local.get 1
                i32.const 16
                i32.add
                local.set 8
                f32.const 0x1p+0 (;=1;)
                local.set 4
                i32.const 1
                local.set 12
                br 1 (;@5;)
              end
              local.get 1
              local.get 3
              f32.const 0x1.8p+1 (;=3;)
              f32.mul
              f32.ceil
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
              local.tee 9
              i32.const 1
              i32.shl
              local.tee 6
              i32.const 1
              i32.or
              local.tee 12
              i32.const 4
              i32.shl
              i32.add
              local.set 8
              local.get 9
              i32.const 0
              i32.gt_s
              if  ;; label = @6
                f32.const 0x1p+0 (;=1;)
                local.get 3
                local.get 3
                local.get 3
                f32.add
                f32.mul
                f32.div
                local.set 4
                br 2 (;@4;)
              end
              f32.const 0x1p+0 (;=1;)
              local.set 4
              local.get 9
              i32.const 0
              i32.lt_s
              br_if 2 (;@3;)
            end
            i32.const 0
            local.set 9
          end
          i32.const 0
          local.set 0
          local.get 6
          i32.const 0
          local.get 6
          i32.const 0
          i32.gt_s
          select
          local.set 7
          local.get 6
          i32.const 1
          i32.or
          local.set 10
          f32.const 0x0p+0 (;=0;)
          local.set 3
          loop  ;; label = @4
            local.get 0
            local.get 10
            i32.eq
            br_if 3 (;@1;)
            local.get 8
            local.get 0
            i32.const 2
            i32.shl
            i32.add
            local.get 4
            local.get 0
            local.get 9
            i32.sub
            f32.convert_i32_s
            local.tee 5
            local.get 5
            f32.mul
            f32.mul
            f32.const 0x0p+0 (;=0;)
            f32.add
            f32.neg
            call $via_image_encode_to_bytes_404
            local.tee 5
            f32.store
            local.get 3
            local.get 5
            f32.add
            local.set 3
            local.get 0
            local.get 7
            i32.eq
            local.get 0
            i32.const 1
            i32.add
            local.set 0
            i32.eqz
            br_if 0 (;@4;)
          end
          br 1 (;@2;)
        end
        f32.const 0x0p+0 (;=0;)
        local.set 3
      end
      f32.const 0x1p+0 (;=1;)
      local.get 3
      f32.div
      local.set 3
      i32.const 0
      local.set 0
      block  ;; label = @2
        local.get 6
        i32.const 3
        i32.ge_u
        if  ;; label = @3
          local.get 6
          i32.const 1
          i32.add
          local.tee 10
          i32.const -4
          i32.and
          local.set 0
          local.get 3
          f32x4.splat
          local.set 13
          i32.const 0
          local.set 7
          loop  ;; label = @4
            local.get 8
            local.get 7
            i32.const 2
            i32.shl
            i32.add
            local.tee 11
            local.get 13
            local.get 11
            v128.load align=4
            f32x4.mul
            v128.store align=4
            local.get 7
            i32.const 4
            i32.add
            local.tee 7
            local.get 0
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 0
          local.get 10
          i32.eq
          br_if 1 (;@2;)
        end
        loop  ;; label = @3
          local.get 8
          local.get 0
          i32.const 2
          i32.shl
          i32.add
          local.tee 7
          local.get 3
          local.get 7
          f32.load
          f32.mul
          f32.store
          local.get 0
          local.get 6
          i32.ne
          local.get 0
          i32.const 1
          i32.add
          local.set 0
          br_if 0 (;@3;)
        end
      end
      local.get 2
      i32.const 29
      i32.const 4
      call $fn_261
      local.set 0
      local.get 2
      i32.load offset=4
      local.set 6
      local.get 2
      local.get 0
      i32.const 24
      i32.add
      i32.store offset=4
      local.get 2
      i32.const 3167
      local.get 0
      local.get 6
      i32.sub
      call $fn_262
      local.get 0
      i32.const 0
      i32.store offset=20
      local.get 0
      local.get 1
      i32.store offset=16
      local.get 0
      local.get 8
      i32.store offset=12
      local.get 0
      local.get 12
      i32.store offset=8
      local.get 0
      i32.const 939484
      i32.store
      local.get 0
      local.get 9
      i32.store offset=4
      local.get 0
      return
    end
    unreachable)
  ;; Function 9470
  ;; Initial table slot: 3188
  (func $fn_9470 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 i64 i64 v128 v128 v128)
    global.get 0
    i32.const 1216
    i32.sub
    local.tee 7
    global.set 0
    local.get 7
    i32.const 1080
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
    local.set 21
    block  ;; label = @1
      block  ;; label = @2
        local.get 3
        i32.load
        local.get 1
        call $fn_2038
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.const 0
          i32.store
          br 1 (;@2;)
        end
        local.get 7
        i32.const 1064
        i32.add
        local.get 7
        i32.const 40
        i32.add
        i32.const 1024
        i32.const 1024
        call $fn_375
        local.set 11
        block  ;; label = @3
          local.get 2
          f32.load
          local.tee 22
          f32.const 0x1p+1 (;=2;)
          f32.ge
          i32.eqz
          if  ;; label = @4
            local.get 11
            i32.const 17
            i32.const 4
            call $fn_261
            local.set 8
            local.get 7
            i32.load offset=1068
            local.set 1
            local.get 7
            local.get 8
            i32.const 12
            i32.add
            i32.store offset=1068
            local.get 11
            i32.const 3165
            local.get 8
            local.get 1
            i32.sub
            call $fn_262
            local.get 8
            local.get 22
            f32.store offset=8
            local.get 8
            local.get 22
            f32.const 0x1.eb851ep-6 (;=0.03;)
            f32.le
            if (result i32)  ;; label = @5
              i32.const 1
            else
              local.get 22
              f32.const 0x1.8p+1 (;=3;)
              f32.mul
              f32.ceil
              local.tee 22
              f32.const 0x1.fffffep+30 (;=2.14748e+09;)
              local.get 22
              f32.const 0x1.fffffep+30 (;=2.14748e+09;)
              f32.lt
              select
              local.tee 22
              f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
              local.get 22
              f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
              f32.gt
              select
              i32.trunc_sat_f32_s
              i32.const 1
              i32.shl
              i32.const 1
              i32.or
            end
            i32.store offset=4
            local.get 8
            i32.const 939604
            i32.store
            br 1 (;@3;)
          end
          local.get 11
          i32.const 17
          i32.const 4
          call $fn_261
          local.set 8
          local.get 7
          i32.load offset=1068
          local.set 1
          local.get 7
          local.get 8
          i32.const 12
          i32.add
          i32.store offset=1068
          local.get 11
          i32.const 3166
          local.get 8
          local.get 1
          i32.sub
          call $fn_262
          local.get 8
          local.get 22
          f32.store offset=8
          local.get 8
          i32.const 939652
          i32.store
          local.get 8
          i32.const 1
          local.get 22
          f32.const 0x1.8p+1 (;=3;)
          f32.mul
          f64.promote_f32
          f64.const 0x1.40d931ff62705p+1 (;=2.50663;)
          f64.mul
          f64.const 0x1p-2 (;=0.25;)
          f64.mul
          f64.const 0x1p-1 (;=0.5;)
          f64.add
          f64.floor
          i32.trunc_sat_f64_s
          local.tee 1
          local.get 1
          i32.const 1
          i32.le_s
          select
          i32.store offset=4
        end
        block  ;; label = @3
          local.get 2
          f32.load offset=4
          local.tee 22
          f32.const 0x1p+1 (;=2;)
          f32.ge
          i32.eqz
          if  ;; label = @4
            local.get 11
            i32.const 17
            i32.const 4
            call $fn_261
            local.set 10
            local.get 7
            i32.load offset=1068
            local.set 1
            local.get 7
            local.get 10
            i32.const 12
            i32.add
            i32.store offset=1068
            local.get 11
            i32.const 3165
            local.get 10
            local.get 1
            i32.sub
            call $fn_262
            local.get 10
            local.get 22
            f32.store offset=8
            local.get 10
            local.get 22
            f32.const 0x1.eb851ep-6 (;=0.03;)
            f32.le
            if (result i32)  ;; label = @5
              i32.const 1
            else
              local.get 22
              f32.const 0x1.8p+1 (;=3;)
              f32.mul
              f32.ceil
              local.tee 22
              f32.const 0x1.fffffep+30 (;=2.14748e+09;)
              local.get 22
              f32.const 0x1.fffffep+30 (;=2.14748e+09;)
              f32.lt
              select
              local.tee 22
              f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
              local.get 22
              f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
              f32.gt
              select
              i32.trunc_sat_f32_s
              i32.const 1
              i32.shl
              i32.const 1
              i32.or
            end
            i32.store offset=4
            local.get 10
            i32.const 939604
            i32.store
            br 1 (;@3;)
          end
          local.get 11
          i32.const 17
          i32.const 4
          call $fn_261
          local.set 10
          local.get 7
          i32.load offset=1068
          local.set 1
          local.get 7
          local.get 10
          i32.const 12
          i32.add
          i32.store offset=1068
          local.get 11
          i32.const 3166
          local.get 10
          local.get 1
          i32.sub
          call $fn_262
          local.get 10
          local.get 22
          f32.store offset=8
          local.get 10
          i32.const 939652
          i32.store
          local.get 10
          i32.const 1
          local.get 22
          f32.const 0x1.8p+1 (;=3;)
          f32.mul
          f64.promote_f32
          f64.const 0x1.40d931ff62705p+1 (;=2.50663;)
          f64.mul
          f64.const 0x1p-2 (;=0.25;)
          f64.mul
          f64.const 0x1p-1 (;=0.5;)
          f64.add
          f64.floor
          i32.trunc_sat_f64_s
          local.tee 1
          local.get 1
          i32.const 1
          i32.le_s
          select
          i32.store offset=4
        end
        local.get 7
        i32.const 8
        i32.add
        local.get 21
        call $fn_320
        local.set 13
        local.get 4
        i32.load offset=12
        local.set 17
        local.get 4
        i32.load offset=8
        local.set 20
        local.get 4
        i32.load offset=4
        local.set 3
        local.get 4
        i32.load
        local.set 16
        local.get 7
        local.get 6
        v128.load align=4
        v128.store offset=1184
        block (result v128)  ;; label = @3
          local.get 8
          i32.load offset=4
          i32.const 1
          i32.le_s
          if  ;; label = @4
            local.get 7
            i32.load offset=1196
            local.set 2
            local.get 7
            i32.load offset=1192
            local.set 18
            local.get 7
            v128.load offset=1184
            br 1 (;@3;)
          end
          i32.const 0
          local.set 4
          local.get 10
          f32.load offset=8
          local.tee 22
          f32.const 0x1.eb851ep-6 (;=0.03;)
          f32.le
          i32.eqz
          if  ;; label = @4
            local.get 22
            f32.const 0x1.8p+1 (;=3;)
            f32.mul
            f32.ceil
            local.tee 22
            f32.const 0x1.fffffep+30 (;=2.14748e+09;)
            local.get 22
            f32.const 0x1.fffffep+30 (;=2.14748e+09;)
            f32.lt
            select
            local.tee 22
            f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
            local.get 22
            f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
            f32.gt
            select
            i32.trunc_sat_f32_s
            local.set 4
          end
          local.get 7
          i32.const -2147483647
          local.get 7
          i32.load offset=1192
          local.tee 1
          local.get 1
          i32.const -2147483647
          i32.le_s
          select
          local.tee 18
          i32.store offset=1192
          local.get 7
          i64.const -2147483647
          i64.const 2147483647
          local.get 7
          i64.load32_s offset=1196
          i32.const 0
          local.get 4
          i32.sub
          i64.extend_i32_s
          local.tee 23
          i64.sub
          local.tee 24
          local.get 24
          i64.const 2147483647
          i64.ge_s
          select
          local.tee 24
          local.get 24
          i64.const -2147483647
          i64.le_s
          select
          i32.wrap_i64
          local.tee 2
          i32.store offset=1196
          local.get 7
          i64.const -2147483647
          i64.const 2147483647
          local.get 7
          i64.load32_s offset=1188
          local.get 23
          i64.add
          local.tee 23
          local.get 23
          i64.const 2147483647
          i64.ge_s
          select
          local.tee 23
          local.get 23
          i64.const -2147483647
          i64.le_s
          select
          i32.wrap_i64
          local.tee 1
          i32.store offset=1188
          local.get 7
          i32.const -2147483647
          local.get 7
          i32.load offset=1184
          local.tee 4
          local.get 4
          i32.const -2147483647
          i32.le_s
          select
          local.tee 4
          i32.store offset=1184
          local.get 4
          i32x4.splat
          local.get 1
          i32x4.replace_lane 1
        end
        local.set 25
        local.get 7
        i32.const 1152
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
        local.set 12
        local.get 13
        i32.load offset=12
        local.tee 1
        if  ;; label = @3
          local.get 1
          i32.const 1
          i32.atomic.rmw.add
          drop
        end
        local.get 7
        i32.const 1132
        i32.add
        local.tee 14
        local.get 1
        i32.store
        local.get 14
        local.get 13
        i64.load offset=16 align=4
        i64.store offset=4 align=4
        local.get 14
        local.get 18
        local.get 25
        i32x4.extract_lane 0
        local.tee 1
        i32.sub
        local.tee 4
        i64.extend_i32_u
        local.get 2
        local.get 25
        i32x4.extract_lane 1
        local.tee 5
        i32.sub
        i64.extend_i32_u
        i64.const 32
        i64.shl
        i64.or
        local.tee 23
        i64.store offset=12 align=4
        local.get 14
        i32.load offset=8
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 7
          i32.const 1204
          i32.add
          local.tee 9
          local.get 14
          i32.const 2
          call $fn_858
          local.get 9
          i32.load
          local.set 15
          local.get 9
          i32.const 0
          i32.store
          local.get 7
          i32.const 1112
          i32.add
          local.tee 4
          local.get 15
          i32.store
          local.get 4
          local.get 9
          i64.load offset=4 align=4
          i64.store offset=4 align=4
          local.get 4
          local.get 23
          i64.store offset=12 align=4
          local.get 9
          call $fn_211
          drop
          local.get 14
          local.get 4
          call $fn_390
          local.get 14
          local.get 4
          i64.load offset=12 align=4
          i64.store offset=12 align=4
          local.get 4
          call $fn_211
          drop
          local.get 14
          i32.load offset=12
          local.set 4
        end
        local.get 14
        i32.load offset=4
        local.tee 9
        i32.const 30
        i32.ge_u
        if  ;; label = @3
          unreachable
        end
        block  ;; label = @3
          local.get 12
          local.get 14
          local.get 9
          i32.const 2
          i32.shl
          i32.const 129996
          i32.add
          i64.load32_s
          local.get 4
          i64.extend_i32_s
          i64.mul
          local.tee 23
          i32.wrap_i64
          i32.const 0
          local.get 23
          i64.const 2147483648
          i64.lt_u
          select
          call $via_image_encode_to_bytes_623
          i32.eqz
          if  ;; label = @4
            local.get 0
            i32.const 0
            i32.store
            br 1 (;@3;)
          end
          local.get 12
          i32.const 0
          call $fn_2467
          local.get 8
          local.get 8
          i32.load
          i32.load offset=12
          call_indirect (type 1)
          local.set 4
          local.get 10
          local.get 10
          i32.load
          i32.load offset=12
          call_indirect (type 1)
          local.set 15
          i32.const 0
          local.get 7
          i32.load offset=1068
          local.tee 9
          i32.sub
          i32.const 3
          i32.and
          local.tee 19
          local.get 4
          local.get 15
          local.get 4
          local.get 15
          i32.gt_u
          select
          local.tee 4
          i32.add
          local.tee 15
          local.get 19
          i32.lt_u
          br_if 2 (;@1;)
          local.get 7
          local.get 4
          local.get 7
          i32.load offset=1072
          local.get 9
          i32.sub
          local.get 15
          i32.lt_u
          if (result i32)  ;; label = @4
            local.get 11
            local.get 4
            i32.const 4
            call $fn_232
            i32.const 0
            local.get 7
            i32.load offset=1068
            local.tee 9
            i32.sub
            i32.const 3
            i32.and
          else
            local.get 19
          end
          local.get 9
          i32.add
          local.tee 15
          i32.add
          i32.store offset=1068
          block (result i32)  ;; label = @4
            local.get 8
            i32.load offset=4
            i32.const 2
            i32.lt_s
            if  ;; label = @5
              local.get 18
              local.get 20
              local.get 18
              local.get 20
              i32.lt_s
              select
              local.set 9
              local.get 16
              local.get 1
              local.get 1
              local.get 16
              i32.lt_s
              select
              local.set 8
              local.get 16
              local.set 1
              local.get 3
              local.set 5
              local.get 17
              local.set 2
              i32.const 0
              br 1 (;@4;)
            end
            local.get 3
            local.get 5
            local.get 3
            local.get 5
            i32.gt_s
            select
            local.tee 9
            local.get 2
            local.get 17
            local.get 2
            local.get 17
            i32.lt_s
            select
            local.tee 17
            i32.lt_s
            if  ;; label = @5
              local.get 13
              i32.const 0
              local.get 9
              local.get 3
              i32.sub
              call $fn_1110
              local.set 4
              local.get 12
              i32.const 0
              local.get 9
              local.get 5
              i32.sub
              call $fn_1110
              local.set 3
              local.get 8
              local.get 15
              local.get 11
              local.get 8
              i32.load
              i32.load offset=8
              call_indirect (type 5)
              local.set 8
              local.get 18
              local.get 7
              i32.load offset=1184
              local.tee 1
              i32.sub
              local.set 18
              local.get 20
              local.get 1
              i32.sub
              local.set 20
              local.get 16
              local.get 1
              i32.sub
              local.set 16
              loop  ;; label = @6
                local.get 8
                local.get 16
                local.get 20
                local.get 18
                local.get 4
                i32.const 1
                local.get 3
                i32.const 1
                call $fn_5200
                local.get 13
                i32.load offset=16
                local.tee 19
                i32.const 30
                i32.ge_u
                if  ;; label = @7
                  unreachable
                end
                local.get 4
                local.get 13
                i32.load offset=8
                local.get 19
                i32.const 2
                i32.shl
                i32.const 129760
                i32.add
                i32.load
                i32.shr_u
                i32.add
                local.set 4
                local.get 12
                i32.load offset=16
                local.tee 19
                i32.const 30
                i32.ge_u
                if  ;; label = @7
                  unreachable
                end
                local.get 3
                local.get 12
                i32.load offset=8
                local.get 19
                i32.const 2
                i32.shl
                i32.const 129760
                i32.add
                i32.load
                i32.shr_u
                i32.add
                local.set 3
                local.get 9
                i32.const 1
                i32.add
                local.tee 9
                local.get 17
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 13
            local.get 12
            call $fn_2016
            local.get 6
            i32.load offset=8
            local.set 9
            local.get 6
            i32.load
            local.set 8
            local.get 6
            i32.load offset=4
            local.get 7
            local.get 6
            v128.load align=4
            v128.store offset=1184
            local.get 5
            i32.sub
          end
          local.set 3
          block  ;; label = @4
            local.get 10
            i32.load offset=4
            i32.const 2
            i32.lt_s
            br_if 0 (;@4;)
            local.get 8
            local.get 9
            i32.ge_s
            br_if 0 (;@4;)
            local.get 13
            local.get 8
            local.get 1
            i32.sub
            i32.const 0
            call $fn_1110
            local.set 4
            local.get 12
            local.get 8
            local.get 7
            i32.load offset=1184
            i32.sub
            local.get 3
            call $fn_1110
            local.set 3
            local.get 10
            local.get 15
            local.get 11
            local.get 10
            i32.load
            i32.load offset=8
            call_indirect (type 5)
            local.set 16
            local.get 7
            i32.load offset=1196
            local.get 7
            i32.load offset=1188
            local.tee 1
            i32.sub
            local.set 17
            local.get 2
            local.get 1
            i32.sub
            local.set 2
            local.get 5
            local.get 1
            i32.sub
            local.set 1
            loop  ;; label = @5
              local.get 13
              i32.load offset=16
              local.tee 5
              i32.const 30
              i32.ge_u
              if  ;; label = @6
                unreachable
              end
              local.get 16
              local.get 1
              local.get 2
              local.get 17
              local.get 4
              local.get 13
              i32.load offset=8
              local.get 5
              i32.const 2
              i32.shl
              i32.const 129760
              i32.add
              i32.load
              i32.shr_u
              local.get 3
              local.get 12
              i32.load offset=16
              local.tee 5
              i32.const 30
              i32.ge_u
              if  ;; label = @6
                unreachable
              end
              local.get 12
              i32.load offset=8
              local.get 5
              i32.const 2
              i32.shl
              i32.const 129760
              i32.add
              i32.load
              i32.shr_u
              call $fn_5200
              local.get 3
              i32.const 1
              i32.add
              local.set 3
              local.get 4
              i32.const 1
              i32.add
              local.set 4
              local.get 8
              i32.const 1
              i32.add
              local.tee 8
              local.get 9
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 12
          i32.load
          local.tee 1
          if  ;; label = @4
            local.get 1
            i32.const 2
            i32.store8 offset=85
          end
          local.get 7
          local.get 25
          i32x4.neg
          i64x2.extend_low_i32x4_s
          local.tee 25
          local.get 6
          v128.load align=4
          local.tee 27
          i64x2.extend_low_i32x4_s
          i64x2.add
          local.tee 26
          v128.const i32x4 0x7fffffff 0x00000000 0x7fffffff 0x00000000
          local.get 26
          v128.const i32x4 0x7fffffff 0x00000000 0x7fffffff 0x00000000
          i64x2.lt_s
          v128.bitselect
          local.tee 26
          v128.const i32x4 0x80000001 0xffffffff 0x80000001 0xffffffff
          local.get 26
          v128.const i32x4 0x80000001 0xffffffff 0x80000001 0xffffffff
          i64x2.gt_s
          v128.bitselect
          local.get 25
          local.get 27
          i64x2.extend_high_i32x4_s
          i64x2.add
          local.tee 25
          v128.const i32x4 0x7fffffff 0x00000000 0x7fffffff 0x00000000
          local.get 25
          v128.const i32x4 0x7fffffff 0x00000000 0x7fffffff 0x00000000
          i64x2.lt_s
          v128.bitselect
          local.tee 25
          v128.const i32x4 0x80000001 0xffffffff 0x80000001 0xffffffff
          local.get 25
          v128.const i32x4 0x80000001 0xffffffff 0x80000001 0xffffffff
          i64x2.gt_s
          v128.bitselect
          i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
          v128.store offset=1184
          local.get 0
          local.get 7
          i32.const 1184
          i32.add
          local.get 12
          local.get 7
          i32.const 1112
          i32.add
          local.tee 0
          i64.const 1056964608
          i64.store offset=8 align=4
          local.get 0
          i64.const 0
          i64.store align=4
          local.get 0
          call $fn_3335
        end
        local.get 14
        call $fn_211
        drop
        local.get 12
        call $fn_246
        local.get 13
        call $fn_246
        local.get 11
        call $fn_280
        drop
      end
      local.get 21
      call $fn_246
      local.get 7
      i32.const 1216
      i32.add
      global.set 0
      return
    end
    call $fn_225
    unreachable)
  ;; Function 9471
  ;; Initial table slot: 3184
  (func $fn_9471 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 v128 v128 v128 f32)
    global.get 0
    i32.const 1216
    i32.sub
    local.tee 7
    global.set 0
    local.get 7
    i32.const 1080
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
    local.set 21
    block  ;; label = @1
      block  ;; label = @2
        local.get 3
        i32.load
        local.get 1
        call $fn_2038
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.const 0
          i32.store
          br 1 (;@2;)
        end
        local.get 7
        i32.const 1064
        i32.add
        local.get 7
        i32.const 40
        i32.add
        local.tee 1
        i32.const 1024
        i32.const 1024
        call $fn_375
        local.set 20
        local.get 1
        local.get 2
        f32.load
        call $fn_5202
        local.set 9
        local.get 1
        local.get 2
        f32.load offset=4
        call $fn_5202
        local.set 17
        local.get 7
        i32.const 8
        i32.add
        local.get 21
        call $fn_320
        local.set 11
        local.get 4
        i32.load offset=12
        local.set 15
        local.get 4
        i32.load offset=8
        local.set 19
        local.get 4
        i32.load offset=4
        local.set 3
        local.get 4
        i32.load
        local.set 14
        local.get 7
        local.get 6
        v128.load align=4
        v128.store offset=1184
        block (result v128)  ;; label = @3
          local.get 9
          i32.load offset=4
          i32.const 1
          i32.le_s
          if  ;; label = @4
            local.get 7
            i32.load offset=1196
            local.set 2
            local.get 7
            i32.load offset=1192
            local.set 16
            local.get 7
            v128.load offset=1184
            br 1 (;@3;)
          end
          i32.const 0
          local.set 4
          local.get 17
          f32.load offset=8
          local.tee 27
          f32.const 0x1.eb851ep-6 (;=0.03;)
          f32.le
          i32.eqz
          if  ;; label = @4
            local.get 27
            f32.const 0x1.8p+1 (;=3;)
            f32.mul
            f32.ceil
            local.tee 27
            f32.const 0x1.fffffep+30 (;=2.14748e+09;)
            local.get 27
            f32.const 0x1.fffffep+30 (;=2.14748e+09;)
            f32.lt
            select
            local.tee 27
            f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
            local.get 27
            f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
            f32.gt
            select
            i32.trunc_sat_f32_s
            local.set 4
          end
          local.get 7
          i32.const -2147483647
          local.get 7
          i32.load offset=1192
          local.tee 1
          local.get 1
          i32.const -2147483647
          i32.le_s
          select
          local.tee 16
          i32.store offset=1192
          local.get 7
          i64.const -2147483647
          i64.const 2147483647
          local.get 7
          i64.load32_s offset=1196
          i32.const 0
          local.get 4
          i32.sub
          i64.extend_i32_s
          local.tee 22
          i64.sub
          local.tee 23
          local.get 23
          i64.const 2147483647
          i64.ge_s
          select
          local.tee 23
          local.get 23
          i64.const -2147483647
          i64.le_s
          select
          i32.wrap_i64
          local.tee 2
          i32.store offset=1196
          local.get 7
          i64.const -2147483647
          i64.const 2147483647
          local.get 7
          i64.load32_s offset=1188
          local.get 22
          i64.add
          local.tee 22
          local.get 22
          i64.const 2147483647
          i64.ge_s
          select
          local.tee 22
          local.get 22
          i64.const -2147483647
          i64.le_s
          select
          i32.wrap_i64
          local.tee 1
          i32.store offset=1188
          local.get 7
          i32.const -2147483647
          local.get 7
          i32.load offset=1184
          local.tee 4
          local.get 4
          i32.const -2147483647
          i32.le_s
          select
          local.tee 4
          i32.store offset=1184
          local.get 4
          i32x4.splat
          local.get 1
          i32x4.replace_lane 1
        end
        local.set 24
        local.get 7
        i32.const 1152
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
        local.set 10
        local.get 11
        i32.load offset=12
        local.tee 1
        if  ;; label = @3
          local.get 1
          i32.const 1
          i32.atomic.rmw.add
          drop
        end
        local.get 7
        i32.const 1132
        i32.add
        local.tee 12
        local.get 1
        i32.store
        local.get 12
        local.get 11
        i64.load offset=16 align=4
        i64.store offset=4 align=4
        local.get 12
        local.get 16
        local.get 24
        i32x4.extract_lane 0
        local.tee 1
        i32.sub
        local.tee 4
        i64.extend_i32_u
        local.get 2
        local.get 24
        i32x4.extract_lane 1
        local.tee 5
        i32.sub
        i64.extend_i32_u
        i64.const 32
        i64.shl
        i64.or
        local.tee 22
        i64.store offset=12 align=4
        local.get 12
        i32.load offset=8
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 7
          i32.const 1204
          i32.add
          local.tee 8
          local.get 12
          i32.const 2
          call $fn_858
          local.get 8
          i32.load
          local.set 13
          local.get 8
          i32.const 0
          i32.store
          local.get 7
          i32.const 1112
          i32.add
          local.tee 4
          local.get 13
          i32.store
          local.get 4
          local.get 8
          i64.load offset=4 align=4
          i64.store offset=4 align=4
          local.get 4
          local.get 22
          i64.store offset=12 align=4
          local.get 8
          call $fn_211
          drop
          local.get 12
          local.get 4
          call $fn_390
          local.get 12
          local.get 4
          i64.load offset=12 align=4
          i64.store offset=12 align=4
          local.get 4
          call $fn_211
          drop
          local.get 12
          i32.load offset=12
          local.set 4
        end
        local.get 12
        i32.load offset=4
        local.tee 8
        i32.const 30
        i32.ge_u
        if  ;; label = @3
          unreachable
        end
        block  ;; label = @3
          local.get 10
          local.get 12
          local.get 8
          i32.const 2
          i32.shl
          i32.const 129996
          i32.add
          i64.load32_s
          local.get 4
          i64.extend_i32_s
          i64.mul
          local.tee 22
          i32.wrap_i64
          i32.const 0
          local.get 22
          i64.const 2147483648
          i64.lt_u
          select
          call $via_image_encode_to_bytes_623
          i32.eqz
          if  ;; label = @4
            local.get 0
            i32.const 0
            i32.store
            br 1 (;@3;)
          end
          local.get 10
          i32.const 0
          call $fn_2467
          local.get 9
          local.get 9
          i32.load
          i32.load offset=12
          call_indirect (type 1)
          local.set 4
          local.get 17
          local.get 17
          i32.load
          i32.load offset=12
          call_indirect (type 1)
          local.set 13
          i32.const 0
          local.get 7
          i32.load offset=1068
          local.tee 8
          i32.sub
          i32.const 15
          i32.and
          local.tee 18
          local.get 4
          local.get 13
          local.get 4
          local.get 13
          i32.gt_u
          select
          local.tee 4
          i32.add
          local.tee 13
          local.get 18
          i32.lt_u
          br_if 2 (;@1;)
          local.get 7
          local.get 4
          local.get 7
          i32.load offset=1072
          local.get 8
          i32.sub
          local.get 13
          i32.lt_u
          if (result i32)  ;; label = @4
            local.get 20
            local.get 4
            i32.const 16
            call $fn_232
            i32.const 0
            local.get 7
            i32.load offset=1068
            local.tee 8
            i32.sub
            i32.const 15
            i32.and
          else
            local.get 18
          end
          local.get 8
          i32.add
          local.tee 13
          i32.add
          i32.store offset=1068
          block (result i32)  ;; label = @4
            local.get 9
            i32.load offset=4
            i32.const 2
            i32.lt_s
            if  ;; label = @5
              local.get 16
              local.get 19
              local.get 16
              local.get 19
              i32.lt_s
              select
              local.set 9
              local.get 14
              local.get 1
              local.get 1
              local.get 14
              i32.lt_s
              select
              local.set 8
              local.get 14
              local.set 1
              local.get 3
              local.set 5
              local.get 15
              local.set 2
              i32.const 0
              br 1 (;@4;)
            end
            local.get 3
            local.get 5
            local.get 3
            local.get 5
            i32.gt_s
            select
            local.tee 8
            local.get 2
            local.get 15
            local.get 2
            local.get 15
            i32.lt_s
            select
            local.tee 15
            i32.lt_s
            if  ;; label = @5
              local.get 11
              i32.const 0
              local.get 8
              local.get 3
              i32.sub
              call $fn_1110
              local.set 4
              local.get 10
              i32.const 0
              local.get 8
              local.get 5
              i32.sub
              call $fn_1110
              local.set 3
              local.get 9
              local.get 13
              local.get 20
              local.get 9
              i32.load
              i32.load offset=8
              call_indirect (type 5)
              local.set 9
              local.get 16
              local.get 7
              i32.load offset=1184
              local.tee 1
              i32.sub
              local.set 16
              local.get 19
              local.get 1
              i32.sub
              local.set 19
              local.get 14
              local.get 1
              i32.sub
              local.set 14
              loop  ;; label = @6
                local.get 9
                local.get 14
                local.get 19
                local.get 16
                local.get 4
                i32.const 1
                local.get 3
                i32.const 1
                call $fn_5201
                local.get 11
                i32.load offset=16
                local.tee 18
                i32.const 30
                i32.ge_u
                if  ;; label = @7
                  unreachable
                end
                local.get 4
                local.get 11
                i32.load offset=8
                local.get 18
                i32.const 2
                i32.shl
                i32.const 129760
                i32.add
                i32.load
                i32.shr_u
                i32.const 2
                i32.shl
                i32.add
                local.set 4
                local.get 10
                i32.load offset=16
                local.tee 18
                i32.const 30
                i32.ge_u
                if  ;; label = @7
                  unreachable
                end
                local.get 3
                local.get 10
                i32.load offset=8
                local.get 18
                i32.const 2
                i32.shl
                i32.const 129760
                i32.add
                i32.load
                i32.shr_u
                i32.const 2
                i32.shl
                i32.add
                local.set 3
                local.get 8
                i32.const 1
                i32.add
                local.tee 8
                local.get 15
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 11
            local.get 10
            call $fn_2016
            local.get 6
            i32.load offset=8
            local.set 9
            local.get 6
            i32.load
            local.set 8
            local.get 6
            i32.load offset=4
            local.get 7
            local.get 6
            v128.load align=4
            v128.store offset=1184
            local.get 5
            i32.sub
          end
          local.set 3
          block  ;; label = @4
            local.get 17
            i32.load offset=4
            i32.const 2
            i32.lt_s
            br_if 0 (;@4;)
            local.get 8
            local.get 9
            i32.ge_s
            br_if 0 (;@4;)
            local.get 11
            local.get 8
            local.get 1
            i32.sub
            i32.const 0
            call $fn_1110
            local.set 4
            local.get 10
            local.get 8
            local.get 7
            i32.load offset=1184
            i32.sub
            local.get 3
            call $fn_1110
            local.set 3
            local.get 17
            local.get 13
            local.get 20
            local.get 17
            i32.load
            i32.load offset=8
            call_indirect (type 5)
            local.set 14
            local.get 7
            i32.load offset=1196
            local.get 7
            i32.load offset=1188
            local.tee 1
            i32.sub
            local.set 15
            local.get 2
            local.get 1
            i32.sub
            local.set 2
            local.get 5
            local.get 1
            i32.sub
            local.set 1
            loop  ;; label = @5
              local.get 11
              i32.load offset=16
              local.tee 5
              i32.const 30
              i32.ge_u
              if  ;; label = @6
                unreachable
              end
              local.get 14
              local.get 1
              local.get 2
              local.get 15
              local.get 4
              local.get 11
              i32.load offset=8
              local.get 5
              i32.const 2
              i32.shl
              i32.const 129760
              i32.add
              i32.load
              i32.shr_u
              local.get 3
              local.get 10
              i32.load offset=16
              local.tee 5
              i32.const 30
              i32.ge_u
              if  ;; label = @6
                unreachable
              end
              local.get 10
              i32.load offset=8
              local.get 5
              i32.const 2
              i32.shl
              i32.const 129760
              i32.add
              i32.load
              i32.shr_u
              call $fn_5201
              local.get 3
              i32.const 4
              i32.add
              local.set 3
              local.get 4
              i32.const 4
              i32.add
              local.set 4
              local.get 8
              i32.const 1
              i32.add
              local.tee 8
              local.get 9
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 10
          i32.load
          local.tee 1
          if  ;; label = @4
            local.get 1
            i32.const 2
            i32.store8 offset=85
          end
          local.get 7
          local.get 24
          i32x4.neg
          i64x2.extend_low_i32x4_s
          local.tee 24
          local.get 6
          v128.load align=4
          local.tee 26
          i64x2.extend_low_i32x4_s
          i64x2.add
          local.tee 25
          v128.const i32x4 0x7fffffff 0x00000000 0x7fffffff 0x00000000
          local.get 25
          v128.const i32x4 0x7fffffff 0x00000000 0x7fffffff 0x00000000
          i64x2.lt_s
          v128.bitselect
          local.tee 25
          v128.const i32x4 0x80000001 0xffffffff 0x80000001 0xffffffff
          local.get 25
          v128.const i32x4 0x80000001 0xffffffff 0x80000001 0xffffffff
          i64x2.gt_s
          v128.bitselect
          local.get 24
          local.get 26
          i64x2.extend_high_i32x4_s
          i64x2.add
          local.tee 24
          v128.const i32x4 0x7fffffff 0x00000000 0x7fffffff 0x00000000
          local.get 24
          v128.const i32x4 0x7fffffff 0x00000000 0x7fffffff 0x00000000
          i64x2.lt_s
          v128.bitselect
          local.tee 24
          v128.const i32x4 0x80000001 0xffffffff 0x80000001 0xffffffff
          local.get 24
          v128.const i32x4 0x80000001 0xffffffff 0x80000001 0xffffffff
          i64x2.gt_s
          v128.bitselect
          i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
          v128.store offset=1184
          local.get 0
          local.get 7
          i32.const 1184
          i32.add
          local.get 10
          local.get 7
          i32.const 1112
          i32.add
          local.tee 0
          i64.const 1056964608
          i64.store offset=8 align=4
          local.get 0
          i64.const 0
          i64.store align=4
          local.get 0
          call $fn_3335
        end
        local.get 12
        call $fn_211
        drop
        local.get 10
        call $fn_246
        local.get 11
        call $fn_246
        local.get 20
        call $fn_280
        drop
      end
      local.get 21
      call $fn_246
      local.get 7
      i32.const 1216
      i32.add
      global.set 0
      return
    end
    call $fn_225
    unreachable)
  ;; Function 9472
  ;; Initial table slot: 3180
  (func $fn_9472 (type 4) (param i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 1
    global.set 0
    local.get 1
    i32.const 28
    i32.add
    local.get 2
    local.get 1
    i32.const 12
    i32.add
    local.tee 2
    i64.const 1056964608
    i64.store offset=8 align=4
    local.get 2
    i64.const 0
    i64.store align=4
    local.get 2
    i32.const 0
    call $fn_2499
    local.get 0
    local.get 1
    i32.load offset=28
    i32.store
    local.get 1
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 9473
  ;; Public source: (anonymous namespace)::RasterBlurEngine::findAlgorithm(SkSize, SkColorType) const | src/core/SkBlurEngine.cpp | match: exact
  ;; Initial table slot: 3174
  (func $fn_9473 (type 5) (param i32 i32 i32) (result i32)
    local.get 0
    i32.const 12
    i32.const 8
    i32.const 4
    local.get 2
    i32.const -3
    i32.and
    i32.const 4
    i32.eq
    select
    local.get 2
    i32.const 1
    i32.eq
    select
    i32.add)
  ;; Function 9474
  ;; Initial table slot: 3177
  (func $fn_9474 (type 24) (param i32) (result f32)
    f32.const 0x1p+2 (;=4;))
  ;; Function 9475
  ;; Initial table slot: 3179
  (func $fn_9475 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64 f32 f32 v128)
    global.get 0
    i32.const 192
    i32.sub
    local.tee 7
    global.set 0
    local.get 2
    f32.load
    local.tee 21
    f32.const 0x1.eb851ep-6 (;=0.03;)
    f32.le
    i32.eqz
    if  ;; label = @1
      local.get 21
      f32.const 0x1.8p+1 (;=3;)
      f32.mul
      f32.ceil
      local.tee 20
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      local.get 20
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      f32.lt
      select
      local.tee 20
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      local.get 20
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      f32.gt
      select
      i32.trunc_sat_f32_s
      local.set 8
    end
    local.get 2
    f32.load offset=4
    local.tee 20
    f32.const 0x1.eb851ep-6 (;=0.03;)
    f32.le
    i32.eqz
    if  ;; label = @1
      local.get 20
      f32.const 0x1.8p+1 (;=3;)
      f32.mul
      f32.ceil
      local.tee 20
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      local.get 20
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      f32.lt
      select
      local.tee 20
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      local.get 20
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      f32.gt
      select
      i32.trunc_sat_f32_s
      local.set 14
    end
    block  ;; label = @1
      block  ;; label = @2
        local.get 14
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 8
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 14
        i32.const 1
        i32.shl
        i32.const 1
        i32.or
        local.get 8
        i32.const 1
        i32.shl
        i32.const 1
        i32.or
        i32.mul
        i32.const 28
        i32.gt_s
        br_if 0 (;@2;)
        local.get 2
        i64.load align=4
        local.set 17
        local.get 7
        local.get 14
        i32.store offset=180
        local.get 7
        local.get 8
        i32.store offset=176
        local.get 7
        local.get 17
        i64.store offset=184
        local.get 3
        i32.load
        local.set 2
        local.get 3
        i32.const 0
        i32.store
        local.get 7
        local.get 2
        i32.store offset=172
        local.get 7
        local.get 7
        i64.load offset=184
        i64.store offset=8
        local.get 7
        local.get 7
        i64.load offset=176 align=4
        i64.store
        global.get 0
        i32.const 464
        i32.sub
        local.tee 2
        global.set 0
        local.get 2
        local.get 7
        i64.load offset=8 align=4
        local.tee 18
        i64.store offset=112
        local.get 2
        local.get 7
        i64.load align=4
        local.tee 17
        i64.store offset=104
        local.get 2
        local.get 18
        i64.store offset=48
        local.get 2
        local.get 17
        i64.store offset=40
        local.get 2
        i32.const 48
        i32.add
        local.get 2
        i32.const 40
        i32.add
        local.get 2
        i32.const 344
        i32.add
        call $fn_5208
        local.get 2
        local.get 17
        i64.store offset=32
        local.get 2
        local.get 17
        i64.store offset=96
        local.get 2
        i32.const 32
        i32.add
        local.get 2
        i32.const 120
        i32.add
        call $fn_5207
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 17
              i64.const 31
              i64.shr_u
              i32.wrap_i64
              i32.const 1
              i32.or
              local.get 17
              i32.wrap_i64
              i32.const 1
              i32.shl
              i32.const 1
              i32.or
              i32.mul
              i32.const 3
              i32.sub
              local.tee 3
              i32.const 24
              i32.gt_u
              br_if 0 (;@5;)
              i32.const 22369621
              local.get 3
              i32.shr_u
              i32.const 1
              i32.and
              i32.eqz
              br_if 0 (;@5;)
              local.get 3
              i32.const 2
              i32.shl
              i32.const 361504
              i32.add
              i32.load
              call $fn_755
              local.tee 3
              if  ;; label = @6
                local.get 3
                i32.const 1
                i32.atomic.rmw.add offset=4
                drop
              end
              local.get 2
              local.get 3
              i32.store offset=76
              local.get 2
              i32.const 80
              i32.add
              local.get 3
              call $fn_361
              call $fn_964
              local.get 2
              i32.load offset=76
              local.tee 9
              i32.load offset=52
              local.set 3
              local.get 9
              i32.load offset=48
              local.set 8
              local.get 2
              i32.const 0
              i32.store offset=92
              local.get 2
              i64.const 0
              i64.store offset=84 align=4
              local.get 3
              local.get 8
              i32.ne
              if  ;; label = @6
                local.get 3
                local.get 8
                i32.sub
                local.tee 3
                i32.const 4
                i32.shr_s
                local.tee 10
                i32.const 1073741824
                i32.ge_u
                br_if 2 (;@4;)
                local.get 2
                local.get 3
                i32.const 2
                i32.shr_s
                local.tee 3
                call $allocate_or_abort_207
                local.tee 8
                i32.store offset=84
                local.get 2
                local.get 8
                local.get 10
                i32.const 2
                i32.shl
                i32.add
                i32.store offset=92
                local.get 3
                if  ;; label = @7
                  local.get 8
                  i32.const 0
                  local.get 3
                  memory.fill
                end
                local.get 2
                local.get 3
                local.get 8
                i32.add
                i32.store offset=88
              end
              local.get 2
              i32.const 6
              i32.store offset=460
              local.get 2
              i32.const 52010
              i32.store offset=456
              local.get 2
              local.get 2
              i64.load offset=456 align=4
              i64.store offset=24
              block  ;; label = @6
                local.get 9
                local.get 2
                i32.const 24
                i32.add
                call $fn_529
                local.tee 3
                i32.eqz
                br_if 0 (;@6;)
                local.get 3
                i32.load offset=12
                local.tee 8
                i32.const 11
                i32.ge_u
                if  ;; label = @7
                  unreachable
                end
                local.get 3
                i32.load offset=16
                local.get 8
                i32.const 2
                i32.shl
                i32.const 361280
                i32.add
                i32.load
                i32.mul
                i32.const 112
                i32.ne
                br_if 0 (;@6;)
                local.get 2
                i32.const 76
                i32.add
                call $fn_528
                local.get 3
                i32.load offset=8
                i32.add
                local.get 2
                i32.const 344
                i32.add
                i32.const 112
                memory.copy
              end
              local.get 2
              i32.const 7
              i32.store offset=460
              local.get 2
              i32.const 32978
              i32.store offset=456
              local.get 2
              local.get 2
              i64.load offset=456 align=4
              i64.store offset=16
              block  ;; label = @6
                local.get 2
                i32.load offset=76
                local.get 2
                i32.const 16
                i32.add
                call $fn_529
                local.tee 3
                i32.eqz
                br_if 0 (;@6;)
                local.get 3
                i32.load offset=12
                local.tee 8
                i32.const 11
                i32.ge_u
                if  ;; label = @7
                  unreachable
                end
                local.get 3
                i32.load offset=16
                local.get 8
                i32.const 2
                i32.shl
                i32.const 361280
                i32.add
                i32.load
                i32.mul
                i32.const 224
                i32.ne
                br_if 0 (;@6;)
                local.get 2
                i32.const 76
                i32.add
                call $fn_528
                local.get 3
                i32.load offset=8
                i32.add
                local.get 2
                i32.const 120
                i32.add
                i32.const 224
                memory.copy
              end
              local.get 2
              local.get 17
              i64.store offset=64
              local.get 7
              i32.load offset=172
              local.set 3
              local.get 7
              i32.const 0
              i32.store offset=172
              local.get 2
              local.get 3
              i32.store offset=60
              local.get 2
              local.get 2
              i64.load offset=64
              i64.store offset=8
              local.get 0
              local.get 1
              local.get 2
              i32.const 76
              i32.add
              i32.const 0
              local.get 2
              i32.const 8
              i32.add
              local.get 2
              i32.const 60
              i32.add
              local.get 4
              local.get 5
              local.get 6
              call $fn_5205
              block  ;; label = @6
                local.get 3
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
              i32.load offset=84
              local.tee 0
              if  ;; label = @6
                local.get 0
                local.tee 1
                local.get 2
                i32.load offset=88
                local.tee 3
                i32.ne
                if  ;; label = @7
                  loop  ;; label = @8
                    block  ;; label = @9
                      local.get 3
                      i32.const 4
                      i32.sub
                      local.tee 3
                      i32.load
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
                    local.get 0
                    local.get 3
                    i32.ne
                    br_if 0 (;@8;)
                  end
                  local.get 2
                  i32.load offset=84
                  local.set 1
                end
                local.get 2
                local.get 0
                i32.store offset=88
                local.get 2
                i32.load offset=92
                drop
                local.get 1
                call $free
              end
              block  ;; label = @6
                local.get 2
                i32.load offset=80
                local.tee 0
                i32.eqz
                br_if 0 (;@6;)
                local.get 0
                i32.const -1
                i32.atomic.rmw.add
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 0
                i32.load offset=4
                local.tee 1
                if  ;; label = @7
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
              block  ;; label = @6
                local.get 2
                i32.load offset=76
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
              local.get 2
              i32.const 464
              i32.add
              global.set 0
              br 2 (;@3;)
            end
            unreachable
          end
          call $fn_225
          unreachable
        end
        local.get 7
        i32.load offset=172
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
      i32.load offset=12
      local.set 11
      local.get 6
      i32.load offset=8
      local.set 13
      local.get 6
      i32.load offset=4
      local.set 9
      local.get 6
      i32.load
      local.set 10
      local.get 4
      i32.load offset=12
      local.set 16
      local.get 4
      i32.load offset=4
      local.set 12
      block  ;; label = @2
        block (result i32)  ;; label = @3
          local.get 8
          i32.const 0
          i32.le_s
          if  ;; label = @4
            local.get 3
            i32.load
            local.set 8
            local.get 4
            i32.load
            local.set 15
            local.get 4
            i32.load offset=8
            br 1 (;@3;)
          end
          block  ;; label = @4
            local.get 14
            i32.const 0
            i32.le_s
            br_if 0 (;@4;)
            local.get 5
            i32.const 1
            i32.sub
            i32.const 1
            i32.le_u
            if  ;; label = @5
              local.get 9
              local.get 12
              i32.sub
              local.tee 15
              local.get 15
              i32.const 31
              i32.shr_s
              local.tee 15
              i32.xor
              local.get 15
              i32.sub
              local.get 16
              local.get 12
              i32.sub
              local.tee 12
              local.get 5
              i32.const 2
              i32.eq
              i32.shl
              i32.rem_s
              i32.eqz
              local.get 11
              local.get 9
              i32.sub
              local.get 12
              i32.eq
              i32.and
              br_if 1 (;@4;)
              i64.const 2147483647
              local.get 11
              i64.extend_i32_s
              i32.const 0
              local.get 14
              i32.sub
              i64.extend_i32_s
              local.tee 17
              i64.sub
              local.tee 18
              local.get 18
              i64.const 2147483647
              i64.ge_s
              select
              i32.wrap_i64
              local.set 11
              i64.const -2147483647
              local.get 9
              i64.extend_i32_s
              local.get 17
              i64.add
              local.tee 17
              local.get 17
              i64.const -2147483647
              i64.le_s
              select
              i32.wrap_i64
              local.set 9
              i32.const -2147483647
              local.get 13
              local.get 13
              i32.const -2147483647
              i32.le_s
              select
              local.set 13
              i32.const -2147483647
              local.get 10
              local.get 10
              i32.const -2147483647
              i32.le_s
              select
              local.set 10
              br 1 (;@4;)
            end
            local.get 12
            i64.const -2147483647
            i32.const 0
            local.get 14
            i32.sub
            i64.extend_i32_s
            local.tee 17
            local.get 9
            i64.extend_i32_s
            i64.add
            local.tee 18
            local.get 18
            i64.const -2147483647
            i64.le_s
            select
            i32.wrap_i64
            local.tee 9
            local.get 9
            local.get 12
            i32.lt_s
            select
            local.tee 9
            local.get 16
            i64.const 2147483647
            local.get 11
            i64.extend_i32_s
            local.get 17
            i64.sub
            local.tee 17
            local.get 17
            i64.const 2147483647
            i64.ge_s
            select
            i32.wrap_i64
            local.tee 11
            local.get 11
            local.get 16
            i32.gt_s
            select
            local.tee 11
            i32.ge_s
            br_if 2 (;@2;)
            i32.const -2147483647
            local.get 13
            local.get 13
            i32.const -2147483647
            i32.le_s
            select
            local.set 13
            i32.const -2147483647
            local.get 10
            local.get 10
            i32.const -2147483647
            i32.le_s
            select
            local.set 10
          end
          local.get 7
          i64.const 1065353216
          i64.store offset=160 align=4
          local.get 3
          i32.load
          local.set 12
          local.get 3
          i32.const 0
          i32.store
          local.get 7
          local.get 13
          i32.store offset=148
          local.get 7
          local.get 9
          i32.store offset=144
          local.get 7
          local.get 10
          i32.store offset=140
          local.get 7
          local.get 12
          i32.store offset=156
          local.get 7
          local.get 11
          i32.store offset=152
          local.get 7
          local.get 7
          i64.load offset=160 align=4
          i64.store offset=88
          local.get 4
          v128.load align=4
          local.set 22
          local.get 7
          i32.const -64
          i32.sub
          local.get 7
          i64.load offset=148 align=4
          i64.store
          local.get 7
          local.get 7
          i64.load offset=140 align=4
          i64.store offset=56
          local.get 7
          local.get 22
          v128.store offset=72 align=8
          local.get 7
          i32.const 168
          i32.add
          local.get 1
          local.get 21
          local.get 8
          local.get 7
          i32.const 88
          i32.add
          local.get 7
          i32.const 156
          i32.add
          local.get 7
          i32.const 72
          i32.add
          local.get 5
          local.get 7
          i32.const 56
          i32.add
          call $fn_5204
          local.get 7
          i32.load offset=168
          local.set 8
          local.get 7
          i32.const 0
          i32.store offset=168
          local.get 3
          i32.load
          local.set 4
          local.get 3
          local.get 8
          i32.store
          block  ;; label = @4
            local.get 4
            i32.eqz
            br_if 0 (;@4;)
            local.get 4
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.eq
            if  ;; label = @5
              local.get 4
              local.get 4
              i32.load
              i32.load offset=8
              call_indirect (type 0)
            end
            local.get 7
            i32.load offset=168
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
            local.get 4
            i32.load
            i32.load offset=8
            call_indirect (type 0)
          end
          block  ;; label = @4
            local.get 7
            i32.load offset=156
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
            local.get 4
            i32.load
            i32.load offset=8
            call_indirect (type 0)
          end
          local.get 3
          i32.load
          local.tee 8
          i32.eqz
          if  ;; label = @4
            local.get 0
            i32.const 0
            i32.store
            br 3 (;@1;)
          end
          i32.const 0
          local.set 15
          i64.const -2147483647
          i64.const 2147483647
          i32.const 0
          local.get 9
          i32.sub
          i64.extend_i32_s
          local.tee 17
          local.get 6
          i64.load32_s offset=12
          i64.add
          local.tee 18
          local.get 18
          i64.const 2147483647
          i64.ge_s
          select
          local.tee 18
          local.get 18
          i64.const -2147483647
          i64.le_s
          select
          i32.wrap_i64
          local.set 11
          i64.const -2147483647
          i64.const 2147483647
          i32.const 0
          local.get 10
          i32.sub
          i64.extend_i32_s
          local.tee 18
          local.get 6
          i64.load32_s offset=8
          i64.add
          local.tee 19
          local.get 19
          i64.const 2147483647
          i64.ge_s
          select
          local.tee 19
          local.get 19
          i64.const -2147483647
          i64.le_s
          select
          i32.wrap_i64
          local.set 13
          i64.const -2147483647
          i64.const 2147483647
          local.get 6
          i64.load32_s offset=4
          local.get 17
          i64.add
          local.tee 17
          local.get 17
          i64.const 2147483647
          i64.ge_s
          select
          local.tee 17
          local.get 17
          i64.const -2147483647
          i64.le_s
          select
          i32.wrap_i64
          local.set 9
          i64.const -2147483647
          i64.const 2147483647
          local.get 6
          i64.load32_s
          local.get 18
          i64.add
          local.tee 17
          local.get 17
          i64.const 2147483647
          i64.ge_s
          select
          local.tee 17
          local.get 17
          i64.const -2147483647
          i64.le_s
          select
          i32.wrap_i64
          local.set 10
          local.get 8
          i32.load offset=20
          local.get 8
          i32.load offset=12
          i32.sub
          local.set 16
          i32.const 0
          local.set 12
          local.get 8
          i32.load offset=16
          local.get 8
          i32.load offset=8
          i32.sub
        end
        local.set 4
        local.get 14
        i32.const 0
        i32.gt_s
        if  ;; label = @3
          local.get 2
          f32.load offset=4
          local.set 21
          local.get 7
          i64.const 4575657221408423936
          i64.store offset=132 align=4
          local.get 3
          i32.const 0
          i32.store
          local.get 7
          local.get 4
          i32.store offset=120
          local.get 7
          local.get 13
          i32.store offset=104
          local.get 7
          local.get 16
          i32.store offset=124
          local.get 7
          local.get 7
          i64.load offset=120 align=4
          i64.store offset=40
          local.get 7
          local.get 11
          i32.store offset=108
          local.get 7
          local.get 7
          i64.load offset=104 align=4
          i64.store offset=24
          local.get 7
          local.get 12
          i32.store offset=116
          local.get 7
          local.get 15
          i32.store offset=112
          local.get 7
          local.get 9
          i32.store offset=100
          local.get 7
          local.get 10
          i32.store offset=96
          local.get 7
          local.get 8
          i32.store offset=128
          local.get 7
          local.get 7
          i64.load offset=132 align=4
          i64.store offset=48
          local.get 7
          local.get 7
          i64.load offset=112 align=4
          i64.store offset=32
          local.get 7
          local.get 7
          i64.load offset=96 align=4
          i64.store offset=16
          local.get 7
          i32.const 168
          i32.add
          local.get 1
          local.get 21
          local.get 14
          local.get 7
          i32.const 48
          i32.add
          local.get 7
          i32.const 128
          i32.add
          local.get 7
          i32.const 32
          i32.add
          local.get 5
          local.get 7
          i32.const 16
          i32.add
          call $fn_5204
          local.get 7
          i32.load offset=168
          local.set 2
          local.get 7
          i32.const 0
          i32.store offset=168
          local.get 3
          i32.load
          local.set 1
          local.get 3
          local.get 2
          i32.store
          block  ;; label = @4
            local.get 1
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.eq
            if  ;; label = @5
              local.get 1
              local.get 1
              i32.load
              i32.load offset=8
              call_indirect (type 0)
            end
            local.get 7
            i32.load offset=168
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
            local.get 7
            i32.load offset=128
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
          local.get 3
          i32.load
          local.set 8
        end
        local.get 3
        i32.const 0
        i32.store
        local.get 0
        local.get 8
        i32.store
        br 1 (;@1;)
      end
      local.get 0
      i32.const 0
      i32.store
    end
    local.get 7
    i32.const 192
    i32.add
    global.set 0)
  ;; Function 9476
  ;; Public source: SkSurface::imageInfo() const | src/image/SkSurface.cpp (shared by several files) | match: exact
  ;; Initial table slot: 3156
  (func $fn_9476 (type 2) (param i32 i32)
    (local i32)
    local.get 1
    i32.load offset=24
    local.set 2
    local.get 1
    i32.load offset=28
    local.set 1
    local.get 0
    i64.const 0
    i64.store offset=4 align=4
    local.get 0
    i32.const 0
    i32.store
    local.get 0
    local.get 2
    i64.extend_i32_u
    local.get 1
    i64.extend_i32_u
    i64.const 32
    i64.shl
    i64.or
    i64.store offset=12 align=4)
  ;; Function 9477
  ;; Initial table slot: 3137
  (func $fn_9477 (type 2) (param i32 i32)
    local.get 0
    local.get 1
    call $via_surface_make_image_snapshot_1116)
  ;; Function 9478
  ;; Initial table slot: 3139
  (func $fn_9478 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 144
    i32.sub
    local.tee 8
    global.set 0
    local.get 8
    i32.const 112
    i32.add
    local.tee 7
    i32.const 0
    i32.store offset=8
    local.get 7
    i64.const 0
    i64.store align=4
    local.get 7
    i64.const 0
    i64.store offset=16 align=4
    local.get 7
    i32.const 0
    i32.store offset=12
    local.get 7
    i64.const 0
    i64.store offset=24 align=4
    local.get 7
    local.set 10
    local.get 8
    i64.const 0
    i64.store offset=84 align=4
    local.get 8
    i32.const 92
    i32.add
    local.tee 14
    local.tee 7
    i64.const 0
    i64.store offset=4 align=4
    local.get 7
    i32.const 0
    i32.store
    local.get 7
    i64.const 0
    i64.store offset=12 align=4
    local.get 8
    i32.const 84
    i32.add
    local.set 11
    block  ;; label = @1
      local.get 0
      i32.load offset=36
      local.tee 7
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      i32.load offset=36
      call_indirect (type 1)
      local.set 7
      local.get 0
      i32.load offset=40
      local.set 9
      local.get 0
      local.get 7
      i32.store offset=40
      local.get 9
      if  ;; label = @2
        local.get 9
        local.get 9
        i32.load
        i32.load offset=4
        call_indirect (type 0)
        local.get 0
        i32.load offset=40
        local.set 7
      end
      local.get 7
      if  ;; label = @2
        local.get 7
        local.get 0
        i32.store offset=2628
      end
      block  ;; label = @2
        local.get 0
        local.get 0
        i32.load
        i32.load offset=32
        call_indirect (type 1)
        if  ;; label = @3
          local.get 0
          local.get 0
          local.get 0
          i32.load
          i32.load offset=32
          call_indirect (type 1)
          local.tee 7
          local.get 0
          i32.load offset=40
          local.get 7
          i32.load
          i32.load offset=16
          call_indirect (type 3)
          local.tee 7
          i32.store offset=36
          br 1 (;@2;)
        end
        local.get 0
        i32.load offset=36
        local.set 7
      end
      local.get 7
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load offset=40
      local.tee 7
      i32.store offset=36
    end
    block  ;; label = @1
      block  ;; label = @2
        local.get 7
        local.get 11
        local.get 7
        i32.load
        i32.load offset=36
        call_indirect (type 3)
        if  ;; label = @3
          local.get 10
          local.get 11
          call $fn_3284
          local.get 8
          local.get 2
          v128.load align=4
          v128.store offset=64 align=8
          br 1 (;@2;)
        end
        local.get 8
        i32.const 44
        i32.add
        local.tee 7
        local.get 0
        local.get 0
        i32.load
        i32.load offset=12
        call_indirect (type 2)
        local.get 2
        i32.load offset=4
        local.set 11
        local.get 2
        i32.load offset=12
        local.set 12
        local.get 2
        i32.load
        local.set 13
        local.get 2
        i32.load offset=8
        local.set 15
        local.get 7
        i32.load
        local.tee 9
        if  ;; label = @3
          local.get 9
          i32.const 1
          i32.atomic.rmw.add
          drop
        end
        local.get 8
        i32.const -64
        i32.sub
        local.tee 2
        local.get 9
        i32.store
        local.get 2
        local.get 7
        i64.load offset=4 align=4
        i64.store offset=4 align=4
        local.get 2
        local.get 15
        local.get 13
        i32.sub
        i64.extend_i32_u
        local.get 12
        local.get 11
        i32.sub
        i64.extend_i32_u
        i64.const 32
        i64.shl
        i64.or
        i64.store offset=12 align=4
        local.get 10
        local.get 2
        i32.const 0
        call $fn_960
        drop
        local.get 2
        call $fn_211
        drop
        local.get 7
        call $fn_211
        drop
        local.get 10
        call $fn_3285
        i32.const 0
        local.set 2
        global.get 0
        i32.const 32
        i32.sub
        local.tee 7
        global.set 0
        local.get 7
        i64.const 0
        i64.store offset=4 align=4
        local.get 7
        i32.const 12
        i32.add
        local.tee 12
        local.tee 9
        i64.const 0
        i64.store offset=4 align=4
        local.get 9
        i32.const 0
        i32.store
        local.get 9
        i64.const 0
        i64.store offset=12 align=4
        local.get 10
        local.get 7
        i32.const 4
        i32.add
        call $fn_1203
        if  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load offset=36
            local.tee 2
            br_if 0 (;@4;)
            local.get 0
            local.get 0
            i32.load
            i32.load offset=36
            call_indirect (type 1)
            local.set 2
            local.get 0
            i32.load offset=40
            local.set 9
            local.get 0
            local.get 2
            i32.store offset=40
            local.get 9
            if  ;; label = @5
              local.get 9
              local.get 9
              i32.load
              i32.load offset=4
              call_indirect (type 0)
              local.get 0
              i32.load offset=40
              local.set 2
            end
            local.get 2
            if  ;; label = @5
              local.get 2
              local.get 0
              i32.store offset=2628
            end
            block  ;; label = @5
              local.get 0
              local.get 0
              i32.load
              i32.load offset=32
              call_indirect (type 1)
              if  ;; label = @6
                local.get 0
                local.get 0
                local.get 0
                i32.load
                i32.load offset=32
                call_indirect (type 1)
                local.tee 2
                local.get 0
                i32.load offset=40
                local.get 2
                i32.load
                i32.load offset=16
                call_indirect (type 3)
                local.tee 2
                i32.store offset=36
                br 1 (;@5;)
              end
              local.get 0
              i32.load offset=36
              local.set 2
            end
            local.get 2
            br_if 0 (;@4;)
            local.get 0
            local.get 0
            i32.load offset=40
            local.tee 2
            i32.store offset=36
          end
          local.get 7
          i32.const 4
          i32.add
          local.tee 0
          i32.load
          if (result i32)  ;; label = @4
            local.get 2
            i32.load offset=2600
            local.tee 2
            local.get 0
            local.get 13
            local.get 11
            local.get 2
            i32.load
            i32.load offset=240
            call_indirect (type 8)
          else
            i32.const 0
          end
          local.set 2
        end
        local.get 12
        call $fn_211
        drop
        local.get 7
        i32.const 32
        i32.add
        global.set 0
        local.get 2
        i32.eqz
        if  ;; label = @3
          local.get 6
          i32.const 0
          local.get 5
          call_indirect (type 2)
          br 2 (;@1;)
        end
        local.get 8
        local.get 10
        i64.load offset=24 align=4
        local.tee 16
        i64.store32 offset=72
        local.get 8
        i64.const 0
        i64.store offset=64 align=4
        local.get 8
        local.get 16
        i64.const 32
        i64.shr_u
        i64.store32 offset=76
      end
      local.get 8
      i32.const 12
      i32.add
      local.get 10
      call $fn_320
      local.tee 0
      local.get 1
      local.get 8
      i32.const -64
      i32.sub
      local.get 3
      local.get 4
      local.get 5
      local.get 6
      call $fn_5211
      local.get 0
      call $fn_246
    end
    local.get 14
    call $fn_211
    drop
    local.get 10
    call $fn_246
    local.get 8
    i32.const 144
    i32.add
    global.set 0)
  ;; Function 9479
  ;; Public source: SkRescaleAndReadPixels(SkBitmap, SkImageInfo const&, SkIRect const&, SkImage::RescaleGamma, SkImage::RescaleMode, void (*)(void*, std::__2::unique_ptr<SkImage::AsyncReadResult const, std::__2::default_delete<SkImage::AsyncReadResult const>>), void*)::Result::data(int) const | src/image/SkRescaleAndReadPixels.cpp | match: exact
  ;; Initial table slot: 3152
  (func $fn_9479 (type 3) (param i32 i32) (result i32)
    local.get 0
    i32.load offset=4)
  ;; Function 9480
  ;; Public source: SkRescaleAndReadPixels(SkBitmap, SkImageInfo const&, SkIRect const&, SkImage::RescaleGamma, SkImage::RescaleMode, void (*)(void*, std::__2::unique_ptr<SkImage::AsyncReadResult const, std::__2::default_delete<SkImage::AsyncReadResult const>>), void*)::Result::~Result() | match: likely
  ;; Initial table slot: 3150
  (func $fn_9480 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.load offset=4
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=4
    local.get 0
    i32.const 939176
    i32.store
    local.get 1
    if  ;; label = @1
      local.get 1
      call $free
    end
    local.get 0
    call $free)
  ;; Function 9481
  ;; Public source: SkRescaleAndReadPixels(SkBitmap, SkImageInfo const&, SkIRect const&, SkImage::RescaleGamma, SkImage::RescaleMode, void (*)(void*, std::__2::unique_ptr<SkImage::AsyncReadResult const, std::__2::default_delete<SkImage::AsyncReadResult const>>), void*)::Result::~Result() | src/image/SkRescaleAndReadPixels.cpp | match: exact
  ;; Initial table slot: 3149
  (func $fn_9481 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=4
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=4
    local.get 0
    i32.const 939176
    i32.store
    local.get 1
    if  ;; label = @1
      local.get 1
      call $free
    end
    local.get 0)
  ;; Function 9482
  ;; Initial table slot: 3128
  (func $fn_9482 (type 2) (param i32 i32)
    (local i32 i32)
    local.get 1
    i32.const -64
    i32.sub
    local.tee 3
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
    local.get 0
    local.get 3
    i64.load offset=4 align=4
    i64.store offset=4 align=4
    local.get 0
    local.get 1
    i64.load offset=76 align=4
    i64.store offset=12 align=4)
  ;; Function 9483
  ;; Initial table slot: 3127
  (func $fn_9483 (type 0) (param i32)
    local.get 0
    i32.const 939072
    i32.store
    local.get 0
    i32.const 52
    i32.add
    call $fn_246
    local.get 0
    call $fn_2036
    call $free)
  ;; Function 9484
  ;; Initial table slot: 3126
  (func $fn_9484 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 939072
    i32.store
    local.get 0
    i32.const 52
    i32.add
    call $fn_246
    local.get 0
    call $fn_2036)
  ;; Function 9485
  ;; Initial table slot: 3148
  (func $fn_9485 (type 2) (param i32 i32)
    local.get 0
    call $fn_2044)
  ;; Function 9486
  ;; Initial table slot: 3143
  (func $fn_9486 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=44
      local.tee 3
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      i32.load offset=32
      call_indirect (type 1)
      if  ;; label = @2
        local.get 0
        local.get 0
        i32.load
        i32.load offset=32
        call_indirect (type 1)
        local.tee 2
        local.get 0
        local.get 2
        i32.load
        i32.load offset=20
        call_indirect (type 2)
      end
      local.get 4
      local.get 0
      i32.const 0
      local.get 0
      i32.load
      i32.load offset=44
      call_indirect (type 4)
      local.get 4
      i32.load
      local.set 3
      local.get 4
      i32.const 0
      i32.store
      local.get 0
      i32.load offset=44
      local.set 2
      local.get 0
      local.get 3
      i32.store offset=44
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 2
        local.get 2
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      block  ;; label = @2
        local.get 4
        i32.load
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
        local.get 2
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      local.get 0
      i32.load offset=44
      local.set 3
    end
    local.get 3
    i32.const 1
    i32.atomic.rmw.add offset=4
    drop
    i32.const 1
    local.set 2
    block  ;; label = @1
      local.get 3
      i32.load offset=56
      local.get 0
      i32.load offset=52
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.const 52
      i32.add
      local.set 5
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.eqz
          if  ;; label = @4
            i32.const 0
            local.set 2
            local.get 5
            call $fn_2468
            br_if 1 (;@3;)
            br 3 (;@1;)
          end
          local.get 4
          local.get 5
          call $fn_320
          local.set 1
          i32.const 0
          local.set 2
          local.get 5
          call $fn_2468
          i32.eqz
          br_if 1 (;@2;)
          local.get 1
          i32.load offset=4
          local.set 2
          local.get 0
          i32.load offset=56
          local.set 6
          local.get 0
          i32.const -64
          i32.sub
          local.get 0
          i32.load offset=60
          call $fn_857
          local.tee 7
          if  ;; label = @4
            local.get 6
            local.get 2
            local.get 7
            memory.copy
          end
          local.get 1
          call $fn_246
        end
        block  ;; label = @3
          local.get 0
          i32.load offset=36
          local.tee 2
          br_if 0 (;@3;)
          local.get 0
          local.get 0
          i32.load
          i32.load offset=36
          call_indirect (type 1)
          local.set 2
          local.get 0
          i32.load offset=40
          local.set 1
          local.get 0
          local.get 2
          i32.store offset=40
          local.get 1
          if  ;; label = @4
            local.get 1
            local.get 1
            i32.load
            i32.load offset=4
            call_indirect (type 0)
            local.get 0
            i32.load offset=40
            local.set 2
          end
          local.get 2
          if  ;; label = @4
            local.get 2
            local.get 0
            i32.store offset=2628
          end
          block  ;; label = @4
            local.get 0
            local.get 0
            i32.load
            i32.load offset=32
            call_indirect (type 1)
            if  ;; label = @5
              local.get 0
              local.get 0
              local.get 0
              i32.load
              i32.load offset=32
              call_indirect (type 1)
              local.tee 1
              local.get 0
              i32.load offset=40
              local.get 1
              i32.load
              i32.load offset=16
              call_indirect (type 3)
              local.tee 2
              i32.store offset=36
              br 1 (;@4;)
            end
            local.get 0
            i32.load offset=36
            local.set 2
          end
          local.get 2
          br_if 0 (;@3;)
          local.get 0
          local.get 0
          i32.load offset=40
          local.tee 2
          i32.store offset=36
        end
        local.get 2
        i32.load offset=2600
        i32.const 288
        i32.add
        local.get 5
        call $fn_2016
        i32.const 1
        local.set 2
        br 1 (;@1;)
      end
      local.get 1
      call $fn_246
    end
    local.get 3
    i32.const -1
    i32.atomic.rmw.add offset=4
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 3
      local.get 3
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 4
    i32.const 32
    i32.add
    global.set 0
    local.get 2)
  ;; Function 9487
  ;; Initial table slot: 3144
  (func $fn_9487 (type 0) (param i32)
    local.get 0
    i32.load offset=52
    local.tee 0
    if  ;; label = @1
      local.get 0
      i32.const 0
      i32.store8 offset=85
    end)
  ;; Function 9488
  ;; Initial table slot: 3138
  (func $fn_9488 (type 6) (param i32 i32 i32 i32)
    local.get 0
    i32.const 52
    i32.add
    local.get 1
    local.get 2
    local.get 3
    call $fn_3282
    drop)
  ;; Function 9489
  ;; Initial table slot: 3136
  (func $fn_9489 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 4
    global.set 0
    block  ;; label = @1
      local.get 2
      if  ;; label = @2
        local.get 4
        i32.const 32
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
        local.get 2
        i32.load offset=4
        local.set 7
        local.get 2
        i32.load offset=12
        local.set 8
        local.get 2
        i32.load
        local.set 9
        local.get 2
        i32.load offset=8
        local.set 10
        local.get 1
        i32.const -64
        i32.sub
        local.tee 11
        i32.load
        local.tee 6
        if  ;; label = @3
          local.get 6
          i32.const 1
          i32.atomic.rmw.add
          drop
        end
        local.get 4
        i32.const 12
        i32.add
        local.tee 5
        local.get 6
        i32.store
        local.get 5
        local.get 11
        i64.load offset=4 align=4
        i64.store offset=4 align=4
        local.get 5
        local.get 10
        local.get 9
        i32.sub
        i64.extend_i32_u
        local.get 8
        local.get 7
        i32.sub
        i64.extend_i32_u
        i64.const 32
        i64.shl
        i64.or
        i64.store offset=12 align=4
        local.get 3
        local.get 5
        call $fn_1204
        local.get 5
        call $fn_211
        drop
        local.get 1
        i32.const 52
        i32.add
        local.get 3
        i32.const 4
        i32.add
        local.get 2
        i32.load
        local.get 2
        i32.load offset=4
        call $fn_2466
        drop
        local.get 3
        i32.load
        local.tee 1
        if  ;; label = @3
          local.get 1
          i32.const 2
          i32.store8 offset=85
        end
        local.get 0
        local.get 3
        call $fn_873
        local.get 3
        call $fn_246
        br 1 (;@1;)
      end
      i32.const 1
      local.set 2
      block  ;; label = @2
        local.get 1
        i32.load8_u offset=88
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        i32.const 0
        local.set 2
        local.get 1
        i32.load offset=52
        local.tee 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        i32.const 1
        i32.store8 offset=85
      end
      local.get 4
      i32.const 0
      i32.store offset=8
      local.get 4
      i32.const 32
      i32.add
      local.get 1
      i32.const 52
      i32.add
      local.get 2
      local.get 4
      i32.const 8
      i32.add
      call $fn_1561
      local.get 4
      i32.load offset=32
      local.set 1
      local.get 4
      i32.const 0
      i32.store offset=32
      local.get 0
      local.get 1
      i32.store
      local.get 4
      i32.load offset=8
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 0
      call $via_image_make_copy_with_default_mipmaps_287
    end
    local.get 4
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 9490
  ;; Initial table slot: 3141
  (func $fn_9490 (type 44) (param i32 i32 f32 f32 i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    local.get 6
    i32.const 12
    i32.add
    local.get 0
    i32.const 52
    i32.add
    call $fn_873
    local.get 1
    local.get 6
    i32.load offset=12
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    call $fn_624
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
    global.set 0)
  ;; Function 9491
  ;; Initial table slot: 3135
  (func $fn_9491 (type 4) (param i32 i32 i32)
    local.get 0
    local.get 1
    i32.load offset=84
    local.get 2
    local.get 1
    i32.const 8
    i32.add
    call $fn_5213)
  ;; Function 9492
  ;; Initial table slot: 3134
  (func $fn_9492 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    i32.const 2692
    call $allocate_or_abort_207
    i32.const 1264
    call $allocate_or_abort_207
    local.get 0
    i32.load offset=84
    local.set 4
    local.get 0
    i32.const 52
    i32.add
    local.tee 1
    i32.const 12
    i32.add
    local.get 0
    i32.const 8
    i32.add
    call $fn_2040
    local.tee 0
    local.get 4
    i32.store offset=284
    local.get 0
    i32.const 0
    i32.store offset=280
    local.get 0
    i32.const 938752
    i32.store
    local.get 0
    i32.const 288
    i32.add
    local.get 1
    call $fn_320
    drop
    local.get 0
    i32.const 320
    i32.add
    local.get 1
    i32.load offset=24
    local.get 1
    i32.load offset=28
    call $fn_3334
    local.get 0
    i32.const 1224
    i32.add
    local.get 0
    i32.const 28
    i32.add
    local.get 1
    i32.load offset=16
    local.get 1
    i32.load offset=12
    call $fn_3544
    local.get 2
    local.get 0
    i32.store offset=12
    local.get 2
    i32.const 12
    i32.add
    call $fn_1208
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
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 9493
  ;; Initial table slot: 3124
  (func $fn_9493 (type 0) (param i32)
    local.get 0
    i32.load offset=40
    call $free_if_nonzero_208
    local.get 0
    call $fn_3287
    call $free)
  ;; Function 9494
  ;; Initial table slot: 3123
  (func $fn_9494 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=40
    call $free_if_nonzero_208
    local.get 0
    call $fn_3287)
  ;; Function 9495
  ;; Initial table slot: 3099
  (func $fn_9495 (type 0) (param i32)
    local.get 0
    i32.load offset=288
    local.tee 0
    if  ;; label = @1
      local.get 0
      i32.const 2
      i32.store8 offset=85
    end)
  ;; Function 9496
  ;; Public source: SkDevice::strikeDeviceInfo() const | src/core/SkBitmapDevice.cpp (shared by several files) | match: exact
  ;; Initial table slot: 2979
  (func $fn_9496 (type 2) (param i32 i32)
    local.get 0
    local.get 1
    v128.load offset=28 align=4
    v128.store align=4
    local.get 1
    call $fn_2039
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=20
    local.get 0
    local.get 1
    i32.store offset=16)
  ;; Function 9497
  ;; Initial table slot: 3083
  (func $fn_9497 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.const 328
    i32.add
    local.tee 1
    call $fn_5217
    local.get 1
    call $fn_520
    local.get 0
    i32.const 288
    i32.add
    call $fn_246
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
  ;; Function 9498
  ;; Initial table slot: 3082
  (func $fn_9498 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 328
    i32.add
    local.tee 1
    call $fn_5217
    local.get 1
    call $fn_520
    local.get 0
    i32.const 288
    i32.add
    call $fn_246
    local.get 0
    i32.const 937960
    i32.store
    local.get 0
    i32.const 8
    i32.add
    call $fn_211
    drop
    local.get 0)
  ;; Function 9499
  ;; Public source: SkBitmapDevice::devClipBounds() const | src/core/SkBitmapDevice.cpp | match: exact
  ;; Initial table slot: 3084
  (func $fn_9499 (type 2) (param i32 i32)
    local.get 0
    local.get 1
    i32.load offset=328
    local.tee 0
    local.get 0
    i32.load offset=16
    i32.add
    local.tee 0
    i32.const 0
    i32.const 20
    local.get 0
    i32.load8_u offset=40
    select
    i32.add
    v128.load align=4
    v128.store align=4)
