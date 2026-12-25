  ;; Function 12200
  ;; Public source: GrQuadEffect::addToKey(GrShaderCaps const&, skgpu::KeyBuilder*) const | src/gpu/ganesh/effects/GrBezierEffect.cpp | match: exact
  ;; Initial table slot: 8376
  (func $fn_12200 (type 4) (param i32 i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    i32.load8_u offset=141
    local.set 4
    local.get 1
    local.get 0
    i32.const 60
    i32.add
    block (result i32)  ;; label = @1
      local.get 0
      i32.load8_u offset=140
      i32.const 1
      i32.eq
      if  ;; label = @2
        i32.const 256
        local.set 5
        local.get 0
        i32.const 100
        i32.add
        br 1 (;@1;)
      end
      i32.const 908636
    end
    call $fn_3781
    local.set 0
    local.get 3
    i32.const 7
    i32.store offset=12
    local.get 3
    i32.const 46881
    i32.store offset=8
    local.get 2
    i32.load
    i32.load offset=8
    local.set 1
    local.get 3
    local.get 3
    i64.load offset=8 align=4
    i64.store
    local.get 2
    i32.const 32
    local.get 0
    local.get 5
    i32.const 128
    i32.const 0
    local.get 4
    i32.const 255
    i32.ne
    select
    i32.or
    i32.or
    local.get 3
    local.get 1
    call_indirect (type 6)
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 12201
  ;; Public source: GrQuadEffect::Impl::onEmitCode(GrGeometryProcessor::ProgramImpl::EmitArgs&, GrGeometryProcessor::ProgramImpl::GrGPArgs*) | src/gpu/ganesh/effects/GrBezierEffect.cpp | match: close
  ;; Initial table slot: 8383
  (func $fn_12201 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 176
    i32.sub
    local.tee 3
    global.set 0
    local.get 1
    i32.load offset=12
    local.set 6
    local.get 1
    i32.load
    local.set 5
    local.get 1
    i32.load offset=8
    local.tee 4
    local.get 1
    i32.load offset=20
    local.tee 7
    call $fn_597
    local.get 3
    i32.const 0
    i32.store offset=168
    local.get 3
    i64.const 0
    i64.store offset=160 align=4
    local.get 3
    i32.const 23
    i32.store8 offset=156
    local.get 4
    i32.const 61901
    local.get 3
    i32.const 156
    i32.add
    i32.const 0
    call $fn_431
    local.get 3
    i32.const 61899
    i32.store offset=116
    local.get 3
    local.get 3
    i32.load offset=164
    i32.store offset=112
    local.get 5
    i32.const 83820
    local.get 3
    i32.const 112
    i32.add
    call $fn_213
    local.get 1
    i32.load offset=4
    local.tee 4
    i32.load
    i32.const 12
    i32.sub
    i32.load
    local.set 8
    local.get 3
    local.get 1
    i32.load offset=24
    i32.store offset=96
    local.get 4
    local.get 8
    i32.add
    i32.const 84103
    local.get 3
    i32.const 96
    i32.add
    call $fn_213
    local.get 4
    local.get 6
    local.get 1
    i32.load offset=24
    local.get 0
    i32.const 132
    i32.add
    call $fn_1617
    local.get 5
    local.get 6
    local.get 1
    i32.load offset=16
    local.get 2
    i32.const 47239
    local.get 7
    i32.const 60
    i32.add
    local.get 0
    i32.const 140
    i32.add
    call $fn_1865
    local.get 7
    i32.load8_u offset=140
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 1
      i32.load offset=16
      local.set 9
      local.get 3
      i32.const 172
      i32.add
      i32.const 47239
      call $fn_236
      local.set 8
      local.get 3
      i64.const 2
      i64.store offset=136 align=4
      local.get 3
      i32.const 14
      i32.store8 offset=132
      local.get 3
      i32.const 144
      i32.add
      local.get 8
      call $fn_234
      local.get 3
      i32.const 148
      i32.add
      local.tee 11
      i32.const 1853300
      i32.store
      local.get 3
      i32.const 152
      i32.add
      local.tee 12
      i32.const 1853300
      i32.store
      local.get 8
      call $fn_209
      drop
      local.get 5
      local.get 6
      local.get 9
      local.get 2
      local.get 3
      i32.const 132
      i32.add
      local.get 7
      i32.const 100
      i32.add
      local.get 0
      i32.const 144
      i32.add
      call $fn_884
      local.get 12
      call $fn_209
      drop
      local.get 11
      call $fn_209
      drop
      call $fn_209
      drop
    end
    local.get 4
    local.get 4
    i32.load
    i32.const 12
    i32.sub
    i32.load
    i32.add
    i32.const 86618
    i32.const 0
    call $fn_213
    local.get 4
    i32.load
    i32.const 12
    i32.sub
    i32.load
    local.get 3
    local.get 3
    i32.load offset=168
    i32.store offset=80
    local.get 4
    i32.add
    i32.const 102093
    local.get 3
    i32.const 80
    i32.add
    call $fn_213
    local.get 4
    i32.load
    i32.const 12
    i32.sub
    i32.load
    local.get 3
    local.get 3
    i32.load offset=168
    i32.store offset=64
    local.get 4
    i32.add
    i32.const 102059
    local.get 3
    i32.const -64
    i32.sub
    call $fn_213
    local.get 4
    i32.load
    i32.const 12
    i32.sub
    i32.load
    local.get 3
    local.get 3
    i32.load offset=168
    local.tee 5
    i32.store offset=48
    local.get 3
    local.get 5
    i32.store offset=52
    local.get 4
    i32.add
    i32.const 92186
    local.get 3
    i32.const 48
    i32.add
    call $fn_213
    local.get 4
    i32.load
    i32.const 12
    i32.sub
    i32.load
    local.set 5
    local.get 3
    local.get 3
    i32.load offset=168
    local.tee 2
    i32.store offset=32
    local.get 3
    local.get 2
    i32.store offset=36
    local.get 3
    local.get 2
    i32.store offset=40
    local.get 4
    local.get 5
    i32.add
    i32.const 92472
    local.get 3
    i32.const 32
    i32.add
    call $fn_213
    block  ;; label = @1
      local.get 4
      local.get 4
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      local.tee 2
      i32.load offset=300
      local.tee 5
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 5
      local.get 2
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=84
      local.get 5
      i32.const 2
      i32.shl
      i32.add
      i32.const 103489
      call $fn_224
      local.get 4
      local.get 4
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      local.tee 2
      i32.load offset=300
      local.tee 5
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 5
      local.get 2
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=84
      local.get 5
      i32.const 2
      i32.shl
      i32.add
      i32.const 101073
      call $fn_224
      block  ;; label = @2
        local.get 7
        i32.load8_u offset=141
        i32.const 255
        i32.ne
        if  ;; label = @3
          local.get 0
          local.get 6
          i32.const 0
          i32.const 2
          i32.const 20
          i32.const 62010
          i32.const 1
          i32.const 0
          local.get 3
          i32.const 172
          i32.add
          local.get 6
          i32.load
          i32.load offset=52
          call_indirect (type 15)
          i32.store offset=136
          local.get 4
          i32.load
          i32.const 12
          i32.sub
          i32.load
          local.get 3
          local.get 1
          i32.load offset=28
          i32.store offset=16
          local.get 3
          local.get 3
          i32.load offset=172
          i32.store offset=20
          local.get 4
          i32.add
          i32.const 97888
          local.get 3
          i32.const 16
          i32.add
          call $fn_213
          br 1 (;@2;)
        end
        local.get 4
        i32.load
        i32.const 12
        i32.sub
        i32.load
        local.get 3
        local.get 1
        i32.load offset=28
        i32.store
        local.get 4
        i32.add
        i32.const 97859
        local.get 3
        call $fn_213
      end
      local.get 3
      i32.const 176
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 12202
  ;; Initial table slot: 8372
  (func $fn_12202 (type 3) (param i32 i32) (result i32)
    i32.const 148
    call $allocate_or_abort_207
    local.tee 0
    i32.const 0
    i32.const 136
    memory.fill
    local.get 0
    i32.const 0
    i32.store8 offset=108
    local.get 0
    i32.const 1847096
    i32.store
    local.get 0
    i32.const 1065353216
    i32.store offset=20
    local.get 0
    i64.const -1
    i64.store offset=132 align=4
    local.get 0
    i32.const 255
    i32.store8 offset=128
    local.get 0
    i64.const -1
    i64.store offset=140 align=4
    local.get 0
    i32.const 872700
    v128.load align=4
    v128.store offset=112 align=4
    local.get 0)
  ;; Function 12203
  ;; Public source: portable::cmpeq_imm_float(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 700
  (func $fn_12203 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32 i32)
    local.get 3
    local.get 0
    i32.load offset=4
    local.tee 12
    i32.load offset=4
    i32.add
    local.tee 13
    local.get 13
    v128.load
    local.get 12
    v128.load32_splat
    f32x4.eq
    v128.store
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 6
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 12204
  ;; Public source: GrConicEffect::addToKey(GrShaderCaps const&, skgpu::KeyBuilder*) const | src/gpu/ganesh/effects/GrBezierEffect.cpp | match: exact
  ;; Initial table slot: 8371
  (func $fn_12204 (type 4) (param i32 i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    i32.load8_u offset=141
    local.set 4
    local.get 1
    local.get 0
    i32.const 60
    i32.add
    block (result i32)  ;; label = @1
      local.get 0
      i32.load8_u offset=140
      i32.const 1
      i32.eq
      if  ;; label = @2
        i32.const 256
        local.set 5
        local.get 0
        i32.const 100
        i32.add
        br 1 (;@1;)
      end
      i32.const 908636
    end
    call $fn_3781
    local.set 0
    local.get 3
    i32.const 7
    i32.store offset=12
    local.get 3
    i32.const 46881
    i32.store offset=8
    local.get 2
    i32.load
    i32.load offset=8
    local.set 1
    local.get 3
    local.get 3
    i64.load offset=8 align=4
    i64.store
    local.get 2
    i32.const 32
    local.get 0
    local.get 5
    i32.const 128
    i32.const 0
    local.get 4
    i32.const 255
    i32.eq
    select
    i32.or
    i32.or
    local.get 3
    local.get 1
    call_indirect (type 6)
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 12205
  ;; Public source: GrConicEffect::Impl::onEmitCode(GrGeometryProcessor::ProgramImpl::EmitArgs&, GrGeometryProcessor::ProgramImpl::GrGPArgs*) | src/gpu/ganesh/effects/GrBezierEffect.cpp | match: exact
  ;; Initial table slot: 8380
  (func $fn_12205 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 512
    i32.sub
    local.tee 3
    global.set 0
    local.get 1
    i32.load offset=12
    local.set 14
    local.get 1
    i32.load
    local.set 6
    local.get 1
    i32.load offset=8
    local.tee 4
    local.get 1
    i32.load offset=20
    local.tee 17
    call $fn_597
    local.get 3
    i32.const 0
    i32.store offset=504
    local.get 3
    i64.const 0
    i64.store offset=496 align=4
    local.get 3
    i32.const 16
    i32.store8 offset=492
    local.get 4
    i32.const 35658
    local.get 3
    i32.const 492
    i32.add
    i32.const 0
    call $fn_431
    local.get 3
    i32.const 35656
    i32.store offset=260
    local.get 3
    local.get 3
    i32.load offset=500
    i32.store offset=256
    local.get 6
    i32.const 83820
    local.get 3
    i32.const 256
    i32.add
    call $fn_213
    local.get 1
    i32.load offset=4
    local.tee 4
    i32.load
    i32.const 12
    i32.sub
    i32.load
    local.set 9
    local.get 3
    local.get 1
    i32.load offset=24
    i32.store offset=240
    local.get 4
    local.get 9
    i32.add
    i32.const 84103
    local.get 3
    i32.const 240
    i32.add
    call $fn_213
    local.get 4
    local.get 14
    local.get 1
    i32.load offset=24
    local.get 0
    i32.const 132
    i32.add
    call $fn_1617
    local.get 6
    local.get 14
    local.get 1
    i32.load offset=16
    local.get 2
    i32.const 47239
    local.get 17
    i32.const 60
    i32.add
    local.get 0
    i32.const 140
    i32.add
    call $fn_1865
    local.get 17
    i32.load8_u offset=140
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 1
      i32.load offset=16
      local.set 10
      local.get 3
      i32.const 444
      i32.add
      i32.const 47239
      call $fn_236
      local.set 9
      local.get 3
      i64.const 2
      i64.store offset=472 align=4
      local.get 3
      i32.const 14
      i32.store8 offset=468
      local.get 3
      i32.const 480
      i32.add
      local.get 9
      call $fn_234
      local.get 3
      i32.const 484
      i32.add
      local.tee 12
      i32.const 1853300
      i32.store
      local.get 3
      i32.const 488
      i32.add
      local.tee 13
      i32.const 1853300
      i32.store
      local.get 9
      call $fn_209
      drop
      local.get 6
      local.get 14
      local.get 10
      local.get 2
      local.get 3
      i32.const 468
      i32.add
      local.get 17
      i32.const 100
      i32.add
      local.get 0
      i32.const 144
      i32.add
      call $fn_884
      local.get 13
      call $fn_209
      drop
      local.get 12
      call $fn_209
      drop
      call $fn_209
      drop
    end
    local.get 3
    i32.const 420
    i32.add
    local.tee 7
    i32.const 70071
    call $fn_236
    local.set 6
    local.get 3
    i64.const 0
    i64.store offset=448 align=4
    local.get 3
    i32.const 20
    i32.store8 offset=444
    local.get 3
    i32.const 456
    i32.add
    local.get 6
    call $fn_234
    local.set 2
    local.get 3
    i32.const 460
    i32.add
    local.tee 9
    i32.const 1853300
    i32.store
    local.get 9
    local.get 3
    i32.const 464
    i32.add
    local.tee 9
    i32.const 1853300
    i32.store
    local.get 9
    local.get 6
    call $fn_209
    drop
    local.get 3
    i32.const 396
    i32.add
    local.tee 8
    i32.const 26089
    call $fn_236
    local.set 6
    local.get 3
    i64.const 0
    i64.store offset=424 align=4
    local.get 3
    i32.const 15
    i32.store8 offset=420
    local.get 3
    i32.const 432
    i32.add
    local.get 6
    call $fn_234
    local.set 9
    local.get 3
    i32.const 436
    i32.add
    local.tee 10
    i32.const 1853300
    i32.store
    local.get 10
    local.get 3
    i32.const 440
    i32.add
    local.tee 10
    i32.const 1853300
    i32.store
    local.get 10
    local.get 6
    call $fn_209
    drop
    local.get 3
    i32.const 372
    i32.add
    local.tee 16
    i32.const 25272
    call $fn_236
    local.set 6
    local.get 3
    i64.const 0
    i64.store offset=400 align=4
    local.get 3
    i32.const 15
    i32.store8 offset=396
    local.get 3
    i32.const 408
    i32.add
    local.get 6
    call $fn_234
    local.set 10
    local.get 3
    i32.const 412
    i32.add
    local.tee 11
    i32.const 1853300
    i32.store
    local.get 11
    local.get 3
    i32.const 416
    i32.add
    local.tee 11
    i32.const 1853300
    i32.store
    local.get 11
    local.get 6
    call $fn_209
    drop
    local.get 3
    i32.const 348
    i32.add
    local.tee 24
    i32.const 26127
    call $fn_236
    local.set 6
    local.get 3
    i64.const 0
    i64.store offset=376 align=4
    local.get 3
    i32.const 13
    i32.store8 offset=372
    local.get 3
    i32.const 384
    i32.add
    local.get 6
    call $fn_234
    local.set 11
    local.get 3
    i32.const 388
    i32.add
    local.tee 12
    i32.const 1853300
    i32.store
    local.get 12
    local.get 3
    i32.const 392
    i32.add
    local.tee 12
    i32.const 1853300
    i32.store
    local.get 12
    local.get 6
    call $fn_209
    drop
    local.get 3
    i32.const 324
    i32.add
    local.tee 27
    i32.const 25279
    call $fn_236
    local.set 6
    local.get 3
    i64.const 0
    i64.store offset=352 align=4
    local.get 3
    i32.const 13
    i32.store8 offset=348
    local.get 3
    i32.const 360
    i32.add
    local.get 6
    call $fn_234
    local.set 12
    local.get 3
    i32.const 364
    i32.add
    local.tee 13
    i32.const 1853300
    i32.store
    local.get 13
    local.get 3
    i32.const 368
    i32.add
    local.tee 13
    i32.const 1853300
    i32.store
    local.get 13
    local.get 6
    call $fn_209
    drop
    local.get 3
    i32.const 300
    i32.add
    local.tee 30
    i32.const 77822
    call $fn_236
    local.set 6
    local.get 3
    i64.const 0
    i64.store offset=328 align=4
    local.get 3
    i32.const 14
    i32.store8 offset=324
    local.get 3
    i32.const 336
    i32.add
    local.get 6
    call $fn_234
    local.set 13
    local.get 3
    i32.const 340
    i32.add
    local.tee 15
    i32.const 1853300
    i32.store
    local.get 15
    local.get 3
    i32.const 344
    i32.add
    local.tee 15
    i32.const 1853300
    i32.store
    local.get 15
    local.get 6
    call $fn_209
    drop
    local.get 3
    i32.const 276
    i32.add
    local.tee 33
    i32.const 76057
    call $fn_236
    local.set 6
    local.get 3
    i64.const 0
    i64.store offset=304 align=4
    local.get 3
    i32.const 13
    i32.store8 offset=300
    local.get 3
    i32.const 312
    i32.add
    local.get 6
    call $fn_234
    local.set 15
    local.get 3
    i32.const 316
    i32.add
    local.tee 5
    i32.const 1853300
    i32.store
    local.get 5
    local.get 3
    i32.const 320
    i32.add
    local.tee 5
    i32.const 1853300
    i32.store
    local.get 5
    local.get 6
    call $fn_209
    drop
    local.get 3
    i32.const 508
    i32.add
    local.tee 36
    i32.const 68791
    call $fn_236
    local.set 5
    local.get 3
    i64.const 0
    i64.store offset=280 align=4
    local.get 3
    i32.const 13
    i32.store8 offset=276
    local.get 3
    i32.const 288
    i32.add
    local.get 5
    call $fn_234
    local.set 6
    local.get 3
    i32.const 292
    i32.add
    local.tee 37
    i32.const 1853300
    i32.store
    local.get 3
    i32.const 296
    i32.add
    local.tee 38
    i32.const 1853300
    i32.store
    local.get 5
    call $fn_209
    drop
    local.get 4
    local.get 4
    i32.load
    i32.const 12
    i32.sub
    i32.load
    i32.add
    local.get 3
    i32.const 444
    i32.add
    call $fn_1277
    local.get 4
    local.get 4
    i32.load
    i32.const 12
    i32.sub
    i32.load
    i32.add
    local.get 7
    call $fn_1277
    local.get 4
    local.get 4
    i32.load
    i32.const 12
    i32.sub
    i32.load
    i32.add
    local.get 8
    call $fn_1277
    local.get 4
    local.get 4
    i32.load
    i32.const 12
    i32.sub
    i32.load
    i32.add
    local.get 16
    call $fn_1277
    local.get 4
    local.get 4
    i32.load
    i32.const 12
    i32.sub
    i32.load
    i32.add
    local.get 24
    call $fn_1277
    local.get 4
    local.get 4
    i32.load
    i32.const 12
    i32.sub
    i32.load
    i32.add
    local.get 27
    call $fn_1277
    local.get 4
    local.get 4
    i32.load
    i32.const 12
    i32.sub
    i32.load
    i32.add
    local.get 30
    call $fn_1277
    local.get 4
    local.get 4
    i32.load
    i32.const 12
    i32.sub
    i32.load
    i32.add
    local.get 33
    call $fn_1277
    local.get 4
    i32.load
    i32.const 12
    i32.sub
    i32.load
    local.set 5
    local.get 3
    local.get 9
    i32.load
    i32.const 8
    i32.add
    i32.store offset=224
    local.get 3
    local.get 3
    i32.load offset=504
    i32.store offset=228
    local.get 4
    local.get 5
    i32.add
    i32.const 91525
    local.get 3
    i32.const 224
    i32.add
    call $fn_213
    local.get 4
    i32.load
    i32.const 12
    i32.sub
    i32.load
    local.set 5
    local.get 3
    local.get 10
    i32.load
    i32.const 8
    i32.add
    i32.store offset=208
    local.get 3
    local.get 3
    i32.load offset=504
    i32.store offset=212
    local.get 4
    local.get 5
    i32.add
    i32.const 91506
    local.get 3
    i32.const 208
    i32.add
    call $fn_213
    local.get 4
    i32.load
    i32.const 12
    i32.sub
    i32.load
    local.set 8
    local.get 11
    i32.load
    local.set 16
    local.get 3
    local.get 9
    i32.load
    i32.const 8
    i32.add
    local.tee 5
    i32.store offset=192
    local.get 3
    local.get 3
    i32.load offset=504
    local.tee 7
    i32.store offset=196
    local.get 3
    local.get 5
    i32.store offset=200
    local.get 3
    local.get 16
    i32.const 8
    i32.add
    i32.store offset=176
    local.get 3
    local.get 7
    i32.store offset=180
    local.get 3
    local.get 5
    i32.store offset=184
    local.get 3
    local.get 7
    i32.store offset=188
    local.get 4
    local.get 8
    i32.add
    i32.const 81901
    local.get 3
    i32.const 176
    i32.add
    call $fn_213
    local.get 4
    i32.load
    i32.const 12
    i32.sub
    i32.load
    local.set 8
    local.get 12
    i32.load
    local.set 16
    local.get 3
    local.get 10
    i32.load
    i32.const 8
    i32.add
    local.tee 5
    i32.store offset=160
    local.get 3
    local.get 3
    i32.load offset=504
    local.tee 7
    i32.store offset=164
    local.get 3
    local.get 5
    i32.store offset=168
    local.get 3
    local.get 16
    i32.const 8
    i32.add
    i32.store offset=144
    local.get 3
    local.get 7
    i32.store offset=148
    local.get 3
    local.get 5
    i32.store offset=152
    local.get 3
    local.get 7
    i32.store offset=156
    local.get 4
    local.get 8
    i32.add
    i32.const 81901
    local.get 3
    i32.const 144
    i32.add
    call $fn_213
    local.get 4
    i32.load
    i32.const 12
    i32.sub
    i32.load
    local.set 5
    local.get 13
    i32.load
    local.set 7
    local.get 11
    i32.load
    local.set 8
    local.get 3
    local.get 12
    i32.load
    i32.const 8
    i32.add
    i32.store offset=136
    local.get 3
    local.get 8
    i32.const 8
    i32.add
    i32.store offset=132
    local.get 3
    local.get 7
    i32.const 8
    i32.add
    i32.store offset=128
    local.get 4
    local.get 5
    i32.add
    i32.const 94778
    local.get 3
    i32.const 128
    i32.add
    call $fn_213
    local.get 4
    i32.load
    i32.const 12
    i32.sub
    i32.load
    local.set 5
    local.get 15
    i32.load
    local.set 7
    local.get 3
    local.get 13
    i32.load
    i32.const 8
    i32.add
    local.tee 8
    i32.store offset=120
    local.get 3
    local.get 8
    i32.store offset=116
    local.get 3
    local.get 7
    i32.const 8
    i32.add
    i32.store offset=112
    local.get 4
    local.get 5
    i32.add
    i32.const 102832
    local.get 3
    i32.const 112
    i32.add
    call $fn_213
    local.get 4
    i32.load
    i32.const 12
    i32.sub
    i32.load
    local.set 7
    local.get 6
    i32.load
    local.set 8
    local.get 3
    local.get 3
    i32.load offset=504
    local.tee 5
    i32.store offset=96
    local.get 3
    local.get 8
    i32.const 8
    i32.add
    i32.store offset=80
    local.get 3
    local.get 5
    i32.store offset=84
    local.get 3
    local.get 5
    i32.store offset=88
    local.get 3
    local.get 5
    i32.store offset=92
    local.get 4
    local.get 7
    i32.add
    i32.const 80761
    local.get 3
    i32.const 80
    i32.add
    call $fn_213
    local.get 4
    i32.load
    i32.const 12
    i32.sub
    i32.load
    local.set 5
    local.get 3
    local.get 6
    i32.load
    i32.const 8
    i32.add
    local.tee 7
    i32.store offset=68
    local.get 3
    local.get 7
    i32.store offset=64
    local.get 4
    local.get 5
    i32.add
    i32.const 94346
    local.get 3
    i32.const -64
    i32.sub
    call $fn_213
    local.get 4
    i32.load
    i32.const 12
    i32.sub
    i32.load
    local.set 5
    local.get 2
    i32.load
    local.set 7
    local.get 6
    i32.load
    local.set 8
    local.get 3
    local.get 15
    i32.load
    i32.const 8
    i32.add
    i32.store offset=56
    local.get 3
    local.get 8
    i32.const 8
    i32.add
    i32.store offset=52
    local.get 3
    local.get 7
    i32.const 8
    i32.add
    i32.store offset=48
    local.get 4
    local.get 5
    i32.add
    i32.const 94739
    local.get 3
    i32.const 48
    i32.add
    call $fn_213
    local.get 4
    i32.load
    i32.const 12
    i32.sub
    i32.load
    local.set 5
    local.get 3
    local.get 2
    i32.load
    i32.const 8
    i32.add
    local.tee 7
    i32.store offset=36
    local.get 3
    local.get 7
    i32.store offset=32
    local.get 4
    local.get 5
    i32.add
    i32.const 101048
    local.get 3
    i32.const 32
    i32.add
    call $fn_213
    block  ;; label = @1
      local.get 17
      i32.load8_u offset=141
      i32.const 255
      i32.ne
      if  ;; label = @2
        local.get 0
        local.get 14
        i32.const 0
        i32.const 2
        i32.const 13
        i32.const 62010
        i32.const 1
        i32.const 0
        local.get 36
        local.get 14
        i32.load
        i32.load offset=52
        call_indirect (type 15)
        i32.store offset=136
        local.get 4
        i32.load
        i32.const 12
        i32.sub
        i32.load
        local.get 2
        i32.load
        local.set 14
        local.get 3
        local.get 1
        i32.load offset=28
        i32.store offset=16
        local.get 3
        local.get 3
        i32.load offset=508
        i32.store offset=20
        local.get 3
        local.get 14
        i32.const 8
        i32.add
        i32.store offset=24
        local.get 4
        i32.add
        i32.const 94884
        local.get 3
        i32.const 16
        i32.add
        call $fn_213
        br 1 (;@1;)
      end
      local.get 4
      i32.load
      i32.const 12
      i32.sub
      i32.load
      local.get 1
      i32.load offset=28
      local.set 1
      local.get 3
      local.get 2
      i32.load
      i32.const 8
      i32.add
      i32.store offset=4
      local.get 3
      local.get 1
      i32.store
      local.get 4
      i32.add
      i32.const 94717
      local.get 3
      call $fn_213
    end
    local.get 38
    call $fn_209
    drop
    local.get 37
    call $fn_209
    drop
    local.get 6
    call $fn_209
    drop
    call $fn_209
    drop
    call $fn_209
    drop
    local.get 15
    call $fn_209
    drop
    call $fn_209
    drop
    call $fn_209
    drop
    local.get 13
    call $fn_209
    drop
    call $fn_209
    drop
    call $fn_209
    drop
    local.get 12
    call $fn_209
    drop
    call $fn_209
    drop
    call $fn_209
    drop
    local.get 11
    call $fn_209
    drop
    call $fn_209
    drop
    call $fn_209
    drop
    local.get 10
    call $fn_209
    drop
    call $fn_209
    drop
    call $fn_209
    drop
    local.get 9
    call $fn_209
    drop
    call $fn_209
    drop
    call $fn_209
    drop
    local.get 2
    call $fn_209
    drop
    local.get 3
    i32.const 512
    i32.add
    global.set 0)
  ;; Function 12206
  ;; Public source: skgpu::ganesh::(anonymous namespace)::QuadEdgeEffect::makeProgramImpl(GrShaderCaps const&) const::Impl::onEmitCode(GrGeometryProcessor::ProgramImpl::EmitArgs&, GrGeometryProcessor::ProgramImpl::GrGPArgs*) | src/gpu/ganesh/ops/AAConvexPathRenderer.cpp | match: exact
  ;; Initial table slot: 8367
  (func $fn_12206 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 208
    i32.sub
    local.tee 3
    global.set 0
    local.get 1
    i32.load offset=12
    local.set 12
    local.get 1
    i32.load offset=4
    local.set 4
    local.get 1
    i32.load
    local.set 9
    local.get 1
    i32.load offset=8
    local.tee 7
    local.get 1
    i32.load offset=20
    local.tee 5
    call $fn_597
    local.get 3
    i32.const 0
    i32.store offset=200
    local.get 3
    i64.const 0
    i64.store offset=192 align=4
    local.get 3
    i32.const 16
    i32.store8 offset=188
    local.get 7
    i32.const 61916
    local.get 3
    i32.const 188
    i32.add
    i32.const 0
    call $fn_431
    local.get 5
    i32.load offset=76
    local.set 6
    local.get 3
    local.get 3
    i32.load offset=196
    i32.store offset=128
    local.get 3
    local.get 6
    i32.store offset=132
    local.get 9
    i32.const 83820
    local.get 3
    i32.const 128
    i32.add
    call $fn_213
    local.get 4
    i32.load
    i32.const 12
    i32.sub
    i32.load
    local.set 6
    local.get 3
    local.get 1
    i32.load offset=24
    i32.store offset=112
    local.get 4
    local.get 6
    i32.add
    i32.const 84103
    local.get 3
    i32.const 112
    i32.add
    call $fn_213
    local.get 5
    i32.load8_u offset=68
    local.set 8
    local.get 3
    i32.const 204
    i32.add
    local.get 5
    i32.load offset=60
    call $fn_236
    local.set 6
    local.get 3
    i64.const 2
    i64.store offset=168 align=4
    local.get 3
    local.get 8
    i32.store8 offset=164
    local.get 3
    i32.const 176
    i32.add
    local.get 6
    call $fn_234
    local.get 3
    i32.const 180
    i32.add
    local.tee 10
    i32.const 1853300
    i32.store
    local.get 3
    i32.const 184
    i32.add
    local.tee 11
    i32.const 1853300
    i32.store
    local.get 6
    call $fn_209
    drop
    local.get 7
    local.get 3
    i32.const 164
    i32.add
    local.tee 7
    local.get 1
    i32.load offset=24
    i32.const 0
    call $fn_525
    local.get 11
    call $fn_209
    drop
    local.get 10
    call $fn_209
    drop
    call $fn_209
    drop
    local.get 9
    local.get 2
    local.get 5
    i32.load offset=44
    call $fn_1278
    local.get 5
    i32.load8_u offset=132
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 1
      i32.load offset=16
      local.set 6
      local.get 5
      i32.load8_u offset=52
      local.set 8
      local.get 7
      local.get 5
      i32.load offset=44
      call $fn_236
      local.set 7
      local.get 3
      i64.const 2
      i64.store offset=144 align=4
      local.get 3
      local.get 8
      i32.store8 offset=140
      local.get 3
      i32.const 152
      i32.add
      local.get 7
      call $fn_234
      local.get 3
      i32.const 156
      i32.add
      local.tee 10
      i32.const 1853300
      i32.store
      local.get 3
      i32.const 160
      i32.add
      local.tee 11
      i32.const 1853300
      i32.store
      local.get 7
      call $fn_209
      drop
      local.get 9
      local.get 12
      local.get 6
      local.get 2
      local.get 3
      i32.const 140
      i32.add
      local.get 5
      i32.const 92
      i32.add
      local.get 0
      i32.const 68
      i32.add
      call $fn_884
      local.get 11
      call $fn_209
      drop
      local.get 10
      call $fn_209
      drop
      call $fn_209
      drop
    end
    local.get 4
    local.get 4
    i32.load
    i32.const 12
    i32.sub
    i32.load
    i32.add
    i32.const 86618
    i32.const 0
    call $fn_213
    local.get 4
    i32.load
    i32.const 12
    i32.sub
    i32.load
    local.get 3
    local.get 3
    i32.load offset=200
    i32.store offset=96
    local.get 4
    i32.add
    i32.const 102093
    local.get 3
    i32.const 96
    i32.add
    call $fn_213
    local.get 4
    i32.load
    i32.const 12
    i32.sub
    i32.load
    local.get 3
    local.get 3
    i32.load offset=200
    i32.store offset=80
    local.get 4
    i32.add
    i32.const 102059
    local.get 3
    i32.const 80
    i32.add
    call $fn_213
    local.get 4
    i32.load
    i32.const 12
    i32.sub
    i32.load
    local.get 3
    local.get 3
    i32.load offset=200
    local.tee 2
    i32.store offset=64
    local.get 3
    local.get 2
    i32.store offset=68
    local.get 4
    i32.add
    i32.const 23958
    local.get 3
    i32.const -64
    i32.sub
    call $fn_213
    local.get 4
    i32.load
    i32.const 12
    i32.sub
    i32.load
    local.get 3
    local.get 3
    i32.load offset=200
    local.tee 2
    i32.store offset=48
    local.get 3
    local.get 2
    i32.store offset=52
    local.get 4
    i32.add
    i32.const 103962
    local.get 3
    i32.const 48
    i32.add
    call $fn_213
    local.get 4
    local.get 4
    i32.load
    i32.const 12
    i32.sub
    i32.load
    i32.add
    i32.const 23803
    i32.const 0
    call $fn_213
    local.get 4
    i32.load
    i32.const 12
    i32.sub
    i32.load
    local.get 3
    local.get 3
    i32.load offset=200
    local.tee 2
    i32.store offset=32
    local.get 3
    local.get 2
    i32.store offset=36
    local.get 4
    i32.add
    i32.const 102127
    local.get 3
    i32.const 32
    i32.add
    call $fn_213
    local.get 4
    i32.load
    i32.const 12
    i32.sub
    i32.load
    local.get 3
    local.get 3
    i32.load offset=200
    local.tee 0
    i32.store offset=16
    local.get 3
    local.get 0
    i32.store offset=20
    local.get 3
    local.get 0
    i32.store offset=24
    local.get 4
    i32.add
    i32.const 92436
    local.get 3
    i32.const 16
    i32.add
    call $fn_213
    local.get 4
    local.get 4
    i32.load
    i32.const 12
    i32.sub
    i32.load
    i32.add
    i32.const 21403
    i32.const 0
    call $fn_213
    local.get 4
    i32.load
    i32.const 12
    i32.sub
    i32.load
    local.get 3
    local.get 1
    i32.load offset=28
    i32.store
    local.get 4
    i32.add
    i32.const 97859
    local.get 3
    call $fn_213
    local.get 3
    i32.const 208
    i32.add
    global.set 0)
  ;; Function 12207
  ;; Public source: skgpu::ganesh::(anonymous namespace)::QuadEdgeEffect::makeProgramImpl(GrShaderCaps const&) const::Impl::setData(GrGLSLProgramDataManager const&, GrShaderCaps const&, GrGeometryProcessor const&) | src/gpu/ganesh/ops/AAConvexPathRenderer.cpp | match: exact
  ;; Initial table slot: 8366
  (func $fn_12207 (type 6) (param i32 i32 i32 i32)
    local.get 1
    local.get 2
    local.get 0
    i32.const 68
    i32.add
    local.get 3
    i32.const 92
    i32.add
    local.get 0
    i32.const 24
    i32.add
    call $fn_767)
  ;; Function 12208
  ;; Initial table slot: 8364
  (func $fn_12208 (type 3) (param i32 i32) (result i32)
    i32.const 72
    call $allocate_or_abort_207
    local.tee 0
    i32.const 0
    i32.const 72
    memory.fill
    local.get 0
    i32.const -1
    i32.store offset=68
    local.get 0
    i32.const 1846932
    i32.store
    local.get 0
    i32.const 1065353216
    i32.store offset=20
    local.get 0)
  ;; Function 12209
  ;; Public source: skgpu::ganesh::(anonymous namespace)::QuadEdgeEffect::addToKey(GrShaderCaps const&, skgpu::KeyBuilder*) const | src/gpu/ganesh/ops/AAConvexPathRenderer.cpp | match: exact
  ;; Initial table slot: 8363
  (func $fn_12209 (type 4) (param i32 i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    i32.load8_u offset=132
    local.set 4
    local.get 3
    i32.const 15
    i32.store offset=28
    local.get 3
    i32.const 36915
    i32.store offset=24
    local.get 2
    i32.load
    i32.load offset=8
    local.set 5
    local.get 3
    local.get 3
    i64.load offset=24 align=4
    i64.store offset=8
    local.get 2
    i32.const 1
    local.get 4
    local.get 3
    i32.const 8
    i32.add
    local.get 5
    call_indirect (type 6)
    local.get 0
    i32.const 92
    i32.add
    local.set 5
    local.get 0
    i32.load offset=128
    local.set 4
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load8_u offset=79
        br_if 0 (;@2;)
        local.get 4
        i32.const 128
        i32.and
        if  ;; label = @3
          local.get 0
          local.get 5
          call $fn_252
          local.tee 4
          i32.store offset=128
        end
        i32.const 0
        local.get 4
        i32.const 15
        i32.and
        i32.eqz
        br_if 1 (;@1;)
        drop
        local.get 4
        i32.const 128
        i32.and
        if  ;; label = @3
          local.get 0
          local.get 5
          call $fn_252
          local.tee 4
          i32.store offset=128
        end
        local.get 4
        i32.const 12
        i32.and
        br_if 0 (;@2;)
        i32.const 1
        br 1 (;@1;)
      end
      local.get 4
      i32.const 192
      i32.and
      i32.const 128
      i32.eq
      if  ;; label = @2
        local.get 0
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
        i32.store offset=128
      end
      i32.const 3
      i32.const 2
      local.get 4
      i32.const 8
      i32.and
      select
    end
    local.set 0
    local.get 3
    i32.const 15
    i32.store offset=20
    local.get 3
    i32.const 60002
    i32.store offset=16
    local.get 2
    i32.load
    i32.load offset=8
    local.set 1
    local.get 3
    local.get 3
    i64.load offset=16 align=4
    i64.store
    local.get 2
    i32.const 2
    local.get 0
    local.get 3
    local.get 1
    call_indirect (type 6)
    local.get 3
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 12210
  ;; Initial table slot: 8362
  (func $fn_12210 (type 1) (param i32) (result i32)
    i32.const 61916)
  ;; Function 12211
  ;; Public source: GrSimpleMesh* SkArenaAlloc::allocUninitializedArray<GrSimpleMesh>(unsigned long)::'lambda'(char*)::__invoke(char*) | src/gpu/ganesh/ops/AAConvexPathRenderer.cpp | match: exact
  ;; Initial table slot: 8344
  (func $fn_12211 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32)
    local.get 0
    i32.const 9
    i32.sub
    local.tee 0
    local.get 0
    i32.load align=1
    local.tee 2
    i32.const -40
    i32.mul
    i32.add
    local.set 3
    local.get 2
    if  ;; label = @1
      i32.const 0
      local.set 0
      loop  ;; label = @2
        local.get 3
        local.get 0
        i32.const 40
        i32.mul
        i32.add
        local.tee 4
        i32.load offset=28
        local.tee 1
        if  ;; label = @3
          local.get 1
          local.get 1
          i32.load
          i32.load offset=12
          call_indirect (type 0)
        end
        local.get 4
        i32.load
        local.tee 1
        if  ;; label = @3
          local.get 1
          local.get 1
          i32.load
          i32.load offset=12
          call_indirect (type 0)
        end
        local.get 0
        i32.const 1
        i32.add
        local.tee 0
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 3)
  ;; Function 12212
  ;; Public source: skgpu::ganesh::(anonymous namespace)::AAConvexPathOp::onPrepareDraws(GrMeshDrawTarget*) | src/gpu/ganesh/ops/AAConvexPathRenderer.cpp | match: likely
  ;; Initial table slot: 8360
  (func $fn_12212 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 i64 i64 i64 i64)
    global.get 0
    i32.const 960
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    i32.load offset=116
    local.set 21
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=144
        local.tee 3
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        call $fn_632
        local.get 0
        i32.load offset=144
        local.tee 3
        br_if 0 (;@2;)
        i32.const 0
        local.set 3
        br 1 (;@1;)
      end
      local.get 3
      i32.load offset=132
      i32.load offset=20
      local.set 26
      local.get 0
      i32.const 128
      i32.add
      local.tee 27
      local.get 21
      call $fn_444
      i32.const 1
      local.set 3
      local.get 21
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 2
      i32.const 640
      i32.add
      i32.const 8
      i32.or
      local.set 19
      local.get 2
      i32.const 924
      i32.add
      local.set 24
      local.get 2
      i32.const 656
      i32.add
      local.set 20
      local.get 2
      i32.const 644
      i32.add
      local.set 25
      local.get 2
      i32.const 760
      i32.add
      local.set 28
      local.get 2
      i32.const 632
      i32.add
      local.set 29
      local.get 2
      i32.const 624
      i32.add
      local.set 30
      local.get 2
      i32.const 608
      i32.add
      i32.const 8
      i32.or
      local.set 31
      loop  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 22
              local.get 0
              i32.load offset=116
              i32.ge_s
              br_if 0 (;@5;)
              local.get 0
              i32.load offset=112
              local.get 2
              i32.const 0
              i32.store8 offset=588
              local.get 2
              i32.const 0
              i32.store8 offset=580
              local.get 22
              i32.const 6
              i32.shl
              i32.add
              local.tee 4
              i32.load offset=36
              local.tee 7
              i32.const 192
              i32.and
              i32.const 128
              i32.eq
              if  ;; label = @6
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
                local.tee 7
                i32.store offset=36
              end
              local.get 4
              i32.const 40
              i32.add
              local.set 3
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 7
                        i32.const 8
                        i32.and
                        if (result i32)  ;; label = @11
                          local.get 2
                          i32.const 84
                          i32.add
                          local.get 3
                          local.get 4
                          call $fn_652
                          local.get 2
                          i32.load8_u offset=588
                          i32.const 1
                          i32.eq
                          if  ;; label = @12
                            local.get 2
                            i32.const 580
                            i32.add
                            call $fn_217
                            drop
                            local.get 2
                            i32.const 0
                            i32.store8 offset=588
                          end
                          local.get 2
                          i32.const 84
                          i32.add
                          local.tee 8
                          local.tee 3
                          i32.load
                          local.set 9
                          local.get 3
                          i32.const 0
                          i32.store
                          local.get 2
                          i32.const 580
                          i32.add
                          local.tee 6
                          local.get 9
                          i32.store
                          local.get 6
                          local.get 3
                          i32.load16_u offset=4
                          i32.store16 offset=4
                          local.get 6
                          local.set 3
                          local.get 2
                          i32.const 1
                          i32.store8 offset=588
                          local.get 8
                          call $fn_217
                          drop
                          local.get 2
                          i32.const 1
                          i32.store8 offset=585
                          local.get 2
                          i32.load8_u offset=588
                          i32.eqz
                          br_if 1 (;@10;)
                          i32.const 908636
                        else
                          local.get 4
                        end
                        local.set 8
                        local.get 2
                        i64.const 94489280512
                        i64.store offset=572 align=4
                        local.get 2
                        local.get 2
                        i32.const 84
                        i32.add
                        i32.store offset=568
                        local.get 2
                        i32.const 0
                        i32.store offset=912
                        local.get 3
                        call $fn_3514
                        local.tee 9
                        i32.const 2
                        i32.eq
                        br_if 3 (;@7;)
                        local.get 8
                        f32.load
                        local.get 8
                        f32.load offset=16
                        f32.mul
                        local.get 8
                        f32.load offset=4
                        local.get 8
                        f32.load offset=12
                        f32.mul
                        f32.lt
                        if  ;; label = @11
                          local.get 9
                          i32.const 2
                          i32.shl
                          i32.const 872688
                          i32.add
                          i32.load
                          local.set 9
                        end
                        local.get 2
                        i32.const 824
                        i32.add
                        local.get 2
                        i32.const 844
                        i32.add
                        local.get 3
                        i32.const 1
                        call $fn_651
                        local.tee 12
                        call $fn_392
                        local.get 2
                        i32.load8_u offset=840
                        i32.const 1
                        i32.eq
                        if  ;; label = @11
                          loop  ;; label = @12
                            local.get 2
                            i32.load offset=832
                            local.set 7
                            local.get 2
                            i32.load offset=828
                            local.set 3
                            block  ;; label = @13
                              block  ;; label = @14
                                block  ;; label = @15
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      block  ;; label = @18
                                        block  ;; label = @19
                                          local.get 2
                                          i32.load8_u offset=824
                                          br_table 0 (;@19;) 1 (;@18;) 2 (;@17;) 3 (;@16;) 4 (;@15;) 6 (;@13;)
                                        end
                                        local.get 7
                                        i32.eqz
                                        br_if 13 (;@5;)
                                        local.get 3
                                        i64.load align=4
                                        local.set 48
                                        local.get 8
                                        i32.load offset=36
                                        local.tee 3
                                        i32.const 192
                                        i32.and
                                        i32.const 128
                                        i32.eq
                                        if  ;; label = @19
                                          local.get 8
                                          i32.const 15
                                          i32.const 15
                                          i32.const 15
                                          i32.const 192
                                          local.get 8
                                          f32.load offset=32
                                          f32.const 0x1p+0 (;=1;)
                                          f32.ne
                                          select
                                          local.get 8
                                          f32.load offset=28
                                          f32.const 0x0p+0 (;=0;)
                                          f32.ne
                                          select
                                          local.get 8
                                          f32.load offset=24
                                          f32.const 0x0p+0 (;=0;)
                                          f32.ne
                                          select
                                          local.tee 3
                                          i32.store offset=36
                                        end
                                        block  ;; label = @19
                                          local.get 3
                                          i32.const 8
                                          i32.and
                                          if  ;; label = @20
                                            local.get 2
                                            local.get 48
                                            i64.store
                                            local.get 2
                                            local.get 48
                                            i64.store offset=640
                                            local.get 2
                                            i32.const 608
                                            i32.add
                                            local.get 8
                                            local.get 2
                                            call $fn_377
                                            br 1 (;@19;)
                                          end
                                          local.get 2
                                          local.get 8
                                          f32.load offset=8
                                          local.get 8
                                          f32.load
                                          local.get 48
                                          i32.wrap_i64
                                          f32.reinterpret_i32
                                          local.tee 32
                                          f32.mul
                                          local.get 8
                                          f32.load offset=4
                                          local.get 48
                                          i64.const 32
                                          i64.shr_u
                                          i32.wrap_i64
                                          f32.reinterpret_i32
                                          local.tee 33
                                          f32.mul
                                          f32.add
                                          f32.add
                                          f32.store offset=608
                                          local.get 2
                                          local.get 8
                                          f32.load offset=20
                                          local.get 8
                                          f32.load offset=12
                                          local.get 32
                                          f32.mul
                                          local.get 8
                                          f32.load offset=16
                                          local.get 33
                                          f32.mul
                                          f32.add
                                          f32.add
                                          f32.store offset=612
                                        end
                                        local.get 2
                                        i32.const 912
                                        i32.add
                                        local.get 2
                                        i32.const 608
                                        i32.add
                                        call $fn_1592
                                        br 5 (;@13;)
                                      end
                                      local.get 7
                                      i32.const 2
                                      i32.lt_u
                                      br_if 4 (;@13;)
                                      local.get 3
                                      f32.load offset=4
                                      local.set 32
                                      local.get 3
                                      f32.load
                                      local.set 33
                                      i32.const 1
                                      local.set 6
                                      loop  ;; label = @18
                                        block  ;; label = @19
                                          local.get 33
                                          local.get 3
                                          local.get 6
                                          i32.const 3
                                          i32.shl
                                          i32.add
                                          local.tee 5
                                          f32.load
                                          f32.ne
                                          br_if 0 (;@19;)
                                          local.get 32
                                          local.get 5
                                          f32.load offset=4
                                          f32.ne
                                          br_if 0 (;@19;)
                                          local.get 7
                                          local.get 6
                                          i32.const 1
                                          i32.add
                                          local.tee 6
                                          i32.ne
                                          br_if 1 (;@18;)
                                          br 6 (;@13;)
                                        end
                                      end
                                      local.get 3
                                      i64.load offset=8 align=4
                                      local.set 48
                                      local.get 8
                                      i32.load offset=36
                                      local.tee 3
                                      i32.const 192
                                      i32.and
                                      i32.const 128
                                      i32.eq
                                      if  ;; label = @18
                                        local.get 8
                                        i32.const 15
                                        i32.const 15
                                        i32.const 15
                                        i32.const 192
                                        local.get 8
                                        f32.load offset=32
                                        f32.const 0x1p+0 (;=1;)
                                        f32.ne
                                        select
                                        local.get 8
                                        f32.load offset=28
                                        f32.const 0x0p+0 (;=0;)
                                        f32.ne
                                        select
                                        local.get 8
                                        f32.load offset=24
                                        f32.const 0x0p+0 (;=0;)
                                        f32.ne
                                        select
                                        local.tee 3
                                        i32.store offset=36
                                      end
                                      block  ;; label = @18
                                        local.get 3
                                        i32.const 8
                                        i32.and
                                        if  ;; label = @19
                                          local.get 2
                                          local.get 48
                                          i64.store offset=8
                                          local.get 2
                                          local.get 48
                                          i64.store offset=640
                                          local.get 2
                                          i32.const 944
                                          i32.add
                                          local.get 8
                                          local.get 2
                                          i32.const 8
                                          i32.add
                                          call $fn_377
                                          br 1 (;@18;)
                                        end
                                        local.get 2
                                        local.get 8
                                        f32.load offset=8
                                        local.get 8
                                        f32.load
                                        local.get 48
                                        i32.wrap_i64
                                        f32.reinterpret_i32
                                        local.tee 32
                                        f32.mul
                                        local.get 8
                                        f32.load offset=4
                                        local.get 48
                                        i64.const 32
                                        i64.shr_u
                                        i32.wrap_i64
                                        f32.reinterpret_i32
                                        local.tee 33
                                        f32.mul
                                        f32.add
                                        f32.add
                                        f32.store offset=944
                                        local.get 2
                                        local.get 8
                                        f32.load offset=20
                                        local.get 8
                                        f32.load offset=12
                                        local.get 32
                                        f32.mul
                                        local.get 8
                                        f32.load offset=16
                                        local.get 33
                                        f32.mul
                                        f32.add
                                        f32.add
                                        f32.store offset=948
                                      end
                                      local.get 2
                                      i32.const 912
                                      i32.add
                                      local.get 2
                                      i32.const 944
                                      i32.add
                                      call $fn_1592
                                      local.get 2
                                      local.get 2
                                      i32.load offset=572
                                      local.tee 3
                                      local.get 2
                                      i32.load offset=576
                                      i32.const 1
                                      i32.shr_u
                                      i32.ge_s
                                      if (result i32)  ;; label = @18
                                        local.get 3
                                        i32.const 97612893
                                        i32.ge_u
                                        if  ;; label = @19
                                          call $fn_230
                                          local.get 2
                                          i32.load offset=572
                                          local.set 3
                                        end
                                        local.get 2
                                        i64.const 97612893
                                        i64.store offset=648
                                        local.get 2
                                        i32.const 44
                                        i32.store offset=640
                                        local.get 2
                                        i32.const 608
                                        i32.add
                                        local.get 2
                                        i32.const 640
                                        i32.add
                                        local.get 3
                                        i32.const 1
                                        i32.add
                                        f64.const 0x1.8p+0 (;=1.5;)
                                        call $fn_220
                                        local.get 2
                                        i32.load offset=612
                                        local.set 7
                                        local.get 2
                                        i32.load offset=608
                                        local.set 3
                                        block  ;; label = @19
                                          local.get 2
                                          i32.load offset=572
                                          i32.const 44
                                          i32.mul
                                          local.tee 6
                                          i32.eqz
                                          br_if 0 (;@19;)
                                          local.get 6
                                          i32.eqz
                                          br_if 0 (;@19;)
                                          local.get 3
                                          local.get 2
                                          i32.load offset=568
                                          local.get 6
                                          memory.copy
                                        end
                                        local.get 2
                                        i32.load8_u offset=576
                                        i32.const 1
                                        i32.and
                                        if  ;; label = @19
                                          local.get 2
                                          i32.load offset=568
                                          call $free_if_nonzero_208
                                        end
                                        local.get 2
                                        local.get 3
                                        i32.store offset=568
                                        local.get 2
                                        local.get 7
                                        i32.const 44
                                        i32.div_u
                                        i32.const 1
                                        i32.shl
                                        i32.const 1
                                        i32.or
                                        i32.store offset=576
                                        local.get 2
                                        i32.load offset=572
                                      else
                                        local.get 3
                                      end
                                      i32.const 1
                                      i32.add
                                      local.tee 3
                                      i32.store offset=572
                                      local.get 3
                                      i32.eqz
                                      br_if 12 (;@5;)
                                      local.get 3
                                      i32.const 44
                                      i32.mul
                                      local.tee 3
                                      local.get 2
                                      i32.load offset=568
                                      i32.add
                                      i32.const 44
                                      i32.sub
                                      i32.const 0
                                      i32.store
                                      local.get 2
                                      i32.load offset=568
                                      local.get 3
                                      i32.add
                                      i32.const 40
                                      i32.sub
                                      local.get 2
                                      i64.load offset=944
                                      i64.store align=4
                                      br 4 (;@13;)
                                    end
                                    local.get 7
                                    i32.const 2
                                    i32.lt_u
                                    br_if 3 (;@13;)
                                    local.get 3
                                    f32.load offset=4
                                    local.set 32
                                    local.get 3
                                    f32.load
                                    local.set 33
                                    i32.const 1
                                    local.set 6
                                    loop  ;; label = @17
                                      block  ;; label = @18
                                        local.get 33
                                        local.get 3
                                        local.get 6
                                        i32.const 3
                                        i32.shl
                                        i32.add
                                        local.tee 5
                                        f32.load
                                        f32.ne
                                        br_if 0 (;@18;)
                                        local.get 32
                                        local.get 5
                                        f32.load offset=4
                                        f32.ne
                                        br_if 0 (;@18;)
                                        local.get 7
                                        local.get 6
                                        i32.const 1
                                        i32.add
                                        local.tee 6
                                        i32.ne
                                        br_if 1 (;@17;)
                                        br 5 (;@13;)
                                      end
                                    end
                                    local.get 2
                                    i32.const 3
                                    i32.store offset=820
                                    local.get 2
                                    local.get 7
                                    i32.store offset=812
                                    local.get 2
                                    local.get 3
                                    i32.store offset=808
                                    local.get 2
                                    local.get 2
                                    i32.const 640
                                    i32.add
                                    local.tee 3
                                    i32.store offset=816
                                    local.get 2
                                    local.get 2
                                    i64.load offset=816 align=4
                                    i64.store offset=24
                                    local.get 2
                                    local.get 2
                                    i64.load offset=808 align=4
                                    i64.store offset=16
                                    local.get 8
                                    local.get 2
                                    i32.const 24
                                    i32.add
                                    local.get 2
                                    i32.const 16
                                    i32.add
                                    call $fn_362
                                    local.get 2
                                    i32.const 912
                                    i32.add
                                    local.tee 6
                                    local.get 19
                                    call $fn_1592
                                    local.get 6
                                    local.get 20
                                    call $fn_1592
                                    block  ;; label = @17
                                      local.get 19
                                      local.get 3
                                      local.get 20
                                      call $fn_1007
                                      f32.const 0x1p-8 (;=0.00390625;)
                                      f32.lt
                                      if  ;; label = @18
                                        local.get 2
                                        f32.load offset=640
                                        local.get 2
                                        f32.load offset=656
                                        f32.eq
                                        if  ;; label = @19
                                          local.get 2
                                          f32.load offset=644
                                          local.get 2
                                          f32.load offset=660
                                          f32.eq
                                          br_if 6 (;@13;)
                                        end
                                        local.get 2
                                        local.get 2
                                        i32.load offset=572
                                        local.tee 3
                                        local.get 2
                                        i32.load offset=576
                                        i32.const 1
                                        i32.shr_u
                                        i32.ge_s
                                        if (result i32)  ;; label = @19
                                          local.get 3
                                          i32.const 97612893
                                          i32.ge_u
                                          if  ;; label = @20
                                            call $fn_230
                                            local.get 2
                                            i32.load offset=572
                                            local.set 3
                                          end
                                          local.get 2
                                          i64.const 97612893
                                          i64.store offset=616
                                          local.get 2
                                          i32.const 44
                                          i32.store offset=608
                                          local.get 2
                                          i32.const 944
                                          i32.add
                                          local.get 2
                                          i32.const 608
                                          i32.add
                                          local.get 3
                                          i32.const 1
                                          i32.add
                                          f64.const 0x1.8p+0 (;=1.5;)
                                          call $fn_220
                                          local.get 2
                                          i32.load offset=948
                                          local.set 7
                                          local.get 2
                                          i32.load offset=944
                                          local.set 3
                                          block  ;; label = @20
                                            local.get 2
                                            i32.load offset=572
                                            i32.const 44
                                            i32.mul
                                            local.tee 6
                                            i32.eqz
                                            br_if 0 (;@20;)
                                            local.get 6
                                            i32.eqz
                                            br_if 0 (;@20;)
                                            local.get 3
                                            local.get 2
                                            i32.load offset=568
                                            local.get 6
                                            memory.copy
                                          end
                                          local.get 2
                                          i32.load8_u offset=576
                                          i32.const 1
                                          i32.and
                                          if  ;; label = @20
                                            local.get 2
                                            i32.load offset=568
                                            call $free_if_nonzero_208
                                          end
                                          local.get 2
                                          local.get 3
                                          i32.store offset=568
                                          local.get 2
                                          local.get 7
                                          i32.const 44
                                          i32.div_u
                                          i32.const 1
                                          i32.shl
                                          i32.const 1
                                          i32.or
                                          i32.store offset=576
                                          local.get 2
                                          i32.load offset=572
                                        else
                                          local.get 3
                                        end
                                        i32.const 1
                                        i32.add
                                        local.tee 3
                                        i32.store offset=572
                                        local.get 3
                                        i32.eqz
                                        br_if 13 (;@5;)
                                        local.get 2
                                        i32.load offset=568
                                        local.get 3
                                        i32.const 44
                                        i32.mul
                                        i32.add
                                        i32.const 44
                                        i32.sub
                                        i32.const 0
                                        i32.store
                                        i32.const -40
                                        local.set 7
                                        br 1 (;@17;)
                                      end
                                      local.get 2
                                      local.get 2
                                      i32.load offset=572
                                      local.tee 3
                                      local.get 2
                                      i32.load offset=576
                                      i32.const 1
                                      i32.shr_u
                                      i32.ge_s
                                      if (result i32)  ;; label = @18
                                        local.get 3
                                        i32.const 97612893
                                        i32.ge_u
                                        if  ;; label = @19
                                          call $fn_230
                                          local.get 2
                                          i32.load offset=572
                                          local.set 3
                                        end
                                        local.get 2
                                        i64.const 97612893
                                        i64.store offset=616
                                        local.get 2
                                        i32.const 44
                                        i32.store offset=608
                                        local.get 2
                                        i32.const 944
                                        i32.add
                                        local.get 2
                                        i32.const 608
                                        i32.add
                                        local.get 3
                                        i32.const 1
                                        i32.add
                                        f64.const 0x1.8p+0 (;=1.5;)
                                        call $fn_220
                                        local.get 2
                                        i32.load offset=948
                                        local.set 7
                                        local.get 2
                                        i32.load offset=944
                                        local.set 3
                                        block  ;; label = @19
                                          local.get 2
                                          i32.load offset=572
                                          i32.const 44
                                          i32.mul
                                          local.tee 6
                                          i32.eqz
                                          br_if 0 (;@19;)
                                          local.get 6
                                          i32.eqz
                                          br_if 0 (;@19;)
                                          local.get 3
                                          local.get 2
                                          i32.load offset=568
                                          local.get 6
                                          memory.copy
                                        end
                                        local.get 2
                                        i32.load8_u offset=576
                                        i32.const 1
                                        i32.and
                                        if  ;; label = @19
                                          local.get 2
                                          i32.load offset=568
                                          call $free_if_nonzero_208
                                        end
                                        local.get 2
                                        local.get 3
                                        i32.store offset=568
                                        local.get 2
                                        local.get 7
                                        i32.const 44
                                        i32.div_u
                                        i32.const 1
                                        i32.shl
                                        i32.const 1
                                        i32.or
                                        i32.store offset=576
                                        local.get 2
                                        i32.load offset=572
                                      else
                                        local.get 3
                                      end
                                      i32.const 1
                                      i32.add
                                      local.tee 3
                                      i32.store offset=572
                                      local.get 3
                                      i32.eqz
                                      br_if 12 (;@5;)
                                      local.get 3
                                      i32.const 44
                                      i32.mul
                                      local.tee 3
                                      local.get 2
                                      i32.load offset=568
                                      i32.add
                                      i32.const 44
                                      i32.sub
                                      i32.const 1
                                      i32.store
                                      local.get 2
                                      i32.load offset=568
                                      local.get 3
                                      i32.add
                                      i32.const 40
                                      i32.sub
                                      local.get 2
                                      i64.load offset=648
                                      i64.store align=4
                                      i32.const -32
                                      local.set 7
                                      local.get 2
                                      i32.load offset=572
                                      local.tee 3
                                      i32.eqz
                                      br_if 12 (;@5;)
                                    end
                                    local.get 2
                                    i32.load offset=568
                                    local.get 3
                                    i32.const 44
                                    i32.mul
                                    i32.add
                                    local.get 7
                                    i32.add
                                    local.get 2
                                    i64.load offset=656
                                    i64.store align=4
                                    br 3 (;@13;)
                                  end
                                  local.get 7
                                  i32.const 2
                                  i32.lt_u
                                  br_if 2 (;@13;)
                                  local.get 3
                                  f32.load offset=4
                                  local.set 32
                                  local.get 3
                                  f32.load
                                  local.set 33
                                  i32.const 1
                                  local.set 6
                                  loop  ;; label = @16
                                    block  ;; label = @17
                                      local.get 33
                                      local.get 3
                                      local.get 6
                                      i32.const 3
                                      i32.shl
                                      i32.add
                                      local.tee 5
                                      f32.load
                                      f32.ne
                                      br_if 0 (;@17;)
                                      local.get 32
                                      local.get 5
                                      f32.load offset=4
                                      f32.ne
                                      br_if 0 (;@17;)
                                      local.get 7
                                      local.get 6
                                      i32.const 1
                                      i32.add
                                      local.tee 6
                                      i32.ne
                                      br_if 1 (;@16;)
                                      br 4 (;@13;)
                                    end
                                  end
                                  local.get 2
                                  i32.const 3
                                  i32.store offset=804
                                  local.get 2
                                  local.get 7
                                  i32.store offset=796
                                  local.get 2
                                  local.get 3
                                  i32.store offset=792
                                  local.get 2
                                  local.get 2
                                  i32.const 608
                                  i32.add
                                  local.tee 3
                                  i32.store offset=800
                                  local.get 2
                                  local.get 2
                                  i64.load offset=800 align=4
                                  i64.store offset=56
                                  local.get 2
                                  local.get 2
                                  i64.load offset=792 align=4
                                  i64.store offset=48
                                  local.get 8
                                  local.get 2
                                  i32.const 56
                                  i32.add
                                  local.get 2
                                  i32.const 48
                                  i32.add
                                  call $fn_362
                                  i32.const 0
                                  local.set 7
                                  local.get 2
                                  i32.const 0
                                  i32.store offset=780
                                  local.get 2
                                  local.get 25
                                  i32.store offset=640
                                  local.get 2
                                  f32.load offset=836
                                  local.set 32
                                  local.get 2
                                  i32.const 3
                                  i32.store offset=948
                                  local.get 2
                                  local.get 3
                                  i32.store offset=944
                                  local.get 2
                                  local.get 2
                                  i64.load offset=944 align=4
                                  i64.store offset=40
                                  local.get 2
                                  i32.const 640
                                  i32.add
                                  local.get 2
                                  i32.const 40
                                  i32.add
                                  local.get 32
                                  f32.const 0x1p-2 (;=0.25;)
                                  call $fn_931
                                  local.set 11
                                  local.get 2
                                  i32.load offset=780
                                  i32.const 0
                                  i32.le_s
                                  br_if 1 (;@14;)
                                  loop  ;; label = @16
                                    local.get 11
                                    local.get 7
                                    i32.const 4
                                    i32.shl
                                    i32.add
                                    local.tee 3
                                    i32.const 8
                                    i32.add
                                    local.set 6
                                    block  ;; label = @17
                                      block  ;; label = @18
                                        block  ;; label = @19
                                          block  ;; label = @20
                                            block  ;; label = @21
                                              block  ;; label = @22
                                                block  ;; label = @23
                                                  block  ;; label = @24
                                                    block  ;; label = @25
                                                      local.get 2
                                                      i32.load offset=912
                                                      br_table 3 (;@22;) 1 (;@24;) 5 (;@20;) 0 (;@25;) 2 (;@23;)
                                                    end
                                                    local.get 3
                                                    i32.const 16
                                                    i32.add
                                                    local.set 5
                                                    br 7 (;@17;)
                                                  end
                                                  local.get 3
                                                  f32.load offset=8
                                                  local.get 2
                                                  f32.load offset=916
                                                  f32.sub
                                                  local.tee 32
                                                  local.get 32
                                                  f32.mul
                                                  local.get 3
                                                  f32.load offset=12
                                                  local.get 2
                                                  f32.load offset=920
                                                  f32.sub
                                                  local.tee 33
                                                  local.get 33
                                                  f32.mul
                                                  f32.add
                                                  f32.const 0x1p-8 (;=0.00390625;)
                                                  f32.gt
                                                  i32.eqz
                                                  br_if 2 (;@21;)
                                                  local.get 2
                                                  local.get 33
                                                  f32.store offset=928
                                                  local.get 2
                                                  local.get 32
                                                  f32.store offset=924
                                                  local.get 24
                                                  call $fn_412
                                                  drop
                                                  local.get 2
                                                  i32.const 2
                                                  i32.store offset=912
                                                  local.get 2
                                                  f32.load offset=924
                                                  local.set 32
                                                  local.get 2
                                                  local.get 2
                                                  i32.load offset=928
                                                  local.tee 5
                                                  i32.store offset=924
                                                  local.get 2
                                                  local.get 32
                                                  f32.neg
                                                  f32.store offset=928
                                                  local.get 2
                                                  local.get 2
                                                  f32.load offset=916
                                                  local.get 5
                                                  f32.reinterpret_i32
                                                  f32.mul
                                                  local.get 32
                                                  local.get 2
                                                  f32.load offset=920
                                                  f32.mul
                                                  f32.sub
                                                  f32.neg
                                                  f32.store offset=932
                                                  br 4 (;@19;)
                                                end
                                                local.get 2
                                                i32.const 274
                                                i32.store offset=36
                                                local.get 2
                                                i32.const 43621
                                                i32.store offset=32
                                                i32.const 125039
                                                local.get 2
                                                i32.const 32
                                                i32.add
                                                call $fn_231
                                                unreachable
                                              end
                                              local.get 6
                                              i64.load align=4
                                              local.set 48
                                              local.get 2
                                              i32.const 1
                                              i32.store offset=912
                                              local.get 2
                                              local.get 48
                                              i64.store offset=916 align=4
                                            end
                                            local.get 3
                                            i32.const 16
                                            i32.add
                                            local.set 5
                                            local.get 3
                                            f32.load offset=16
                                            local.get 2
                                            f32.load offset=916
                                            f32.sub
                                            local.tee 32
                                            local.get 32
                                            f32.mul
                                            local.get 3
                                            f32.load offset=20
                                            local.get 2
                                            f32.load offset=920
                                            f32.sub
                                            local.tee 33
                                            local.get 33
                                            f32.mul
                                            f32.add
                                            f32.const 0x1p-8 (;=0.00390625;)
                                            f32.gt
                                            i32.eqz
                                            br_if 3 (;@17;)
                                            local.get 2
                                            local.get 33
                                            f32.store offset=928
                                            local.get 2
                                            local.get 32
                                            f32.store offset=924
                                            local.get 24
                                            call $fn_412
                                            drop
                                            local.get 2
                                            f32.load offset=924
                                            local.set 32
                                            local.get 2
                                            local.get 2
                                            i32.load offset=928
                                            local.tee 10
                                            i32.store offset=924
                                            local.get 2
                                            local.get 32
                                            f32.neg
                                            f32.store offset=928
                                            local.get 2
                                            local.get 2
                                            f32.load offset=916
                                            local.get 10
                                            f32.reinterpret_i32
                                            f32.mul
                                            local.get 32
                                            local.get 2
                                            f32.load offset=920
                                            f32.mul
                                            f32.sub
                                            f32.neg
                                            f32.store offset=932
                                            i32.const 2
                                            local.set 10
                                            br 2 (;@18;)
                                          end
                                          local.get 2
                                          f32.load offset=932
                                          local.get 2
                                          f32.load offset=924
                                          local.get 3
                                          f32.load offset=8
                                          f32.mul
                                          local.get 2
                                          f32.load offset=928
                                          local.get 3
                                          f32.load offset=12
                                          f32.mul
                                          f32.add
                                          f32.add
                                          f32.abs
                                          f32.const 0x1p-4 (;=0.0625;)
                                          f32.gt
                                          i32.eqz
                                          br_if 0 (;@19;)
                                          local.get 2
                                          i32.const 3
                                          i32.store offset=912
                                          local.get 3
                                          i32.const 16
                                          i32.add
                                          local.set 5
                                          br 2 (;@17;)
                                        end
                                        local.get 3
                                        i32.const 16
                                        i32.add
                                        local.set 5
                                        i32.const 3
                                        local.set 10
                                        local.get 2
                                        f32.load offset=932
                                        local.get 2
                                        f32.load offset=924
                                        local.get 3
                                        f32.load offset=16
                                        f32.mul
                                        local.get 2
                                        f32.load offset=928
                                        local.get 3
                                        f32.load offset=20
                                        f32.mul
                                        f32.add
                                        f32.add
                                        f32.abs
                                        f32.const 0x1p-4 (;=0.0625;)
                                        f32.gt
                                        i32.eqz
                                        br_if 1 (;@17;)
                                      end
                                      local.get 2
                                      local.get 10
                                      i32.store offset=912
                                    end
                                    block  ;; label = @17
                                      block  ;; label = @18
                                        local.get 6
                                        local.get 3
                                        local.get 5
                                        call $fn_1007
                                        f32.const 0x1p-8 (;=0.00390625;)
                                        f32.lt
                                        if  ;; label = @19
                                          local.get 3
                                          f32.load
                                          local.get 3
                                          f32.load offset=16
                                          f32.eq
                                          if  ;; label = @20
                                            local.get 3
                                            f32.load offset=4
                                            local.get 3
                                            f32.load offset=20
                                            f32.eq
                                            br_if 3 (;@17;)
                                          end
                                          local.get 2
                                          local.get 2
                                          i32.load offset=572
                                          local.tee 3
                                          local.get 2
                                          i32.load offset=576
                                          i32.const 1
                                          i32.shr_u
                                          i32.ge_s
                                          if (result i32)  ;; label = @20
                                            local.get 3
                                            i32.const 97612893
                                            i32.ge_u
                                            if  ;; label = @21
                                              call $fn_230
                                              local.get 2
                                              i32.load offset=572
                                              local.set 3
                                            end
                                            local.get 2
                                            i64.const 97612893
                                            i64.store offset=952
                                            local.get 2
                                            i32.const 44
                                            i32.store offset=944
                                            local.get 2
                                            i32.const 936
                                            i32.add
                                            local.get 2
                                            i32.const 944
                                            i32.add
                                            local.get 3
                                            i32.const 1
                                            i32.add
                                            f64.const 0x1.8p+0 (;=1.5;)
                                            call $fn_220
                                            local.get 2
                                            i32.load offset=940
                                            local.set 10
                                            local.get 2
                                            i32.load offset=936
                                            local.set 3
                                            block  ;; label = @21
                                              local.get 2
                                              i32.load offset=572
                                              i32.const 44
                                              i32.mul
                                              local.tee 6
                                              i32.eqz
                                              br_if 0 (;@21;)
                                              local.get 6
                                              i32.eqz
                                              br_if 0 (;@21;)
                                              local.get 3
                                              local.get 2
                                              i32.load offset=568
                                              local.get 6
                                              memory.copy
                                            end
                                            local.get 2
                                            i32.load8_u offset=576
                                            i32.const 1
                                            i32.and
                                            if  ;; label = @21
                                              local.get 2
                                              i32.load offset=568
                                              call $free_if_nonzero_208
                                            end
                                            local.get 2
                                            local.get 3
                                            i32.store offset=568
                                            local.get 2
                                            local.get 10
                                            i32.const 44
                                            i32.div_u
                                            i32.const 1
                                            i32.shl
                                            i32.const 1
                                            i32.or
                                            i32.store offset=576
                                            local.get 2
                                            i32.load offset=572
                                          else
                                            local.get 3
                                          end
                                          i32.const 1
                                          i32.add
                                          local.tee 3
                                          i32.store offset=572
                                          local.get 3
                                          i32.eqz
                                          br_if 14 (;@5;)
                                          local.get 2
                                          i32.load offset=568
                                          local.get 3
                                          i32.const 44
                                          i32.mul
                                          i32.add
                                          i32.const 44
                                          i32.sub
                                          i32.const 0
                                          i32.store
                                          i32.const -40
                                          local.set 6
                                          br 1 (;@18;)
                                        end
                                        local.get 2
                                        local.get 2
                                        i32.load offset=572
                                        local.tee 3
                                        local.get 2
                                        i32.load offset=576
                                        i32.const 1
                                        i32.shr_u
                                        i32.ge_s
                                        if (result i32)  ;; label = @19
                                          local.get 3
                                          i32.const 97612893
                                          i32.ge_u
                                          if  ;; label = @20
                                            call $fn_230
                                            local.get 2
                                            i32.load offset=572
                                            local.set 3
                                          end
                                          local.get 2
                                          i64.const 97612893
                                          i64.store offset=952
                                          local.get 2
                                          i32.const 44
                                          i32.store offset=944
                                          local.get 2
                                          i32.const 936
                                          i32.add
                                          local.get 2
                                          i32.const 944
                                          i32.add
                                          local.get 3
                                          i32.const 1
                                          i32.add
                                          f64.const 0x1.8p+0 (;=1.5;)
                                          call $fn_220
                                          local.get 2
                                          i32.load offset=940
                                          local.set 17
                                          local.get 2
                                          i32.load offset=936
                                          local.set 3
                                          block  ;; label = @20
                                            local.get 2
                                            i32.load offset=572
                                            i32.const 44
                                            i32.mul
                                            local.tee 10
                                            i32.eqz
                                            br_if 0 (;@20;)
                                            local.get 10
                                            i32.eqz
                                            br_if 0 (;@20;)
                                            local.get 3
                                            local.get 2
                                            i32.load offset=568
                                            local.get 10
                                            memory.copy
                                          end
                                          local.get 2
                                          i32.load8_u offset=576
                                          i32.const 1
                                          i32.and
                                          if  ;; label = @20
                                            local.get 2
                                            i32.load offset=568
                                            call $free_if_nonzero_208
                                          end
                                          local.get 2
                                          local.get 3
                                          i32.store offset=568
                                          local.get 2
                                          local.get 17
                                          i32.const 44
                                          i32.div_u
                                          i32.const 1
                                          i32.shl
                                          i32.const 1
                                          i32.or
                                          i32.store offset=576
                                          local.get 2
                                          i32.load offset=572
                                        else
                                          local.get 3
                                        end
                                        i32.const 1
                                        i32.add
                                        local.tee 3
                                        i32.store offset=572
                                        local.get 3
                                        i32.eqz
                                        br_if 13 (;@5;)
                                        local.get 3
                                        i32.const 44
                                        i32.mul
                                        local.tee 3
                                        local.get 2
                                        i32.load offset=568
                                        i32.add
                                        i32.const 44
                                        i32.sub
                                        i32.const 1
                                        i32.store
                                        local.get 2
                                        i32.load offset=568
                                        local.get 3
                                        i32.add
                                        i32.const 40
                                        i32.sub
                                        local.get 6
                                        i64.load align=4
                                        i64.store align=4
                                        i32.const -32
                                        local.set 6
                                        local.get 2
                                        i32.load offset=572
                                        local.tee 3
                                        i32.eqz
                                        br_if 13 (;@5;)
                                      end
                                      local.get 2
                                      i32.load offset=568
                                      local.get 3
                                      i32.const 44
                                      i32.mul
                                      i32.add
                                      local.get 6
                                      i32.add
                                      local.get 5
                                      i64.load align=4
                                      i64.store align=4
                                    end
                                    local.get 7
                                    i32.const 1
                                    i32.add
                                    local.tee 7
                                    local.get 2
                                    i32.load offset=780
                                    i32.lt_s
                                    br_if 0 (;@16;)
                                  end
                                  br 1 (;@14;)
                                end
                                local.get 7
                                i32.const 2
                                i32.lt_u
                                br_if 1 (;@13;)
                                local.get 3
                                f32.load offset=4
                                local.set 32
                                local.get 3
                                f32.load
                                local.set 33
                                i32.const 1
                                local.set 6
                                loop  ;; label = @15
                                  block  ;; label = @16
                                    local.get 33
                                    local.get 3
                                    local.get 6
                                    i32.const 3
                                    i32.shl
                                    i32.add
                                    local.tee 5
                                    f32.load
                                    f32.ne
                                    br_if 0 (;@16;)
                                    local.get 32
                                    local.get 5
                                    f32.load offset=4
                                    f32.ne
                                    br_if 0 (;@16;)
                                    local.get 7
                                    local.get 6
                                    i32.const 1
                                    i32.add
                                    local.tee 6
                                    i32.ne
                                    br_if 1 (;@15;)
                                    br 3 (;@13;)
                                  end
                                end
                                local.get 2
                                i32.const 4
                                i32.store offset=604
                                local.get 2
                                local.get 7
                                i32.store offset=596
                                local.get 2
                                local.get 3
                                i32.store offset=592
                                local.get 2
                                local.get 2
                                i32.const 608
                                i32.add
                                local.tee 3
                                i32.store offset=600
                                local.get 2
                                local.get 2
                                i64.load offset=600 align=4
                                i64.store offset=72
                                local.get 2
                                local.get 2
                                i64.load offset=592 align=4
                                i64.store offset=64
                                local.get 8
                                local.get 2
                                i32.const 72
                                i32.add
                                local.get 2
                                i32.const -64
                                i32.sub
                                call $fn_362
                                local.get 2
                                i32.const 912
                                i32.add
                                local.tee 6
                                local.get 31
                                call $fn_1592
                                local.get 6
                                local.get 30
                                call $fn_1592
                                local.get 6
                                local.get 29
                                call $fn_1592
                                local.get 2
                                i64.const 128849018880
                                i64.store offset=764 align=4
                                local.get 2
                                local.get 2
                                i32.const 640
                                i32.add
                                i32.store offset=760
                                i32.const 0
                                local.set 6
                                global.get 0
                                i32.const 80
                                i32.sub
                                local.tee 7
                                global.set 0
                                block  ;; label = @15
                                  local.get 3
                                  f32.load
                                  local.tee 32
                                  local.get 32
                                  f32.sub
                                  local.get 3
                                  f32.load offset=4
                                  f32.mul
                                  local.tee 32
                                  local.get 32
                                  f32.ne
                                  br_if 0 (;@15;)
                                  local.get 3
                                  f32.load offset=8
                                  local.tee 32
                                  local.get 32
                                  f32.sub
                                  local.get 3
                                  f32.load offset=12
                                  f32.mul
                                  local.tee 32
                                  local.get 32
                                  f32.ne
                                  br_if 0 (;@15;)
                                  local.get 3
                                  f32.load offset=16
                                  local.tee 32
                                  local.get 32
                                  f32.sub
                                  local.get 3
                                  f32.load offset=20
                                  f32.mul
                                  local.tee 32
                                  local.get 32
                                  f32.ne
                                  br_if 0 (;@15;)
                                  local.get 3
                                  f32.load offset=24
                                  local.tee 32
                                  local.get 32
                                  f32.sub
                                  local.get 3
                                  f32.load offset=28
                                  f32.mul
                                  local.tee 32
                                  local.get 32
                                  f32.ne
                                  br_if 0 (;@15;)
                                  local.get 3
                                  local.get 7
                                  call $fn_3902
                                  local.tee 3
                                  i32.const 0
                                  i32.le_s
                                  br_if 0 (;@15;)
                                  loop  ;; label = @16
                                    local.get 7
                                    local.get 6
                                    i32.const 24
                                    i32.mul
                                    i32.add
                                    f32.const 0x1p+0 (;=1;)
                                    local.get 9
                                    local.get 28
                                    i32.const 0
                                    call $fn_3360
                                    local.get 6
                                    i32.const 1
                                    i32.add
                                    local.tee 6
                                    local.get 3
                                    i32.ne
                                    br_if 0 (;@16;)
                                  end
                                end
                                local.get 7
                                i32.const 80
                                i32.add
                                global.set 0
                                i32.const 0
                                local.set 7
                                local.get 2
                                i32.load offset=764
                                local.tee 10
                                i32.const 0
                                i32.gt_s
                                if  ;; label = @15
                                  loop  ;; label = @16
                                    local.get 7
                                    local.get 2
                                    i32.load offset=764
                                    i32.ge_s
                                    br_if 11 (;@5;)
                                    block  ;; label = @17
                                      block  ;; label = @18
                                        local.get 2
                                        i32.load offset=760
                                        local.get 7
                                        i32.const 3
                                        i32.shl
                                        i32.add
                                        local.tee 6
                                        i32.const 8
                                        i32.add
                                        local.get 6
                                        local.get 6
                                        i32.const 16
                                        i32.add
                                        call $fn_1007
                                        f32.const 0x1p-8 (;=0.00390625;)
                                        f32.lt
                                        if  ;; label = @19
                                          local.get 6
                                          f32.load
                                          local.get 6
                                          f32.load offset=16
                                          f32.eq
                                          if  ;; label = @20
                                            local.get 6
                                            f32.load offset=4
                                            local.get 6
                                            f32.load offset=20
                                            f32.eq
                                            br_if 3 (;@17;)
                                          end
                                          local.get 2
                                          local.get 2
                                          i32.load offset=572
                                          local.tee 3
                                          local.get 2
                                          i32.load offset=576
                                          i32.const 1
                                          i32.shr_u
                                          i32.ge_s
                                          if (result i32)  ;; label = @20
                                            local.get 3
                                            i32.const 97612893
                                            i32.ge_u
                                            if  ;; label = @21
                                              call $fn_230
                                              local.get 2
                                              i32.load offset=572
                                              local.set 3
                                            end
                                            local.get 2
                                            i64.const 97612893
                                            i64.store offset=952
                                            local.get 2
                                            i32.const 44
                                            i32.store offset=944
                                            local.get 2
                                            i32.const 936
                                            i32.add
                                            local.get 2
                                            i32.const 944
                                            i32.add
                                            local.get 3
                                            i32.const 1
                                            i32.add
                                            f64.const 0x1.8p+0 (;=1.5;)
                                            call $fn_220
                                            local.get 2
                                            i32.load offset=940
                                            local.set 11
                                            local.get 2
                                            i32.load offset=936
                                            local.set 3
                                            block  ;; label = @21
                                              local.get 2
                                              i32.load offset=572
                                              i32.const 44
                                              i32.mul
                                              local.tee 5
                                              i32.eqz
                                              br_if 0 (;@21;)
                                              local.get 5
                                              i32.eqz
                                              br_if 0 (;@21;)
                                              local.get 3
                                              local.get 2
                                              i32.load offset=568
                                              local.get 5
                                              memory.copy
                                            end
                                            local.get 2
                                            i32.load8_u offset=576
                                            i32.const 1
                                            i32.and
                                            if  ;; label = @21
                                              local.get 2
                                              i32.load offset=568
                                              call $free_if_nonzero_208
                                            end
                                            local.get 2
                                            local.get 3
                                            i32.store offset=568
                                            local.get 2
                                            local.get 11
                                            i32.const 44
                                            i32.div_u
                                            i32.const 1
                                            i32.shl
                                            i32.const 1
                                            i32.or
                                            i32.store offset=576
                                            local.get 2
                                            i32.load offset=572
                                          else
                                            local.get 3
                                          end
                                          i32.const 1
                                          i32.add
                                          local.tee 3
                                          i32.store offset=572
                                          local.get 3
                                          i32.eqz
                                          br_if 14 (;@5;)
                                          local.get 2
                                          i32.load offset=568
                                          local.get 3
                                          i32.const 44
                                          i32.mul
                                          i32.add
                                          i32.const 44
                                          i32.sub
                                          i32.const 0
                                          i32.store
                                          i32.const -40
                                          local.set 5
                                          br 1 (;@18;)
                                        end
                                        local.get 2
                                        local.get 2
                                        i32.load offset=572
                                        local.tee 3
                                        local.get 2
                                        i32.load offset=576
                                        i32.const 1
                                        i32.shr_u
                                        i32.ge_s
                                        if (result i32)  ;; label = @19
                                          local.get 3
                                          i32.const 97612893
                                          i32.ge_u
                                          if  ;; label = @20
                                            call $fn_230
                                            local.get 2
                                            i32.load offset=572
                                            local.set 3
                                          end
                                          local.get 2
                                          i64.const 97612893
                                          i64.store offset=952
                                          local.get 2
                                          i32.const 44
                                          i32.store offset=944
                                          local.get 2
                                          i32.const 936
                                          i32.add
                                          local.get 2
                                          i32.const 944
                                          i32.add
                                          local.get 3
                                          i32.const 1
                                          i32.add
                                          f64.const 0x1.8p+0 (;=1.5;)
                                          call $fn_220
                                          local.get 2
                                          i32.load offset=940
                                          local.set 11
                                          local.get 2
                                          i32.load offset=936
                                          local.set 3
                                          block  ;; label = @20
                                            local.get 2
                                            i32.load offset=572
                                            i32.const 44
                                            i32.mul
                                            local.tee 5
                                            i32.eqz
                                            br_if 0 (;@20;)
                                            local.get 5
                                            i32.eqz
                                            br_if 0 (;@20;)
                                            local.get 3
                                            local.get 2
                                            i32.load offset=568
                                            local.get 5
                                            memory.copy
                                          end
                                          local.get 2
                                          i32.load8_u offset=576
                                          i32.const 1
                                          i32.and
                                          if  ;; label = @20
                                            local.get 2
                                            i32.load offset=568
                                            call $free_if_nonzero_208
                                          end
                                          local.get 2
                                          local.get 3
                                          i32.store offset=568
                                          local.get 2
                                          local.get 11
                                          i32.const 44
                                          i32.div_u
                                          i32.const 1
                                          i32.shl
                                          i32.const 1
                                          i32.or
                                          i32.store offset=576
                                          local.get 2
                                          i32.load offset=572
                                        else
                                          local.get 3
                                        end
                                        i32.const 1
                                        i32.add
                                        local.tee 3
                                        i32.store offset=572
                                        local.get 3
                                        i32.eqz
                                        br_if 13 (;@5;)
                                        local.get 3
                                        i32.const 44
                                        i32.mul
                                        local.tee 3
                                        local.get 2
                                        i32.load offset=568
                                        i32.add
                                        i32.const 44
                                        i32.sub
                                        i32.const 1
                                        i32.store
                                        local.get 2
                                        i32.load offset=568
                                        local.get 3
                                        i32.add
                                        i32.const 40
                                        i32.sub
                                        local.get 6
                                        i64.load offset=8 align=4
                                        i64.store align=4
                                        i32.const -32
                                        local.set 5
                                        local.get 2
                                        i32.load offset=572
                                        local.tee 3
                                        i32.eqz
                                        br_if 13 (;@5;)
                                      end
                                      local.get 2
                                      i32.load offset=568
                                      local.get 3
                                      i32.const 44
                                      i32.mul
                                      i32.add
                                      local.get 5
                                      i32.add
                                      local.get 6
                                      i64.load offset=16 align=4
                                      i64.store align=4
                                    end
                                    local.get 7
                                    i32.const 3
                                    i32.add
                                    local.tee 7
                                    local.get 10
                                    i32.lt_s
                                    br_if 0 (;@16;)
                                  end
                                end
                                local.get 2
                                i32.load8_u offset=768
                                i32.const 1
                                i32.and
                                i32.eqz
                                br_if 1 (;@13;)
                                local.get 2
                                i32.load offset=760
                                call $free_if_nonzero_208
                                br 1 (;@13;)
                              end
                              local.get 2
                              i32.load offset=640
                              local.tee 3
                              local.get 25
                              i32.eq
                              br_if 0 (;@13;)
                              local.get 3
                              call $free_if_nonzero_208
                            end
                            local.get 2
                            i32.const 824
                            i32.add
                            local.get 12
                            call $fn_392
                            local.get 2
                            i32.load8_u offset=840
                            br_if 0 (;@12;)
                          end
                        end
                        local.get 2
                        i32.load offset=912
                        i32.const 3
                        i32.ne
                        br_if 3 (;@7;)
                        local.get 2
                        i32.load offset=568
                        local.set 8
                        local.get 2
                        i32.load offset=572
                        local.set 5
                        local.get 2
                        i64.const 0
                        i64.store offset=640
                        local.get 5
                        i32.const 0
                        i32.le_s
                        br_if 3 (;@7;)
                        f32.const 0x0p+0 (;=0;)
                        local.set 37
                        f32.const 0x0p+0 (;=0;)
                        local.set 40
                        f32.const 0x0p+0 (;=0;)
                        local.set 36
                        local.get 5
                        i32.const 3
                        i32.ge_u
                        if  ;; label = @11
                          local.get 8
                          local.get 8
                          i32.load offset=44
                          i32.const 3
                          i32.shl
                          i32.add
                          local.tee 3
                          f32.load offset=48
                          local.get 8
                          local.get 8
                          i32.load
                          i32.const 3
                          i32.shl
                          i32.add
                          local.tee 6
                          f32.load offset=4
                          local.tee 37
                          f32.sub
                          local.set 32
                          local.get 3
                          f32.load offset=52
                          local.get 6
                          f32.load offset=8
                          local.tee 40
                          f32.sub
                          local.set 33
                          local.get 5
                          i32.const 2
                          i32.sub
                          local.set 7
                          i32.const 1
                          local.set 3
                          f32.const 0x0p+0 (;=0;)
                          local.set 41
                          f32.const 0x0p+0 (;=0;)
                          local.set 42
                          loop  ;; label = @12
                            local.get 36
                            local.get 32
                            local.get 8
                            local.get 3
                            i32.const 1
                            i32.add
                            local.tee 6
                            i32.const 44
                            i32.mul
                            i32.add
                            local.tee 10
                            local.get 10
                            i32.load
                            i32.const 3
                            i32.shl
                            i32.add
                            local.tee 10
                            f32.load offset=8
                            local.get 40
                            f32.sub
                            local.tee 35
                            f32.mul
                            local.get 33
                            local.get 10
                            f32.load offset=4
                            local.get 37
                            f32.sub
                            local.tee 34
                            f32.mul
                            f32.sub
                            local.tee 43
                            f32.add
                            local.set 36
                            local.get 41
                            local.get 33
                            local.get 35
                            f32.add
                            local.get 43
                            f32.mul
                            f32.add
                            local.set 41
                            local.get 42
                            local.get 32
                            local.get 34
                            f32.add
                            local.get 43
                            f32.mul
                            f32.add
                            local.set 42
                            local.get 3
                            local.get 7
                            i32.ne
                            local.get 6
                            local.set 3
                            local.get 35
                            local.set 33
                            local.get 34
                            local.set 32
                            br_if 0 (;@12;)
                          end
                          local.get 2
                          local.get 42
                          f32.store offset=640
                          local.get 2
                          local.get 41
                          f32.store offset=644
                        end
                        local.get 36
                        f32.abs
                        f32.const 0x1p-12 (;=0.000244141;)
                        f32.le
                        if  ;; label = @11
                          local.get 5
                          i32.const 1
                          i32.and
                          local.set 10
                          local.get 5
                          i32.const 1
                          i32.eq
                          if  ;; label = @12
                            f32.const 0x0p+0 (;=0;)
                            local.set 32
                            i32.const 0
                            local.set 7
                            f32.const 0x0p+0 (;=0;)
                            local.set 33
                            br 3 (;@9;)
                          end
                          local.get 5
                          i32.const 2147483646
                          i32.and
                          local.set 12
                          f32.const 0x0p+0 (;=0;)
                          local.set 32
                          i32.const 0
                          local.set 7
                          f32.const 0x0p+0 (;=0;)
                          local.set 33
                          i32.const 0
                          local.set 6
                          loop  ;; label = @12
                            local.get 33
                            local.get 8
                            local.get 7
                            i32.const 44
                            i32.mul
                            i32.add
                            local.tee 3
                            local.get 3
                            i32.load
                            i32.const 3
                            i32.shl
                            i32.add
                            local.tee 11
                            f32.load offset=8
                            f32.add
                            local.get 3
                            local.get 3
                            i32.load offset=44
                            i32.const 3
                            i32.shl
                            i32.add
                            local.tee 3
                            f32.load offset=52
                            f32.add
                            local.set 33
                            local.get 32
                            local.get 11
                            f32.load offset=4
                            f32.add
                            local.get 3
                            f32.load offset=48
                            f32.add
                            local.set 32
                            local.get 7
                            i32.const 2
                            i32.add
                            local.set 7
                            local.get 6
                            i32.const 2
                            i32.add
                            local.tee 6
                            local.get 12
                            i32.ne
                            br_if 0 (;@12;)
                          end
                          br 2 (;@9;)
                        end
                        local.get 2
                        i32.const 640
                        i32.add
                        local.tee 3
                        f32.load
                        local.set 32
                        local.get 3
                        f32.const 0x1p+0 (;=1;)
                        local.get 36
                        f32.const 0x1.8p+1 (;=3;)
                        f32.mul
                        f32.div
                        local.tee 33
                        local.get 3
                        f32.load offset=4
                        f32.mul
                        f32.store offset=4
                        local.get 3
                        local.get 33
                        local.get 32
                        f32.mul
                        f32.store
                        local.get 2
                        local.get 40
                        local.get 2
                        f32.load offset=644
                        f32.add
                        local.tee 33
                        f32.store offset=948
                        local.get 2
                        local.get 37
                        local.get 2
                        f32.load offset=640
                        f32.add
                        local.tee 32
                        f32.store offset=944
                        br 2 (;@8;)
                      end
                      call $fn_237
                      unreachable
                    end
                    local.get 10
                    if  ;; label = @9
                      local.get 33
                      local.get 8
                      local.get 7
                      i32.const 44
                      i32.mul
                      i32.add
                      local.tee 3
                      local.get 3
                      i32.load
                      i32.const 3
                      i32.shl
                      i32.add
                      local.tee 3
                      f32.load offset=8
                      f32.add
                      local.set 33
                      local.get 32
                      local.get 3
                      f32.load offset=4
                      f32.add
                      local.set 32
                    end
                    local.get 2
                    local.get 33
                    f32.store offset=612
                    local.get 2
                    local.get 32
                    f32.store offset=608
                    local.get 2
                    i32.const 608
                    i32.add
                    local.tee 3
                    f32.load
                    local.set 32
                    local.get 3
                    f32.const 0x1p+0 (;=1;)
                    local.get 5
                    f32.convert_i32_u
                    f32.div
                    local.tee 33
                    local.get 3
                    f32.load offset=4
                    f32.mul
                    f32.store offset=4
                    local.get 3
                    local.get 33
                    local.get 32
                    f32.mul
                    f32.store
                    local.get 2
                    local.get 2
                    i64.load offset=608
                    local.tee 48
                    i64.store offset=944
                    local.get 48
                    i64.const 32
                    i64.shr_u
                    i32.wrap_i64
                    f32.reinterpret_i32
                    local.set 33
                    local.get 48
                    i32.wrap_i64
                    f32.reinterpret_i32
                    local.set 32
                  end
                  local.get 32
                  local.get 32
                  f32.ne
                  br_if 0 (;@7;)
                  local.get 33
                  local.get 33
                  f32.ne
                  br_if 0 (;@7;)
                  local.get 33
                  local.get 32
                  local.get 32
                  f32.sub
                  f32.mul
                  local.tee 32
                  local.get 32
                  f32.ne
                  br_if 0 (;@7;)
                  block  ;; label = @8
                    local.get 2
                    i32.load offset=572
                    local.tee 5
                    i32.const 0
                    i32.le_s
                    if  ;; label = @9
                      i64.const 0
                      local.set 48
                      i64.const 0
                      local.set 49
                      br 1 (;@8;)
                    end
                    i32.const 0
                    local.set 3
                    i64.const 0
                    local.set 49
                    i64.const 0
                    local.set 48
                    block  ;; label = @9
                      local.get 9
                      i32.const 1
                      i32.eq
                      if  ;; label = @10
                        loop  ;; label = @11
                          local.get 3
                          local.get 2
                          i32.load offset=572
                          local.tee 6
                          i32.ge_s
                          br_if 6 (;@5;)
                          local.get 6
                          local.get 3
                          i32.const 1
                          i32.add
                          local.tee 8
                          i32.const 0
                          local.get 5
                          local.get 8
                          i32.ne
                          select
                          local.tee 9
                          i32.le_s
                          br_if 6 (;@5;)
                          block (result i64)  ;; label = @12
                            local.get 2
                            i32.load offset=568
                            local.tee 6
                            local.get 9
                            i32.const 44
                            i32.mul
                            i32.add
                            local.tee 10
                            i32.load
                            local.tee 12
                            i32.const 0
                            i32.lt_s
                            if  ;; label = @13
                              i64.const 6
                              local.set 50
                              i64.const 12
                              br 1 (;@12;)
                            end
                            local.get 6
                            local.get 3
                            i32.const 44
                            i32.mul
                            i32.add
                            local.tee 3
                            local.get 3
                            i32.load
                            i32.const 3
                            i32.shl
                            i32.add
                            i32.const 4
                            i32.add
                            local.set 6
                            local.get 10
                            i32.const 20
                            i32.add
                            local.set 11
                            local.get 10
                            i32.const 4
                            i32.add
                            local.set 17
                            i32.const 0
                            local.set 7
                            loop  ;; label = @13
                              local.get 17
                              local.get 7
                              i32.const 3
                              i32.shl
                              local.tee 9
                              i32.add
                              local.tee 3
                              f32.load
                              local.set 32
                              local.get 6
                              f32.load
                              local.set 33
                              local.get 9
                              local.get 11
                              i32.add
                              local.tee 9
                              local.get 3
                              f32.load offset=4
                              local.get 6
                              f32.load offset=4
                              f32.sub
                              f32.store offset=4
                              local.get 9
                              local.get 32
                              local.get 33
                              f32.sub
                              f32.store
                              local.get 9
                              call $fn_412
                              drop
                              local.get 9
                              f32.load offset=4
                              local.set 32
                              local.get 9
                              local.get 9
                              f32.load
                              f32.store offset=4
                              local.get 9
                              local.get 32
                              f32.neg
                              f32.store
                              local.get 7
                              local.get 12
                              i32.ne
                              local.get 7
                              i32.const 1
                              i32.add
                              local.set 7
                              local.get 3
                              local.set 6
                              br_if 0 (;@13;)
                            end
                            i64.const 6
                            i64.const 5
                            local.get 10
                            i32.load
                            local.tee 3
                            select
                            local.set 50
                            i64.const 12
                            i64.const 9
                            local.get 3
                            select
                          end
                          local.set 51
                          local.get 49
                          local.get 50
                          i64.add
                          local.set 49
                          local.get 48
                          local.get 51
                          i64.add
                          local.set 48
                          local.get 8
                          local.tee 3
                          local.get 5
                          i32.ne
                          br_if 0 (;@11;)
                          br 2 (;@9;)
                        end
                        unreachable
                      end
                      loop  ;; label = @10
                        local.get 3
                        local.get 2
                        i32.load offset=572
                        local.tee 6
                        i32.ge_s
                        br_if 5 (;@5;)
                        local.get 6
                        i32.const 0
                        local.get 3
                        i32.const 1
                        i32.add
                        local.tee 8
                        local.get 5
                        local.get 8
                        i32.eq
                        local.tee 12
                        select
                        local.tee 9
                        i32.le_s
                        br_if 5 (;@5;)
                        block (result i64)  ;; label = @11
                          local.get 2
                          i32.load offset=568
                          local.tee 6
                          local.get 9
                          i32.const 44
                          i32.mul
                          i32.add
                          local.tee 10
                          i32.load
                          local.tee 11
                          i32.const 0
                          i32.lt_s
                          if  ;; label = @12
                            i64.const 6
                            local.set 50
                            i64.const 12
                            br 1 (;@11;)
                          end
                          local.get 6
                          local.get 3
                          i32.const 44
                          i32.mul
                          i32.add
                          local.tee 3
                          local.get 3
                          i32.load
                          i32.const 3
                          i32.shl
                          i32.add
                          i32.const 4
                          i32.add
                          local.set 6
                          local.get 10
                          i32.const 20
                          i32.add
                          local.set 17
                          local.get 10
                          i32.const 4
                          i32.add
                          local.set 16
                          i32.const 0
                          local.set 7
                          loop  ;; label = @12
                            local.get 16
                            local.get 7
                            i32.const 3
                            i32.shl
                            local.tee 9
                            i32.add
                            local.tee 3
                            f32.load
                            local.set 32
                            local.get 6
                            f32.load
                            local.set 33
                            local.get 9
                            local.get 17
                            i32.add
                            local.tee 9
                            local.get 3
                            f32.load offset=4
                            local.get 6
                            f32.load offset=4
                            f32.sub
                            f32.store offset=4
                            local.get 9
                            local.get 32
                            local.get 33
                            f32.sub
                            f32.store
                            local.get 9
                            call $fn_412
                            drop
                            local.get 9
                            f32.load
                            local.set 32
                            local.get 9
                            local.get 9
                            f32.load offset=4
                            f32.store
                            local.get 9
                            local.get 32
                            f32.neg
                            f32.store offset=4
                            local.get 7
                            local.get 11
                            i32.eq
                            local.get 7
                            i32.const 1
                            i32.add
                            local.set 7
                            local.get 3
                            local.set 6
                            i32.eqz
                            br_if 0 (;@12;)
                          end
                          i64.const 6
                          i64.const 5
                          local.get 10
                          i32.load
                          local.tee 3
                          select
                          local.set 50
                          i64.const 12
                          i64.const 9
                          local.get 3
                          select
                        end
                        local.set 51
                        local.get 49
                        local.get 50
                        i64.add
                        local.set 49
                        local.get 48
                        local.get 51
                        i64.add
                        local.set 48
                        local.get 8
                        local.set 3
                        local.get 12
                        i32.eqz
                        br_if 0 (;@10;)
                      end
                    end
                    i32.const 0
                    local.set 3
                    loop  ;; label = @9
                      local.get 3
                      local.get 2
                      i32.load offset=572
                      local.tee 8
                      i32.ge_s
                      br_if 4 (;@5;)
                      local.get 8
                      i32.const 0
                      local.get 3
                      i32.const 1
                      i32.add
                      local.tee 6
                      local.get 5
                      local.get 6
                      i32.eq
                      local.tee 9
                      select
                      local.tee 7
                      i32.le_s
                      br_if 4 (;@5;)
                      local.get 2
                      i32.load offset=568
                      local.tee 8
                      local.get 3
                      i32.const 44
                      i32.mul
                      i32.add
                      local.tee 3
                      local.get 3
                      i32.load
                      i32.const 3
                      i32.shl
                      i32.add
                      local.tee 10
                      f32.load offset=20
                      local.set 32
                      local.get 8
                      local.get 7
                      i32.const 44
                      i32.mul
                      i32.add
                      local.tee 3
                      local.get 3
                      f32.load offset=24
                      local.get 10
                      f32.load offset=24
                      f32.add
                      f32.store offset=40
                      local.get 3
                      local.get 32
                      local.get 3
                      f32.load offset=20
                      f32.add
                      f32.store offset=36
                      local.get 3
                      i32.const 36
                      i32.add
                      call $fn_412
                      drop
                      local.get 48
                      i64.const 6
                      i64.add
                      local.set 48
                      local.get 49
                      i64.const 4
                      i64.add
                      local.set 49
                      local.get 6
                      local.set 3
                      local.get 9
                      i32.eqz
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 49
                  i64.const 2147483647
                  i64.gt_s
                  br_if 0 (;@7;)
                  local.get 48
                  i64.const 2147483648
                  i64.lt_s
                  br_if 1 (;@6;)
                end
                i32.const 4
                local.set 7
                br 3 (;@3;)
              end
              local.get 2
              i32.const 0
              i32.store offset=936
              local.get 2
              local.get 1
              local.get 26
              local.get 49
              i32.wrap_i64
              local.get 2
              i32.const 936
              i32.add
              local.get 2
              i32.const 816
              i32.add
              local.get 1
              i32.load
              i32.load offset=12
              call_indirect (type 10)
              i32.store offset=808
              local.get 2
              i32.load offset=808
              i32.eqz
              if  ;; label = @6
                i32.const 116476
                i32.const 0
                call $fn_231
                i32.const 1
                local.set 7
                br 2 (;@4;)
              end
              local.get 2
              i32.const 0
              i32.store offset=800
              block (result i32)  ;; label = @6
                local.get 1
                local.get 48
                i32.wrap_i64
                local.get 2
                i32.const 800
                i32.add
                local.get 2
                i32.const 792
                i32.add
                local.get 1
                i32.load
                i32.load offset=16
                call_indirect (type 8)
                local.tee 12
                i32.eqz
                if  ;; label = @7
                  i32.const 116524
                  i32.const 0
                  call $fn_231
                  i32.const 1
                  br 1 (;@6;)
                end
                local.get 2
                i64.const 34359738368
                i64.store offset=880 align=4
                local.get 2
                local.get 2
                i32.const 844
                i32.add
                i32.store offset=876
                block  ;; label = @7
                  local.get 0
                  i32.load8_u offset=124
                  local.tee 7
                  i32.const 1
                  i32.eq
                  if  ;; label = @8
                    local.get 4
                    i32.load offset=60
                    local.set 13
                    local.get 4
                    i32.load offset=56
                    local.set 14
                    local.get 4
                    i32.load offset=52
                    local.set 15
                    local.get 4
                    i32.load offset=48
                    local.set 6
                    i32.const 0
                    local.set 3
                    local.get 2
                    i32.load offset=876
                    local.set 4
                    br 1 (;@7;)
                  end
                  local.get 4
                  i32.const 48
                  i32.add
                  call $fn_449
                  local.set 6
                  local.get 2
                  i32.load offset=880
                  local.tee 3
                  local.get 2
                  i32.load offset=884
                  i32.const 1
                  i32.shr_u
                  i32.lt_s
                  if  ;; label = @8
                    local.get 2
                    i32.load offset=876
                    local.set 4
                    br 1 (;@7;)
                  end
                  local.get 3
                  i32.const 536870911
                  i32.ge_u
                  if  ;; label = @8
                    call $fn_230
                    local.get 2
                    i32.load offset=880
                    local.set 3
                  end
                  local.get 2
                  i64.const 536870911
                  i64.store offset=648
                  local.get 2
                  i32.const 8
                  i32.store offset=640
                  local.get 2
                  i32.const 608
                  i32.add
                  local.get 2
                  i32.const 640
                  i32.add
                  local.get 3
                  i32.const 1
                  i32.add
                  f64.const 0x1.8p+0 (;=1.5;)
                  call $fn_220
                  local.get 2
                  i32.load offset=612
                  local.set 8
                  local.get 2
                  i32.load offset=608
                  local.set 4
                  block  ;; label = @8
                    local.get 2
                    i32.load offset=880
                    i32.const 3
                    i32.shl
                    local.tee 3
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 3
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 4
                    local.get 2
                    i32.load offset=876
                    local.get 3
                    memory.copy
                  end
                  local.get 2
                  i32.load8_u offset=884
                  i32.const 1
                  i32.and
                  if  ;; label = @8
                    local.get 2
                    i32.load offset=876
                    call $free_if_nonzero_208
                  end
                  local.get 2
                  local.get 4
                  i32.store offset=876
                  local.get 2
                  local.get 8
                  i32.const 2
                  i32.shr_u
                  i32.const 1
                  i32.or
                  i32.store offset=884
                  local.get 2
                  i32.load offset=880
                  local.set 3
                end
                local.get 2
                local.get 3
                i32.const 1
                i32.add
                local.tee 5
                i32.store offset=880
                local.get 4
                local.get 3
                i32.const 3
                i32.shl
                i32.add
                local.tee 9
                i64.const 0
                i64.store align=4
                local.get 2
                i32.load offset=572
                local.tee 17
                i32.const 0
                i32.gt_s
                if  ;; label = @7
                  local.get 9
                  i32.const 4
                  i32.add
                  local.set 10
                  i32.const 0
                  local.set 3
                  loop  ;; label = @8
                    local.get 3
                    local.get 2
                    i32.load offset=572
                    local.tee 4
                    i32.ge_s
                    br_if 3 (;@5;)
                    local.get 4
                    local.get 3
                    i32.const 1
                    i32.add
                    local.tee 8
                    i32.const 0
                    local.get 8
                    local.get 17
                    i32.ne
                    select
                    local.tee 5
                    i32.le_s
                    br_if 3 (;@5;)
                    local.get 2
                    i32.load offset=568
                    local.tee 4
                    local.get 3
                    i32.const 44
                    i32.mul
                    i32.add
                    local.set 11
                    local.get 9
                    i32.load
                    i32.const 10
                    i32.const 9
                    local.get 4
                    local.get 5
                    i32.const 44
                    i32.mul
                    i32.add
                    local.tee 3
                    i32.load
                    select
                    i32.add
                    i32.const 65537
                    i32.ge_s
                    if  ;; label = @9
                      local.get 10
                      i32.load
                      i32.const 1
                      i32.shl
                      block  ;; label = @10
                        local.get 2
                        i32.load offset=880
                        local.tee 5
                        local.get 2
                        i32.load offset=884
                        i32.const 1
                        i32.shr_u
                        i32.lt_s
                        if  ;; label = @11
                          local.get 2
                          i32.load offset=876
                          local.set 4
                          br 1 (;@10;)
                        end
                        local.get 5
                        i32.const 536870911
                        i32.ge_u
                        if  ;; label = @11
                          call $fn_230
                          local.get 2
                          i32.load offset=880
                          local.set 5
                        end
                        local.get 2
                        i64.const 536870911
                        i64.store offset=648
                        local.get 2
                        i32.const 8
                        i32.store offset=640
                        local.get 2
                        i32.const 608
                        i32.add
                        local.get 2
                        i32.const 640
                        i32.add
                        local.get 5
                        i32.const 1
                        i32.add
                        f64.const 0x1.8p+0 (;=1.5;)
                        call $fn_220
                        local.get 2
                        i32.load offset=612
                        local.set 5
                        local.get 2
                        i32.load offset=608
                        local.set 4
                        block  ;; label = @11
                          local.get 2
                          i32.load offset=880
                          i32.const 3
                          i32.shl
                          local.tee 9
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 9
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 4
                          local.get 2
                          i32.load offset=876
                          local.get 9
                          memory.copy
                        end
                        local.get 2
                        i32.load8_u offset=884
                        i32.const 1
                        i32.and
                        if  ;; label = @11
                          local.get 2
                          i32.load offset=876
                          call $free_if_nonzero_208
                        end
                        local.get 2
                        local.get 4
                        i32.store offset=876
                        local.get 2
                        local.get 5
                        i32.const 2
                        i32.shr_u
                        i32.const 1
                        i32.or
                        i32.store offset=884
                        local.get 2
                        i32.load offset=880
                        local.set 5
                      end
                      local.get 12
                      i32.add
                      local.set 12
                      local.get 2
                      local.get 5
                      i32.const 1
                      i32.add
                      i32.store offset=880
                      local.get 4
                      local.get 5
                      i32.const 3
                      i32.shl
                      i32.add
                      local.tee 9
                      i64.const 0
                      i64.store align=4
                      local.get 9
                      i32.const 4
                      i32.add
                      local.set 10
                    end
                    local.get 11
                    i32.const 4
                    i32.add
                    local.tee 16
                    local.get 11
                    i32.load
                    i32.const 3
                    i32.shl
                    i32.add
                    local.tee 4
                    i32.load
                    local.set 5
                    local.get 4
                    i32.load offset=4
                    local.set 18
                    local.get 2
                    local.get 2
                    i32.load offset=808
                    local.tee 4
                    i32.const 8
                    i32.add
                    i32.store offset=808
                    local.get 4
                    local.get 18
                    i32.store offset=4 align=1
                    local.get 4
                    local.get 5
                    i32.store align=1
                    local.get 2
                    local.get 2
                    i32.load offset=808
                    local.tee 4
                    i32.const 4
                    i32.add
                    i32.store offset=808
                    local.get 4
                    local.get 6
                    i32.store align=1
                    local.get 7
                    if  ;; label = @9
                      local.get 2
                      local.get 2
                      i32.load offset=808
                      local.tee 4
                      i32.const 4
                      i32.add
                      i32.store offset=808
                      local.get 4
                      local.get 15
                      i32.store align=1
                      local.get 2
                      local.get 2
                      i32.load offset=808
                      local.tee 4
                      i32.const 4
                      i32.add
                      i32.store offset=808
                      local.get 4
                      local.get 14
                      i32.store align=1
                      local.get 2
                      local.get 2
                      i32.load offset=808
                      local.tee 4
                      i32.const 4
                      i32.add
                      i32.store offset=808
                      local.get 4
                      local.get 13
                      i32.store align=1
                    end
                    local.get 2
                    local.get 2
                    i32.load offset=808
                    local.tee 4
                    i32.const 8
                    i32.add
                    i32.store offset=808
                    local.get 4
                    i64.const 0
                    i64.store align=1
                    local.get 2
                    i32.load offset=808
                    local.tee 4
                    i64.const -4647714812233515008
                    i64.store align=1
                    local.get 11
                    local.get 11
                    i32.load
                    i32.const 3
                    i32.shl
                    i32.add
                    local.tee 23
                    f32.load offset=20
                    local.set 33
                    local.get 23
                    f32.load offset=24
                    local.set 32
                    local.get 4
                    local.get 6
                    i32.store offset=16 align=1
                    local.get 4
                    local.get 32
                    local.get 18
                    f32.reinterpret_i32
                    local.tee 32
                    f32.add
                    f32.store offset=12 align=1
                    local.get 4
                    local.get 33
                    local.get 5
                    f32.reinterpret_i32
                    local.tee 33
                    f32.add
                    f32.store offset=8 align=1
                    local.get 7
                    if (result i32)  ;; label = @9
                      local.get 4
                      local.get 13
                      i32.store offset=28 align=1
                      local.get 4
                      local.get 14
                      i32.store offset=24 align=1
                      local.get 4
                      local.get 15
                      i32.store offset=20 align=1
                      local.get 4
                      i32.const 32
                      i32.add
                    else
                      local.get 4
                      i32.const 20
                      i32.add
                    end
                    local.tee 5
                    i64.const -4647714812233515008
                    i64.store offset=8 align=1
                    local.get 5
                    i64.const -4647714815446351872
                    i64.store align=1
                    local.get 3
                    f32.load offset=36
                    local.set 35
                    local.get 3
                    f32.load offset=40
                    local.set 34
                    local.get 5
                    local.get 6
                    i32.store offset=24 align=1
                    local.get 5
                    local.get 34
                    local.get 32
                    f32.add
                    f32.store offset=20 align=1
                    local.get 5
                    local.get 35
                    local.get 33
                    f32.add
                    f32.store offset=16 align=1
                    block  ;; label = @9
                      local.get 7
                      i32.eqz
                      if  ;; label = @10
                        local.get 5
                        i32.const 28
                        i32.add
                        local.set 4
                        br 1 (;@9;)
                      end
                      local.get 5
                      local.get 14
                      i32.store offset=32 align=1
                      local.get 5
                      local.get 15
                      i32.store offset=28 align=1
                      local.get 2
                      local.get 5
                      i32.const 40
                      i32.add
                      local.tee 4
                      i32.store offset=808
                      local.get 5
                      local.get 13
                      i32.store offset=36 align=1
                    end
                    local.get 4
                    i64.const -4647714812233515008
                    i64.store offset=8 align=1
                    local.get 4
                    i64.const -4647714815446351872
                    i64.store align=1
                    local.get 3
                    f32.load offset=20
                    local.set 35
                    local.get 3
                    f32.load offset=24
                    local.set 34
                    local.get 4
                    local.get 6
                    i32.store offset=24 align=1
                    local.get 4
                    local.get 34
                    local.get 32
                    f32.add
                    f32.store offset=20 align=1
                    local.get 4
                    local.get 35
                    local.get 33
                    f32.add
                    f32.store offset=16 align=1
                    local.get 7
                    if (result i32)  ;; label = @9
                      local.get 4
                      local.get 13
                      i32.store offset=36 align=1
                      local.get 4
                      local.get 14
                      i32.store offset=32 align=1
                      local.get 4
                      local.get 15
                      i32.store offset=28 align=1
                      local.get 4
                      i32.const 40
                      i32.add
                    else
                      local.get 4
                      i32.const 28
                      i32.add
                    end
                    local.tee 4
                    i64.const -4647714815446351872
                    i64.store align=1
                    local.get 2
                    local.get 4
                    i32.const 16
                    i32.add
                    i32.store offset=808
                    local.get 4
                    i64.const -4647714812233515008
                    i64.store offset=8 align=1
                    local.get 12
                    local.get 10
                    i32.load
                    local.tee 18
                    i32.const 1
                    i32.shl
                    i32.add
                    local.tee 4
                    local.get 9
                    i32.load
                    local.tee 5
                    i32.store16
                    local.get 4
                    local.get 5
                    i32.const 2
                    i32.add
                    local.tee 23
                    i32.store16 offset=10
                    local.get 4
                    local.get 5
                    i32.const 3
                    i32.add
                    i32.store16 offset=8
                    local.get 4
                    local.get 5
                    i32.store16 offset=6
                    local.get 4
                    local.get 5
                    i32.const 1
                    i32.add
                    i32.store16 offset=4
                    local.get 4
                    local.get 23
                    i32.store16 offset=2
                    local.get 9
                    local.get 5
                    i32.const 4
                    i32.add
                    i32.store
                    local.get 10
                    local.get 18
                    i32.const 6
                    i32.add
                    i32.store
                    block  ;; label = @9
                      local.get 3
                      i32.load
                      i32.eqz
                      if  ;; label = @10
                        local.get 2
                        local.get 16
                        local.get 11
                        i32.load
                        i32.const 3
                        i32.shl
                        i32.add
                        i64.load align=4
                        i64.store offset=640
                        local.get 2
                        local.get 3
                        i64.load offset=4 align=4
                        i64.store offset=608
                        local.get 2
                        i32.const 944
                        i32.add
                        local.get 2
                        i32.const 640
                        i32.add
                        local.get 2
                        i32.const 608
                        i32.add
                        call $fn_1913
                        local.get 2
                        i64.load offset=944
                        local.set 48
                        local.get 2
                        i32.load offset=808
                        local.tee 4
                        local.get 6
                        i32.store offset=8 align=1
                        local.get 4
                        local.get 48
                        i64.store align=1
                        f32.sqrt
                        local.set 32
                        local.get 7
                        if (result i32)  ;; label = @11
                          local.get 2
                          local.get 4
                          i32.const 16
                          i32.add
                          i32.store offset=808
                          local.get 4
                          local.get 13
                          i32.store offset=20 align=1
                          local.get 4
                          local.get 14
                          i32.store offset=16 align=1
                          local.get 4
                          local.get 15
                          i32.store offset=12 align=1
                          local.get 4
                          i32.const 24
                          i32.add
                        else
                          local.get 4
                          i32.const 12
                          i32.add
                        end
                        local.tee 5
                        i64.const -4647714812233515008
                        i64.store offset=8 align=1
                        local.get 5
                        local.get 32
                        f32.store offset=4 align=1
                        local.get 5
                        i32.const 0
                        i32.store align=1
                        local.get 2
                        i64.load offset=640
                        local.set 48
                        local.get 5
                        local.get 6
                        i32.store offset=24 align=1
                        local.get 5
                        local.get 48
                        i64.store offset=16 align=1
                        local.get 48
                        i64.const 32
                        i64.shr_u
                        i32.wrap_i64
                        local.get 48
                        i32.wrap_i64
                        local.set 16
                        block  ;; label = @11
                          local.get 7
                          i32.eqz
                          if  ;; label = @12
                            local.get 5
                            i32.const 28
                            i32.add
                            local.set 4
                            br 1 (;@11;)
                          end
                          local.get 5
                          local.get 14
                          i32.store offset=32 align=1
                          local.get 5
                          local.get 15
                          i32.store offset=28 align=1
                          local.get 2
                          local.get 5
                          i32.const 40
                          i32.add
                          local.tee 4
                          i32.store offset=808
                          local.get 5
                          local.get 13
                          i32.store offset=36 align=1
                        end
                        f32.reinterpret_i32
                        local.set 32
                        local.get 16
                        f32.reinterpret_i32
                        local.set 33
                        local.get 4
                        i64.const -4647714812233515008
                        i64.store offset=8 align=1
                        local.get 4
                        i64.const 0
                        i64.store align=1
                        local.get 2
                        i64.load offset=608
                        local.set 48
                        local.get 4
                        local.get 6
                        i32.store offset=24 align=1
                        local.get 4
                        local.get 48
                        i64.store offset=16 align=1
                        local.get 48
                        i64.const 32
                        i64.shr_u
                        i32.wrap_i64
                        f32.reinterpret_i32
                        local.set 35
                        local.get 48
                        i32.wrap_i64
                        f32.reinterpret_i32
                        local.set 34
                        local.get 7
                        if (result i32)  ;; label = @11
                          local.get 4
                          local.get 13
                          i32.store offset=36 align=1
                          local.get 4
                          local.get 14
                          i32.store offset=32 align=1
                          local.get 4
                          local.get 15
                          i32.store offset=28 align=1
                          local.get 4
                          i32.const 40
                          i32.add
                        else
                          local.get 4
                          i32.const 28
                          i32.add
                        end
                        local.tee 5
                        i64.const -4647714812233515008
                        i64.store offset=8 align=1
                        local.get 5
                        i64.const 0
                        i64.store align=1
                        local.get 3
                        f32.load offset=20
                        local.set 36
                        local.get 3
                        f32.load offset=24
                        local.set 37
                        local.get 5
                        local.get 6
                        i32.store offset=24 align=1
                        local.get 5
                        local.get 37
                        local.get 32
                        f32.add
                        f32.store offset=20 align=1
                        local.get 5
                        local.get 36
                        local.get 33
                        f32.add
                        f32.store offset=16 align=1
                        block  ;; label = @11
                          local.get 7
                          i32.eqz
                          if  ;; label = @12
                            local.get 5
                            i32.const 28
                            i32.add
                            local.set 4
                            br 1 (;@11;)
                          end
                          local.get 5
                          local.get 14
                          i32.store offset=32 align=1
                          local.get 5
                          local.get 15
                          i32.store offset=28 align=1
                          local.get 2
                          local.get 5
                          i32.const 40
                          i32.add
                          local.tee 4
                          i32.store offset=808
                          local.get 5
                          local.get 13
                          i32.store offset=36 align=1
                        end
                        local.get 4
                        i64.const -4647714812233515008
                        i64.store offset=8 align=1
                        local.get 4
                        i64.const -4647714815446351872
                        i64.store align=1
                        local.get 3
                        f32.load offset=20
                        local.set 32
                        local.get 3
                        f32.load offset=24
                        local.set 33
                        local.get 4
                        local.get 6
                        i32.store offset=24 align=1
                        local.get 4
                        local.get 33
                        local.get 35
                        f32.add
                        f32.store offset=20 align=1
                        local.get 4
                        local.get 32
                        local.get 34
                        f32.add
                        f32.store offset=16 align=1
                        local.get 7
                        if (result i32)  ;; label = @11
                          local.get 4
                          local.get 13
                          i32.store offset=36 align=1
                          local.get 4
                          local.get 14
                          i32.store offset=32 align=1
                          local.get 4
                          local.get 15
                          i32.store offset=28 align=1
                          local.get 4
                          i32.const 40
                          i32.add
                        else
                          local.get 4
                          i32.const 28
                          i32.add
                        end
                        local.tee 3
                        i64.const -4647714815446351872
                        i64.store align=1
                        local.get 2
                        local.get 3
                        i32.const 16
                        i32.add
                        i32.store offset=808
                        local.get 3
                        i64.const -4647714812233515008
                        i64.store offset=8 align=1
                        local.get 12
                        local.get 10
                        i32.load
                        local.tee 5
                        i32.const 1
                        i32.shl
                        i32.add
                        local.tee 3
                        local.get 9
                        i32.load
                        local.tee 4
                        i32.const 3
                        i32.add
                        local.tee 16
                        i32.store16
                        local.get 3
                        local.get 4
                        i32.const 2
                        i32.add
                        local.tee 11
                        i32.store16 offset=10
                        local.get 3
                        local.get 16
                        i32.store16 offset=8
                        local.get 3
                        local.get 4
                        i32.const 4
                        i32.add
                        i32.store16 offset=6
                        local.get 3
                        local.get 11
                        i32.store16 offset=4
                        local.get 3
                        local.get 4
                        i32.const 1
                        i32.add
                        local.tee 16
                        i32.store16 offset=2
                        local.get 10
                        local.get 5
                        i32.const 6
                        i32.add
                        local.tee 3
                        i32.store
                        local.get 17
                        i32.const 3
                        i32.ge_u
                        if  ;; label = @11
                          local.get 12
                          local.get 3
                          i32.const 1
                          i32.shl
                          i32.add
                          local.tee 3
                          local.get 4
                          i32.store16
                          local.get 3
                          local.get 16
                          i32.store16 offset=4
                          local.get 3
                          local.get 11
                          i32.store16 offset=2
                          local.get 10
                          local.get 5
                          i32.const 9
                          i32.add
                          i32.store
                        end
                        local.get 9
                        local.get 4
                        i32.const 5
                        i32.add
                        i32.store
                        br 1 (;@9;)
                      end
                      local.get 2
                      local.get 16
                      local.get 11
                      i32.load
                      i32.const 3
                      i32.shl
                      i32.add
                      i64.load align=4
                      local.tee 48
                      i64.store offset=608
                      local.get 2
                      local.get 3
                      i64.load offset=4 align=4
                      i64.store offset=616
                      local.get 2
                      local.get 3
                      i64.load offset=12 align=4
                      local.tee 49
                      i64.store offset=624
                      local.get 3
                      f32.load offset=32
                      local.set 40
                      local.get 3
                      f32.load offset=28
                      local.get 3
                      f32.load offset=20
                      local.get 3
                      f32.load offset=24
                      local.set 43
                      local.get 2
                      local.get 49
                      i64.store offset=672
                      local.get 20
                      local.get 48
                      i64.store
                      local.get 2
                      local.get 2
                      i64.load offset=944
                      i64.store offset=640
                      local.get 3
                      f32.load offset=20
                      local.set 32
                      local.get 2
                      local.get 3
                      f32.load offset=24
                      local.get 48
                      i64.const 32
                      i64.shr_u
                      i32.wrap_i64
                      f32.reinterpret_i32
                      local.tee 44
                      f32.add
                      f32.store offset=692
                      local.get 2
                      local.get 32
                      local.get 48
                      i32.wrap_i64
                      f32.reinterpret_i32
                      local.tee 45
                      f32.add
                      f32.store offset=688
                      local.get 3
                      f32.load offset=28
                      local.set 32
                      local.get 2
                      local.get 3
                      f32.load offset=32
                      local.get 49
                      i64.const 32
                      i64.shr_u
                      i32.wrap_i64
                      f32.reinterpret_i32
                      local.tee 46
                      f32.add
                      f32.store offset=708
                      local.get 2
                      local.get 32
                      local.get 49
                      i32.wrap_i64
                      f32.reinterpret_i32
                      local.tee 47
                      f32.add
                      f32.store offset=704
                      local.get 2
                      local.get 3
                      f32.load offset=20
                      local.get 3
                      f32.load offset=28
                      f32.add
                      f32.store offset=824
                      local.get 2
                      local.get 3
                      f32.load offset=24
                      local.get 3
                      f32.load offset=32
                      f32.add
                      f32.store offset=828
                      local.get 2
                      i32.const 824
                      i32.add
                      call $fn_412
                      drop
                      local.get 2
                      local.get 2
                      f32.load offset=620
                      local.get 2
                      f32.load offset=828
                      f32.add
                      f32.store offset=724
                      local.get 2
                      local.get 2
                      f32.load offset=616
                      local.get 2
                      f32.load offset=824
                      f32.add
                      f32.store offset=720
                      local.get 2
                      i32.const 912
                      i32.add
                      local.get 2
                      i32.const 608
                      i32.add
                      call $fn_5269
                      local.get 2
                      f32.load offset=932
                      local.set 32
                      local.get 2
                      f32.load offset=924
                      local.set 33
                      local.get 2
                      f32.load offset=928
                      local.set 35
                      local.get 19
                      local.get 2
                      f32.load offset=920
                      local.tee 34
                      local.get 2
                      f32.load offset=912
                      local.tee 36
                      local.get 2
                      f32.load offset=640
                      f32.mul
                      local.get 2
                      f32.load offset=916
                      local.tee 37
                      local.get 2
                      f32.load offset=644
                      local.tee 38
                      f32.mul
                      f32.add
                      f32.add
                      f32.store
                      local.get 19
                      local.get 32
                      local.get 35
                      local.get 38
                      f32.mul
                      local.get 33
                      local.get 2
                      f32.load offset=640
                      f32.mul
                      f32.add
                      f32.add
                      f32.store offset=4
                      local.get 2
                      local.get 34
                      local.get 36
                      local.get 20
                      f32.load
                      local.tee 38
                      f32.mul
                      local.get 37
                      local.get 2
                      f32.load offset=660
                      local.tee 39
                      f32.mul
                      f32.add
                      f32.add
                      f32.store offset=664
                      local.get 2
                      local.get 32
                      local.get 35
                      local.get 39
                      f32.mul
                      local.get 33
                      local.get 38
                      f32.mul
                      f32.add
                      f32.add
                      f32.store offset=668
                      local.get 2
                      local.get 34
                      local.get 36
                      local.get 2
                      f32.load offset=672
                      local.tee 38
                      f32.mul
                      local.get 37
                      local.get 2
                      f32.load offset=676
                      local.tee 39
                      f32.mul
                      f32.add
                      f32.add
                      f32.store offset=680
                      local.get 2
                      local.get 32
                      local.get 35
                      local.get 39
                      f32.mul
                      local.get 33
                      local.get 38
                      f32.mul
                      f32.add
                      f32.add
                      f32.store offset=684
                      local.get 2
                      local.get 34
                      local.get 36
                      local.get 2
                      f32.load offset=688
                      local.tee 38
                      f32.mul
                      local.get 37
                      local.get 2
                      f32.load offset=692
                      local.tee 39
                      f32.mul
                      f32.add
                      f32.add
                      f32.store offset=696
                      local.get 2
                      local.get 32
                      local.get 35
                      local.get 39
                      f32.mul
                      local.get 33
                      local.get 38
                      f32.mul
                      f32.add
                      f32.add
                      f32.store offset=700
                      local.get 2
                      local.get 34
                      local.get 36
                      local.get 2
                      f32.load offset=704
                      local.tee 38
                      f32.mul
                      local.get 37
                      local.get 2
                      f32.load offset=708
                      local.tee 39
                      f32.mul
                      f32.add
                      f32.add
                      f32.store offset=712
                      local.get 2
                      local.get 32
                      local.get 35
                      local.get 39
                      f32.mul
                      local.get 33
                      local.get 38
                      f32.mul
                      f32.add
                      f32.add
                      f32.store offset=716
                      local.get 2
                      local.get 34
                      local.get 36
                      local.get 2
                      f32.load offset=720
                      f32.mul
                      local.get 37
                      local.get 2
                      f32.load offset=724
                      local.tee 34
                      f32.mul
                      f32.add
                      f32.add
                      f32.store offset=728
                      local.get 2
                      local.get 32
                      local.get 35
                      local.get 34
                      f32.mul
                      local.get 33
                      local.get 2
                      f32.load offset=720
                      f32.mul
                      f32.add
                      f32.add
                      f32.store offset=732
                      local.get 2
                      i64.load offset=640
                      local.set 48
                      local.get 2
                      i32.load offset=808
                      local.tee 4
                      local.get 6
                      i32.store offset=8 align=1
                      local.get 4
                      local.get 48
                      i64.store align=1
                      local.get 45
                      f32.mul
                      local.get 43
                      local.get 44
                      f32.mul
                      f32.add
                      local.set 32
                      local.get 47
                      f32.mul
                      local.get 40
                      local.get 46
                      f32.mul
                      f32.add
                      local.set 33
                      local.get 7
                      if (result i32)  ;; label = @10
                        local.get 4
                        local.get 13
                        i32.store offset=20 align=1
                        local.get 4
                        local.get 14
                        i32.store offset=16 align=1
                        local.get 4
                        local.get 15
                        i32.store offset=12 align=1
                        local.get 4
                        i32.const 24
                        i32.add
                      else
                        local.get 4
                        i32.const 12
                        i32.add
                      end
                      local.tee 5
                      local.get 2
                      i64.load offset=648
                      i64.store align=1
                      local.get 5
                      local.get 32
                      local.get 3
                      f32.load offset=20
                      local.get 2
                      f32.load offset=944
                      local.tee 35
                      f32.mul
                      local.get 3
                      f32.load offset=24
                      local.get 2
                      f32.load offset=948
                      local.tee 34
                      f32.mul
                      f32.add
                      f32.sub
                      f32.store offset=8 align=1
                      local.get 5
                      local.get 33
                      local.get 35
                      local.get 3
                      f32.load offset=28
                      f32.mul
                      local.get 34
                      local.get 3
                      f32.load offset=32
                      f32.mul
                      f32.add
                      f32.sub
                      f32.store offset=12 align=1
                      local.get 2
                      i64.load offset=656
                      local.set 48
                      local.get 5
                      local.get 6
                      i32.store offset=24 align=1
                      local.get 5
                      local.get 48
                      i64.store offset=16 align=1
                      block  ;; label = @10
                        local.get 7
                        i32.eqz
                        if  ;; label = @11
                          local.get 5
                          i32.const 28
                          i32.add
                          local.set 4
                          br 1 (;@10;)
                        end
                        local.get 5
                        local.get 14
                        i32.store offset=32 align=1
                        local.get 5
                        local.get 15
                        i32.store offset=28 align=1
                        local.get 2
                        local.get 5
                        i32.const 40
                        i32.add
                        local.tee 4
                        i32.store offset=808
                        local.get 5
                        local.get 13
                        i32.store offset=36 align=1
                      end
                      local.get 2
                      i64.load offset=664
                      local.set 48
                      local.get 4
                      i32.const 0
                      i32.store offset=8 align=1
                      local.get 4
                      local.get 48
                      i64.store align=1
                      local.get 4
                      local.get 33
                      local.get 3
                      f32.load offset=28
                      local.get 2
                      f32.load offset=608
                      f32.mul
                      local.get 3
                      f32.load offset=32
                      local.get 2
                      f32.load offset=612
                      f32.mul
                      f32.add
                      f32.sub
                      f32.store offset=12 align=1
                      local.get 2
                      i64.load offset=672
                      local.set 48
                      local.get 4
                      local.get 6
                      i32.store offset=24 align=1
                      local.get 4
                      local.get 48
                      i64.store offset=16 align=1
                      local.get 2
                      local.get 7
                      if (result i32)  ;; label = @10
                        local.get 4
                        local.get 13
                        i32.store offset=36 align=1
                        local.get 4
                        local.get 14
                        i32.store offset=32 align=1
                        local.get 4
                        local.get 15
                        i32.store offset=28 align=1
                        local.get 4
                        i32.const 40
                        i32.add
                      else
                        local.get 4
                        i32.const 28
                        i32.add
                      end
                      local.tee 4
                      i32.const 8
                      i32.add
                      i32.store offset=808
                      local.get 4
                      local.get 2
                      i64.load offset=680
                      i64.store align=1
                      local.get 3
                      f32.load offset=20
                      local.set 33
                      local.get 3
                      f32.load offset=24
                      local.set 35
                      local.get 2
                      f32.load offset=624
                      local.set 34
                      local.get 2
                      f32.load offset=628
                      local.set 36
                      local.get 4
                      i32.const 0
                      i32.store offset=12 align=1
                      local.get 4
                      local.get 32
                      local.get 33
                      local.get 34
                      f32.mul
                      local.get 35
                      local.get 36
                      f32.mul
                      f32.add
                      f32.sub
                      f32.store offset=8 align=1
                      local.get 2
                      i64.load offset=688
                      local.set 48
                      local.get 4
                      local.get 6
                      i32.store offset=24 align=1
                      local.get 4
                      local.get 48
                      i64.store offset=16 align=1
                      local.get 7
                      if (result i32)  ;; label = @10
                        local.get 4
                        local.get 13
                        i32.store offset=36 align=1
                        local.get 4
                        local.get 14
                        i32.store offset=32 align=1
                        local.get 4
                        local.get 15
                        i32.store offset=28 align=1
                        local.get 4
                        i32.const 40
                        i32.add
                      else
                        local.get 4
                        i32.const 28
                        i32.add
                      end
                      local.set 3
                      local.get 2
                      i64.load offset=696
                      local.set 48
                      local.get 3
                      i64.const -754854602825386052
                      i64.store offset=8 align=1
                      local.get 3
                      local.get 48
                      i64.store align=1
                      local.get 2
                      i64.load offset=704
                      local.set 48
                      local.get 3
                      local.get 6
                      i32.store offset=24 align=1
                      local.get 3
                      local.get 48
                      i64.store offset=16 align=1
                      block  ;; label = @10
                        local.get 7
                        i32.eqz
                        if  ;; label = @11
                          local.get 3
                          i32.const 28
                          i32.add
                          local.set 5
                          br 1 (;@10;)
                        end
                        local.get 3
                        local.get 14
                        i32.store offset=32 align=1
                        local.get 3
                        local.get 15
                        i32.store offset=28 align=1
                        local.get 2
                        local.get 3
                        i32.const 40
                        i32.add
                        local.tee 5
                        i32.store offset=808
                        local.get 3
                        local.get 13
                        i32.store offset=36 align=1
                      end
                      local.get 2
                      i64.load offset=712
                      local.set 48
                      local.get 5
                      i64.const -754854602825386052
                      i64.store offset=8 align=1
                      local.get 5
                      local.get 48
                      i64.store align=1
                      local.get 2
                      i64.load offset=720
                      local.set 48
                      local.get 5
                      local.get 6
                      i32.store offset=24 align=1
                      local.get 5
                      local.get 48
                      i64.store offset=16 align=1
                      local.get 7
                      if (result i32)  ;; label = @10
                        local.get 5
                        local.get 13
                        i32.store offset=36 align=1
                        local.get 5
                        local.get 14
                        i32.store offset=32 align=1
                        local.get 5
                        local.get 15
                        i32.store offset=28 align=1
                        local.get 5
                        i32.const 40
                        i32.add
                      else
                        local.get 5
                        i32.const 28
                        i32.add
                      end
                      local.set 3
                      local.get 2
                      i64.load offset=728
                      local.set 48
                      local.get 3
                      i32.const -175753284
                      i32.store offset=8 align=1
                      local.get 3
                      local.get 48
                      i64.store align=1
                      local.get 2
                      local.get 3
                      i32.const 16
                      i32.add
                      i32.store offset=808
                      local.get 3
                      i32.const -175753284
                      i32.store offset=12 align=1
                      local.get 12
                      local.get 10
                      i32.load
                      local.tee 5
                      i32.const 1
                      i32.shl
                      i32.add
                      local.tee 3
                      local.get 9
                      i32.load
                      local.tee 4
                      i32.const 3
                      i32.add
                      local.tee 11
                      i32.store16
                      local.get 3
                      local.get 4
                      i32.const 4
                      i32.add
                      local.tee 18
                      i32.store16 offset=16
                      local.get 3
                      local.get 11
                      i32.store16 offset=14
                      local.get 3
                      local.get 4
                      i32.const 5
                      i32.add
                      i32.store16 offset=12
                      local.get 3
                      local.get 4
                      i32.const 2
                      i32.add
                      local.tee 16
                      i32.store16 offset=10
                      local.get 3
                      local.get 11
                      i32.store16 offset=8
                      local.get 3
                      local.get 18
                      i32.store16 offset=6
                      local.get 3
                      local.get 16
                      i32.store16 offset=4
                      local.get 3
                      local.get 4
                      i32.const 1
                      i32.add
                      local.tee 11
                      i32.store16 offset=2
                      local.get 10
                      local.get 5
                      i32.const 9
                      i32.add
                      local.tee 3
                      i32.store
                      local.get 17
                      i32.const 3
                      i32.ge_u
                      if  ;; label = @10
                        local.get 12
                        local.get 3
                        i32.const 1
                        i32.shl
                        i32.add
                        local.tee 3
                        local.get 4
                        i32.store16
                        local.get 3
                        local.get 11
                        i32.store16 offset=4
                        local.get 3
                        local.get 16
                        i32.store16 offset=2
                        local.get 10
                        local.get 5
                        i32.const 12
                        i32.add
                        i32.store
                      end
                      local.get 9
                      local.get 4
                      i32.const 6
                      i32.add
                      i32.store
                    end
                    local.get 8
                    local.tee 3
                    local.get 17
                    i32.ne
                    br_if 0 (;@8;)
                  end
                  local.get 2
                  i32.load offset=880
                  local.set 5
                end
                local.get 1
                local.get 1
                i32.load
                i32.load offset=116
                call_indirect (type 1)
                local.set 3
                block  ;; label = @7
                  local.get 5
                  i32.const 107374183
                  i32.lt_u
                  if  ;; label = @8
                    local.get 3
                    local.get 5
                    i32.const 40
                    i32.mul
                    local.tee 6
                    i32.const 9
                    i32.add
                    i32.const 4
                    call $fn_261
                    local.set 8
                    local.get 3
                    i32.load offset=4
                    local.set 9
                    local.get 3
                    local.get 6
                    local.get 8
                    i32.add
                    local.tee 4
                    i32.store offset=4
                    local.get 4
                    local.get 5
                    i32.store align=1
                    local.get 3
                    local.get 3
                    i32.load offset=4
                    i32.const 4
                    i32.add
                    i32.store offset=4
                    local.get 3
                    i32.const 8344
                    local.get 8
                    local.get 9
                    i32.sub
                    call $fn_262
                    block  ;; label = @9
                      local.get 5
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 6
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 8
                      i32.const 0
                      local.get 6
                      memory.fill
                    end
                    i32.const 0
                    local.set 6
                    local.get 2
                    i32.load offset=880
                    local.tee 3
                    i32.const 0
                    i32.le_s
                    br_if 1 (;@7;)
                    loop  ;; label = @9
                      local.get 2
                      i32.load offset=876
                      local.get 6
                      i32.const 3
                      i32.shl
                      i32.add
                      local.set 9
                      local.get 2
                      i32.load offset=800
                      local.tee 4
                      if  ;; label = @10
                        local.get 4
                        local.get 4
                        i32.load
                        i32.load offset=8
                        call_indirect (type 0)
                      end
                      local.get 9
                      i32.load16_u
                      local.set 10
                      local.get 9
                      i32.load offset=4
                      local.set 12
                      local.get 2
                      i32.load offset=792
                      local.set 11
                      local.get 2
                      i32.load offset=936
                      local.tee 7
                      if  ;; label = @10
                        local.get 7
                        local.get 7
                        i32.load
                        i32.load offset=8
                        call_indirect (type 0)
                      end
                      local.get 8
                      local.get 6
                      i32.const 40
                      i32.mul
                      i32.add
                      local.tee 3
                      i32.load
                      local.set 5
                      local.get 2
                      i32.load offset=816
                      local.set 17
                      local.get 3
                      local.get 4
                      i32.store
                      local.get 5
                      if  ;; label = @10
                        local.get 5
                        local.get 5
                        i32.load
                        i32.load offset=12
                        call_indirect (type 0)
                      end
                      local.get 3
                      i32.const 0
                      i32.store8 offset=24
                      local.get 3
                      local.get 10
                      i32.const 1
                      i32.sub
                      i32.store16 offset=22
                      local.get 3
                      i32.const 0
                      i32.store16 offset=20
                      local.get 3
                      local.get 11
                      i32.store offset=16
                      local.get 3
                      i32.const 0
                      i32.store offset=8
                      local.get 3
                      local.get 12
                      i32.store offset=4
                      local.get 3
                      i32.load offset=28
                      local.set 4
                      local.get 3
                      local.get 7
                      i32.store offset=28
                      local.get 4
                      if  ;; label = @10
                        local.get 4
                        local.get 4
                        i32.load
                        i32.load offset=12
                        call_indirect (type 0)
                      end
                      local.get 3
                      local.get 17
                      i32.store offset=36
                      local.get 2
                      local.get 2
                      i32.load offset=792
                      local.get 9
                      i32.load offset=4
                      i32.add
                      i32.store offset=792
                      local.get 2
                      local.get 2
                      i32.load offset=816
                      local.get 9
                      i32.load
                      i32.add
                      i32.store offset=816
                      local.get 6
                      i32.const 1
                      i32.add
                      local.tee 6
                      local.get 2
                      i32.load offset=880
                      local.tee 3
                      i32.lt_s
                      br_if 0 (;@9;)
                    end
                    br 1 (;@7;)
                  end
                  call $fn_225
                  unreachable
                end
                local.get 27
                call $fn_238
                local.get 0
                i32.load offset=140
                local.tee 6
                i32.eqz
                br_if 1 (;@5;)
                local.get 0
                i32.load offset=132
                local.get 6
                i32.const 3
                i32.shl
                i32.add
                local.tee 6
                i32.const 4
                i32.sub
                local.get 3
                i32.store
                local.get 6
                i32.const 8
                i32.sub
                local.get 8
                i32.store
                local.get 2
                i32.load8_u offset=884
                i32.const 1
                i32.and
                if  ;; label = @7
                  local.get 2
                  i32.load offset=876
                  call $free_if_nonzero_208
                end
                i32.const 0
              end
              local.set 7
              local.get 2
              i32.load offset=800
              local.tee 3
              i32.eqz
              br_if 1 (;@4;)
              local.get 3
              local.get 3
              i32.load
              i32.load offset=12
              call_indirect (type 0)
              br 1 (;@4;)
            end
            unreachable
          end
          local.get 2
          i32.load offset=936
          local.tee 3
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          local.get 3
          i32.load
          i32.load offset=12
          call_indirect (type 0)
        end
        local.get 2
        i32.load8_u offset=576
        i32.const 1
        i32.and
        if  ;; label = @3
          local.get 2
          i32.load offset=568
          call $free_if_nonzero_208
        end
        local.get 2
        i32.load8_u offset=588
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 2
          i32.const 580
          i32.add
          call $fn_217
          drop
        end
        i32.const 0
        local.set 3
        block  ;; label = @3
          local.get 7
          br_table 0 (;@3;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 0 (;@3;) 2 (;@1;)
        end
        i32.const 1
        local.set 3
        local.get 22
        i32.const 1
        i32.add
        local.tee 22
        local.get 21
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 2
    i32.const 960
    i32.add
    global.set 0
    local.get 3)
  ;; Function 12213
  ;; Public source: portable::cmple_4_uints(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 699
  (func $fn_12213 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.get 12
    v128.load offset=64
    i32x4.le_u
    v128.store
    local.get 12
    local.get 12
    v128.load offset=16
    local.get 12
    v128.load offset=80
    i32x4.le_u
    v128.store offset=16
    local.get 12
    local.get 12
    v128.load offset=32
    local.get 12
    v128.load offset=96
    i32x4.le_u
    v128.store offset=32
    local.get 12
    local.get 12
    v128.load offset=48
    local.get 12
    v128.load offset=112
    i32x4.le_u
    v128.store offset=48
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 6
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 12214
  ;; Initial table slot: 8343
  (func $fn_12214 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 141
    i32.sub
    local.tee 0
    local.get 0
    i32.load
    i32.load
    call_indirect (type 1)
    drop
    local.get 0)
  ;; Function 12215
  ;; Public source: skgpu::ganesh::(anonymous namespace)::AAConvexPathOp::onCreateProgramInfo(GrCaps const*, SkArenaAlloc*, GrSurfaceProxyView const&, bool, GrAppliedClip&&, GrDstProxyView const&, GrXferBarrierFlags, GrLoadOp) | src/gpu/ganesh/ops/AAConvexPathRenderer.cpp | match: close
  ;; Initial table slot: 8359
  (func $fn_12215 (type 21) (param i32 i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 v128 v128 f32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 10
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block (result f32)  ;; label = @3
          local.get 0
          i32.load8_u offset=41
          local.tee 11
          i32.const 4
          i32.and
          i32.eqz
          if  ;; label = @4
            i32.const 16
            local.set 12
            v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
            local.tee 15
            local.set 16
            f32.const 0x1p+0 (;=1;)
            br 1 (;@3;)
          end
          local.get 0
          i32.load offset=116
          local.tee 9
          i32.eqz
          br_if 2 (;@1;)
          local.get 10
          local.get 0
          i32.load offset=112
          local.get 9
          i32.const 6
          i32.shl
          i32.add
          i32.const -64
          i32.add
          call $fn_303
          local.get 10
          i32.load8_u offset=40
          i32.const 1
          i32.ne
          br_if 1 (;@2;)
          local.get 10
          i32.load offset=36
          local.set 12
          local.get 10
          v128.load offset=16
          local.set 16
          local.get 10
          v128.load
          local.set 15
          local.get 0
          i32.load8_u offset=41
          local.set 11
          local.get 10
          f32.load offset=32
        end
        local.set 17
        local.get 0
        i32.load8_u offset=124
        local.set 13
        local.get 2
        i32.const 141
        i32.const 4
        call $fn_261
        local.set 9
        local.get 2
        i32.load offset=4
        local.set 14
        local.get 2
        local.get 9
        i32.const 136
        i32.add
        i32.store offset=4
        local.get 2
        i32.const 8343
        local.get 9
        local.get 14
        i32.sub
        call $fn_262
        local.get 9
        i32.const 53
        i32.store offset=4
        local.get 9
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=8 align=4
        local.get 9
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=24 align=4
        local.get 9
        i32.const 0
        i32.store offset=40
        local.get 9
        i32.const 1835588
        i32.store
        local.get 9
        local.get 11
        i32.const 2
        i32.shr_u
        i32.const 1
        i32.and
        i32.store8 offset=132
        local.get 9
        local.get 12
        i32.store offset=128
        local.get 9
        local.get 17
        f32.store offset=124
        local.get 9
        local.get 16
        v128.store offset=108 align=4
        local.get 9
        local.get 15
        v128.store offset=92 align=4
        local.get 9
        i32.const 1846900
        i32.store
        local.get 9
        i32.const 1
        i32.store offset=88
        local.get 9
        i32.const 16
        i32.store8 offset=84
        local.get 9
        i32.const 3
        i32.store offset=80
        local.get 9
        i32.const 61914
        i32.store offset=76
        local.get 9
        i32.const 1
        i32.store offset=72
        local.get 9
        i32.const 23
        i32.store8 offset=68
        local.get 9
        i32.const 3
        i32.const 17
        local.get 13
        select
        i32.store offset=64
        local.get 9
        i32.const 39275
        i32.store offset=60
        local.get 9
        i32.const 1
        i32.store offset=56
        local.get 9
        i32.const 14
        i32.store8 offset=52
        local.get 9
        i32.const 1
        i32.store offset=48
        local.get 9
        i32.const 47239
        i32.store offset=44
        local.get 9
        i32.const 8
        i32.add
        local.get 9
        i32.const 44
        i32.add
        i32.const 3
        call $fn_501
        local.get 0
        local.get 0
        i32.const 36
        i32.add
        local.get 1
        local.get 2
        local.get 3
        local.get 4
        local.get 5
        local.get 6
        local.get 9
        i32.const 0
        local.get 7
        local.get 8
        call $fn_1845
        i32.store offset=144
      end
      local.get 10
      i32.const 48
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 12216
  ;; Public source: skgpu::ganesh::(anonymous namespace)::AAConvexPathOp::finalize(GrCaps const&, GrAppliedClip const*, GrClampType) | src/gpu/ganesh/ops/AAConvexPathRenderer.cpp | match: exact
  ;; Initial table slot: 8356
  (func $fn_12216 (type 9) (param i32 i32 i32 i32 i32)
    (local i32)
    local.get 1
    i32.load offset=116
    local.tee 5
    i32.eqz
    if  ;; label = @1
      unreachable
    end
    local.get 0
    local.get 1
    i32.const 36
    i32.add
    local.get 2
    local.get 3
    local.get 4
    i32.const 1
    local.get 1
    i32.load offset=112
    local.get 5
    i32.const 6
    i32.shl
    i32.add
    i32.const 16
    i32.sub
    local.get 1
    i32.const 124
    i32.add
    call $fn_1604)
  ;; Function 12217
  ;; Public source: skgpu::ganesh::(anonymous namespace)::AAConvexPathOp::onExecute(GrOpFlushState*, SkRect const&) | src/gpu/ganesh/ops/AAConvexPathRenderer.cpp | match: exact
  ;; Initial table slot: 8355
  (func $fn_12217 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=140
    i32.eqz
    if  ;; label = @1
      i32.const 1
      return
    end
    local.get 0
    i32.load offset=144
    local.tee 3
    i32.eqz
    if  ;; label = @1
      i32.const 0
      return
    end
    local.get 1
    i32.load offset=216
    local.get 3
    local.get 2
    call $fn_481
    local.get 3
    i32.load offset=124
    i32.load8_u offset=64
    i32.const 32
    i32.and
    if  ;; label = @1
      local.get 1
      i32.load offset=196
      i32.load offset=16
      i32.const 8
      i32.add
      local.set 3
      local.get 1
      i32.load offset=216
      local.tee 2
      i32.load offset=24
      i32.eqz
      if  ;; label = @2
        local.get 2
        local.get 3
        local.get 2
        i32.load
        i32.load offset=28
        call_indirect (type 2)
      end
    end
    i32.const 0
    local.set 3
    local.get 0
    i32.load offset=144
    local.tee 2
    i32.load offset=132
    local.set 4
    local.get 2
    i32.load offset=124
    local.set 5
    block  ;; label = @1
      local.get 1
      i32.load offset=216
      local.tee 2
      i32.load offset=24
      br_if 0 (;@1;)
      local.get 2
      local.get 4
      i32.const 0
      local.get 5
      local.get 2
      i32.load
      i32.load offset=32
      call_indirect (type 8)
      br_if 0 (;@1;)
      local.get 2
      i32.const 2
      i32.store offset=24
    end
    i32.const 1
    local.set 4
    block  ;; label = @1
      local.get 0
      i32.load offset=140
      local.tee 5
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      loop  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 3
            local.get 5
            i32.ge_s
            br_if 0 (;@4;)
            i32.const 0
            local.set 4
            i32.const 0
            local.set 6
            local.get 3
            i32.const 3
            i32.shl
            local.tee 7
            local.get 0
            i32.load offset=132
            i32.add
            local.tee 2
            i32.load offset=4
            i32.const 0
            i32.le_s
            br_if 1 (;@3;)
            loop  ;; label = @5
              local.get 1
              local.get 2
              i32.load
              local.get 6
              i32.const 40
              i32.mul
              i32.add
              call $fn_704
              i32.eqz
              br_if 4 (;@1;)
              local.get 3
              local.get 0
              i32.load offset=140
              local.tee 5
              i32.ge_s
              br_if 1 (;@4;)
              local.get 6
              i32.const 1
              i32.add
              local.tee 6
              local.get 0
              i32.load offset=132
              local.get 7
              i32.add
              local.tee 2
              i32.load offset=4
              i32.lt_s
              br_if 0 (;@5;)
            end
            br 1 (;@3;)
          end
          unreachable
        end
        i32.const 1
        local.set 4
        local.get 3
        i32.const 1
        i32.add
        local.tee 3
        local.get 5
        i32.lt_s
        br_if 0 (;@2;)
      end
    end
    local.get 4)
  ;; Function 12218
  ;; Public source: skgpu::ganesh::(anonymous namespace)::AAConvexPathOp::onCombineIfPossible(GrOp*, SkArenaAlloc*, GrCaps const&) | src/gpu/ganesh/ops/AAConvexPathRenderer.cpp | match: likely
  ;; Initial table slot: 8354
  (func $fn_12218 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    i32.const 2
    local.set 4
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.const 36
        i32.add
        local.get 1
        i32.const 36
        i32.add
        i32.const 0
        call $fn_1603
        i32.eqz
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 0
          i32.load8_u offset=41
          i32.const 4
          i32.and
          i32.eqz
          if  ;; label = @4
            local.get 1
            i32.load offset=116
            local.set 5
            local.get 0
            i32.load offset=116
            local.set 3
            local.get 1
            i32.load offset=112
            local.set 7
            br 1 (;@3;)
          end
          local.get 0
          i32.load offset=116
          local.tee 3
          i32.const 0
          i32.le_s
          br_if 2 (;@1;)
          local.get 1
          i32.load offset=116
          local.tee 5
          i32.const 0
          i32.le_s
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=112
          local.tee 6
          local.get 1
          i32.load offset=112
          local.tee 7
          i32.eq
          br_if 0 (;@3;)
          local.get 6
          local.get 7
          i32.const 36
          call $fn_219
          br_if 1 (;@2;)
        end
        block  ;; label = @3
          local.get 5
          local.get 0
          i32.load offset=120
          i32.const 1
          i32.shr_u
          local.get 3
          i32.sub
          i32.le_s
          if  ;; label = @4
            local.get 0
            i32.load offset=112
            local.set 4
            br 1 (;@3;)
          end
          i32.const 67108863
          local.get 3
          i32.sub
          local.get 5
          i32.lt_s
          if  ;; label = @4
            call $fn_230
            local.get 0
            i32.load offset=116
            local.set 3
          end
          local.get 2
          i64.const 67108863
          i64.store offset=24
          local.get 2
          i32.const 64
          i32.store offset=16
          local.get 2
          i32.const 8
          i32.add
          local.get 2
          i32.const 16
          i32.add
          local.get 3
          local.get 5
          i32.add
          f64.const 0x1.8p+0 (;=1.5;)
          call $fn_220
          local.get 2
          i32.load offset=12
          local.set 6
          local.get 2
          i32.load offset=8
          local.set 4
          block  ;; label = @4
            local.get 0
            i32.load offset=116
            i32.const 6
            i32.shl
            local.tee 3
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            i32.eqz
            br_if 0 (;@4;)
            local.get 4
            local.get 0
            i32.load offset=112
            local.get 3
            memory.copy
          end
          local.get 0
          i32.load8_u offset=120
          i32.const 1
          i32.and
          if  ;; label = @4
            local.get 0
            i32.load offset=112
            call $free_if_nonzero_208
          end
          local.get 0
          local.get 4
          i32.store offset=112
          local.get 0
          local.get 6
          i32.const 5
          i32.shr_u
          i32.const 1
          i32.or
          i32.store offset=120
          local.get 0
          i32.load offset=116
          local.set 3
        end
        local.get 0
        local.get 3
        local.get 5
        i32.add
        i32.store offset=116
        local.get 5
        i32.const 0
        i32.gt_s
        if  ;; label = @3
          local.get 4
          local.get 3
          i32.const 6
          i32.shl
          i32.add
          local.set 10
          i32.const 0
          local.set 6
          loop  ;; label = @4
            local.get 10
            local.get 6
            i32.const 6
            i32.shl
            local.tee 3
            i32.add
            local.tee 4
            local.get 3
            local.get 7
            i32.add
            local.tee 3
            v128.load align=4
            v128.store align=4
            local.get 4
            local.get 3
            i64.load offset=32 align=4
            i64.store offset=32 align=4
            local.get 4
            local.get 3
            v128.load offset=16 align=4
            v128.store offset=16 align=4
            local.get 4
            i32.const 40
            i32.add
            local.set 8
            local.get 3
            i32.load offset=40
            local.tee 9
            if  ;; label = @5
              local.get 9
              i32.const 1
              i32.atomic.rmw.add
              drop
            end
            local.get 8
            local.get 9
            i32.store
            local.get 8
            local.get 3
            i32.load16_u offset=44
            i32.store16 offset=4
            local.get 4
            local.get 3
            v128.load offset=48 align=4
            v128.store offset=48 align=4
            local.get 6
            i32.const 1
            i32.add
            local.tee 6
            local.get 5
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 0
        local.get 0
        i32.load8_u offset=124
        local.get 1
        i32.load8_u offset=124
        i32.or
        i32.store8 offset=124
        i32.const 0
        local.set 4
      end
      local.get 2
      i32.const 32
      i32.add
      global.set 0
      local.get 4
      return
    end
    unreachable)
  ;; Function 12219
  ;; Public source: skgpu::ganesh::(anonymous namespace)::AAConvexPathOp::name() const | src/gpu/ganesh/ops/AAConvexPathRenderer.cpp | match: exact
  ;; Initial table slot: 8352
  (func $fn_12219 (type 1) (param i32) (result i32)
    i32.const 45989)
  ;; Function 12220
  ;; Public source: skgpu::ganesh::(anonymous namespace)::AAConvexPathOp::~AAConvexPathOp() | match: likely
  ;; Initial table slot: 8351
  (func $fn_12220 (type 0) (param i32)
    (local i32 i32)
    local.get 0
    i32.const 128
    i32.add
    call $fn_264
    drop
    local.get 0
    i32.load offset=116
    local.tee 2
    if  ;; label = @1
      local.get 0
      i32.load offset=112
      local.tee 1
      local.get 2
      i32.const 6
      i32.shl
      i32.add
      local.set 2
      loop  ;; label = @2
        local.get 1
        i32.const 40
        i32.add
        call $fn_217
        drop
        local.get 1
        i32.const -64
        i32.sub
        local.tee 1
        local.get 2
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load8_u offset=120
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=112
      call $free_if_nonzero_208
    end
    local.get 0
    i32.const 36
    i32.add
    call $fn_487
    local.get 0
    i32.const 1837944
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
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0
    call $free)
  ;; Function 12221
  ;; Public source: skgpu::ganesh::(anonymous namespace)::AAConvexPathOp::~AAConvexPathOp() | src/gpu/ganesh/ops/AAConvexPathRenderer.cpp | match: exact
  ;; Initial table slot: 8350
  (func $fn_12221 (type 1) (param i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.const 128
    i32.add
    call $fn_264
    drop
    local.get 0
    i32.load offset=116
    local.tee 2
    if  ;; label = @1
      local.get 0
      i32.load offset=112
      local.tee 1
      local.get 2
      i32.const 6
      i32.shl
      i32.add
      local.set 2
      loop  ;; label = @2
        local.get 1
        i32.const 40
        i32.add
        call $fn_217
        drop
        local.get 1
        i32.const -64
        i32.sub
        local.tee 1
        local.get 2
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load8_u offset=120
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=112
      call $free_if_nonzero_208
    end
    local.get 0
    i32.const 36
    i32.add
    call $fn_487
    local.get 0
    i32.const 1837944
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
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0)
  ;; Function 12222
  ;; Initial table slot: 8346
  (func $fn_12222 (type 1) (param i32) (result i32)
    i32.const 25941)
  ;; Function 12223
  ;; Public source: portable::cmple_3_uints(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 698
  (func $fn_12223 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.get 12
    v128.load offset=48
    i32x4.le_u
    v128.store
    local.get 12
    local.get 12
    v128.load offset=16
    local.get 12
    v128.load offset=64
    i32x4.le_u
    v128.store offset=16
    local.get 12
    local.get 12
    v128.load offset=32
    local.get 12
    v128.load offset=80
    i32x4.le_u
    v128.store offset=32
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 6
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 12224
  ;; Public source: skgpu::ganesh::AAConvexPathRenderer::onDrawPath(skgpu::ganesh::PathRenderer::DrawPathArgs const&) | src/gpu/ganesh/ops/AAConvexPathRenderer.cpp | match: close
  ;; Initial table slot: 8348
  (func $fn_12224 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 0
    global.set 0
    local.get 1
    i32.load
    i32.load offset=16
    local.tee 2
    i32.load8_u offset=64
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 2
      i32.const 48
      i32.add
      local.get 0
      i32.const 24
      i32.add
      i32.const 54958
      call $fn_236
      local.tee 2
      call $fn_352
      local.get 2
      call $fn_209
      drop
    end
    local.get 0
    i32.const 8
    i32.add
    local.tee 2
    local.get 1
    i32.load offset=28
    local.tee 3
    local.get 3
    i32.const 56
    i32.add
    call $fn_263
    i32.const 1
    i32.eq
    local.get 3
    i32.load offset=72
    i32.eqz
    i32.and
    call $fn_584
    local.get 1
    i32.load offset=8
    local.set 5
    local.get 1
    i32.load offset=4
    local.set 4
    local.get 0
    local.get 1
    i32.load offset=24
    local.tee 3
    i64.load offset=32 align=4
    i64.store offset=56
    local.get 0
    local.get 3
    v128.load offset=16 align=4
    v128.store offset=40 align=8
    local.get 0
    local.get 3
    v128.load align=4
    v128.store offset=24 align=8
    local.get 0
    i32.const 16
    i32.add
    local.set 3
    local.get 2
    i32.load
    local.tee 6
    if  ;; label = @1
      local.get 6
      i32.const 1
      i32.atomic.rmw.add
      drop
    end
    local.get 3
    local.get 6
    i32.store
    local.get 3
    local.get 2
    i32.load16_u offset=4
    i32.store16 offset=4
    local.get 3
    local.set 2
    local.get 0
    local.get 4
    v128.load offset=16 align=4
    v128.store offset=64 align=8
    block (result i32)  ;; label = @1
      local.get 4
      i32.load8_u offset=12
      i32.const 1
      i32.eq
      if  ;; label = @2
        i32.const 148
        call $allocate_or_abort_207
        i32.const 0
        local.get 0
        i32.const -64
        i32.sub
        local.get 0
        i32.const 24
        i32.add
        local.get 3
        local.get 5
        call $fn_6195
        br 1 (;@1;)
      end
      i32.const 164
      call $allocate_or_abort_207
      local.tee 3
      local.get 3
      i32.const 148
      i32.add
      local.get 4
      call $fn_488
      local.get 0
      i32.const -64
      i32.sub
      local.get 0
      i32.const 24
      i32.add
      local.get 2
      local.get 5
      call $fn_6195
    end
    local.set 3
    local.get 2
    call $fn_217
    drop
    local.get 1
    i32.load offset=16
    local.set 2
    local.get 1
    i32.load offset=12
    local.get 0
    i32.const 0
    i32.store offset=40
    local.get 2
    local.get 3
    local.get 0
    i32.const 24
    i32.add
    local.tee 2
    call $fn_454
    block  ;; label = @1
      local.get 2
      local.get 0
      i32.load offset=40
      local.tee 1
      i32.eq
      if (result i32)  ;; label = @2
        i32.const 16
      else
        local.get 1
        i32.eqz
        br_if 1 (;@1;)
        i32.const 20
      end
      local.set 2
      local.get 1
      local.get 1
      i32.load
      local.get 2
      i32.add
      i32.load
      call_indirect (type 0)
    end
    local.get 0
    i32.const 8
    i32.add
    call $fn_217
    drop
    local.get 0
    i32.const 80
    i32.add
    global.set 0
    i32.const 1)
  ;; Function 12225
  ;; Public source: skgpu::ganesh::AAConvexPathRenderer::onCanDrawPath(skgpu::ganesh::PathRenderer::CanDrawPathArgs const&) const | src/gpu/ganesh/ops/AAConvexPathRenderer.cpp | match: exact
  ;; Initial table slot: 8349
  (func $fn_12225 (type 3) (param i32 i32) (result i32)
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load
        i32.load offset=12
        i32.load8_u offset=11
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=28
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=16
        local.tee 0
        i32.const 56
        i32.add
        call $fn_263
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=72
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=16
        local.tee 0
        i32.load8_u offset=4
        i32.const 1
        i32.shr_u
        local.get 0
        i32.load8_u offset=55
        local.get 0
        i32.load8_u offset=52
        i32.const 4
        i32.eq
        select
        i32.const 1
        i32.and
        br_if 0 (;@2;)
        local.get 0
        local.get 0
        i32.const 56
        i32.add
        call $fn_263
        i32.const 1
        i32.eq
        local.get 0
        i32.load offset=72
        i32.eqz
        i32.and
        call $fn_1033
        i32.eqz
        br_if 0 (;@2;)
        i32.const 2
        local.get 1
        i32.load offset=16
        local.tee 1
        i32.load8_u offset=52
        i32.const 4
        i32.ne
        br_if 1 (;@1;)
        drop
        i32.const 2
        local.get 1
        call $fn_3514
        i32.const 2
        i32.ne
        br_if 1 (;@1;)
        drop
      end
      i32.const 0
    end)
  ;; Function 12226
  ;; Initial table slot: 8339
  (func $fn_12226 (type 1) (param i32) (result i32)
    i32.const 60445)
  ;; Function 12227
  ;; Public source: skgpu::ganesh::DashLinePathRenderer::onDrawPath(skgpu::ganesh::PathRenderer::DrawPathArgs const&) | src/gpu/ganesh/ops/DashLinePathRenderer.cpp | match: likely
  ;; Initial table slot: 8341
  (func $fn_12227 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 f32 f32 f32 f32 f32 i64 i64 i64 v128)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 0
    global.set 0
    local.get 1
    i32.load
    i32.load offset=16
    local.tee 3
    i32.load8_u offset=64
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 3
      i32.const 48
      i32.add
      local.get 0
      i32.const 8
      i32.add
      i32.const 55161
      call $fn_236
      local.tee 3
      call $fn_352
      local.get 3
      call $fn_209
      drop
    end
    local.get 1
    i32.load offset=32
    local.set 2
    local.get 1
    i32.load offset=28
    local.get 0
    i32.const 32
    i32.add
    local.tee 3
    i32.const 0
    call $fn_3347
    drop
    local.get 1
    i32.load
    drop
    block  ;; label = @1
      block (result i32)  ;; label = @2
        local.get 1
        i32.load offset=4
        local.set 8
        local.get 1
        i32.load offset=24
        local.set 4
        i32.const 1
        i32.const 2
        i32.const 0
        local.get 2
        i32.const 2
        i32.eq
        select
        local.get 2
        i32.const 1
        i32.eq
        select
        local.set 6
        local.get 1
        i32.load offset=28
        i32.const 56
        i32.add
        local.set 5
        local.get 1
        i32.load offset=8
        local.set 11
        global.get 0
        i32.const 288
        i32.sub
        local.tee 2
        global.set 0
        local.get 5
        i32.load16_u offset=12
        local.set 7
        local.get 5
        f32.load offset=24
        local.set 19
        local.get 5
        i32.load offset=28
        local.set 9
        local.get 2
        i64.const 69784829952
        i64.store offset=168
        local.get 2
        v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
        v128.store offset=152 align=8
        local.get 2
        v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
        v128.store offset=136 align=8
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
        local.get 5
        f32.load offset=4
        f32.store offset=192
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 3
                    f32.load offset=4
                    local.tee 15
                    local.get 3
                    f32.load offset=12
                    local.tee 16
                    f32.ne
                    if  ;; label = @9
                      local.get 3
                      f32.load
                      local.set 13
                      local.get 3
                      f32.load offset=8
                      local.set 14
                      br 1 (;@8;)
                    end
                    local.get 3
                    f32.load
                    local.tee 13
                    local.get 3
                    f32.load offset=8
                    local.tee 14
                    f32.gt
                    i32.eqz
                    br_if 1 (;@7;)
                  end
                  local.get 2
                  i64.const 69784829952
                  i64.store offset=80
                  local.get 2
                  v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                  v128.store offset=64
                  local.get 2
                  v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                  v128.store offset=48
                  local.get 2
                  local.get 16
                  local.get 15
                  f32.sub
                  local.tee 17
                  f32.store offset=228
                  local.get 2
                  local.get 14
                  local.get 13
                  f32.sub
                  local.tee 18
                  f32.store offset=224
                  local.get 2
                  i32.const 176
                  i32.add
                  local.set 12
                  block  ;; label = @8
                    local.get 15
                    local.get 16
                    f32.ne
                    br_if 0 (;@8;)
                    local.get 13
                    local.get 14
                    f32.ne
                    br_if 0 (;@8;)
                    local.get 2
                    i64.const 1065353216
                    i64.store offset=224 align=4
                    f32.const 0x1p+0 (;=1;)
                    local.set 18
                    f32.const 0x0p+0 (;=0;)
                    local.set 17
                  end
                  f32.const 0x1p+0 (;=1;)
                  local.get 18
                  local.get 17
                  call $fn_330
                  local.tee 13
                  f32.div
                  f32.const 0x0p+0 (;=0;)
                  local.get 13
                  f32.const 0x0p+0 (;=0;)
                  f32.ne
                  select
                  local.set 13
                  local.get 2
                  i32.const 224
                  i32.add
                  local.tee 5
                  f32.load
                  local.set 14
                  local.get 5
                  local.get 13
                  local.get 5
                  f32.load offset=4
                  f32.mul
                  f32.store offset=4
                  local.get 5
                  local.get 13
                  local.get 14
                  f32.mul
                  f32.store
                  local.get 2
                  i32.const 48
                  i32.add
                  local.tee 10
                  local.get 2
                  f32.load offset=228
                  f32.neg
                  local.get 2
                  f32.load offset=224
                  local.get 3
                  f32.load
                  local.get 3
                  f32.load offset=4
                  call $via_shader_make_linear_gradient_2588
                  local.get 2
                  i32.const 2
                  i32.store offset=284
                  local.get 2
                  local.get 12
                  i32.store offset=280
                  local.get 2
                  i32.const 2
                  i32.store offset=276
                  local.get 2
                  local.get 3
                  i32.store offset=272
                  local.get 2
                  local.get 2
                  i64.load offset=280 align=4
                  i64.store offset=40
                  local.get 2
                  local.get 2
                  i64.load offset=272 align=4
                  i64.store offset=32
                  local.get 10
                  local.get 2
                  i32.const 40
                  i32.add
                  local.get 2
                  i32.const 32
                  i32.add
                  call $fn_362
                  local.get 2
                  local.get 3
                  f32.load offset=4
                  f32.store offset=188
                  local.get 5
                  local.get 10
                  call $fn_303
                  local.get 2
                  i32.load8_u offset=264
                  br_if 1 (;@6;)
                  i32.const 0
                  local.set 3
                  i32.const 126200
                  i32.const 0
                  call $fn_423
                  br 3 (;@4;)
                end
                local.get 2
                i64.const 69784829952
                i64.store offset=168 align=4
                local.get 2
                v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                v128.store offset=152 align=4
                local.get 2
                v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                v128.store offset=136 align=4
                local.get 2
                local.get 3
                v128.load align=4
                v128.store offset=176
                br 1 (;@5;)
              end
              local.get 2
              local.get 2
              v128.load offset=224 align=4
              v128.store offset=136 align=4
              local.get 2
              local.get 2
              i64.load offset=256 align=4
              i64.store offset=168 align=4
              local.get 2
              local.get 2
              v128.load offset=240 align=4
              v128.store offset=152 align=4
            end
            local.get 2
            local.get 3
            f32.load offset=8
            local.tee 15
            local.get 3
            f32.load
            local.tee 16
            f32.sub
            local.tee 13
            f32.store offset=272
            local.get 2
            local.get 3
            f32.load offset=12
            local.tee 17
            local.get 3
            f32.load offset=4
            local.tee 18
            f32.sub
            local.tee 14
            f32.store offset=276
            block  ;; label = @5
              local.get 15
              local.get 16
              f32.ne
              br_if 0 (;@5;)
              local.get 17
              local.get 18
              f32.ne
              br_if 0 (;@5;)
              local.get 2
              i64.const 1065353216
              i64.store offset=272
              f32.const 0x1p+0 (;=1;)
              local.set 13
              f32.const 0x0p+0 (;=0;)
              local.set 14
            end
            f32.const 0x1p+0 (;=1;)
            local.get 13
            local.get 14
            call $fn_330
            local.tee 13
            f32.div
            f32.const 0x0p+0 (;=0;)
            local.get 13
            f32.const 0x0p+0 (;=0;)
            f32.ne
            select
            local.set 13
            local.get 2
            f32.load offset=272
            local.set 14
            local.get 2
            local.get 13
            local.get 2
            f32.load offset=276
            f32.mul
            f32.store offset=276
            local.get 2
            local.get 13
            local.get 14
            f32.mul
            f32.store offset=272
            local.get 2
            i64.load32_u offset=272
            local.set 21
            local.get 2
            i64.load32_u offset=276
            local.set 22
            local.get 2
            local.get 2
            i64.load offset=272
            i64.store offset=280
            local.get 2
            i32.const 1
            i32.store offset=52
            local.get 2
            local.get 2
            i32.const 280
            i32.add
            local.tee 3
            i64.extend_i32_u
            i64.const 4294967296
            i64.or
            local.tee 20
            i64.store offset=24
            local.get 2
            local.get 20
            i64.store offset=224
            local.get 2
            local.get 3
            i32.store offset=48
            local.get 2
            local.get 2
            i64.load offset=48 align=4
            i64.store offset=16
            local.get 4
            local.get 2
            i32.const 24
            i32.add
            local.get 2
            i32.const 16
            i32.add
            call $via_picture_recorder_finish_587
            local.get 2
            local.get 2
            i64.load offset=280
            i64.store offset=272
            local.get 2
            local.get 22
            i64.const 2147483648
            i64.xor
            local.get 21
            i64.const 32
            i64.shl
            i64.or
            i64.store offset=280
            local.get 2
            i32.const 1
            i32.store offset=52
            local.get 2
            local.get 20
            i64.store offset=8
            local.get 2
            local.get 20
            i64.store offset=224
            local.get 2
            local.get 3
            i32.store offset=48
            local.get 2
            local.get 2
            i64.load offset=48 align=4
            i64.store
            local.get 4
            local.get 2
            i32.const 8
            i32.add
            local.get 2
            call $via_picture_recorder_finish_587
            local.get 2
            i64.load offset=280
            local.set 20
            local.get 2
            local.get 2
            f32.load offset=272
            local.get 2
            f32.load offset=276
            call $fn_330
            f32.store offset=208
            local.get 2
            local.get 20
            i32.wrap_i64
            f32.reinterpret_i32
            local.get 20
            i64.const 32
            i64.shr_u
            i32.wrap_i64
            f32.reinterpret_i32
            call $fn_330
            local.tee 13
            f32.store offset=212
            i32.const 0
            local.set 3
            local.get 13
            f32.abs
            f32.const 0x1p-12 (;=0.000244141;)
            f32.le
            br_if 0 (;@4;)
            local.get 2
            f32.load offset=208
            local.tee 15
            f32.abs
            f32.const 0x1p-12 (;=0.000244141;)
            f32.le
            br_if 0 (;@4;)
            local.get 9
            f32.load offset=4
            local.set 14
            local.get 2
            local.get 4
            v128.load offset=24 align=4
            v128.store offset=120 align=8
            local.get 2
            local.get 4
            i64.load align=4
            i64.store offset=96
            local.get 4
            v128.load offset=8 align=4
            local.set 23
            local.get 2
            local.get 19
            f32.store offset=196
            local.get 2
            local.get 23
            v128.store offset=104 align=8
            local.get 2
            local.get 9
            f32.load
            f32.store offset=200
            local.get 2
            local.get 14
            f32.store offset=204
            local.get 6
            i32.const 0
            i32.ne
            local.get 15
            local.get 14
            f32.mul
            local.tee 14
            local.get 13
            local.get 2
            f32.load offset=192
            local.tee 13
            f32.mul
            f32.sub
            local.get 14
            local.get 13
            f32.const 0x0p+0 (;=0;)
            f32.ne
            select
            local.get 14
            local.get 7
            i32.const 2
            i32.eq
            select
            f32.const 0x0p+0 (;=0;)
            f32.gt
            i32.or
            local.set 4
            i32.const 224
            call $allocate_or_abort_207
            local.set 3
            block  ;; label = @5
              i32.const 1869800
              i32.atomic.load8_u
              i32.const 1
              i32.and
              br_if 0 (;@5;)
              i32.const 1869800
              call $fn_215
              i32.eqz
              br_if 0 (;@5;)
              i32.const 1869796
              call $fn_445
              i32.store
              i32.const 1869800
              i32.const 257
              i32.store16 align=1
            end
            local.get 3
            i32.const 1869796
            i32.load
            i32.store16 offset=12
            local.get 3
            i64.const 0
            i64.store offset=4 align=4
            local.get 3
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=16 align=4
            local.get 3
            i32.const 0
            i32.store offset=32
            local.get 3
            i32.const 1837944
            i32.store
            local.get 3
            i32.const 1839652
            i32.store
            local.get 3
            i64.const 0
            i64.store offset=172 align=4
            local.get 3
            local.get 11
            i32.store offset=168
            local.get 3
            i64.const 8589934592
            i64.store offset=160 align=4
            local.get 3
            i32.const 1846556
            i32.store
            local.get 3
            local.get 3
            i32.const 36
            i32.add
            i32.store offset=156
            local.get 8
            v128.load offset=16 align=4
            local.set 23
            local.get 3
            local.get 6
            i32.store offset=200
            local.get 3
            local.get 7
            i32.store offset=196
            local.get 3
            local.get 23
            v128.store offset=180 align=4
            local.get 3
            i32.const 204
            i32.add
            local.get 8
            call $fn_488
            drop
            local.get 3
            local.get 3
            i32.load8_u offset=220
            i32.const 253
            i32.and
            i32.const 2
            i32.const 0
            local.get 4
            select
            i32.or
            i32.store8 offset=220
            block  ;; label = @5
              local.get 3
              i32.load offset=160
              local.tee 4
              local.get 3
              i32.load offset=164
              i32.const 1
              i32.shr_u
              i32.lt_s
              if  ;; label = @6
                local.get 3
                i32.load offset=156
                local.get 4
                i32.const 120
                i32.mul
                i32.add
                local.get 2
                i32.const 96
                i32.add
                i32.const 120
                memory.copy
                br 1 (;@5;)
              end
              local.get 4
              i32.const 35791394
              i32.ge_u
              if  ;; label = @6
                call $fn_230
                local.get 3
                i32.load offset=160
                local.set 4
              end
              local.get 2
              i64.const 35791394
              i64.store offset=232
              local.get 2
              i32.const 120
              i32.store offset=224
              local.get 2
              i32.const 48
              i32.add
              local.get 2
              i32.const 224
              i32.add
              local.get 4
              i32.const 1
              i32.add
              f64.const 0x1.8p+0 (;=1.5;)
              call $fn_220
              local.get 2
              i32.load offset=48
              local.get 3
              i32.load offset=160
              i32.const 120
              i32.mul
              i32.add
              local.get 2
              i32.const 96
              i32.add
              i32.const 120
              memory.copy
              local.get 2
              i64.load offset=48
              local.tee 20
              i64.const 32
              i64.shr_u
              local.set 21
              local.get 20
              i32.wrap_i64
              local.set 4
              block  ;; label = @6
                local.get 3
                i32.load offset=160
                i32.const 120
                i32.mul
                local.tee 5
                i32.eqz
                br_if 0 (;@6;)
                local.get 5
                i32.eqz
                br_if 0 (;@6;)
                local.get 4
                local.get 3
                i32.load offset=156
                local.get 5
                memory.copy
              end
              local.get 3
              i32.load8_u offset=164
              i32.const 1
              i32.and
              if  ;; label = @6
                local.get 3
                i32.load offset=156
                call $free_if_nonzero_208
              end
              local.get 3
              local.get 4
              i32.store offset=156
              local.get 3
              local.get 21
              i32.wrap_i64
              i32.const 120
              i32.div_u
              i32.const 1
              i32.shl
              i32.const 1
              i32.or
              i32.store offset=164
            end
            local.get 3
            local.get 3
            i32.load offset=160
            local.tee 4
            i32.const 1
            i32.add
            i32.store offset=160
            local.get 2
            local.get 2
            f32.load offset=192
            f32.const 0x1p-1 (;=0.5;)
            f32.mul
            local.tee 17
            local.get 2
            f32.load offset=188
            local.tee 13
            local.get 2
            f32.load offset=180
            local.tee 14
            local.get 13
            local.get 14
            f32.gt
            select
            f32.add
            f32.store offset=236
            local.get 2
            local.get 17
            f32.const 0x0p+0 (;=0;)
            local.get 7
            select
            local.tee 18
            local.get 2
            f32.load offset=184
            local.tee 15
            local.get 2
            f32.load offset=176
            local.tee 16
            local.get 15
            local.get 16
            f32.gt
            select
            f32.add
            f32.store offset=232
            local.get 2
            local.get 13
            local.get 14
            local.get 13
            local.get 14
            f32.lt
            select
            local.get 17
            f32.sub
            f32.store offset=228
            local.get 2
            local.get 15
            local.get 16
            local.get 15
            local.get 16
            f32.lt
            select
            local.get 18
            f32.sub
            f32.store offset=224
            local.get 4
            i32.const 0
            i32.lt_s
            br_if 1 (;@3;)
            local.get 3
            i32.load offset=156
            i32.const 40
            i32.add
            local.tee 4
            local.get 2
            i32.const 96
            i32.add
            call $fn_545
            drop
            local.get 2
            f32.load offset=192
            local.set 13
            local.get 4
            local.get 3
            i32.const 20
            i32.add
            local.get 2
            i32.const 224
            i32.add
            call $fn_259
            drop
            local.get 3
            local.get 6
            i32.const 0
            i32.ne
            i32.const 2
            i32.const 0
            local.get 13
            f32.const 0x0p+0 (;=0;)
            f32.eq
            select
            i32.or
            i32.store16 offset=14
          end
          local.get 2
          i32.const 288
          i32.add
          global.set 0
          local.get 3
          br 1 (;@2;)
        end
        unreachable
      end
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=16
      local.set 2
      local.get 1
      i32.load offset=12
      local.get 0
      i32.const 0
      i32.store offset=24
      local.get 2
      local.get 3
      local.get 0
      i32.const 8
      i32.add
      local.tee 2
      call $fn_454
      local.get 2
      local.get 0
      i32.load offset=24
      local.tee 1
      i32.eq
      if (result i32)  ;; label = @2
        i32.const 16
      else
        local.get 1
        i32.eqz
        br_if 1 (;@1;)
        i32.const 20
      end
      local.set 2
      local.get 1
      local.get 1
      i32.load
      local.get 2
      i32.add
      i32.load
      call_indirect (type 0)
    end
    local.get 0
    i32.const 48
    i32.add
    global.set 0
    local.get 3
    i32.const 0
    i32.ne)
  ;; Function 12228
  ;; Initial table slot: 8342
  (func $fn_12228 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 f32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 0
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.load offset=16
      local.tee 2
      i32.load offset=76
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 2
      local.get 0
      i32.const 16
      i32.add
      local.tee 2
      local.get 0
      i32.const 15
      i32.add
      call $fn_3347
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=16
      local.set 3
      local.get 1
      i32.load offset=12
      local.set 1
      block  ;; label = @2
        local.get 2
        f32.load
        local.get 2
        f32.load offset=8
        f32.ne
        if  ;; label = @3
          local.get 2
          f32.load offset=4
          local.get 2
          f32.load offset=12
          f32.ne
          br_if 1 (;@2;)
        end
        local.get 1
        call $fn_2069
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        i32.load offset=76
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 3
        i32.load offset=108
        i32.const 2
        i32.ne
        br_if 0 (;@2;)
        local.get 3
        i32.load offset=84
        local.tee 1
        f32.load
        local.tee 5
        f32.const 0x0p+0 (;=0;)
        f32.eq
        if  ;; label = @3
          local.get 1
          f32.load offset=4
          f32.const 0x0p+0 (;=0;)
          f32.eq
          br_if 1 (;@2;)
        end
        local.get 3
        i32.load16_u offset=68
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 5
          f32.const 0x0p+0 (;=0;)
          f32.ne
          br_if 1 (;@2;)
          local.get 3
          f32.load offset=60
          local.get 1
          f32.load offset=4
          f32.gt
          br_if 1 (;@2;)
        end
        i32.const 1
        local.set 4
      end
      i32.const 2
      i32.const 0
      local.get 4
      select
      local.set 4
    end
    local.get 0
    i32.const 32
    i32.add
    global.set 0
    local.get 4)
  ;; Function 12229
  ;; Public source: skgpu::ganesh::DashOp::(anonymous namespace)::DashingLineEffect::Impl::onEmitCode(GrGeometryProcessor::ProgramImpl::EmitArgs&, GrGeometryProcessor::ProgramImpl::GrGPArgs*) | src/gpu/ganesh/ops/DashOp.cpp | match: close
  ;; Initial table slot: 8337
  (func $fn_12229 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 288
    i32.sub
    local.tee 3
    global.set 0
    local.get 1
    i32.load offset=12
    local.set 9
    local.get 1
    i32.load
    local.set 7
    local.get 1
    i32.load offset=8
    local.tee 4
    local.get 1
    i32.load offset=20
    local.tee 5
    call $fn_597
    local.get 3
    i32.const 0
    i32.store offset=280
    local.get 3
    i64.const 0
    i64.store offset=272 align=4
    local.get 3
    i32.const 15
    i32.store8 offset=268
    local.get 4
    i32.const 34886
    local.get 3
    i32.const 268
    i32.add
    i32.const 0
    call $fn_431
    local.get 5
    i32.load offset=124
    local.set 6
    local.get 3
    local.get 3
    i32.load offset=276
    i32.store offset=208
    local.get 3
    local.get 6
    i32.store offset=212
    local.get 7
    i32.const 83820
    local.get 3
    i32.const 208
    i32.add
    call $fn_213
    local.get 3
    i32.const 0
    i32.store offset=264
    local.get 3
    i64.const 0
    i64.store offset=256 align=4
    local.get 3
    i32.const 16
    i32.store8 offset=252
    local.get 4
    i32.const 34862
    local.get 3
    i32.const 252
    i32.add
    i32.const 0
    call $fn_431
    local.get 5
    i32.load offset=140
    local.set 4
    local.get 3
    local.get 3
    i32.load offset=260
    i32.store offset=192
    local.get 3
    local.get 4
    i32.store offset=196
    local.get 7
    i32.const 83820
    local.get 3
    i32.const 192
    i32.add
    call $fn_213
    local.get 1
    i32.load offset=4
    local.tee 4
    i32.load
    i32.const 12
    i32.sub
    i32.load
    local.set 6
    local.get 3
    local.get 1
    i32.load offset=24
    i32.store offset=176
    local.get 4
    local.get 6
    i32.add
    i32.const 84103
    local.get 3
    i32.const 176
    i32.add
    call $fn_213
    local.get 4
    local.get 9
    local.get 1
    i32.load offset=24
    local.get 0
    i32.const 88
    i32.add
    call $fn_1617
    local.get 7
    local.get 2
    local.get 5
    i32.load offset=108
    call $fn_1278
    local.get 5
    i32.load8_u offset=100
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 1
      i32.load offset=16
      local.set 10
      local.get 5
      i32.load8_u offset=116
      local.set 8
      local.get 3
      i32.const 284
      i32.add
      local.get 5
      i32.load offset=108
      call $fn_236
      local.set 6
      local.get 3
      i64.const 2
      i64.store offset=232 align=4
      local.get 3
      local.get 8
      i32.store8 offset=228
      local.get 3
      i32.const 240
      i32.add
      local.get 6
      call $fn_234
      local.get 3
      i32.const 244
      i32.add
      local.tee 11
      i32.const 1853300
      i32.store
      local.get 3
      i32.const 248
      i32.add
      local.tee 12
      i32.const 1853300
      i32.store
      local.get 6
      call $fn_209
      drop
      local.get 7
      local.get 9
      local.get 10
      local.get 2
      local.get 3
      i32.const 228
      i32.add
      local.get 5
      i32.const 60
      i32.add
      local.get 0
      i32.const 84
      i32.add
      call $fn_884
      local.get 12
      call $fn_209
      drop
      local.get 11
      call $fn_209
      drop
      call $fn_209
      drop
    end
    local.get 4
    i32.load
    i32.const 12
    i32.sub
    i32.load
    local.get 3
    local.get 3
    i32.load offset=280
    local.tee 0
    i32.store offset=160
    local.get 3
    local.get 0
    i32.store offset=164
    local.get 3
    local.get 0
    i32.store offset=168
    local.get 3
    local.get 0
    i32.store offset=172
    local.get 4
    i32.add
    i32.const 91604
    local.get 3
    i32.const 160
    i32.add
    call $fn_213
    local.get 4
    i32.load
    i32.const 12
    i32.sub
    i32.load
    local.get 3
    local.get 3
    i32.load offset=280
    i32.store offset=144
    local.get 4
    i32.add
    i32.const 102266
    local.get 3
    i32.const 144
    i32.add
    call $fn_213
    local.get 4
    local.get 4
    i32.load
    i32.const 12
    i32.sub
    i32.load
    i32.add
    local.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 5
              i32.load offset=104
              i32.const 1
              i32.sub
              br_table 0 (;@5;) 1 (;@4;) 2 (;@3;)
            end
            local.get 0
            i32.load offset=300
            local.tee 2
            i32.const 0
            i32.lt_s
            br_if 3 (;@1;)
            local.get 2
            local.get 0
            i32.load offset=88
            i32.ge_s
            br_if 3 (;@1;)
            local.get 0
            i32.load offset=84
            local.get 2
            i32.const 2
            i32.shl
            i32.add
            i32.const 86258
            call $fn_224
            local.get 4
            i32.load
            i32.const 12
            i32.sub
            i32.load
            local.get 3
            local.get 3
            i32.load offset=264
            i32.store offset=96
            local.get 4
            i32.add
            i32.const 104110
            local.get 3
            i32.const 96
            i32.add
            call $fn_213
            local.get 4
            i32.load
            i32.const 12
            i32.sub
            i32.load
            local.get 3
            local.get 3
            i32.load offset=264
            i32.store offset=80
            local.get 4
            i32.add
            i32.const 104158
            local.get 3
            i32.const 80
            i32.add
            call $fn_213
            local.get 4
            i32.load
            i32.const 12
            i32.sub
            i32.load
            local.get 3
            local.get 3
            i32.load offset=264
            i32.store offset=64
            local.get 4
            i32.add
            i32.const 104013
            local.get 3
            i32.const -64
            i32.sub
            call $fn_213
            local.get 4
            i32.load
            i32.const 12
            i32.sub
            i32.load
            local.get 3
            local.get 3
            i32.load offset=264
            i32.store offset=48
            local.get 4
            i32.add
            i32.const 104061
            local.get 3
            i32.const 48
            i32.add
            call $fn_213
            local.get 4
            local.get 4
            i32.load
            i32.const 12
            i32.sub
            i32.load
            i32.add
            i32.const 103860
            i32.const 0
            call $fn_213
            br 2 (;@2;)
          end
          local.get 0
          i32.load offset=300
          local.tee 2
          i32.const 0
          i32.lt_s
          br_if 2 (;@1;)
          local.get 2
          local.get 0
          i32.load offset=88
          i32.ge_s
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=84
          local.get 2
          i32.const 2
          i32.shl
          i32.add
          i32.const 86275
          call $fn_224
          local.get 4
          i32.load
          i32.const 12
          i32.sub
          i32.load
          local.get 3
          local.get 3
          i32.load offset=264
          i32.store offset=128
          local.get 4
          i32.add
          i32.const 104110
          local.get 3
          i32.const 128
          i32.add
          call $fn_213
          local.get 4
          i32.load
          i32.const 12
          i32.sub
          i32.load
          local.get 3
          local.get 3
          i32.load offset=264
          i32.store offset=112
          local.get 4
          i32.add
          i32.const 104158
          local.get 3
          i32.const 112
          i32.add
          call $fn_213
          local.get 4
          local.get 4
          i32.load
          i32.const 12
          i32.sub
          i32.load
          i32.add
          i32.const 103924
          i32.const 0
          call $fn_213
          br 1 (;@2;)
        end
        local.get 0
        i32.const 90239
        i32.const 0
        call $fn_213
        local.get 4
        i32.load
        i32.const 12
        i32.sub
        i32.load
        local.get 3
        local.get 3
        i32.load offset=264
        i32.store offset=32
        local.get 4
        i32.add
        i32.const 90376
        local.get 3
        i32.const 32
        i32.add
        call $fn_213
        local.get 4
        i32.load
        i32.const 12
        i32.sub
        i32.load
        local.get 3
        local.get 3
        i32.load offset=264
        i32.store offset=16
        local.get 4
        i32.add
        i32.const 90431
        local.get 3
        i32.const 16
        i32.add
        call $fn_213
      end
      local.get 4
      i32.load
      i32.const 12
      i32.sub
      i32.load
      local.get 3
      local.get 1
      i32.load offset=28
      i32.store
      local.get 4
      i32.add
      i32.const 97834
      local.get 3
      call $fn_213
      local.get 3
      i32.const 288
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 12230
  ;; Public source: skgpu::ganesh::DashOp::(anonymous namespace)::DashingLineEffect::Impl::setData(GrGLSLProgramDataManager const&, GrShaderCaps const&, GrGeometryProcessor const&) | src/gpu/ganesh/ops/DashOp.cpp | match: exact
  ;; Initial table slot: 8336
  (func $fn_12230 (type 6) (param i32 i32 i32 i32)
    (local i32)
    local.get 3
    i32.const 44
    i32.add
    local.set 4
    block  ;; label = @1
      block  ;; label = @2
        local.get 3
        f32.load offset=56
        local.get 0
        f32.load offset=36
        f32.ne
        br_if 0 (;@2;)
        local.get 4
        f32.load
        local.get 0
        f32.load offset=24
        f32.ne
        br_if 0 (;@2;)
        local.get 3
        f32.load offset=48
        local.get 0
        f32.load offset=28
        f32.ne
        br_if 0 (;@2;)
        local.get 3
        f32.load offset=52
        local.get 0
        f32.load offset=32
        f32.eq
        br_if 1 (;@1;)
      end
      local.get 1
      local.get 0
      i32.load offset=88
      i32.const 1
      local.get 4
      local.get 1
      i32.load
      i32.load offset=68
      call_indirect (type 6)
      local.get 0
      local.get 4
      v128.load align=4
      v128.store offset=24 align=4
    end
    local.get 1
    local.get 2
    local.get 0
    i32.const 84
    i32.add
    local.get 3
    i32.const 60
    i32.add
    local.get 0
    i32.const 40
    i32.add
    call $fn_767)
  ;; Function 12231
  ;; Public source: skgpu::ganesh::DashOp::(anonymous namespace)::DashingLineEffect::makeProgramImpl(GrShaderCaps const&) const | src/gpu/ganesh/ops/DashOp.cpp | match: exact
  ;; Initial table slot: 8334
  (func $fn_12231 (type 3) (param i32 i32) (result i32)
    i32.const 92
    call $allocate_or_abort_207
    local.tee 0
    i32.const 0
    i32.const 88
    memory.fill
    local.get 0
    i32.const 1846720
    i32.store
    local.get 0
    i32.const 1065353216
    i32.store offset=20
    local.get 0
    i64.const -1
    i64.store offset=84 align=4
    local.get 0
    i32.const 872672
    v128.load align=4
    v128.store offset=24 align=4
    local.get 0)
  ;; Function 12232
  ;; Public source: skgpu::ganesh::DashOp::(anonymous namespace)::DashingLineEffect::name() const | src/gpu/ganesh/ops/DashOp.cpp | match: exact
  ;; Initial table slot: 8332
  (func $fn_12232 (type 1) (param i32) (result i32)
    i32.const 31585)
  ;; Function 12233
  ;; Public source: skgpu::ganesh::DashOp::(anonymous namespace)::DashingCircleEffect::Impl::onEmitCode(GrGeometryProcessor::ProgramImpl::EmitArgs&, GrGeometryProcessor::ProgramImpl::GrGPArgs*) | src/gpu/ganesh/ops/DashOp.cpp | match: close
  ;; Initial table slot: 8330
  (func $fn_12233 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 208
    i32.sub
    local.tee 3
    global.set 0
    local.get 1
    i32.load offset=12
    local.set 9
    local.get 1
    i32.load
    local.set 7
    local.get 1
    i32.load offset=8
    local.tee 4
    local.get 1
    i32.load offset=20
    local.tee 5
    call $fn_597
    local.get 3
    i32.const 0
    i32.store offset=200
    local.get 3
    i64.const 0
    i64.store offset=192 align=4
    local.get 3
    i32.const 22
    i32.store8 offset=188
    local.get 4
    i32.const 50333
    local.get 3
    i32.const 188
    i32.add
    i32.const 0
    call $fn_431
    local.get 5
    i32.load offset=124
    local.set 6
    local.get 3
    local.get 3
    i32.load offset=196
    i32.store offset=128
    local.get 3
    local.get 6
    i32.store offset=132
    local.get 7
    i32.const 83820
    local.get 3
    i32.const 128
    i32.add
    call $fn_213
    local.get 3
    i32.const 0
    i32.store offset=184
    local.get 3
    i64.const 0
    i64.store offset=176 align=4
    local.get 3
    i32.const 21
    i32.store8 offset=172
    local.get 4
    i32.const 34899
    local.get 3
    i32.const 172
    i32.add
    i32.const 0
    call $fn_431
    local.get 5
    i32.load offset=140
    local.set 4
    local.get 3
    local.get 3
    i32.load offset=180
    i32.store offset=112
    local.get 3
    local.get 4
    i32.store offset=116
    local.get 7
    i32.const 83820
    local.get 3
    i32.const 112
    i32.add
    call $fn_213
    local.get 1
    i32.load offset=4
    local.tee 4
    i32.load
    i32.const 12
    i32.sub
    i32.load
    local.set 6
    local.get 3
    local.get 1
    i32.load offset=24
    i32.store offset=96
    local.get 4
    local.get 6
    i32.add
    i32.const 84103
    local.get 3
    i32.const 96
    i32.add
    call $fn_213
    local.get 4
    local.get 9
    local.get 1
    i32.load offset=24
    local.get 0
    i32.const 88
    i32.add
    call $fn_1617
    local.get 7
    local.get 2
    local.get 5
    i32.load offset=108
    call $fn_1278
    local.get 5
    i32.load8_u offset=100
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 1
      i32.load offset=16
      local.set 10
      local.get 5
      i32.load8_u offset=116
      local.set 8
      local.get 3
      i32.const 204
      i32.add
      local.get 5
      i32.load offset=108
      call $fn_236
      local.set 6
      local.get 3
      i64.const 2
      i64.store offset=152 align=4
      local.get 3
      local.get 8
      i32.store8 offset=148
      local.get 3
      i32.const 160
      i32.add
      local.get 6
      call $fn_234
      local.get 3
      i32.const 164
      i32.add
      local.tee 11
      i32.const 1853300
      i32.store
      local.get 3
      i32.const 168
      i32.add
      local.tee 12
      i32.const 1853300
      i32.store
      local.get 6
      call $fn_209
      drop
      local.get 7
      local.get 9
      local.get 10
      local.get 2
      local.get 3
      i32.const 148
      i32.add
      local.get 5
      i32.const 60
      i32.add
      local.get 0
      i32.const 92
      i32.add
      call $fn_884
      local.get 12
      call $fn_209
      drop
      local.get 11
      call $fn_209
      drop
      call $fn_209
      drop
    end
    local.get 4
    i32.load
    i32.const 12
    i32.sub
    i32.load
    local.get 3
    local.get 3
    i32.load offset=200
    local.tee 0
    i32.store offset=80
    local.get 3
    local.get 0
    i32.store offset=84
    local.get 3
    local.get 0
    i32.store offset=88
    local.get 3
    local.get 0
    i32.store offset=92
    local.get 4
    i32.add
    i32.const 91604
    local.get 3
    i32.const 80
    i32.add
    call $fn_213
    local.get 4
    i32.load
    i32.const 12
    i32.sub
    i32.load
    local.get 3
    local.get 3
    i32.load offset=200
    i32.store offset=64
    local.get 4
    i32.add
    i32.const 102266
    local.get 3
    i32.const -64
    i32.sub
    call $fn_213
    local.get 4
    i32.load
    i32.const 12
    i32.sub
    i32.load
    local.get 3
    local.get 3
    i32.load offset=184
    i32.store offset=48
    local.get 4
    i32.add
    i32.const 100970
    local.get 3
    i32.const 48
    i32.add
    call $fn_213
    block  ;; label = @1
      local.get 4
      local.get 4
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      local.tee 0
      i32.load offset=300
      local.tee 2
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 2
      local.get 0
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=84
      local.get 2
      i32.const 2
      i32.shl
      i32.add
      i32.const 97263
      call $fn_224
      local.get 4
      local.get 4
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      local.set 0
      block  ;; label = @2
        local.get 5
        i32.load offset=104
        if  ;; label = @3
          local.get 3
          local.get 3
          i32.load offset=184
          i32.store offset=32
          local.get 0
          i32.const 82181
          local.get 3
          i32.const 32
          i32.add
          call $fn_213
          local.get 4
          local.get 4
          i32.load
          i32.const 12
          i32.sub
          i32.load
          i32.add
          local.tee 0
          i32.load offset=300
          local.tee 2
          i32.const 0
          i32.lt_s
          br_if 2 (;@1;)
          local.get 2
          local.get 0
          i32.load offset=88
          i32.ge_s
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=84
          local.get 2
          i32.const 2
          i32.shl
          i32.add
          i32.const 85309
          call $fn_224
          local.get 4
          local.get 4
          i32.load
          i32.const 12
          i32.sub
          i32.load
          i32.add
          local.tee 0
          i32.load offset=300
          local.tee 2
          i32.const 0
          i32.lt_s
          br_if 2 (;@1;)
          local.get 2
          local.get 0
          i32.load offset=88
          i32.ge_s
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=84
          local.get 2
          i32.const 2
          i32.shl
          i32.add
          i32.const 96811
          call $fn_224
          br 1 (;@2;)
        end
        local.get 0
        i32.const 90239
        i32.const 0
        call $fn_213
        local.get 4
        i32.load
        i32.const 12
        i32.sub
        i32.load
        local.get 3
        local.get 3
        i32.load offset=184
        i32.store offset=16
        local.get 4
        i32.add
        i32.const 90487
        local.get 3
        i32.const 16
        i32.add
        call $fn_213
      end
      local.get 4
      i32.load
      i32.const 12
      i32.sub
      i32.load
      local.get 3
      local.get 1
      i32.load offset=28
      i32.store
      local.get 4
      i32.add
      i32.const 97834
      local.get 3
      call $fn_213
      local.get 3
      i32.const 208
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 12234
  ;; Public source: portable::cmple_2_uints(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 697
  (func $fn_12234 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.get 12
    v128.load offset=32
    i32x4.le_u
    v128.store
    local.get 12
    local.get 12
    v128.load offset=16
    local.get 12
    v128.load offset=48
    i32x4.le_u
    v128.store offset=16
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 6
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 12235
  ;; Public source: skgpu::ganesh::DashOp::(anonymous namespace)::DashingCircleEffect::Impl::setData(GrGLSLProgramDataManager const&, GrShaderCaps const&, GrGeometryProcessor const&) | src/gpu/ganesh/ops/DashOp.cpp | match: exact
  ;; Initial table slot: 8329
  (func $fn_12235 (type 6) (param i32 i32 i32 i32)
    (local i32)
    local.get 3
    i32.const 44
    i32.add
    local.set 4
    block  ;; label = @1
      block  ;; label = @2
        local.get 3
        f32.load offset=56
        local.get 0
        f32.load offset=80
        f32.ne
        br_if 0 (;@2;)
        local.get 4
        f32.load
        local.get 0
        f32.load offset=68
        f32.ne
        br_if 0 (;@2;)
        local.get 3
        f32.load offset=48
        local.get 0
        f32.load offset=72
        f32.ne
        br_if 0 (;@2;)
        local.get 3
        f32.load offset=52
        local.get 0
        f32.load offset=76
        f32.eq
        br_if 1 (;@1;)
      end
      local.get 1
      local.get 0
      i32.load offset=88
      i32.const 1
      local.get 4
      local.get 1
      i32.load
      i32.load offset=68
      call_indirect (type 6)
      local.get 0
      local.get 4
      v128.load align=4
      v128.store offset=68 align=4
    end
    local.get 1
    local.get 2
    local.get 0
    i32.const 92
    i32.add
    local.get 3
    i32.const 60
    i32.add
    local.get 0
    i32.const 24
    i32.add
    call $fn_767)
  ;; Function 12236
  ;; Public source: skgpu::ganesh::DashOp::(anonymous namespace)::DashingCircleEffect::makeProgramImpl(GrShaderCaps const&) const | src/gpu/ganesh/ops/DashOp.cpp | match: exact
  ;; Initial table slot: 8327
  (func $fn_12236 (type 3) (param i32 i32) (result i32)
    i32.const 96
    call $allocate_or_abort_207
    local.tee 0
    i32.const 0
    i32.const 72
    memory.fill
    local.get 0
    i32.const 1846664
    i32.store
    local.get 0
    i32.const 1065353216
    i32.store offset=20
    local.get 0
    i32.const -1
    i32.store offset=92
    local.get 0
    i64.const -1
    i64.store offset=84 align=4
    local.get 0
    i32.const 872672
    v128.load align=4
    v128.store offset=68 align=4
    local.get 0)
  ;; Function 12237
  ;; Public source: skgpu::ganesh::DashOp::(anonymous namespace)::DashingCircleEffect::name() const | src/gpu/ganesh/ops/DashOp.cpp | match: exact
  ;; Initial table slot: 8325
  (func $fn_12237 (type 1) (param i32) (result i32)
    i32.const 31613)
  ;; Function 12238
  ;; Public source: skgpu::ganesh::DashOp::(anonymous namespace)::DashOpImpl::onPrepareDraws(GrMeshDrawTarget*) | src/gpu/ganesh/ops/DashOp.cpp | match: likely
  ;; Initial table slot: 8323
  (func $fn_12238 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 i64 i64 i64 i64 v128)
    global.get 0
    i32.const 8928
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    i32.load offset=196
    local.set 8
    local.get 0
    i32.load offset=160
    local.set 10
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=176
          br_if 0 (;@3;)
          local.get 0
          local.get 1
          call $fn_632
          local.get 0
          i32.load offset=176
          br_if 0 (;@3;)
          br 1 (;@2;)
        end
        local.get 0
        i32.load offset=200
        local.set 14
        local.get 0
        i32.load8_u offset=220
        local.set 6
        local.get 2
        i64.const 1099511627776
        i64.store offset=8912 align=4
        local.get 2
        local.get 2
        i32.const 6860
        i32.add
        i32.store offset=8908
        local.get 2
        i64.const 1099511627776
        i64.store offset=6852 align=4
        local.get 10
        i32.const 3
        i32.mul
        local.set 4
        local.get 2
        local.get 2
        i32.const 192
        i32.add
        i32.store offset=6848
        block (result i32)  ;; label = @3
          block  ;; label = @4
            local.get 10
            i32.const 43
            i32.ge_s
            if  ;; label = @5
              local.get 10
              i32.const 89478486
              i32.ge_u
              if  ;; label = @6
                call $fn_230
                local.get 2
                i32.load offset=8912
                local.set 3
              end
              local.get 2
              i64.const 268435455
              i64.store offset=72
              local.get 2
              i32.const 16
              i32.store offset=64
              local.get 2
              i32.const 176
              i32.add
              local.get 2
              i32.const -64
              i32.sub
              local.get 3
              local.get 4
              i32.add
              f64.const 0x1.8p+0 (;=1.5;)
              call $fn_220
              local.get 2
              i32.load offset=180
              local.set 7
              local.get 2
              i32.load offset=176
              local.set 3
              block  ;; label = @6
                local.get 2
                i32.load offset=8912
                i32.const 4
                i32.shl
                local.tee 5
                i32.eqz
                br_if 0 (;@6;)
                local.get 5
                i32.eqz
                br_if 0 (;@6;)
                local.get 3
                local.get 2
                i32.load offset=8908
                local.get 5
                memory.copy
              end
              local.get 2
              i32.load8_u offset=8916
              i32.const 1
              i32.and
              if  ;; label = @6
                local.get 2
                i32.load offset=8908
                call $free_if_nonzero_208
              end
              local.get 2
              local.get 7
              i32.const 3
              i32.shr_u
              i32.const 1
              i32.or
              i32.store offset=8916
              local.get 2
              local.get 4
              local.get 2
              i32.load offset=8912
              local.tee 4
              i32.add
              i32.store offset=8912
              local.get 2
              local.get 3
              i32.store offset=8908
              local.get 3
              local.get 4
              i32.const 4
              i32.shl
              i32.add
              local.set 4
              br 1 (;@4;)
            end
            local.get 2
            local.get 4
            i32.store offset=8912
            local.get 2
            i32.const 6860
            i32.add
            local.set 4
            local.get 10
            i32.const 0
            i32.gt_s
            br_if 0 (;@4;)
            i32.const 1
            br 1 (;@3;)
          end
          local.get 10
          i32.const 48
          i32.mul
          local.tee 3
          if  ;; label = @4
            local.get 4
            i32.const 0
            local.get 3
            memory.fill
          end
          local.get 8
          i32.const 1
          i32.ne
          local.tee 3
          local.set 13
          local.get 6
          i32.const 2
          i32.and
          local.set 17
          f32.const 0x0p+0 (;=0;)
          f32.const 0x1p-1 (;=0.5;)
          local.get 3
          select
          local.set 31
          i32.const 1
          local.set 18
          loop  ;; label = @4
            local.get 15
            local.get 0
            i32.load offset=160
            i32.ge_s
            br_if 3 (;@1;)
            local.get 2
            local.get 0
            i32.load offset=156
            local.get 15
            i32.const 120
            i32.mul
            i32.add
            local.tee 6
            v128.load offset=80 align=4
            v128.store offset=176 align=8
            local.get 6
            f32.load offset=100
            local.set 19
            local.get 6
            i64.load offset=104 align=4
            local.set 35
            block  ;; label = @5
              local.get 2
              i32.load offset=6852
              local.tee 4
              local.get 2
              i32.load offset=6856
              i32.const 1
              i32.shr_u
              i32.lt_s
              if  ;; label = @6
                local.get 2
                i32.load offset=6848
                local.get 4
                i32.const 52
                i32.mul
                i32.add
                local.tee 4
                local.get 6
                v128.load offset=80 align=4
                v128.store align=4
                local.get 4
                local.get 19
                f32.store offset=24
                local.get 4
                local.get 35
                i64.store offset=16 align=4
                br 1 (;@5;)
              end
              local.get 4
              i32.const 82595524
              i32.ge_u
              if  ;; label = @6
                call $fn_230
                local.get 2
                i32.load offset=6852
                local.set 4
              end
              local.get 2
              i64.const 82595524
              i64.store offset=72
              local.get 2
              i32.const 52
              i32.store offset=64
              local.get 2
              i32.const 160
              i32.add
              local.get 2
              i32.const -64
              i32.sub
              local.get 4
              i32.const 1
              i32.add
              f64.const 0x1.8p+0 (;=1.5;)
              call $fn_220
              local.get 2
              v128.load offset=176 align=8
              local.set 39
              local.get 2
              i32.load offset=160
              local.get 2
              i32.load offset=6852
              i32.const 52
              i32.mul
              i32.add
              local.tee 4
              local.get 35
              i64.store offset=16 align=4
              local.get 4
              local.get 19
              f32.store offset=24
              local.get 4
              local.get 39
              v128.store align=4
              local.get 2
              i64.load offset=160
              local.tee 35
              i64.const 32
              i64.shr_u
              local.set 37
              local.get 35
              i32.wrap_i64
              local.set 3
              block  ;; label = @6
                local.get 2
                i32.load offset=6852
                i32.const 52
                i32.mul
                local.tee 5
                i32.eqz
                br_if 0 (;@6;)
                local.get 5
                i32.eqz
                br_if 0 (;@6;)
                local.get 3
                local.get 2
                i32.load offset=6848
                local.get 5
                memory.copy
              end
              local.get 2
              i32.load8_u offset=6856
              i32.const 1
              i32.and
              if  ;; label = @6
                local.get 2
                i32.load offset=6848
                call $free_if_nonzero_208
              end
              local.get 2
              local.get 3
              i32.store offset=6848
              local.get 2
              local.get 37
              i32.wrap_i64
              i32.const 52
              i32.div_u
              i32.const 1
              i32.shl
              i32.const 1
              i32.or
              i32.store offset=6856
            end
            local.get 2
            local.get 2
            i32.load offset=6852
            i32.const 1
            i32.add
            i32.store offset=6852
            block  ;; label = @5
              local.get 6
              f32.load offset=96
              f32.const 0x1p-1 (;=0.5;)
              f32.mul
              local.tee 21
              f32.const 0x0p+0 (;=0;)
              f32.ne
              if  ;; label = @6
                local.get 0
                i32.load offset=200
                i32.const 2
                i32.eq
                br_if 1 (;@5;)
              end
              f32.const 0x1p-1 (;=0.5;)
              local.get 6
              f32.load offset=116
              f32.div
              local.tee 19
              local.get 21
              local.get 19
              local.get 21
              f32.gt
              select
              local.set 21
            end
            local.get 9
            local.get 2
            i32.load offset=8912
            local.tee 3
            i32.ge_s
            br_if 3 (;@1;)
            local.get 9
            i32.const 1
            i32.add
            local.tee 5
            local.get 3
            i32.ge_s
            br_if 3 (;@1;)
            local.get 9
            i32.const 2
            i32.add
            local.tee 7
            local.get 3
            i32.ge_s
            br_if 3 (;@1;)
            local.get 21
            f32.const 0x0p+0 (;=0;)
            local.get 8
            select
            local.set 27
            local.get 2
            i32.load offset=8908
            local.tee 11
            local.get 5
            i32.const 4
            i32.shl
            i32.add
            local.set 3
            local.get 4
            f32.load offset=24
            local.set 22
            f32.const 0x0p+0 (;=0;)
            local.set 19
            i32.const 0
            local.set 12
            block (result f32)  ;; label = @5
              f32.const 0x0p+0 (;=0;)
              local.get 14
              i32.eqz
              br_if 0 (;@5;)
              drop
              f32.const 0x0p+0 (;=0;)
              local.get 22
              f32.const 0x0p+0 (;=0;)
              f32.gt
              i32.eqz
              br_if 0 (;@5;)
              drop
              f32.const 0x0p+0 (;=0;)
              local.get 22
              local.get 4
              f32.load offset=16
              local.tee 24
              f32.lt
              i32.eqz
              br_if 0 (;@5;)
              drop
              local.get 2
              local.get 4
              i64.load align=4
              local.tee 35
              i64.store offset=176
              local.get 2
              local.get 35
              i64.const 32
              i64.shr_u
              i64.store32 offset=188
              local.get 2
              local.get 4
              f32.load offset=8
              local.tee 23
              local.get 24
              local.get 35
              i32.wrap_i64
              f32.reinterpret_i32
              f32.add
              local.get 22
              f32.sub
              local.tee 24
              local.get 23
              local.get 24
              f32.lt
              select
              f32.store offset=184
              local.get 2
              i32.const 2
              i32.store offset=8924
              local.get 2
              local.get 2
              i32.const 176
              i32.add
              i32.store offset=8920
              local.get 2
              local.get 2
              i64.load offset=8920 align=4
              i64.store offset=56
              local.get 2
              i32.const -64
              i32.sub
              local.get 2
              i32.const 56
              i32.add
              call $fn_458
              block  ;; label = @6
                local.get 2
                i32.load8_u offset=80
                i32.const 1
                i32.eq
                if  ;; label = @7
                  local.get 2
                  local.get 2
                  v128.load offset=64 align=4
                  v128.store offset=160 align=8
                  br 1 (;@6;)
                end
                local.get 2
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store offset=160 align=8
              end
              local.get 3
              local.get 2
              v128.load offset=160 align=8
              v128.store align=4
              local.get 3
              local.get 3
              f32.load
              local.get 27
              f32.sub
              f32.store
              local.get 3
              local.get 3
              f32.load offset=4
              local.get 21
              f32.sub
              f32.store offset=4
              local.get 3
              local.get 27
              local.get 3
              f32.load offset=8
              f32.add
              f32.store offset=8
              local.get 3
              local.get 21
              local.get 3
              f32.load offset=12
              f32.add
              f32.store offset=12
              i32.const 1
              local.set 12
              local.get 4
              f32.load offset=16
              local.get 4
              f32.load offset=20
              f32.add
              local.get 4
              f32.load offset=24
              local.tee 22
              f32.sub
            end
            local.get 4
            f32.load offset=16
            local.set 23
            block  ;; label = @5
              local.get 22
              f32.const 0x0p+0 (;=0;)
              f32.eq
              br_if 0 (;@5;)
              local.get 22
              local.get 23
              f32.ge
              i32.eqz
              br_if 0 (;@5;)
              local.get 23
              local.get 4
              f32.load offset=20
              f32.add
              local.get 22
              f32.sub
              local.set 19
            end
            local.get 4
            f32.load
            local.set 20
            local.get 19
            f32.add
            local.tee 28
            f32.const 0x0p+0 (;=0;)
            f32.ne
            if  ;; label = @5
              local.get 4
              i32.const 0
              i32.store offset=24
              local.get 4
              local.get 28
              local.get 20
              f32.add
              local.tee 20
              f32.store
              f32.const 0x0p+0 (;=0;)
              local.set 22
            end
            f32.const 0x0p+0 (;=0;)
            local.set 24
            f32.const 0x0p+0 (;=0;)
            local.set 25
            f32.const 0x0p+0 (;=0;)
            local.set 19
            local.get 4
            i32.const 8
            i32.add
            f32.load
            local.tee 26
            local.get 20
            f32.le
            i32.eqz
            if  ;; label = @5
              local.get 23
              local.get 4
              f32.load offset=20
              f32.add
              local.tee 19
              local.get 22
              local.get 26
              local.get 20
              f32.sub
              local.tee 22
              local.get 19
              local.get 22
              local.get 19
              f32.div
              f32.floor
              f32.mul
              f32.sub
              f32.add
              local.tee 22
              local.get 19
              local.get 22
              local.get 19
              f32.div
              f32.floor
              f32.mul
              f32.sub
              local.tee 19
              local.get 19
              f32.const 0x0p+0 (;=0;)
              f32.eq
              select
              local.tee 25
              local.get 23
              f32.sub
              f32.const 0x0p+0 (;=0;)
              local.get 23
              local.get 25
              f32.lt
              select
              local.set 19
            end
            local.get 7
            i32.const 4
            i32.shl
            local.get 11
            i32.add
            local.set 5
            local.get 4
            local.get 26
            local.get 19
            f32.sub
            local.tee 22
            f32.store offset=8
            local.get 20
            local.get 22
            f32.ge
            local.tee 7
            i32.const -1
            i32.xor
            local.get 19
            f32.const 0x0p+0 (;=0;)
            f32.eq
            i32.and
            local.get 14
            i32.const 0
            i32.ne
            i32.and
            local.get 23
            local.get 25
            f32.ne
            i32.and
            local.tee 16
            if  ;; label = @5
              local.get 2
              local.get 4
              i64.load offset=8 align=4
              local.tee 35
              i64.store offset=184
              local.get 2
              local.get 35
              i64.const 32
              i64.shr_u
              i64.store32 offset=180
              local.get 2
              local.get 35
              i32.wrap_i64
              f32.reinterpret_i32
              local.get 25
              f32.sub
              f32.store offset=176
              local.get 2
              i32.const 2
              i32.store offset=8924
              local.get 2
              local.get 2
              i32.const 176
              i32.add
              i32.store offset=8920
              local.get 2
              local.get 2
              i64.load offset=8920 align=4
              i64.store offset=48
              local.get 2
              i32.const -64
              i32.sub
              local.get 2
              i32.const 48
              i32.add
              call $fn_458
              block  ;; label = @6
                local.get 2
                i32.load8_u offset=80
                i32.const 1
                i32.eq
                if  ;; label = @7
                  local.get 2
                  local.get 2
                  v128.load offset=64 align=4
                  v128.store offset=160 align=8
                  br 1 (;@6;)
                end
                local.get 2
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store offset=160 align=8
              end
              local.get 5
              local.get 2
              v128.load offset=160 align=8
              v128.store align=4
              local.get 5
              local.get 5
              f32.load
              local.get 27
              f32.sub
              f32.store
              local.get 5
              local.get 5
              f32.load offset=4
              local.get 21
              f32.sub
              f32.store offset=4
              local.get 5
              local.get 27
              local.get 5
              f32.load offset=8
              f32.add
              f32.store offset=8
              local.get 5
              local.get 21
              local.get 5
              f32.load offset=12
              f32.add
              f32.store offset=12
              local.get 4
              local.get 4
              f32.load offset=8
              local.get 25
              local.get 4
              f32.load offset=20
              f32.add
              local.tee 24
              f32.sub
              local.tee 19
              f32.store offset=8
              local.get 19
              local.get 4
              f32.load
              local.tee 19
              f32.le
              local.get 20
              local.get 22
              f32.ge
              i32.or
              local.set 7
              local.get 4
              f32.load offset=8
              local.set 22
              local.get 19
              local.set 20
              local.get 24
              local.set 19
            end
            local.get 20
            local.get 22
            f32.eq
            if  ;; label = @5
              local.get 8
              i32.eqz
              local.get 19
              f32.const 0x0p+0 (;=0;)
              f32.eq
              local.get 28
              f32.const 0x0p+0 (;=0;)
              f32.ne
              i32.and
              i32.or
              local.get 7
              i32.and
              local.set 7
            end
            block (result f32)  ;; label = @5
              local.get 28
              f32.const 0x0p+0 (;=0;)
              f32.eq
              if  ;; label = @6
                local.get 4
                f32.load offset=24
                br 1 (;@5;)
              end
              local.get 4
              i32.const 0
              i32.store offset=24
              f32.const 0x0p+0 (;=0;)
            end
            local.get 4
            local.get 4
            f32.load offset=16
            local.get 6
            f32.load offset=112
            f32.mul
            local.tee 25
            f32.store offset=16
            local.get 4
            local.get 4
            f32.load offset=20
            local.get 6
            f32.load offset=112
            f32.mul
            local.tee 19
            f32.store offset=20
            local.get 6
            f32.load offset=96
            local.get 6
            f32.load offset=116
            f32.mul
            local.tee 23
            f32.const 0x1p+0 (;=1;)
            local.get 23
            local.get 23
            f32.const 0x1p+0 (;=1;)
            f32.lt
            select
            local.get 14
            select
            f32.const 0x1p+0 (;=1;)
            local.get 23
            f32.const 0x0p+0 (;=0;)
            f32.ne
            select
            local.set 29
            local.get 6
            f32.load offset=112
            local.get 8
            i32.const 2
            i32.eq
            if  ;; label = @5
              local.get 4
              local.get 19
              local.get 29
              f32.sub
              local.tee 19
              f32.store offset=20
              local.get 4
              local.get 25
              local.get 29
              f32.add
              f32.store offset=16
            end
            f32.const 0x0p+0 (;=0;)
            local.set 25
            f32.const 0x0p+0 (;=0;)
            local.set 23
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 0
                  i32.load offset=200
                  i32.const 1
                  i32.sub
                  br_table 0 (;@7;) 1 (;@6;) 2 (;@5;)
                end
                f32.const 0x1p-1 (;=0.5;)
                local.set 25
                f32.const 0x1p-1 (;=0.5;)
                local.set 23
                br 1 (;@5;)
              end
              local.get 31
              local.set 23
            end
            f32.mul
            local.get 19
            f32.const 0x1p-1 (;=0.5;)
            f32.mul
            local.get 29
            f32.const 0x1p-1 (;=0.5;)
            f32.mul
            local.set 26
            local.get 6
            f32.load offset=116
            local.set 33
            local.get 6
            f32.load offset=112
            local.set 34
            block  ;; label = @5
              local.get 14
              i32.eqz
              br_if 0 (;@5;)
              local.get 19
              f32.const 0x0p+0 (;=0;)
              f32.le
              i32.eqz
              br_if 0 (;@5;)
              local.get 4
              local.get 24
              local.get 22
              f32.add
              f32.store offset=8
              local.get 4
              local.get 20
              local.get 28
              f32.const 0x0p+0 (;=0;)
              local.get 12
              select
              f32.sub
              f32.store
              local.get 2
              i32.const 2
              i32.store offset=164
              local.get 2
              local.get 4
              i32.store offset=160
              local.get 2
              local.get 2
              i64.load offset=160 align=4
              i64.store offset=40
              local.get 2
              i32.const -64
              i32.sub
              local.get 2
              i32.const 40
              i32.add
              call $fn_458
              block  ;; label = @6
                local.get 2
                i32.load8_u offset=80
                i32.const 1
                i32.eq
                if  ;; label = @7
                  local.get 2
                  local.get 2
                  v128.load offset=64 align=4
                  v128.store offset=176 align=8
                  br 1 (;@6;)
                end
                local.get 2
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store offset=176 align=8
              end
              local.get 3
              local.get 2
              v128.load offset=176 align=8
              v128.store align=4
              local.get 3
              local.get 3
              f32.load
              local.get 27
              f32.sub
              f32.store
              local.get 3
              local.get 3
              f32.load offset=4
              local.get 21
              f32.sub
              f32.store offset=4
              local.get 3
              local.get 27
              local.get 3
              f32.load offset=8
              f32.add
              f32.store offset=8
              local.get 3
              local.get 21
              local.get 3
              f32.load offset=12
              f32.add
              f32.store offset=12
              local.get 2
              i32.const 2
              i32.store offset=156
              local.get 2
              i32.const 2
              i32.store offset=148
              local.get 2
              local.get 4
              i32.store offset=144
              local.get 2
              local.get 2
              i32.const -64
              i32.sub
              i32.store offset=152
              local.get 2
              local.get 2
              i64.load offset=152 align=4
              i64.store offset=32
              local.get 2
              local.get 2
              i64.load offset=144 align=4
              i64.store offset=24
              local.get 6
              i32.const 40
              i32.add
              local.get 2
              i32.const 32
              i32.add
              local.get 2
              i32.const 24
              i32.add
              call $fn_362
              local.get 4
              local.get 26
              local.get 26
              f32.add
              local.get 2
              f32.load offset=64
              local.get 2
              f32.load offset=72
              f32.sub
              local.get 2
              f32.load offset=68
              local.get 2
              f32.load offset=76
              f32.sub
              call $fn_330
              local.tee 19
              f32.add
              local.get 19
              local.get 8
              select
              f32.store offset=16
              i32.const 0
              local.set 16
              i32.const 1
              local.set 7
              i32.const 1
              local.set 12
            end
            f32.add
            local.set 19
            local.get 12
            i64.extend_i32_u
            local.get 36
            i64.extend32_s
            local.get 7
            i32.const -1
            i32.xor
            i64.extend_i32_u
            i64.const 1
            i64.and
            i64.add
            local.tee 35
            i64.extend32_s
            i64.add
            local.tee 36
            i64.const 2147483648
            i64.add
            local.get 16
            i64.extend_i32_u
            local.get 36
            i64.extend32_s
            i64.add
            local.tee 36
            i64.const 2147483648
            i64.add
            local.set 38
            block  ;; label = @5
              local.get 13
              br_if 0 (;@5;)
              local.get 6
              f32.load offset=96
              f32.const 0x0p+0 (;=0;)
              f32.eq
              br_if 0 (;@5;)
              local.get 19
              local.get 26
              f32.sub
              local.set 19
            end
            local.get 23
            local.get 33
            f32.div
            local.set 24
            local.get 25
            local.get 34
            f32.div
            local.set 23
            local.get 7
            i32.eqz
            if  ;; label = @5
              local.get 2
              i32.const 2
              i32.store offset=140
              local.get 2
              i32.const 2
              i32.store offset=132
              local.get 2
              local.get 4
              i32.store offset=128
              local.get 2
              local.get 2
              i32.const -64
              i32.sub
              i32.store offset=136
              local.get 2
              local.get 2
              i64.load offset=136 align=4
              i64.store offset=16
              local.get 2
              local.get 2
              i64.load offset=128 align=4
              i64.store offset=8
              local.get 6
              i32.const 40
              i32.add
              local.get 2
              i32.const 16
              i32.add
              local.get 2
              i32.const 8
              i32.add
              call $fn_362
              local.get 4
              local.get 26
              local.get 26
              f32.add
              local.get 2
              f32.load offset=64
              local.get 2
              f32.load offset=72
              f32.sub
              local.get 2
              f32.load offset=68
              local.get 2
              f32.load offset=76
              f32.sub
              call $fn_330
              local.tee 20
              f32.add
              local.get 20
              local.get 8
              select
              f32.store offset=36
              local.get 4
              f32.load offset=8
              local.set 20
              local.get 4
              f32.load
              local.set 22
              local.get 4
              f32.load offset=4
              local.set 26
              local.get 11
              local.get 9
              i32.const 4
              i32.shl
              i32.add
              local.tee 11
              local.get 21
              local.get 24
              f32.add
              local.tee 21
              local.get 4
              f32.load offset=12
              f32.add
              f32.store offset=12
              local.get 11
              local.get 20
              local.get 27
              local.get 23
              f32.add
              local.tee 20
              f32.add
              f32.store offset=8
              local.get 11
              local.get 26
              local.get 21
              f32.sub
              f32.store offset=4
              local.get 11
              local.get 22
              local.get 20
              f32.sub
              f32.store
            end
            local.get 12
            if  ;; label = @5
              local.get 3
              local.get 3
              f32.load
              local.get 23
              f32.sub
              f32.store
              local.get 3
              local.get 3
              f32.load offset=4
              local.get 24
              f32.sub
              f32.store offset=4
              local.get 3
              local.get 23
              local.get 3
              f32.load offset=8
              f32.add
              f32.store offset=8
              local.get 3
              local.get 24
              local.get 3
              f32.load offset=12
              f32.add
              f32.store offset=12
            end
            local.get 16
            if  ;; label = @5
              local.get 5
              local.get 5
              f32.load
              local.get 23
              f32.sub
              f32.store
              local.get 5
              local.get 5
              f32.load offset=4
              local.get 24
              f32.sub
              f32.store offset=4
              local.get 5
              local.get 23
              local.get 5
              f32.load offset=8
              f32.add
              f32.store offset=8
              local.get 5
              local.get 24
              local.get 5
              f32.load offset=12
              f32.add
              f32.store offset=12
            end
            local.get 9
            i32.const 3
            i32.add
            local.set 9
            i64.const 4294967296
            i64.lt_u
            local.get 38
            i64.const 4294967296
            i64.lt_u
            i32.and
            local.get 35
            i64.const 2147483648
            i64.add
            i64.const 4294967296
            i64.lt_u
            i32.and
            local.get 18
            i32.and
            local.set 18
            local.get 4
            local.get 25
            f32.store offset=40
            local.get 4
            local.get 19
            f32.store offset=28
            local.get 6
            f32.load offset=116
            local.set 19
            local.get 4
            local.get 12
            i32.store8 offset=49
            local.get 4
            local.get 29
            f32.store offset=32
            local.get 4
            local.get 19
            f32.store offset=44
            local.get 4
            local.get 16
            i32.store8 offset=50
            local.get 4
            local.get 7
            i32.store8 offset=48
            local.get 15
            i32.const 1
            i32.add
            local.tee 15
            local.get 10
            i32.ne
            br_if 0 (;@4;)
          end
          i32.const 0
          local.get 18
          i32.eqz
          br_if 0 (;@3;)
          drop
          i32.const 1
          local.get 36
          i32.wrap_i64
          local.tee 4
          i32.eqz
          br_if 0 (;@3;)
          drop
          local.get 2
          local.get 2
          i32.const 176
          i32.add
          local.get 1
          local.get 0
          i32.load offset=176
          i32.load offset=132
          i32.load offset=20
          local.get 4
          call $fn_1847
          local.tee 9
          i32.load
          local.tee 8
          i32.store offset=160
          local.get 8
          if  ;; label = @4
            i32.const 0
            local.set 4
            i32.const 0
            local.set 1
            loop  ;; label = @5
              local.get 4
              local.get 0
              i32.load offset=160
              i32.ge_s
              br_if 4 (;@1;)
              local.get 4
              local.get 2
              i32.load offset=6852
              i32.ge_s
              br_if 4 (;@1;)
              local.get 0
              i32.load offset=156
              local.get 4
              i32.const 120
              i32.mul
              i32.add
              local.set 5
              block  ;; label = @6
                local.get 4
                i32.const 52
                i32.mul
                local.tee 7
                local.get 2
                i32.load offset=6848
                i32.add
                local.tee 3
                i32.load8_u offset=48
                br_if 0 (;@6;)
                local.get 17
                if  ;; label = @7
                  local.get 1
                  local.get 2
                  i32.load offset=8912
                  i32.ge_s
                  br_if 6 (;@1;)
                  local.get 2
                  i32.load offset=8908
                  local.get 1
                  i32.const 4
                  i32.shl
                  i32.add
                  local.get 2
                  i32.const 160
                  i32.add
                  local.get 5
                  i32.const 40
                  i32.add
                  local.get 3
                  f32.load offset=28
                  local.get 3
                  f32.load offset=40
                  local.get 3
                  f32.load offset=36
                  local.get 3
                  f32.load offset=16
                  local.get 3
                  f32.load offset=20
                  local.get 3
                  f32.load offset=32
                  local.get 3
                  f32.load offset=44
                  local.get 13
                  call $fn_3740
                  br 1 (;@6;)
                end
                local.get 1
                local.get 2
                i32.load offset=8912
                i32.ge_s
                br_if 5 (;@1;)
                local.get 2
                i32.const -64
                i32.sub
                local.get 2
                i32.load offset=8908
                local.get 1
                i32.const 4
                i32.shl
                i32.add
                local.get 5
                i32.const 40
                i32.add
                call $fn_446
                local.get 2
                f32.load offset=64
                local.set 20
                block  ;; label = @7
                  local.get 2
                  i32.load offset=112
                  i32.const 3
                  i32.eq
                  if  ;; label = @8
                    local.get 2
                    f32.load offset=80
                    local.get 2
                    f32.load offset=96
                    local.tee 19
                    f32.div
                    local.set 21
                    local.get 20
                    local.get 19
                    f32.div
                    local.set 20
                    br 1 (;@7;)
                  end
                  local.get 2
                  f32.load offset=80
                  local.set 21
                end
                local.get 2
                local.get 2
                i32.load offset=160
                local.tee 3
                i32.const 8
                i32.add
                i32.store offset=160
                local.get 3
                local.get 21
                f32.store offset=4 align=1
                local.get 3
                local.get 20
                f32.store align=1
                local.get 2
                f32.load offset=68
                local.set 20
                block  ;; label = @7
                  local.get 2
                  i32.load offset=112
                  i32.const 3
                  i32.eq
                  if  ;; label = @8
                    local.get 2
                    f32.load offset=84
                    local.get 2
                    f32.load offset=100
                    local.tee 19
                    f32.div
                    local.set 21
                    local.get 20
                    local.get 19
                    f32.div
                    local.set 20
                    br 1 (;@7;)
                  end
                  local.get 2
                  f32.load offset=84
                  local.set 21
                end
                local.get 2
                local.get 2
                i32.load offset=160
                local.tee 3
                i32.const 8
                i32.add
                i32.store offset=160
                local.get 3
                local.get 21
                f32.store offset=4 align=1
                local.get 3
                local.get 20
                f32.store align=1
                local.get 2
                f32.load offset=72
                local.set 20
                block  ;; label = @7
                  local.get 2
                  i32.load offset=112
                  i32.const 3
                  i32.eq
                  if  ;; label = @8
                    local.get 2
                    f32.load offset=88
                    local.get 2
                    f32.load offset=104
                    local.tee 19
                    f32.div
                    local.set 21
                    local.get 20
                    local.get 19
                    f32.div
                    local.set 20
                    br 1 (;@7;)
                  end
                  local.get 2
                  f32.load offset=88
                  local.set 21
                end
                local.get 2
                local.get 2
                i32.load offset=160
                local.tee 3
                i32.const 8
                i32.add
                i32.store offset=160
                local.get 3
                local.get 21
                f32.store offset=4 align=1
                local.get 3
                local.get 20
                f32.store align=1
                local.get 2
                f32.load offset=76
                local.set 20
                block  ;; label = @7
                  local.get 2
                  i32.load offset=112
                  i32.const 3
                  i32.eq
                  if  ;; label = @8
                    local.get 2
                    f32.load offset=92
                    local.get 2
                    f32.load offset=108
                    local.tee 19
                    f32.div
                    local.set 21
                    local.get 20
                    local.get 19
                    f32.div
                    local.set 20
                    br 1 (;@7;)
                  end
                  local.get 2
                  f32.load offset=92
                  local.set 21
                end
                local.get 2
                local.get 2
                i32.load offset=160
                local.tee 3
                i32.const 8
                i32.add
                i32.store offset=160
                local.get 3
                local.get 21
                f32.store offset=4 align=1
                local.get 3
                local.get 20
                f32.store align=1
              end
              local.get 4
              local.get 2
              i32.load offset=6852
              i32.ge_s
              br_if 4 (;@1;)
              block  ;; label = @6
                local.get 2
                i32.load offset=6848
                local.get 7
                i32.add
                local.tee 3
                i32.load8_u offset=49
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 1
                i32.const 1
                i32.add
                local.set 6
                local.get 17
                if  ;; label = @7
                  local.get 6
                  local.get 2
                  i32.load offset=8912
                  i32.ge_s
                  br_if 6 (;@1;)
                  local.get 2
                  i32.load offset=8908
                  local.get 6
                  i32.const 4
                  i32.shl
                  i32.add
                  local.get 2
                  i32.const 160
                  i32.add
                  local.get 5
                  i32.const 40
                  i32.add
                  local.get 3
                  f32.load offset=28
                  local.get 3
                  f32.load offset=40
                  local.get 3
                  f32.load offset=16
                  local.tee 19
                  local.get 19
                  local.get 3
                  f32.load offset=20
                  local.get 3
                  f32.load offset=32
                  local.get 3
                  f32.load offset=44
                  local.get 13
                  call $fn_3740
                  br 1 (;@6;)
                end
                local.get 6
                local.get 2
                i32.load offset=8912
                i32.ge_s
                br_if 5 (;@1;)
                local.get 2
                i32.const -64
                i32.sub
                local.get 2
                i32.load offset=8908
                local.get 6
                i32.const 4
                i32.shl
                i32.add
                local.get 5
                i32.const 40
                i32.add
                call $fn_446
                local.get 2
                f32.load offset=64
                local.set 20
                block  ;; label = @7
                  local.get 2
                  i32.load offset=112
                  i32.const 3
                  i32.eq
                  if  ;; label = @8
                    local.get 2
                    f32.load offset=80
                    local.get 2
                    f32.load offset=96
                    local.tee 19
                    f32.div
                    local.set 21
                    local.get 20
                    local.get 19
                    f32.div
                    local.set 20
                    br 1 (;@7;)
                  end
                  local.get 2
                  f32.load offset=80
                  local.set 21
                end
                local.get 2
                local.get 2
                i32.load offset=160
                local.tee 3
                i32.const 8
                i32.add
                i32.store offset=160
                local.get 3
                local.get 21
                f32.store offset=4 align=1
                local.get 3
                local.get 20
                f32.store align=1
                local.get 2
                f32.load offset=68
                local.set 20
                block  ;; label = @7
                  local.get 2
                  i32.load offset=112
                  i32.const 3
                  i32.eq
                  if  ;; label = @8
                    local.get 2
                    f32.load offset=84
                    local.get 2
                    f32.load offset=100
                    local.tee 19
                    f32.div
                    local.set 21
                    local.get 20
                    local.get 19
                    f32.div
                    local.set 20
                    br 1 (;@7;)
                  end
                  local.get 2
                  f32.load offset=84
                  local.set 21
                end
                local.get 2
                local.get 2
                i32.load offset=160
                local.tee 3
                i32.const 8
                i32.add
                i32.store offset=160
                local.get 3
                local.get 21
                f32.store offset=4 align=1
                local.get 3
                local.get 20
                f32.store align=1
                local.get 2
                f32.load offset=72
                local.set 20
                block  ;; label = @7
                  local.get 2
                  i32.load offset=112
                  i32.const 3
                  i32.eq
                  if  ;; label = @8
                    local.get 2
                    f32.load offset=88
                    local.get 2
                    f32.load offset=104
                    local.tee 19
                    f32.div
                    local.set 21
                    local.get 20
                    local.get 19
                    f32.div
                    local.set 20
                    br 1 (;@7;)
                  end
                  local.get 2
                  f32.load offset=88
                  local.set 21
                end
                local.get 2
                local.get 2
                i32.load offset=160
                local.tee 3
                i32.const 8
                i32.add
                i32.store offset=160
                local.get 3
                local.get 21
                f32.store offset=4 align=1
                local.get 3
                local.get 20
                f32.store align=1
                local.get 2
                f32.load offset=76
                local.set 20
                block  ;; label = @7
                  local.get 2
                  i32.load offset=112
                  i32.const 3
                  i32.eq
                  if  ;; label = @8
                    local.get 2
                    f32.load offset=92
                    local.get 2
                    f32.load offset=108
                    local.tee 19
                    f32.div
                    local.set 21
                    local.get 20
                    local.get 19
                    f32.div
                    local.set 20
                    br 1 (;@7;)
                  end
                  local.get 2
                  f32.load offset=92
                  local.set 21
                end
                local.get 2
                local.get 2
                i32.load offset=160
                local.tee 3
                i32.const 8
                i32.add
                i32.store offset=160
                local.get 3
                local.get 21
                f32.store offset=4 align=1
                local.get 3
                local.get 20
                f32.store align=1
              end
              local.get 4
              local.get 2
              i32.load offset=6852
              i32.ge_s
              br_if 4 (;@1;)
              block  ;; label = @6
                local.get 2
                i32.load offset=6848
                local.get 7
                i32.add
                local.tee 3
                i32.load8_u offset=50
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 1
                i32.const 2
                i32.add
                local.set 6
                local.get 17
                if  ;; label = @7
                  local.get 6
                  local.get 2
                  i32.load offset=8912
                  i32.ge_s
                  br_if 6 (;@1;)
                  local.get 2
                  i32.load offset=8908
                  local.get 6
                  i32.const 4
                  i32.shl
                  i32.add
                  local.get 2
                  i32.const 160
                  i32.add
                  local.get 5
                  i32.const 40
                  i32.add
                  local.get 3
                  f32.load offset=28
                  local.get 3
                  f32.load offset=40
                  local.get 3
                  f32.load offset=16
                  local.tee 19
                  local.get 19
                  local.get 3
                  f32.load offset=20
                  local.get 3
                  f32.load offset=32
                  local.get 3
                  f32.load offset=44
                  local.get 13
                  call $fn_3740
                  br 1 (;@6;)
                end
                local.get 6
                local.get 2
                i32.load offset=8912
                i32.ge_s
                br_if 5 (;@1;)
                local.get 2
                i32.const -64
                i32.sub
                local.get 2
                i32.load offset=8908
                local.get 6
                i32.const 4
                i32.shl
                i32.add
                local.get 5
                i32.const 40
                i32.add
                call $fn_446
                local.get 2
                f32.load offset=64
                local.set 20
                block  ;; label = @7
                  local.get 2
                  i32.load offset=112
                  i32.const 3
                  i32.eq
                  if  ;; label = @8
                    local.get 2
                    f32.load offset=80
                    local.get 2
                    f32.load offset=96
                    local.tee 19
                    f32.div
                    local.set 21
                    local.get 20
                    local.get 19
                    f32.div
                    local.set 20
                    br 1 (;@7;)
                  end
                  local.get 2
                  f32.load offset=80
                  local.set 21
                end
                local.get 2
                local.get 2
                i32.load offset=160
                local.tee 3
                i32.const 8
                i32.add
                i32.store offset=160
                local.get 3
                local.get 21
                f32.store offset=4 align=1
                local.get 3
                local.get 20
                f32.store align=1
                local.get 2
                f32.load offset=68
                local.set 20
                block  ;; label = @7
                  local.get 2
                  i32.load offset=112
                  i32.const 3
                  i32.eq
                  if  ;; label = @8
                    local.get 2
                    f32.load offset=84
                    local.get 2
                    f32.load offset=100
                    local.tee 19
                    f32.div
                    local.set 21
                    local.get 20
                    local.get 19
                    f32.div
                    local.set 20
                    br 1 (;@7;)
                  end
                  local.get 2
                  f32.load offset=84
                  local.set 21
                end
                local.get 2
                local.get 2
                i32.load offset=160
                local.tee 3
                i32.const 8
                i32.add
                i32.store offset=160
                local.get 3
                local.get 21
                f32.store offset=4 align=1
                local.get 3
                local.get 20
                f32.store align=1
                local.get 2
                f32.load offset=72
                local.set 20
                block  ;; label = @7
                  local.get 2
                  i32.load offset=112
                  i32.const 3
                  i32.eq
                  if  ;; label = @8
                    local.get 2
                    f32.load offset=88
                    local.get 2
                    f32.load offset=104
                    local.tee 19
                    f32.div
                    local.set 21
                    local.get 20
                    local.get 19
                    f32.div
                    local.set 20
                    br 1 (;@7;)
                  end
                  local.get 2
                  f32.load offset=88
                  local.set 21
                end
                local.get 2
                local.get 2
                i32.load offset=160
                local.tee 3
                i32.const 8
                i32.add
                i32.store offset=160
                local.get 3
                local.get 21
                f32.store offset=4 align=1
                local.get 3
                local.get 20
                f32.store align=1
                local.get 2
                f32.load offset=76
                local.set 20
                block  ;; label = @7
                  local.get 2
                  i32.load offset=112
                  i32.const 3
                  i32.eq
                  if  ;; label = @8
                    local.get 2
                    f32.load offset=92
                    local.get 2
                    f32.load offset=108
                    local.tee 19
                    f32.div
                    local.set 21
                    local.get 20
                    local.get 19
                    f32.div
                    local.set 20
                    br 1 (;@7;)
                  end
                  local.get 2
                  f32.load offset=92
                  local.set 21
                end
                local.get 2
                local.get 2
                i32.load offset=160
                local.tee 3
                i32.const 8
                i32.add
                i32.store offset=160
                local.get 3
                local.get 21
                f32.store offset=4 align=1
                local.get 3
                local.get 20
                f32.store align=1
              end
              local.get 1
              i32.const 3
              i32.add
              local.set 1
              local.get 4
              i32.const 1
              i32.add
              local.tee 4
              local.get 10
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 0
            local.get 9
            i32.load offset=4
            i32.store offset=172
          end
          local.get 8
          i32.const 0
          i32.ne
        end
        local.set 4
        local.get 2
        i32.load8_u offset=6856
        i32.const 1
        i32.and
        if  ;; label = @3
          local.get 2
          i32.load offset=6848
          call $free_if_nonzero_208
        end
        local.get 2
        i32.load8_u offset=8916
        i32.const 1
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.load offset=8908
        call $free_if_nonzero_208
      end
      local.get 2
      i32.const 8928
      i32.add
      global.set 0
      local.get 4
      return
    end
    unreachable)
  ;; Function 12239
  ;; Public source: skgpu::ganesh::DashOp::(anonymous namespace)::DashOpImpl::onCreateProgramInfo(GrCaps const*, SkArenaAlloc*, GrSurfaceProxyView const&, bool, GrAppliedClip&&, GrDstProxyView const&, GrXferBarrierFlags, GrLoadOp) | src/gpu/ganesh/ops/DashOp.cpp | match: close
  ;; Initial table slot: 8322
  (func $fn_12239 (type 21) (param i32 i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 f32 v128 v128 v128)
    global.get 0
    i32.const -64
    i32.add
    local.tee 10
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              i32.load8_u offset=220
              local.tee 9
              i32.const 2
              i32.and
              if  ;; label = @6
                local.get 0
                i32.load offset=160
                i32.const 0
                i32.le_s
                br_if 1 (;@5;)
                local.get 0
                i32.load offset=200
                local.set 14
                local.get 0
                i32.load offset=196
                local.set 11
                block (result v128)  ;; label = @7
                  local.get 9
                  i32.const 1
                  i32.and
                  local.tee 15
                  i32.eqz
                  if  ;; label = @8
                    f32.const 0x1p+0 (;=1;)
                    local.set 16
                    i32.const 16
                    local.set 13
                    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                    local.tee 17
                    br 1 (;@7;)
                  end
                  local.get 10
                  i32.const 16
                  i32.add
                  local.get 0
                  i32.load offset=156
                  call $fn_303
                  local.get 10
                  i32.load8_u offset=56
                  i32.const 1
                  i32.ne
                  br_if 3 (;@4;)
                  local.get 10
                  i32.load offset=52
                  local.set 13
                  local.get 10
                  f32.load offset=48
                  local.set 16
                  local.get 10
                  v128.load offset=16
                  local.set 17
                  local.get 10
                  v128.load offset=32
                end
                local.set 18
                local.get 2
                i32.const 161
                i32.const 4
                call $fn_261
                local.set 9
                local.get 2
                i32.load offset=4
                local.set 12
                local.get 2
                local.get 9
                i32.const 156
                i32.add
                i32.store offset=4
                local.get 2
                i32.const 8311
                i32.const 8312
                local.get 11
                i32.const 1
                i32.eq
                local.tee 11
                select
                local.get 9
                local.get 12
                i32.sub
                call $fn_262
                local.get 9
                i32.const 12
                i32.const 13
                local.get 11
                select
                i32.store offset=4
                local.get 9
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store offset=8 align=4
                local.get 9
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store offset=24 align=4
                local.get 9
                i32.const 0
                i32.store offset=40
                local.get 9
                i32.const 1835588
                i32.store
                local.get 9
                local.tee 12
                i32.const 1846632
                i32.const 1846688
                local.get 11
                select
                i32.store
                local.get 0
                v128.load offset=180 align=4
                local.set 19
                local.get 9
                i32.const 34884
                i32.store offset=124
                local.get 9
                i32.const 1
                i32.store offset=120
                local.get 9
                i32.const 14
                i32.store8 offset=116
                local.get 9
                i32.const 1
                i32.store offset=112
                local.get 9
                i32.const 47239
                i32.store offset=108
                local.get 9
                local.get 14
                i32.store offset=104
                local.get 9
                local.get 15
                i32.store8 offset=100
                local.get 9
                local.get 13
                i32.store offset=96
                local.get 9
                local.get 16
                f32.store offset=92
                local.get 9
                local.get 18
                v128.store offset=76 align=4
                local.get 9
                local.get 17
                v128.store offset=60 align=4
                local.get 9
                local.get 19
                v128.store offset=44 align=4
                local.get 9
                i32.const 22
                i32.store8 offset=132
                local.get 9
                i32.const 2
                i32.store offset=128
                local.get 9
                i32.const 34897
                i32.const 31740
                local.get 11
                select
                i32.store offset=140
                local.get 9
                i32.const 1
                i32.store offset=136
                local.get 9
                i32.const 21
                i32.const 23
                local.get 11
                select
                i32.store8 offset=148
                local.get 9
                i32.const 1
                i32.const 3
                local.get 11
                select
                i32.store offset=144
                local.get 9
                i32.const 1
                i32.store offset=152
                local.get 9
                i32.const 8
                i32.add
                local.get 9
                i32.const 108
                i32.add
                i32.const 3
                call $fn_501
                br 4 (;@2;)
              end
              local.get 10
              i32.const 0
              i32.store offset=16
              local.get 10
              local.get 0
              v128.load offset=180 align=4
              v128.store offset=20 align=4
              local.get 10
              i32.const 255
              i32.store8 offset=12
              local.get 10
              i32.const 0
              i32.store offset=8
              local.get 10
              i32.const 0
              i32.store offset=4
              local.get 10
              local.get 9
              i32.const 1
              i32.and
              i32.store
              local.get 0
              i32.load offset=160
              i32.const 0
              i32.le_s
              br_if 0 (;@5;)
              local.get 2
              local.get 10
              i32.const 16
              i32.add
              local.get 10
              i32.const 8
              i32.add
              local.get 10
              local.get 0
              i32.load offset=156
              call $fn_3782
              local.tee 12
              br_if 3 (;@2;)
              br 2 (;@3;)
            end
            unreachable
          end
          i32.const 116356
          i32.const 0
          call $fn_423
        end
        i32.const 116874
        i32.const 0
        call $fn_423
        br 1 (;@1;)
      end
      local.get 0
      local.get 1
      local.get 2
      local.get 3
      local.get 4
      local.get 5
      local.get 6
      local.get 12
      local.get 0
      i32.const 204
      i32.add
      i32.const 0
      local.get 7
      local.get 8
      i32.const 0
      local.get 0
      i32.load offset=168
      call $fn_1846
      i32.store offset=176
    end
    local.get 10
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 12240
  ;; Public source: skgpu::ganesh::DashOp::(anonymous namespace)::DashOpImpl::fixedFunctionFlags() const | src/gpu/ganesh/ops/DashOp.cpp | match: exact
  ;; Initial table slot: 8320
  (func $fn_12240 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=200
    i32.const 2
    i32.eq
    local.tee 1
    local.get 1
    i32.const 2
    i32.or
    local.get 0
    i32.load offset=168
    i32.const 1838316
    i32.load
    i32.eq
    select)
  ;; Function 12241
  ;; Public source: skgpu::ganesh::DashOp::(anonymous namespace)::DashOpImpl::finalize(GrCaps const&, GrAppliedClip const*, GrClampType) | src/gpu/ganesh/ops/DashOp.cpp | match: exact
  ;; Initial table slot: 8319
  (func $fn_12241 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    local.get 1
    v128.load offset=180 align=4
    v128.store offset=16 align=4
    local.get 5
    i32.const 3
    i32.const 1
    local.get 1
    f32.load offset=192
    f32.const 0x1p+0 (;=1;)
    f32.eq
    select
    i32.store offset=12
    local.get 1
    i32.load offset=168
    local.set 6
    local.get 0
    local.get 1
    i32.const 204
    i32.add
    local.get 5
    i32.const 12
    i32.add
    i32.const 1
    local.get 3
    local.get 2
    local.get 4
    local.get 1
    i32.const 180
    i32.add
    call $fn_1269
    local.get 1
    local.get 1
    i32.load8_u offset=220
    i32.const 254
    i32.and
    local.get 0
    i32.load8_u
    i32.const 1
    i32.and
    i32.or
    i32.store8 offset=220
    local.get 5
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 12242
  ;; Public source: skgpu::ganesh::DashOp::(anonymous namespace)::DashOpImpl::onCombineIfPossible(GrOp*, SkArenaAlloc*, GrCaps const&) | src/gpu/ganesh/ops/DashOp.cpp | match: exact
  ;; Initial table slot: 8317
  (func $fn_12242 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 4
    global.set 0
    i32.const 2
    local.set 7
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.const 204
        i32.add
        local.get 1
        i32.const 204
        i32.add
        call $fn_1849
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=200
        local.get 1
        i32.load offset=200
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        i32.load8_u offset=220
        local.tee 2
        local.get 1
        i32.load8_u offset=220
        i32.xor
        i32.const 2
        i32.and
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=196
        local.get 1
        i32.load offset=196
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        f32.load offset=192
        local.get 1
        f32.load offset=192
        f32.ne
        br_if 0 (;@2;)
        local.get 0
        f32.load offset=180
        local.get 1
        f32.load offset=180
        f32.ne
        br_if 0 (;@2;)
        local.get 0
        f32.load offset=184
        local.get 1
        f32.load offset=184
        f32.ne
        br_if 0 (;@2;)
        local.get 0
        f32.load offset=188
        local.get 1
        f32.load offset=188
        f32.ne
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 2
          i32.const 1
          i32.and
          i32.eqz
          if  ;; label = @4
            local.get 1
            i32.load offset=160
            local.set 2
            local.get 0
            i32.load offset=160
            local.set 3
            local.get 1
            i32.load offset=156
            local.set 5
            br 1 (;@3;)
          end
          local.get 0
          i32.load offset=160
          local.tee 3
          i32.const 0
          i32.le_s
          br_if 2 (;@1;)
          local.get 1
          i32.load offset=160
          local.tee 2
          i32.const 0
          i32.le_s
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=156
          local.tee 8
          local.get 1
          i32.load offset=156
          local.tee 5
          i32.eq
          br_if 0 (;@3;)
          local.get 8
          local.get 5
          i32.const 36
          call $fn_219
          br_if 1 (;@2;)
        end
        block  ;; label = @3
          local.get 2
          local.get 0
          i32.load offset=164
          i32.const 1
          i32.shr_u
          local.get 3
          i32.sub
          i32.le_s
          if  ;; label = @4
            local.get 0
            i32.load offset=156
            local.set 1
            br 1 (;@3;)
          end
          i32.const 35791394
          local.get 3
          i32.sub
          local.get 2
          i32.lt_s
          if  ;; label = @4
            call $fn_230
            local.get 0
            i32.load offset=160
            local.set 3
          end
          local.get 4
          i64.const 35791394
          i64.store offset=24
          local.get 4
          i32.const 120
          i32.store offset=16
          local.get 4
          i32.const 8
          i32.add
          local.get 4
          i32.const 16
          i32.add
          local.get 2
          local.get 3
          i32.add
          f64.const 0x1.8p+0 (;=1.5;)
          call $fn_220
          local.get 4
          i32.load offset=12
          local.set 7
          local.get 4
          i32.load offset=8
          local.set 1
          block  ;; label = @4
            local.get 0
            i32.load offset=160
            i32.const 120
            i32.mul
            local.tee 3
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            local.get 0
            i32.load offset=156
            local.get 3
            memory.copy
          end
          local.get 0
          i32.load8_u offset=164
          i32.const 1
          i32.and
          if  ;; label = @4
            local.get 0
            i32.load offset=156
            call $free_if_nonzero_208
          end
          local.get 0
          local.get 1
          i32.store offset=156
          local.get 0
          local.get 7
          i32.const 120
          i32.div_u
          i32.const 1
          i32.shl
          i32.const 1
          i32.or
          i32.store offset=164
          local.get 0
          i32.load offset=160
          local.set 3
        end
        local.get 0
        local.get 2
        local.get 3
        i32.add
        i32.store offset=160
        local.get 2
        i32.const 0
        i32.le_s
        if  ;; label = @3
          i32.const 0
          local.set 7
          br 1 (;@2;)
        end
        local.get 1
        local.get 3
        i32.const 120
        i32.mul
        i32.add
        local.set 3
        local.get 2
        i32.const 3
        i32.and
        local.set 8
        i32.const 0
        local.set 7
        i32.const 0
        local.set 0
        local.get 2
        i32.const 4
        i32.ge_u
        if  ;; label = @3
          local.get 2
          i32.const 2147483644
          i32.and
          local.set 1
          i32.const 0
          local.set 2
          loop  ;; label = @4
            local.get 3
            local.get 0
            i32.const 120
            i32.mul
            local.tee 6
            i32.add
            local.get 5
            local.get 6
            i32.add
            i32.const 120
            memory.copy
            local.get 3
            local.get 0
            i32.const 1
            i32.or
            i32.const 120
            i32.mul
            local.tee 6
            i32.add
            local.get 5
            local.get 6
            i32.add
            i32.const 120
            memory.copy
            local.get 3
            local.get 0
            i32.const 2
            i32.or
            i32.const 120
            i32.mul
            local.tee 6
            i32.add
            local.get 5
            local.get 6
            i32.add
            i32.const 120
            memory.copy
            local.get 3
            local.get 0
            i32.const 3
            i32.or
            i32.const 120
            i32.mul
            local.tee 6
            i32.add
            local.get 5
            local.get 6
            i32.add
            i32.const 120
            memory.copy
            local.get 0
            i32.const 4
            i32.add
            local.set 0
            local.get 2
            i32.const 4
            i32.add
            local.tee 2
            local.get 1
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 8
        i32.eqz
        br_if 0 (;@2;)
        i32.const 0
        local.set 1
        loop  ;; label = @3
          local.get 3
          local.get 0
          i32.const 120
          i32.mul
          local.tee 2
          i32.add
          local.get 2
          local.get 5
          i32.add
          i32.const 120
          memory.copy
          local.get 0
          i32.const 1
          i32.add
          local.set 0
          local.get 1
          i32.const 1
          i32.add
          local.tee 1
          local.get 8
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 4
      i32.const 32
      i32.add
      global.set 0
      local.get 7
      return
    end
    unreachable)
  ;; Function 12243
  ;; Public source: portable::cmple_uint(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 696
  (func $fn_12243 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.get 12
    v128.load offset=16
    i32x4.le_u
    v128.store
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 6
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 12244
  ;; Public source: skgpu::ganesh::DashOp::(anonymous namespace)::DashOpImpl::visitProxies(std::__2::function<void (GrSurfaceProxy*, skgpu::Mipmapped)> const&) const | src/gpu/ganesh/ops/DashOp.cpp | match: exact
  ;; Initial table slot: 8316
  (func $fn_12244 (type 2) (param i32 i32)
    (local i32)
    local.get 0
    i32.load offset=176
    local.tee 2
    if  ;; label = @1
      local.get 2
      i32.load offset=124
      local.get 1
      call $fn_546
      return
    end
    local.get 0
    i32.const 204
    i32.add
    local.get 1
    call $fn_596)
  ;; Function 12245
  ;; Public source: skgpu::ganesh::DashOp::(anonymous namespace)::DashOpImpl::name() const | src/gpu/ganesh/ops/DashOp.cpp | match: exact
  ;; Initial table slot: 8315
  (func $fn_12245 (type 1) (param i32) (result i32)
    i32.const 46073)
  ;; Function 12246
  ;; Public source: skgpu::ganesh::DashOp::(anonymous namespace)::DashOpImpl::~DashOpImpl() | match: likely
  ;; Initial table slot: 8314
  (func $fn_12246 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.const 204
    i32.add
    call $fn_633
    local.get 0
    i32.load8_u offset=164
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=156
      call $free_if_nonzero_208
    end
    local.get 0
    i32.load offset=4
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=4
    local.get 0
    i32.const 1837944
    i32.store
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0
    call $free)
  ;; Function 12247
  ;; Public source: skgpu::ganesh::DashOp::(anonymous namespace)::DashOpImpl::~DashOpImpl() | src/gpu/ganesh/ops/DashOp.cpp | match: exact
  ;; Initial table slot: 8313
  (func $fn_12247 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 204
    i32.add
    call $fn_633
    local.get 0
    i32.load8_u offset=164
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=156
      call $free_if_nonzero_208
    end
    local.get 0
    i32.load offset=4
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=4
    local.get 0
    i32.const 1837944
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
  ;; Function 12248
  ;; Initial table slot: 8306
  (func $fn_12248 (type 0) (param i32)
    local.get 0
    call $fn_6197
    call $free)
  ;; Function 12249
  ;; Public source: GrWritePixelsTask::onExecute(GrOpFlushState*) | src/gpu/ganesh/GrWritePixelsRenderTask.cpp | match: exact
  ;; Initial table slot: 8310
  (func $fn_12249 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 1
    i32.load offset=28
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 0
      local.get 1
      i32.load offset=24
      i32.load
      i32.load offset=8
      local.tee 5
      if (result i32)  ;; label = @2
        local.get 1
        i32.load offset=296
        local.set 4
        local.get 1
        i32.load offset=100
        local.set 6
        local.get 1
        i32.load offset=316
        local.set 7
        local.get 1
        i32.load offset=320
        local.set 8
        local.get 2
        i32.load offset=204
        local.get 3
        local.get 1
        v128.load offset=300 align=4
        v128.store align=8
        local.get 5
        local.get 3
        local.get 8
        local.get 7
        local.get 6
        local.get 4
        i32.const 0
        call $fn_2219
      else
        i32.const 0
      end
      i32.store8 offset=1
      local.get 0
      i32.const 1
      i32.store8
      local.get 3
      i32.const 16
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 12250
  ;; Initial table slot: 8308
  (func $fn_12250 (type 5) (param i32 i32 i32) (result i32)
    local.get 2
    local.get 0
    v128.load offset=300 align=4
    v128.store align=4
    i32.const 1)
  ;; Function 12251
  ;; Public source: GrWritePixelsTask::gatherProxyIntervals(GrResourceAllocator*) const | src/gpu/ganesh/GrWritePixelsRenderTask.cpp | match: exact
  ;; Initial table slot: 8307
  (func $fn_12251 (type 2) (param i32 i32)
    local.get 0
    i32.load offset=28
    i32.const 0
    i32.le_s
    if  ;; label = @1
      unreachable
    end
    local.get 1
    local.get 0
    i32.load offset=24
    i32.load
    local.get 1
    i32.load offset=3680
    local.tee 0
    local.get 0
    i32.const 1
    i32.const 1
    call $fn_1072
    local.get 1
    local.get 1
    i32.load offset=3680
    i32.const 1
    i32.add
    i32.store offset=3680)
  ;; Function 12252
  ;; Initial table slot: 8303
  (func $fn_12252 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.load offset=100
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=100
    block  ;; label = @1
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
      i32.load offset=4
      call_indirect (type 0)
    end)
  ;; Function 12253
  ;; Public source: portable::cmple_n_uints(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 695
  (func $fn_12253 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32 i32 i32)
    local.get 3
    local.get 0
    i32.load offset=4
    local.tee 12
    i32.load
    i32.add
    local.set 13
    local.get 3
    local.get 12
    i32.load offset=4
    i32.add
    local.tee 14
    local.set 12
    loop  ;; label = @1
      local.get 13
      local.get 13
      v128.load
      local.get 12
      v128.load
      i32x4.le_u
      v128.store
      local.get 12
      i32.const 16
      i32.add
      local.set 12
      local.get 13
      i32.const 16
      i32.add
      local.tee 13
      local.get 14
      i32.ne
      br_if 0 (;@1;)
    end
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 6
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 12254
  ;; Initial table slot: 8299
  (func $fn_12254 (type 0) (param i32)
    local.get 0
    call $fn_6198
    call $free)
  ;; Function 12255
  ;; Initial table slot: 8304
  (func $fn_12255 (type 4) (param i32 i32 i32)
    (local i64 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load offset=100
        local.tee 8
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.const 257
          i32.store16 align=1
          br 1 (;@2;)
        end
        local.get 1
        i32.load offset=28
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        block  ;; label = @3
          local.get 8
          i32.load offset=8
          local.tee 8
          if  ;; label = @4
            local.get 1
            i32.load offset=24
            i32.load
            i32.load offset=8
            local.tee 9
            br_if 1 (;@3;)
          end
          local.get 0
          i32.const 1
          i32.store16 align=1
          br 1 (;@2;)
        end
        local.get 1
        i32.load offset=108
        local.set 6
        local.get 1
        i32.load offset=116
        local.set 7
        local.get 8
        i32.load offset=144
        local.set 10
        local.get 1
        i32.load offset=140
        local.set 11
        local.get 1
        i32.load offset=112
        local.set 12
        local.get 4
        local.get 1
        i32.load offset=104
        local.tee 5
        i32.store offset=16
        local.get 4
        i64.const -2147483647
        i64.const 2147483647
        local.get 12
        local.get 5
        i32.sub
        i64.extend_i32_s
        local.get 5
        i64.extend_i32_s
        i64.add
        local.tee 3
        local.get 3
        i64.const 2147483647
        i64.ge_s
        select
        local.tee 3
        local.get 3
        i64.const -2147483647
        i64.le_s
        select
        i64.store32 offset=24
        local.get 4
        local.get 10
        local.get 7
        i32.sub
        local.get 6
        local.get 11
        i32.const 1
        i32.eq
        local.tee 10
        select
        local.tee 5
        i32.store offset=20
        local.get 4
        i64.const -2147483647
        i64.const 2147483647
        local.get 5
        i64.extend_i32_s
        local.get 7
        local.get 6
        i32.sub
        i64.extend_i32_s
        i64.add
        local.tee 3
        local.get 3
        i64.const 2147483647
        i64.ge_s
        select
        local.tee 3
        local.get 3
        i64.const -2147483647
        i64.le_s
        select
        i64.store32 offset=28
        local.get 1
        i32.load offset=124
        local.set 6
        local.get 1
        i32.load offset=132
        local.set 7
        local.get 9
        i32.load offset=144
        local.set 11
        local.get 1
        i32.load offset=128
        local.set 12
        local.get 4
        local.get 1
        i32.load offset=120
        local.tee 5
        i32.store
        local.get 4
        i64.const -2147483647
        i64.const 2147483647
        local.get 12
        local.get 5
        i32.sub
        i64.extend_i32_s
        local.get 5
        i64.extend_i32_s
        i64.add
        local.tee 3
        local.get 3
        i64.const 2147483647
        i64.ge_s
        select
        local.tee 3
        local.get 3
        i64.const -2147483647
        i64.le_s
        select
        i64.store32 offset=8
        local.get 4
        local.get 11
        local.get 7
        i32.sub
        local.get 6
        local.get 10
        select
        local.tee 5
        i32.store offset=4
        local.get 4
        i64.const -2147483647
        i64.const 2147483647
        local.get 5
        i64.extend_i32_s
        local.get 7
        local.get 6
        i32.sub
        i64.extend_i32_s
        i64.add
        local.tee 3
        local.get 3
        i64.const 2147483647
        i64.ge_s
        select
        local.tee 3
        local.get 3
        i64.const -2147483647
        i64.le_s
        select
        i64.store32 offset=12
        local.get 2
        i32.load offset=204
        local.set 2
        local.get 1
        i32.load offset=136
        local.set 1
        local.get 0
        local.get 9
        i32.load8_u offset=148
        i32.const 1
        i32.and
        if (result i32)  ;; label = @3
          i32.const 0
        else
          local.get 4
          i32.const 16
          i32.add
          local.set 6
          local.get 2
          i32.load offset=12
          local.tee 7
          if  ;; label = @4
            local.get 2
            local.get 7
            local.get 2
            i32.load
            i32.load offset=152
            call_indirect (type 2)
            local.get 2
            i32.const 0
            i32.store offset=12
          end
          local.get 2
          local.get 9
          local.get 4
          local.get 8
          local.get 6
          local.get 1
          local.get 2
          i32.load
          i32.load offset=220
          call_indirect (type 12)
        end
        i32.store8 offset=1
        local.get 0
        i32.const 1
        i32.store8
      end
      local.get 4
      i32.const 32
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 12256
  ;; Public source: GrCopyRenderTask::onMakeClosed(GrRecordingContext*, SkIRect*) | src/gpu/ganesh/GrCopyRenderTask.cpp | match: exact
  ;; Initial table slot: 8301
  (func $fn_12256 (type 5) (param i32 i32 i32) (result i32)
    (local i64 i32 i32 i32 i32)
    local.get 0
    i32.load offset=28
    i32.const 0
    i32.le_s
    if  ;; label = @1
      unreachable
    end
    local.get 0
    i32.load offset=128
    local.set 6
    local.get 0
    i32.load offset=124
    local.set 1
    local.get 0
    i32.load offset=132
    local.set 5
    local.get 0
    i32.load offset=24
    i32.load
    i32.load offset=124
    local.set 4
    local.get 0
    i32.load offset=140
    local.set 7
    local.get 2
    local.get 0
    i32.load offset=120
    local.tee 0
    i32.store
    local.get 2
    local.get 4
    local.get 5
    i32.sub
    local.get 1
    local.get 7
    i32.const 1
    i32.eq
    select
    local.tee 4
    i32.store offset=4
    local.get 2
    i64.const -2147483647
    i64.const 2147483647
    local.get 6
    local.get 0
    i32.sub
    i64.extend_i32_s
    local.get 0
    i64.extend_i32_s
    i64.add
    local.tee 3
    local.get 3
    i64.const 2147483647
    i64.ge_s
    select
    local.tee 3
    local.get 3
    i64.const -2147483647
    i64.le_s
    select
    i64.store32 offset=8
    local.get 2
    i64.const -2147483647
    i64.const 2147483647
    local.get 4
    i64.extend_i32_s
    local.get 5
    local.get 1
    i32.sub
    i64.extend_i32_s
    i64.add
    local.tee 3
    local.get 3
    i64.const 2147483647
    i64.ge_s
    select
    local.tee 3
    local.get 3
    i64.const -2147483647
    i64.le_s
    select
    i64.store32 offset=12
    i32.const 1)
  ;; Function 12257
  ;; Public source: GrCopyRenderTask::gatherProxyIntervals(GrResourceAllocator*) const | src/gpu/ganesh/GrCopyRenderTask.cpp | match: exact
  ;; Initial table slot: 8300
  (func $fn_12257 (type 2) (param i32 i32)
    (local i32 i32)
    local.get 1
    i32.load offset=3680
    local.set 2
    block  ;; label = @1
      local.get 1
      local.get 0
      i32.load offset=100
      local.tee 3
      if (result i32)  ;; label = @2
        local.get 1
        local.get 3
        local.get 2
        local.get 2
        i32.const 1
        i32.const 1
        call $fn_1072
        local.get 0
        i32.load offset=28
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 1
        local.get 0
        i32.load offset=24
        i32.load
        local.get 1
        i32.load offset=3680
        local.tee 0
        local.get 0
        i32.const 1
        i32.const 1
        call $fn_1072
        local.get 1
        i32.load offset=3680
      else
        local.get 2
      end
      i32.const 1
      i32.add
      i32.store offset=3680
      return
    end
    unreachable)
  ;; Function 12258
  ;; Initial table slot: 8293
  (func $fn_12258 (type 0) (param i32)
    local.get 0
    call $fn_6200
    call $free)
  ;; Function 12259
  ;; Initial table slot: 8297
  (func $fn_12259 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    local.get 1
    i32.load offset=100
    i32.load offset=8
    local.tee 7
    if (result i32)  ;; label = @1
      local.get 2
      i32.load offset=204
      local.set 2
      local.get 3
      local.get 1
      v128.load offset=104 align=4
      v128.store offset=32 align=8
      local.get 1
      i32.load offset=124
      local.set 8
      local.get 1
      i32.load offset=120
      local.set 9
      local.get 1
      i32.load offset=128
      local.tee 6
      if  ;; label = @2
        local.get 6
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
      end
      local.get 3
      local.get 6
      i32.store offset=28
      local.get 1
      i32.load offset=132
      local.set 6
      local.get 3
      local.get 3
      v128.load offset=32 align=8
      v128.store offset=8 align=8
      global.get 0
      i32.const 32
      i32.sub
      local.tee 5
      global.set 0
      block  ;; label = @2
        local.get 3
        i32.load offset=16
        local.tee 10
        i64.extend_i32_s
        local.get 3
        i32.load offset=8
        local.tee 11
        i64.extend_i32_s
        i64.sub
        local.tee 14
        i64.const 0
        i64.le_s
        br_if 0 (;@2;)
        local.get 3
        i32.load offset=20
        local.tee 12
        i64.extend_i32_s
        local.get 3
        i32.load offset=12
        local.tee 13
        i64.extend_i32_s
        i64.sub
        local.tee 15
        i64.const 0
        i64.le_s
        br_if 0 (;@2;)
        local.get 14
        local.get 15
        i64.or
        i64.const 2147483647
        i64.gt_u
        br_if 0 (;@2;)
        local.get 10
        local.get 7
        i64.load offset=140 align=4
        local.tee 14
        i32.wrap_i64
        i32.gt_s
        br_if 0 (;@2;)
        local.get 11
        local.get 13
        i32.or
        i32.const 0
        i32.lt_s
        br_if 0 (;@2;)
        local.get 14
        i64.const 32
        i64.shr_s
        local.tee 15
        i64.const 0
        i64.le_s
        br_if 0 (;@2;)
        local.get 14
        i64.extend32_s
        local.tee 16
        i64.const 0
        i64.le_s
        br_if 0 (;@2;)
        local.get 15
        local.get 16
        i64.or
        i64.const 2147483647
        i64.gt_u
        br_if 0 (;@2;)
        local.get 12
        local.get 14
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        i32.gt_s
        br_if 0 (;@2;)
        local.get 2
        i32.load offset=12
        local.tee 4
        if  ;; label = @3
          local.get 2
          local.get 4
          local.get 2
          i32.load
          i32.load offset=152
          call_indirect (type 2)
          local.get 2
          i32.const 0
          i32.store offset=12
        end
        local.get 3
        i32.load offset=28
        local.set 4
        local.get 3
        i32.const 0
        i32.store offset=28
        local.get 5
        local.get 4
        i32.store offset=28
        local.get 2
        i32.load
        i32.load offset=208
        local.set 4
        local.get 5
        local.get 3
        v128.load offset=8 align=4
        v128.store offset=8 align=8
        local.get 2
        local.get 7
        local.get 5
        i32.const 8
        i32.add
        local.get 9
        local.get 8
        local.get 5
        i32.const 28
        i32.add
        local.get 6
        local.get 4
        call_indirect (type 17)
        local.set 4
        local.get 5
        i32.load offset=28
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
      local.get 5
      i32.const 32
      i32.add
      global.set 0
      local.get 1
      local.get 4
      i32.store8 offset=136
      block  ;; label = @2
        local.get 3
        i32.load offset=28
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
      i32.load8_u offset=136
    else
      i32.const 0
    end
    i32.store8 offset=1
    local.get 0
    i32.const 1
    i32.store8
    local.get 3
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 12260
  ;; Public source: GrTransferFromRenderTask::gatherProxyIntervals(GrResourceAllocator*) const | src/gpu/ganesh/GrTransferFromRenderTask.cpp | match: exact
  ;; Initial table slot: 8294
  (func $fn_12260 (type 2) (param i32 i32)
    local.get 1
    local.get 0
    i32.load offset=100
    local.get 1
    i32.load offset=3680
    local.tee 0
    local.get 0
    i32.const 1
    i32.const 1
    call $fn_1072
    local.get 1
    local.get 1
    i32.load offset=3680
    i32.const 1
    i32.add
    i32.store offset=3680)
  ;; Function 12261
  ;; Public source: portable::cmple_imm_uint(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 694
  (func $fn_12261 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i64 i32)
    local.get 3
    local.get 0
    i32.load offset=4
    i64.load align=4
    local.tee 12
    i64.const 32
    i64.shr_u
    i32.wrap_i64
    i32.add
    local.tee 13
    local.get 13
    v128.load
    local.get 12
    i32.wrap_i64
    i32x4.splat
    i32x4.le_u
    v128.store
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 6
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 12262
  ;; Initial table slot: 8290
  (func $fn_12262 (type 3) (param i32 i32) (result i32)
    local.get 1
    local.get 0
    i32.load offset=108
    i32.eq)
  ;; Function 12263
  ;; Initial table slot: 8287
  (func $fn_12263 (type 0) (param i32)
    local.get 0
    call $fn_6201
    call $free)
  ;; Function 12264
  ;; Public source: GrWaitRenderTask::onExecute(GrOpFlushState*) | src/gpu/ganesh/GrWaitRenderTask.cpp | match: exact
  ;; Initial table slot: 8291
  (func $fn_12264 (type 4) (param i32 i32 i32)
    (local i32 i32 i32)
    local.get 1
    i32.load offset=104
    local.tee 3
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      loop  ;; label = @2
        local.get 1
        i32.load offset=100
        local.get 4
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.tee 5
        if  ;; label = @3
          local.get 2
          i32.load offset=204
          local.tee 3
          local.get 5
          local.get 3
          i32.load
          i32.load offset=52
          call_indirect (type 2)
          local.get 1
          i32.load offset=104
          local.set 3
        end
        local.get 4
        i32.const 1
        i32.add
        local.tee 4
        local.get 3
        i32.lt_s
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.const 257
    i32.store16 align=1)
  ;; Function 12265
  ;; Public source: GrWaitRenderTask::gatherProxyIntervals(GrResourceAllocator*) const | src/gpu/ganesh/GrWaitRenderTask.cpp | match: exact
  ;; Initial table slot: 8288
  (func $fn_12265 (type 2) (param i32 i32)
    local.get 1
    local.get 0
    i32.load offset=108
    local.get 1
    i32.load offset=3680
    local.tee 0
    local.get 0
    i32.const 1
    i32.const 1
    call $fn_1072
    local.get 1
    local.get 1
    i32.load offset=3680
    i32.const 1
    i32.add
    i32.store offset=3680)
  ;; Function 12266
  ;; Public source: decltype(fp(nullptr)) SkArenaAlloc::make<SkArenaAllocList<std::__2::function<bool (std::__2::function<bool (GrTextureProxy*, SkIRect, GrColorType, void const*, unsigned long)>&)>>::Node* SkArenaAlloc::make<SkArenaAllocList<std::__2::function<bool (std::__2::function<bool (GrTextureProxy*, SkIRect, GrColorType, void const*, unsigned long)>&)>>::Node, std::__2::function<bool (std::__2::function<bool (GrTextureProxy*, SkIRect, GrColorType, void const*, unsigned long)>&)>>(std::__2::function<bool (std::__2::function<bool (GrTextureProxy*, SkIRect, GrColorType, void const*, unsigned long)>&)>&&)::'lambda'(void*)>(SkArenaAllocList<std::__2::function<bool (std::__2::function<bool (GrTextureProxy*, SkIRect, GrColorType, void const*, unsigned long)>&)>>::Node&&)::'lambda'(char*)::__invoke(char*) | src/gpu/ganesh/GrOpFlushState.cpp | match: exact
  ;; Initial table slot: 8213
  (func $fn_12266 (type 1) (param i32) (result i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 0
      i32.const 21
      i32.sub
      i32.load
      local.tee 1
      local.get 0
      i32.const 37
      i32.sub
      local.tee 2
      i32.eq
      if (result i32)  ;; label = @2
        i32.const 16
      else
        local.get 1
        i32.eqz
        br_if 1 (;@1;)
        i32.const 20
      end
      local.set 0
      local.get 1
      local.get 1
      i32.load
      local.get 0
      i32.add
      i32.load
      call_indirect (type 0)
    end
    local.get 2)
  ;; Function 12267
  ;; Public source: decltype(fp(nullptr)) SkArenaAlloc::make<SkArenaAllocList<GrOpFlushState::InlineUpload>::Node* SkArenaAlloc::make<SkArenaAllocList<GrOpFlushState::InlineUpload>::Node, std::__2::function<bool (std::__2::function<bool (GrTextureProxy*, SkIRect, GrColorType, void const*, unsigned long)>&)>, skgpu::Token>(std::__2::function<bool (std::__2::function<bool (GrTextureProxy*, SkIRect, GrColorType, void const*, unsigned long)>&)>&&, skgpu::Token&&)::'lambda'(void*)>(SkArenaAllocList<GrOpFlushState::InlineUpload>::Node&&)::'lambda'(char*)::__invoke(char*) | src/gpu/ganesh/GrOpFlushState.cpp | match: exact
  ;; Initial table slot: 8212
  (func $fn_12267 (type 1) (param i32) (result i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 0
      i32.const 29
      i32.sub
      i32.load
      local.tee 1
      local.get 0
      i32.const 45
      i32.sub
      local.tee 2
      i32.eq
      if (result i32)  ;; label = @2
        i32.const 16
      else
        local.get 1
        i32.eqz
        br_if 1 (;@1;)
        i32.const 20
      end
      local.set 0
      local.get 1
      local.get 1
      i32.load
      local.get 0
      i32.add
      i32.load
      call_indirect (type 0)
    end
    local.get 2)
  ;; Function 12268
  ;; Public source: std::__2::__function::__func<GrOpFlushState::doUpload(std::__2::function<bool (std::__2::function<bool (GrTextureProxy*, SkIRect, GrColorType, void const*, unsigned long)>&)>&, bool)::$_0, std::__2::allocator<GrOpFlushState::doUpload(std::__2::function<bool (std::__2::function<bool (GrTextureProxy*, SkIRect, GrColorType, void const*, unsigned long)>&)>&, bool)::$_0>, bool (GrTextureProxy*, SkIRect, GrColorType, void const*, unsigned long)>::operator()(GrTextureProxy*&&, SkIRect&&, GrColorType&&, void const*&&, unsigned long&&) | src/gpu/ganesh/GrOpFlushState.cpp | match: likely
  ;; Initial table slot: 8285
  (func $fn_12268 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 320
    i32.sub
    local.tee 6
    global.set 0
    local.get 5
    i32.load
    local.set 7
    local.get 4
    i32.load
    local.set 8
    local.get 3
    i32.load
    local.set 3
    local.get 1
    i32.load
    local.set 1
    local.get 6
    local.get 2
    v128.load align=4
    v128.store offset=24 align=8
    i32.const 0
    local.set 4
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      i32.load offset=8
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=4
      local.tee 10
      i32.load offset=204
      i32.load offset=8
      local.set 2
      local.get 1
      i32.load8_u offset=148
      i32.const 1
      i32.and
      if (result i32)  ;; label = @2
        i32.const 0
      else
        local.get 2
        local.get 1
        local.get 2
        i32.load
        i32.load offset=96
        call_indirect (type 3)
      end
      i32.eqz
      br_if 0 (;@1;)
      local.get 10
      i32.load offset=204
      i32.load offset=8
      local.set 4
      local.get 6
      i32.const 184
      i32.add
      local.tee 2
      local.get 1
      local.get 1
      i32.load
      i32.load offset=44
      call_indirect (type 2)
      local.get 6
      i32.const 288
      i32.add
      local.get 4
      local.get 3
      local.get 2
      local.get 3
      local.get 4
      i32.load
      i32.load offset=44
      call_indirect (type 9)
      local.get 2
      i32.load8_u offset=80
      i32.const 1
      i32.eq
      if  ;; label = @2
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
      block  ;; label = @2
        block (result i32)  ;; label = @3
          block  ;; label = @4
            local.get 6
            i32.load offset=288
            local.tee 4
            i32.const 37
            i32.lt_u
            if  ;; label = @5
              local.get 6
              i32.load offset=32
              local.get 6
              i32.load offset=24
              i32.sub
              local.tee 9
              local.get 4
              i32.const 2
              i32.shl
              i32.const 872524
              i32.add
              i32.load
              i32.mul
              local.set 2
              local.get 3
              local.get 4
              i32.eq
              if  ;; label = @6
                local.get 10
                i32.load offset=204
                local.set 4
                i32.const 0
                local.set 5
                local.get 2
                local.get 7
                i32.eq
                br_if 2 (;@4;)
                local.get 4
                i32.load offset=8
                i32.load offset=20
                i32.const 8
                i32.and
                br_if 2 (;@4;)
              end
              local.get 6
              i32.load offset=36
              local.get 6
              i32.load offset=28
              i32.sub
              local.tee 4
              local.get 2
              i32.mul
              call $allocate_or_abort_207
              local.set 5
              local.get 6
              i32.const 0
              i32.store offset=156
              local.get 6
              local.get 4
              i32.store offset=188
              local.get 6
              local.get 9
              i32.store offset=184
              local.get 6
              i32.const 160
              i32.add
              local.get 3
              i32.const 0
              local.get 6
              i32.const 156
              i32.add
              local.get 6
              i32.const 184
              i32.add
              call $fn_938
              local.set 12
              block  ;; label = @6
                local.get 6
                i32.load offset=156
                local.tee 4
                i32.eqz
                br_if 0 (;@6;)
                local.get 4
                i32.const -1
                i32.atomic.rmw.add
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 4
                call $free
              end
              local.get 6
              i32.const 0
              i32.store offset=128
              local.get 6
              i32.load offset=288
              local.set 4
              local.get 6
              local.get 6
              i32.load offset=36
              local.get 6
              i32.load offset=28
              i32.sub
              i32.store offset=188
              local.get 6
              local.get 6
              i32.load offset=32
              local.get 6
              i32.load offset=24
              i32.sub
              i32.store offset=184
              local.get 6
              i32.const 132
              i32.add
              local.get 4
              i32.const 0
              local.get 6
              i32.const 128
              i32.add
              local.get 6
              i32.const 184
              i32.add
              call $fn_938
              local.set 13
              block  ;; label = @6
                local.get 6
                i32.load offset=128
                local.tee 4
                i32.eqz
                br_if 0 (;@6;)
                local.get 4
                i32.const -1
                i32.atomic.rmw.add
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 4
                call $free
              end
              local.get 6
              i32.const 184
              i32.add
              local.get 6
              i32.const 68
              i32.add
              local.tee 4
              local.get 6
              i32.const 104
              i32.add
              local.get 13
              call $fn_347
              local.tee 14
              call $fn_347
              local.tee 11
              local.get 5
              local.get 2
              call $fn_742
              local.set 9
              local.get 11
              call $fn_251
              local.get 4
              local.get 6
              i32.const 296
              i32.add
              local.get 6
              i32.const 44
              i32.add
              local.get 12
              call $fn_347
              local.tee 11
              call $fn_347
              local.tee 4
              local.get 8
              local.get 7
              call $fn_742
              local.set 7
              local.get 4
              call $fn_251
              local.get 9
              local.get 7
              i32.const 0
              call $fn_1421
              block  ;; label = @6
                local.get 7
                i32.load offset=32
                local.tee 4
                i32.eqz
                br_if 0 (;@6;)
                local.get 4
                i32.const -1
                i32.atomic.rmw.add
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 4
                i32.load offset=4
                local.tee 15
                if  ;; label = @7
                  local.get 4
                  i32.load offset=12
                  local.get 4
                  i32.load offset=8
                  local.get 15
                  call_indirect (type 2)
                end
                local.get 4
                call $free
              end
              local.get 7
              i32.const 8
              i32.add
              call $fn_251
              local.get 11
              call $fn_251
              block  ;; label = @6
                local.get 9
                i32.load offset=32
                local.tee 4
                i32.eqz
                br_if 0 (;@6;)
                local.get 4
                i32.const -1
                i32.atomic.rmw.add
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 4
                i32.load offset=4
                local.tee 7
                if  ;; label = @7
                  local.get 4
                  i32.load offset=12
                  local.get 4
                  i32.load offset=8
                  local.get 7
                  call_indirect (type 2)
                end
                local.get 4
                call $free
              end
              local.get 9
              i32.const 8
              i32.add
              call $fn_251
              local.get 14
              call $fn_251
              local.get 13
              call $fn_251
              local.get 12
              call $fn_251
              i32.const 0
              local.set 4
              i32.eqz
              br_if 3 (;@2;)
              local.get 10
              i32.load offset=204
              local.set 4
              local.get 5
              local.set 8
              local.get 6
              i32.load offset=288
              br 2 (;@3;)
            end
            unreachable
          end
          local.get 7
          local.set 2
          local.get 3
        end
        local.set 7
        local.get 0
        i32.load8_u offset=8
        local.set 0
        local.get 6
        local.get 6
        v128.load offset=24 align=8
        v128.store offset=8 align=8
        local.get 6
        i32.const 0
        i32.store offset=192
        local.get 6
        local.get 2
        i32.store offset=188
        local.get 6
        local.get 8
        i32.store offset=184
        local.get 4
        local.get 1
        local.get 6
        i32.const 8
        i32.add
        local.get 3
        local.get 7
        local.get 6
        i32.const 184
        i32.add
        i32.const 1
        local.get 0
        call $fn_2219
        local.set 4
        block  ;; label = @3
          local.get 6
          i32.load offset=192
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
        local.get 5
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 5
      call $free
    end
    local.get 6
    i32.const 320
    i32.add
    global.set 0
    local.get 4)
  ;; Function 12269
  ;; Public source: std::__2::__function::__func<GrOpFlushState::doUpload(std::__2::function<bool (std::__2::function<bool (GrTextureProxy*, SkIRect, GrColorType, void const*, unsigned long)>&)>&, bool)::$_0, std::__2::allocator<GrOpFlushState::doUpload(std::__2::function<bool (std::__2::function<bool (GrTextureProxy*, SkIRect, GrColorType, void const*, unsigned long)>&)>&, bool)::$_0>, bool (GrTextureProxy*, SkIRect, GrColorType, void const*, unsigned long)>::__clone(std::__2::__function::__base<bool (GrTextureProxy*, SkIRect, GrColorType, void const*, unsigned long)>*) const | src/gpu/ganesh/GrOpFlushState.cpp | match: exact
  ;; Initial table slot: 8282
  (func $fn_12269 (type 2) (param i32 i32)
    local.get 1
    i32.const 1846264
    i32.store
    local.get 1
    local.get 0
    i64.load offset=4 align=4
    i64.store offset=4 align=4)
  ;; Function 12270
  ;; Public source: std::__2::__function::__func<GrOpFlushState::doUpload(std::__2::function<bool (std::__2::function<bool (GrTextureProxy*, SkIRect, GrColorType, void const*, unsigned long)>&)>&, bool)::$_0, std::__2::allocator<GrOpFlushState::doUpload(std::__2::function<bool (std::__2::function<bool (GrTextureProxy*, SkIRect, GrColorType, void const*, unsigned long)>&)>&, bool)::$_0>, bool (GrTextureProxy*, SkIRect, GrColorType, void const*, unsigned long)>::__clone() const | src/gpu/ganesh/GrOpFlushState.cpp | match: exact
  ;; Initial table slot: 8281
  (func $fn_12270 (type 1) (param i32) (result i32)
    (local i32)
    i32.const 12
    call $allocate_or_abort_207
    local.tee 1
    i32.const 1846264
    i32.store
    local.get 1
    local.get 0
    i64.load offset=4 align=4
    i64.store offset=4 align=4
    local.get 1)
  ;; Function 12271
  ;; Public source: portable::cmple_4_ints(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 693
  (func $fn_12271 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.get 12
    v128.load offset=64
    i32x4.le_s
    v128.store
    local.get 12
    local.get 12
    v128.load offset=16
    local.get 12
    v128.load offset=80
    i32x4.le_s
    v128.store offset=16
    local.get 12
    local.get 12
    v128.load offset=32
    local.get 12
    v128.load offset=96
    i32x4.le_s
    v128.store offset=32
    local.get 12
    local.get 12
    v128.load offset=48
    local.get 12
    v128.load offset=112
    i32x4.le_s
    v128.store offset=48
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 6
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 12272
  ;; Initial table slot: 8276
  (func $fn_12272 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 4
    i32.sub)
  ;; Function 12273
  ;; Initial table slot: 8274
  (func $fn_12273 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=196)
  ;; Function 12274
  ;; Initial table slot: 8270
  (func $fn_12274 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=204)
  ;; Function 12275
  ;; Initial table slot: 8268
  (func $fn_12275 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=192
    i32.load offset=64)
  ;; Function 12276
  ;; Initial table slot: 8267
  (func $fn_12276 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=192
    i32.load offset=60)
  ;; Function 12277
  ;; Initial table slot: 8266
  (func $fn_12277 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=192
    i32.load8_u offset=12)
  ;; Function 12278
  ;; Initial table slot: 8265
  (func $fn_12278 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=192
    i32.const 20
    i32.add)
  ;; Function 12279
  ;; Initial table slot: 8263
  (func $fn_12279 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=192
    i32.load offset=16)
  ;; Function 12280
  ;; Initial table slot: 8262
  (func $fn_12280 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=192
    i32.load offset=4)
  ;; Function 12281
  ;; Initial table slot: 8261
  (func $fn_12281 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=192
    i32.load offset=8)
  ;; Function 12282
  ;; Public source: portable::cmple_3_ints(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 692
  (func $fn_12282 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.get 12
    v128.load offset=48
    i32x4.le_s
    v128.store
    local.get 12
    local.get 12
    v128.load offset=16
    local.get 12
    v128.load offset=64
    i32x4.le_s
    v128.store offset=16
    local.get 12
    local.get 12
    v128.load offset=32
    local.get 12
    v128.load offset=80
    i32x4.le_s
    v128.store offset=32
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 6
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 12283
  ;; Initial table slot: 8260
  (func $fn_12283 (type 2) (param i32 i32)
    local.get 0
    i32.const 112
    i32.add
    local.get 1
    call $fn_3826)
  ;; Function 12284
  ;; Initial table slot: 8259
  (func $fn_12284 (type 2) (param i32 i32)
    local.get 0
    i32.const 112
    i32.add
    local.get 1
    call $fn_3828)
  ;; Function 12285
  ;; Initial table slot: 8256
  (func $fn_12285 (type 9) (param i32 i32 i32 i32 i32)
    local.get 0
    local.get 1
    i32.const 112
    i32.add
    local.get 2
    local.get 3
    local.get 4
    call $fn_3827)
  ;; Function 12286
  ;; Initial table slot: 8255
  (func $fn_12286 (type 9) (param i32 i32 i32 i32 i32)
    local.get 0
    local.get 1
    i32.const 112
    i32.add
    local.get 2
    local.get 3
    local.get 4
    call $fn_3829)
  ;; Function 12287
  ;; Initial table slot: 8249
  (func $fn_12287 (type 0) (param i32)
    local.get 0
    i32.const 4
    i32.sub
    call $fn_2757
    call $free)
  ;; Function 12288
  ;; Initial table slot: 8248
  (func $fn_12288 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 4
    i32.sub
    call $fn_2757)
  ;; Function 12289
  ;; Initial table slot: 8247
  (func $fn_12289 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 8
    i32.add)
  ;; Function 12290
  ;; Initial table slot: 8243
  (func $fn_12290 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=208)
  ;; Function 12291
  ;; Initial table slot: 8237
  (func $fn_12291 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=196
    i32.const 20
    i32.add)
  ;; Function 12292
  ;; Initial table slot: 8235
  (func $fn_12292 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=196
    i32.load offset=16)
  ;; Function 12293
  ;; Public source: portable::cmple_2_ints(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 691
  (func $fn_12293 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.get 12
    v128.load offset=32
    i32x4.le_s
    v128.store
    local.get 12
    local.get 12
    v128.load offset=16
    local.get 12
    v128.load offset=48
    i32x4.le_s
    v128.store offset=16
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 6
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 12294
  ;; Initial table slot: 8233
  (func $fn_12294 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=196
    i32.load offset=8)
  ;; Function 12295
  ;; Initial table slot: 8231
  (func $fn_12295 (type 2) (param i32 i32)
    local.get 0
    i32.const 116
    i32.add
    local.get 1
    call $fn_3826)
  ;; Function 12296
  ;; Initial table slot: 8230
  (func $fn_12296 (type 2) (param i32 i32)
    local.get 0
    i32.const 116
    i32.add
    local.get 1
    call $fn_3828)
  ;; Function 12297
  ;; Initial table slot: 8227
  (func $fn_12297 (type 9) (param i32 i32 i32 i32 i32)
    local.get 0
    local.get 1
    i32.const 116
    i32.add
    local.get 2
    local.get 3
    local.get 4
    call $fn_3827)
  ;; Function 12298
  ;; Initial table slot: 8226
  (func $fn_12298 (type 9) (param i32 i32 i32 i32 i32)
    local.get 0
    local.get 1
    i32.const 116
    i32.add
    local.get 2
    local.get 3
    local.get 4
    call $fn_3829)
  ;; Function 12299
  ;; Initial table slot: 8220
  (func $fn_12299 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=200)
