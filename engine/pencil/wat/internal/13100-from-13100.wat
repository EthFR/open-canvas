  ;; Function 13100
  ;; Initial table slot: 7266
  (func $fn_13100 (type 2) (param i32 i32)
    local.get 0
    i32.const 1
    i32.store8
    local.get 0
    local.get 1
    i32.load8_u offset=208
    i32.store8 offset=1
    local.get 0
    local.get 1
    i32.load8_u offset=209
    i32.store8 offset=2)
  ;; Function 13101
  ;; Public source: portable::sub_2_floats(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 582
  (func $fn_13101 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.get 12
    v128.load offset=32
    f32x4.sub
    v128.store
    local.get 12
    local.get 12
    v128.load offset=16
    local.get 12
    v128.load offset=48
    f32x4.sub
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
  ;; Function 13102
  ;; Public source: (anonymous namespace)::SDFTSubRun::doFlatten(SkWriteBuffer&) const | src/text/gpu/SubRunContainer.cpp | match: exact
  ;; Initial table slot: 7263
  (func $fn_13102 (type 2) (param i32 i32)
    (local i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 1
    local.get 0
    i32.load8_u offset=208
    local.get 1
    i32.load
    i32.load offset=16
    call_indirect (type 2)
    local.get 1
    local.get 0
    i32.load8_u offset=209
    local.get 1
    i32.load
    i32.load offset=16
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
    call_indirect (type 20)
    local.get 0
    i32.const 80
    i32.add
    local.get 1
    call $fn_3805
    local.get 1
    local.get 0
    i32.load offset=8
    local.get 1
    i32.load
    i32.load offset=28
    call_indirect (type 2)
    local.get 1
    local.get 0
    i32.load8_u offset=12
    local.get 1
    i32.load
    i32.load offset=16
    call_indirect (type 2)
    local.get 1
    local.get 0
    i32.const 16
    i32.add
    local.get 1
    i32.load
    i32.load offset=80
    call_indirect (type 2)
    local.get 2
    local.get 0
    i64.load offset=72
    local.tee 3
    i64.store offset=8
    local.get 1
    i32.load
    i32.load offset=68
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
  ;; Function 13103
  ;; Public source: (anonymous namespace)::SDFTSubRun::canReuse(SkPaint const&, SkMatrix const&) const | src/text/gpu/SubRunContainer.cpp | match: exact
  ;; Initial table slot: 7260
  (func $fn_13103 (type 5) (param i32 i32 i32) (result i32)
    (local f32)
    local.get 2
    call $fn_829
    local.tee 3
    local.get 0
    f32.load offset=212
    f32.gt
    local.get 3
    local.get 0
    f32.load offset=216
    f32.le
    i32.and)
  ;; Function 13104
  ;; Public source: (anonymous namespace)::SDFTSubRun::unflattenSize() const | src/text/gpu/SubRunContainer.cpp | match: exact
  ;; Initial table slot: 7259
  (func $fn_13104 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=204
    i32.const 2
    i32.shl
    local.get 0
    i32.load offset=76
    i32.const 3
    i32.shl
    i32.add
    i32.const 352
    i32.add)
  ;; Function 13105
  ;; Initial table slot: 7258
  (func $fn_13105 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 1
    global.set 0
    local.get 2
    i64.load align=4
    local.set 6
    local.get 4
    i32.load
    local.set 2
    local.get 4
    i32.const 0
    i32.store
    local.get 1
    local.get 2
    i32.store offset=4
    local.get 0
    i32.load8_u offset=208
    local.set 2
    local.get 1
    local.get 6
    i64.store offset=8
    local.get 1
    i32.const 0
    i32.store offset=24
    local.get 1
    local.get 2
    i32.store8 offset=21
    local.get 1
    i32.const 1
    i32.store8 offset=20
    local.get 1
    i32.const 2
    i32.store offset=16
    local.get 1
    local.get 0
    i32.store offset=28
    local.get 5
    i32.load offset=16
    local.tee 0
    if  ;; label = @1
      local.get 0
      local.get 1
      i32.const 28
      i32.add
      local.get 1
      i32.const 8
      i32.add
      local.get 3
      local.get 1
      i32.const 4
      i32.add
      local.get 1
      i32.const 16
      i32.add
      local.get 0
      i32.load
      i32.load offset=24
      call_indirect (type 11)
      block  ;; label = @2
        local.get 1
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
      local.get 1
      i32.const 32
      i32.add
      global.set 0
      return
    end
    call $fn_237
    unreachable)
  ;; Function 13106
  ;; Public source: (anonymous namespace)::DirectMaskSubRun::deviceRectAndNeedsTransform(SkMatrix const&) const | src/text/gpu/SubRunContainer.cpp | match: exact
  ;; Initial table slot: 7254
  (func $fn_13106 (type 4) (param i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i32.const 12
    i32.add
    local.get 1
    i32.const 8
    i32.add
    local.get 2
    call $fn_2798
    local.get 0
    local.get 3
    i32.load8_u offset=12
    i32.const 1
    i32.xor
    i32.store8
    local.get 0
    local.get 3
    v128.load offset=16 align=4
    v128.store offset=4 align=4
    local.get 3
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 13107
  ;; Public source: (anonymous namespace)::DirectMaskSubRun::canReuse(SkPaint const&, SkMatrix const&) const | src/text/gpu/SubRunContainer.cpp | match: exact
  ;; Initial table slot: 7248
  (func $fn_13107 (type 5) (param i32 i32 i32) (result i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 1
    global.set 0
    local.get 1
    i32.const 12
    i32.add
    local.get 0
    i32.const 8
    i32.add
    local.get 2
    call $fn_2798
    local.get 1
    i32.load8_u offset=12
    local.get 1
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 13108
  ;; Public source: (anonymous namespace)::DirectMaskSubRun::unflattenSize() const | src/text/gpu/SubRunContainer.cpp | match: exact
  ;; Initial table slot: 7247
  (func $fn_13108 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=204
    i32.const 2
    i32.shl
    local.get 0
    i32.load offset=76
    i32.const 3
    i32.shl
    i32.add
    i32.const 336
    i32.add)
  ;; Function 13109
  ;; Public source: portable::sub_float(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 581
  (func $fn_13109 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.get 12
    v128.load offset=16
    f32x4.sub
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
  ;; Function 13110
  ;; Public source: (anonymous namespace)::DirectMaskSubRun::draw(SkCanvas*, SkPoint, SkPaint const&, sk_sp<SkRefCnt>, std::__2::function<void (sktext::gpu::AtlasSubRun const*, SkPoint, SkPaint const&, sk_sp<SkRefCnt>, sktext::gpu::RendererData)> const&) const | src/text/gpu/SubRunContainer.cpp | match: likely
  ;; Initial table slot: 7246
  (func $fn_13110 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 1
    global.set 0
    local.get 2
    i64.load align=4
    local.set 6
    local.get 4
    i32.load
    local.set 2
    local.get 4
    i32.const 0
    i32.store
    local.get 1
    local.get 2
    i32.store offset=4
    local.get 0
    i32.load offset=8
    local.tee 4
    i32.const 1
    i32.eq
    local.set 2
    local.get 1
    local.get 6
    i64.store offset=8
    local.get 1
    local.get 4
    i32.store offset=24
    local.get 1
    local.get 2
    i32.store8 offset=21
    local.get 1
    i32.const 0
    i32.store8 offset=20
    local.get 1
    i32.const 0
    i32.store offset=16
    local.get 1
    local.get 0
    i32.store offset=28
    local.get 5
    i32.load offset=16
    local.tee 0
    if  ;; label = @1
      local.get 0
      local.get 1
      i32.const 28
      i32.add
      local.get 1
      i32.const 8
      i32.add
      local.get 3
      local.get 1
      i32.const 4
      i32.add
      local.get 1
      i32.const 16
      i32.add
      local.get 0
      i32.load
      i32.load offset=24
      call_indirect (type 11)
      block  ;; label = @2
        local.get 1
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
      local.get 1
      i32.const 32
      i32.add
      global.set 0
      return
    end
    call $fn_237
    unreachable)
  ;; Function 13111
  ;; Public source: sktext::gpu::SubRun::~SubRun() | src/text/gpu/SubRunContainer.cpp | match: exact
  ;; Initial table slot: 7241
  (func $fn_13111 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=4
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=4
    local.get 0
    i32.const 1838608
    i32.store
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load
      call_indirect (type 1)
      drop
    end
    local.get 0)
  ;; Function 13112
  ;; Public source: sktext::gpu::SDFMaskFilterImpl::getTypeName() const | src/text/gpu/SDFMaskFilter.cpp | match: exact
  ;; Initial table slot: 7235
  (func $fn_13112 (type 1) (param i32) (result i32)
    i32.const 50970)
  ;; Function 13113
  ;; Initial table slot: 7234
  (func $fn_13113 (type 1) (param i32) (result i32)
    i32.const 7232)
  ;; Function 13114
  ;; Public source: portable::sub_n_floats(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 580
  (func $fn_13114 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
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
      f32x4.sub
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
