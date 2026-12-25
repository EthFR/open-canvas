  ;; Function 12600
  ;; Public source: skgpu::ganesh::PathTessellateOp::onPrepare(GrOpFlushState*) | src/gpu/ganesh/ops/PathTessellateOp.cpp | match: exact
  ;; Initial table slot: 7895
  (func $fn_12600 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 96
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    i32.load offset=116
    local.tee 2
    i32.eqz
    if  ;; label = @1
      local.get 3
      local.get 1
      i32.const 8
      i32.add
      i32.store offset=68
      local.get 3
      local.get 1
      i32.load offset=196
      local.tee 2
      i32.load offset=4
      i32.store offset=72
      local.get 2
      i32.load8_u offset=12
      local.set 4
      local.get 3
      local.get 2
      i32.const 20
      i32.add
      i32.store offset=80
      local.get 3
      local.get 4
      i32.store8 offset=76
      local.get 3
      local.get 2
      i32.load offset=60
      i32.store offset=84
      local.get 3
      local.get 2
      i32.load offset=64
      i32.store offset=88
      local.get 3
      local.get 1
      i32.load offset=204
      i32.load offset=8
      i32.store offset=92
      local.get 3
      i32.const 12
      i32.add
      local.tee 2
      local.get 1
      call $fn_1412
      local.get 0
      local.get 3
      i32.const 68
      i32.add
      local.get 2
      call $fn_6269
      local.get 3
      i32.load offset=64
      local.set 2
      local.get 3
      i32.const 0
      i32.store offset=64
      local.get 2
      if  ;; label = @2
        local.get 2
        local.get 2
        i32.load
        i32.load offset=4
        call_indirect (type 0)
      end
      block  ;; label = @2
        local.get 3
        i32.load offset=40
        i32.const 2
        i32.lt_s
        br_if 0 (;@2;)
        local.get 3
        i32.load offset=44
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        local.get 2
        i32.load
        i32.const 1
        i32.sub
        local.tee 4
        i32.store
        local.get 4
        br_if 0 (;@2;)
        local.get 2
        call $free
      end
      local.get 0
      i32.load offset=116
      local.set 2
    end
    local.get 2
    local.get 1
    i32.const 4
    i32.add
    i32.const 0
    local.get 1
    select
    local.get 0
    i32.const 76
    i32.add
    local.get 0
    i32.load offset=52
    local.get 0
    i32.load offset=44
    local.get 2
    i32.load
    i32.load offset=8
    call_indirect (type 10)
    local.get 3
    i32.const 96
    i32.add
    global.set 0)
  ;; Function 12601
  ;; Public source: skgpu::ganesh::PathTessellateOp::onPrePrepare(GrRecordingContext*, GrSurfaceProxyView const&, GrAppliedClip*, GrDstProxyView const&, GrXferBarrierFlags, GrLoadOp) | src/gpu/ganesh/ops/PathTessellateOp.cpp | match: exact
  ;; Initial table slot: 7894
  (func $fn_12601 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 96
    i32.sub
    local.tee 7
    global.set 0
    local.get 2
    i32.load
    local.tee 8
    if (result i32)  ;; label = @1
      local.get 8
      local.get 8
      i32.load
      i32.load offset=20
      call_indirect (type 1)
    else
      i32.const 0
    end
    i32.load8_s offset=4
    local.set 8
    local.get 7
    i32.const 8
    i32.add
    local.get 1
    i32.const 20
    i32.add
    call $fn_1263
    local.get 7
    local.get 6
    i32.store offset=88
    local.get 7
    local.get 5
    i32.store offset=84
    local.get 7
    local.get 4
    i32.store offset=80
    local.get 7
    local.get 8
    i32.const 1
    i32.gt_s
    i32.store8 offset=76
    local.get 7
    local.get 2
    i32.store offset=72
    local.get 7
    local.get 7
    i32.load offset=8
    i32.store offset=68
    local.get 7
    local.get 1
    i32.load offset=8
    i32.load offset=120
    i32.store offset=92
    block  ;; label = @1
      local.get 3
      if  ;; label = @2
        local.get 7
        local.get 3
        i64.load offset=16 align=4
        i64.store offset=24
        local.get 7
        local.get 3
        v128.load align=4
        v128.store offset=8 align=8
        local.get 7
        local.get 3
        i32.load8_u offset=24
        i32.store8 offset=32
        local.get 7
        local.get 3
        i32.load offset=28
        local.tee 2
        i32.store offset=36
        block  ;; label = @3
          local.get 2
          i32.const 1
          i32.le_s
          if  ;; label = @4
            local.get 7
            local.get 3
            v128.load offset=32 align=4
            v128.store offset=40 align=4
            br 1 (;@3;)
          end
          local.get 3
          i32.load offset=32
          local.tee 2
          local.get 2
          i32.load
          i32.const 1
          i32.add
          i32.store
          local.get 7
          local.get 2
          i32.store offset=40
        end
        local.get 7
        local.get 3
        i32.load offset=48
        i32.store offset=56
        local.get 3
        i32.load offset=52
        local.set 2
        local.get 3
        i32.const 0
        i32.store offset=52
        local.get 7
        local.get 2
        i32.store offset=60
        br 1 (;@1;)
      end
      local.get 7
      i64.const 0
      i64.store offset=56
      local.get 7
      i32.const 0
      i32.store offset=36
      local.get 7
      i32.const 0
      i32.store8 offset=32
      local.get 7
      v128.const i32x4 0x00000000 0x00000000 0x20000000 0x20000000
      v128.store offset=16 align=8
      local.get 7
      i64.const 2305843009750564864
      i64.store offset=8
    end
    local.get 0
    local.get 7
    i32.const 68
    i32.add
    local.get 7
    i32.const 8
    i32.add
    call $fn_6269
    local.get 7
    i32.load offset=60
    local.set 2
    local.get 7
    i32.const 0
    i32.store offset=60
    local.get 2
    if  ;; label = @1
      local.get 2
      local.get 2
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    block  ;; label = @1
      local.get 7
      i32.load offset=36
      i32.const 2
      i32.lt_s
      br_if 0 (;@1;)
      local.get 7
      i32.load offset=40
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      local.get 2
      i32.load
      i32.const 1
      i32.sub
      local.tee 3
      i32.store
      local.get 3
      br_if 0 (;@1;)
      local.get 2
      call $free
    end
    local.get 1
    local.get 0
    i32.load offset=120
    local.get 1
    i32.load
    i32.load offset=36
    call_indirect (type 2)
    local.get 7
    i32.const 96
    i32.add
    global.set 0)
  ;; Function 12602
  ;; Public source: portable::mod_4_floats(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 653
  (func $fn_12602 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32 v128 v128)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.tee 13
    local.get 12
    v128.load offset=64
    local.tee 14
    local.get 13
    local.get 14
    f32x4.div
    f32x4.floor
    f32x4.mul
    f32x4.sub
    v128.store
    local.get 12
    local.get 12
    v128.load offset=16
    local.tee 13
    local.get 12
    v128.load offset=80
    local.tee 14
    local.get 13
    local.get 14
    f32x4.div
    f32x4.floor
    f32x4.mul
    f32x4.sub
    v128.store offset=16
    local.get 12
    local.get 12
    v128.load offset=32
    local.tee 13
    local.get 12
    v128.load offset=96
    local.tee 14
    local.get 13
    local.get 14
    f32x4.div
    f32x4.floor
    f32x4.mul
    f32x4.sub
    v128.store offset=32
    local.get 12
    local.get 12
    v128.load offset=48
    local.tee 13
    local.get 12
    v128.load offset=112
    local.tee 14
    local.get 13
    local.get 14
    f32x4.div
    f32x4.floor
    f32x4.mul
    f32x4.sub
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
  ;; Function 12603
  ;; Public source: skgpu::ganesh::PathTessellateOp::onCombineIfPossible(GrOp*, SkArenaAlloc*, GrCaps const&) | src/gpu/ganesh/ops/PathTessellateOp.cpp | match: exact
  ;; Initial table slot: 7893
  (func $fn_12603 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32)
    i32.const 2
    local.set 2
    block  ;; label = @1
      local.get 0
      i32.load offset=36
      local.get 1
      i32.load offset=36
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=40
      local.get 1
      i32.load offset=40
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=44
      local.get 1
      i32.load offset=44
      local.set 4
      local.get 0
      i32.const 60
      i32.add
      local.get 1
      i32.const 60
      i32.add
      call $fn_1849
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 76
      i32.add
      local.get 1
      i32.const 76
      i32.add
      call $fn_590
      i32.eqz
      br_if 0 (;@1;)
      i32.const 2147483647
      i32.xor
      local.get 4
      i32.lt_s
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load offset=44
      local.get 1
      i32.load offset=44
      i32.add
      i32.store offset=44
      local.get 0
      local.get 0
      i32.load offset=48
      local.get 1
      i32.load offset=48
      i32.or
      local.tee 4
      i32.store offset=48
      block  ;; label = @2
        local.get 4
        i32.const 8
        i32.and
        if  ;; label = @3
          local.get 1
          i32.load offset=52
          local.set 2
          br 1 (;@2;)
        end
        block  ;; label = @3
          local.get 0
          i32.load offset=52
          local.tee 3
          f32.load offset=60
          local.get 1
          i32.load offset=52
          local.tee 2
          f32.load offset=60
          f32.ne
          br_if 0 (;@3;)
          local.get 3
          f32.load offset=48
          local.get 2
          f32.load offset=48
          f32.ne
          br_if 0 (;@3;)
          local.get 3
          f32.load offset=52
          local.get 2
          f32.load offset=52
          f32.ne
          br_if 0 (;@3;)
          local.get 3
          f32.load offset=56
          local.get 2
          f32.load offset=56
          f32.eq
          br_if 1 (;@2;)
        end
        local.get 0
        local.get 4
        i32.const 8
        i32.or
        i32.store offset=48
      end
      local.get 0
      i32.load offset=56
      local.get 2
      i32.store
      local.get 0
      local.get 1
      i32.load offset=56
      i32.store offset=56
      i32.const 0
      local.set 2
    end
    local.get 2)
  ;; Function 12604
  ;; Public source: skgpu::ganesh::PathTessellateOp::finalize(GrCaps const&, GrAppliedClip const*, GrClampType) | src/gpu/ganesh/ops/PathTessellateOp.cpp | match: exact
  ;; Initial table slot: 7898
  (func $fn_12604 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    local.get 1
    i32.load offset=52
    local.tee 6
    v128.load offset=48 align=4
    v128.store offset=16 align=4
    local.get 5
    i32.const 3
    i32.const 1
    local.get 6
    f32.load offset=60
    f32.const 0x1p+0 (;=1;)
    f32.eq
    select
    i32.store offset=12
    local.get 0
    local.get 1
    i32.const 60
    i32.add
    local.get 5
    i32.const 12
    i32.add
    i32.const 0
    local.get 3
    local.get 2
    local.get 4
    local.get 6
    i32.const 48
    i32.add
    call $fn_1269
    local.get 0
    i32.load8_u
    i32.const 1
    i32.and
    i32.eqz
    if  ;; label = @1
      local.get 1
      i32.load offset=52
      local.tee 0
      local.get 1
      v128.load offset=76 align=4
      v128.store align=4
      local.get 0
      local.get 1
      i64.load offset=108 align=4
      i64.store offset=32 align=4
      local.get 0
      local.get 1
      v128.load offset=92 align=4
      v128.store offset=16 align=4
      local.get 1
      i32.const 908636
      v128.load align=4
      v128.store offset=76 align=4
      local.get 1
      i32.const 908668
      i64.load align=4
      i64.store offset=108 align=4
      local.get 1
      i32.const 908652
      v128.load align=4
      v128.store offset=92 align=4
    end
    local.get 5
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 12605
  ;; Public source: skgpu::ganesh::PathTessellateOp::visitProxies(std::__2::function<void (GrSurfaceProxy*, skgpu::Mipmapped)> const&) const | src/gpu/ganesh/ops/PathTessellateOp.cpp | match: exact
  ;; Initial table slot: 7892
  (func $fn_12605 (type 2) (param i32 i32)
    (local i32)
    local.get 0
    i32.load offset=120
    local.tee 2
    if  ;; label = @1
      local.get 2
      i32.load offset=124
      local.get 1
      call $fn_546
      return
    end
    local.get 0
    i32.const 60
    i32.add
    local.get 1
    call $fn_596)
  ;; Function 12606
  ;; Public source: (anonymous namespace)::BoundingBoxShader::makeProgramImpl(GrShaderCaps const&) const::Impl::onEmitCode(GrGeometryProcessor::ProgramImpl::EmitArgs&, GrGeometryProcessor::ProgramImpl::GrGPArgs*) | src/gpu/ganesh/ops/PathStencilCoverOp.cpp | match: close
  ;; Initial table slot: 7888
  (func $fn_12606 (type 4) (param i32 i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
    global.set 0
    local.get 1
    i32.load offset=8
    local.get 1
    i32.load offset=20
    call $fn_597
    block  ;; label = @1
      local.get 1
      i32.load offset=16
      i32.load8_u offset=74
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 1
        i32.load
        local.tee 4
        i32.load offset=300
        local.tee 5
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 5
        local.get 4
        i32.load offset=88
        i32.ge_s
        br_if 1 (;@1;)
        local.get 4
        i32.load offset=84
        local.get 5
        i32.const 2
        i32.shl
        i32.add
        i32.const 100070
        call $fn_224
      end
      local.get 1
      i32.load
      local.tee 4
      i32.load offset=300
      local.tee 5
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 5
      local.get 4
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 4
      i32.load offset=84
      local.get 5
      i32.const 2
      i32.shl
      i32.add
      i32.const 85373
      call $fn_224
      local.get 2
      i32.const 14
      i32.store8 offset=24
      local.get 2
      i32.const 36
      i32.add
      i32.const 63773
      call $fn_382
      local.get 2
      i32.const 14
      i32.store8
      local.get 2
      i32.const 12
      i32.add
      i32.const 34168
      call $fn_382
      local.get 0
      local.get 1
      i32.load offset=12
      local.tee 0
      i32.const 0
      i32.const 2
      i32.const 23
      i32.const 39168
      i32.const 1
      i32.const 0
      local.get 3
      i32.const 28
      i32.add
      local.get 0
      i32.load
      i32.load offset=52
      call_indirect (type 15)
      i32.store offset=24
      local.get 1
      i32.load offset=4
      local.tee 0
      i32.load
      i32.const 12
      i32.sub
      i32.load
      local.set 2
      local.get 3
      local.get 1
      i32.load offset=24
      i32.store offset=16
      local.get 3
      local.get 3
      i32.load offset=28
      i32.store offset=20
      local.get 0
      local.get 2
      i32.add
      i32.const 83814
      local.get 3
      i32.const 16
      i32.add
      call $fn_213
      local.get 1
      i32.load offset=4
      local.tee 0
      i32.load
      i32.const 12
      i32.sub
      i32.load
      local.set 2
      local.get 3
      local.get 1
      i32.load offset=28
      i32.store
      local.get 0
      local.get 2
      i32.add
      i32.const 100028
      local.get 3
      call $fn_213
      local.get 3
      i32.const 32
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 12607
  ;; Public source: (anonymous namespace)::BoundingBoxShader::makeProgramImpl(GrShaderCaps const&) const::Impl::setData(GrGLSLProgramDataManager const&, GrShaderCaps const&, GrGeometryProcessor const&) | src/gpu/ganesh/ops/PathStencilCoverOp.cpp | match: exact
  ;; Initial table slot: 7887
  (func $fn_12607 (type 6) (param i32 i32 i32 i32)
    local.get 1
    local.get 0
    i32.load offset=24
    local.get 3
    f32.load offset=44
    local.get 3
    f32.load offset=48
    local.get 3
    f32.load offset=52
    local.get 3
    f32.load offset=56
    local.get 1
    i32.load
    i32.load offset=64
    call_indirect (type 43))
  ;; Function 12608
  ;; Public source: (anonymous namespace)::BoundingBoxShader::makeProgramImpl(GrShaderCaps const&) const | src/gpu/ganesh/ops/PathStencilCoverOp.cpp | match: exact
  ;; Initial table slot: 7885
  (func $fn_12608 (type 3) (param i32 i32) (result i32)
    i32.const 28
    call $allocate_or_abort_207
    local.tee 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=8
    local.get 0
    i64.const 0
    i64.store offset=16
    local.get 0
    i32.const -1
    i32.store offset=24
    local.get 0
    i32.const 1843160
    i32.store
    local.get 0
    i32.const 1065353216
    i32.store offset=20
    local.get 0)
  ;; Function 12609
  ;; Public source: (anonymous namespace)::BoundingBoxShader::name() const | src/gpu/ganesh/ops/PathStencilCoverOp.cpp | match: exact
  ;; Initial table slot: 7883
  (func $fn_12609 (type 1) (param i32) (result i32)
    i32.const 41835)
  ;; Function 12610
  ;; Public source: skgpu::ganesh::PathStencilCoverOp::name() const | src/gpu/ganesh/ops/PathStencilCoverOp.cpp | match: exact
  ;; Initial table slot: 7875
  (func $fn_12610 (type 1) (param i32) (result i32)
    i32.const 45934)
  ;; Function 12611
  ;; Initial table slot: 7874
  (func $fn_12611 (type 0) (param i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=124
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
      call $fn_241
    end
    local.get 0
    i32.load offset=116
    local.tee 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=12
      call_indirect (type 0)
    end
    local.get 0
    i32.load offset=104
    local.tee 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=12
      call_indirect (type 0)
    end
    local.get 0
    i32.const 72
    i32.add
    call $fn_633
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
  ;; Function 12612
  ;; Public source: portable::mod_3_floats(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 652
  (func $fn_12612 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32 v128 v128)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.tee 13
    local.get 12
    v128.load offset=48
    local.tee 14
    local.get 13
    local.get 14
    f32x4.div
    f32x4.floor
    f32x4.mul
    f32x4.sub
    v128.store
    local.get 12
    local.get 12
    v128.load offset=16
    local.tee 13
    local.get 12
    v128.load offset=64
    local.tee 14
    local.get 13
    local.get 14
    f32x4.div
    f32x4.floor
    f32x4.mul
    f32x4.sub
    v128.store offset=16
    local.get 12
    local.get 12
    v128.load offset=32
    local.tee 13
    local.get 12
    v128.load offset=80
    local.tee 14
    local.get 13
    local.get 14
    f32x4.div
    f32x4.floor
    f32x4.mul
    f32x4.sub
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
  ;; Function 12613
  ;; Initial table slot: 7873
  (func $fn_12613 (type 1) (param i32) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=124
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
      call $fn_241
    end
    local.get 0
    i32.load offset=116
    local.tee 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=12
      call_indirect (type 0)
    end
    local.get 0
    i32.load offset=104
    local.tee 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=12
      call_indirect (type 0)
    end
    local.get 0
    i32.const 72
    i32.add
    call $fn_633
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
  ;; Function 12614
  ;; Initial table slot: 7879
  (func $fn_12614 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=88
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 0
        i32.load offset=100
        local.tee 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        i32.load offset=132
        i32.load offset=16
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=124
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 0
      i32.load offset=112
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        local.get 1
        i32.load offset=216
        local.get 0
        i32.load offset=92
        local.tee 3
        local.get 0
        i32.const 20
        i32.add
        call $fn_481
        local.get 3
        i32.load offset=124
        i32.load8_u offset=64
        i32.const 32
        i32.and
        if  ;; label = @3
          local.get 1
          i32.load offset=196
          i32.load offset=16
          i32.const 8
          i32.add
          local.set 4
          local.get 1
          i32.load offset=216
          local.tee 3
          i32.load offset=24
          i32.eqz
          if  ;; label = @4
            local.get 3
            local.get 4
            local.get 3
            i32.load
            i32.load offset=28
            call_indirect (type 2)
          end
        end
        local.get 0
        i32.load offset=104
        local.tee 3
        if  ;; label = @3
          local.get 3
          local.get 3
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        local.get 1
        i32.load offset=216
        local.get 2
        i32.const 0
        i32.store offset=8
        local.get 2
        i32.const 0
        i32.store offset=12
        local.get 2
        local.get 3
        i32.store offset=4
        local.get 2
        i32.const 12
        i32.add
        local.get 2
        i32.const 8
        i32.add
        local.get 2
        i32.const 4
        i32.add
        i32.const 0
        call $fn_937
        local.get 2
        i32.load offset=4
        local.tee 3
        if  ;; label = @3
          local.get 3
          local.get 3
          i32.load
          i32.load offset=12
          call_indirect (type 0)
        end
        local.get 2
        i32.load offset=8
        local.tee 3
        if  ;; label = @3
          local.get 3
          local.get 3
          i32.load
          i32.load offset=12
          call_indirect (type 0)
        end
        local.get 2
        i32.load offset=12
        local.tee 3
        if  ;; label = @3
          local.get 3
          local.get 3
          i32.load
          i32.load offset=12
          call_indirect (type 0)
        end
        i32.const 0
        local.set 3
        local.get 1
        i32.load offset=216
        local.get 0
        i32.load offset=112
        local.get 0
        i32.load offset=108
        call $fn_2198
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 1
      i32.load offset=216
      local.get 0
      i32.load offset=96
      local.tee 3
      local.get 0
      i32.const 20
      i32.add
      local.tee 4
      call $fn_481
      local.get 3
      i32.load offset=124
      i32.load8_u offset=64
      i32.const 32
      i32.and
      if  ;; label = @2
        local.get 1
        i32.load offset=196
        i32.load offset=16
        i32.const 8
        i32.add
        local.set 5
        local.get 1
        i32.load offset=216
        local.tee 3
        i32.load offset=24
        i32.eqz
        if  ;; label = @3
          local.get 3
          local.get 5
          local.get 3
          i32.load
          i32.load offset=28
          call_indirect (type 2)
        end
      end
      i32.const 0
      local.set 3
      local.get 0
      i32.load offset=88
      local.tee 5
      local.get 1
      local.get 5
      i32.load
      i32.load offset=12
      call_indirect (type 3)
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=100
      local.tee 3
      if  ;; label = @2
        local.get 1
        i32.load offset=216
        local.get 3
        local.get 4
        call $fn_481
        local.get 3
        i32.load offset=124
        i32.load8_u offset=64
        i32.const 32
        i32.and
        if  ;; label = @3
          local.get 1
          i32.load offset=196
          i32.load offset=16
          i32.const 8
          i32.add
          local.set 4
          local.get 1
          i32.load offset=216
          local.tee 3
          i32.load offset=24
          i32.eqz
          if  ;; label = @4
            local.get 3
            local.get 4
            local.get 3
            i32.load
            i32.load offset=28
            call_indirect (type 2)
          end
        end
        local.get 0
        i32.load offset=100
        local.tee 3
        i32.load offset=132
        local.set 4
        local.get 3
        i32.load offset=124
        local.set 5
        block  ;; label = @3
          local.get 1
          i32.load offset=216
          local.tee 3
          i32.load offset=24
          br_if 0 (;@3;)
          local.get 3
          local.get 4
          i32.const 0
          local.get 5
          local.get 3
          i32.load
          i32.load offset=32
          call_indirect (type 8)
          br_if 0 (;@3;)
          local.get 3
          i32.const 2
          i32.store offset=24
        end
        local.get 0
        i32.load offset=116
        local.tee 3
        if  ;; label = @3
          local.get 3
          local.get 3
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        local.get 0
        i32.load offset=124
        local.tee 4
        if  ;; label = @3
          local.get 4
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
        end
        local.get 1
        i32.load offset=216
        local.get 2
        local.get 3
        i32.store offset=8
        local.get 2
        i32.const 0
        i32.store offset=12
        local.get 2
        local.get 4
        i32.const 140
        i32.add
        i32.const 0
        local.get 4
        select
        i32.store offset=4
        local.get 2
        i32.const 12
        i32.add
        local.get 2
        i32.const 8
        i32.add
        local.get 2
        i32.const 4
        i32.add
        i32.const 0
        call $fn_937
        local.get 2
        i32.load offset=4
        local.tee 3
        if  ;; label = @3
          local.get 3
          local.get 3
          i32.load
          i32.load offset=12
          call_indirect (type 0)
        end
        local.get 2
        i32.load offset=8
        local.tee 3
        if  ;; label = @3
          local.get 3
          local.get 3
          i32.load
          i32.load offset=12
          call_indirect (type 0)
        end
        local.get 2
        i32.load offset=12
        local.tee 3
        if  ;; label = @3
          local.get 3
          local.get 3
          i32.load
          i32.load offset=12
          call_indirect (type 0)
        end
        i32.const 0
        local.set 3
        local.get 1
        i32.load offset=216
        local.get 0
        i32.load offset=44
        local.get 0
        i32.load offset=120
        i32.const 4
        call $fn_2197
        i32.eqz
        br_if 1 (;@1;)
      end
      i32.const 1
      local.set 3
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    local.get 3)
  ;; Function 12615
  ;; Initial table slot: 7878
  (func $fn_12615 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64 i64 f32 f32 f32 f32 f32 f32 f32 f32 v128)
    global.get 0
    i32.const 464
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=88
        local.tee 5
        br_if 0 (;@2;)
        local.get 3
        local.get 1
        i32.const 8
        i32.add
        i32.store offset=432
        local.get 3
        local.get 1
        i32.load offset=196
        local.tee 2
        i32.load offset=4
        i32.store offset=436
        local.get 2
        i32.load8_u offset=12
        local.set 5
        local.get 3
        local.get 2
        i32.const 20
        i32.add
        i32.store offset=444
        local.get 3
        local.get 5
        i32.store8 offset=440
        local.get 3
        local.get 2
        i32.load offset=60
        i32.store offset=448
        local.get 3
        local.get 2
        i32.load offset=64
        i32.store offset=452
        local.get 3
        local.get 1
        i32.load offset=204
        i32.load offset=8
        i32.store offset=456
        local.get 3
        i32.const 12
        i32.add
        local.tee 2
        local.get 1
        call $fn_1412
        local.get 0
        local.get 3
        i32.const 432
        i32.add
        local.get 2
        call $fn_6270
        local.get 3
        i32.load offset=64
        local.set 2
        local.get 3
        i32.const 0
        i32.store offset=64
        local.get 2
        if  ;; label = @3
          local.get 2
          local.get 2
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        block  ;; label = @3
          local.get 3
          i32.load offset=40
          i32.const 2
          i32.lt_s
          br_if 0 (;@3;)
          local.get 3
          i32.load offset=44
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          local.get 2
          i32.load
          i32.const 1
          i32.sub
          local.tee 5
          i32.store
          local.get 5
          br_if 0 (;@3;)
          local.get 2
          call $free
        end
        local.get 0
        i32.load offset=88
        local.tee 5
        br_if 0 (;@2;)
        i32.const 0
        local.set 2
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=92
      if  ;; label = @2
        local.get 3
        local.get 0
        i32.const 108
        i32.add
        i32.store offset=444
        local.get 3
        local.get 0
        i32.const 104
        i32.add
        i32.store offset=440
        local.get 3
        i32.const 1842760
        i32.store offset=432
        i32.const 0
        local.set 2
        local.get 3
        i32.const 0
        i32.store offset=452
        local.get 3
        local.get 1
        i32.const 4
        i32.add
        i32.const 0
        local.get 1
        select
        i32.store offset=436
        i32.const 2
        local.get 0
        i32.load offset=40
        local.tee 5
        local.get 5
        i32.const 2
        i32.le_s
        select
        i32.const 2
        i32.sub
        local.set 4
        local.get 5
        i32.const 536870914
        i32.ge_s
        if  ;; label = @3
          local.get 3
          local.get 4
          i32.store
          i32.const 118297
          local.get 3
          call $fn_231
          br 2 (;@1;)
        end
        block  ;; label = @3
          local.get 0
          block (result i32)  ;; label = @4
            block  ;; label = @5
              local.get 3
              i32.const 432
              i32.add
              i32.const 8
              local.get 4
              i32.const 3
              i32.mul
              i32.const 1842760
              i32.load
              call_indirect (type 5)
              local.tee 5
              if  ;; label = @6
                i32.const 0
                local.get 0
                i32.load offset=36
                local.tee 9
                i32.eqz
                br_if 2 (;@4;)
                drop
                local.get 3
                i32.const 16
                i32.add
                local.set 12
                loop  ;; label = @7
                  local.get 9
                  f32.load offset=20
                  local.set 19
                  local.get 9
                  f32.load offset=8
                  local.set 20
                  local.get 9
                  f32.load offset=12
                  local.set 21
                  local.get 9
                  f32.load offset=4
                  local.set 22
                  local.get 9
                  f32.load offset=16
                  local.set 23
                  local.get 9
                  f32.load
                  local.set 24
                  global.get 0
                  i32.const 32
                  i32.sub
                  local.tee 4
                  global.set 0
                  local.get 4
                  local.get 9
                  i32.const 40
                  i32.add
                  local.tee 8
                  i32.load
                  i64.load offset=52 align=4
                  i64.store offset=24 align=4
                  local.get 4
                  i32.load offset=28
                  local.get 3
                  i32.const 12
                  i32.add
                  local.tee 2
                  local.get 2
                  i32.const 4
                  i32.add
                  local.tee 6
                  i32.store
                  i32.const 1
                  i32.sub
                  i32.const 0
                  i32.lt_s
                  if  ;; label = @8
                    local.get 2
                    i32.const 33
                    i32.const 12
                    call $fn_277
                    local.tee 6
                    i32.store
                  end
                  local.get 6
                  i32.const 0
                  i32.store offset=8
                  local.get 6
                  i64.const 0
                  i64.store align=4
                  local.get 2
                  i64.const 0
                  i64.store offset=392 align=4
                  local.get 2
                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                  v128.store offset=400 align=4
                  local.get 2
                  i32.const 0
                  i32.store8 offset=416
                  local.get 2
                  local.get 2
                  i32.load
                  i32.store offset=388
                  local.get 4
                  local.get 8
                  i32.load
                  i64.load offset=52 align=4
                  i64.store offset=24 align=4
                  local.get 4
                  local.get 8
                  i32.load
                  i64.load offset=36 align=4
                  i64.store offset=16 align=4
                  local.get 4
                  i32.load offset=16
                  local.set 6
                  local.get 4
                  local.get 8
                  i32.load
                  i64.load offset=44 align=4
                  i64.store offset=8 align=4
                  local.get 4
                  i32.load offset=28
                  local.set 10
                  local.get 4
                  i32.load offset=24
                  local.set 7
                  local.get 4
                  v128.load32_zero offset=8
                  local.set 25
                  local.get 8
                  call $fn_730
                  local.set 8
                  local.get 2
                  local.get 25
                  local.get 7
                  local.get 10
                  i32.add
                  local.tee 10
                  i32x4.replace_lane 1
                  v128.store offset=400 align=4
                  local.get 2
                  local.get 6
                  i32.store offset=396
                  local.get 2
                  local.get 7
                  local.get 10
                  local.get 8
                  select
                  i32.store offset=392
                  local.get 4
                  i32.const 32
                  i32.add
                  global.set 0
                  local.get 2
                  local.set 8
                  local.get 3
                  i32.load8_u offset=428
                  i32.const 1
                  i32.ne
                  if  ;; label = @8
                    loop  ;; label = @9
                      block (result i64)  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 3
                              i32.load offset=404
                              local.tee 2
                              local.get 3
                              i32.load offset=416
                              i32.eq
                              if  ;; label = @14
                                local.get 3
                                i32.const 1
                                i32.store8 offset=428
                                br 1 (;@13;)
                              end
                              local.get 3
                              local.get 2
                              i32.const 1
                              i32.add
                              i32.store offset=404
                              local.get 3
                              i32.load offset=408
                              local.set 7
                              block  ;; label = @14
                                block  ;; label = @15
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      block  ;; label = @18
                                        block  ;; label = @19
                                          local.get 2
                                          i32.load8_u
                                          local.tee 4
                                          br_table 3 (;@16;) 3 (;@16;) 1 (;@18;) 1 (;@18;) 2 (;@17;) 5 (;@14;) 0 (;@19;)
                                        end
                                        unreachable
                                      end
                                      local.get 3
                                      local.get 7
                                      i32.const 16
                                      i32.add
                                      i32.store offset=408
                                      local.get 4
                                      i32.const 3
                                      i32.ne
                                      br_if 2 (;@15;)
                                      local.get 3
                                      local.get 3
                                      i32.load offset=412
                                      i32.const 4
                                      i32.add
                                      i32.store offset=412
                                      br 2 (;@15;)
                                    end
                                    local.get 3
                                    local.get 7
                                    i32.const 24
                                    i32.add
                                    i32.store offset=408
                                    br 1 (;@15;)
                                  end
                                  local.get 3
                                  local.get 7
                                  i32.const 8
                                  i32.add
                                  i32.store offset=408
                                  local.get 4
                                  i32.eqz
                                  br_if 4 (;@11;)
                                end
                                local.get 3
                                i32.load offset=400
                                local.tee 2
                                i32.load offset=8
                                i32.const 1
                                local.set 10
                                local.get 7
                                local.get 4
                                i32.const 135468
                                i32.add
                                i32.load8_u
                                i32.const 3
                                i32.shl
                                i32.add
                                i32.const 16
                                i32.sub
                                i64.load align=4
                                local.set 13
                                local.get 2
                                local.set 4
                                i32.const 1
                                i32.eq
                                if  ;; label = @15
                                  loop  ;; label = @16
                                    local.get 4
                                    i32.const 4
                                    i32.sub
                                    local.set 7
                                    local.get 4
                                    i32.const 12
                                    i32.sub
                                    local.set 4
                                    local.get 10
                                    i32.const 1
                                    i32.shl
                                    local.tee 10
                                    local.get 7
                                    i32.load
                                    i32.eq
                                    br_if 0 (;@16;)
                                  end
                                end
                                local.get 4
                                i32.const 12
                                i32.add
                                local.set 6
                                br 2 (;@12;)
                              end
                            end
                            local.get 8
                            i32.load
                            local.tee 6
                            i32.const 12
                            i32.add
                            local.tee 4
                            local.get 3
                            i32.load offset=400
                            local.tee 2
                            local.get 2
                            local.get 4
                            i32.gt_u
                            select
                            local.set 4
                            local.get 6
                            i64.load align=4
                            local.set 13
                            i32.const 0
                            local.set 10
                          end
                          local.get 13
                          br 1 (;@10;)
                        end
                        local.get 8
                        i32.load
                        local.tee 6
                        i32.const 12
                        i32.add
                        local.tee 4
                        local.get 3
                        i32.load offset=400
                        local.tee 2
                        local.get 2
                        local.get 4
                        i32.gt_u
                        select
                        local.set 4
                        local.get 6
                        i64.load align=4
                        local.set 13
                        i32.const 0
                        local.set 10
                        local.get 7
                        i64.load align=4
                      end
                      local.set 15
                      local.get 2
                      local.get 4
                      i32.ne
                      if  ;; label = @10
                        local.get 23
                        local.get 13
                        i64.const 32
                        i64.shr_u
                        i32.wrap_i64
                        f32.reinterpret_i32
                        local.tee 17
                        f32.mul
                        local.get 19
                        local.get 21
                        local.get 13
                        i32.wrap_i64
                        f32.reinterpret_i32
                        local.tee 18
                        f32.mul
                        f32.add
                        f32.add
                        i32.reinterpret_f32
                        i64.extend_i32_u
                        i64.const 32
                        i64.shl
                        local.get 24
                        local.get 18
                        f32.mul
                        local.get 20
                        local.get 22
                        local.get 17
                        f32.mul
                        f32.add
                        f32.add
                        i32.reinterpret_f32
                        i64.extend_i32_u
                        i64.or
                        local.set 16
                        loop  ;; label = @11
                          local.get 2
                          i32.const 12
                          i32.sub
                          local.tee 7
                          i64.load align=4
                          local.set 13
                          local.get 2
                          i64.load align=4
                          local.set 14
                          local.get 5
                          local.get 16
                          i64.store offset=16 align=1
                          local.get 5
                          local.get 23
                          local.get 14
                          i64.const 32
                          i64.shr_u
                          i32.wrap_i64
                          f32.reinterpret_i32
                          local.tee 17
                          f32.mul
                          local.get 19
                          local.get 21
                          local.get 14
                          i32.wrap_i64
                          f32.reinterpret_i32
                          local.tee 18
                          f32.mul
                          f32.add
                          f32.add
                          f32.store offset=12 align=1
                          local.get 5
                          local.get 24
                          local.get 18
                          f32.mul
                          local.get 20
                          local.get 22
                          local.get 17
                          f32.mul
                          f32.add
                          f32.add
                          f32.store offset=8 align=1
                          local.get 5
                          local.get 23
                          local.get 13
                          i64.const 32
                          i64.shr_u
                          i32.wrap_i64
                          f32.reinterpret_i32
                          local.tee 17
                          f32.mul
                          local.get 19
                          local.get 21
                          local.get 13
                          i32.wrap_i64
                          f32.reinterpret_i32
                          local.tee 18
                          f32.mul
                          f32.add
                          f32.add
                          f32.store offset=4 align=1
                          local.get 5
                          local.get 24
                          local.get 18
                          f32.mul
                          local.get 20
                          local.get 22
                          local.get 17
                          f32.mul
                          f32.add
                          f32.add
                          f32.store align=1
                          local.get 11
                          i32.const 1
                          i32.add
                          local.set 11
                          local.get 5
                          i32.const 24
                          i32.add
                          local.set 5
                          local.get 7
                          local.tee 2
                          local.get 4
                          i32.ne
                          br_if 0 (;@11;)
                        end
                      end
                      local.get 3
                      local.get 6
                      i32.store offset=400
                      local.get 6
                      local.get 10
                      i32.store offset=8
                      local.get 6
                      local.get 15
                      i64.store align=4
                      local.get 3
                      i32.load8_u offset=428
                      i32.eqz
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 12
                  local.get 8
                  i32.load
                  local.tee 2
                  i32.ne
                  if  ;; label = @8
                    local.get 2
                    call $free_if_nonzero_208
                  end
                  local.get 9
                  i32.load offset=64
                  local.tee 9
                  br_if 0 (;@7;)
                end
                br 1 (;@5;)
              end
              local.get 4
              i32.eqz
              br_if 2 (;@3;)
              i32.const 116424
              i32.const 0
              call $fn_231
              br 4 (;@1;)
            end
            local.get 11
            i32.const 3
            i32.mul
          end
          local.tee 2
          i32.store offset=112
          local.get 3
          i32.const 432
          i32.add
          local.get 2
          call $fn_6273
        end
        local.get 0
        i32.load offset=88
        local.set 5
      end
      i32.const 0
      local.set 2
      local.get 5
      local.get 1
      i32.const 4
      i32.add
      local.tee 4
      i32.const 0
      local.get 1
      select
      local.get 0
      i32.load offset=96
      i32.load offset=132
      i32.const 48
      i32.add
      local.get 0
      i32.load offset=36
      local.get 0
      i32.load offset=40
      local.get 5
      i32.load
      i32.load offset=8
      call_indirect (type 10)
      i32.eqz
      if  ;; label = @2
        i32.const 116824
        i32.const 0
        call $fn_231
        br 1 (;@1;)
      end
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=100
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          local.get 4
          local.get 2
          i32.load offset=132
          i32.load offset=36
          local.get 0
          i32.load offset=44
          local.get 0
          i32.const 116
          i32.add
          local.get 0
          i32.const 120
          i32.add
          local.get 4
          i32.load
          i32.load offset=12
          call_indirect (type 10)
          i32.store offset=8
          local.get 3
          i32.load offset=8
          local.tee 2
          i32.eqz
          br_if 1 (;@2;)
          local.get 0
          i32.load offset=36
          local.tee 5
          i32.eqz
          br_if 0 (;@3;)
          loop  ;; label = @4
            local.get 5
            i32.load
            local.set 4
            local.get 3
            local.get 2
            i32.const 4
            i32.add
            i32.store offset=8
            local.get 2
            local.get 4
            i32.store align=1
            local.get 5
            i32.load offset=12
            local.set 2
            local.get 3
            local.get 3
            i32.load offset=8
            local.tee 4
            i32.const 4
            i32.add
            i32.store offset=8
            local.get 4
            local.get 2
            i32.store align=1
            local.get 5
            i32.load offset=4
            local.set 2
            local.get 3
            local.get 3
            i32.load offset=8
            local.tee 4
            i32.const 4
            i32.add
            i32.store offset=8
            local.get 4
            local.get 2
            i32.store align=1
            local.get 5
            i32.load offset=16
            local.set 2
            local.get 3
            local.get 3
            i32.load offset=8
            local.tee 4
            i32.const 4
            i32.add
            i32.store offset=8
            local.get 4
            local.get 2
            i32.store align=1
            local.get 5
            i32.load offset=8
            local.set 2
            local.get 3
            local.get 3
            i32.load offset=8
            local.tee 4
            i32.const 4
            i32.add
            i32.store offset=8
            local.get 4
            local.get 2
            i32.store align=1
            local.get 5
            i32.load offset=20
            local.set 2
            local.get 3
            local.get 3
            i32.load offset=8
            local.tee 4
            i32.const 4
            i32.add
            i32.store offset=8
            local.get 4
            local.get 2
            i32.store align=1
            block  ;; label = @5
              local.get 5
              i32.load8_u offset=44
              i32.const 2
              i32.and
              if  ;; label = @6
                local.get 3
                i32.const 432
                i32.add
                local.tee 4
                local.get 1
                i32.load offset=196
                i32.load offset=4
                i32.load
                local.tee 2
                if (result i32)  ;; label = @7
                  local.get 2
                  local.get 2
                  i32.load
                  i32.load offset=20
                  call_indirect (type 1)
                else
                  i32.const 0
                end
                local.tee 2
                local.get 2
                i32.load
                i32.const 12
                i32.sub
                i32.load
                i32.add
                call $fn_486
                local.get 3
                i64.const 0
                i64.store offset=12 align=4
                local.get 3
                local.get 3
                i32.load offset=436
                f32.convert_i32_s
                f32.store offset=24
                local.get 3
                local.get 3
                i32.load offset=432
                f32.convert_i32_s
                f32.store offset=20
                local.get 3
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store offset=432 align=8
                local.get 5
                local.get 4
                local.get 3
                i32.const 12
                i32.add
                call $fn_2032
                i32.eqz
                if  ;; label = @7
                  local.get 5
                  i32.load offset=40
                  i32.const 60
                  i32.add
                  local.set 4
                end
                local.get 3
                i32.load offset=8
                local.tee 2
                local.get 4
                v128.load align=1
                v128.store align=1
                local.get 3
                local.get 2
                i32.const 16
                i32.add
                local.tee 2
                i32.store offset=8
                br 1 (;@5;)
              end
              local.get 5
              i32.load offset=40
              local.set 4
              local.get 3
              local.get 3
              i32.load offset=8
              local.tee 8
              i32.const 16
              i32.add
              local.tee 2
              i32.store offset=8
              local.get 8
              local.get 4
              v128.load offset=60 align=1
              v128.store align=1
            end
            local.get 5
            i32.load offset=64
            local.tee 5
            br_if 0 (;@4;)
          end
        end
        block  ;; label = @3
          local.get 1
          i32.load offset=204
          i32.load offset=8
          i32.load offset=12
          i32.load8_u offset=74
          br_if 0 (;@3;)
          block  ;; label = @4
            i32.const 1869596
            i32.atomic.load8_u
            i32.const 1
            i32.and
            br_if 0 (;@4;)
            i32.const 1869596
            call $fn_215
            i32.eqz
            br_if 0 (;@4;)
            i32.const 1869596
            i32.const 257
            i32.store16 align=1
          end
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                i32.const 1869608
                i32.atomic.load8_u
                br_table 0 (;@6;) 1 (;@5;) 2 (;@4;) 1 (;@5;)
              end
              i32.const 1869608
              i32.const 0
              i32.const 1
              i32.atomic.rmw8.cmpxchg_u
              br_if 0 (;@5;)
              i32.const 1869588
              i64.const 0
              i64.store align=4
              i32.const 1869556
              i64.const 0
              i64.store align=4
              i32.const 1869552
              i32.const 1869556
              i32.store
              call $fn_514
              local.set 2
              i32.const 1869552
              i32.load
              local.tee 5
              i32.const 1869556
              i32.ne
              if  ;; label = @6
                local.get 5
                call $free_if_nonzero_208
              end
              i32.const 1869592
              i32.const 0
              i32.store
              i32.const 1869560
              local.get 2
              i32.store
              i32.const 1869552
              i32.const 1869556
              i32.store
              i32.const 1869556
              i32.const 1869560
              i32.const 4
              i32.const 0
              call $fn_250
              i32.store
              i32.const 1869608
              i32.const 2
              i32.atomic.store8
              br 1 (;@4;)
            end
            loop  ;; label = @5
              i32.const 1869608
              i32.atomic.load8_u
              i32.const 2
              i32.ne
              br_if 0 (;@5;)
            end
          end
          block  ;; label = @4
            i32.const 1869604
            i32.atomic.load8_u
            i32.const 1
            i32.and
            br_if 0 (;@4;)
            i32.const 1869604
            call $fn_215
            i32.eqz
            br_if 0 (;@4;)
            i32.const 1869600
            i32.const 1869552
            i32.store
            i32.const 1869604
            i32.const 257
            i32.store16 align=1
          end
          local.get 3
          i32.const 12
          i32.add
          local.get 1
          i32.load offset=208
          i32.const 0
          i32.const 32
          i32.const 864960
          i32.const 1869600
          i32.load
          call $fn_1853
          local.get 3
          i32.load offset=12
          local.set 2
          local.get 3
          i32.const 0
          i32.store offset=12
          local.get 0
          i32.load offset=124
          local.set 1
          local.get 0
          local.get 2
          i32.store offset=124
          local.get 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 1
            call $fn_241
          end
          local.get 3
          i32.load offset=12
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
          call $fn_241
        end
        i32.const 1
        local.set 2
        br 1 (;@1;)
      end
      i32.const 0
      local.set 2
      i32.const 116476
      i32.const 0
      call $fn_231
    end
    local.get 3
    i32.const 464
    i32.add
    global.set 0
    local.get 2)
  ;; Function 12616
  ;; Public source: skgpu::ganesh::PathStencilCoverOp::onPrePrepare(GrRecordingContext*, GrSurfaceProxyView const&, GrAppliedClip*, GrDstProxyView const&, GrXferBarrierFlags, GrLoadOp) | src/gpu/ganesh/ops/PathStencilCoverOp.cpp | match: exact
  ;; Initial table slot: 7877
  (func $fn_12616 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 96
    i32.sub
    local.tee 7
    global.set 0
    local.get 2
    i32.load
    local.tee 8
    if (result i32)  ;; label = @1
      local.get 8
      local.get 8
      i32.load
      i32.load offset=20
      call_indirect (type 1)
    else
      i32.const 0
    end
    i32.load8_s offset=4
    local.set 8
    local.get 7
    i32.const 8
    i32.add
    local.get 1
    i32.const 20
    i32.add
    call $fn_1263
    local.get 7
    local.get 6
    i32.store offset=88
    local.get 7
    local.get 5
    i32.store offset=84
    local.get 7
    local.get 4
    i32.store offset=80
    local.get 7
    local.get 8
    i32.const 1
    i32.gt_s
    i32.store8 offset=76
    local.get 7
    local.get 2
    i32.store offset=72
    local.get 7
    local.get 7
    i32.load offset=8
    i32.store offset=68
    local.get 7
    local.get 1
    i32.load offset=8
    i32.load offset=120
    i32.store offset=92
    block  ;; label = @1
      local.get 3
      if  ;; label = @2
        local.get 7
        local.get 3
        i64.load offset=16 align=4
        i64.store offset=24
        local.get 7
        local.get 3
        v128.load align=4
        v128.store offset=8 align=8
        local.get 7
        local.get 3
        i32.load8_u offset=24
        i32.store8 offset=32
        local.get 7
        local.get 3
        i32.load offset=28
        local.tee 2
        i32.store offset=36
        block  ;; label = @3
          local.get 2
          i32.const 1
          i32.le_s
          if  ;; label = @4
            local.get 7
            local.get 3
            v128.load offset=32 align=4
            v128.store offset=40 align=4
            br 1 (;@3;)
          end
          local.get 3
          i32.load offset=32
          local.tee 2
          local.get 2
          i32.load
          i32.const 1
          i32.add
          i32.store
          local.get 7
          local.get 2
          i32.store offset=40
        end
        local.get 7
        local.get 3
        i32.load offset=48
        i32.store offset=56
        local.get 3
        i32.load offset=52
        local.set 2
        local.get 3
        i32.const 0
        i32.store offset=52
        local.get 7
        local.get 2
        i32.store offset=60
        br 1 (;@1;)
      end
      local.get 7
      i64.const 0
      i64.store offset=56
      local.get 7
      i32.const 0
      i32.store offset=36
      local.get 7
      i32.const 0
      i32.store8 offset=32
      local.get 7
      v128.const i32x4 0x00000000 0x00000000 0x20000000 0x20000000
      v128.store offset=16 align=8
      local.get 7
      i64.const 2305843009750564864
      i64.store offset=8
    end
    local.get 0
    local.get 7
    i32.const 68
    i32.add
    local.get 7
    i32.const 8
    i32.add
    call $fn_6270
    local.get 7
    i32.load offset=60
    local.set 2
    local.get 7
    i32.const 0
    i32.store offset=60
    local.get 2
    if  ;; label = @1
      local.get 2
      local.get 2
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    block  ;; label = @1
      local.get 7
      i32.load offset=36
      i32.const 2
      i32.lt_s
      br_if 0 (;@1;)
      local.get 7
      i32.load offset=40
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      local.get 2
      i32.load
      i32.const 1
      i32.sub
      local.tee 3
      i32.store
      local.get 3
      br_if 0 (;@1;)
      local.get 2
      call $free
    end
    local.get 0
    i32.load offset=92
    local.tee 2
    if  ;; label = @1
      local.get 1
      local.get 2
      local.get 1
      i32.load
      i32.load offset=36
      call_indirect (type 2)
    end
    local.get 0
    i32.load offset=96
    local.tee 2
    if  ;; label = @1
      local.get 1
      local.get 2
      local.get 1
      i32.load
      i32.load offset=36
      call_indirect (type 2)
    end
    local.get 0
    i32.load offset=100
    local.tee 0
    if  ;; label = @1
      local.get 1
      local.get 0
      local.get 1
      i32.load
      i32.load offset=36
      call_indirect (type 2)
    end
    local.get 7
    i32.const 96
    i32.add
    global.set 0)
  ;; Function 12617
  ;; Initial table slot: 7872
  (func $fn_12617 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 65
    i32.sub
    local.tee 0
    local.get 0
    i32.load
    i32.load
    call_indirect (type 1)
    drop
    local.get 0)
  ;; Function 12618
  ;; Public source: skgpu::ganesh::PathStencilCoverOp::finalize(GrCaps const&, GrAppliedClip const*, GrClampType) | src/gpu/ganesh/ops/PathStencilCoverOp.cpp | match: exact
  ;; Initial table slot: 7880
  (func $fn_12618 (type 9) (param i32 i32 i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    local.get 1
    v128.load offset=56 align=4
    v128.store offset=16 align=4
    local.get 5
    i32.const 3
    i32.const 1
    local.get 1
    f32.load offset=68
    f32.const 0x1p+0 (;=1;)
    f32.eq
    select
    i32.store offset=12
    local.get 0
    local.get 1
    i32.const 72
    i32.add
    local.get 5
    i32.const 12
    i32.add
    i32.const 0
    local.get 3
    local.get 2
    local.get 4
    local.get 1
    i32.const 56
    i32.add
    call $fn_1269
    local.get 5
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 12619
  ;; Initial table slot: 7881
  (func $fn_12619 (type 1) (param i32) (result i32)
    i32.const 3
    i32.const 2
    local.get 0
    i32.load offset=52
    select)
  ;; Function 12620
  ;; Public source: skgpu::ganesh::PathStencilCoverOp::visitProxies(std::__2::function<void (GrSurfaceProxy*, skgpu::Mipmapped)> const&) const | src/gpu/ganesh/ops/PathStencilCoverOp.cpp | match: exact
  ;; Initial table slot: 7876
  (func $fn_12620 (type 2) (param i32 i32)
    (local i32)
    local.get 0
    i32.load offset=100
    local.tee 2
    if  ;; label = @1
      local.get 2
      i32.load offset=124
      local.get 1
      call $fn_546
      return
    end
    local.get 0
    i32.const 72
    i32.add
    local.get 1
    call $fn_596)
  ;; Function 12621
  ;; Public source: skgpu::ganesh::(anonymous namespace)::HullShader::makeProgramImpl(GrShaderCaps const&) const::Impl::emitVertexCode(GrShaderCaps const&, GrPathTessellationShader const&, GrGLSLVertexBuilder*, GrGLSLVaryingHandler*, GrGeometryProcessor::ProgramImpl::GrGPArgs*) | src/gpu/ganesh/ops/PathInnerTriangulateOp.cpp | match: close
  ;; Initial table slot: 7870
  (func $fn_12621 (type 11) (param i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 224
    i32.sub
    local.tee 0
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load8_u offset=23
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 3
          i32.load offset=88
          i32.const 7
          i32.le_s
          br_if 2 (;@1;)
          local.get 3
          i32.load offset=84
          i32.const 28
          i32.add
          i32.const 6280
          call $fn_224
          br 1 (;@2;)
        end
        local.get 0
        i64.const 0
        i64.store offset=208
        local.get 0
        i32.const 220
        i32.add
        local.tee 2
        i32.const 23557
        local.get 0
        i32.const 208
        i32.add
        call $fn_373
        local.get 3
        i32.load offset=88
        i32.const 7
        i32.le_s
        br_if 1 (;@1;)
        local.get 3
        i32.load offset=84
        i32.const 28
        i32.add
        local.get 0
        i32.load offset=220
        i32.const 8
        i32.add
        call $fn_224
        local.get 2
        call $fn_209
        drop
        local.get 0
        i64.const 4607182418800017408
        i64.store offset=192
        local.get 2
        i32.const 6169
        local.get 0
        i32.const 192
        i32.add
        call $fn_373
        local.get 3
        i32.load offset=88
        i32.const 7
        i32.le_s
        br_if 1 (;@1;)
        local.get 3
        i32.load offset=84
        i32.const 28
        i32.add
        local.get 0
        i32.load offset=220
        i32.const 8
        i32.add
        call $fn_224
        local.get 2
        call $fn_209
        drop
      end
      local.get 3
      i32.load offset=300
      local.tee 2
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 2
      local.get 3
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 3
      i32.load offset=84
      local.get 2
      i32.const 2
      i32.shl
      i32.add
      i32.const 2044
      call $fn_224
      local.get 1
      i32.load8_u offset=74
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 3
        i32.load offset=300
        local.tee 1
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 1
        local.get 3
        i32.load offset=88
        i32.ge_s
        br_if 1 (;@1;)
        local.get 3
        i32.load offset=84
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        i32.const 89932
        call $fn_224
      end
      local.get 3
      i32.load offset=300
      local.tee 1
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 1
      local.get 3
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 3
      i32.load offset=84
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      i32.const 85791
      call $fn_224
      local.get 0
      i64.const 12884901888
      i64.store offset=176
      local.get 3
      i32.const 85159
      local.get 0
      i32.const 176
      i32.add
      call $fn_213
      local.get 0
      i64.const 1
      i64.store offset=160
      local.get 3
      i32.const 85177
      local.get 0
      i32.const 160
      i32.add
      call $fn_213
      local.get 0
      i32.const 1
      i32.store offset=152
      local.get 0
      i64.const 0
      i64.store offset=144
      local.get 3
      i32.const 95136
      local.get 0
      i32.const 144
      i32.add
      call $fn_213
      local.get 0
      i64.const 1
      i64.store offset=128
      local.get 3
      i32.const 85159
      local.get 0
      i32.const 128
      i32.add
      call $fn_213
      local.get 0
      i64.const 4294967298
      i64.store offset=112
      local.get 3
      i32.const 85177
      local.get 0
      i32.const 112
      i32.add
      call $fn_213
      local.get 0
      i32.const 2
      i32.store offset=104
      local.get 0
      i64.const 4294967297
      i64.store offset=96
      local.get 3
      i32.const 95136
      local.get 0
      i32.const 96
      i32.add
      call $fn_213
      local.get 0
      i64.const 4294967298
      i64.store offset=80
      local.get 3
      i32.const 85159
      local.get 0
      i32.const 80
      i32.add
      call $fn_213
      local.get 0
      i64.const 8589934595
      i64.store offset=64
      local.get 3
      i32.const 85177
      local.get 0
      i32.const -64
      i32.sub
      call $fn_213
      local.get 0
      i32.const 3
      i32.store offset=56
      local.get 0
      i64.const 8589934594
      i64.store offset=48
      local.get 3
      i32.const 95136
      local.get 0
      i32.const 48
      i32.add
      call $fn_213
      local.get 0
      i64.const 8589934595
      i64.store offset=32
      local.get 3
      i32.const 85159
      local.get 0
      i32.const 32
      i32.add
      call $fn_213
      local.get 0
      i64.const 12884901888
      i64.store offset=16
      local.get 3
      i32.const 85177
      local.get 0
      i32.const 16
      i32.add
      call $fn_213
      local.get 0
      i64.const 12884901891
      i64.store
      local.get 0
      i32.const 0
      i32.store offset=8
      local.get 3
      i32.const 95136
      local.get 0
      call $fn_213
      local.get 3
      i32.load offset=300
      local.tee 1
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 1
      local.get 3
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 3
      i32.load offset=84
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      i32.const 88531
      call $fn_224
      local.get 5
      i32.const 14
      i32.store8 offset=24
      local.get 5
      i32.const 36
      i32.add
      i32.const 63773
      call $fn_382
      local.get 5
      i32.const 14
      i32.store8
      local.get 5
      i32.const 12
      i32.add
      i32.const 34168
      call $fn_382
      local.get 0
      i32.const 224
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 12622
  ;; Public source: portable::mod_2_floats(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 651
  (func $fn_12622 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32 v128 v128)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.tee 13
    local.get 12
    v128.load offset=32
    local.tee 14
    local.get 13
    local.get 14
    f32x4.div
    f32x4.floor
    f32x4.mul
    f32x4.sub
    v128.store
    local.get 12
    local.get 12
    v128.load offset=16
    local.tee 13
    local.get 12
    v128.load offset=48
    local.tee 14
    local.get 13
    local.get 14
    f32x4.div
    f32x4.floor
    f32x4.mul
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
  ;; Function 12623
  ;; Public source: GrPathTessellationShader::Impl::~Impl() | src/gpu/ganesh/ops/PathInnerTriangulateOp.cpp (shared by several files) | match: exact
  ;; Initial table slot: 7811
  (func $fn_12623 (type 1) (param i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.const 1842512
    i32.store
    local.get 0
    i32.const 36
    i32.add
    call $fn_209
    drop
    local.get 0
    i32.const 1839628
    i32.store
    local.get 0
    i32.load offset=12
    local.tee 1
    if  ;; label = @1
      loop  ;; label = @2
        local.get 1
        i32.load
        local.get 1
        i32.const 48
        i32.add
        call $fn_209
        drop
        local.get 1
        i32.const 44
        i32.add
        call $fn_209
        drop
        local.get 1
        i32.const 40
        i32.add
        call $fn_209
        drop
        local.get 1
        call $free
        local.tee 1
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load offset=4
    local.set 2
    local.get 0
    i32.const 0
    i32.store offset=4
    local.get 2
    if  ;; label = @1
      local.get 0
      i32.load offset=8
      drop
      local.get 2
      call $free
    end
    local.get 0)
  ;; Function 12624
  ;; Public source: skgpu::ganesh::(anonymous namespace)::HullShader::makeProgramImpl(GrShaderCaps const&) const | src/gpu/ganesh/ops/PathInnerTriangulateOp.cpp | match: exact
  ;; Initial table slot: 7868
  (func $fn_12624 (type 3) (param i32 i32) (result i32)
    i32.const 40
    call $allocate_or_abort_207
    local.tee 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=8
    local.get 0
    i64.const 0
    i64.store offset=16
    local.get 0
    i64.const 0
    i64.store offset=32
    local.get 0
    i64.const -1
    i64.store offset=24 align=4
    local.get 0
    i32.const 1842512
    i32.store
    local.get 0
    i32.const 1065353216
    i32.store offset=20
    local.get 0
    i32.const -1
    i32.store offset=32
    local.get 0
    i32.const 36
    i32.add
    i32.const 1853300
    i32.store
    local.get 0
    i32.const 1842960
    i32.store
    local.get 0)
  ;; Function 12625
  ;; Public source: skgpu::ganesh::(anonymous namespace)::HullShader::name() const | src/gpu/ganesh/ops/PathInnerTriangulateOp.cpp | match: exact
  ;; Initial table slot: 7866
  (func $fn_12625 (type 1) (param i32) (result i32)
    i32.const 41991)
  ;; Function 12626
  ;; Public source: skgpu::ganesh::(anonymous namespace)::HullShader::~HullShader() | match: likely
  ;; Initial table slot: 7865
  (func $fn_12626 (type 0) (param i32)
    local.get 0
    i32.const 1842912
    i32.store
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
    call $fn_676)
  ;; Function 12627
  ;; Public source: skgpu::ganesh::(anonymous namespace)::HullShader::~HullShader() | src/gpu/ganesh/ops/PathInnerTriangulateOp.cpp | match: exact
  ;; Initial table slot: 7864
  (func $fn_12627 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 1842912
    i32.store
    local.get 0
    i32.load8_u offset=164
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=156
      call $free_if_nonzero_208
    end
    local.get 0)
  ;; Function 12628
  ;; Public source: GrTriangulator::~GrTriangulator() | src/gpu/ganesh/geometry/GrAATriangulator.cpp (shared by several files) | match: exact
  ;; Initial table slot: 7828
  (func $fn_12628 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 1842692
    i32.store
    local.get 0
    i32.const 4
    i32.add
    call $fn_217
    drop
    local.get 0)
  ;; Function 12629
  ;; Initial table slot: 7835
  (func $fn_12629 (type 1) (param i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    i32.const 1842868
    i32.store
    block  ;; label = @1
      local.get 0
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
      call $fn_241
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=36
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
      call $fn_241
    end
    local.get 0
    i32.load offset=24
    local.tee 2
    if  ;; label = @1
      local.get 0
      i32.load offset=20
      local.tee 1
      local.get 2
      i32.const 12
      i32.mul
      i32.add
      local.set 3
      loop  ;; label = @2
        local.get 1
        i32.load
        local.tee 2
        if  ;; label = @3
          local.get 2
          local.get 2
          i32.load
          i32.load offset=12
          call_indirect (type 0)
        end
        local.get 1
        i32.const 12
        i32.add
        local.tee 1
        local.get 3
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load8_u offset=28
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=20
      call $free_if_nonzero_208
    end
    local.get 0)
  ;; Function 12630
  ;; Public source: skgpu::ganesh::PathInnerTriangulateOp::name() const | src/gpu/ganesh/ops/PathInnerTriangulateOp.cpp | match: exact
  ;; Initial table slot: 7855
  (func $fn_12630 (type 1) (param i32) (result i32)
    i32.const 46080)
  ;; Function 12631
  ;; Initial table slot: 7854
  (func $fn_12631 (type 0) (param i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=192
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
      call $fn_241
    end
    local.get 0
    i32.load offset=180
    local.tee 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=12
      call_indirect (type 0)
    end
    local.get 0
    i32.load8_u offset=172
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=164
      call $free_if_nonzero_208
    end
    local.get 0
    i32.const 108
    i32.add
    call $fn_633
    local.get 0
    i32.const 80
    i32.add
    call $fn_217
    drop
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
  ;; Function 12632
  ;; Initial table slot: 7853
  (func $fn_12632 (type 1) (param i32) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=192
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
      call $fn_241
    end
    local.get 0
    i32.load offset=180
    local.tee 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=12
      call_indirect (type 0)
    end
    local.get 0
    i32.load8_u offset=172
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=164
      call $free_if_nonzero_208
    end
    local.get 0
    i32.const 108
    i32.add
    call $fn_633
    local.get 0
    i32.const 80
    i32.add
    call $fn_217
    drop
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
  ;; Function 12633
  ;; Public source: portable::mod_float(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 650
  (func $fn_12633 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32 v128 v128)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.tee 13
    local.get 12
    v128.load offset=16
    local.tee 14
    local.get 13
    local.get 14
    f32x4.div
    f32x4.floor
    f32x4.mul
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
  ;; Function 12634
  ;; Initial table slot: 7859
  (func $fn_12634 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=176
        local.tee 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        i32.load offset=132
        i32.load offset=16
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=192
        br_if 0 (;@2;)
        i32.const 0
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 0
        i32.load offset=152
        local.tee 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=216
        local.get 4
        local.get 0
        i32.const 20
        i32.add
        call $fn_481
        local.get 4
        i32.load offset=124
        i32.load8_u offset=64
        i32.const 32
        i32.and
        if  ;; label = @3
          local.get 1
          i32.load offset=196
          i32.load offset=16
          i32.const 8
          i32.add
          local.set 3
          local.get 1
          i32.load offset=216
          local.tee 4
          i32.load offset=24
          i32.eqz
          if  ;; label = @4
            local.get 4
            local.get 3
            local.get 4
            i32.load
            i32.load offset=28
            call_indirect (type 2)
          end
        end
        local.get 0
        i32.load offset=148
        local.get 1
        call $fn_3758
        br_if 0 (;@2;)
        i32.const 0
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 0
        i32.load offset=180
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=168
        local.tee 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=164
        local.tee 4
        local.get 3
        i32.const 2
        i32.shl
        i32.add
        local.set 6
        local.get 0
        i32.const 20
        i32.add
        local.set 7
        loop  ;; label = @3
          local.get 1
          i32.load offset=216
          local.get 4
          i32.load
          local.tee 3
          local.get 7
          call $fn_481
          local.get 3
          i32.load offset=124
          local.tee 5
          i32.load8_u offset=64
          i32.const 32
          i32.and
          if  ;; label = @4
            local.get 1
            i32.load offset=196
            i32.load offset=16
            i32.const 8
            i32.add
            local.set 8
            local.get 1
            i32.load offset=216
            local.tee 5
            i32.load offset=24
            i32.eqz
            if  ;; label = @5
              local.get 5
              local.get 8
              local.get 5
              i32.load
              i32.load offset=28
              call_indirect (type 2)
            end
            local.get 3
            i32.load offset=124
            local.set 5
          end
          local.get 3
          i32.load offset=132
          local.set 8
          block  ;; label = @4
            local.get 1
            i32.load offset=216
            local.tee 3
            i32.load offset=24
            br_if 0 (;@4;)
            local.get 3
            local.get 8
            i32.const 0
            local.get 5
            local.get 3
            i32.load
            i32.load offset=32
            call_indirect (type 8)
            br_if 0 (;@4;)
            local.get 3
            i32.const 2
            i32.store offset=24
          end
          local.get 0
          i32.load offset=180
          local.tee 3
          if  ;; label = @4
            local.get 3
            local.get 3
            i32.load
            i32.load offset=8
            call_indirect (type 0)
          end
          local.get 1
          i32.load offset=216
          local.get 2
          i32.const 0
          i32.store offset=8
          local.get 2
          i32.const 0
          i32.store offset=12
          local.get 2
          local.get 3
          i32.store offset=4
          local.get 2
          i32.const 12
          i32.add
          local.get 2
          i32.const 8
          i32.add
          local.get 2
          i32.const 4
          i32.add
          i32.const 0
          call $fn_937
          local.get 2
          i32.load offset=4
          local.tee 3
          if  ;; label = @4
            local.get 3
            local.get 3
            i32.load
            i32.load offset=12
            call_indirect (type 0)
          end
          local.get 2
          i32.load offset=8
          local.tee 3
          if  ;; label = @4
            local.get 3
            local.get 3
            i32.load
            i32.load offset=12
            call_indirect (type 0)
          end
          local.get 2
          i32.load offset=12
          local.tee 3
          if  ;; label = @4
            local.get 3
            local.get 3
            i32.load
            i32.load offset=12
            call_indirect (type 0)
          end
          local.get 1
          i32.load offset=216
          local.get 0
          i32.load offset=188
          local.get 0
          i32.load offset=184
          call $fn_2198
          if  ;; label = @4
            local.get 4
            i32.const 4
            i32.add
            local.tee 4
            local.get 6
            i32.eq
            br_if 2 (;@2;)
            br 1 (;@3;)
          end
        end
        i32.const 0
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 0
        i32.load offset=176
        local.tee 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=216
        local.get 4
        local.get 0
        i32.const 20
        i32.add
        call $fn_481
        local.get 4
        i32.load offset=124
        i32.load8_u offset=64
        i32.const 32
        i32.and
        if  ;; label = @3
          local.get 1
          i32.load offset=196
          i32.load offset=16
          i32.const 8
          i32.add
          local.set 3
          local.get 1
          i32.load offset=216
          local.tee 4
          i32.load offset=24
          i32.eqz
          if  ;; label = @4
            local.get 4
            local.get 3
            local.get 4
            i32.load
            i32.load offset=28
            call_indirect (type 2)
          end
        end
        local.get 0
        i32.load offset=176
        i32.load offset=132
        local.set 3
        local.get 0
        i32.load offset=144
        local.set 5
        block  ;; label = @3
          local.get 1
          i32.load offset=216
          local.tee 4
          i32.load offset=24
          br_if 0 (;@3;)
          local.get 4
          local.get 3
          i32.const 0
          local.get 5
          local.get 4
          i32.load
          i32.load offset=32
          call_indirect (type 8)
          br_if 0 (;@3;)
          local.get 4
          i32.const 2
          i32.store offset=24
        end
        local.get 0
        i32.load offset=148
        local.set 4
        local.get 0
        i32.load offset=192
        local.tee 0
        if  ;; label = @3
          local.get 0
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
        end
        local.get 2
        local.get 0
        i32.store
        global.get 0
        i32.const 16
        i32.sub
        local.tee 0
        global.set 0
        block  ;; label = @3
          local.get 4
          i32.load offset=24
          local.tee 3
          i32.eqz
          if  ;; label = @4
            i32.const 1
            local.set 3
            br 1 (;@3;)
          end
          local.get 4
          i32.load offset=20
          local.tee 4
          local.get 3
          i32.const 12
          i32.mul
          i32.add
          local.set 6
          loop  ;; label = @4
            local.get 4
            i32.load
            local.tee 3
            if  ;; label = @5
              local.get 3
              local.get 3
              i32.load
              i32.load offset=8
              call_indirect (type 0)
            end
            local.get 2
            i32.load
            local.tee 5
            if  ;; label = @5
              local.get 5
              i32.const 1
              i32.atomic.rmw.add offset=4
              drop
            end
            local.get 1
            i32.load offset=216
            local.get 0
            local.get 3
            i32.store offset=8
            local.get 0
            i32.const 0
            i32.store offset=12
            local.get 0
            local.get 5
            i32.const 140
            i32.add
            i32.const 0
            local.get 5
            select
            i32.store offset=4
            local.get 0
            i32.const 12
            i32.add
            local.get 0
            i32.const 8
            i32.add
            local.get 0
            i32.const 4
            i32.add
            i32.const 0
            call $fn_937
            local.get 0
            i32.load offset=4
            local.tee 3
            if  ;; label = @5
              local.get 3
              local.get 3
              i32.load
              i32.load offset=12
              call_indirect (type 0)
            end
            local.get 0
            i32.load offset=8
            local.tee 3
            if  ;; label = @5
              local.get 3
              local.get 3
              i32.load
              i32.load offset=12
              call_indirect (type 0)
            end
            local.get 0
            i32.load offset=12
            local.tee 3
            if  ;; label = @5
              local.get 3
              local.get 3
              i32.load
              i32.load offset=12
              call_indirect (type 0)
            end
            local.get 1
            i32.load offset=216
            local.get 4
            i32.load offset=4
            local.get 4
            i32.load offset=8
            i32.const 4
            call $fn_2197
            local.tee 3
            i32.eqz
            br_if 1 (;@3;)
            local.get 4
            i32.const 12
            i32.add
            local.tee 4
            local.get 6
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 0
        i32.const 16
        i32.add
        global.set 0
        local.get 3
        block  ;; label = @3
          local.get 2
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
          call $fn_241
        end
        br_if 0 (;@2;)
        i32.const 0
        br 1 (;@1;)
      end
      i32.const 1
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 12635
  ;; Initial table slot: 7858
  (func $fn_12635 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 96
    i32.sub
    local.tee 2
    global.set 0
    local.get 1
    i32.load offset=204
    i32.load offset=8
    local.set 7
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=124
        local.tee 3
        i32.eqz
        if  ;; label = @3
          local.get 2
          local.get 1
          i32.const 8
          i32.add
          i32.store offset=68
          local.get 2
          local.get 1
          i32.load offset=196
          local.tee 3
          i32.load offset=4
          i32.store offset=72
          local.get 3
          i32.load8_u offset=12
          local.set 4
          local.get 2
          local.get 3
          i32.const 20
          i32.add
          i32.store offset=80
          local.get 2
          local.get 4
          i32.store8 offset=76
          local.get 2
          local.get 3
          i32.load offset=60
          i32.store offset=84
          local.get 3
          i32.load offset=64
          local.set 3
          local.get 2
          local.get 7
          i32.store offset=92
          local.get 2
          local.get 3
          i32.store offset=88
          local.get 2
          local.get 1
          call $fn_1412
          local.get 0
          local.get 2
          i32.const 68
          i32.add
          local.get 2
          call $fn_6272
          local.get 2
          i32.load offset=52
          local.set 3
          local.get 2
          i32.const 0
          i32.store offset=52
          local.get 3
          if  ;; label = @4
            local.get 3
            local.get 3
            i32.load
            i32.load offset=4
            call_indirect (type 0)
          end
          block  ;; label = @4
            local.get 2
            i32.load offset=28
            i32.const 2
            i32.lt_s
            br_if 0 (;@4;)
            local.get 2
            i32.load offset=32
            local.tee 3
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            local.get 3
            i32.load
            i32.const 1
            i32.sub
            local.tee 4
            i32.store
            local.get 4
            br_if 0 (;@4;)
            local.get 3
            call $free
          end
          local.get 0
          i32.load offset=124
          local.tee 3
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 0
        i32.load offset=128
        local.tee 5
        if  ;; label = @3
          i32.const 0
          local.set 4
          local.get 2
          i32.const 0
          i32.store offset=20
          local.get 2
          local.get 0
          i32.const 184
          i32.add
          i32.store offset=12
          local.get 2
          local.get 0
          i32.const 180
          i32.add
          i32.store offset=8
          local.get 2
          local.get 1
          i32.const 4
          i32.add
          i32.store offset=4
          local.get 2
          i32.const 1842760
          i32.store
          local.get 3
          local.get 5
          local.get 2
          local.get 0
          i32.const 188
          i32.add
          call $fn_6276
          local.get 3
          i32.load offset=32
          local.tee 6
          if  ;; label = @4
            local.get 0
            i32.load offset=136
            local.get 6
            i32.store
            local.get 0
            local.get 3
            i32.load offset=36
            i32.store offset=136
            local.get 0
            local.get 0
            i32.load offset=140
            local.get 3
            i32.load offset=40
            i32.add
            i32.store offset=140
            local.get 3
            i32.const 0
            i32.store offset=40
            local.get 3
            local.get 3
            i32.const 32
            i32.add
            i32.store offset=36
            local.get 3
            i32.const 0
            i32.store offset=32
          end
          i32.eqz
          br_if 2 (;@1;)
        end
        local.get 0
        i32.load offset=148
        local.tee 6
        if  ;; label = @3
          local.get 0
          i32.load offset=152
          i32.load offset=132
          local.set 8
          local.get 2
          i32.const 908668
          i64.load align=4
          i64.store offset=32
          local.get 2
          i32.const 908652
          v128.load align=4
          v128.store offset=16 align=8
          local.get 2
          i32.const 908636
          v128.load align=4
          v128.store align=8
          i32.const 0
          local.set 4
          local.get 0
          i32.load offset=80
          local.tee 3
          if  ;; label = @4
            local.get 3
            i32.const 1
            i32.atomic.rmw.add
            drop
          end
          local.get 2
          i32.const 40
          i32.add
          local.tee 5
          local.get 3
          i32.store
          local.get 5
          local.get 0
          i32.load16_u offset=84
          i32.store16 offset=4
          local.get 2
          i32.const -64
          i32.sub
          i32.const 0
          i32.store
          local.get 2
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=48 align=8
          local.get 2
          local.get 0
          i32.load offset=80
          i64.load offset=52 align=4
          i64.store offset=68 align=4
          local.get 6
          local.get 1
          i32.const 4
          i32.add
          local.get 8
          i32.const 48
          i32.add
          local.get 0
          i32.const 132
          i32.add
          local.get 2
          local.get 2
          i32.load offset=72
          call $fn_6275
          local.get 5
          call $fn_217
          drop
          i32.eqz
          br_if 2 (;@1;)
        end
        local.get 7
        i32.load offset=12
        i32.load8_u offset=74
        br_if 0 (;@2;)
        block  ;; label = @3
          i32.const 1869536
          i32.atomic.load8_u
          i32.const 1
          i32.and
          br_if 0 (;@3;)
          i32.const 1869536
          call $fn_215
          i32.eqz
          br_if 0 (;@3;)
          i32.const 1869536
          i32.const 257
          i32.store16 align=1
        end
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              i32.const 1869548
              i32.atomic.load8_u
              br_table 0 (;@5;) 1 (;@4;) 2 (;@3;) 1 (;@4;)
            end
            i32.const 1869548
            i32.const 0
            i32.const 1
            i32.atomic.rmw8.cmpxchg_u
            br_if 0 (;@4;)
            i32.const 1869528
            i64.const 0
            i64.store align=4
            i32.const 1869496
            i64.const 0
            i64.store align=4
            i32.const 1869492
            i32.const 1869496
            i32.store
            call $fn_514
            local.set 3
            i32.const 1869492
            i32.load
            local.tee 4
            i32.const 1869496
            i32.ne
            if  ;; label = @5
              local.get 4
              call $free_if_nonzero_208
            end
            i32.const 1869532
            i32.const 0
            i32.store
            i32.const 1869500
            local.get 3
            i32.store
            i32.const 1869492
            i32.const 1869496
            i32.store
            i32.const 1869496
            i32.const 1869500
            i32.const 4
            i32.const 0
            call $fn_250
            i32.store
            i32.const 1869548
            i32.const 2
            i32.atomic.store8
            br 1 (;@3;)
          end
          loop  ;; label = @4
            i32.const 1869548
            i32.atomic.load8_u
            i32.const 2
            i32.ne
            br_if 0 (;@4;)
          end
        end
        block  ;; label = @3
          i32.const 1869544
          i32.atomic.load8_u
          i32.const 1
          i32.and
          br_if 0 (;@3;)
          i32.const 1869544
          call $fn_215
          i32.eqz
          br_if 0 (;@3;)
          i32.const 1869540
          i32.const 1869492
          i32.store
          i32.const 1869544
          i32.const 257
          i32.store16 align=1
        end
        local.get 2
        local.get 1
        i32.load offset=208
        i32.const 0
        i32.const 16
        i32.const 864832
        i32.const 1869540
        i32.load
        call $fn_1853
        local.get 2
        i32.load
        local.set 3
        local.get 2
        i32.const 0
        i32.store
        local.get 0
        i32.load offset=192
        local.set 1
        local.get 0
        local.get 3
        i32.store offset=192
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
          call $fn_241
        end
        local.get 2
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
        call $fn_241
      end
      i32.const 1
      local.set 4
    end
    local.get 2
    i32.const 96
    i32.add
    global.set 0
    local.get 4)
  ;; Function 12636
  ;; Public source: skgpu::ganesh::PathInnerTriangulateOp::onPrePrepare(GrRecordingContext*, GrSurfaceProxyView const&, GrAppliedClip*, GrDstProxyView const&, GrXferBarrierFlags, GrLoadOp) | src/gpu/ganesh/ops/PathInnerTriangulateOp.cpp | match: exact
  ;; Initial table slot: 7857
  (func $fn_12636 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 96
    i32.sub
    local.tee 7
    global.set 0
    local.get 2
    i32.load
    local.tee 8
    if (result i32)  ;; label = @1
      local.get 8
      local.get 8
      i32.load
      i32.load offset=20
      call_indirect (type 1)
    else
      i32.const 0
    end
    i32.load8_s offset=4
    local.set 8
    local.get 7
    i32.const 8
    i32.add
    local.get 1
    i32.const 20
    i32.add
    call $fn_1263
    local.get 7
    local.get 6
    i32.store offset=88
    local.get 7
    local.get 5
    i32.store offset=84
    local.get 7
    local.get 4
    i32.store offset=80
    local.get 7
    local.get 8
    i32.const 1
    i32.gt_s
    i32.store8 offset=76
    local.get 7
    local.get 2
    i32.store offset=72
    local.get 7
    local.get 7
    i32.load offset=8
    i32.store offset=68
    local.get 7
    local.get 1
    i32.load offset=8
    i32.load offset=120
    i32.store offset=92
    block  ;; label = @1
      local.get 3
      if  ;; label = @2
        local.get 7
        local.get 3
        i64.load offset=16 align=4
        i64.store offset=24
        local.get 7
        local.get 3
        v128.load align=4
        v128.store offset=8 align=8
        local.get 7
        local.get 3
        i32.load8_u offset=24
        i32.store8 offset=32
        local.get 7
        local.get 3
        i32.load offset=28
        local.tee 2
        i32.store offset=36
        block  ;; label = @3
          local.get 2
          i32.const 1
          i32.le_s
          if  ;; label = @4
            local.get 7
            local.get 3
            v128.load offset=32 align=4
            v128.store offset=40 align=4
            br 1 (;@3;)
          end
          local.get 3
          i32.load offset=32
          local.tee 2
          local.get 2
          i32.load
          i32.const 1
          i32.add
          i32.store
          local.get 7
          local.get 2
          i32.store offset=40
        end
        local.get 7
        local.get 3
        i32.load offset=48
        i32.store offset=56
        local.get 3
        i32.load offset=52
        local.set 2
        local.get 3
        i32.const 0
        i32.store offset=52
        local.get 7
        local.get 2
        i32.store offset=60
        br 1 (;@1;)
      end
      local.get 7
      i64.const 0
      i64.store offset=56
      local.get 7
      i32.const 0
      i32.store offset=36
      local.get 7
      i32.const 0
      i32.store8 offset=32
      local.get 7
      v128.const i32x4 0x00000000 0x00000000 0x20000000 0x20000000
      v128.store offset=16 align=8
      local.get 7
      i64.const 2305843009750564864
      i64.store offset=8
    end
    local.get 0
    local.get 7
    i32.const 68
    i32.add
    local.get 7
    i32.const 8
    i32.add
    call $fn_6272
    local.get 7
    i32.load offset=60
    local.set 2
    local.get 7
    i32.const 0
    i32.store offset=60
    local.get 2
    if  ;; label = @1
      local.get 2
      local.get 2
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    block  ;; label = @1
      local.get 7
      i32.load offset=36
      i32.const 2
      i32.lt_s
      br_if 0 (;@1;)
      local.get 7
      i32.load offset=40
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      local.get 2
      i32.load
      i32.const 1
      i32.sub
      local.tee 3
      i32.store
      local.get 3
      br_if 0 (;@1;)
      local.get 2
      call $free
    end
    local.get 0
    i32.load offset=152
    local.tee 2
    if  ;; label = @1
      local.get 1
      local.get 2
      local.get 1
      i32.load
      i32.load offset=36
      call_indirect (type 2)
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=168
      local.tee 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=164
      local.tee 5
      local.set 3
      local.get 4
      i32.const 3
      i32.and
      local.tee 6
      if  ;; label = @2
        i32.const 0
        local.set 2
        loop  ;; label = @3
          local.get 1
          local.get 3
          i32.load
          local.get 1
          i32.load
          i32.load offset=36
          call_indirect (type 2)
          local.get 3
          i32.const 4
          i32.add
          local.set 3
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
      i32.const 1
      i32.sub
      i32.const 1073741823
      i32.and
      i32.const 2
      i32.le_u
      br_if 0 (;@1;)
      local.get 5
      local.get 4
      i32.const 2
      i32.shl
      i32.add
      local.set 2
      loop  ;; label = @2
        local.get 1
        local.get 3
        i32.load
        local.get 1
        i32.load
        i32.load offset=36
        call_indirect (type 2)
        local.get 1
        local.get 3
        i32.load offset=4
        local.get 1
        i32.load
        i32.load offset=36
        call_indirect (type 2)
        local.get 1
        local.get 3
        i32.load offset=8
        local.get 1
        i32.load
        i32.load offset=36
        call_indirect (type 2)
        local.get 1
        local.get 3
        i32.load offset=12
        local.get 1
        i32.load
        i32.load offset=36
        call_indirect (type 2)
        local.get 3
        i32.const 16
        i32.add
        local.tee 3
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load offset=176
    local.tee 0
    if  ;; label = @1
      local.get 1
      local.get 0
      local.get 1
      i32.load
      i32.load offset=36
      call_indirect (type 2)
    end
    local.get 7
    i32.const 96
    i32.add
    global.set 0)
  ;; Function 12637
  ;; Initial table slot: 7852
  (func $fn_12637 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 173
    i32.sub
    local.tee 0
    local.get 0
    i32.load
    i32.load
    call_indirect (type 1)
    drop
    local.get 0)
  ;; Function 12638
  ;; Initial table slot: 7850
  (func $fn_12638 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 49
    i32.sub
    local.tee 0
    local.get 0
    i32.load
    i32.load
    call_indirect (type 1)
    drop
    local.get 0)
  ;; Function 12639
  ;; Public source: skgpu::ganesh::PathInnerTriangulateOp::finalize(GrCaps const&, GrAppliedClip const*, GrClampType) | src/gpu/ganesh/ops/PathInnerTriangulateOp.cpp | match: exact
  ;; Initial table slot: 7860
  (func $fn_12639 (type 9) (param i32 i32 i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    local.get 1
    v128.load offset=92 align=4
    v128.store offset=16 align=4
    local.get 5
    i32.const 3
    i32.const 1
    local.get 1
    f32.load offset=104
    f32.const 0x1p+0 (;=1;)
    f32.eq
    select
    i32.store offset=12
    local.get 0
    local.get 1
    i32.const 108
    i32.add
    local.get 5
    i32.const 12
    i32.add
    i32.const 0
    local.get 3
    local.get 2
    local.get 4
    local.get 1
    i32.const 92
    i32.add
    call $fn_1269
    local.get 5
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 12640
  ;; Initial table slot: 7861
  (func $fn_12640 (type 1) (param i32) (result i32)
    i32.const 3
    i32.const 2
    local.get 0
    i32.load offset=88
    select)
  ;; Function 12641
  ;; Public source: skgpu::ganesh::PathInnerTriangulateOp::visitProxies(std::__2::function<void (GrSurfaceProxy*, skgpu::Mipmapped)> const&) const | src/gpu/ganesh/ops/PathInnerTriangulateOp.cpp | match: exact
  ;; Initial table slot: 7856
  (func $fn_12641 (type 2) (param i32 i32)
    (local i32)
    local.get 0
    i32.load offset=144
    local.tee 2
    if  ;; label = @1
      local.get 2
      local.get 1
      call $fn_546
      return
    end
    local.get 0
    i32.const 108
    i32.add
    local.get 1
    call $fn_596)
  ;; Function 12642
  ;; Public source: portable::mod_n_floats(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 649
  (func $fn_12642 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32 i32 i32 v128 v128)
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
      local.tee 15
      local.get 12
      v128.load
      local.tee 16
      local.get 15
      local.get 16
      f32x4.div
      f32x4.floor
      f32x4.mul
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
  ;; Function 12643
  ;; Initial table slot: 7849
  (func $fn_12643 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.const 1842784
    i32.store
    block  ;; label = @1
      local.get 0
      i32.load offset=4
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
      call $fn_569
      call $free
    end
    local.get 0
    call $free)
  ;; Function 12644
  ;; Initial table slot: 7848
  (func $fn_12644 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 1842784
    i32.store
    block  ;; label = @1
      local.get 0
      i32.load offset=4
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
      call $fn_569
      call $free
    end
    local.get 0)
  ;; Function 12645
  ;; Initial table slot: 7847
  (func $fn_12645 (type 2) (param i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    local.get 0
    i32.load offset=8
    local.get 0
    i32.load offset=12
    local.get 1
    i32.mul
    call $fn_588
    local.tee 3
    i32.store offset=8
    local.get 2
    i32.const 12
    i32.add
    local.get 3
    local.get 1
    local.get 0
    i32.load offset=12
    call $fn_6098
    local.get 2
    i32.load offset=12
    local.set 3
    local.get 2
    i32.const 0
    i32.store offset=12
    local.get 0
    i32.load offset=4
    local.set 1
    local.get 0
    local.get 3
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
        call $fn_569
        call $free
      end
      local.get 2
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
      call $fn_569
      call $free
    end
    local.get 0
    i64.const 0
    i64.store offset=8 align=4
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 12646
  ;; Initial table slot: 7846
  (func $fn_12646 (type 5) (param i32 i32 i32) (result i32)
    local.get 1
    local.get 2
    call $fn_277
    local.set 2
    local.get 0
    local.get 1
    i32.store offset=12
    local.get 0
    local.get 2
    i32.store offset=8
    local.get 2)
  ;; Function 12647
  ;; Public source: GrEagerDynamicVertexAllocator::lock(unsigned long, int) | src/gpu/ganesh/GrEagerVertexAllocator.cpp | match: exact
  ;; Initial table slot: 7842
  (func $fn_12647 (type 5) (param i32 i32 i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 3
    local.get 1
    local.get 2
    local.get 0
    i32.load offset=8
    local.get 0
    i32.load offset=12
    local.get 3
    i32.load
    i32.load offset=12
    call_indirect (type 10)
    local.tee 3
    if  ;; label = @1
      local.get 0
      local.get 2
      i32.store offset=20
      local.get 0
      local.get 1
      i32.store offset=16
      local.get 3
      return
    end
    local.get 0
    i32.load offset=8
    local.tee 2
    i32.load
    local.set 1
    local.get 2
    i32.const 0
    i32.store
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=12
      call_indirect (type 0)
    end
    local.get 0
    i32.load offset=12
    i32.const 0
    i32.store
    local.get 3)
  ;; Function 12648
  ;; Initial table slot: 7837
  (func $fn_12648 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    local.get 0
    local.get 1
    local.get 2
    i32.const 0
    local.get 3
    local.get 4
    call $fn_6275)
  ;; Function 12649
  ;; Initial table slot: 7840
  (func $fn_12649 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 i64 i64 i64 i64)
    global.get 0
    i32.const 256
    i32.sub
    local.tee 7
    global.set 0
    i32.const 268435455
    local.get 4
    local.get 4
    i32.const 268435455
    i32.ge_s
    select
    i32.const 5
    i32.mul
    local.tee 11
    i32.const 6
    i32.add
    i32.const 7
    i32.ge_u
    if  ;; label = @1
      local.get 7
      i32.const 0
      i32.store offset=212
      local.get 7
      i64.const 1065353216
      i64.store offset=204 align=4
      local.get 0
      i32.load offset=4
      local.set 4
      local.get 7
      i32.const 0
      i32.store offset=184
      local.get 7
      i64.const 0
      i64.store offset=156 align=4
      local.get 7
      i32.const 0
      i32.store offset=148
      local.get 7
      i64.const 0
      i64.store offset=140 align=4
      local.get 7
      local.get 11
      i32.const 3
      i32.add
      i32.const 4
      i32.div_s
      i32.store offset=136
      local.get 7
      local.get 0
      i32.const 8
      i32.add
      i32.store offset=128
      local.get 7
      local.get 1
      i32.store offset=124
      local.get 7
      i32.const 0
      i32.store offset=116
      local.get 7
      i64.const 1065353216
      i64.store offset=108 align=4
      local.get 7
      local.get 4
      i32.store offset=80
      local.get 7
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=168 align=8
      local.get 7
      local.get 4
      i32.const 3
      i32.shr_u
      local.tee 11
      i32.const 1
      i32.and
      i32.store8 offset=188
      local.get 7
      local.get 11
      i32.const 4
      i32.and
      local.get 4
      i32.const 3
      i32.shl
      i32.const 8
      i32.and
      local.get 4
      i32.const 2
      i32.shl
      i32.const 8
      i32.and
      i32.add
      local.get 4
      i32.const 1
      i32.shl
      i32.const 8
      i32.and
      i32.add
      local.get 4
      i32.const 2
      i32.shr_u
      i32.const 4
      i32.and
      i32.or
      i32.add
      local.get 4
      i32.const 5
      i32.shr_u
      i32.const 4
      i32.and
      i32.add
      local.get 4
      i32.const 28
      i32.shl
      i32.const 31
      i32.shr_s
      i32.const 16
      i32.const 4
      local.get 4
      i32.const 64
      i32.and
      select
      i32.and
      i32.add
      i32.const 32
      i32.add
      i32.store offset=132
      local.get 7
      local.get 7
      i32.const 204
      i32.add
      i32.store offset=120
      local.get 2
      f32.load
      local.set 27
      local.get 2
      f32.load offset=12
      local.set 28
      local.get 2
      f32.load offset=4
      local.set 40
      local.get 2
      f32.load offset=16
      local.set 41
      local.get 7
      i32.const 1065353216
      i32.store offset=104
      local.get 7
      local.get 41
      f32.store offset=100
      local.get 7
      local.get 40
      f32.store offset=96
      local.get 7
      local.get 28
      f32.store offset=92
      local.get 7
      local.get 27
      f32.store offset=88
      local.get 7
      i32.const 124
      i32.add
      local.set 16
      loop  ;; label = @2
        local.get 3
        f32.load offset=16
        local.set 40
        local.get 3
        f32.load offset=20
        local.set 41
        local.get 3
        f32.load
        local.set 42
        local.get 3
        f32.load offset=4
        local.set 43
        local.get 3
        f32.load offset=8
        local.set 44
        local.get 3
        f32.load offset=12
        local.set 45
        local.get 3
        v128.load64_zero offset=16 align=4
        local.set 64
        local.get 3
        v128.load align=4
        local.set 63
        local.get 7
        i32.load offset=80
        local.tee 2
        i32.const 8
        i32.and
        if  ;; label = @3
          block  ;; label = @4
            local.get 2
            i32.const 64
            i32.and
            local.tee 4
            if  ;; label = @5
              local.get 3
              i32.load offset=48
              local.set 2
              local.get 7
              local.get 3
              i32.load offset=60
              i32.store offset=248
              local.get 7
              local.get 3
              i64.load offset=52 align=4
              i64.store offset=240
              br 1 (;@4;)
            end
            local.get 3
            i32.const 48
            i32.add
            call $fn_449
            local.set 2
          end
          local.get 7
          local.get 2
          i32.store offset=168
          local.get 7
          local.get 7
          i64.load offset=240
          i64.store offset=172 align=4
          local.get 7
          local.get 7
          i32.load offset=248
          i32.store offset=180
          local.get 7
          local.get 4
          i32.const 6
          i32.shr_u
          i32.store8 offset=184
        end
        local.get 7
        i32.const 240
        i32.add
        local.tee 2
        local.get 3
        i32.const 40
        i32.add
        local.tee 4
        i32.load
        i64.load offset=52 align=4
        i64.store align=4
        local.get 7
        i32.load offset=240
        local.set 20
        local.get 2
        local.get 4
        i32.load
        i64.load offset=52 align=4
        i64.store align=4
        local.get 7
        i32.load offset=244
        local.set 14
        local.get 2
        local.get 4
        i32.load
        i64.load offset=36 align=4
        i64.store align=4
        local.get 7
        i32.load offset=240
        local.set 13
        local.get 2
        local.get 4
        i32.load
        i64.load offset=44 align=4
        i64.store align=4
        block  ;; label = @3
          local.get 14
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          local.get 7
          i32.load offset=240
          local.set 21
          local.get 64
          local.get 63
          i8x16.shuffle 24 25 26 27 4 5 6 7 24 25 26 27 4 5 6 7
          local.set 71
          local.get 63
          local.get 63
          i8x16.shuffle 12 13 14 15 4 5 6 7 12 13 14 15 4 5 6 7
          local.set 72
          local.get 63
          local.get 64
          i8x16.shuffle 0 1 2 3 16 17 18 19 0 1 2 3 16 17 18 19
          local.set 73
          local.get 63
          local.get 63
          i8x16.shuffle 4 5 6 7 12 13 14 15 0 1 2 3 0 1 2 3
          local.set 69
          local.get 63
          local.get 63
          i8x16.shuffle 12 13 14 15 4 5 6 7 0 1 2 3 0 1 2 3
          local.set 74
          local.get 63
          local.get 63
          i8x16.shuffle 8 9 10 11 0 1 2 3 0 1 2 3 0 1 2 3
          local.get 64
          i8x16.shuffle 0 1 2 3 20 21 22 23 0 1 2 3 0 1 2 3
          local.set 70
          local.get 63
          local.get 63
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          local.tee 63
          local.get 64
          i8x16.shuffle 4 5 6 7 20 21 22 23 0 1 2 3 0 1 2 3
          local.set 75
          local.get 63
          local.get 64
          i8x16.shuffle 0 1 2 3 16 17 18 19 0 1 2 3 0 1 2 3
          local.set 67
          i32.const 0
          local.set 11
          loop  ;; label = @4
            local.get 11
            local.set 17
            i32.const 0
            local.set 22
            loop  ;; label = @5
              i32.const 0
              local.set 8
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    loop  ;; label = @9
                      local.get 11
                      local.set 4
                      loop  ;; label = @10
                        i32.const 3
                        local.set 2
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                block  ;; label = @15
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      local.get 4
                                      local.get 20
                                      i32.add
                                      local.tee 5
                                      i32.load8_u
                                      br_table 0 (;@17;) 1 (;@16;) 3 (;@14;) 2 (;@15;) 4 (;@13;) 6 (;@11;)
                                    end
                                    local.get 8
                                    i32.eqz
                                    br_if 4 (;@12;)
                                    local.get 13
                                    f32.load offset=4
                                    local.set 27
                                    block  ;; label = @17
                                      local.get 13
                                      f32.load
                                      local.tee 28
                                      local.get 13
                                      local.get 17
                                      i32.const 3
                                      i32.shl
                                      i32.add
                                      local.tee 2
                                      i32.const 8
                                      i32.sub
                                      f32.load
                                      f32.ne
                                      br_if 0 (;@17;)
                                      local.get 27
                                      local.get 2
                                      i32.const 4
                                      i32.sub
                                      f32.load
                                      f32.ne
                                      br_if 0 (;@17;)
                                      local.get 4
                                      local.set 11
                                      br 11 (;@6;)
                                    end
                                    local.get 49
                                    local.get 28
                                    f32.add
                                    local.set 49
                                    local.get 4
                                    local.set 11
                                    br 9 (;@7;)
                                  end
                                  i32.const 1
                                  local.set 2
                                  br 2 (;@13;)
                                end
                                local.get 22
                                i32.const 1
                                i32.add
                                local.set 22
                              end
                              i32.const 2
                              local.set 2
                            end
                            i32.const 1
                            local.set 8
                            local.get 18
                            i32.const 1
                            i32.add
                            local.set 18
                            local.get 52
                            local.get 13
                            local.get 2
                            local.get 17
                            i32.add
                            local.tee 17
                            i32.const 3
                            i32.shl
                            i32.add
                            local.tee 2
                            i32.const 4
                            i32.sub
                            f32.load
                            local.tee 27
                            f32.add
                            local.set 52
                            local.get 49
                            local.get 2
                            i32.const 8
                            i32.sub
                            f32.load
                            local.tee 28
                            f32.add
                            local.set 49
                            local.get 4
                            i32.const 1
                            i32.add
                            local.tee 11
                            local.get 14
                            i32.lt_s
                            br_if 3 (;@9;)
                            br 4 (;@8;)
                          end
                          local.get 21
                          local.get 22
                          i32.const 2
                          i32.shl
                          i32.add
                          local.set 21
                          local.get 13
                          local.get 17
                          i32.const 3
                          i32.shl
                          i32.add
                          local.set 13
                          i32.const 1
                          local.set 11
                          i32.const 0
                          local.set 18
                          f32.const 0x0p+0 (;=0;)
                          local.set 49
                          local.get 5
                          local.set 20
                          f32.const 0x0p+0 (;=0;)
                          local.set 52
                          local.get 14
                          local.get 4
                          i32.sub
                          local.tee 14
                          i32.const 1
                          i32.gt_s
                          br_if 7 (;@4;)
                          br 8 (;@3;)
                        end
                        local.get 4
                        i32.const 1
                        i32.add
                        local.tee 4
                        local.get 14
                        i32.lt_s
                        br_if 0 (;@10;)
                      end
                    end
                    local.get 8
                    i32.eqz
                    br_if 5 (;@3;)
                    local.get 14
                    local.get 11
                    i32.const 1
                    i32.add
                    local.tee 2
                    local.get 2
                    local.get 14
                    i32.lt_s
                    select
                    local.set 11
                    local.get 13
                    local.get 17
                    i32.const 3
                    i32.shl
                    i32.add
                    local.tee 2
                    i32.const 4
                    i32.sub
                    f32.load
                    local.set 27
                    local.get 2
                    i32.const 8
                    i32.sub
                    f32.load
                    local.set 28
                  end
                  local.get 28
                  local.get 13
                  f32.load
                  local.tee 29
                  f32.eq
                  local.get 27
                  local.get 13
                  f32.load offset=4
                  local.tee 27
                  f32.eq
                  i32.and
                  br_if 1 (;@6;)
                  local.get 49
                  local.get 29
                  f32.add
                  local.set 49
                end
                local.get 52
                local.get 27
                f32.add
                local.set 52
                local.get 18
                i32.const 1
                i32.add
                local.set 18
              end
              local.get 7
              local.get 40
              local.get 52
              f32.const 0x1p+0 (;=1;)
              local.get 18
              f32.convert_i32_s
              f32.div
              local.tee 27
              f32.mul
              local.tee 28
              f32.mul
              local.get 41
              local.get 45
              local.get 49
              local.get 27
              f32.mul
              local.tee 27
              f32.mul
              f32.add
              f32.add
              i32.reinterpret_f32
              i64.extend_i32_u
              i64.const 32
              i64.shl
              local.get 42
              local.get 27
              f32.mul
              local.get 44
              local.get 43
              local.get 28
              f32.mul
              f32.add
              f32.add
              i32.reinterpret_f32
              i64.extend_i32_u
              i64.or
              i64.store offset=156 align=4
              f32.const 0x0p+0 (;=0;)
              local.set 27
              block  ;; label = @6
                local.get 11
                i32.eqz
                if  ;; label = @7
                  f32.const 0x0p+0 (;=0;)
                  local.set 46
                  f32.const 0x0p+0 (;=0;)
                  local.set 47
                  f32.const 0x0p+0 (;=0;)
                  local.set 28
                  br 1 (;@6;)
                end
                local.get 11
                local.get 20
                i32.add
                local.set 25
                f32.const 0x0p+0 (;=0;)
                local.set 28
                f32.const 0x0p+0 (;=0;)
                local.set 47
                f32.const 0x0p+0 (;=0;)
                local.set 46
                local.get 21
                local.set 23
                local.get 13
                local.set 4
                local.get 20
                local.set 2
                loop  ;; label = @7
                  block  ;; label = @8
                    block (result i32)  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                block  ;; label = @15
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      block  ;; label = @18
                                        local.get 2
                                        i32.load8_u
                                        local.tee 5
                                        i32.const 1
                                        i32.sub
                                        local.tee 8
                                        i32.const 5
                                        i32.ge_u
                                        if  ;; label = @19
                                          local.get 5
                                          i32.eqz
                                          br_if 1 (;@18;)
                                          br 11 (;@8;)
                                        end
                                        local.get 4
                                        i32.const 8
                                        i32.sub
                                        local.set 5
                                        block  ;; label = @19
                                          block  ;; label = @20
                                            block  ;; label = @21
                                              block  ;; label = @22
                                                local.get 8
                                                br_table 0 (;@22;) 1 (;@21;) 2 (;@20;) 3 (;@19;) 10 (;@12;)
                                              end
                                              local.get 5
                                              v128.load align=1
                                              local.set 63
                                              local.get 7
                                              i32.const 1065353216
                                              i32.store offset=108
                                              local.get 73
                                              local.get 63
                                              f32x4.mul
                                              local.get 71
                                              local.get 72
                                              local.get 63
                                              f32x4.mul
                                              local.get 63
                                              i8x16.shuffle 4 5 6 7 0 1 2 3 12 13 14 15 8 9 10 11
                                              f32x4.add
                                              f32x4.add
                                              local.tee 63
                                              f32x4.extract_lane 1
                                              local.set 27
                                              local.get 63
                                              f32x4.extract_lane 0
                                              local.set 28
                                              local.get 63
                                              f32x4.extract_lane 3
                                              local.set 29
                                              block  ;; label = @22
                                                block  ;; label = @23
                                                  local.get 63
                                                  local.get 63
                                                  local.get 63
                                                  i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 4 5 6 7
                                                  local.get 63
                                                  f32x4.sub
                                                  v128.const i32x4 0x3eaaaaab 0x3eaaaaab 0x3eaaaaab 0x3eaaaaab
                                                  f32x4.mul
                                                  f32x4.add
                                                  local.tee 64
                                                  f32x4.extract_lane 2
                                                  local.tee 31
                                                  local.get 63
                                                  f32x4.extract_lane 2
                                                  local.tee 30
                                                  f32.ne
                                                  br_if 0 (;@23;)
                                                  local.get 31
                                                  local.get 64
                                                  f32x4.extract_lane 0
                                                  local.tee 32
                                                  f32.ne
                                                  br_if 0 (;@23;)
                                                  local.get 28
                                                  local.get 32
                                                  f32.ne
                                                  br_if 0 (;@23;)
                                                  local.get 64
                                                  f32x4.extract_lane 3
                                                  local.tee 31
                                                  local.get 29
                                                  f32.ne
                                                  br_if 0 (;@23;)
                                                  local.get 31
                                                  local.get 64
                                                  f32x4.extract_lane 1
                                                  local.tee 32
                                                  f32.ne
                                                  br_if 0 (;@23;)
                                                  local.get 27
                                                  local.get 32
                                                  f32.eq
                                                  br_if 1 (;@22;)
                                                end
                                                local.get 7
                                                i32.load offset=120
                                                local.tee 5
                                                f32.load
                                                f32.const 0x1p+0 (;=1;)
                                                f32.lt
                                                if  ;; label = @23
                                                  local.get 5
                                                  i32.const 1065353216
                                                  i32.store
                                                end
                                                local.get 7
                                                f32.load offset=112
                                                local.tee 31
                                                local.get 5
                                                f32.load offset=4
                                                f32.gt
                                                if  ;; label = @23
                                                  local.get 5
                                                  local.get 31
                                                  f32.store offset=4
                                                end
                                                local.get 7
                                                i32.load offset=116
                                                local.tee 8
                                                local.get 5
                                                i32.load offset=8
                                                i32.gt_s
                                                if  ;; label = @23
                                                  local.get 5
                                                  local.get 8
                                                  i32.store offset=8
                                                end
                                                local.get 7
                                                local.get 7
                                                i32.load offset=144
                                                local.tee 5
                                                local.get 7
                                                i32.load offset=148
                                                i32.ge_s
                                                if (result i32)  ;; label = @23
                                                  local.get 16
                                                  call $fn_306
                                                  i32.eqz
                                                  br_if 1 (;@22;)
                                                  local.get 7
                                                  i32.load offset=144
                                                else
                                                  local.get 5
                                                end
                                                i32.const 1
                                                i32.add
                                                i32.store offset=144
                                                local.get 7
                                                local.get 7
                                                i32.load offset=140
                                                local.tee 5
                                                local.get 7
                                                i32.load offset=132
                                                i32.add
                                                i32.store offset=140
                                                local.get 5
                                                i32.eqz
                                                br_if 0 (;@22;)
                                                local.get 5
                                                local.get 64
                                                v128.store offset=8 align=1
                                                local.get 5
                                                local.get 27
                                                f32.store offset=4 align=1
                                                local.get 5
                                                local.get 28
                                                f32.store align=1
                                                local.get 5
                                                local.get 30
                                                i32.reinterpret_f32
                                                i64.extend_i32_u
                                                local.get 29
                                                i32.reinterpret_f32
                                                i64.extend_i32_u
                                                i64.const 32
                                                i64.shl
                                                i64.or
                                                i64.store offset=24 align=1
                                                local.get 5
                                                local.get 7
                                                i64.load offset=156 align=4
                                                i64.store offset=32 align=1
                                                block (result i32)  ;; label = @23
                                                  local.get 5
                                                  i32.const 40
                                                  i32.add
                                                  local.get 7
                                                  i32.load8_u offset=188
                                                  i32.const 1
                                                  i32.ne
                                                  br_if 0 (;@23;)
                                                  drop
                                                  local.get 5
                                                  local.get 7
                                                  i32.load offset=168
                                                  i32.store offset=40 align=1
                                                  local.get 5
                                                  i32.const 44
                                                  i32.add
                                                  local.get 7
                                                  i32.load8_u offset=184
                                                  i32.const 1
                                                  i32.ne
                                                  br_if 0 (;@23;)
                                                  drop
                                                  local.get 5
                                                  local.get 7
                                                  i32.load offset=172
                                                  i32.store offset=44 align=1
                                                  local.get 5
                                                  local.get 7
                                                  i32.load offset=176
                                                  i32.store offset=48 align=1
                                                  local.get 5
                                                  local.get 7
                                                  i32.load offset=180
                                                  i32.store offset=52 align=1
                                                  local.get 5
                                                  i32.const 56
                                                  i32.add
                                                end
                                                local.get 7
                                                i32.load8_u offset=80
                                                i32.const 32
                                                i32.and
                                                i32.eqz
                                                br_if 0 (;@22;)
                                                i32.const 0
                                                i32.store align=1
                                              end
                                              local.get 4
                                              f32.load offset=4
                                              local.set 27
                                              local.get 4
                                              f32.load
                                              local.set 28
                                              br 9 (;@12;)
                                            end
                                            local.get 67
                                            local.get 5
                                            v128.load64_zero align=1
                                            local.tee 63
                                            f32x4.mul
                                            local.get 75
                                            local.get 74
                                            local.get 63
                                            f32x4.mul
                                            local.get 63
                                            i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
                                            f32x4.add
                                            f32x4.add
                                            local.tee 63
                                            f32x4.extract_lane 1
                                            local.set 29
                                            local.get 63
                                            f32x4.extract_lane 0
                                            local.set 31
                                            local.get 67
                                            local.get 4
                                            v128.load64_zero offset=8 align=1
                                            local.tee 64
                                            f32x4.mul
                                            local.get 70
                                            local.get 69
                                            local.get 64
                                            local.get 63
                                            i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
                                            f32x4.mul
                                            f32x4.add
                                            f32x4.add
                                            local.tee 65
                                            f32x4.extract_lane 1
                                            local.tee 33
                                            i32.reinterpret_f32
                                            i64.extend_i32_u
                                            i64.const 32
                                            i64.shl
                                            local.get 65
                                            f32x4.extract_lane 0
                                            local.tee 34
                                            i32.reinterpret_f32
                                            i64.extend_i32_u
                                            i64.or
                                            local.set 76
                                            block  ;; label = @21
                                              local.get 7
                                              i32.const 96
                                              i32.add
                                              local.get 7
                                              v128.load offset=88 align=8
                                              v128.load32_lane 1
                                              local.get 63
                                              local.get 67
                                              local.get 4
                                              v128.load64_zero align=1
                                              local.tee 64
                                              f32x4.mul
                                              local.get 70
                                              local.get 69
                                              local.get 64
                                              local.get 63
                                              i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
                                              f32x4.mul
                                              f32x4.add
                                              f32x4.add
                                              local.tee 64
                                              local.get 64
                                              f32x4.add
                                              f32x4.sub
                                              local.get 65
                                              f32x4.add
                                              local.tee 66
                                              f32x4.mul
                                              local.tee 68
                                              f32x4.extract_lane 0
                                              local.get 68
                                              f32x4.extract_lane 1
                                              f32.add
                                              local.tee 27
                                              local.get 27
                                              f32.mul
                                              local.get 66
                                              f32x4.extract_lane 0
                                              local.get 7
                                              f32.load offset=92
                                              f32.mul
                                              local.get 66
                                              f32x4.extract_lane 1
                                              local.get 7
                                              f32.load offset=100
                                              f32.mul
                                              f32.add
                                              local.tee 27
                                              local.get 27
                                              f32.mul
                                              f32.add
                                              local.tee 27
                                              f32.const 0x1p+20 (;=1.04858e+06;)
                                              f32.le
                                              if  ;; label = @22
                                                local.get 7
                                                local.get 27
                                                f32.const 0x1p+0 (;=1;)
                                                local.get 27
                                                f32.const 0x1p+0 (;=1;)
                                                f32.gt
                                                select
                                                local.tee 28
                                                f32.store offset=108
                                                br 1 (;@21;)
                                              end
                                              local.get 7
                                              i32.const 1233125376
                                              i32.store offset=108
                                              f32.const 0x1p+40 (;=1.09951e+12;)
                                              local.get 27
                                              local.get 27
                                              f32.const 0x1p+40 (;=1.09951e+12;)
                                              f32.gt
                                              select
                                              f32.const 0x1p-20 (;=9.53674e-07;)
                                              f32.mul
                                              f32.sqrt
                                              f32.sqrt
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
                                              local.tee 5
                                              br_if 4 (;@17;)
                                              f32.const 0x1p+20 (;=1.04858e+06;)
                                              local.set 28
                                            end
                                            local.get 65
                                            local.get 64
                                            local.get 65
                                            f32x4.sub
                                            v128.const i32x4 0x3f2aaaab 0x3f2aaaab 0x3f2aaaab 0x3f2aaaab
                                            f32x4.mul
                                            f32x4.add
                                            local.tee 65
                                            f32x4.extract_lane 1
                                            local.set 27
                                            local.get 63
                                            local.get 64
                                            local.get 63
                                            f32x4.sub
                                            v128.const i32x4 0x3f2aaaab 0x3f2aaaab 0x3f2aaaab 0x3f2aaaab
                                            f32x4.mul
                                            f32x4.add
                                            local.tee 63
                                            f32x4.extract_lane 1
                                            local.set 30
                                            local.get 63
                                            f32x4.extract_lane 0
                                            local.set 32
                                            block  ;; label = @21
                                              local.get 34
                                              local.get 65
                                              f32x4.extract_lane 0
                                              local.tee 35
                                              f32.ne
                                              br_if 0 (;@21;)
                                              local.get 31
                                              local.get 32
                                              f32.ne
                                              br_if 0 (;@21;)
                                              local.get 63
                                              local.get 65
                                              f32x4.eq
                                              i64x2.extend_low_i32x4_s
                                              local.tee 63
                                              i32x4.extract_lane 0
                                              i32.const 1
                                              i32.and
                                              i32.eqz
                                              br_if 0 (;@21;)
                                              local.get 27
                                              local.get 33
                                              f32.ne
                                              br_if 0 (;@21;)
                                              local.get 29
                                              local.get 30
                                              f32.ne
                                              br_if 0 (;@21;)
                                              local.get 63
                                              i32x4.extract_lane 2
                                              i32.const 1
                                              i32.and
                                              br_if 8 (;@13;)
                                            end
                                            local.get 7
                                            i32.load offset=120
                                            local.tee 5
                                            f32.load
                                            local.get 28
                                            f32.lt
                                            if  ;; label = @21
                                              local.get 5
                                              local.get 28
                                              f32.store
                                            end
                                            local.get 7
                                            f32.load offset=112
                                            local.tee 28
                                            local.get 5
                                            f32.load offset=4
                                            f32.gt
                                            if  ;; label = @21
                                              local.get 5
                                              local.get 28
                                              f32.store offset=4
                                            end
                                            local.get 7
                                            i32.load offset=116
                                            local.tee 8
                                            local.get 5
                                            i32.load offset=8
                                            i32.gt_s
                                            if  ;; label = @21
                                              local.get 5
                                              local.get 8
                                              i32.store offset=8
                                            end
                                            local.get 7
                                            local.get 7
                                            i32.load offset=144
                                            local.tee 5
                                            local.get 7
                                            i32.load offset=148
                                            i32.ge_s
                                            if (result i32)  ;; label = @21
                                              local.get 16
                                              call $fn_306
                                              i32.eqz
                                              br_if 8 (;@13;)
                                              local.get 7
                                              i32.load offset=144
                                            else
                                              local.get 5
                                            end
                                            i32.const 1
                                            i32.add
                                            i32.store offset=144
                                            local.get 7
                                            local.get 7
                                            i32.load offset=140
                                            local.tee 5
                                            local.get 7
                                            i32.load offset=132
                                            i32.add
                                            i32.store offset=140
                                            local.get 5
                                            i32.eqz
                                            br_if 7 (;@13;)
                                            local.get 5
                                            local.get 76
                                            i64.store offset=24 align=1
                                            local.get 5
                                            local.get 27
                                            f32.store offset=20 align=1
                                            local.get 5
                                            local.get 35
                                            f32.store offset=16 align=1
                                            local.get 5
                                            local.get 30
                                            f32.store offset=12 align=1
                                            local.get 5
                                            local.get 32
                                            f32.store offset=8 align=1
                                            local.get 5
                                            local.get 29
                                            f32.store offset=4 align=1
                                            local.get 5
                                            local.get 31
                                            f32.store align=1
                                            local.get 5
                                            local.get 7
                                            i64.load offset=156 align=4
                                            i64.store offset=32 align=1
                                            block (result i32)  ;; label = @21
                                              local.get 5
                                              i32.const 40
                                              i32.add
                                              local.get 7
                                              i32.load8_u offset=188
                                              i32.const 1
                                              i32.ne
                                              br_if 0 (;@21;)
                                              drop
                                              local.get 5
                                              local.get 7
                                              i32.load offset=168
                                              i32.store offset=40 align=1
                                              local.get 5
                                              i32.const 44
                                              i32.add
                                              local.get 7
                                              i32.load8_u offset=184
                                              i32.const 1
                                              i32.ne
                                              br_if 0 (;@21;)
                                              drop
                                              local.get 5
                                              local.get 7
                                              i32.load offset=172
                                              i32.store offset=44 align=1
                                              local.get 5
                                              local.get 7
                                              i32.load offset=176
                                              i32.store offset=48 align=1
                                              local.get 5
                                              local.get 7
                                              i32.load offset=180
                                              i32.store offset=52 align=1
                                              local.get 5
                                              i32.const 56
                                              i32.add
                                            end
                                            local.get 7
                                            i32.load8_u offset=80
                                            i32.const 32
                                            i32.and
                                            i32.eqz
                                            br_if 7 (;@13;)
                                            i32.const 0
                                            i32.store align=1
                                            br 7 (;@13;)
                                          end
                                          block  ;; label = @20
                                            local.get 42
                                            local.get 4
                                            f32.load offset=8 align=1
                                            local.tee 27
                                            f32.mul
                                            local.get 44
                                            local.get 43
                                            local.get 4
                                            f32.load offset=12 align=1
                                            local.tee 28
                                            f32.mul
                                            f32.add
                                            f32.add
                                            local.tee 30
                                            f32x4.splat
                                            local.get 7
                                            v128.load64_zero offset=88
                                            local.tee 63
                                            f32x4.mul
                                            local.get 40
                                            local.get 28
                                            f32.mul
                                            local.get 41
                                            local.get 45
                                            local.get 27
                                            f32.mul
                                            f32.add
                                            f32.add
                                            local.tee 32
                                            f32x4.splat
                                            local.get 7
                                            v128.load64_zero offset=96
                                            local.tee 64
                                            f32x4.mul
                                            f32x4.add
                                            local.tee 65
                                            local.get 42
                                            local.get 5
                                            f32.load align=1
                                            local.tee 27
                                            f32.mul
                                            local.get 44
                                            local.get 43
                                            local.get 4
                                            i32.const 4
                                            i32.sub
                                            f32.load align=1
                                            local.tee 28
                                            f32.mul
                                            f32.add
                                            f32.add
                                            local.tee 33
                                            f32x4.splat
                                            local.get 63
                                            f32x4.mul
                                            local.get 40
                                            local.get 28
                                            f32.mul
                                            local.get 41
                                            local.get 45
                                            local.get 27
                                            f32.mul
                                            f32.add
                                            f32.add
                                            local.tee 34
                                            f32x4.splat
                                            local.get 64
                                            f32x4.mul
                                            f32x4.add
                                            local.tee 66
                                            local.get 42
                                            local.get 4
                                            f32.load align=1
                                            local.tee 27
                                            f32.mul
                                            local.get 44
                                            local.get 43
                                            local.get 4
                                            f32.load offset=4 align=1
                                            local.tee 28
                                            f32.mul
                                            f32.add
                                            f32.add
                                            local.tee 29
                                            f32x4.splat
                                            local.get 63
                                            f32x4.mul
                                            local.get 40
                                            local.get 28
                                            f32.mul
                                            local.get 41
                                            local.get 45
                                            local.get 27
                                            f32.mul
                                            f32.add
                                            f32.add
                                            local.tee 31
                                            f32x4.splat
                                            local.get 64
                                            f32x4.mul
                                            f32x4.add
                                            local.tee 63
                                            f32x4.pmin
                                            local.get 65
                                            f32x4.pmin
                                            local.get 66
                                            local.get 63
                                            f32x4.pmax
                                            local.get 65
                                            f32x4.pmax
                                            f32x4.add
                                            v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
                                            f32x4.mul
                                            local.tee 64
                                            f32x4.sub
                                            local.tee 65
                                            local.get 66
                                            local.get 64
                                            f32x4.sub
                                            local.tee 66
                                            local.get 23
                                            f32.load
                                            local.tee 27
                                            f32.const -0x1p+1 (;=-2;)
                                            f32.mul
                                            local.tee 28
                                            f32x4.splat
                                            local.get 63
                                            local.get 64
                                            f32x4.sub
                                            local.tee 63
                                            f32x4.mul
                                            f32x4.add
                                            f32x4.add
                                            local.tee 64
                                            local.get 64
                                            f32x4.mul
                                            local.tee 64
                                            f32x4.extract_lane 0
                                            local.get 64
                                            f32x4.extract_lane 1
                                            f32.add
                                            f32.sqrt
                                            f32.const 0x1p+2 (;=4;)
                                            f32.mul
                                            v128.const i32x4 0x00000000 0x40800000 0x00000000 0x00000000
                                            local.get 28
                                            f32.const 0x1p+1 (;=2;)
                                            f32.add
                                            f32.abs
                                            f32x4.replace_lane 0
                                            local.get 65
                                            local.get 65
                                            f32x4.mul
                                            local.tee 64
                                            f32x4.extract_lane 0
                                            local.get 64
                                            f32x4.extract_lane 1
                                            f32.add
                                            local.tee 28
                                            local.get 63
                                            local.get 63
                                            f32x4.mul
                                            local.tee 63
                                            f32x4.extract_lane 0
                                            local.get 63
                                            f32x4.extract_lane 1
                                            f32.add
                                            local.tee 35
                                            local.get 28
                                            local.get 35
                                            f32.gt
                                            select
                                            local.tee 28
                                            local.get 66
                                            local.get 66
                                            f32x4.mul
                                            local.tee 63
                                            f32x4.extract_lane 0
                                            local.get 63
                                            f32x4.extract_lane 1
                                            f32.add
                                            local.tee 35
                                            local.get 28
                                            local.get 35
                                            f32.gt
                                            select
                                            f32.sqrt
                                            f32.const 0x1p+2 (;=4;)
                                            f32.mul
                                            f32.const -0x1p+0 (;=-1;)
                                            f32.add
                                            f32x4.splat
                                            local.get 27
                                            f32x4.replace_lane 1
                                            local.tee 63
                                            f32.const 0x1p+0 (;=1;)
                                            f32x4.replace_lane 1
                                            local.get 63
                                            f32.const 0x0p+0 (;=0;)
                                            f32x4.replace_lane 0
                                            local.get 63
                                            v128.const i32x4 0x00000000 0x3f800000 0x00000000 0x00000000
                                            f32x4.gt
                                            v128.bitselect
                                            f32x4.mul
                                            local.tee 63
                                            f32x4.extract_lane 0
                                            f32.add
                                            local.get 63
                                            f32x4.extract_lane 1
                                            f32.div
                                            local.tee 28
                                            local.get 28
                                            f32.mul
                                            local.tee 28
                                            f32.const 0x1p+20 (;=1.04858e+06;)
                                            f32.le
                                            if  ;; label = @21
                                              local.get 7
                                              local.get 28
                                              f32.const 0x1p+0 (;=1;)
                                              local.get 28
                                              f32.const 0x1p+0 (;=1;)
                                              f32.gt
                                              select
                                              local.tee 28
                                              f32.store offset=108
                                              br 1 (;@20;)
                                            end
                                            local.get 7
                                            i32.const 1233125376
                                            i32.store offset=108
                                            f32.const 0x1p+40 (;=1.09951e+12;)
                                            local.get 28
                                            local.get 28
                                            f32.const 0x1p+40 (;=1.09951e+12;)
                                            f32.gt
                                            select
                                            f32.const 0x1p-20 (;=9.53674e-07;)
                                            f32.mul
                                            f32.sqrt
                                            f32.sqrt
                                            f32.ceil
                                            local.tee 28
                                            f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                                            local.get 28
                                            f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                                            f32.lt
                                            select
                                            local.tee 28
                                            f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                                            local.get 28
                                            f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                                            f32.gt
                                            select
                                            i32.trunc_sat_f32_s
                                            local.tee 5
                                            br_if 4 (;@16;)
                                            f32.const 0x1p+20 (;=1.04858e+06;)
                                            local.set 28
                                          end
                                          block  ;; label = @20
                                            local.get 29
                                            local.get 33
                                            f32.ne
                                            br_if 0 (;@20;)
                                            local.get 29
                                            local.get 30
                                            f32.ne
                                            br_if 0 (;@20;)
                                            local.get 31
                                            local.get 34
                                            f32.ne
                                            br_if 0 (;@20;)
                                            local.get 31
                                            local.get 32
                                            f32.eq
                                            br_if 7 (;@13;)
                                          end
                                          local.get 7
                                          i32.load offset=120
                                          local.tee 5
                                          f32.load
                                          local.get 28
                                          f32.lt
                                          if  ;; label = @20
                                            local.get 5
                                            local.get 28
                                            f32.store
                                          end
                                          local.get 7
                                          f32.load offset=112
                                          local.tee 28
                                          local.get 5
                                          f32.load offset=4
                                          f32.gt
                                          if  ;; label = @20
                                            local.get 5
                                            local.get 28
                                            f32.store offset=4
                                          end
                                          local.get 7
                                          i32.load offset=116
                                          local.tee 8
                                          local.get 5
                                          i32.load offset=8
                                          i32.gt_s
                                          if  ;; label = @20
                                            local.get 5
                                            local.get 8
                                            i32.store offset=8
                                          end
                                          local.get 7
                                          local.get 7
                                          i32.load offset=144
                                          local.tee 5
                                          local.get 7
                                          i32.load offset=148
                                          i32.ge_s
                                          if (result i32)  ;; label = @20
                                            local.get 16
                                            call $fn_306
                                            i32.eqz
                                            br_if 7 (;@13;)
                                            local.get 7
                                            i32.load offset=144
                                          else
                                            local.get 5
                                          end
                                          i32.const 1
                                          i32.add
                                          i32.store offset=144
                                          local.get 7
                                          local.get 7
                                          i32.load offset=140
                                          local.tee 5
                                          local.get 7
                                          i32.load offset=132
                                          i32.add
                                          i32.store offset=140
                                          local.get 5
                                          i32.eqz
                                          br_if 6 (;@13;)
                                          local.get 5
                                          i32.const 2139095040
                                          i32.store offset=28 align=1
                                          local.get 5
                                          local.get 27
                                          f32.store offset=24 align=1
                                          local.get 5
                                          local.get 32
                                          f32.store offset=20 align=1
                                          local.get 5
                                          local.get 30
                                          f32.store offset=16 align=1
                                          local.get 5
                                          local.get 31
                                          f32.store offset=12 align=1
                                          local.get 5
                                          local.get 29
                                          f32.store offset=8 align=1
                                          local.get 5
                                          local.get 34
                                          f32.store offset=4 align=1
                                          local.get 5
                                          local.get 33
                                          f32.store align=1
                                          local.get 5
                                          local.get 7
                                          i64.load offset=156 align=4
                                          i64.store offset=32 align=1
                                          block (result i32)  ;; label = @20
                                            local.get 5
                                            i32.const 40
                                            i32.add
                                            local.get 7
                                            i32.load8_u offset=188
                                            i32.const 1
                                            i32.ne
                                            br_if 0 (;@20;)
                                            drop
                                            local.get 5
                                            local.get 7
                                            i32.load offset=168
                                            i32.store offset=40 align=1
                                            local.get 5
                                            i32.const 44
                                            i32.add
                                            local.get 7
                                            i32.load8_u offset=184
                                            i32.const 1
                                            i32.ne
                                            br_if 0 (;@20;)
                                            drop
                                            local.get 5
                                            local.get 7
                                            i32.load offset=172
                                            i32.store offset=44 align=1
                                            local.get 5
                                            local.get 7
                                            i32.load offset=176
                                            i32.store offset=48 align=1
                                            local.get 5
                                            local.get 7
                                            i32.load offset=180
                                            i32.store offset=52 align=1
                                            local.get 5
                                            i32.const 56
                                            i32.add
                                          end
                                          local.get 7
                                          i32.load8_u offset=80
                                          i32.const 32
                                          i32.and
                                          i32.eqz
                                          br_if 6 (;@13;)
                                          i32.const 1065353216
                                          i32.store align=1
                                          br 6 (;@13;)
                                        end
                                        local.get 40
                                        local.get 4
                                        f32.load offset=20 align=1
                                        local.tee 27
                                        f32.mul
                                        local.get 41
                                        local.get 45
                                        local.get 4
                                        f32.load offset=16 align=1
                                        local.tee 28
                                        f32.mul
                                        f32.add
                                        f32.add
                                        local.tee 34
                                        i32.reinterpret_f32
                                        i64.extend_i32_u
                                        i64.const 32
                                        i64.shl
                                        local.get 42
                                        local.get 28
                                        f32.mul
                                        local.get 44
                                        local.get 43
                                        local.get 27
                                        f32.mul
                                        f32.add
                                        f32.add
                                        local.tee 35
                                        i32.reinterpret_f32
                                        i64.extend_i32_u
                                        i64.or
                                        local.set 76
                                        block  ;; label = @19
                                          local.get 42
                                          local.get 4
                                          f32.load align=1
                                          local.tee 29
                                          f32.mul
                                          local.get 44
                                          local.get 43
                                          local.get 4
                                          f32.load offset=4 align=1
                                          local.tee 31
                                          f32.mul
                                          f32.add
                                          f32.add
                                          local.tee 27
                                          local.get 42
                                          local.get 4
                                          f32.load offset=8 align=1
                                          local.tee 30
                                          f32.mul
                                          local.get 44
                                          local.get 43
                                          local.get 4
                                          f32.load offset=12 align=1
                                          local.tee 32
                                          f32.mul
                                          f32.add
                                          f32.add
                                          local.tee 28
                                          local.get 28
                                          f32.add
                                          f32.sub
                                          local.get 35
                                          f32.add
                                          local.tee 33
                                          local.get 7
                                          f32.load offset=88
                                          local.tee 36
                                          f32.mul
                                          local.get 40
                                          local.get 31
                                          f32.mul
                                          local.get 41
                                          local.get 45
                                          local.get 29
                                          f32.mul
                                          f32.add
                                          f32.add
                                          local.tee 29
                                          local.get 40
                                          local.get 32
                                          f32.mul
                                          local.get 41
                                          local.get 45
                                          local.get 30
                                          f32.mul
                                          f32.add
                                          f32.add
                                          local.tee 31
                                          local.get 31
                                          f32.add
                                          f32.sub
                                          local.get 34
                                          f32.add
                                          local.tee 30
                                          local.get 7
                                          f32.load offset=96
                                          local.tee 37
                                          f32.mul
                                          f32.add
                                          local.tee 32
                                          local.get 32
                                          f32.mul
                                          local.get 33
                                          local.get 7
                                          f32.load offset=92
                                          local.tee 38
                                          f32.mul
                                          local.get 30
                                          local.get 7
                                          f32.load offset=100
                                          local.tee 30
                                          f32.mul
                                          f32.add
                                          local.tee 32
                                          local.get 32
                                          f32.mul
                                          f32.add
                                          local.tee 39
                                          local.get 42
                                          local.get 5
                                          f32.load align=1
                                          local.tee 33
                                          f32.mul
                                          local.get 44
                                          local.get 43
                                          local.get 4
                                          i32.const 4
                                          i32.sub
                                          f32.load align=1
                                          local.tee 48
                                          f32.mul
                                          f32.add
                                          f32.add
                                          local.tee 32
                                          local.get 27
                                          local.get 27
                                          f32.add
                                          f32.sub
                                          local.get 28
                                          f32.add
                                          local.tee 50
                                          local.get 36
                                          f32.mul
                                          local.get 40
                                          local.get 48
                                          f32.mul
                                          local.get 41
                                          local.get 45
                                          local.get 33
                                          f32.mul
                                          f32.add
                                          f32.add
                                          local.tee 33
                                          local.get 29
                                          local.get 29
                                          f32.add
                                          f32.sub
                                          local.get 31
                                          f32.add
                                          local.tee 36
                                          local.get 37
                                          f32.mul
                                          f32.add
                                          local.tee 37
                                          local.get 37
                                          f32.mul
                                          local.get 50
                                          local.get 38
                                          f32.mul
                                          local.get 36
                                          local.get 30
                                          f32.mul
                                          f32.add
                                          local.tee 30
                                          local.get 30
                                          f32.mul
                                          f32.add
                                          local.tee 30
                                          local.get 30
                                          local.get 39
                                          f32.lt
                                          select
                                          f32.const 0x1.2p+3 (;=9;)
                                          f32.mul
                                          local.tee 30
                                          f32.const 0x1p+20 (;=1.04858e+06;)
                                          f32.le
                                          if  ;; label = @20
                                            local.get 7
                                            local.get 30
                                            f32.const 0x1p+0 (;=1;)
                                            local.get 30
                                            f32.const 0x1p+0 (;=1;)
                                            f32.gt
                                            select
                                            local.tee 30
                                            f32.store offset=108
                                            br 1 (;@19;)
                                          end
                                          local.get 7
                                          i32.const 1233125376
                                          i32.store offset=108
                                          f32.const 0x1p+40 (;=1.09951e+12;)
                                          local.get 30
                                          local.get 30
                                          f32.const 0x1p+40 (;=1.09951e+12;)
                                          f32.gt
                                          select
                                          f32.const 0x1p-20 (;=9.53674e-07;)
                                          f32.mul
                                          f32.sqrt
                                          f32.sqrt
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
                                          local.tee 5
                                          br_if 4 (;@15;)
                                          f32.const 0x1p+20 (;=1.04858e+06;)
                                          local.set 30
                                        end
                                        block  ;; label = @19
                                          local.get 27
                                          local.get 32
                                          f32.ne
                                          br_if 0 (;@19;)
                                          local.get 27
                                          local.get 28
                                          f32.ne
                                          br_if 0 (;@19;)
                                          local.get 28
                                          local.get 35
                                          f32.ne
                                          br_if 0 (;@19;)
                                          local.get 29
                                          local.get 33
                                          f32.ne
                                          br_if 0 (;@19;)
                                          local.get 29
                                          local.get 31
                                          f32.ne
                                          br_if 0 (;@19;)
                                          local.get 31
                                          local.get 34
                                          f32.eq
                                          br_if 5 (;@14;)
                                        end
                                        local.get 7
                                        i32.load offset=120
                                        local.tee 5
                                        f32.load
                                        local.get 30
                                        f32.lt
                                        if  ;; label = @19
                                          local.get 5
                                          local.get 30
                                          f32.store
                                        end
                                        local.get 7
                                        f32.load offset=112
                                        local.tee 30
                                        local.get 5
                                        f32.load offset=4
                                        f32.gt
                                        if  ;; label = @19
                                          local.get 5
                                          local.get 30
                                          f32.store offset=4
                                        end
                                        local.get 7
                                        i32.load offset=116
                                        local.tee 8
                                        local.get 5
                                        i32.load offset=8
                                        i32.gt_s
                                        if  ;; label = @19
                                          local.get 5
                                          local.get 8
                                          i32.store offset=8
                                        end
                                        local.get 7
                                        local.get 7
                                        i32.load offset=144
                                        local.tee 5
                                        local.get 7
                                        i32.load offset=148
                                        i32.ge_s
                                        if (result i32)  ;; label = @19
                                          local.get 16
                                          call $fn_306
                                          i32.eqz
                                          br_if 5 (;@14;)
                                          local.get 7
                                          i32.load offset=144
                                        else
                                          local.get 5
                                        end
                                        i32.const 1
                                        i32.add
                                        i32.store offset=144
                                        local.get 7
                                        local.get 7
                                        i32.load offset=140
                                        local.tee 5
                                        local.get 7
                                        i32.load offset=132
                                        i32.add
                                        i32.store offset=140
                                        local.get 5
                                        i32.eqz
                                        br_if 4 (;@14;)
                                        local.get 5
                                        local.get 76
                                        i64.store offset=24 align=1
                                        local.get 5
                                        local.get 31
                                        f32.store offset=20 align=1
                                        local.get 5
                                        local.get 28
                                        f32.store offset=16 align=1
                                        local.get 5
                                        local.get 29
                                        f32.store offset=12 align=1
                                        local.get 5
                                        local.get 27
                                        f32.store offset=8 align=1
                                        local.get 5
                                        local.get 33
                                        f32.store offset=4 align=1
                                        local.get 5
                                        local.get 32
                                        f32.store align=1
                                        local.get 5
                                        local.get 7
                                        i64.load offset=156 align=4
                                        i64.store offset=32 align=1
                                        block (result i32)  ;; label = @19
                                          local.get 5
                                          i32.const 40
                                          i32.add
                                          local.get 7
                                          i32.load8_u offset=188
                                          i32.const 1
                                          i32.ne
                                          br_if 0 (;@19;)
                                          drop
                                          local.get 5
                                          local.get 7
                                          i32.load offset=168
                                          i32.store offset=40 align=1
                                          local.get 5
                                          i32.const 44
                                          i32.add
                                          local.get 7
                                          i32.load8_u offset=184
                                          i32.const 1
                                          i32.ne
                                          br_if 0 (;@19;)
                                          drop
                                          local.get 5
                                          local.get 7
                                          i32.load offset=172
                                          i32.store offset=44 align=1
                                          local.get 5
                                          local.get 7
                                          i32.load offset=176
                                          i32.store offset=48 align=1
                                          local.get 5
                                          local.get 7
                                          i32.load offset=180
                                          i32.store offset=52 align=1
                                          local.get 5
                                          i32.const 56
                                          i32.add
                                        end
                                        local.get 7
                                        i32.load8_u offset=80
                                        i32.const 32
                                        i32.and
                                        i32.eqz
                                        br_if 4 (;@14;)
                                        i32.const 0
                                        i32.store align=1
                                        br 4 (;@14;)
                                      end
                                      i32.const 1
                                      local.set 8
                                      local.get 2
                                      i32.const 1
                                      i32.add
                                      local.set 2
                                      local.get 4
                                      f32.load offset=4
                                      local.tee 27
                                      local.set 47
                                      local.get 4
                                      f32.load
                                      local.tee 28
                                      local.set 46
                                      br 6 (;@11;)
                                    end
                                    local.get 7
                                    local.get 64
                                    i32x4.extract_lane 0
                                    i64.extend_i32_u
                                    local.get 64
                                    i32x4.extract_lane 1
                                    i64.extend_i32_u
                                    i64.const 32
                                    i64.shl
                                    i64.or
                                    local.tee 77
                                    i64.store offset=232
                                    local.get 7
                                    local.get 31
                                    i32.reinterpret_f32
                                    i64.extend_i32_u
                                    local.get 29
                                    i32.reinterpret_f32
                                    i64.extend_i32_u
                                    i64.const 32
                                    i64.shl
                                    i64.or
                                    local.tee 78
                                    i64.store offset=240
                                    local.get 7
                                    local.get 76
                                    i64.store offset=224
                                    local.get 7
                                    local.get 78
                                    i64.store offset=48
                                    local.get 7
                                    local.get 77
                                    i64.store offset=40
                                    local.get 7
                                    local.get 76
                                    i64.store offset=32
                                    local.get 7
                                    i32.const 80
                                    i32.add
                                    local.set 6
                                    local.get 7
                                    i32.const 48
                                    i32.add
                                    local.set 9
                                    local.get 7
                                    i32.const 40
                                    i32.add
                                    local.set 10
                                    local.get 7
                                    i32.const 32
                                    i32.add
                                    local.set 12
                                    local.get 5
                                    i32.const 3
                                    i32.ge_s
                                    if  ;; label = @17
                                      local.get 6
                                      i32.const 44
                                      i32.add
                                      local.set 15
                                      local.get 12
                                      i64.load
                                      local.tee 76
                                      i64.const 32
                                      i64.shr_u
                                      i32.wrap_i64
                                      f32.reinterpret_i32
                                      local.set 48
                                      local.get 76
                                      i32.wrap_i64
                                      f32.reinterpret_i32
                                      local.set 50
                                      loop  ;; label = @18
                                        f32.const 0x1p+0 (;=1;)
                                        local.get 5
                                        local.tee 8
                                        f32.convert_i32_u
                                        local.tee 28
                                        f32.div
                                        local.tee 27
                                        local.get 10
                                        i64.load
                                        local.tee 76
                                        i64.const 32
                                        i64.shr_u
                                        i32.wrap_i64
                                        f32.reinterpret_i32
                                        local.tee 34
                                        local.get 9
                                        i64.load
                                        local.tee 77
                                        i64.const 32
                                        i64.shr_u
                                        i32.wrap_i64
                                        local.tee 19
                                        f32.reinterpret_i32
                                        local.tee 29
                                        f32.sub
                                        local.tee 38
                                        f32.mul
                                        local.get 29
                                        f32.add
                                        local.tee 32
                                        local.get 27
                                        local.get 27
                                        local.get 48
                                        local.get 34
                                        f32.sub
                                        local.tee 39
                                        f32.mul
                                        local.get 34
                                        f32.add
                                        local.get 32
                                        f32.sub
                                        local.tee 53
                                        f32.mul
                                        f32.add
                                        local.tee 31
                                        local.get 32
                                        local.get 31
                                        f32.sub
                                        f32.const 0x1.555556p-1 (;=0.666667;)
                                        f32.mul
                                        f32.add
                                        local.set 35
                                        f32.const 0x1p+1 (;=2;)
                                        local.get 28
                                        f32.div
                                        local.tee 28
                                        local.get 76
                                        i32.wrap_i64
                                        f32.reinterpret_i32
                                        local.tee 33
                                        local.get 77
                                        i32.wrap_i64
                                        local.tee 24
                                        f32.reinterpret_i32
                                        local.tee 30
                                        f32.sub
                                        local.tee 54
                                        f32.mul
                                        local.get 30
                                        f32.add
                                        local.tee 37
                                        local.get 28
                                        local.get 27
                                        local.get 28
                                        f32.sub
                                        f32.const 0x1.555556p-1 (;=0.666667;)
                                        f32.mul
                                        f32.add
                                        local.tee 55
                                        local.get 28
                                        local.get 50
                                        local.get 33
                                        f32.sub
                                        local.tee 56
                                        f32.mul
                                        local.get 33
                                        f32.add
                                        local.tee 57
                                        local.get 37
                                        f32.sub
                                        local.tee 51
                                        f32.mul
                                        f32.add
                                        local.set 36
                                        local.get 27
                                        local.get 28
                                        local.get 27
                                        f32.sub
                                        f32.const 0x1.555556p-1 (;=0.666667;)
                                        f32.mul
                                        f32.add
                                        local.tee 58
                                        local.get 27
                                        local.get 56
                                        f32.mul
                                        local.get 33
                                        f32.add
                                        local.get 27
                                        local.get 54
                                        f32.mul
                                        local.get 30
                                        f32.add
                                        local.tee 33
                                        f32.sub
                                        local.tee 54
                                        f32.mul
                                        local.set 56
                                        local.get 55
                                        local.get 28
                                        local.get 39
                                        f32.mul
                                        local.get 34
                                        f32.add
                                        local.tee 55
                                        local.get 28
                                        local.get 38
                                        f32.mul
                                        local.get 29
                                        f32.add
                                        local.tee 38
                                        f32.sub
                                        local.tee 39
                                        f32.mul
                                        local.set 59
                                        local.get 58
                                        local.get 53
                                        f32.mul
                                        local.set 53
                                        local.get 37
                                        local.get 28
                                        local.get 51
                                        f32.mul
                                        f32.add
                                        local.set 34
                                        local.get 28
                                        local.get 39
                                        f32.mul
                                        local.set 51
                                        local.get 33
                                        local.get 30
                                        f32.sub
                                        f32.const 0x1.555556p-1 (;=0.666667;)
                                        f32.mul
                                        local.get 30
                                        f32.add
                                        local.set 28
                                        local.get 32
                                        local.get 29
                                        f32.sub
                                        f32.const 0x1.555556p-1 (;=0.666667;)
                                        f32.mul
                                        local.get 29
                                        f32.add
                                        local.set 37
                                        block  ;; label = @19
                                          block  ;; label = @20
                                            local.get 33
                                            local.get 27
                                            local.get 54
                                            f32.mul
                                            f32.add
                                            local.tee 27
                                            local.get 33
                                            local.get 27
                                            f32.sub
                                            f32.const 0x1.555556p-1 (;=0.666667;)
                                            f32.mul
                                            f32.add
                                            local.tee 39
                                            local.get 27
                                            f32.ne
                                            br_if 0 (;@20;)
                                            local.get 28
                                            local.get 30
                                            f32.ne
                                            br_if 0 (;@20;)
                                            local.get 28
                                            local.get 39
                                            f32.ne
                                            br_if 0 (;@20;)
                                            local.get 31
                                            local.get 35
                                            f32.ne
                                            br_if 0 (;@20;)
                                            local.get 29
                                            local.get 37
                                            f32.ne
                                            br_if 0 (;@20;)
                                            local.get 35
                                            local.get 37
                                            f32.eq
                                            br_if 1 (;@19;)
                                          end
                                          local.get 6
                                          f32.load offset=28
                                          local.tee 29
                                          local.get 6
                                          i32.load offset=40
                                          local.tee 5
                                          f32.load
                                          f32.gt
                                          if  ;; label = @20
                                            local.get 5
                                            local.get 29
                                            f32.store
                                          end
                                          local.get 6
                                          f32.load offset=32
                                          local.tee 29
                                          local.get 5
                                          f32.load offset=4
                                          f32.gt
                                          if  ;; label = @20
                                            local.get 5
                                            local.get 29
                                            f32.store offset=4
                                          end
                                          local.get 6
                                          i32.load offset=36
                                          local.tee 26
                                          local.get 5
                                          i32.load offset=8
                                          i32.gt_s
                                          if  ;; label = @20
                                            local.get 5
                                            local.get 26
                                            i32.store offset=8
                                          end
                                          local.get 6
                                          local.get 6
                                          i32.load offset=64
                                          local.tee 5
                                          local.get 6
                                          i32.load offset=68
                                          i32.ge_s
                                          if (result i32)  ;; label = @20
                                            local.get 15
                                            call $fn_306
                                            i32.eqz
                                            br_if 1 (;@19;)
                                            local.get 6
                                            i32.load offset=64
                                          else
                                            local.get 5
                                          end
                                          i32.const 1
                                          i32.add
                                          i32.store offset=64
                                          local.get 6
                                          local.get 6
                                          i32.load offset=60
                                          local.tee 5
                                          local.get 6
                                          i32.load offset=52
                                          i32.add
                                          i32.store offset=60
                                          local.get 5
                                          i32.eqz
                                          br_if 0 (;@19;)
                                          local.get 5
                                          local.get 35
                                          f32.store offset=20 align=1
                                          local.get 5
                                          local.get 39
                                          f32.store offset=16 align=1
                                          local.get 5
                                          local.get 37
                                          f32.store offset=12 align=1
                                          local.get 5
                                          local.get 28
                                          f32.store offset=8 align=1
                                          local.get 5
                                          local.get 19
                                          i32.store offset=4 align=1
                                          local.get 5
                                          local.get 24
                                          i32.store align=1
                                          local.get 5
                                          local.get 27
                                          i32.reinterpret_f32
                                          i64.extend_i32_u
                                          local.get 31
                                          i32.reinterpret_f32
                                          i64.extend_i32_u
                                          i64.const 32
                                          i64.shl
                                          i64.or
                                          i64.store offset=24 align=1
                                          local.get 5
                                          local.get 6
                                          i64.load offset=76 align=4
                                          i64.store offset=32 align=1
                                          block (result i32)  ;; label = @20
                                            local.get 5
                                            i32.const 40
                                            i32.add
                                            local.get 6
                                            i32.load8_u offset=108
                                            i32.const 1
                                            i32.ne
                                            br_if 0 (;@20;)
                                            drop
                                            local.get 5
                                            local.get 6
                                            i32.load offset=88
                                            i32.store offset=40 align=1
                                            local.get 5
                                            i32.const 44
                                            i32.add
                                            local.get 6
                                            i32.load8_u offset=104
                                            i32.const 1
                                            i32.ne
                                            br_if 0 (;@20;)
                                            drop
                                            local.get 5
                                            local.get 6
                                            i32.load offset=92
                                            i32.store offset=44 align=1
                                            local.get 5
                                            local.get 6
                                            i32.load offset=96
                                            i32.store offset=48 align=1
                                            local.get 5
                                            local.get 6
                                            i32.load offset=100
                                            i32.store offset=52 align=1
                                            local.get 5
                                            i32.const 56
                                            i32.add
                                          end
                                          local.get 6
                                          i32.load8_u
                                          i32.const 32
                                          i32.and
                                          i32.eqz
                                          br_if 0 (;@19;)
                                          i32.const 0
                                          i32.store align=1
                                        end
                                        local.get 38
                                        local.get 51
                                        f32.add
                                        local.set 28
                                        local.get 33
                                        local.get 56
                                        f32.add
                                        local.set 29
                                        local.get 38
                                        local.get 59
                                        f32.add
                                        local.set 30
                                        local.get 32
                                        local.get 53
                                        f32.add
                                        local.set 32
                                        block  ;; label = @19
                                          block  ;; label = @20
                                            local.get 34
                                            local.get 36
                                            f32.ne
                                            br_if 0 (;@20;)
                                            local.get 29
                                            local.get 36
                                            f32.ne
                                            br_if 0 (;@20;)
                                            local.get 27
                                            local.get 29
                                            f32.ne
                                            br_if 0 (;@20;)
                                            local.get 28
                                            local.get 30
                                            f32.ne
                                            br_if 0 (;@20;)
                                            local.get 30
                                            local.get 32
                                            f32.ne
                                            br_if 0 (;@20;)
                                            local.get 31
                                            local.get 32
                                            f32.eq
                                            br_if 1 (;@19;)
                                          end
                                          local.get 6
                                          f32.load offset=28
                                          local.tee 33
                                          local.get 6
                                          i32.load offset=40
                                          local.tee 5
                                          f32.load
                                          f32.gt
                                          if  ;; label = @20
                                            local.get 5
                                            local.get 33
                                            f32.store
                                          end
                                          local.get 6
                                          f32.load offset=32
                                          local.tee 33
                                          local.get 5
                                          f32.load offset=4
                                          f32.gt
                                          if  ;; label = @20
                                            local.get 5
                                            local.get 33
                                            f32.store offset=4
                                          end
                                          local.get 6
                                          i32.load offset=36
                                          local.tee 19
                                          local.get 5
                                          i32.load offset=8
                                          i32.gt_s
                                          if  ;; label = @20
                                            local.get 5
                                            local.get 19
                                            i32.store offset=8
                                          end
                                          local.get 6
                                          local.get 6
                                          i32.load offset=64
                                          local.tee 5
                                          local.get 6
                                          i32.load offset=68
                                          i32.ge_s
                                          if (result i32)  ;; label = @20
                                            local.get 15
                                            call $fn_306
                                            i32.eqz
                                            br_if 1 (;@19;)
                                            local.get 6
                                            i32.load offset=64
                                          else
                                            local.get 5
                                          end
                                          i32.const 1
                                          i32.add
                                          i32.store offset=64
                                          local.get 6
                                          local.get 6
                                          i32.load offset=60
                                          local.tee 5
                                          local.get 6
                                          i32.load offset=52
                                          i32.add
                                          i32.store offset=60
                                          local.get 5
                                          i32.eqz
                                          br_if 0 (;@19;)
                                          local.get 5
                                          local.get 30
                                          f32.store offset=20 align=1
                                          local.get 5
                                          local.get 36
                                          f32.store offset=16 align=1
                                          local.get 5
                                          local.get 32
                                          f32.store offset=12 align=1
                                          local.get 5
                                          local.get 29
                                          f32.store offset=8 align=1
                                          local.get 5
                                          local.get 31
                                          f32.store offset=4 align=1
                                          local.get 5
                                          local.get 27
                                          f32.store align=1
                                          local.get 5
                                          local.get 34
                                          i32.reinterpret_f32
                                          i64.extend_i32_u
                                          local.get 28
                                          i32.reinterpret_f32
                                          i64.extend_i32_u
                                          i64.const 32
                                          i64.shl
                                          i64.or
                                          i64.store offset=24 align=1
                                          local.get 5
                                          local.get 6
                                          i64.load offset=76 align=4
                                          i64.store offset=32 align=1
                                          block (result i32)  ;; label = @20
                                            local.get 5
                                            i32.const 40
                                            i32.add
                                            local.get 6
                                            i32.load8_u offset=108
                                            i32.const 1
                                            i32.ne
                                            br_if 0 (;@20;)
                                            drop
                                            local.get 5
                                            local.get 6
                                            i32.load offset=88
                                            i32.store offset=40 align=1
                                            local.get 5
                                            i32.const 44
                                            i32.add
                                            local.get 6
                                            i32.load8_u offset=104
                                            i32.const 1
                                            i32.ne
                                            br_if 0 (;@20;)
                                            drop
                                            local.get 5
                                            local.get 6
                                            i32.load offset=92
                                            i32.store offset=44 align=1
                                            local.get 5
                                            local.get 6
                                            i32.load offset=96
                                            i32.store offset=48 align=1
                                            local.get 5
                                            local.get 6
                                            i32.load offset=100
                                            i32.store offset=52 align=1
                                            local.get 5
                                            i32.const 56
                                            i32.add
                                          end
                                          local.get 6
                                          i32.load8_u
                                          i32.const 32
                                          i32.and
                                          i32.eqz
                                          br_if 0 (;@19;)
                                          i32.const 0
                                          i32.store align=1
                                        end
                                        local.get 9
                                        local.get 28
                                        f32.store offset=4
                                        local.get 9
                                        local.get 34
                                        f32.store
                                        local.get 10
                                        local.get 55
                                        f32.store offset=4
                                        local.get 10
                                        local.get 57
                                        f32.store
                                        local.get 8
                                        i32.const 2
                                        i32.sub
                                        local.set 5
                                        local.get 8
                                        i32.const 4
                                        i32.gt_s
                                        br_if 0 (;@18;)
                                      end
                                    end
                                    block  ;; label = @17
                                      block  ;; label = @18
                                        local.get 5
                                        i32.const 2
                                        i32.eq
                                        if  ;; label = @19
                                          local.get 9
                                          v128.load64_zero
                                          local.tee 63
                                          local.get 10
                                          v128.load64_zero
                                          local.tee 64
                                          f32x4.add
                                          v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
                                          f32x4.mul
                                          local.tee 65
                                          local.get 64
                                          local.get 12
                                          v128.load64_zero
                                          f32x4.add
                                          v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
                                          f32x4.mul
                                          local.tee 66
                                          f32x4.add
                                          v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
                                          f32x4.mul
                                          local.tee 64
                                          f32x4.extract_lane 1
                                          local.set 27
                                          local.get 66
                                          local.get 63
                                          i8x16.shuffle 0 1 2 3 4 5 6 7 0 1 2 3 4 5 6 7
                                          local.set 66
                                          block  ;; label = @20
                                            block  ;; label = @21
                                              local.get 65
                                              local.get 63
                                              i8x16.shuffle 0 1 2 3 4 5 6 7 0 1 2 3 4 5 6 7
                                              local.get 64
                                              local.get 63
                                              i8x16.shuffle 0 1 2 3 4 5 6 7 0 1 2 3 4 5 6 7
                                              local.tee 65
                                              local.get 63
                                              i32x4.extract_lane 0
                                              local.tee 8
                                              f32.reinterpret_i32
                                              local.tee 29
                                              f32x4.replace_lane 0
                                              local.get 63
                                              i32x4.extract_lane 1
                                              local.tee 9
                                              f32.reinterpret_i32
                                              local.tee 31
                                              f32x4.replace_lane 1
                                              local.tee 63
                                              f32x4.sub
                                              v128.const i32x4 0x3f2aaaab 0x3f2aaaab 0x3f2aaaab 0x3f2aaaab
                                              f32x4.mul
                                              local.get 63
                                              f32x4.add
                                              local.tee 63
                                              f32x4.extract_lane 2
                                              local.tee 30
                                              local.get 64
                                              f32x4.extract_lane 0
                                              local.tee 28
                                              f32.ne
                                              br_if 0 (;@21;)
                                              local.get 30
                                              local.get 63
                                              f32x4.extract_lane 0
                                              local.tee 32
                                              f32.ne
                                              br_if 0 (;@21;)
                                              local.get 29
                                              local.get 32
                                              f32.ne
                                              br_if 0 (;@21;)
                                              local.get 63
                                              f32x4.extract_lane 3
                                              local.tee 29
                                              local.get 27
                                              f32.ne
                                              br_if 0 (;@21;)
                                              local.get 29
                                              local.get 63
                                              f32x4.extract_lane 1
                                              local.tee 30
                                              f32.ne
                                              br_if 0 (;@21;)
                                              local.get 30
                                              local.get 31
                                              f32.eq
                                              br_if 1 (;@20;)
                                            end
                                            local.get 6
                                            f32.load offset=28
                                            local.tee 29
                                            local.get 6
                                            i32.load offset=40
                                            local.tee 5
                                            f32.load
                                            f32.gt
                                            if  ;; label = @21
                                              local.get 5
                                              local.get 29
                                              f32.store
                                            end
                                            local.get 6
                                            f32.load offset=32
                                            local.tee 29
                                            local.get 5
                                            f32.load offset=4
                                            f32.gt
                                            if  ;; label = @21
                                              local.get 5
                                              local.get 29
                                              f32.store offset=4
                                            end
                                            local.get 6
                                            i32.load offset=36
                                            local.tee 10
                                            local.get 5
                                            i32.load offset=8
                                            i32.gt_s
                                            if  ;; label = @21
                                              local.get 5
                                              local.get 10
                                              i32.store offset=8
                                            end
                                            local.get 6
                                            local.get 6
                                            i32.load offset=64
                                            local.tee 5
                                            local.get 6
                                            i32.load offset=68
                                            i32.ge_s
                                            if (result i32)  ;; label = @21
                                              local.get 6
                                              i32.const 44
                                              i32.add
                                              call $fn_306
                                              i32.eqz
                                              br_if 1 (;@20;)
                                              local.get 6
                                              i32.load offset=64
                                            else
                                              local.get 5
                                            end
                                            i32.const 1
                                            i32.add
                                            i32.store offset=64
                                            local.get 6
                                            local.get 6
                                            i32.load offset=60
                                            local.tee 5
                                            local.get 6
                                            i32.load offset=52
                                            i32.add
                                            i32.store offset=60
                                            local.get 5
                                            i32.eqz
                                            br_if 0 (;@20;)
                                            local.get 5
                                            local.get 63
                                            v128.store offset=8 align=1
                                            local.get 5
                                            local.get 9
                                            i32.store offset=4 align=1
                                            local.get 5
                                            local.get 8
                                            i32.store align=1
                                            local.get 5
                                            local.get 28
                                            i32.reinterpret_f32
                                            i64.extend_i32_u
                                            local.get 27
                                            i32.reinterpret_f32
                                            i64.extend_i32_u
                                            i64.const 32
                                            i64.shl
                                            i64.or
                                            i64.store offset=24 align=1
                                            local.get 5
                                            local.get 6
                                            i64.load offset=76 align=4
                                            i64.store offset=32 align=1
                                            block (result i32)  ;; label = @21
                                              local.get 5
                                              i32.const 40
                                              i32.add
                                              local.get 6
                                              i32.load8_u offset=108
                                              i32.const 1
                                              i32.ne
                                              br_if 0 (;@21;)
                                              drop
                                              local.get 5
                                              local.get 6
                                              i32.load offset=88
                                              i32.store offset=40 align=1
                                              local.get 5
                                              i32.const 44
                                              i32.add
                                              local.get 6
                                              i32.load8_u offset=104
                                              i32.const 1
                                              i32.ne
                                              br_if 0 (;@21;)
                                              drop
                                              local.get 5
                                              local.get 6
                                              i32.load offset=92
                                              i32.store offset=44 align=1
                                              local.get 5
                                              local.get 6
                                              i32.load offset=96
                                              i32.store offset=48 align=1
                                              local.get 5
                                              local.get 6
                                              i32.load offset=100
                                              i32.store offset=52 align=1
                                              local.get 5
                                              i32.const 56
                                              i32.add
                                            end
                                            local.get 6
                                            i32.load8_u
                                            i32.const 32
                                            i32.and
                                            i32.eqz
                                            br_if 0 (;@20;)
                                            i32.const 0
                                            i32.store align=1
                                          end
                                          block  ;; label = @20
                                            local.get 65
                                            local.get 12
                                            i64.load
                                            local.tee 76
                                            i32.wrap_i64
                                            f32.reinterpret_i32
                                            local.tee 29
                                            f32x4.replace_lane 2
                                            local.get 76
                                            i64.const 32
                                            i64.shr_u
                                            i32.wrap_i64
                                            f32.reinterpret_i32
                                            local.tee 31
                                            f32x4.replace_lane 3
                                            local.tee 63
                                            local.get 66
                                            local.get 63
                                            f32x4.sub
                                            v128.const i32x4 0x3f2aaaab 0x3f2aaaab 0x3f2aaaab 0x3f2aaaab
                                            f32x4.mul
                                            f32x4.add
                                            local.tee 63
                                            f32x4.extract_lane 2
                                            local.tee 30
                                            local.get 29
                                            f32.ne
                                            br_if 0 (;@20;)
                                            local.get 28
                                            local.get 63
                                            f32x4.extract_lane 0
                                            local.tee 29
                                            f32.ne
                                            br_if 0 (;@20;)
                                            local.get 29
                                            local.get 30
                                            f32.ne
                                            br_if 0 (;@20;)
                                            local.get 63
                                            f32x4.extract_lane 3
                                            local.tee 29
                                            local.get 31
                                            f32.ne
                                            br_if 0 (;@20;)
                                            local.get 27
                                            local.get 63
                                            f32x4.extract_lane 1
                                            local.tee 31
                                            f32.ne
                                            br_if 0 (;@20;)
                                            local.get 29
                                            local.get 31
                                            f32.eq
                                            br_if 3 (;@17;)
                                          end
                                          local.get 6
                                          f32.load offset=28
                                          local.tee 29
                                          local.get 6
                                          i32.load offset=40
                                          local.tee 5
                                          f32.load
                                          f32.gt
                                          if  ;; label = @20
                                            local.get 5
                                            local.get 29
                                            f32.store
                                          end
                                          local.get 6
                                          f32.load offset=32
                                          local.tee 29
                                          local.get 5
                                          f32.load offset=4
                                          f32.gt
                                          if  ;; label = @20
                                            local.get 5
                                            local.get 29
                                            f32.store offset=4
                                          end
                                          local.get 6
                                          i32.load offset=36
                                          local.tee 8
                                          local.get 5
                                          i32.load offset=8
                                          i32.gt_s
                                          if  ;; label = @20
                                            local.get 5
                                            local.get 8
                                            i32.store offset=8
                                          end
                                          local.get 6
                                          local.get 6
                                          i32.load offset=64
                                          local.tee 5
                                          local.get 6
                                          i32.load offset=68
                                          i32.ge_s
                                          if (result i32)  ;; label = @20
                                            local.get 6
                                            i32.const 44
                                            i32.add
                                            call $fn_306
                                            i32.eqz
                                            br_if 3 (;@17;)
                                            local.get 6
                                            i32.load offset=64
                                          else
                                            local.get 5
                                          end
                                          i32.const 1
                                          i32.add
                                          i32.store offset=64
                                          local.get 6
                                          local.get 6
                                          i32.load offset=60
                                          local.tee 5
                                          local.get 6
                                          i32.load offset=52
                                          i32.add
                                          i32.store offset=60
                                          local.get 5
                                          i32.eqz
                                          br_if 2 (;@17;)
                                          local.get 5
                                          local.get 76
                                          i64.store offset=24 align=1
                                          local.get 5
                                          local.get 63
                                          v128.store offset=8 align=1
                                          local.get 5
                                          local.get 27
                                          f32.store offset=4 align=1
                                          local.get 5
                                          local.get 28
                                          f32.store align=1
                                          local.get 5
                                          local.get 6
                                          i64.load offset=76 align=4
                                          i64.store offset=32 align=1
                                          block (result i32)  ;; label = @20
                                            local.get 5
                                            i32.const 40
                                            i32.add
                                            local.get 6
                                            i32.load8_u offset=108
                                            i32.const 1
                                            i32.ne
                                            br_if 0 (;@20;)
                                            drop
                                            local.get 5
                                            local.get 6
                                            i32.load offset=88
                                            i32.store offset=40 align=1
                                            local.get 5
                                            i32.const 44
                                            i32.add
                                            local.get 6
                                            i32.load8_u offset=104
                                            i32.const 1
                                            i32.ne
                                            br_if 0 (;@20;)
                                            drop
                                            local.get 5
                                            local.get 6
                                            i32.load offset=92
                                            i32.store offset=44 align=1
                                            local.get 5
                                            local.get 6
                                            i32.load offset=96
                                            i32.store offset=48 align=1
                                            local.get 5
                                            local.get 6
                                            i32.load offset=100
                                            i32.store offset=52 align=1
                                            local.get 5
                                            i32.const 56
                                            i32.add
                                          end
                                          local.set 5
                                          local.get 6
                                          i32.load8_u
                                          i32.const 32
                                          i32.and
                                          br_if 1 (;@18;)
                                          br 2 (;@17;)
                                        end
                                        block  ;; label = @19
                                          local.get 10
                                          v128.load64_splat
                                          local.get 9
                                          i64.load
                                          local.tee 76
                                          i64x2.splat
                                          local.get 12
                                          i64.load
                                          local.tee 77
                                          i32.wrap_i64
                                          i32x4.replace_lane 2
                                          local.get 77
                                          i64.const 32
                                          i64.shr_u
                                          i32.wrap_i64
                                          i32x4.replace_lane 3
                                          local.tee 64
                                          f32x4.sub
                                          v128.const i32x4 0x3f2aaaab 0x3f2aaaab 0x3f2aaaab 0x3f2aaaab
                                          f32x4.mul
                                          local.get 64
                                          f32x4.add
                                          local.tee 63
                                          local.get 64
                                          f32x4.eq
                                          local.tee 64
                                          i32x4.extract_lane 2
                                          i32.const 1
                                          i32.and
                                          i32.eqz
                                          br_if 0 (;@19;)
                                          local.get 64
                                          i32x4.extract_lane 0
                                          i32.const 1
                                          i32.and
                                          i32.eqz
                                          br_if 0 (;@19;)
                                          local.get 63
                                          f32x4.extract_lane 0
                                          local.get 63
                                          f32x4.extract_lane 2
                                          f32.ne
                                          br_if 0 (;@19;)
                                          local.get 64
                                          i32x4.extract_lane 3
                                          i32.const 1
                                          i32.and
                                          i32.eqz
                                          br_if 0 (;@19;)
                                          local.get 64
                                          i32x4.extract_lane 1
                                          i32.const 1
                                          i32.and
                                          i32.eqz
                                          br_if 0 (;@19;)
                                          local.get 63
                                          f32x4.extract_lane 1
                                          local.get 63
                                          f32x4.extract_lane 3
                                          f32.eq
                                          br_if 2 (;@17;)
                                        end
                                        local.get 6
                                        f32.load offset=28
                                        local.tee 27
                                        local.get 6
                                        i32.load offset=40
                                        local.tee 5
                                        f32.load
                                        f32.gt
                                        if  ;; label = @19
                                          local.get 5
                                          local.get 27
                                          f32.store
                                        end
                                        local.get 6
                                        f32.load offset=32
                                        local.tee 27
                                        local.get 5
                                        f32.load offset=4
                                        f32.gt
                                        if  ;; label = @19
                                          local.get 5
                                          local.get 27
                                          f32.store offset=4
                                        end
                                        local.get 6
                                        i32.load offset=36
                                        local.tee 8
                                        local.get 5
                                        i32.load offset=8
                                        i32.gt_s
                                        if  ;; label = @19
                                          local.get 5
                                          local.get 8
                                          i32.store offset=8
                                        end
                                        local.get 6
                                        local.get 6
                                        i32.load offset=64
                                        local.tee 5
                                        local.get 6
                                        i32.load offset=68
                                        i32.ge_s
                                        if (result i32)  ;; label = @19
                                          local.get 6
                                          i32.const 44
                                          i32.add
                                          call $fn_306
                                          i32.eqz
                                          br_if 2 (;@17;)
                                          local.get 6
                                          i32.load offset=64
                                        else
                                          local.get 5
                                        end
                                        i32.const 1
                                        i32.add
                                        i32.store offset=64
                                        local.get 6
                                        local.get 6
                                        i32.load offset=60
                                        local.tee 5
                                        local.get 6
                                        i32.load offset=52
                                        i32.add
                                        i32.store offset=60
                                        local.get 5
                                        i32.eqz
                                        br_if 1 (;@17;)
                                        local.get 5
                                        local.get 77
                                        i64.store offset=24 align=1
                                        local.get 5
                                        local.get 63
                                        v128.store offset=8 align=1
                                        local.get 5
                                        local.get 76
                                        i64.const 32
                                        i64.shr_u
                                        i64.store32 offset=4 align=1
                                        local.get 5
                                        local.get 76
                                        i64.store32 align=1
                                        local.get 5
                                        local.get 6
                                        i64.load offset=76 align=4
                                        i64.store offset=32 align=1
                                        block (result i32)  ;; label = @19
                                          local.get 5
                                          i32.const 40
                                          i32.add
                                          local.get 6
                                          i32.load8_u offset=108
                                          i32.const 1
                                          i32.ne
                                          br_if 0 (;@19;)
                                          drop
                                          local.get 5
                                          local.get 6
                                          i32.load offset=88
                                          i32.store offset=40 align=1
                                          local.get 5
                                          i32.const 44
                                          i32.add
                                          local.get 6
                                          i32.load8_u offset=104
                                          i32.const 1
                                          i32.ne
                                          br_if 0 (;@19;)
                                          drop
                                          local.get 5
                                          local.get 6
                                          i32.load offset=92
                                          i32.store offset=44 align=1
                                          local.get 5
                                          local.get 6
                                          i32.load offset=96
                                          i32.store offset=48 align=1
                                          local.get 5
                                          local.get 6
                                          i32.load offset=100
                                          i32.store offset=52 align=1
                                          local.get 5
                                          i32.const 56
                                          i32.add
                                        end
                                        local.set 5
                                        local.get 6
                                        i32.load8_u
                                        i32.const 32
                                        i32.and
                                        i32.eqz
                                        br_if 1 (;@17;)
                                      end
                                      local.get 5
                                      i32.const 0
                                      i32.store align=1
                                    end
                                    br 3 (;@13;)
                                  end
                                  local.get 7
                                  local.get 29
                                  i32.reinterpret_f32
                                  i64.extend_i32_u
                                  local.get 31
                                  i32.reinterpret_f32
                                  i64.extend_i32_u
                                  i64.const 32
                                  i64.shl
                                  i64.or
                                  local.tee 76
                                  i64.store offset=232
                                  local.get 7
                                  local.get 33
                                  i32.reinterpret_f32
                                  i64.extend_i32_u
                                  local.get 34
                                  i32.reinterpret_f32
                                  i64.extend_i32_u
                                  i64.const 32
                                  i64.shl
                                  i64.or
                                  local.tee 77
                                  i64.store offset=240
                                  local.get 7
                                  local.get 30
                                  i32.reinterpret_f32
                                  i64.extend_i32_u
                                  local.get 32
                                  i32.reinterpret_f32
                                  i64.extend_i32_u
                                  i64.const 32
                                  i64.shl
                                  i64.or
                                  local.tee 78
                                  i64.store offset=224
                                  local.get 7
                                  local.get 77
                                  i64.store offset=72
                                  local.get 7
                                  local.get 76
                                  i64.store offset=64
                                  local.get 7
                                  local.get 78
                                  i64.store offset=56
                                  local.get 7
                                  i32.const 80
                                  i32.add
                                  local.set 6
                                  local.get 27
                                  local.get 7
                                  i32.const -64
                                  i32.sub
                                  i64.load
                                  local.tee 76
                                  i32.wrap_i64
                                  f32.reinterpret_i32
                                  f32.mul
                                  local.set 31
                                  local.get 27
                                  local.get 76
                                  i64.const 32
                                  i64.shr_u
                                  i32.wrap_i64
                                  f32.reinterpret_i32
                                  f32.mul
                                  local.set 30
                                  local.get 7
                                  i64.load offset=56
                                  local.tee 76
                                  i64.const 32
                                  i64.shr_u
                                  i32.wrap_i64
                                  local.tee 9
                                  f32.reinterpret_i32
                                  local.set 33
                                  local.get 7
                                  f32.load offset=76
                                  local.set 32
                                  local.get 7
                                  f32.load offset=72
                                  local.set 28
                                  local.get 76
                                  i32.wrap_i64
                                  local.tee 10
                                  f32.reinterpret_i32
                                  local.set 34
                                  f32.const 0x1p+0 (;=1;)
                                  local.set 29
                                  local.get 5
                                  i32.const 2
                                  i32.ge_s
                                  if  ;; label = @16
                                    v128.const i32x4 0x00000000 0x3f800000 0x00000000 0x00000000
                                    local.get 33
                                    f32x4.replace_lane 0
                                    local.set 68
                                    v128.const i32x4 0x00000000 0x3f800000 0x00000000 0x00000000
                                    local.get 32
                                    f32x4.replace_lane 0
                                    local.set 63
                                    local.get 6
                                    i32.const 44
                                    i32.add
                                    local.set 12
                                    local.get 30
                                    f32x4.splat
                                    local.get 27
                                    f32x4.replace_lane 1
                                    local.set 65
                                    loop  ;; label = @17
                                      local.get 63
                                      local.tee 64
                                      local.get 65
                                      local.get 63
                                      f32x4.sub
                                      f32.const 0x1p+0 (;=1;)
                                      local.get 5
                                      local.tee 8
                                      f32.convert_i32_u
                                      f32.div
                                      local.tee 30
                                      f32x4.splat
                                      local.tee 63
                                      f32x4.mul
                                      f32x4.add
                                      local.tee 66
                                      local.get 63
                                      local.get 65
                                      local.get 63
                                      local.get 68
                                      local.get 65
                                      f32x4.sub
                                      f32x4.mul
                                      f32x4.add
                                      local.tee 65
                                      local.get 66
                                      f32x4.sub
                                      f32x4.mul
                                      f32x4.add
                                      local.tee 63
                                      f32x4.extract_lane 0
                                      local.tee 32
                                      local.get 63
                                      f32x4.extract_lane 1
                                      local.tee 29
                                      f32.div
                                      local.set 35
                                      local.get 28
                                      local.tee 27
                                      local.get 31
                                      local.get 27
                                      f32.sub
                                      local.get 30
                                      f32.mul
                                      f32.add
                                      local.tee 36
                                      local.get 30
                                      local.get 31
                                      local.get 30
                                      local.get 34
                                      local.get 31
                                      f32.sub
                                      f32.mul
                                      f32.add
                                      local.tee 31
                                      local.get 36
                                      f32.sub
                                      f32.mul
                                      f32.add
                                      local.tee 28
                                      local.get 29
                                      f32.div
                                      local.set 37
                                      local.get 66
                                      f32x4.extract_lane 0
                                      local.get 66
                                      f32x4.extract_lane 1
                                      local.tee 38
                                      f32.div
                                      local.set 30
                                      local.get 64
                                      f32x4.extract_lane 0
                                      local.get 64
                                      f32x4.extract_lane 1
                                      local.tee 39
                                      f32.div
                                      local.set 48
                                      block  ;; label = @18
                                        block  ;; label = @19
                                          local.get 27
                                          local.get 39
                                          f32.div
                                          local.tee 50
                                          local.get 36
                                          local.get 38
                                          f32.div
                                          local.tee 27
                                          f32.ne
                                          br_if 0 (;@19;)
                                          local.get 27
                                          local.get 37
                                          f32.ne
                                          br_if 0 (;@19;)
                                          local.get 30
                                          local.get 48
                                          f32.ne
                                          br_if 0 (;@19;)
                                          local.get 30
                                          local.get 35
                                          f32.eq
                                          br_if 1 (;@18;)
                                        end
                                        local.get 6
                                        f32.load offset=28
                                        local.tee 36
                                        local.get 6
                                        i32.load offset=40
                                        local.tee 5
                                        f32.load
                                        f32.gt
                                        if  ;; label = @19
                                          local.get 5
                                          local.get 36
                                          f32.store
                                        end
                                        local.get 6
                                        f32.load offset=32
                                        local.tee 36
                                        local.get 5
                                        f32.load offset=4
                                        f32.gt
                                        if  ;; label = @19
                                          local.get 5
                                          local.get 36
                                          f32.store offset=4
                                        end
                                        local.get 6
                                        i32.load offset=36
                                        local.tee 15
                                        local.get 5
                                        i32.load offset=8
                                        i32.gt_s
                                        if  ;; label = @19
                                          local.get 5
                                          local.get 15
                                          i32.store offset=8
                                        end
                                        local.get 6
                                        local.get 6
                                        i32.load offset=64
                                        local.tee 5
                                        local.get 6
                                        i32.load offset=68
                                        i32.ge_s
                                        if (result i32)  ;; label = @19
                                          local.get 12
                                          call $fn_306
                                          i32.eqz
                                          br_if 1 (;@18;)
                                          local.get 6
                                          i32.load offset=64
                                        else
                                          local.get 5
                                        end
                                        i32.const 1
                                        i32.add
                                        i32.store offset=64
                                        local.get 6
                                        local.get 6
                                        i32.load offset=60
                                        local.tee 5
                                        local.get 6
                                        i32.load offset=52
                                        i32.add
                                        i32.store offset=60
                                        local.get 5
                                        i32.eqz
                                        br_if 0 (;@18;)
                                        local.get 5
                                        i32.const 2139095040
                                        i32.store offset=28 align=1
                                        local.get 5
                                        local.get 38
                                        local.get 39
                                        local.get 29
                                        f32.mul
                                        f32.sqrt
                                        f32.div
                                        f32.store offset=24 align=1
                                        local.get 5
                                        local.get 35
                                        f32.store offset=20 align=1
                                        local.get 5
                                        local.get 37
                                        f32.store offset=16 align=1
                                        local.get 5
                                        local.get 30
                                        f32.store offset=12 align=1
                                        local.get 5
                                        local.get 27
                                        f32.store offset=8 align=1
                                        local.get 5
                                        local.get 48
                                        f32.store offset=4 align=1
                                        local.get 5
                                        local.get 50
                                        f32.store align=1
                                        local.get 5
                                        local.get 6
                                        i64.load offset=76 align=4
                                        i64.store offset=32 align=1
                                        block (result i32)  ;; label = @19
                                          local.get 5
                                          i32.const 40
                                          i32.add
                                          local.get 6
                                          i32.load8_u offset=108
                                          i32.const 1
                                          i32.ne
                                          br_if 0 (;@19;)
                                          drop
                                          local.get 5
                                          local.get 6
                                          i32.load offset=88
                                          i32.store offset=40 align=1
                                          local.get 5
                                          i32.const 44
                                          i32.add
                                          local.get 6
                                          i32.load8_u offset=104
                                          i32.const 1
                                          i32.ne
                                          br_if 0 (;@19;)
                                          drop
                                          local.get 5
                                          local.get 6
                                          i32.load offset=92
                                          i32.store offset=44 align=1
                                          local.get 5
                                          local.get 6
                                          i32.load offset=96
                                          i32.store offset=48 align=1
                                          local.get 5
                                          local.get 6
                                          i32.load offset=100
                                          i32.store offset=52 align=1
                                          local.get 5
                                          i32.const 56
                                          i32.add
                                        end
                                        local.get 6
                                        i32.load8_u
                                        i32.const 32
                                        i32.and
                                        i32.eqz
                                        br_if 0 (;@18;)
                                        i32.const 1065353216
                                        i32.store align=1
                                      end
                                      local.get 8
                                      i32.const 1
                                      i32.sub
                                      local.set 5
                                      local.get 8
                                      i32.const 2
                                      i32.gt_s
                                      br_if 0 (;@17;)
                                    end
                                    local.get 65
                                    f32x4.extract_lane 0
                                    local.set 30
                                    local.get 65
                                    f32x4.extract_lane 1
                                    local.set 27
                                  end
                                  local.get 30
                                  local.get 27
                                  f32.div
                                  local.set 30
                                  local.get 32
                                  local.get 29
                                  f32.div
                                  local.set 32
                                  local.get 28
                                  local.get 29
                                  f32.div
                                  local.set 28
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      local.get 31
                                      local.get 27
                                      f32.div
                                      local.tee 31
                                      local.get 34
                                      f32.ne
                                      br_if 0 (;@17;)
                                      local.get 28
                                      local.get 31
                                      f32.ne
                                      br_if 0 (;@17;)
                                      local.get 30
                                      local.get 33
                                      f32.ne
                                      br_if 0 (;@17;)
                                      local.get 30
                                      local.get 32
                                      f32.eq
                                      br_if 1 (;@16;)
                                    end
                                    local.get 6
                                    f32.load offset=28
                                    local.tee 33
                                    local.get 6
                                    i32.load offset=40
                                    local.tee 5
                                    f32.load
                                    f32.gt
                                    if  ;; label = @17
                                      local.get 5
                                      local.get 33
                                      f32.store
                                    end
                                    local.get 6
                                    f32.load offset=32
                                    local.tee 33
                                    local.get 5
                                    f32.load offset=4
                                    f32.gt
                                    if  ;; label = @17
                                      local.get 5
                                      local.get 33
                                      f32.store offset=4
                                    end
                                    local.get 6
                                    i32.load offset=36
                                    local.tee 8
                                    local.get 5
                                    i32.load offset=8
                                    i32.gt_s
                                    if  ;; label = @17
                                      local.get 5
                                      local.get 8
                                      i32.store offset=8
                                    end
                                    local.get 6
                                    local.get 6
                                    i32.load offset=64
                                    local.tee 5
                                    local.get 6
                                    i32.load offset=68
                                    i32.ge_s
                                    if (result i32)  ;; label = @17
                                      local.get 6
                                      i32.const 44
                                      i32.add
                                      call $fn_306
                                      i32.eqz
                                      br_if 1 (;@16;)
                                      local.get 6
                                      i32.load offset=64
                                    else
                                      local.get 5
                                    end
                                    i32.const 1
                                    i32.add
                                    i32.store offset=64
                                    local.get 6
                                    local.get 6
                                    i32.load offset=60
                                    local.tee 5
                                    local.get 6
                                    i32.load offset=52
                                    i32.add
                                    i32.store offset=60
                                    local.get 5
                                    i32.eqz
                                    br_if 0 (;@16;)
                                    local.get 5
                                    i32.const 2139095040
                                    i32.store offset=28 align=1
                                    local.get 5
                                    local.get 27
                                    local.get 29
                                    f32.sqrt
                                    f32.div
                                    f32.store offset=24 align=1
                                    local.get 5
                                    local.get 9
                                    i32.store offset=20 align=1
                                    local.get 5
                                    local.get 10
                                    i32.store offset=16 align=1
                                    local.get 5
                                    local.get 30
                                    f32.store offset=12 align=1
                                    local.get 5
                                    local.get 31
                                    f32.store offset=8 align=1
                                    local.get 5
                                    local.get 32
                                    f32.store offset=4 align=1
                                    local.get 5
                                    local.get 28
                                    f32.store align=1
                                    local.get 5
                                    local.get 6
                                    i64.load offset=76 align=4
                                    i64.store offset=32 align=1
                                    block (result i32)  ;; label = @17
                                      local.get 5
                                      i32.const 40
                                      i32.add
                                      local.get 6
                                      i32.load8_u offset=108
                                      i32.const 1
                                      i32.ne
                                      br_if 0 (;@17;)
                                      drop
                                      local.get 5
                                      local.get 6
                                      i32.load offset=88
                                      i32.store offset=40 align=1
                                      local.get 5
                                      i32.const 44
                                      i32.add
                                      local.get 6
                                      i32.load8_u offset=104
                                      i32.const 1
                                      i32.ne
                                      br_if 0 (;@17;)
                                      drop
                                      local.get 5
                                      local.get 6
                                      i32.load offset=92
                                      i32.store offset=44 align=1
                                      local.get 5
                                      local.get 6
                                      i32.load offset=96
                                      i32.store offset=48 align=1
                                      local.get 5
                                      local.get 6
                                      i32.load offset=100
                                      i32.store offset=52 align=1
                                      local.get 5
                                      i32.const 56
                                      i32.add
                                    end
                                    local.get 6
                                    i32.load8_u
                                    i32.const 32
                                    i32.and
                                    i32.eqz
                                    br_if 0 (;@16;)
                                    i32.const 1065353216
                                    i32.store align=1
                                  end
                                  br 2 (;@13;)
                                end
                                local.get 7
                                local.get 27
                                i32.reinterpret_f32
                                i64.extend_i32_u
                                local.get 29
                                i32.reinterpret_f32
                                i64.extend_i32_u
                                i64.const 32
                                i64.shl
                                i64.or
                                local.tee 77
                                i64.store offset=232
                                local.get 7
                                local.get 32
                                i32.reinterpret_f32
                                i64.extend_i32_u
                                local.get 33
                                i32.reinterpret_f32
                                i64.extend_i32_u
                                i64.const 32
                                i64.shl
                                i64.or
                                local.tee 78
                                i64.store offset=240
                                local.get 7
                                local.get 28
                                i32.reinterpret_f32
                                i64.extend_i32_u
                                local.get 31
                                i32.reinterpret_f32
                                i64.extend_i32_u
                                i64.const 32
                                i64.shl
                                i64.or
                                local.tee 79
                                i64.store offset=224
                                local.get 7
                                local.get 76
                                i64.store offset=216
                                local.get 7
                                local.get 78
                                i64.store offset=24
                                local.get 7
                                local.get 77
                                i64.store offset=16
                                local.get 7
                                local.get 79
                                i64.store offset=8
                                local.get 7
                                local.get 76
                                i64.store
                                local.get 7
                                i32.const 80
                                i32.add
                                local.set 6
                                local.get 5
                                i32.const 3
                                i32.ge_s
                                if  ;; label = @15
                                  local.get 6
                                  i32.const 44
                                  i32.add
                                  local.set 9
                                  local.get 7
                                  i64.load
                                  local.tee 76
                                  i64.const 32
                                  i64.shr_u
                                  i32.wrap_i64
                                  f32.reinterpret_i32
                                  local.set 39
                                  local.get 76
                                  i32.wrap_i64
                                  f32.reinterpret_i32
                                  local.set 48
                                  loop  ;; label = @16
                                    f32.const 0x1p+1 (;=2;)
                                    local.get 5
                                    local.tee 8
                                    f32.convert_i32_u
                                    local.tee 28
                                    f32.div
                                    local.tee 27
                                    local.get 7
                                    i64.load offset=16
                                    local.tee 76
                                    i32.wrap_i64
                                    f32.reinterpret_i32
                                    local.tee 29
                                    local.get 7
                                    i64.load offset=24
                                    local.tee 77
                                    i32.wrap_i64
                                    local.tee 10
                                    f32.reinterpret_i32
                                    local.tee 34
                                    f32.sub
                                    local.tee 32
                                    f32.mul
                                    local.get 34
                                    f32.add
                                    local.tee 33
                                    local.get 27
                                    local.get 27
                                    local.get 7
                                    i64.load offset=8
                                    local.tee 78
                                    i32.wrap_i64
                                    f32.reinterpret_i32
                                    local.tee 31
                                    local.get 29
                                    f32.sub
                                    local.tee 36
                                    f32.mul
                                    local.get 29
                                    f32.add
                                    local.tee 30
                                    local.get 33
                                    f32.sub
                                    f32.mul
                                    f32.add
                                    local.tee 37
                                    f32.const 0x1p+0 (;=1;)
                                    local.get 28
                                    f32.div
                                    local.tee 28
                                    local.get 30
                                    local.get 27
                                    local.get 27
                                    local.get 48
                                    local.get 31
                                    f32.sub
                                    local.tee 33
                                    f32.mul
                                    local.get 31
                                    f32.add
                                    local.tee 50
                                    local.get 30
                                    f32.sub
                                    f32.mul
                                    f32.add
                                    local.tee 53
                                    local.get 37
                                    f32.sub
                                    local.tee 54
                                    f32.mul
                                    f32.add
                                    local.set 35
                                    local.get 27
                                    local.get 28
                                    local.get 36
                                    f32.mul
                                    local.get 29
                                    f32.add
                                    local.tee 29
                                    local.get 28
                                    local.get 28
                                    local.get 33
                                    f32.mul
                                    local.get 31
                                    f32.add
                                    local.get 29
                                    f32.sub
                                    f32.mul
                                    f32.add
                                    local.get 28
                                    local.get 32
                                    f32.mul
                                    local.get 34
                                    f32.add
                                    local.tee 30
                                    local.get 28
                                    local.get 29
                                    local.get 30
                                    f32.sub
                                    f32.mul
                                    f32.add
                                    local.tee 29
                                    f32.sub
                                    local.tee 55
                                    f32.mul
                                    local.set 56
                                    local.get 28
                                    local.get 27
                                    local.get 78
                                    i64.const 32
                                    i64.shr_u
                                    i32.wrap_i64
                                    f32.reinterpret_i32
                                    local.tee 31
                                    local.get 76
                                    i64.const 32
                                    i64.shr_u
                                    i32.wrap_i64
                                    f32.reinterpret_i32
                                    local.tee 32
                                    f32.sub
                                    local.tee 57
                                    f32.mul
                                    local.get 32
                                    f32.add
                                    local.tee 33
                                    local.get 27
                                    local.get 27
                                    local.get 39
                                    local.get 31
                                    f32.sub
                                    local.tee 51
                                    f32.mul
                                    local.get 31
                                    f32.add
                                    local.tee 58
                                    local.get 33
                                    f32.sub
                                    f32.mul
                                    f32.add
                                    local.tee 59
                                    local.get 27
                                    local.get 32
                                    local.get 77
                                    i64.const 32
                                    i64.shr_u
                                    i32.wrap_i64
                                    local.tee 12
                                    f32.reinterpret_i32
                                    local.tee 36
                                    f32.sub
                                    local.tee 60
                                    f32.mul
                                    local.get 36
                                    f32.add
                                    local.tee 38
                                    local.get 27
                                    local.get 33
                                    local.get 38
                                    f32.sub
                                    f32.mul
                                    f32.add
                                    local.tee 38
                                    f32.sub
                                    local.tee 61
                                    f32.mul
                                    local.set 62
                                    local.get 27
                                    local.get 28
                                    local.get 57
                                    f32.mul
                                    local.get 32
                                    f32.add
                                    local.tee 33
                                    local.get 28
                                    local.get 28
                                    local.get 51
                                    f32.mul
                                    local.get 31
                                    f32.add
                                    local.get 33
                                    f32.sub
                                    f32.mul
                                    f32.add
                                    local.get 28
                                    local.get 60
                                    f32.mul
                                    local.get 36
                                    f32.add
                                    local.tee 32
                                    local.get 28
                                    local.get 33
                                    local.get 32
                                    f32.sub
                                    f32.mul
                                    f32.add
                                    local.tee 31
                                    f32.sub
                                    local.tee 57
                                    f32.mul
                                    local.set 51
                                    local.get 29
                                    local.get 28
                                    local.get 55
                                    f32.mul
                                    f32.add
                                    local.set 33
                                    local.get 37
                                    local.get 27
                                    local.get 54
                                    f32.mul
                                    f32.add
                                    local.set 37
                                    local.get 31
                                    local.get 28
                                    local.get 57
                                    f32.mul
                                    f32.add
                                    local.set 28
                                    local.get 27
                                    local.get 61
                                    f32.mul
                                    local.set 27
                                    block  ;; label = @17
                                      block  ;; label = @18
                                        local.get 30
                                        local.get 34
                                        f32.ne
                                        br_if 0 (;@18;)
                                        local.get 29
                                        local.get 30
                                        f32.ne
                                        br_if 0 (;@18;)
                                        local.get 29
                                        local.get 33
                                        f32.ne
                                        br_if 0 (;@18;)
                                        local.get 32
                                        local.get 36
                                        f32.ne
                                        br_if 0 (;@18;)
                                        local.get 31
                                        local.get 32
                                        f32.ne
                                        br_if 0 (;@18;)
                                        local.get 28
                                        local.get 31
                                        f32.eq
                                        br_if 1 (;@17;)
                                      end
                                      local.get 6
                                      f32.load offset=28
                                      local.tee 34
                                      local.get 6
                                      i32.load offset=40
                                      local.tee 5
                                      f32.load
                                      f32.gt
                                      if  ;; label = @18
                                        local.get 5
                                        local.get 34
                                        f32.store
                                      end
                                      local.get 6
                                      f32.load offset=32
                                      local.tee 34
                                      local.get 5
                                      f32.load offset=4
                                      f32.gt
                                      if  ;; label = @18
                                        local.get 5
                                        local.get 34
                                        f32.store offset=4
                                      end
                                      local.get 6
                                      i32.load offset=36
                                      local.tee 15
                                      local.get 5
                                      i32.load offset=8
                                      i32.gt_s
                                      if  ;; label = @18
                                        local.get 5
                                        local.get 15
                                        i32.store offset=8
                                      end
                                      local.get 6
                                      local.get 6
                                      i32.load offset=64
                                      local.tee 5
                                      local.get 6
                                      i32.load offset=68
                                      i32.ge_s
                                      if (result i32)  ;; label = @18
                                        local.get 9
                                        call $fn_306
                                        i32.eqz
                                        br_if 1 (;@17;)
                                        local.get 6
                                        i32.load offset=64
                                      else
                                        local.get 5
                                      end
                                      i32.const 1
                                      i32.add
                                      i32.store offset=64
                                      local.get 6
                                      local.get 6
                                      i32.load offset=60
                                      local.tee 5
                                      local.get 6
                                      i32.load offset=52
                                      i32.add
                                      i32.store offset=60
                                      local.get 5
                                      i32.eqz
                                      br_if 0 (;@17;)
                                      local.get 5
                                      local.get 31
                                      f32.store offset=20 align=1
                                      local.get 5
                                      local.get 29
                                      f32.store offset=16 align=1
                                      local.get 5
                                      local.get 32
                                      f32.store offset=12 align=1
                                      local.get 5
                                      local.get 30
                                      f32.store offset=8 align=1
                                      local.get 5
                                      local.get 12
                                      i32.store offset=4 align=1
                                      local.get 5
                                      local.get 10
                                      i32.store align=1
                                      local.get 5
                                      local.get 33
                                      i32.reinterpret_f32
                                      i64.extend_i32_u
                                      local.get 28
                                      i32.reinterpret_f32
                                      i64.extend_i32_u
                                      i64.const 32
                                      i64.shl
                                      i64.or
                                      i64.store offset=24 align=1
                                      local.get 5
                                      local.get 6
                                      i64.load offset=76 align=4
                                      i64.store offset=32 align=1
                                      block (result i32)  ;; label = @18
                                        local.get 5
                                        i32.const 40
                                        i32.add
                                        local.get 6
                                        i32.load8_u offset=108
                                        i32.const 1
                                        i32.ne
                                        br_if 0 (;@18;)
                                        drop
                                        local.get 5
                                        local.get 6
                                        i32.load offset=88
                                        i32.store offset=40 align=1
                                        local.get 5
                                        i32.const 44
                                        i32.add
                                        local.get 6
                                        i32.load8_u offset=104
                                        i32.const 1
                                        i32.ne
                                        br_if 0 (;@18;)
                                        drop
                                        local.get 5
                                        local.get 6
                                        i32.load offset=92
                                        i32.store offset=44 align=1
                                        local.get 5
                                        local.get 6
                                        i32.load offset=96
                                        i32.store offset=48 align=1
                                        local.get 5
                                        local.get 6
                                        i32.load offset=100
                                        i32.store offset=52 align=1
                                        local.get 5
                                        i32.const 56
                                        i32.add
                                      end
                                      local.get 6
                                      i32.load8_u
                                      i32.const 32
                                      i32.and
                                      i32.eqz
                                      br_if 0 (;@17;)
                                      i32.const 0
                                      i32.store align=1
                                    end
                                    local.get 38
                                    local.get 27
                                    f32.add
                                    local.set 27
                                    local.get 29
                                    local.get 56
                                    f32.add
                                    local.set 29
                                    local.get 38
                                    local.get 62
                                    f32.add
                                    local.set 30
                                    local.get 31
                                    local.get 51
                                    f32.add
                                    local.set 31
                                    block  ;; label = @17
                                      block  ;; label = @18
                                        local.get 35
                                        local.get 37
                                        f32.ne
                                        br_if 0 (;@18;)
                                        local.get 29
                                        local.get 35
                                        f32.ne
                                        br_if 0 (;@18;)
                                        local.get 29
                                        local.get 33
                                        f32.ne
                                        br_if 0 (;@18;)
                                        local.get 27
                                        local.get 30
                                        f32.ne
                                        br_if 0 (;@18;)
                                        local.get 30
                                        local.get 31
                                        f32.ne
                                        br_if 0 (;@18;)
                                        local.get 28
                                        local.get 31
                                        f32.eq
                                        br_if 1 (;@17;)
                                      end
                                      local.get 6
                                      f32.load offset=28
                                      local.tee 32
                                      local.get 6
                                      i32.load offset=40
                                      local.tee 5
                                      f32.load
                                      f32.gt
                                      if  ;; label = @18
                                        local.get 5
                                        local.get 32
                                        f32.store
                                      end
                                      local.get 6
                                      f32.load offset=32
                                      local.tee 32
                                      local.get 5
                                      f32.load offset=4
                                      f32.gt
                                      if  ;; label = @18
                                        local.get 5
                                        local.get 32
                                        f32.store offset=4
                                      end
                                      local.get 6
                                      i32.load offset=36
                                      local.tee 10
                                      local.get 5
                                      i32.load offset=8
                                      i32.gt_s
                                      if  ;; label = @18
                                        local.get 5
                                        local.get 10
                                        i32.store offset=8
                                      end
                                      local.get 6
                                      local.get 6
                                      i32.load offset=64
                                      local.tee 5
                                      local.get 6
                                      i32.load offset=68
                                      i32.ge_s
                                      if (result i32)  ;; label = @18
                                        local.get 9
                                        call $fn_306
                                        i32.eqz
                                        br_if 1 (;@17;)
                                        local.get 6
                                        i32.load offset=64
                                      else
                                        local.get 5
                                      end
                                      i32.const 1
                                      i32.add
                                      i32.store offset=64
                                      local.get 6
                                      local.get 6
                                      i32.load offset=60
                                      local.tee 5
                                      local.get 6
                                      i32.load offset=52
                                      i32.add
                                      i32.store offset=60
                                      local.get 5
                                      i32.eqz
                                      br_if 0 (;@17;)
                                      local.get 5
                                      local.get 30
                                      f32.store offset=20 align=1
                                      local.get 5
                                      local.get 35
                                      f32.store offset=16 align=1
                                      local.get 5
                                      local.get 31
                                      f32.store offset=12 align=1
                                      local.get 5
                                      local.get 29
                                      f32.store offset=8 align=1
                                      local.get 5
                                      local.get 28
                                      f32.store offset=4 align=1
                                      local.get 5
                                      local.get 33
                                      f32.store align=1
                                      local.get 5
                                      local.get 37
                                      i32.reinterpret_f32
                                      i64.extend_i32_u
                                      local.get 27
                                      i32.reinterpret_f32
                                      i64.extend_i32_u
                                      i64.const 32
                                      i64.shl
                                      i64.or
                                      i64.store offset=24 align=1
                                      local.get 5
                                      local.get 6
                                      i64.load offset=76 align=4
                                      i64.store offset=32 align=1
                                      block (result i32)  ;; label = @18
                                        local.get 5
                                        i32.const 40
                                        i32.add
                                        local.get 6
                                        i32.load8_u offset=108
                                        i32.const 1
                                        i32.ne
                                        br_if 0 (;@18;)
                                        drop
                                        local.get 5
                                        local.get 6
                                        i32.load offset=88
                                        i32.store offset=40 align=1
                                        local.get 5
                                        i32.const 44
                                        i32.add
                                        local.get 6
                                        i32.load8_u offset=104
                                        i32.const 1
                                        i32.ne
                                        br_if 0 (;@18;)
                                        drop
                                        local.get 5
                                        local.get 6
                                        i32.load offset=92
                                        i32.store offset=44 align=1
                                        local.get 5
                                        local.get 6
                                        i32.load offset=96
                                        i32.store offset=48 align=1
                                        local.get 5
                                        local.get 6
                                        i32.load offset=100
                                        i32.store offset=52 align=1
                                        local.get 5
                                        i32.const 56
                                        i32.add
                                      end
                                      local.get 6
                                      i32.load8_u
                                      i32.const 32
                                      i32.and
                                      i32.eqz
                                      br_if 0 (;@17;)
                                      i32.const 0
                                      i32.store align=1
                                    end
                                    local.get 7
                                    local.get 27
                                    f32.store offset=28
                                    local.get 7
                                    local.get 37
                                    f32.store offset=24
                                    local.get 7
                                    local.get 59
                                    f32.store offset=20
                                    local.get 7
                                    local.get 53
                                    f32.store offset=16
                                    local.get 7
                                    local.get 58
                                    f32.store offset=12
                                    local.get 7
                                    local.get 50
                                    f32.store offset=8
                                    local.get 8
                                    i32.const 2
                                    i32.sub
                                    local.set 5
                                    local.get 8
                                    i32.const 4
                                    i32.gt_s
                                    br_if 0 (;@16;)
                                  end
                                end
                                block  ;; label = @15
                                  block  ;; label = @16
                                    local.get 5
                                    i32.const 2
                                    i32.eq
                                    if  ;; label = @17
                                      local.get 7
                                      f32.load offset=28
                                      local.get 7
                                      f32.load offset=20
                                      local.tee 27
                                      f32.add
                                      f32.const 0x1p-1 (;=0.5;)
                                      f32.mul
                                      local.tee 29
                                      local.get 27
                                      local.get 7
                                      f32.load offset=12
                                      local.tee 27
                                      f32.add
                                      f32.const 0x1p-1 (;=0.5;)
                                      f32.mul
                                      local.tee 28
                                      f32.add
                                      f32.const 0x1p-1 (;=0.5;)
                                      f32.mul
                                      local.tee 31
                                      local.get 28
                                      local.get 27
                                      local.get 7
                                      f32.load offset=4
                                      f32.add
                                      f32.const 0x1p-1 (;=0.5;)
                                      f32.mul
                                      local.tee 30
                                      f32.add
                                      f32.const 0x1p-1 (;=0.5;)
                                      f32.mul
                                      local.tee 32
                                      f32.add
                                      f32.const 0x1p-1 (;=0.5;)
                                      f32.mul
                                      local.set 27
                                      local.get 7
                                      f32.load offset=24
                                      local.get 7
                                      f32.load offset=16
                                      local.tee 28
                                      f32.add
                                      f32.const 0x1p-1 (;=0.5;)
                                      f32.mul
                                      local.tee 33
                                      local.get 28
                                      local.get 7
                                      f32.load offset=8
                                      local.tee 28
                                      f32.add
                                      f32.const 0x1p-1 (;=0.5;)
                                      f32.mul
                                      local.tee 35
                                      f32.add
                                      f32.const 0x1p-1 (;=0.5;)
                                      f32.mul
                                      local.tee 34
                                      local.get 35
                                      local.get 28
                                      local.get 7
                                      f32.load
                                      f32.add
                                      f32.const 0x1p-1 (;=0.5;)
                                      f32.mul
                                      local.tee 35
                                      f32.add
                                      f32.const 0x1p-1 (;=0.5;)
                                      f32.mul
                                      local.tee 36
                                      f32.add
                                      f32.const 0x1p-1 (;=0.5;)
                                      f32.mul
                                      local.set 28
                                      local.get 7
                                      i64.load offset=24
                                      local.tee 76
                                      i64.const 32
                                      i64.shr_u
                                      i32.wrap_i64
                                      local.set 8
                                      local.get 76
                                      i32.wrap_i64
                                      local.set 9
                                      block  ;; label = @18
                                        block  ;; label = @19
                                          local.get 33
                                          local.get 34
                                          f32.ne
                                          br_if 0 (;@19;)
                                          local.get 33
                                          local.get 9
                                          f32.reinterpret_i32
                                          f32.ne
                                          br_if 0 (;@19;)
                                          local.get 28
                                          local.get 34
                                          f32.ne
                                          br_if 0 (;@19;)
                                          local.get 29
                                          local.get 31
                                          f32.ne
                                          br_if 0 (;@19;)
                                          local.get 29
                                          local.get 8
                                          f32.reinterpret_i32
                                          f32.ne
                                          br_if 0 (;@19;)
                                          local.get 27
                                          local.get 31
                                          f32.eq
                                          br_if 1 (;@18;)
                                        end
                                        local.get 6
                                        f32.load offset=28
                                        local.tee 37
                                        local.get 6
                                        i32.load offset=40
                                        local.tee 5
                                        f32.load
                                        f32.gt
                                        if  ;; label = @19
                                          local.get 5
                                          local.get 37
                                          f32.store
                                        end
                                        local.get 6
                                        f32.load offset=32
                                        local.tee 37
                                        local.get 5
                                        f32.load offset=4
                                        f32.gt
                                        if  ;; label = @19
                                          local.get 5
                                          local.get 37
                                          f32.store offset=4
                                        end
                                        local.get 6
                                        i32.load offset=36
                                        local.tee 10
                                        local.get 5
                                        i32.load offset=8
                                        i32.gt_s
                                        if  ;; label = @19
                                          local.get 5
                                          local.get 10
                                          i32.store offset=8
                                        end
                                        local.get 6
                                        local.get 6
                                        i32.load offset=64
                                        local.tee 5
                                        local.get 6
                                        i32.load offset=68
                                        i32.ge_s
                                        if (result i32)  ;; label = @19
                                          local.get 6
                                          i32.const 44
                                          i32.add
                                          call $fn_306
                                          i32.eqz
                                          br_if 1 (;@18;)
                                          local.get 6
                                          i32.load offset=64
                                        else
                                          local.get 5
                                        end
                                        i32.const 1
                                        i32.add
                                        i32.store offset=64
                                        local.get 6
                                        local.get 6
                                        i32.load offset=60
                                        local.tee 5
                                        local.get 6
                                        i32.load offset=52
                                        i32.add
                                        i32.store offset=60
                                        local.get 5
                                        i32.eqz
                                        br_if 0 (;@18;)
                                        local.get 5
                                        local.get 31
                                        f32.store offset=20 align=1
                                        local.get 5
                                        local.get 34
                                        f32.store offset=16 align=1
                                        local.get 5
                                        local.get 29
                                        f32.store offset=12 align=1
                                        local.get 5
                                        local.get 33
                                        f32.store offset=8 align=1
                                        local.get 5
                                        local.get 8
                                        i32.store offset=4 align=1
                                        local.get 5
                                        local.get 9
                                        i32.store align=1
                                        local.get 5
                                        local.get 28
                                        i32.reinterpret_f32
                                        i64.extend_i32_u
                                        local.get 27
                                        i32.reinterpret_f32
                                        i64.extend_i32_u
                                        i64.const 32
                                        i64.shl
                                        i64.or
                                        i64.store offset=24 align=1
                                        local.get 5
                                        local.get 6
                                        i64.load offset=76 align=4
                                        i64.store offset=32 align=1
                                        block (result i32)  ;; label = @19
                                          local.get 5
                                          i32.const 40
                                          i32.add
                                          local.get 6
                                          i32.load8_u offset=108
                                          i32.const 1
                                          i32.ne
                                          br_if 0 (;@19;)
                                          drop
                                          local.get 5
                                          local.get 6
                                          i32.load offset=88
                                          i32.store offset=40 align=1
                                          local.get 5
                                          i32.const 44
                                          i32.add
                                          local.get 6
                                          i32.load8_u offset=104
                                          i32.const 1
                                          i32.ne
                                          br_if 0 (;@19;)
                                          drop
                                          local.get 5
                                          local.get 6
                                          i32.load offset=92
                                          i32.store offset=44 align=1
                                          local.get 5
                                          local.get 6
                                          i32.load offset=96
                                          i32.store offset=48 align=1
                                          local.get 5
                                          local.get 6
                                          i32.load offset=100
                                          i32.store offset=52 align=1
                                          local.get 5
                                          i32.const 56
                                          i32.add
                                        end
                                        local.get 6
                                        i32.load8_u
                                        i32.const 32
                                        i32.and
                                        i32.eqz
                                        br_if 0 (;@18;)
                                        i32.const 0
                                        i32.store align=1
                                      end
                                      local.get 7
                                      i64.load
                                      local.set 76
                                      block  ;; label = @18
                                        local.get 35
                                        local.get 36
                                        f32.ne
                                        br_if 0 (;@18;)
                                        local.get 28
                                        local.get 36
                                        f32.ne
                                        br_if 0 (;@18;)
                                        local.get 35
                                        local.get 76
                                        i32.wrap_i64
                                        f32.reinterpret_i32
                                        f32.ne
                                        br_if 0 (;@18;)
                                        local.get 30
                                        local.get 32
                                        f32.ne
                                        br_if 0 (;@18;)
                                        local.get 27
                                        local.get 32
                                        f32.ne
                                        br_if 0 (;@18;)
                                        local.get 30
                                        local.get 76
                                        i64.const 32
                                        i64.shr_u
                                        i32.wrap_i64
                                        f32.reinterpret_i32
                                        f32.eq
                                        br_if 3 (;@15;)
                                      end
                                      local.get 6
                                      f32.load offset=28
                                      local.tee 29
                                      local.get 6
                                      i32.load offset=40
                                      local.tee 5
                                      f32.load
                                      f32.gt
                                      if  ;; label = @18
                                        local.get 5
                                        local.get 29
                                        f32.store
                                      end
                                      local.get 6
                                      f32.load offset=32
                                      local.tee 29
                                      local.get 5
                                      f32.load offset=4
                                      f32.gt
                                      if  ;; label = @18
                                        local.get 5
                                        local.get 29
                                        f32.store offset=4
                                      end
                                      local.get 6
                                      i32.load offset=36
                                      local.tee 8
                                      local.get 5
                                      i32.load offset=8
                                      i32.gt_s
                                      if  ;; label = @18
                                        local.get 5
                                        local.get 8
                                        i32.store offset=8
                                      end
                                      local.get 6
                                      local.get 6
                                      i32.load offset=64
                                      local.tee 5
                                      local.get 6
                                      i32.load offset=68
                                      i32.ge_s
                                      if (result i32)  ;; label = @18
                                        local.get 6
                                        i32.const 44
                                        i32.add
                                        call $fn_306
                                        i32.eqz
                                        br_if 3 (;@15;)
                                        local.get 6
                                        i32.load offset=64
                                      else
                                        local.get 5
                                      end
                                      i32.const 1
                                      i32.add
                                      i32.store offset=64
                                      local.get 6
                                      local.get 6
                                      i32.load offset=60
                                      local.tee 5
                                      local.get 6
                                      i32.load offset=52
                                      i32.add
                                      i32.store offset=60
                                      local.get 5
                                      i32.eqz
                                      br_if 2 (;@15;)
                                      local.get 5
                                      local.get 76
                                      i64.store offset=24 align=1
                                      local.get 5
                                      local.get 30
                                      f32.store offset=20 align=1
                                      local.get 5
                                      local.get 35
                                      f32.store offset=16 align=1
                                      local.get 5
                                      local.get 32
                                      f32.store offset=12 align=1
                                      local.get 5
                                      local.get 36
                                      f32.store offset=8 align=1
                                      local.get 5
                                      local.get 27
                                      f32.store offset=4 align=1
                                      local.get 5
                                      local.get 28
                                      f32.store align=1
                                      local.get 5
                                      local.get 6
                                      i64.load offset=76 align=4
                                      i64.store offset=32 align=1
                                      block (result i32)  ;; label = @18
                                        local.get 5
                                        i32.const 40
                                        i32.add
                                        local.get 6
                                        i32.load8_u offset=108
                                        i32.const 1
                                        i32.ne
                                        br_if 0 (;@18;)
                                        drop
                                        local.get 5
                                        local.get 6
                                        i32.load offset=88
                                        i32.store offset=40 align=1
                                        local.get 5
                                        i32.const 44
                                        i32.add
                                        local.get 6
                                        i32.load8_u offset=104
                                        i32.const 1
                                        i32.ne
                                        br_if 0 (;@18;)
                                        drop
                                        local.get 5
                                        local.get 6
                                        i32.load offset=92
                                        i32.store offset=44 align=1
                                        local.get 5
                                        local.get 6
                                        i32.load offset=96
                                        i32.store offset=48 align=1
                                        local.get 5
                                        local.get 6
                                        i32.load offset=100
                                        i32.store offset=52 align=1
                                        local.get 5
                                        i32.const 56
                                        i32.add
                                      end
                                      local.set 5
                                      local.get 6
                                      i32.load8_u
                                      i32.const 32
                                      i32.and
                                      br_if 1 (;@16;)
                                      br 2 (;@15;)
                                    end
                                    local.get 7
                                    i64.load offset=8
                                    local.tee 76
                                    i64.const 32
                                    i64.shr_u
                                    i32.wrap_i64
                                    local.set 8
                                    block  ;; label = @17
                                      local.get 7
                                      i64.load offset=24
                                      local.tee 77
                                      i32.wrap_i64
                                      local.tee 15
                                      i32x4.splat
                                      local.get 7
                                      i64.load offset=16
                                      local.tee 78
                                      i32.wrap_i64
                                      local.tee 9
                                      i32x4.replace_lane 1
                                      local.get 76
                                      i32.wrap_i64
                                      local.tee 10
                                      i32x4.replace_lane 2
                                      local.get 77
                                      i64.const 32
                                      i64.shr_u
                                      i32.wrap_i64
                                      local.tee 19
                                      i32x4.replace_lane 3
                                      local.get 9
                                      i32x4.splat
                                      local.get 10
                                      i32x4.replace_lane 1
                                      local.get 7
                                      i64.load
                                      local.tee 76
                                      i32.wrap_i64
                                      i32x4.replace_lane 2
                                      local.get 78
                                      i64.const 32
                                      i64.shr_u
                                      i32.wrap_i64
                                      local.tee 12
                                      i32x4.replace_lane 3
                                      f32x4.eq
                                      i32x4.all_true
                                      i32.eqz
                                      br_if 0 (;@17;)
                                      local.get 8
                                      f32.reinterpret_i32
                                      local.tee 27
                                      local.get 12
                                      f32.reinterpret_i32
                                      f32.ne
                                      br_if 0 (;@17;)
                                      local.get 27
                                      local.get 76
                                      i64.const 32
                                      i64.shr_u
                                      i32.wrap_i64
                                      f32.reinterpret_i32
                                      f32.eq
                                      br_if 2 (;@15;)
                                    end
                                    local.get 6
                                    f32.load offset=28
                                    local.tee 27
                                    local.get 6
                                    i32.load offset=40
                                    local.tee 5
                                    f32.load
                                    f32.gt
                                    if  ;; label = @17
                                      local.get 5
                                      local.get 27
                                      f32.store
                                    end
                                    local.get 6
                                    f32.load offset=32
                                    local.tee 27
                                    local.get 5
                                    f32.load offset=4
                                    f32.gt
                                    if  ;; label = @17
                                      local.get 5
                                      local.get 27
                                      f32.store offset=4
                                    end
                                    local.get 6
                                    i32.load offset=36
                                    local.tee 24
                                    local.get 5
                                    i32.load offset=8
                                    i32.gt_s
                                    if  ;; label = @17
                                      local.get 5
                                      local.get 24
                                      i32.store offset=8
                                    end
                                    local.get 6
                                    local.get 6
                                    i32.load offset=64
                                    local.tee 5
                                    local.get 6
                                    i32.load offset=68
                                    i32.ge_s
                                    if (result i32)  ;; label = @17
                                      local.get 6
                                      i32.const 44
                                      i32.add
                                      call $fn_306
                                      i32.eqz
                                      br_if 2 (;@15;)
                                      local.get 6
                                      i32.load offset=64
                                    else
                                      local.get 5
                                    end
                                    i32.const 1
                                    i32.add
                                    i32.store offset=64
                                    local.get 6
                                    local.get 6
                                    i32.load offset=60
                                    local.tee 5
                                    local.get 6
                                    i32.load offset=52
                                    i32.add
                                    i32.store offset=60
                                    local.get 5
                                    i32.eqz
                                    br_if 1 (;@15;)
                                    local.get 5
                                    local.get 76
                                    i64.store offset=24 align=1
                                    local.get 5
                                    local.get 8
                                    i32.store offset=20 align=1
                                    local.get 5
                                    local.get 10
                                    i32.store offset=16 align=1
                                    local.get 5
                                    local.get 12
                                    i32.store offset=12 align=1
                                    local.get 5
                                    local.get 9
                                    i32.store offset=8 align=1
                                    local.get 5
                                    local.get 19
                                    i32.store offset=4 align=1
                                    local.get 5
                                    local.get 15
                                    i32.store align=1
                                    local.get 5
                                    local.get 6
                                    i64.load offset=76 align=4
                                    i64.store offset=32 align=1
                                    block (result i32)  ;; label = @17
                                      local.get 5
                                      i32.const 40
                                      i32.add
                                      local.get 6
                                      i32.load8_u offset=108
                                      i32.const 1
                                      i32.ne
                                      br_if 0 (;@17;)
                                      drop
                                      local.get 5
                                      local.get 6
                                      i32.load offset=88
                                      i32.store offset=40 align=1
                                      local.get 5
                                      i32.const 44
                                      i32.add
                                      local.get 6
                                      i32.load8_u offset=104
                                      i32.const 1
                                      i32.ne
                                      br_if 0 (;@17;)
                                      drop
                                      local.get 5
                                      local.get 6
                                      i32.load offset=92
                                      i32.store offset=44 align=1
                                      local.get 5
                                      local.get 6
                                      i32.load offset=96
                                      i32.store offset=48 align=1
                                      local.get 5
                                      local.get 6
                                      i32.load offset=100
                                      i32.store offset=52 align=1
                                      local.get 5
                                      i32.const 56
                                      i32.add
                                    end
                                    local.set 5
                                    local.get 6
                                    i32.load8_u
                                    i32.const 32
                                    i32.and
                                    i32.eqz
                                    br_if 1 (;@15;)
                                  end
                                  local.get 5
                                  i32.const 0
                                  i32.store align=1
                                end
                              end
                              local.get 4
                              f32.load offset=20
                              local.set 27
                              local.get 4
                              f32.load offset=16
                              local.set 28
                              br 1 (;@12;)
                            end
                            local.get 4
                            f32.load offset=12
                            local.set 27
                            local.get 4
                            f32.load offset=8
                            local.set 28
                          end
                          local.get 2
                          i32.load8_u
                          local.set 5
                          i32.const 1
                          local.set 8
                          local.get 2
                          i32.const 1
                          i32.add
                          local.set 2
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 5
                              br_table 2 (;@11;) 2 (;@11;) 3 (;@10;) 3 (;@10;) 0 (;@13;) 1 (;@12;) 5 (;@8;)
                            end
                            i32.const 3
                            local.set 8
                            br 1 (;@11;)
                          end
                          i32.const 0
                          local.set 8
                        end
                        local.get 4
                        local.get 8
                        i32.const 3
                        i32.shl
                        i32.add
                        br 1 (;@9;)
                      end
                      local.get 23
                      i32.const 4
                      i32.const 0
                      local.get 5
                      i32.const 3
                      i32.eq
                      select
                      i32.add
                      local.set 23
                      local.get 4
                      i32.const 16
                      i32.add
                    end
                    local.set 4
                    local.get 2
                    local.get 25
                    i32.ne
                    br_if 1 (;@7;)
                    br 2 (;@6;)
                  end
                end
                unreachable
              end
              block  ;; label = @6
                local.get 28
                local.get 46
                f32.eq
                local.get 27
                local.get 47
                f32.eq
                i32.and
                br_if 0 (;@6;)
                local.get 7
                i32.const 1065353216
                i32.store offset=108
                local.get 40
                local.get 47
                f32.mul
                local.get 41
                local.get 45
                local.get 46
                f32.mul
                f32.add
                f32.add
                local.tee 29
                local.get 40
                local.get 27
                f32.mul
                local.get 41
                local.get 45
                local.get 28
                f32.mul
                f32.add
                f32.add
                local.tee 31
                local.get 29
                f32.sub
                f32.const 0x1.555556p-2 (;=0.333333;)
                f32.mul
                f32.add
                local.set 30
                local.get 31
                local.get 29
                local.get 31
                f32.sub
                f32.const 0x1.555556p-2 (;=0.333333;)
                f32.mul
                f32.add
                local.set 32
                local.get 42
                local.get 28
                f32.mul
                local.get 44
                local.get 43
                local.get 27
                f32.mul
                f32.add
                f32.add
                local.tee 27
                local.get 42
                local.get 46
                f32.mul
                local.get 44
                local.get 43
                local.get 47
                f32.mul
                f32.add
                f32.add
                local.tee 28
                local.get 27
                f32.sub
                f32.const 0x1.555556p-2 (;=0.333333;)
                f32.mul
                f32.add
                local.set 46
                block  ;; label = @7
                  local.get 28
                  local.get 27
                  local.get 28
                  f32.sub
                  f32.const 0x1.555556p-2 (;=0.333333;)
                  f32.mul
                  f32.add
                  local.tee 47
                  local.get 28
                  f32.ne
                  br_if 0 (;@7;)
                  local.get 46
                  local.get 47
                  f32.ne
                  br_if 0 (;@7;)
                  local.get 27
                  local.get 46
                  f32.ne
                  br_if 0 (;@7;)
                  local.get 29
                  local.get 30
                  f32.ne
                  br_if 0 (;@7;)
                  local.get 30
                  local.get 32
                  f32.ne
                  br_if 0 (;@7;)
                  local.get 31
                  local.get 32
                  f32.eq
                  br_if 1 (;@6;)
                end
                local.get 7
                i32.load offset=120
                local.tee 2
                f32.load
                f32.const 0x1p+0 (;=1;)
                f32.lt
                if  ;; label = @7
                  local.get 2
                  i32.const 1065353216
                  i32.store
                end
                local.get 7
                f32.load offset=112
                local.tee 33
                local.get 2
                f32.load offset=4
                f32.gt
                if  ;; label = @7
                  local.get 2
                  local.get 33
                  f32.store offset=4
                end
                local.get 7
                i32.load offset=116
                local.tee 4
                local.get 2
                i32.load offset=8
                i32.gt_s
                if  ;; label = @7
                  local.get 2
                  local.get 4
                  i32.store offset=8
                end
                local.get 7
                local.get 7
                i32.load offset=144
                local.tee 2
                local.get 7
                i32.load offset=148
                i32.ge_s
                if (result i32)  ;; label = @7
                  local.get 16
                  call $fn_306
                  i32.eqz
                  br_if 1 (;@6;)
                  local.get 7
                  i32.load offset=144
                else
                  local.get 2
                end
                i32.const 1
                i32.add
                i32.store offset=144
                local.get 7
                local.get 7
                i32.load offset=140
                local.tee 2
                local.get 7
                i32.load offset=132
                i32.add
                i32.store offset=140
                local.get 2
                i32.eqz
                br_if 0 (;@6;)
                local.get 2
                local.get 30
                f32.store offset=20 align=1
                local.get 2
                local.get 47
                f32.store offset=16 align=1
                local.get 2
                local.get 32
                f32.store offset=12 align=1
                local.get 2
                local.get 46
                f32.store offset=8 align=1
                local.get 2
                local.get 31
                f32.store offset=4 align=1
                local.get 2
                local.get 27
                f32.store align=1
                local.get 2
                local.get 28
                i32.reinterpret_f32
                i64.extend_i32_u
                local.get 29
                i32.reinterpret_f32
                i64.extend_i32_u
                i64.const 32
                i64.shl
                i64.or
                i64.store offset=24 align=1
                local.get 2
                local.get 7
                i64.load offset=156 align=4
                i64.store offset=32 align=1
                block (result i32)  ;; label = @7
                  local.get 2
                  i32.const 40
                  i32.add
                  local.get 7
                  i32.load8_u offset=188
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  drop
                  local.get 2
                  local.get 7
                  i32.load offset=168
                  i32.store offset=40 align=1
                  local.get 2
                  i32.const 44
                  i32.add
                  local.get 7
                  i32.load8_u offset=184
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  drop
                  local.get 2
                  local.get 7
                  i32.load offset=172
                  i32.store offset=44 align=1
                  local.get 2
                  local.get 7
                  i32.load offset=176
                  i32.store offset=48 align=1
                  local.get 2
                  local.get 7
                  i32.load offset=180
                  i32.store offset=52 align=1
                  local.get 2
                  i32.const 56
                  i32.add
                end
                local.get 7
                i32.load8_u offset=80
                i32.const 32
                i32.and
                i32.eqz
                br_if 0 (;@6;)
                i32.const 0
                i32.store align=1
              end
              local.get 11
              local.get 14
              i32.lt_s
              br_if 0 (;@5;)
            end
          end
        end
        local.get 3
        i32.load offset=64
        local.tee 3
        br_if 0 (;@2;)
      end
      local.get 0
      i32.const 3
      local.get 7
      f32.load offset=204
      local.tee 27
      f32.const 0x1p+0 (;=1;)
      f32.le
      if (result i32)  ;; label = @2
        i32.const 0
      else
        i32.const 5
        local.get 27
        i32.reinterpret_f32
        i32.const 8388607
        i32.add
        i32.const 23
        i32.shr_u
        i32.const 255
        i32.and
        local.tee 2
        i32.const 127
        i32.sub
        local.tee 3
        i32.const 0
        local.get 2
        local.get 3
        i32.ge_u
        select
        local.tee 2
        i32.const 3
        i32.add
        i32.const 2
        i32.shr_u
        local.get 2
        i32.const 20
        i32.gt_u
        select
      end
      i32.shl
      i32.store offset=32
      local.get 16
      call $fn_3775
    end
    local.get 1
    local.get 1
    i32.load
    i32.load offset=88
    call_indirect (type 1)
    local.set 2
    block  ;; label = @1
      i32.const 1869420
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1869420
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1869420
      i32.const 257
      i32.store16 align=1
    end
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          i32.const 1869490
          i32.atomic.load8_u
          br_table 0 (;@3;) 1 (;@2;) 2 (;@1;) 1 (;@2;)
        end
        i32.const 1869490
        i32.const 0
        i32.const 1
        i32.atomic.rmw8.cmpxchg_u
        br_if 0 (;@2;)
        i32.const 1869412
        i64.const 0
        i64.store align=4
        i32.const 1869380
        i64.const 0
        i64.store align=4
        i32.const 1869376
        i32.const 1869380
        i32.store
        call $fn_514
        local.set 1
        i32.const 1869376
        i32.load
        local.tee 3
        i32.const 1869380
        i32.ne
        if  ;; label = @3
          local.get 3
          call $free_if_nonzero_208
        end
        i32.const 1869416
        i32.const 0
        i32.store
        i32.const 1869384
        local.get 1
        i32.store
        i32.const 1869376
        i32.const 1869380
        i32.store
        i32.const 1869380
        i32.const 1869384
        i32.const 4
        i32.const 0
        call $fn_250
        i32.store
        i32.const 1869490
        i32.const 2
        i32.atomic.store8
        br 1 (;@1;)
      end
      loop  ;; label = @2
        i32.const 1869490
        i32.atomic.load8_u
        i32.const 2
        i32.ne
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      i32.const 1869428
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1869428
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1869424
      i32.const 1869376
      i32.store
      i32.const 1869428
      i32.const 257
      i32.store16 align=1
    end
    local.get 7
    i32.const 80
    i32.add
    local.get 2
    i32.const 0
    i32.const 272
    i32.const 1869424
    i32.load
    i32.const 7833
    call $fn_1852
    local.get 7
    i32.load offset=80
    local.set 3
    local.get 7
    i32.const 0
    i32.store offset=80
    local.get 0
    i32.load offset=36
    local.set 1
    local.get 0
    local.get 3
    i32.store offset=36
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
        call $fn_241
      end
      local.get 7
      i32.load offset=80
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
      call $fn_241
    end
    block  ;; label = @1
      i32.const 1869476
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1869476
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1869476
      i32.const 257
      i32.store16 align=1
    end
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          i32.const 1869491
          i32.atomic.load8_u
          br_table 0 (;@3;) 1 (;@2;) 2 (;@1;) 1 (;@2;)
        end
        i32.const 1869491
        i32.const 0
        i32.const 1
        i32.atomic.rmw8.cmpxchg_u
        br_if 0 (;@2;)
        i32.const 1869468
        i64.const 0
        i64.store align=4
        i32.const 1869436
        i64.const 0
        i64.store align=4
        i32.const 1869432
        i32.const 1869436
        i32.store
        call $fn_514
        local.set 1
        i32.const 1869432
        i32.load
        local.tee 3
        i32.const 1869436
        i32.ne
        if  ;; label = @3
          local.get 3
          call $free_if_nonzero_208
        end
        i32.const 1869472
        i32.const 0
        i32.store
        i32.const 1869440
        local.get 1
        i32.store
        i32.const 1869432
        i32.const 1869436
        i32.store
        i32.const 1869436
        i32.const 1869440
        i32.const 4
        i32.const 0
        call $fn_250
        i32.store
        i32.const 1869491
        i32.const 2
        i32.atomic.store8
        br 1 (;@1;)
      end
      loop  ;; label = @2
        i32.const 1869491
        i32.atomic.load8_u
        i32.const 2
        i32.ne
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      i32.const 1869484
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1869484
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1869480
      i32.const 1869432
      i32.store
      i32.const 1869484
      i32.const 257
      i32.store16 align=1
    end
    local.get 7
    i32.const 80
    i32.add
    local.get 2
    i32.const 1
    i32.const 192
    i32.const 1869480
    i32.load
    i32.const 7834
    call $fn_1852
    local.get 7
    i32.load offset=80
    local.set 2
    local.get 7
    i32.const 0
    i32.store offset=80
    local.get 0
    i32.load offset=40
    local.set 1
    local.get 0
    local.get 2
    i32.store offset=40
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
        call $fn_241
      end
      local.get 7
      i32.load offset=80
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
      call $fn_241
    end
    local.get 0
    i32.load offset=36
    local.get 0
    i32.load offset=40
    local.set 0
    local.get 7
    i32.const 256
    i32.add
    global.set 0
    i32.const 0
    i32.ne
    local.get 0
    i32.const 0
    i32.ne
    i32.and)
  ;; Function 12650
  ;; Public source: portable::min_4_uints(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 648
  (func $fn_12650 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.get 12
    v128.load offset=64
    i32x4.min_u
    v128.store
    local.get 12
    local.get 12
    v128.load offset=16
    local.get 12
    v128.load offset=80
    i32x4.min_u
    v128.store offset=16
    local.get 12
    local.get 12
    v128.load offset=32
    local.get 12
    v128.load offset=96
    i32x4.min_u
    v128.store offset=32
    local.get 12
    local.get 12
    v128.load offset=48
    local.get 12
    v128.load offset=112
    i32x4.min_u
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
  ;; Function 12651
  ;; Public source: portable::min_3_uints(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 647
  (func $fn_12651 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.get 12
    v128.load offset=48
    i32x4.min_u
    v128.store
    local.get 12
    local.get 12
    v128.load offset=16
    local.get 12
    v128.load offset=64
    i32x4.min_u
    v128.store offset=16
    local.get 12
    local.get 12
    v128.load offset=32
    local.get 12
    v128.load offset=80
    i32x4.min_u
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
  ;; Function 12652
  ;; Public source: portable::min_2_uints(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 646
  (func $fn_12652 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.get 12
    v128.load offset=32
    i32x4.min_u
    v128.store
    local.get 12
    local.get 12
    v128.load offset=16
    local.get 12
    v128.load offset=48
    i32x4.min_u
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
  ;; Function 12653
  ;; Public source: portable::min_uint(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 645
  (func $fn_12653 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.get 12
    v128.load offset=16
    i32x4.min_u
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
  ;; Function 12654
  ;; Public source: portable::min_n_uints(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 644
  (func $fn_12654 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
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
      i32x4.min_u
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
  ;; Function 12655
  ;; Public source: (anonymous namespace)::SimpleTriangleShader::makeProgramImpl(GrShaderCaps const&) const::Impl::emitVertexCode(GrShaderCaps const&, GrPathTessellationShader const&, GrGLSLVertexBuilder*, GrGLSLVaryingHandler*, GrGeometryProcessor::ProgramImpl::GrGPArgs*) | src/gpu/ganesh/tessellate/GrPathTessellationShader.cpp | match: likely
  ;; Initial table slot: 7827
  (func $fn_12655 (type 11) (param i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 3
      i32.load offset=300
      local.tee 0
      i32.const 0
      i32.ge_s
      if  ;; label = @2
        local.get 0
        local.get 3
        i32.load offset=88
        i32.lt_s
        br_if 1 (;@1;)
      end
      unreachable
    end
    local.get 3
    i32.load offset=84
    local.get 0
    i32.const 2
    i32.shl
    i32.add
    i32.const 88682
    call $fn_224
    local.get 5
    i32.const 14
    i32.store8 offset=24
    local.get 5
    i32.const 36
    i32.add
    i32.const 63773
    call $fn_382
    local.get 5
    i32.const 14
    i32.store8
    local.get 5
    i32.const 12
    i32.add
    i32.const 34168
    call $fn_382)
  ;; Function 12656
  ;; Public source: (anonymous namespace)::SimpleTriangleShader::makeProgramImpl(GrShaderCaps const&) const | src/gpu/ganesh/tessellate/GrPathTessellationShader.cpp | match: exact
  ;; Initial table slot: 7825
  (func $fn_12656 (type 3) (param i32 i32) (result i32)
    i32.const 40
    call $allocate_or_abort_207
    local.tee 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=8
    local.get 0
    i64.const 0
    i64.store offset=16
    local.get 0
    i64.const 0
    i64.store offset=32
    local.get 0
    i64.const -1
    i64.store offset=24 align=4
    local.get 0
    i32.const 1842512
    i32.store
    local.get 0
    i32.const 1065353216
    i32.store offset=20
    local.get 0
    i32.const -1
    i32.store offset=32
    local.get 0
    i32.const 36
    i32.add
    i32.const 1853300
    i32.store
    local.get 0
    i32.const 1842664
    i32.store
    local.get 0)
  ;; Function 12657
  ;; Public source: (anonymous namespace)::SimpleTriangleShader::name() const | src/gpu/ganesh/tessellate/GrPathTessellationShader.cpp | match: exact
  ;; Initial table slot: 7823
  (func $fn_12657 (type 1) (param i32) (result i32)
    i32.const 42085)
  ;; Function 12658
  ;; Public source: portable::min_4_ints(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 643
  (func $fn_12658 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.get 12
    v128.load offset=64
    i32x4.min_s
    v128.store
    local.get 12
    local.get 12
    v128.load offset=16
    local.get 12
    v128.load offset=80
    i32x4.min_s
    v128.store offset=16
    local.get 12
    local.get 12
    v128.load offset=32
    local.get 12
    v128.load offset=96
    i32x4.min_s
    v128.store offset=32
    local.get 12
    local.get 12
    v128.load offset=48
    local.get 12
    v128.load offset=112
    i32x4.min_s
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
  ;; Function 12659
  ;; Public source: (anonymous namespace)::MiddleOutShader::makeProgramImpl(GrShaderCaps const&) const::Impl::emitVertexCode(GrShaderCaps const&, GrPathTessellationShader const&, GrGLSLVertexBuilder*, GrGLSLVaryingHandler*, GrGeometryProcessor::ProgramImpl::GrGPArgs*) | src/gpu/ganesh/tessellate/GrPathTessellationShader.cpp | match: close
  ;; Initial table slot: 7821
  (func $fn_12659 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 112
    i32.sub
    local.tee 6
    global.set 0
    block  ;; label = @1
      local.get 3
      i32.load offset=88
      i32.const 1
      i32.le_s
      br_if 0 (;@1;)
      local.get 3
      i32.load offset=84
      local.get 6
      i64.const 4616189618054758400
      i64.store offset=88
      local.get 6
      i32.const 75528
      i32.store offset=80
      i32.const 4
      i32.add
      i32.const 119496
      local.get 6
      i32.const 80
      i32.add
      call $fn_291
      local.get 3
      i32.load offset=88
      i32.const 1
      i32.le_s
      br_if 0 (;@1;)
      local.get 3
      i32.load offset=84
      local.get 6
      i64.const 4617315517961601024
      i64.store offset=72
      local.get 6
      i32.const 76289
      i32.store offset=64
      i32.const 4
      i32.add
      i32.const 119496
      local.get 6
      i32.const -64
      i32.sub
      call $fn_291
      local.get 3
      i32.load offset=88
      i32.const 1
      i32.le_s
      br_if 0 (;@1;)
      local.get 3
      i32.load offset=84
      local.get 6
      i64.const 4629700416936869888
      i64.store offset=56
      local.get 6
      i32.const 72053
      i32.store offset=48
      i32.const 4
      i32.add
      i32.const 119496
      local.get 6
      i32.const 48
      i32.add
      call $fn_291
      local.get 3
      i32.load offset=88
      i32.const 7
      i32.le_s
      br_if 0 (;@1;)
      local.get 3
      i32.load offset=84
      i32.const 28
      i32.add
      i32.const 17132
      call $fn_224
      block  ;; label = @2
        local.get 2
        i32.load8_u offset=104
        i32.const 32
        i32.and
        if  ;; label = @3
          local.get 6
          i64.const 0
          i64.store offset=32
          local.get 6
          i32.const 96
          i32.add
          local.tee 7
          i32.const 6232
          local.get 6
          i32.const 32
          i32.add
          call $fn_373
          local.get 3
          i32.load offset=88
          i32.const 7
          i32.le_s
          br_if 2 (;@1;)
          local.get 3
          i32.load offset=84
          i32.const 28
          i32.add
          local.get 6
          i32.load offset=96
          i32.const 8
          i32.add
          call $fn_224
          local.get 7
          call $fn_209
          drop
          local.get 6
          i64.const 4611686018427387904
          i64.store offset=16
          local.get 7
          i32.const 6110
          local.get 6
          i32.const 16
          i32.add
          call $fn_373
          local.get 3
          i32.load offset=88
          i32.const 7
          i32.le_s
          br_if 2 (;@1;)
          local.get 3
          i32.load offset=84
          i32.const 28
          i32.add
          local.get 6
          i32.load offset=96
          i32.const 8
          i32.add
          call $fn_224
          local.get 7
          call $fn_209
          drop
          br 1 (;@2;)
        end
        local.get 3
        i32.load offset=88
        i32.const 7
        i32.le_s
        br_if 1 (;@1;)
        local.get 3
        i32.load offset=84
        i32.const 28
        i32.add
        i32.const 23607
        call $fn_224
      end
      local.get 3
      i32.load offset=88
      local.set 7
      block (result i32)  ;; label = @2
        local.get 1
        i32.load8_u offset=76
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 7
          i32.const 7
          i32.le_s
          br_if 2 (;@1;)
          i32.const 20925
          br 1 (;@2;)
        end
        local.get 7
        i32.const 7
        i32.le_s
        br_if 1 (;@1;)
        i32.const 13844
      end
      local.set 1
      local.get 3
      i32.load offset=84
      i32.const 28
      i32.add
      local.get 1
      call $fn_224
      local.get 3
      i32.load offset=300
      local.tee 1
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 1
      local.get 3
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 3
      i32.load offset=84
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      i32.const 85926
      call $fn_224
      local.get 2
      i32.load8_u offset=104
      i32.const 2
      i32.and
      if  ;; label = @2
        local.get 3
        i32.load offset=300
        local.tee 1
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 1
        local.get 3
        i32.load offset=88
        i32.ge_s
        br_if 1 (;@1;)
        local.get 3
        i32.load offset=84
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        i32.const 114633
        call $fn_224
      end
      local.get 3
      i32.load offset=300
      local.tee 1
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 1
      local.get 3
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 3
      i32.load offset=84
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      i32.const 87291
      call $fn_224
      local.get 5
      i32.const 14
      i32.store8 offset=24
      local.get 5
      i32.const 36
      i32.add
      i32.const 63773
      call $fn_382
      local.get 5
      i32.const 14
      i32.store8
      local.get 5
      i32.const 12
      i32.add
      i32.const 34168
      call $fn_382
      local.get 2
      i32.load8_u offset=104
      i32.const 8
      i32.and
      if  ;; label = @2
        local.get 6
        i32.const 0
        i32.store offset=108
        local.get 6
        i64.const 0
        i64.store offset=100 align=4
        local.get 6
        i32.const 23
        i32.store8 offset=96
        local.get 4
        i32.const 39168
        local.get 6
        i32.const 96
        i32.add
        i32.const 1
        call $fn_431
        local.get 6
        local.get 6
        i32.load offset=104
        i32.store
        local.get 3
        i32.const 86286
        local.get 6
        call $fn_213
        local.get 0
        i32.const 36
        i32.add
        local.get 6
        i32.load offset=108
        call $fn_382
      end
      local.get 6
      i32.const 112
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 12660
  ;; Public source: (anonymous namespace)::MiddleOutShader::makeProgramImpl(GrShaderCaps const&) const | src/gpu/ganesh/tessellate/GrPathTessellationShader.cpp | match: exact
  ;; Initial table slot: 7819
  (func $fn_12660 (type 3) (param i32 i32) (result i32)
    i32.const 40
    call $allocate_or_abort_207
    local.tee 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=8
    local.get 0
    i64.const 0
    i64.store offset=16
    local.get 0
    i64.const 0
    i64.store offset=32
    local.get 0
    i64.const -1
    i64.store offset=24 align=4
    local.get 0
    i32.const 1842512
    i32.store
    local.get 0
    i32.const 1065353216
    i32.store offset=20
    local.get 0
    i32.const -1
    i32.store offset=32
    local.get 0
    i32.const 36
    i32.add
    i32.const 1853300
    i32.store
    local.get 0
    i32.const 1842588
    i32.store
    local.get 0)
  ;; Function 12661
  ;; Public source: (anonymous namespace)::MiddleOutShader::addToKey(GrShaderCaps const&, skgpu::KeyBuilder*) const | src/gpu/ganesh/tessellate/GrPathTessellationShader.cpp | match: exact
  ;; Initial table slot: 7818
  (func $fn_12661 (type 4) (param i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    global.set 0
    local.get 0
    i32.load offset=104
    local.set 0
    local.get 1
    i32.const 7
    i32.store offset=12
    local.get 1
    i32.const 46881
    i32.store offset=8
    local.get 2
    i32.load
    i32.load offset=8
    local.set 3
    local.get 1
    local.get 1
    i64.load offset=8 align=4
    i64.store
    local.get 2
    i32.const 32
    local.get 0
    i32.const -65
    i32.and
    local.get 1
    local.get 3
    call_indirect (type 6)
    local.get 1
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 12662
  ;; Public source: (anonymous namespace)::MiddleOutShader::name() const | src/gpu/ganesh/tessellate/GrPathTessellationShader.cpp | match: exact
  ;; Initial table slot: 7817
  (func $fn_12662 (type 1) (param i32) (result i32)
    i32.const 41884)
  ;; Function 12663
  ;; Public source: (anonymous namespace)::MiddleOutShader::~MiddleOutShader() | match: likely
  ;; Initial table slot: 7816
  (func $fn_12663 (type 0) (param i32)
    local.get 0
    i32.const 1842540
    i32.store
    local.get 0
    i32.load8_u offset=196
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=188
      call $free_if_nonzero_208
    end
    local.get 0
    call $fn_676)
  ;; Function 12664
  ;; Public source: (anonymous namespace)::MiddleOutShader::~MiddleOutShader() | src/gpu/ganesh/tessellate/GrPathTessellationShader.cpp | match: exact
  ;; Initial table slot: 7815
  (func $fn_12664 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 1842540
    i32.store
    local.get 0
    i32.load8_u offset=196
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=188
      call $free_if_nonzero_208
    end
    local.get 0)
  ;; Function 12665
  ;; Public source: GrPathTessellationShader::Impl::setData(GrGLSLProgramDataManager const&, GrShaderCaps const&, GrGeometryProcessor const&) | src/gpu/ganesh/tessellate/GrPathTessellationShader.cpp | match: exact
  ;; Initial table slot: 7813
  (func $fn_12665 (type 6) (param i32 i32 i32 i32)
    local.get 1
    local.get 0
    i32.load offset=24
    local.get 3
    f32.load offset=48
    local.get 3
    f32.load offset=60
    local.get 3
    f32.load offset=52
    local.get 3
    f32.load offset=64
    local.get 1
    i32.load
    i32.load offset=64
    call_indirect (type 43)
    local.get 1
    local.get 0
    i32.load offset=28
    local.get 3
    f32.load offset=56
    local.get 3
    f32.load offset=68
    local.get 1
    i32.load
    i32.load offset=32
    call_indirect (type 30)
    local.get 3
    i32.load8_u offset=104
    i32.const 8
    i32.and
    i32.eqz
    if  ;; label = @1
      local.get 1
      local.get 0
      i32.load offset=32
      local.get 3
      f32.load offset=88
      local.get 3
      f32.load offset=92
      local.get 3
      f32.load offset=96
      local.get 3
      f32.load offset=100
      local.get 1
      i32.load
      i32.load offset=64
      call_indirect (type 43)
    end)
  ;; Function 12666
  ;; Public source: GrPathTessellationShader::Impl::onEmitCode(GrGeometryProcessor::ProgramImpl::EmitArgs&, GrGeometryProcessor::ProgramImpl::GrGPArgs*) | src/gpu/ganesh/tessellate/GrPathTessellationShader.cpp | match: exact
  ;; Initial table slot: 7814
  (func $fn_12666 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 96
    i32.sub
    local.tee 3
    global.set 0
    local.get 1
    i32.load offset=8
    local.get 1
    i32.load offset=20
    local.tee 5
    call $fn_597
    local.get 0
    local.get 1
    i32.load offset=12
    local.tee 4
    i32.const 0
    i32.const 1
    i32.const 16
    i32.const 25776
    i32.const 1
    i32.const 0
    local.get 3
    i32.const 92
    i32.add
    local.get 4
    i32.load
    i32.load offset=52
    call_indirect (type 15)
    i32.store offset=24
    local.get 0
    local.get 1
    i32.load offset=12
    local.tee 4
    i32.const 0
    i32.const 1
    i32.const 14
    i32.const 58892
    i32.const 1
    i32.const 0
    local.get 3
    i32.const 88
    i32.add
    local.get 4
    i32.load
    i32.load offset=52
    call_indirect (type 15)
    i32.store offset=28
    local.get 1
    i32.load
    local.get 3
    local.get 3
    i32.load offset=92
    local.tee 6
    i32.store offset=64
    local.get 3
    local.get 6
    i32.store offset=68
    i32.const 93778
    local.get 3
    i32.const -64
    i32.sub
    call $fn_213
    local.get 1
    i32.load
    local.get 3
    local.get 3
    i32.load offset=88
    i32.store offset=48
    i32.const 84065
    local.get 3
    i32.const 48
    i32.add
    call $fn_213
    local.get 0
    local.get 1
    i32.load offset=16
    local.get 5
    local.get 1
    i32.load
    local.get 1
    i32.load offset=8
    local.get 2
    local.get 0
    i32.load
    i32.load offset=16
    call_indirect (type 11)
    block  ;; label = @1
      local.get 5
      i32.load8_u offset=104
      i32.const 8
      i32.and
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.load offset=12
        local.tee 0
        i32.const 0
        i32.const 2
        i32.const 23
        i32.const 39168
        i32.const 1
        i32.const 0
        local.get 3
        i32.const 84
        i32.add
        local.get 0
        i32.load
        i32.load offset=52
        call_indirect (type 15)
        i32.store offset=32
        local.get 1
        i32.load offset=4
        local.tee 0
        i32.load
        i32.const 12
        i32.sub
        i32.load
        local.set 2
        local.get 3
        local.get 1
        i32.load offset=24
        i32.store offset=16
        local.get 3
        local.get 3
        i32.load offset=84
        i32.store offset=20
        local.get 0
        local.get 2
        i32.add
        i32.const 83814
        local.get 3
        i32.const 16
        i32.add
        call $fn_213
        br 1 (;@1;)
      end
      local.get 1
      i32.load offset=4
      local.tee 2
      i32.load
      i32.const 12
      i32.sub
      i32.load
      local.set 5
      local.get 1
      i32.load offset=24
      local.set 4
      local.get 3
      local.get 0
      i32.load offset=36
      i32.const 8
      i32.add
      i32.store offset=36
      local.get 3
      local.get 4
      i32.store offset=32
      local.get 2
      local.get 5
      i32.add
      i32.const 83814
      local.get 3
      i32.const 32
      i32.add
      call $fn_213
    end
    local.get 1
    i32.load offset=4
    local.tee 0
    i32.load
    i32.const 12
    i32.sub
    i32.load
    local.set 2
    local.get 3
    local.get 1
    i32.load offset=28
    i32.store
    local.get 0
    local.get 2
    i32.add
    i32.const 100028
    local.get 3
    call $fn_213
    local.get 3
    i32.const 96
    i32.add
    global.set 0)
  ;; Function 12667
  ;; Public source: portable::min_3_ints(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 642
  (func $fn_12667 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.get 12
    v128.load offset=48
    i32x4.min_s
    v128.store
    local.get 12
    local.get 12
    v128.load offset=16
    local.get 12
    v128.load offset=64
    i32x4.min_s
    v128.store offset=16
    local.get 12
    local.get 12
    v128.load offset=32
    local.get 12
    v128.load offset=80
    i32x4.min_s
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
  ;; Function 12668
  ;; Initial table slot: 7809
  (func $fn_12668 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 113
    i32.sub
    local.tee 0
    local.get 0
    i32.load
    i32.load
    call_indirect (type 1)
    drop
    local.get 0)
  ;; Function 12669
  ;; Initial table slot: 7807
  (func $fn_12669 (type 1) (param i32) (result i32)
    local.get 0
    i32.load8_u offset=152)
  ;; Function 12670
  ;; Public source: skgpu::ganesh::StrokeTessellateOp::name() const | src/gpu/ganesh/ops/StrokeTessellateOp.cpp | match: exact
  ;; Initial table slot: 7799
  (func $fn_12670 (type 1) (param i32) (result i32)
    i32.const 46120)
  ;; Function 12671
  ;; Public source: skgpu::ganesh::StrokeTessellateOp::~StrokeTessellateOp() | match: likely
  ;; Initial table slot: 7798
  (func $fn_12671 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.const 136
    i32.add
    call $fn_633
    local.get 0
    i32.const 84
    i32.add
    call $fn_217
    drop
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
  ;; Function 12672
  ;; Public source: skgpu::ganesh::StrokeTessellateOp::~StrokeTessellateOp() | src/gpu/ganesh/ops/StrokeTessellateOp.cpp | match: exact
  ;; Initial table slot: 7797
  (func $fn_12672 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 136
    i32.add
    call $fn_633
    local.get 0
    i32.const 84
    i32.add
    call $fn_217
    drop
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
  ;; Function 12673
  ;; Public source: skgpu::ganesh::StrokeTessellateOp::onExecute(GrOpFlushState*, SkRect const&) | src/gpu/ganesh/ops/StrokeTessellateOp.cpp | match: exact
  ;; Initial table slot: 7804
  (func $fn_12673 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32)
    block (result i32)  ;; label = @1
      local.get 0
      i32.load offset=164
      local.tee 3
      if  ;; label = @2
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
        if  ;; label = @3
          local.get 1
          i32.load offset=196
          i32.load offset=16
          i32.const 8
          i32.add
          local.set 4
          local.get 1
          i32.load offset=216
          local.tee 3
          i32.load offset=24
          i32.eqz
          if  ;; label = @4
            local.get 3
            local.get 4
            local.get 3
            i32.load
            i32.load offset=28
            call_indirect (type 2)
          end
        end
        local.get 0
        i32.load offset=164
        local.tee 3
        i32.load offset=132
        local.set 4
        local.get 3
        i32.load offset=124
        local.set 5
        block  ;; label = @3
          local.get 1
          i32.load offset=216
          local.tee 3
          i32.load offset=24
          br_if 0 (;@3;)
          local.get 3
          local.get 4
          i32.const 0
          local.get 5
          local.get 3
          i32.load
          i32.load offset=32
          call_indirect (type 8)
          br_if 0 (;@3;)
          local.get 3
          i32.const 2
          i32.store offset=24
        end
        i32.const 0
        local.get 0
        i32.load offset=156
        local.get 1
        call $fn_6298
        i32.eqz
        br_if 1 (;@1;)
        drop
      end
      local.get 0
      i32.load offset=168
      local.tee 3
      if  ;; label = @2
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
        if  ;; label = @3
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
          if  ;; label = @4
            local.get 2
            local.get 3
            local.get 2
            i32.load
            i32.load offset=28
            call_indirect (type 2)
          end
        end
        local.get 0
        i32.load offset=168
        local.tee 2
        i32.load offset=132
        local.set 3
        local.get 2
        i32.load offset=124
        local.set 4
        block  ;; label = @3
          local.get 1
          i32.load offset=216
          local.tee 2
          i32.load offset=24
          br_if 0 (;@3;)
          local.get 2
          local.get 3
          i32.const 0
          local.get 4
          local.get 2
          i32.load
          i32.load offset=32
          call_indirect (type 8)
          br_if 0 (;@3;)
          local.get 2
          i32.const 2
          i32.store offset=24
        end
        i32.const 0
        local.get 0
        i32.load offset=156
        local.get 1
        call $fn_6298
        i32.eqz
        br_if 1 (;@1;)
        drop
      end
      i32.const 1
    end)
  ;; Function 12674
  ;; Initial table slot: 7803
  (func $fn_12674 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 i64 i64 i64 i64 v128 v128 v128 v128 v128 v128)
    global.get 0
    i32.const 96
    i32.sub
    local.tee 13
    global.set 0
    local.get 0
    i32.load offset=156
    local.tee 15
    i32.eqz
    if  ;; label = @1
      local.get 13
      local.get 1
      i32.const 8
      i32.add
      i32.store offset=68
      local.get 13
      local.get 1
      i32.load offset=196
      local.tee 3
      i32.load offset=4
      i32.store offset=72
      local.get 3
      i32.load8_u offset=12
      local.set 5
      local.get 13
      local.get 3
      i32.const 20
      i32.add
      i32.store offset=80
      local.get 13
      local.get 5
      i32.store8 offset=76
      local.get 13
      local.get 3
      i32.load offset=60
      i32.store offset=84
      local.get 13
      local.get 3
      i32.load offset=64
      i32.store offset=88
      local.get 13
      local.get 1
      i32.load offset=204
      i32.load offset=8
      i32.store offset=92
      local.get 13
      i32.const 12
      i32.add
      local.tee 3
      local.get 1
      call $fn_1412
      local.get 0
      local.get 13
      i32.const 68
      i32.add
      local.get 3
      call $fn_6296
      local.get 13
      i32.load offset=64
      local.set 3
      local.get 13
      i32.const 0
      i32.store offset=64
      local.get 3
      if  ;; label = @2
        local.get 3
        local.get 3
        i32.load
        i32.load offset=4
        call_indirect (type 0)
      end
      block  ;; label = @2
        local.get 13
        i32.load offset=40
        i32.const 2
        i32.lt_s
        br_if 0 (;@2;)
        local.get 13
        i32.load offset=44
        local.tee 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        local.get 3
        i32.load
        i32.const 1
        i32.sub
        local.tee 5
        i32.store
        local.get 5
        br_if 0 (;@2;)
        local.get 3
        call $free
      end
      local.get 0
      i32.load offset=156
      local.set 15
    end
    local.get 0
    i32.load offset=132
    local.set 5
    global.get 0
    i32.const 240
    i32.sub
    local.tee 9
    global.set 0
    local.get 9
    i32.const 0
    i32.store offset=236
    local.get 9
    i64.const 1065353216
    i64.store offset=228 align=4
    local.get 15
    i32.load
    local.set 3
    local.get 9
    i64.const 0
    i64.store offset=172 align=4
    local.get 9
    i64.const -4647714812233515008
    i64.store offset=96
    local.get 9
    i32.const 0
    i32.store offset=76
    local.get 9
    i64.const 0
    i64.store offset=68 align=4
    local.get 9
    local.get 15
    i32.const 4
    i32.add
    i32.store offset=56
    local.get 9
    local.get 1
    i32.const 4
    i32.add
    i32.const 0
    local.get 1
    select
    local.tee 16
    i32.store offset=52
    local.get 9
    i32.const 0
    i32.store offset=44
    local.get 9
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x00000000
    v128.store offset=28 align=4
    local.get 9
    i64.const 0
    i64.store offset=20 align=4
    local.get 9
    i32.const 1065353216
    i32.store offset=16
    local.get 9
    local.get 3
    i32.store offset=8
    local.get 9
    i64.const 0
    i64.store offset=184
    local.get 9
    i32.const 536870911
    local.get 5
    local.get 5
    i32.const 536870911
    i32.ge_s
    select
    i32.const 1
    i32.shl
    i32.const 8
    i32.add
    i32.store offset=64
    local.get 9
    local.get 3
    i32.const 2
    i32.shr_u
    local.tee 1
    i32.const 1
    i32.and
    i32.store8 offset=192
    local.get 9
    local.get 3
    i32.const 3
    i32.shr_u
    local.tee 5
    i32.const 1
    i32.and
    i32.store8 offset=216
    local.get 9
    local.get 5
    i32.const 4
    i32.and
    local.get 3
    i32.const 3
    i32.shl
    i32.const 8
    i32.and
    local.get 3
    i32.const 2
    i32.shl
    i32.const 8
    i32.and
    i32.add
    local.get 3
    i32.const 1
    i32.shl
    i32.const 8
    i32.and
    i32.add
    local.get 1
    i32.const 4
    i32.and
    i32.or
    i32.add
    local.get 3
    i32.const 5
    i32.shr_u
    i32.const 4
    i32.and
    i32.add
    local.get 3
    i32.const 28
    i32.shl
    i32.const 31
    i32.shr_s
    i32.const 16
    i32.const 4
    local.get 3
    i32.const 64
    i32.and
    select
    i32.and
    i32.add
    i32.const 32
    i32.add
    i32.store offset=60
    local.get 9
    local.get 9
    i32.const 228
    i32.add
    i32.store offset=48
    local.get 9
    i32.const 0
    i32.store offset=212
    local.get 9
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=196 align=4
    local.get 0
    i32.const 84
    i32.add
    local.tee 1
    local.set 12
    global.get 0
    i32.const 608
    i32.sub
    local.tee 4
    global.set 0
    local.get 0
    i32.const 40
    i32.add
    local.tee 0
    local.tee 20
    f32.load
    local.set 26
    local.get 0
    f32.load offset=12
    local.set 27
    local.get 0
    f32.load offset=4
    local.set 28
    local.get 0
    f32.load offset=16
    local.set 29
    local.get 0
    call $fn_829
    local.set 30
    local.get 9
    i32.const 8
    i32.add
    local.tee 2
    local.get 29
    f32.store offset=20
    local.get 2
    local.get 28
    f32.store offset=16
    local.get 2
    local.get 27
    f32.store offset=12
    local.get 2
    local.get 26
    f32.store offset=8
    local.get 2
    local.get 30
    f32.abs
    local.tee 27
    f32.store offset=24
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 2
            i32.load8_u
            i32.const 4
            i32.and
            i32.eqz
            if  ;; label = @5
              local.get 1
              f32.load offset=12
              local.set 28
              f32.const -0x1p+0 (;=-1;)
              local.set 26
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 1
                    i32.load8_u offset=22
                    br_table 0 (;@8;) 2 (;@6;) 1 (;@7;) 6 (;@2;)
                  end
                  local.get 12
                  f32.load offset=16
                  local.set 26
                  br 1 (;@6;)
                end
                f32.const 0x0p+0 (;=0;)
                local.set 26
              end
              local.get 2
              f32.const 0x1p-1 (;=0.5;)
              f32.const -0x1p+0 (;=-1;)
              f32.const 0x1p-1 (;=0.5;)
              f32.const -0x1p-2 (;=-0.25;)
              local.get 27
              local.get 28
              f32.const 0x1p-1 (;=0.5;)
              f32.mul
              local.tee 27
              f32.mul
              f32.div
              f32.const 0x1p+0 (;=1;)
              f32.add
              local.get 27
              f32.const 0x0p+0 (;=0;)
              f32.eq
              select
              local.tee 27
              local.get 27
              f32.const -0x1p+0 (;=-1;)
              f32.lt
              select
              call $fn_2155
              f32.div
              local.tee 27
              f32.store offset=32
              i32.const 4
              i32.const 3
              local.get 26
              f32.const 0x0p+0 (;=0;)
              f32.gt
              select
              local.set 1
              block  ;; label = @6
                local.get 26
                f32.const 0x0p+0 (;=0;)
                f32.lt
                i32.eqz
                br_if 0 (;@6;)
                local.get 27
                f32.const 0x0p+0 (;=0;)
                f32.gt
                i32.eqz
                br_if 0 (;@6;)
                local.get 27
                f32.const 0x1.921fb6p+1 (;=3.14159;)
                f32.mul
                f32.ceil
                local.tee 26
                f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                local.get 26
                f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                f32.lt
                select
                local.tee 26
                f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                local.get 26
                f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                f32.gt
                select
                i32.trunc_sat_f32_s
                local.get 1
                i32.add
                i32.const 1
                i32.sub
                local.set 1
              end
              local.get 2
              local.get 1
              i32.store offset=36
              br 1 (;@4;)
            end
            local.get 12
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 2
          i32.const 96
          i32.add
          local.set 0
          local.get 2
          i32.const 44
          i32.add
          local.set 11
          local.get 4
          i32.const 488
          i32.add
          local.set 19
          local.get 4
          i32.const 424
          i32.add
          local.set 21
          local.get 4
          i32.const 456
          i32.add
          local.set 22
          local.get 2
          i32.const 20
          i32.add
          local.set 23
          loop  ;; label = @4
            local.get 2
            i32.load
            local.tee 1
            i32.const 4
            i32.and
            if  ;; label = @5
              local.get 12
              f32.load offset=12
              local.set 26
              i64.const -4647714815446351872
              local.set 47
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 12
                    i32.load8_u offset=22
                    br_table 0 (;@8;) 2 (;@6;) 1 (;@7;) 6 (;@2;)
                  end
                  local.get 12
                  i64.load32_u offset=16
                  i64.const 32
                  i64.shl
                  local.set 47
                  br 1 (;@6;)
                end
                i64.const 0
                local.set 47
              end
              local.get 2
              local.get 47
              local.get 26
              f32.const 0x1p-1 (;=0.5;)
              f32.mul
              local.tee 26
              i32.reinterpret_f32
              i64.extend_i32_u
              i64.or
              i64.store offset=176
              local.get 2
              f32.const 0x1p-1 (;=0.5;)
              f32.const -0x1p+0 (;=-1;)
              f32.const 0x1p-1 (;=0.5;)
              f32.const -0x1p-2 (;=-0.25;)
              local.get 26
              local.get 2
              f32.load offset=24
              f32.mul
              f32.div
              f32.const 0x1p+0 (;=1;)
              f32.add
              local.get 26
              f32.const 0x0p+0 (;=0;)
              f32.eq
              select
              local.tee 26
              local.get 26
              f32.const -0x1p+0 (;=-1;)
              f32.lt
              select
              call $fn_2155
              f32.div
              local.tee 26
              f32.store offset=32
              i32.const 4
              i32.const 3
              local.get 47
              i64.const 32
              i64.shr_u
              i32.wrap_i64
              f32.reinterpret_i32
              local.tee 27
              f32.const 0x0p+0 (;=0;)
              f32.gt
              select
              local.set 5
              block  ;; label = @6
                local.get 27
                f32.const 0x0p+0 (;=0;)
                f32.lt
                i32.eqz
                br_if 0 (;@6;)
                local.get 26
                f32.const 0x0p+0 (;=0;)
                f32.gt
                i32.eqz
                br_if 0 (;@6;)
                local.get 5
                local.get 26
                f32.const 0x1.921fb6p+1 (;=3.14159;)
                f32.mul
                f32.ceil
                local.tee 26
                f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                local.get 26
                f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                f32.lt
                select
                local.tee 26
                f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                local.get 26
                f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                f32.gt
                select
                i32.trunc_sat_f32_s
                i32.add
                i32.const 1
                i32.sub
                local.set 5
              end
              local.get 2
              local.get 5
              i32.store offset=36
            end
            local.get 1
            i32.const 8
            i32.and
            if  ;; label = @5
              block  ;; label = @6
                local.get 1
                i32.const 64
                i32.and
                local.tee 1
                if  ;; label = @7
                  local.get 12
                  i32.load offset=24
                  local.set 5
                  local.get 4
                  local.get 12
                  i32.load offset=36
                  i32.store offset=384
                  local.get 4
                  local.get 12
                  i64.load offset=28 align=4
                  i64.store offset=376
                  br 1 (;@6;)
                end
                local.get 12
                i32.const 24
                i32.add
                call $fn_449
                local.set 5
              end
              local.get 2
              local.get 5
              i32.store offset=188
              local.get 2
              local.get 4
              i32.load offset=384
              i32.store offset=200
              local.get 2
              local.get 4
              i64.load offset=376
              i64.store offset=192 align=4
              local.get 2
              local.get 1
              i32.const 6
              i32.shr_u
              i32.store8 offset=204
            end
            local.get 4
            i64.const 0
            i64.store offset=520 align=4
            local.get 4
            i32.const 0
            i32.store offset=420
            local.get 4
            local.get 12
            i32.const 8
            i32.add
            i32.store offset=380
            local.get 4
            local.get 20
            i32.store offset=376
            local.get 4
            i64.const 0
            i64.store offset=400 align=4
            local.get 4
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=384 align=4
            local.get 4
            local.get 12
            i32.load
            i64.load offset=52 align=4
            i64.store offset=288 align=4
            local.get 4
            local.get 12
            i32.load
            i64.load offset=36 align=4
            i64.store offset=600 align=4
            local.get 4
            i32.load offset=600
            local.set 3
            local.get 4
            local.get 12
            i32.load
            i64.load offset=44 align=4
            i64.store offset=592 align=4
            local.get 4
            i32.load offset=292
            local.set 5
            local.get 4
            i32.load offset=288
            local.set 1
            local.get 4
            v128.load32_zero offset=592
            local.set 51
            local.get 12
            call $fn_730
            local.set 6
            local.get 4
            local.get 51
            local.get 1
            local.get 5
            i32.add
            local.tee 5
            i32x4.replace_lane 1
            v128.store offset=392 align=4
            local.get 4
            local.get 3
            i32.store offset=388
            local.get 4
            local.get 1
            local.get 5
            local.get 6
            select
            i32.store offset=384
            local.get 4
            i32.const 376
            i32.add
            call $fn_6300
            if  ;; label = @5
              loop  ;; label = @6
                local.get 22
                local.get 4
                i32.load offset=520
                i32.const 1
                i32.add
                i32.const 7
                i32.and
                i32.const 2
                i32.shl
                local.tee 3
                i32.add
                i32.load
                local.set 1
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                block  ;; label = @15
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      block  ;; label = @18
                                        block  ;; label = @19
                                          block  ;; label = @20
                                            block  ;; label = @21
                                              local.get 3
                                              local.get 21
                                              i32.add
                                              i32.load
                                              i32.const 1
                                              i32.sub
                                              br_table 3 (;@18;) 4 (;@17;) 5 (;@16;) 6 (;@15;) 1 (;@20;) 2 (;@19;) 0 (;@21;) 14 (;@7;)
                                            end
                                            local.get 4
                                            i32.const 0
                                            i32.store8 offset=604
                                            local.get 4
                                            i32.const 0
                                            i32.store8 offset=600
                                            local.get 4
                                            i64.const 0
                                            i64.store offset=288 align=4
                                            local.get 4
                                            i64.const 0
                                            i64.store offset=24
                                            local.get 4
                                            local.get 4
                                            i64.load offset=600 align=4
                                            i64.store offset=16
                                            local.get 2
                                            local.get 4
                                            i32.const 24
                                            i32.add
                                            local.get 4
                                            i32.const 16
                                            i32.add
                                            call $fn_6299
                                            br 13 (;@7;)
                                          end
                                          local.get 1
                                          i64.load align=4
                                          local.set 47
                                          local.get 2
                                          i32.const 1065353216
                                          i32.store offset=28
                                          local.get 2
                                          i32.load offset=40
                                          local.tee 3
                                          f32.load
                                          f32.const 0x1p+0 (;=1;)
                                          f32.lt
                                          if  ;; label = @20
                                            local.get 3
                                            i32.const 1065353216
                                            i32.store
                                          end
                                          local.get 2
                                          f32.load offset=32
                                          local.tee 26
                                          local.get 3
                                          f32.load offset=4
                                          f32.gt
                                          if  ;; label = @20
                                            local.get 3
                                            local.get 26
                                            f32.store offset=4
                                          end
                                          local.get 2
                                          i32.load offset=36
                                          local.tee 5
                                          local.get 3
                                          i32.load offset=8
                                          i32.gt_s
                                          if  ;; label = @20
                                            local.get 3
                                            local.get 5
                                            i32.store offset=8
                                          end
                                          local.get 2
                                          local.get 2
                                          i32.load offset=64
                                          local.tee 3
                                          local.get 2
                                          i32.load offset=68
                                          i32.ge_s
                                          if (result i32)  ;; label = @20
                                            local.get 11
                                            call $fn_306
                                            i32.eqz
                                            br_if 1 (;@19;)
                                            local.get 2
                                            i32.load offset=64
                                          else
                                            local.get 3
                                          end
                                          i32.const 1
                                          i32.add
                                          i32.store offset=64
                                          local.get 2
                                          local.get 2
                                          i32.load offset=60
                                          local.tee 3
                                          local.get 2
                                          i32.load offset=52
                                          i32.add
                                          i32.store offset=60
                                          local.get 3
                                          i32.eqz
                                          br_if 0 (;@19;)
                                          local.get 3
                                          local.get 47
                                          i64.store offset=32 align=1
                                          local.get 3
                                          local.get 47
                                          i64.store offset=24 align=1
                                          local.get 3
                                          local.get 47
                                          i64.store offset=16 align=1
                                          local.get 3
                                          local.get 47
                                          i64.store offset=8 align=1
                                          local.get 3
                                          local.get 47
                                          i64.store align=1
                                          local.get 2
                                          i32.load8_u offset=184
                                          i32.const 1
                                          i32.ne
                                          if (result i32)  ;; label = @20
                                            local.get 3
                                            i32.const 40
                                            i32.add
                                          else
                                            local.get 3
                                            local.get 2
                                            i64.load offset=176
                                            i64.store offset=40 align=1
                                            local.get 3
                                            i32.const 48
                                            i32.add
                                          end
                                          local.set 5
                                          block  ;; label = @20
                                            local.get 2
                                            i32.load8_u offset=208
                                            i32.const 1
                                            i32.ne
                                            br_if 0 (;@20;)
                                            local.get 5
                                            local.get 2
                                            i32.load offset=188
                                            i32.store align=1
                                            local.get 2
                                            i32.load8_u offset=204
                                            i32.const 1
                                            i32.ne
                                            if  ;; label = @21
                                              local.get 5
                                              i32.const 4
                                              i32.add
                                              local.set 5
                                              br 1 (;@20;)
                                            end
                                            local.get 5
                                            local.get 2
                                            i32.load offset=192
                                            i32.store offset=4 align=1
                                            local.get 5
                                            local.get 2
                                            i32.load offset=196
                                            i32.store offset=8 align=1
                                            local.get 5
                                            local.get 2
                                            i32.load offset=200
                                            i32.store offset=12 align=1
                                            local.get 5
                                            i32.const 16
                                            i32.add
                                            local.set 5
                                          end
                                          local.get 2
                                          i32.load8_u
                                          i32.const 32
                                          i32.and
                                          i32.eqz
                                          br_if 0 (;@19;)
                                          local.get 5
                                          i32.const 0
                                          i32.store align=1
                                        end
                                        local.get 2
                                        local.get 1
                                        i64.load align=4
                                        i64.store offset=164 align=4
                                        local.get 2
                                        f32.const 0x0p+0 (;=0;)
                                        local.get 2
                                        f32.load offset=92
                                        local.tee 26
                                        local.get 26
                                        f32.const 0x0p+0 (;=0;)
                                        f32.lt
                                        select
                                        f32.store offset=92
                                        br 11 (;@7;)
                                      end
                                      local.get 1
                                      i64.load align=4
                                      local.set 48
                                      local.get 1
                                      i64.load offset=8 align=4
                                      local.set 47
                                      local.get 2
                                      i32.const 0
                                      i32.store offset=88
                                      local.get 2
                                      i32.const 1065353216
                                      i32.store offset=28
                                      local.get 47
                                      i32.wrap_i64
                                      local.tee 3
                                      f32.reinterpret_i32
                                      local.tee 26
                                      local.get 48
                                      i32.wrap_i64
                                      local.tee 5
                                      f32.reinterpret_i32
                                      f32.eq
                                      local.get 47
                                      i64.const 32
                                      i64.shr_u
                                      i32.wrap_i64
                                      local.tee 6
                                      f32.reinterpret_i32
                                      local.tee 27
                                      local.get 48
                                      i64.const 32
                                      i64.shr_u
                                      i32.wrap_i64
                                      local.tee 7
                                      f32.reinterpret_i32
                                      f32.eq
                                      i32.and
                                      br_if 10 (;@7;)
                                      block  ;; label = @18
                                        local.get 2
                                        f32.load offset=92
                                        f32.const 0x0p+0 (;=0;)
                                        f32.lt
                                        if  ;; label = @19
                                          local.get 2
                                          i32.const 1065353216
                                          i32.store offset=92
                                          local.get 0
                                          local.set 1
                                          br 1 (;@18;)
                                        end
                                        local.get 2
                                        i32.load offset=40
                                        local.tee 1
                                        f32.load
                                        f32.const 0x1p+0 (;=1;)
                                        f32.lt
                                        if  ;; label = @19
                                          local.get 1
                                          i32.const 1065353216
                                          i32.store
                                        end
                                        local.get 2
                                        f32.load offset=32
                                        local.tee 28
                                        local.get 1
                                        f32.load offset=4
                                        f32.gt
                                        if  ;; label = @19
                                          local.get 1
                                          local.get 28
                                          f32.store offset=4
                                        end
                                        local.get 2
                                        i32.load offset=36
                                        local.tee 8
                                        local.get 1
                                        i32.load offset=8
                                        i32.gt_s
                                        if  ;; label = @19
                                          local.get 1
                                          local.get 8
                                          i32.store offset=8
                                        end
                                        local.get 2
                                        local.get 2
                                        i32.load offset=64
                                        local.tee 1
                                        local.get 2
                                        i32.load offset=68
                                        i32.ge_s
                                        if (result i32)  ;; label = @19
                                          local.get 11
                                          call $fn_306
                                          i32.eqz
                                          br_if 12 (;@7;)
                                          local.get 2
                                          i32.load offset=64
                                        else
                                          local.get 1
                                        end
                                        i32.const 1
                                        i32.add
                                        i32.store offset=64
                                        local.get 2
                                        local.get 2
                                        i32.load offset=60
                                        local.tee 1
                                        local.get 2
                                        i32.load offset=52
                                        i32.add
                                        i32.store offset=60
                                        local.get 1
                                        i32.eqz
                                        br_if 11 (;@7;)
                                      end
                                      local.get 1
                                      local.get 47
                                      i64.store offset=24 align=1
                                      local.get 1
                                      local.get 6
                                      i32.store offset=20 align=1
                                      local.get 1
                                      local.get 3
                                      i32.store offset=16 align=1
                                      local.get 1
                                      local.get 7
                                      i32.store offset=12 align=1
                                      local.get 1
                                      local.get 5
                                      i32.store offset=8 align=1
                                      local.get 1
                                      local.get 7
                                      i32.store offset=4 align=1
                                      local.get 1
                                      local.get 5
                                      i32.store align=1
                                      local.get 1
                                      local.get 2
                                      i64.load offset=164 align=4
                                      i64.store offset=32 align=1
                                      local.get 2
                                      i32.load8_u offset=184
                                      i32.const 1
                                      i32.ne
                                      if (result i32)  ;; label = @18
                                        local.get 1
                                        i32.const 40
                                        i32.add
                                      else
                                        local.get 1
                                        local.get 2
                                        i64.load offset=176
                                        i64.store offset=40 align=1
                                        local.get 1
                                        i32.const 48
                                        i32.add
                                      end
                                      local.set 1
                                      block  ;; label = @18
                                        local.get 2
                                        i32.load8_u offset=208
                                        i32.const 1
                                        i32.ne
                                        br_if 0 (;@18;)
                                        local.get 1
                                        local.get 2
                                        i32.load offset=188
                                        i32.store align=1
                                        local.get 2
                                        i32.load8_u offset=204
                                        i32.const 1
                                        i32.ne
                                        if  ;; label = @19
                                          local.get 1
                                          i32.const 4
                                          i32.add
                                          local.set 1
                                          br 1 (;@18;)
                                        end
                                        local.get 1
                                        local.get 2
                                        i32.load offset=192
                                        i32.store offset=4 align=1
                                        local.get 1
                                        local.get 2
                                        i32.load offset=196
                                        i32.store offset=8 align=1
                                        local.get 1
                                        local.get 2
                                        i32.load offset=200
                                        i32.store offset=12 align=1
                                        local.get 1
                                        i32.const 16
                                        i32.add
                                        local.set 1
                                      end
                                      local.get 2
                                      i32.load8_u
                                      i32.const 32
                                      i32.and
                                      if  ;; label = @18
                                        local.get 1
                                        i32.const 0
                                        i32.store align=1
                                      end
                                      local.get 2
                                      local.get 6
                                      i32.store offset=84
                                      local.get 2
                                      local.get 3
                                      i32.store offset=80
                                      local.get 2
                                      local.get 47
                                      local.get 47
                                      local.get 48
                                      local.get 27
                                      local.get 27
                                      f32.ne
                                      select
                                      local.get 26
                                      local.get 26
                                      f32.ne
                                      select
                                      i64.store offset=164 align=4
                                      br 10 (;@7;)
                                    end
                                    block  ;; label = @17
                                      local.get 1
                                      v128.load64_zero offset=8 align=4
                                      local.tee 52
                                      local.get 1
                                      v128.load64_zero align=4
                                      local.tee 51
                                      f32x4.sub
                                      local.tee 55
                                      f32x4.extract_lane 0
                                      local.get 1
                                      v128.load64_zero offset=16 align=4
                                      local.tee 53
                                      local.get 52
                                      f32x4.sub
                                      local.tee 54
                                      f32x4.extract_lane 1
                                      f32.mul
                                      local.get 55
                                      f32x4.extract_lane 1
                                      local.get 54
                                      f32x4.extract_lane 0
                                      f32.mul
                                      f32.sub
                                      f32.const 0x0p+0 (;=0;)
                                      f32.ne
                                      br_if 0 (;@17;)
                                      local.get 55
                                      local.get 54
                                      f32x4.mul
                                      local.tee 54
                                      f32x4.extract_lane 0
                                      local.get 54
                                      f32x4.extract_lane 1
                                      f32.add
                                      f32.const 0x0p+0 (;=0;)
                                      f32.lt
                                      i32.eqz
                                      br_if 0 (;@17;)
                                      local.get 1
                                      f32.load offset=16
                                      local.get 1
                                      f32.load offset=8
                                      local.tee 26
                                      f32.sub
                                      local.tee 33
                                      f32.neg
                                      local.set 27
                                      block (result f32)  ;; label = @18
                                        local.get 1
                                        f32.load offset=12
                                        local.tee 28
                                        local.get 1
                                        f32.load offset=4
                                        f32.sub
                                        local.tee 30
                                        local.get 1
                                        f32.load offset=20
                                        local.get 28
                                        f32.sub
                                        local.tee 32
                                        f32.neg
                                        local.tee 29
                                        f32.mul
                                        local.get 26
                                        local.get 1
                                        f32.load
                                        f32.sub
                                        local.tee 31
                                        local.get 33
                                        f32.mul
                                        f32.sub
                                        f32.const 0x0p+0 (;=0;)
                                        f32.ge
                                        if  ;; label = @19
                                          local.get 30
                                          local.set 28
                                          local.get 27
                                          local.set 26
                                          local.get 29
                                          local.set 27
                                          local.get 31
                                          br 1 (;@18;)
                                        end
                                        local.get 30
                                        local.get 33
                                        f32.mul
                                        local.get 31
                                        local.get 32
                                        f32.mul
                                        f32.sub
                                        f32.const 0x0p+0 (;=0;)
                                        f32.ge
                                        if  ;; label = @19
                                          local.get 31
                                          local.set 28
                                          local.get 29
                                          local.set 26
                                          local.get 33
                                          local.set 27
                                          local.get 30
                                          f32.neg
                                          br 1 (;@18;)
                                        end
                                        local.get 31
                                        f32.neg
                                        local.set 28
                                        local.get 32
                                        local.set 26
                                        local.get 30
                                      end
                                      local.set 29
                                      local.get 4
                                      i32.const 288
                                      i32.add
                                      local.get 1
                                      local.get 31
                                      local.get 29
                                      f32.const 0x1p+0 (;=1;)
                                      local.get 29
                                      local.get 29
                                      f32.mul
                                      local.get 28
                                      local.get 28
                                      f32.mul
                                      f32.add
                                      f32.sqrt
                                      f32.div
                                      local.tee 29
                                      f32.mul
                                      local.get 26
                                      f32.const 0x1p+0 (;=1;)
                                      local.get 26
                                      local.get 26
                                      f32.mul
                                      local.get 27
                                      local.get 27
                                      f32.mul
                                      f32.add
                                      f32.sqrt
                                      f32.div
                                      local.tee 26
                                      f32.mul
                                      f32.add
                                      local.tee 34
                                      f32.mul
                                      local.get 30
                                      local.get 28
                                      local.get 29
                                      f32.mul
                                      local.get 27
                                      local.get 26
                                      f32.mul
                                      f32.add
                                      local.tee 26
                                      f32.mul
                                      f32.add
                                      local.get 31
                                      local.get 33
                                      f32.sub
                                      local.get 34
                                      f32.mul
                                      local.get 30
                                      local.get 32
                                      f32.sub
                                      local.get 26
                                      f32.mul
                                      f32.add
                                      f32.div
                                      local.tee 26
                                      f32.const 0x1p-1 (;=0.5;)
                                      local.get 26
                                      f32.const 0x1p+0 (;=1;)
                                      f32.lt
                                      select
                                      f32.const 0x1p-1 (;=0.5;)
                                      local.get 26
                                      f32.const 0x0p+0 (;=0;)
                                      f32.gt
                                      select
                                      call $fn_1907
                                      local.get 4
                                      i64.load offset=288
                                      local.set 47
                                      local.get 2
                                      i32.const 1065353216
                                      i32.store offset=28
                                      local.get 2
                                      i32.load offset=40
                                      local.tee 3
                                      f32.load
                                      f32.const 0x1p+0 (;=1;)
                                      f32.lt
                                      if  ;; label = @18
                                        local.get 3
                                        i32.const 1065353216
                                        i32.store
                                      end
                                      local.get 2
                                      f32.load offset=32
                                      local.tee 26
                                      local.get 3
                                      f32.load offset=4
                                      f32.gt
                                      if  ;; label = @18
                                        local.get 3
                                        local.get 26
                                        f32.store offset=4
                                      end
                                      local.get 2
                                      i32.load offset=36
                                      local.tee 5
                                      local.get 3
                                      i32.load offset=8
                                      i32.gt_s
                                      if  ;; label = @18
                                        local.get 3
                                        local.get 5
                                        i32.store offset=8
                                      end
                                      block  ;; label = @18
                                        local.get 2
                                        local.get 2
                                        i32.load offset=64
                                        local.tee 3
                                        local.get 2
                                        i32.load offset=68
                                        i32.ge_s
                                        if (result i32)  ;; label = @19
                                          local.get 11
                                          call $fn_306
                                          i32.eqz
                                          br_if 1 (;@18;)
                                          local.get 2
                                          i32.load offset=64
                                        else
                                          local.get 3
                                        end
                                        i32.const 1
                                        i32.add
                                        i32.store offset=64
                                        local.get 2
                                        local.get 2
                                        i32.load offset=60
                                        local.tee 3
                                        local.get 2
                                        i32.load offset=52
                                        i32.add
                                        i32.store offset=60
                                        local.get 3
                                        i32.eqz
                                        br_if 0 (;@18;)
                                        local.get 3
                                        local.get 47
                                        i64.store offset=32 align=1
                                        local.get 3
                                        local.get 47
                                        i64.store offset=24 align=1
                                        local.get 3
                                        local.get 47
                                        i64.store offset=16 align=1
                                        local.get 3
                                        local.get 47
                                        i64.store offset=8 align=1
                                        local.get 3
                                        local.get 47
                                        i64.store align=1
                                        local.get 2
                                        i32.load8_u offset=184
                                        i32.const 1
                                        i32.ne
                                        if (result i32)  ;; label = @19
                                          local.get 3
                                          i32.const 40
                                          i32.add
                                        else
                                          local.get 3
                                          local.get 2
                                          i64.load offset=176
                                          i64.store offset=40 align=1
                                          local.get 3
                                          i32.const 48
                                          i32.add
                                        end
                                        local.set 5
                                        block  ;; label = @19
                                          local.get 2
                                          i32.load8_u offset=208
                                          i32.const 1
                                          i32.ne
                                          br_if 0 (;@19;)
                                          local.get 5
                                          local.get 2
                                          i32.load offset=188
                                          i32.store align=1
                                          local.get 2
                                          i32.load8_u offset=204
                                          i32.const 1
                                          i32.ne
                                          if  ;; label = @20
                                            local.get 5
                                            i32.const 4
                                            i32.add
                                            local.set 5
                                            br 1 (;@19;)
                                          end
                                          local.get 5
                                          local.get 2
                                          i32.load offset=192
                                          i32.store offset=4 align=1
                                          local.get 5
                                          local.get 2
                                          i32.load offset=196
                                          i32.store offset=8 align=1
                                          local.get 5
                                          local.get 2
                                          i32.load offset=200
                                          i32.store offset=12 align=1
                                          local.get 5
                                          i32.const 16
                                          i32.add
                                          local.set 5
                                        end
                                        local.get 2
                                        i32.load8_u
                                        i32.const 32
                                        i32.and
                                        i32.eqz
                                        br_if 0 (;@18;)
                                        local.get 5
                                        i32.const 0
                                        i32.store align=1
                                      end
                                      local.get 1
                                      i64.load align=4
                                      local.set 48
                                      local.get 4
                                      i64.load offset=288
                                      local.set 47
                                      local.get 2
                                      i32.const 0
                                      i32.store offset=88
                                      local.get 2
                                      i32.const 1065353216
                                      i32.store offset=28
                                      block  ;; label = @18
                                        local.get 47
                                        i32.wrap_i64
                                        local.tee 6
                                        f32.reinterpret_i32
                                        local.tee 26
                                        local.get 48
                                        i32.wrap_i64
                                        local.tee 7
                                        f32.reinterpret_i32
                                        f32.eq
                                        local.get 47
                                        i64.const 32
                                        i64.shr_u
                                        i32.wrap_i64
                                        local.tee 8
                                        f32.reinterpret_i32
                                        local.tee 27
                                        local.get 48
                                        i64.const 32
                                        i64.shr_u
                                        i32.wrap_i64
                                        local.tee 10
                                        f32.reinterpret_i32
                                        f32.eq
                                        i32.and
                                        br_if 0 (;@18;)
                                        block  ;; label = @19
                                          local.get 2
                                          f32.load offset=92
                                          f32.const 0x0p+0 (;=0;)
                                          f32.lt
                                          if  ;; label = @20
                                            local.get 2
                                            i32.const 1065353216
                                            i32.store offset=92
                                            local.get 0
                                            local.set 5
                                            br 1 (;@19;)
                                          end
                                          local.get 2
                                          i32.load offset=40
                                          local.tee 3
                                          f32.load
                                          f32.const 0x1p+0 (;=1;)
                                          f32.lt
                                          if  ;; label = @20
                                            local.get 3
                                            i32.const 1065353216
                                            i32.store
                                          end
                                          local.get 2
                                          f32.load offset=32
                                          local.tee 28
                                          local.get 3
                                          f32.load offset=4
                                          f32.gt
                                          if  ;; label = @20
                                            local.get 3
                                            local.get 28
                                            f32.store offset=4
                                          end
                                          local.get 2
                                          i32.load offset=36
                                          local.tee 5
                                          local.get 3
                                          i32.load offset=8
                                          i32.gt_s
                                          if  ;; label = @20
                                            local.get 3
                                            local.get 5
                                            i32.store offset=8
                                          end
                                          local.get 2
                                          local.get 2
                                          i32.load offset=64
                                          local.tee 3
                                          local.get 2
                                          i32.load offset=68
                                          i32.ge_s
                                          if (result i32)  ;; label = @20
                                            local.get 11
                                            call $fn_306
                                            i32.eqz
                                            br_if 2 (;@18;)
                                            local.get 2
                                            i32.load offset=64
                                          else
                                            local.get 3
                                          end
                                          i32.const 1
                                          i32.add
                                          i32.store offset=64
                                          local.get 2
                                          local.get 2
                                          i32.load offset=60
                                          local.tee 5
                                          local.get 2
                                          i32.load offset=52
                                          i32.add
                                          i32.store offset=60
                                          local.get 5
                                          i32.eqz
                                          br_if 1 (;@18;)
                                        end
                                        local.get 5
                                        local.get 47
                                        i64.store offset=24 align=1
                                        local.get 5
                                        local.get 8
                                        i32.store offset=20 align=1
                                        local.get 5
                                        local.get 6
                                        i32.store offset=16 align=1
                                        local.get 5
                                        local.get 10
                                        i32.store offset=12 align=1
                                        local.get 5
                                        local.get 7
                                        i32.store offset=8 align=1
                                        local.get 5
                                        local.get 10
                                        i32.store offset=4 align=1
                                        local.get 5
                                        local.get 7
                                        i32.store align=1
                                        local.get 5
                                        local.get 2
                                        i64.load offset=164 align=4
                                        i64.store offset=32 align=1
                                        local.get 2
                                        i32.load8_u offset=184
                                        i32.const 1
                                        i32.ne
                                        if (result i32)  ;; label = @19
                                          local.get 5
                                          i32.const 40
                                          i32.add
                                        else
                                          local.get 5
                                          local.get 2
                                          i64.load offset=176
                                          i64.store offset=40 align=1
                                          local.get 5
                                          i32.const 48
                                          i32.add
                                        end
                                        local.set 5
                                        block  ;; label = @19
                                          local.get 2
                                          i32.load8_u offset=208
                                          i32.const 1
                                          i32.ne
                                          br_if 0 (;@19;)
                                          local.get 5
                                          local.get 2
                                          i32.load offset=188
                                          i32.store align=1
                                          local.get 2
                                          i32.load8_u offset=204
                                          i32.const 1
                                          i32.ne
                                          if  ;; label = @20
                                            local.get 5
                                            i32.const 4
                                            i32.add
                                            local.set 5
                                            br 1 (;@19;)
                                          end
                                          local.get 5
                                          local.get 2
                                          i32.load offset=192
                                          i32.store offset=4 align=1
                                          local.get 5
                                          local.get 2
                                          i32.load offset=196
                                          i32.store offset=8 align=1
                                          local.get 5
                                          local.get 2
                                          i32.load offset=200
                                          i32.store offset=12 align=1
                                          local.get 5
                                          i32.const 16
                                          i32.add
                                          local.set 5
                                        end
                                        local.get 2
                                        i32.load8_u
                                        i32.const 32
                                        i32.and
                                        if  ;; label = @19
                                          local.get 5
                                          i32.const 0
                                          i32.store align=1
                                        end
                                        local.get 2
                                        local.get 8
                                        i32.store offset=84
                                        local.get 2
                                        local.get 6
                                        i32.store offset=80
                                        local.get 2
                                        local.get 47
                                        local.get 47
                                        local.get 48
                                        local.get 27
                                        local.get 27
                                        f32.ne
                                        select
                                        local.get 26
                                        local.get 26
                                        f32.ne
                                        select
                                        i64.store offset=164 align=4
                                      end
                                      local.get 1
                                      i64.load offset=16 align=4
                                      local.set 47
                                      local.get 4
                                      i64.load offset=288
                                      local.set 48
                                      local.get 2
                                      i32.const 0
                                      i32.store offset=88
                                      local.get 2
                                      i32.const 1065353216
                                      i32.store offset=28
                                      local.get 47
                                      i32.wrap_i64
                                      local.tee 3
                                      f32.reinterpret_i32
                                      local.tee 26
                                      local.get 48
                                      i32.wrap_i64
                                      local.tee 5
                                      f32.reinterpret_i32
                                      f32.eq
                                      local.get 47
                                      i64.const 32
                                      i64.shr_u
                                      i32.wrap_i64
                                      local.tee 6
                                      f32.reinterpret_i32
                                      local.tee 27
                                      local.get 48
                                      i64.const 32
                                      i64.shr_u
                                      i32.wrap_i64
                                      local.tee 7
                                      f32.reinterpret_i32
                                      f32.eq
                                      i32.and
                                      br_if 10 (;@7;)
                                      block  ;; label = @18
                                        local.get 2
                                        f32.load offset=92
                                        f32.const 0x0p+0 (;=0;)
                                        f32.lt
                                        if  ;; label = @19
                                          local.get 2
                                          i32.const 1065353216
                                          i32.store offset=92
                                          local.get 0
                                          local.set 1
                                          br 1 (;@18;)
                                        end
                                        local.get 2
                                        i32.load offset=40
                                        local.tee 1
                                        f32.load
                                        f32.const 0x1p+0 (;=1;)
                                        f32.lt
                                        if  ;; label = @19
                                          local.get 1
                                          i32.const 1065353216
                                          i32.store
                                        end
                                        local.get 2
                                        f32.load offset=32
                                        local.tee 28
                                        local.get 1
                                        f32.load offset=4
                                        f32.gt
                                        if  ;; label = @19
                                          local.get 1
                                          local.get 28
                                          f32.store offset=4
                                        end
                                        local.get 2
                                        i32.load offset=36
                                        local.tee 8
                                        local.get 1
                                        i32.load offset=8
                                        i32.gt_s
                                        if  ;; label = @19
                                          local.get 1
                                          local.get 8
                                          i32.store offset=8
                                        end
                                        local.get 2
                                        local.get 2
                                        i32.load offset=64
                                        local.tee 1
                                        local.get 2
                                        i32.load offset=68
                                        i32.ge_s
                                        if (result i32)  ;; label = @19
                                          local.get 11
                                          call $fn_306
                                          i32.eqz
                                          br_if 12 (;@7;)
                                          local.get 2
                                          i32.load offset=64
                                        else
                                          local.get 1
                                        end
                                        i32.const 1
                                        i32.add
                                        i32.store offset=64
                                        local.get 2
                                        local.get 2
                                        i32.load offset=60
                                        local.tee 1
                                        local.get 2
                                        i32.load offset=52
                                        i32.add
                                        i32.store offset=60
                                        local.get 1
                                        i32.eqz
                                        br_if 11 (;@7;)
                                      end
                                      local.get 1
                                      local.get 47
                                      i64.store offset=24 align=1
                                      local.get 1
                                      local.get 6
                                      i32.store offset=20 align=1
                                      local.get 1
                                      local.get 3
                                      i32.store offset=16 align=1
                                      local.get 1
                                      local.get 7
                                      i32.store offset=12 align=1
                                      local.get 1
                                      local.get 5
                                      i32.store offset=8 align=1
                                      local.get 1
                                      local.get 7
                                      i32.store offset=4 align=1
                                      local.get 1
                                      local.get 5
                                      i32.store align=1
                                      local.get 1
                                      local.get 2
                                      i64.load offset=164 align=4
                                      i64.store offset=32 align=1
                                      local.get 2
                                      i32.load8_u offset=184
                                      i32.const 1
                                      i32.ne
                                      if (result i32)  ;; label = @18
                                        local.get 1
                                        i32.const 40
                                        i32.add
                                      else
                                        local.get 1
                                        local.get 2
                                        i64.load offset=176
                                        i64.store offset=40 align=1
                                        local.get 1
                                        i32.const 48
                                        i32.add
                                      end
                                      local.set 1
                                      block  ;; label = @18
                                        local.get 2
                                        i32.load8_u offset=208
                                        i32.const 1
                                        i32.ne
                                        br_if 0 (;@18;)
                                        local.get 1
                                        local.get 2
                                        i32.load offset=188
                                        i32.store align=1
                                        local.get 2
                                        i32.load8_u offset=204
                                        i32.const 1
                                        i32.ne
                                        if  ;; label = @19
                                          local.get 1
                                          i32.const 4
                                          i32.add
                                          local.set 1
                                          br 1 (;@18;)
                                        end
                                        local.get 1
                                        local.get 2
                                        i32.load offset=192
                                        i32.store offset=4 align=1
                                        local.get 1
                                        local.get 2
                                        i32.load offset=196
                                        i32.store offset=8 align=1
                                        local.get 1
                                        local.get 2
                                        i32.load offset=200
                                        i32.store offset=12 align=1
                                        local.get 1
                                        i32.const 16
                                        i32.add
                                        local.set 1
                                      end
                                      local.get 2
                                      i32.load8_u
                                      i32.const 32
                                      i32.and
                                      if  ;; label = @18
                                        local.get 1
                                        i32.const 0
                                        i32.store align=1
                                      end
                                      local.get 2
                                      local.get 6
                                      i32.store offset=84
                                      local.get 2
                                      local.get 3
                                      i32.store offset=80
                                      local.get 2
                                      local.get 47
                                      local.get 47
                                      local.get 48
                                      local.get 27
                                      local.get 27
                                      f32.ne
                                      select
                                      local.get 26
                                      local.get 26
                                      f32.ne
                                      select
                                      i64.store offset=164 align=4
                                      br 10 (;@7;)
                                    end
                                    local.get 53
                                    f32x4.extract_lane 1
                                    local.set 27
                                    local.get 53
                                    f32x4.extract_lane 0
                                    local.set 28
                                    block  ;; label = @17
                                      local.get 51
                                      local.get 52
                                      local.get 52
                                      f32x4.add
                                      f32x4.sub
                                      local.get 53
                                      f32x4.add
                                      local.tee 54
                                      local.get 2
                                      i32.const 16
                                      i32.add
                                      local.get 2
                                      v128.load offset=8 align=8
                                      v128.load32_lane 1
                                      f32x4.mul
                                      local.tee 56
                                      f32x4.extract_lane 0
                                      local.get 56
                                      f32x4.extract_lane 1
                                      f32.add
                                      local.tee 26
                                      local.get 26
                                      f32.mul
                                      local.get 54
                                      f32x4.extract_lane 0
                                      local.get 2
                                      f32.load offset=12
                                      f32.mul
                                      local.get 54
                                      f32x4.extract_lane 1
                                      local.get 2
                                      f32.load offset=20
                                      f32.mul
                                      f32.add
                                      local.tee 26
                                      local.get 26
                                      f32.mul
                                      f32.add
                                      local.tee 26
                                      f32.const 0x1p+20 (;=1.04858e+06;)
                                      f32.le
                                      if  ;; label = @18
                                        local.get 2
                                        local.get 26
                                        f32.const 0x1p+0 (;=1;)
                                        local.get 26
                                        f32.const 0x1p+0 (;=1;)
                                        f32.gt
                                        select
                                        local.tee 26
                                        f32.store offset=28
                                        br 1 (;@17;)
                                      end
                                      local.get 2
                                      i32.const 1233125376
                                      i32.store offset=28
                                      f32.const 0x1p+40 (;=1.09951e+12;)
                                      local.get 26
                                      local.get 26
                                      f32.const 0x1p+40 (;=1.09951e+12;)
                                      f32.gt
                                      select
                                      f32.const 0x1p-20 (;=9.53674e-07;)
                                      f32.mul
                                      f32.sqrt
                                      f32.sqrt
                                      f32.ceil
                                      local.tee 26
                                      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                                      local.get 26
                                      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                                      f32.lt
                                      select
                                      local.tee 26
                                      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                                      local.get 26
                                      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                                      f32.gt
                                      select
                                      i32.trunc_sat_f32_s
                                      local.tee 1
                                      br_if 3 (;@14;)
                                      f32.const 0x1p+20 (;=1.04858e+06;)
                                      local.set 26
                                    end
                                    local.get 2
                                    i32.const 0
                                    i32.store offset=88
                                    local.get 52
                                    local.get 53
                                    f32x4.sub
                                    v128.const i32x4 0x3f2aaaab 0x3f2aaaab 0x3f2aaaab 0x3f2aaaab
                                    f32x4.mul
                                    local.get 53
                                    f32x4.add
                                    local.tee 54
                                    local.get 53
                                    f32x4.eq
                                    local.get 55
                                    v128.const i32x4 0x3f2aaaab 0x3f2aaaab 0x3f2aaaab 0x3f2aaaab
                                    f32x4.mul
                                    local.get 51
                                    f32x4.add
                                    local.tee 52
                                    local.get 51
                                    f32x4.eq
                                    local.get 52
                                    local.get 54
                                    f32x4.eq
                                    v128.and
                                    v128.and
                                    i64x2.extend_low_i32x4_s
                                    local.tee 53
                                    i64x2.extract_lane 0
                                    local.get 53
                                    i64x2.extract_lane 1
                                    i64.and
                                    i32.wrap_i64
                                    i32.const 1
                                    i32.and
                                    br_if 9 (;@7;)
                                    block  ;; label = @17
                                      local.get 2
                                      f32.load offset=92
                                      f32.const 0x0p+0 (;=0;)
                                      f32.lt
                                      if  ;; label = @18
                                        local.get 2
                                        local.get 26
                                        f32.store offset=92
                                        local.get 0
                                        local.set 1
                                        br 1 (;@17;)
                                      end
                                      local.get 2
                                      i32.load offset=40
                                      local.tee 1
                                      f32.load
                                      local.get 26
                                      f32.lt
                                      if  ;; label = @18
                                        local.get 1
                                        local.get 26
                                        f32.store
                                      end
                                      local.get 2
                                      f32.load offset=32
                                      local.tee 26
                                      local.get 1
                                      f32.load offset=4
                                      f32.gt
                                      if  ;; label = @18
                                        local.get 1
                                        local.get 26
                                        f32.store offset=4
                                      end
                                      local.get 2
                                      i32.load offset=36
                                      local.tee 3
                                      local.get 1
                                      i32.load offset=8
                                      i32.gt_s
                                      if  ;; label = @18
                                        local.get 1
                                        local.get 3
                                        i32.store offset=8
                                      end
                                      local.get 2
                                      local.get 2
                                      i32.load offset=64
                                      local.tee 1
                                      local.get 2
                                      i32.load offset=68
                                      i32.ge_s
                                      if (result i32)  ;; label = @18
                                        local.get 11
                                        call $fn_306
                                        i32.eqz
                                        br_if 11 (;@7;)
                                        local.get 2
                                        i32.load offset=64
                                      else
                                        local.get 1
                                      end
                                      i32.const 1
                                      i32.add
                                      i32.store offset=64
                                      local.get 2
                                      local.get 2
                                      i32.load offset=60
                                      local.tee 1
                                      local.get 2
                                      i32.load offset=52
                                      i32.add
                                      i32.store offset=60
                                      local.get 1
                                      i32.eqz
                                      br_if 10 (;@7;)
                                    end
                                    local.get 1
                                    local.get 54
                                    f32x4.extract_lane 1
                                    local.tee 26
                                    f32.store offset=20 align=1
                                    local.get 1
                                    local.get 54
                                    f32x4.extract_lane 0
                                    local.tee 29
                                    f32.store offset=16 align=1
                                    local.get 1
                                    local.get 51
                                    local.get 52
                                    i8x16.shuffle 0 1 2 3 4 5 6 7 16 17 18 19 20 21 22 23
                                    v128.store align=1
                                    local.get 1
                                    local.get 28
                                    i32.reinterpret_f32
                                    i64.extend_i32_u
                                    local.get 27
                                    i32.reinterpret_f32
                                    i64.extend_i32_u
                                    i64.const 32
                                    i64.shl
                                    i64.or
                                    i64.store offset=24 align=1
                                    local.get 1
                                    local.get 2
                                    i64.load offset=164 align=4
                                    i64.store offset=32 align=1
                                    local.get 2
                                    i32.load8_u offset=184
                                    i32.const 1
                                    i32.ne
                                    if (result i32)  ;; label = @17
                                      local.get 1
                                      i32.const 40
                                      i32.add
                                    else
                                      local.get 1
                                      local.get 2
                                      i64.load offset=176
                                      i64.store offset=40 align=1
                                      local.get 1
                                      i32.const 48
                                      i32.add
                                    end
                                    local.set 1
                                    block  ;; label = @17
                                      local.get 2
                                      i32.load8_u offset=208
                                      i32.const 1
                                      i32.ne
                                      br_if 0 (;@17;)
                                      local.get 1
                                      local.get 2
                                      i32.load offset=188
                                      i32.store align=1
                                      local.get 2
                                      i32.load8_u offset=204
                                      i32.const 1
                                      i32.ne
                                      if  ;; label = @18
                                        local.get 1
                                        i32.const 4
                                        i32.add
                                        local.set 1
                                        br 1 (;@17;)
                                      end
                                      local.get 1
                                      local.get 2
                                      i32.load offset=192
                                      i32.store offset=4 align=1
                                      local.get 1
                                      local.get 2
                                      i32.load offset=196
                                      i32.store offset=8 align=1
                                      local.get 1
                                      local.get 2
                                      i32.load offset=200
                                      i32.store offset=12 align=1
                                      local.get 1
                                      i32.const 16
                                      i32.add
                                      local.set 1
                                    end
                                    local.get 2
                                    i32.load8_u
                                    i32.const 32
                                    i32.and
                                    if  ;; label = @17
                                      local.get 1
                                      i32.const 0
                                      i32.store align=1
                                    end
                                    local.get 2
                                    local.get 27
                                    f32.store offset=84
                                    local.get 2
                                    local.get 28
                                    f32.store offset=80
                                    local.get 2
                                    local.get 29
                                    i32.reinterpret_f32
                                    i64.extend_i32_u
                                    local.get 26
                                    i32.reinterpret_f32
                                    i64.extend_i32_u
                                    i64.const 32
                                    i64.shl
                                    i64.or
                                    local.tee 47
                                    local.get 47
                                    local.get 52
                                    f32x4.extract_lane 0
                                    local.tee 30
                                    i32.reinterpret_f32
                                    i64.extend_i32_u
                                    local.get 52
                                    f32x4.extract_lane 1
                                    local.tee 31
                                    i32.reinterpret_f32
                                    i64.extend_i32_u
                                    i64.const 32
                                    i64.shl
                                    i64.or
                                    local.tee 47
                                    local.get 47
                                    local.get 51
                                    f32x4.extract_lane 0
                                    i32.reinterpret_f32
                                    i64.extend_i32_u
                                    local.get 51
                                    f32x4.extract_lane 1
                                    i32.reinterpret_f32
                                    i64.extend_i32_u
                                    i64.const 32
                                    i64.shl
                                    i64.or
                                    local.get 26
                                    local.get 31
                                    f32.ne
                                    select
                                    local.get 29
                                    local.get 30
                                    f32.ne
                                    select
                                    local.get 26
                                    local.get 27
                                    f32.ne
                                    select
                                    local.get 28
                                    local.get 29
                                    f32.ne
                                    select
                                    i64.store offset=164 align=4
                                    br 9 (;@7;)
                                  end
                                  block  ;; label = @16
                                    local.get 1
                                    v128.load align=4
                                    local.tee 51
                                    f32x4.extract_lane 2
                                    local.tee 30
                                    local.get 51
                                    f32x4.extract_lane 0
                                    local.tee 33
                                    f32.sub
                                    local.tee 26
                                    local.get 1
                                    v128.load64_zero offset=16 align=4
                                    local.tee 52
                                    f32x4.extract_lane 1
                                    local.tee 28
                                    local.get 51
                                    f32x4.extract_lane 3
                                    local.tee 31
                                    f32.sub
                                    local.tee 27
                                    f32.mul
                                    local.get 31
                                    local.get 51
                                    f32x4.extract_lane 1
                                    local.tee 32
                                    f32.sub
                                    local.tee 34
                                    local.get 52
                                    f32x4.extract_lane 0
                                    local.tee 29
                                    local.get 30
                                    f32.sub
                                    local.tee 36
                                    f32.mul
                                    f32.sub
                                    f32.const 0x0p+0 (;=0;)
                                    f32.ne
                                    br_if 0 (;@16;)
                                    local.get 26
                                    local.get 36
                                    f32.mul
                                    local.get 34
                                    local.get 27
                                    f32.mul
                                    f32.add
                                    f32.const 0x0p+0 (;=0;)
                                    f32.lt
                                    i32.eqz
                                    br_if 0 (;@16;)
                                    local.get 3
                                    local.get 19
                                    i32.add
                                    i32.load
                                    f32.load
                                    local.set 26
                                    local.get 4
                                    local.get 1
                                    i64.load offset=16 align=4
                                    i64.store offset=304
                                    local.get 4
                                    local.get 1
                                    v128.load align=4
                                    v128.store offset=288 align=8
                                    local.get 4
                                    local.get 26
                                    f32.const 0x1p+0 (;=1;)
                                    local.get 26
                                    local.get 26
                                    f32.sub
                                    local.tee 27
                                    local.get 27
                                    f32.eq
                                    select
                                    f32.const 0x1p+0 (;=1;)
                                    local.get 26
                                    f32.const 0x0p+0 (;=0;)
                                    f32.gt
                                    select
                                    f32.store offset=312
                                    local.get 4
                                    f32.load offset=304
                                    local.tee 32
                                    local.get 4
                                    f32.load offset=296
                                    local.tee 28
                                    f32.sub
                                    local.tee 27
                                    f32.neg
                                    local.set 29
                                    block (result f32)  ;; label = @17
                                      local.get 4
                                      f32.load offset=300
                                      local.tee 26
                                      local.get 4
                                      f32.load offset=292
                                      local.tee 34
                                      f32.sub
                                      local.tee 31
                                      local.get 4
                                      f32.load offset=308
                                      local.tee 36
                                      local.get 26
                                      f32.sub
                                      local.tee 26
                                      f32.neg
                                      local.tee 30
                                      f32.mul
                                      local.get 28
                                      local.get 4
                                      f32.load offset=288
                                      local.tee 35
                                      f32.sub
                                      local.tee 33
                                      local.get 27
                                      f32.mul
                                      f32.sub
                                      f32.const 0x0p+0 (;=0;)
                                      f32.ge
                                      if  ;; label = @18
                                        local.get 33
                                        local.set 28
                                        local.get 29
                                        local.set 26
                                        local.get 30
                                        local.set 27
                                        local.get 31
                                        br 1 (;@17;)
                                      end
                                      local.get 31
                                      local.get 27
                                      f32.mul
                                      local.get 33
                                      local.get 26
                                      f32.mul
                                      f32.sub
                                      f32.const 0x0p+0 (;=0;)
                                      f32.ge
                                      if  ;; label = @18
                                        local.get 31
                                        f32.neg
                                        local.set 28
                                        local.get 30
                                        local.set 26
                                        local.get 33
                                        br 1 (;@17;)
                                      end
                                      local.get 31
                                      local.set 28
                                      local.get 29
                                      local.set 27
                                      local.get 33
                                      f32.neg
                                    end
                                    local.set 30
                                    local.get 4
                                    i32.const 600
                                    i32.add
                                    local.get 4
                                    i32.const 288
                                    i32.add
                                    block (result f32)  ;; label = @17
                                      local.get 32
                                      local.get 35
                                      f32.sub
                                      local.tee 32
                                      local.get 33
                                      local.get 4
                                      f32.load offset=312
                                      local.tee 29
                                      local.get 29
                                      f32.add
                                      local.tee 35
                                      f32.mul
                                      f32.sub
                                      local.get 28
                                      f32.const 0x1p+0 (;=1;)
                                      local.get 28
                                      local.get 28
                                      f32.mul
                                      local.get 30
                                      local.get 30
                                      f32.mul
                                      f32.add
                                      f32.sqrt
                                      f32.div
                                      local.tee 37
                                      f32.mul
                                      local.get 26
                                      f32.const 0x1p+0 (;=1;)
                                      local.get 26
                                      local.get 26
                                      f32.mul
                                      local.get 27
                                      local.get 27
                                      f32.mul
                                      f32.add
                                      f32.sqrt
                                      f32.div
                                      local.tee 26
                                      f32.mul
                                      f32.add
                                      local.tee 28
                                      f32.mul
                                      local.get 36
                                      local.get 34
                                      f32.sub
                                      local.tee 34
                                      local.get 31
                                      local.get 35
                                      f32.mul
                                      f32.sub
                                      local.get 30
                                      local.get 37
                                      f32.mul
                                      local.get 27
                                      local.get 26
                                      f32.mul
                                      f32.add
                                      local.tee 27
                                      f32.mul
                                      f32.add
                                      local.tee 26
                                      local.get 26
                                      local.get 26
                                      f32.mul
                                      local.get 33
                                      local.get 29
                                      f32.mul
                                      local.get 28
                                      f32.mul
                                      local.get 31
                                      local.get 29
                                      f32.mul
                                      local.get 27
                                      f32.mul
                                      f32.add
                                      local.tee 30
                                      local.get 32
                                      local.get 29
                                      f32.const -0x1p+0 (;=-1;)
                                      f32.add
                                      local.tee 29
                                      f32.mul
                                      local.get 28
                                      f32.mul
                                      local.get 34
                                      local.get 29
                                      f32.mul
                                      local.get 27
                                      f32.mul
                                      f32.add
                                      local.tee 27
                                      f32.const -0x1p+2 (;=-4;)
                                      f32.mul
                                      f32.mul
                                      f32.add
                                      f32.sqrt
                                      local.get 26
                                      f32.copysign
                                      f32.add
                                      f32.const -0x1p-1 (;=-0.5;)
                                      f32.mul
                                      local.tee 26
                                      local.get 26
                                      f32.mul
                                      local.get 27
                                      local.get 26
                                      f32.const -0x1p-1 (;=-0.5;)
                                      f32.mul
                                      f32.mul
                                      local.tee 28
                                      f32.add
                                      f32.abs
                                      local.get 27
                                      local.get 30
                                      f32.mul
                                      local.get 28
                                      f32.add
                                      f32.abs
                                      f32.lt
                                      if  ;; label = @18
                                        local.get 26
                                        local.get 27
                                        f32.div
                                        br 1 (;@17;)
                                      end
                                      local.get 30
                                      local.get 26
                                      f32.div
                                    end
                                    local.tee 26
                                    f32.const 0x1p-1 (;=0.5;)
                                    local.get 26
                                    f32.const 0x1p+0 (;=1;)
                                    f32.lt
                                    select
                                    f32.const 0x1p-1 (;=0.5;)
                                    local.get 26
                                    f32.const 0x0p+0 (;=0;)
                                    f32.gt
                                    select
                                    call $fn_3789
                                    local.get 4
                                    i64.load offset=600
                                    local.set 47
                                    local.get 2
                                    i32.const 1065353216
                                    i32.store offset=28
                                    local.get 2
                                    i32.load offset=40
                                    local.tee 3
                                    f32.load
                                    f32.const 0x1p+0 (;=1;)
                                    f32.lt
                                    if  ;; label = @17
                                      local.get 3
                                      i32.const 1065353216
                                      i32.store
                                    end
                                    local.get 2
                                    f32.load offset=32
                                    local.tee 26
                                    local.get 3
                                    f32.load offset=4
                                    f32.gt
                                    if  ;; label = @17
                                      local.get 3
                                      local.get 26
                                      f32.store offset=4
                                    end
                                    local.get 2
                                    i32.load offset=36
                                    local.tee 5
                                    local.get 3
                                    i32.load offset=8
                                    i32.gt_s
                                    if  ;; label = @17
                                      local.get 3
                                      local.get 5
                                      i32.store offset=8
                                    end
                                    block  ;; label = @17
                                      local.get 2
                                      local.get 2
                                      i32.load offset=64
                                      local.tee 3
                                      local.get 2
                                      i32.load offset=68
                                      i32.ge_s
                                      if (result i32)  ;; label = @18
                                        local.get 11
                                        call $fn_306
                                        i32.eqz
                                        br_if 1 (;@17;)
                                        local.get 2
                                        i32.load offset=64
                                      else
                                        local.get 3
                                      end
                                      i32.const 1
                                      i32.add
                                      i32.store offset=64
                                      local.get 2
                                      local.get 2
                                      i32.load offset=60
                                      local.tee 3
                                      local.get 2
                                      i32.load offset=52
                                      i32.add
                                      i32.store offset=60
                                      local.get 3
                                      i32.eqz
                                      br_if 0 (;@17;)
                                      local.get 3
                                      local.get 47
                                      i64.store offset=32 align=1
                                      local.get 3
                                      local.get 47
                                      i64.store offset=24 align=1
                                      local.get 3
                                      local.get 47
                                      i64.store offset=16 align=1
                                      local.get 3
                                      local.get 47
                                      i64.store offset=8 align=1
                                      local.get 3
                                      local.get 47
                                      i64.store align=1
                                      local.get 2
                                      i32.load8_u offset=184
                                      i32.const 1
                                      i32.ne
                                      if (result i32)  ;; label = @18
                                        local.get 3
                                        i32.const 40
                                        i32.add
                                      else
                                        local.get 3
                                        local.get 2
                                        i64.load offset=176
                                        i64.store offset=40 align=1
                                        local.get 3
                                        i32.const 48
                                        i32.add
                                      end
                                      local.set 5
                                      block  ;; label = @18
                                        local.get 2
                                        i32.load8_u offset=208
                                        i32.const 1
                                        i32.ne
                                        br_if 0 (;@18;)
                                        local.get 5
                                        local.get 2
                                        i32.load offset=188
                                        i32.store align=1
                                        local.get 2
                                        i32.load8_u offset=204
                                        i32.const 1
                                        i32.ne
                                        if  ;; label = @19
                                          local.get 5
                                          i32.const 4
                                          i32.add
                                          local.set 5
                                          br 1 (;@18;)
                                        end
                                        local.get 5
                                        local.get 2
                                        i32.load offset=192
                                        i32.store offset=4 align=1
                                        local.get 5
                                        local.get 2
                                        i32.load offset=196
                                        i32.store offset=8 align=1
                                        local.get 5
                                        local.get 2
                                        i32.load offset=200
                                        i32.store offset=12 align=1
                                        local.get 5
                                        i32.const 16
                                        i32.add
                                        local.set 5
                                      end
                                      local.get 2
                                      i32.load8_u
                                      i32.const 32
                                      i32.and
                                      i32.eqz
                                      br_if 0 (;@17;)
                                      local.get 5
                                      i32.const 0
                                      i32.store align=1
                                    end
                                    local.get 1
                                    i64.load align=4
                                    local.set 48
                                    local.get 4
                                    i64.load offset=600
                                    local.set 47
                                    local.get 2
                                    i32.const 0
                                    i32.store offset=88
                                    local.get 2
                                    i32.const 1065353216
                                    i32.store offset=28
                                    block  ;; label = @17
                                      local.get 47
                                      i32.wrap_i64
                                      local.tee 6
                                      f32.reinterpret_i32
                                      local.tee 26
                                      local.get 48
                                      i32.wrap_i64
                                      local.tee 7
                                      f32.reinterpret_i32
                                      f32.eq
                                      local.get 47
                                      i64.const 32
                                      i64.shr_u
                                      i32.wrap_i64
                                      local.tee 8
                                      f32.reinterpret_i32
                                      local.tee 27
                                      local.get 48
                                      i64.const 32
                                      i64.shr_u
                                      i32.wrap_i64
                                      local.tee 10
                                      f32.reinterpret_i32
                                      f32.eq
                                      i32.and
                                      br_if 0 (;@17;)
                                      block  ;; label = @18
                                        local.get 2
                                        f32.load offset=92
                                        f32.const 0x0p+0 (;=0;)
                                        f32.lt
                                        if  ;; label = @19
                                          local.get 2
                                          i32.const 1065353216
                                          i32.store offset=92
                                          local.get 0
                                          local.set 5
                                          br 1 (;@18;)
                                        end
                                        local.get 2
                                        i32.load offset=40
                                        local.tee 3
                                        f32.load
                                        f32.const 0x1p+0 (;=1;)
                                        f32.lt
                                        if  ;; label = @19
                                          local.get 3
                                          i32.const 1065353216
                                          i32.store
                                        end
                                        local.get 2
                                        f32.load offset=32
                                        local.tee 28
                                        local.get 3
                                        f32.load offset=4
                                        f32.gt
                                        if  ;; label = @19
                                          local.get 3
                                          local.get 28
                                          f32.store offset=4
                                        end
                                        local.get 2
                                        i32.load offset=36
                                        local.tee 5
                                        local.get 3
                                        i32.load offset=8
                                        i32.gt_s
                                        if  ;; label = @19
                                          local.get 3
                                          local.get 5
                                          i32.store offset=8
                                        end
                                        local.get 2
                                        local.get 2
                                        i32.load offset=64
                                        local.tee 3
                                        local.get 2
                                        i32.load offset=68
                                        i32.ge_s
                                        if (result i32)  ;; label = @19
                                          local.get 11
                                          call $fn_306
                                          i32.eqz
                                          br_if 2 (;@17;)
                                          local.get 2
                                          i32.load offset=64
                                        else
                                          local.get 3
                                        end
                                        i32.const 1
                                        i32.add
                                        i32.store offset=64
                                        local.get 2
                                        local.get 2
                                        i32.load offset=60
                                        local.tee 5
                                        local.get 2
                                        i32.load offset=52
                                        i32.add
                                        i32.store offset=60
                                        local.get 5
                                        i32.eqz
                                        br_if 1 (;@17;)
                                      end
                                      local.get 5
                                      local.get 47
                                      i64.store offset=24 align=1
                                      local.get 5
                                      local.get 8
                                      i32.store offset=20 align=1
                                      local.get 5
                                      local.get 6
                                      i32.store offset=16 align=1
                                      local.get 5
                                      local.get 10
                                      i32.store offset=12 align=1
                                      local.get 5
                                      local.get 7
                                      i32.store offset=8 align=1
                                      local.get 5
                                      local.get 10
                                      i32.store offset=4 align=1
                                      local.get 5
                                      local.get 7
                                      i32.store align=1
                                      local.get 5
                                      local.get 2
                                      i64.load offset=164 align=4
                                      i64.store offset=32 align=1
                                      local.get 2
                                      i32.load8_u offset=184
                                      i32.const 1
                                      i32.ne
                                      if (result i32)  ;; label = @18
                                        local.get 5
                                        i32.const 40
                                        i32.add
                                      else
                                        local.get 5
                                        local.get 2
                                        i64.load offset=176
                                        i64.store offset=40 align=1
                                        local.get 5
                                        i32.const 48
                                        i32.add
                                      end
                                      local.set 5
                                      block  ;; label = @18
                                        local.get 2
                                        i32.load8_u offset=208
                                        i32.const 1
                                        i32.ne
                                        br_if 0 (;@18;)
                                        local.get 5
                                        local.get 2
                                        i32.load offset=188
                                        i32.store align=1
                                        local.get 2
                                        i32.load8_u offset=204
                                        i32.const 1
                                        i32.ne
                                        if  ;; label = @19
                                          local.get 5
                                          i32.const 4
                                          i32.add
                                          local.set 5
                                          br 1 (;@18;)
                                        end
                                        local.get 5
                                        local.get 2
                                        i32.load offset=192
                                        i32.store offset=4 align=1
                                        local.get 5
                                        local.get 2
                                        i32.load offset=196
                                        i32.store offset=8 align=1
                                        local.get 5
                                        local.get 2
                                        i32.load offset=200
                                        i32.store offset=12 align=1
                                        local.get 5
                                        i32.const 16
                                        i32.add
                                        local.set 5
                                      end
                                      local.get 2
                                      i32.load8_u
                                      i32.const 32
                                      i32.and
                                      if  ;; label = @18
                                        local.get 5
                                        i32.const 0
                                        i32.store align=1
                                      end
                                      local.get 2
                                      local.get 8
                                      i32.store offset=84
                                      local.get 2
                                      local.get 6
                                      i32.store offset=80
                                      local.get 2
                                      local.get 47
                                      local.get 47
                                      local.get 48
                                      local.get 27
                                      local.get 27
                                      f32.ne
                                      select
                                      local.get 26
                                      local.get 26
                                      f32.ne
                                      select
                                      i64.store offset=164 align=4
                                    end
                                    local.get 1
                                    i64.load offset=16 align=4
                                    local.set 47
                                    local.get 4
                                    i64.load offset=600
                                    local.set 48
                                    local.get 2
                                    i32.const 0
                                    i32.store offset=88
                                    local.get 2
                                    i32.const 1065353216
                                    i32.store offset=28
                                    local.get 47
                                    i32.wrap_i64
                                    local.tee 3
                                    f32.reinterpret_i32
                                    local.tee 26
                                    local.get 48
                                    i32.wrap_i64
                                    local.tee 5
                                    f32.reinterpret_i32
                                    f32.eq
                                    local.get 47
                                    i64.const 32
                                    i64.shr_u
                                    i32.wrap_i64
                                    local.tee 6
                                    f32.reinterpret_i32
                                    local.tee 27
                                    local.get 48
                                    i64.const 32
                                    i64.shr_u
                                    i32.wrap_i64
                                    local.tee 7
                                    f32.reinterpret_i32
                                    f32.eq
                                    i32.and
                                    br_if 9 (;@7;)
                                    block  ;; label = @17
                                      local.get 2
                                      f32.load offset=92
                                      f32.const 0x0p+0 (;=0;)
                                      f32.lt
                                      if  ;; label = @18
                                        local.get 2
                                        i32.const 1065353216
                                        i32.store offset=92
                                        local.get 0
                                        local.set 1
                                        br 1 (;@17;)
                                      end
                                      local.get 2
                                      i32.load offset=40
                                      local.tee 1
                                      f32.load
                                      f32.const 0x1p+0 (;=1;)
                                      f32.lt
                                      if  ;; label = @18
                                        local.get 1
                                        i32.const 1065353216
                                        i32.store
                                      end
                                      local.get 2
                                      f32.load offset=32
                                      local.tee 28
                                      local.get 1
                                      f32.load offset=4
                                      f32.gt
                                      if  ;; label = @18
                                        local.get 1
                                        local.get 28
                                        f32.store offset=4
                                      end
                                      local.get 2
                                      i32.load offset=36
                                      local.tee 8
                                      local.get 1
                                      i32.load offset=8
                                      i32.gt_s
                                      if  ;; label = @18
                                        local.get 1
                                        local.get 8
                                        i32.store offset=8
                                      end
                                      local.get 2
                                      local.get 2
                                      i32.load offset=64
                                      local.tee 1
                                      local.get 2
                                      i32.load offset=68
                                      i32.ge_s
                                      if (result i32)  ;; label = @18
                                        local.get 11
                                        call $fn_306
                                        i32.eqz
                                        br_if 11 (;@7;)
                                        local.get 2
                                        i32.load offset=64
                                      else
                                        local.get 1
                                      end
                                      i32.const 1
                                      i32.add
                                      i32.store offset=64
                                      local.get 2
                                      local.get 2
                                      i32.load offset=60
                                      local.tee 1
                                      local.get 2
                                      i32.load offset=52
                                      i32.add
                                      i32.store offset=60
                                      local.get 1
                                      i32.eqz
                                      br_if 10 (;@7;)
                                    end
                                    local.get 1
                                    local.get 47
                                    i64.store offset=24 align=1
                                    local.get 1
                                    local.get 6
                                    i32.store offset=20 align=1
                                    local.get 1
                                    local.get 3
                                    i32.store offset=16 align=1
                                    local.get 1
                                    local.get 7
                                    i32.store offset=12 align=1
                                    local.get 1
                                    local.get 5
                                    i32.store offset=8 align=1
                                    local.get 1
                                    local.get 7
                                    i32.store offset=4 align=1
                                    local.get 1
                                    local.get 5
                                    i32.store align=1
                                    local.get 1
                                    local.get 2
                                    i64.load offset=164 align=4
                                    i64.store offset=32 align=1
                                    local.get 2
                                    i32.load8_u offset=184
                                    i32.const 1
                                    i32.ne
                                    if (result i32)  ;; label = @17
                                      local.get 1
                                      i32.const 40
                                      i32.add
                                    else
                                      local.get 1
                                      local.get 2
                                      i64.load offset=176
                                      i64.store offset=40 align=1
                                      local.get 1
                                      i32.const 48
                                      i32.add
                                    end
                                    local.set 1
                                    block  ;; label = @17
                                      local.get 2
                                      i32.load8_u offset=208
                                      i32.const 1
                                      i32.ne
                                      br_if 0 (;@17;)
                                      local.get 1
                                      local.get 2
                                      i32.load offset=188
                                      i32.store align=1
                                      local.get 2
                                      i32.load8_u offset=204
                                      i32.const 1
                                      i32.ne
                                      if  ;; label = @18
                                        local.get 1
                                        i32.const 4
                                        i32.add
                                        local.set 1
                                        br 1 (;@17;)
                                      end
                                      local.get 1
                                      local.get 2
                                      i32.load offset=192
                                      i32.store offset=4 align=1
                                      local.get 1
                                      local.get 2
                                      i32.load offset=196
                                      i32.store offset=8 align=1
                                      local.get 1
                                      local.get 2
                                      i32.load offset=200
                                      i32.store offset=12 align=1
                                      local.get 1
                                      i32.const 16
                                      i32.add
                                      local.set 1
                                    end
                                    local.get 2
                                    i32.load8_u
                                    i32.const 32
                                    i32.and
                                    if  ;; label = @17
                                      local.get 1
                                      i32.const 0
                                      i32.store align=1
                                    end
                                    local.get 2
                                    local.get 6
                                    i32.store offset=84
                                    local.get 2
                                    local.get 3
                                    i32.store offset=80
                                    local.get 2
                                    local.get 47
                                    local.get 47
                                    local.get 48
                                    local.get 27
                                    local.get 27
                                    f32.ne
                                    select
                                    local.get 26
                                    local.get 26
                                    f32.ne
                                    select
                                    i64.store offset=164 align=4
                                    br 9 (;@7;)
                                  end
                                  block  ;; label = @16
                                    local.get 2
                                    v128.load64_zero offset=12 align=4
                                    local.tee 53
                                    local.get 52
                                    f32x4.mul
                                    local.get 51
                                    i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
                                    local.get 23
                                    local.get 2
                                    v128.load offset=8 align=8
                                    v128.load32_lane 1
                                    local.tee 55
                                    local.get 52
                                    f32x4.mul
                                    f32x4.add
                                    local.tee 52
                                    local.get 53
                                    local.get 51
                                    f32x4.mul
                                    local.get 51
                                    i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
                                    local.get 55
                                    local.get 51
                                    f32x4.mul
                                    f32x4.add
                                    local.tee 54
                                    local.get 53
                                    local.get 51
                                    local.get 51
                                    i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
                                    local.tee 53
                                    f32x4.mul
                                    local.get 51
                                    i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
                                    local.get 55
                                    local.get 53
                                    f32x4.mul
                                    f32x4.add
                                    local.tee 53
                                    f32x4.pmin
                                    local.get 52
                                    f32x4.pmin
                                    local.get 54
                                    local.get 53
                                    f32x4.pmax
                                    local.get 52
                                    f32x4.pmax
                                    f32x4.add
                                    v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
                                    f32x4.mul
                                    local.tee 52
                                    f32x4.sub
                                    local.tee 55
                                    local.get 54
                                    local.get 52
                                    f32x4.sub
                                    local.tee 54
                                    local.get 3
                                    local.get 19
                                    i32.add
                                    i32.load
                                    f32.load
                                    local.tee 27
                                    f32.const -0x1p+1 (;=-2;)
                                    f32.mul
                                    local.tee 26
                                    f32x4.splat
                                    local.get 53
                                    local.get 52
                                    f32x4.sub
                                    local.tee 52
                                    f32x4.mul
                                    f32x4.add
                                    f32x4.add
                                    local.tee 53
                                    local.get 53
                                    f32x4.mul
                                    local.tee 53
                                    f32x4.extract_lane 0
                                    local.get 53
                                    f32x4.extract_lane 1
                                    f32.add
                                    f32.sqrt
                                    f32.const 0x1p+2 (;=4;)
                                    f32.mul
                                    v128.const i32x4 0x00000000 0x40800000 0x00000000 0x00000000
                                    local.get 26
                                    f32.const 0x1p+1 (;=2;)
                                    f32.add
                                    f32.abs
                                    f32x4.replace_lane 0
                                    local.get 55
                                    local.get 55
                                    f32x4.mul
                                    local.tee 53
                                    f32x4.extract_lane 0
                                    local.get 53
                                    f32x4.extract_lane 1
                                    f32.add
                                    local.tee 26
                                    local.get 52
                                    local.get 52
                                    f32x4.mul
                                    local.tee 52
                                    f32x4.extract_lane 0
                                    local.get 52
                                    f32x4.extract_lane 1
                                    f32.add
                                    local.tee 34
                                    local.get 26
                                    local.get 34
                                    f32.gt
                                    select
                                    local.tee 26
                                    local.get 54
                                    local.get 54
                                    f32x4.mul
                                    local.tee 52
                                    f32x4.extract_lane 0
                                    local.get 52
                                    f32x4.extract_lane 1
                                    f32.add
                                    local.tee 34
                                    local.get 26
                                    local.get 34
                                    f32.gt
                                    select
                                    f32.sqrt
                                    f32.const 0x1p+2 (;=4;)
                                    f32.mul
                                    f32.const -0x1p+0 (;=-1;)
                                    f32.add
                                    f32x4.splat
                                    local.get 27
                                    f32x4.replace_lane 1
                                    local.tee 52
                                    f32.const 0x1p+0 (;=1;)
                                    f32x4.replace_lane 1
                                    local.get 52
                                    f32.const 0x0p+0 (;=0;)
                                    f32x4.replace_lane 0
                                    local.get 52
                                    v128.const i32x4 0x00000000 0x3f800000 0x00000000 0x00000000
                                    f32x4.gt
                                    v128.bitselect
                                    f32x4.mul
                                    local.tee 52
                                    f32x4.extract_lane 0
                                    f32.add
                                    local.get 52
                                    f32x4.extract_lane 1
                                    f32.div
                                    local.tee 26
                                    local.get 26
                                    f32.mul
                                    local.tee 26
                                    f32.const 0x1p+20 (;=1.04858e+06;)
                                    f32.le
                                    if  ;; label = @17
                                      local.get 2
                                      local.get 26
                                      f32.const 0x1p+0 (;=1;)
                                      local.get 26
                                      f32.const 0x1p+0 (;=1;)
                                      f32.gt
                                      select
                                      local.tee 26
                                      f32.store offset=28
                                      br 1 (;@16;)
                                    end
                                    local.get 2
                                    i32.const 1233125376
                                    i32.store offset=28
                                    f32.const 0x1p+40 (;=1.09951e+12;)
                                    local.get 26
                                    local.get 26
                                    f32.const 0x1p+40 (;=1.09951e+12;)
                                    f32.gt
                                    select
                                    f32.const 0x1p-20 (;=9.53674e-07;)
                                    f32.mul
                                    f32.sqrt
                                    f32.sqrt
                                    f32.ceil
                                    local.tee 26
                                    f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                                    local.get 26
                                    f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                                    f32.lt
                                    select
                                    local.tee 26
                                    f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                                    local.get 26
                                    f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                                    f32.gt
                                    select
                                    i32.trunc_sat_f32_s
                                    local.tee 1
                                    br_if 3 (;@13;)
                                    f32.const 0x1p+20 (;=1.04858e+06;)
                                    local.set 26
                                  end
                                  local.get 2
                                  i32.const 1065353216
                                  i32.store offset=88
                                  block  ;; label = @16
                                    local.get 30
                                    local.get 33
                                    f32.ne
                                    br_if 0 (;@16;)
                                    local.get 29
                                    local.get 30
                                    f32.ne
                                    br_if 0 (;@16;)
                                    local.get 31
                                    local.get 32
                                    f32.ne
                                    br_if 0 (;@16;)
                                    local.get 28
                                    local.get 31
                                    f32.eq
                                    br_if 9 (;@7;)
                                  end
                                  block  ;; label = @16
                                    local.get 2
                                    f32.load offset=92
                                    f32.const 0x0p+0 (;=0;)
                                    f32.lt
                                    if  ;; label = @17
                                      local.get 2
                                      local.get 26
                                      f32.store offset=92
                                      local.get 0
                                      local.set 1
                                      br 1 (;@16;)
                                    end
                                    local.get 2
                                    i32.load offset=40
                                    local.tee 1
                                    f32.load
                                    local.get 26
                                    f32.lt
                                    if  ;; label = @17
                                      local.get 1
                                      local.get 26
                                      f32.store
                                    end
                                    local.get 2
                                    f32.load offset=32
                                    local.tee 26
                                    local.get 1
                                    f32.load offset=4
                                    f32.gt
                                    if  ;; label = @17
                                      local.get 1
                                      local.get 26
                                      f32.store offset=4
                                    end
                                    local.get 2
                                    i32.load offset=36
                                    local.tee 3
                                    local.get 1
                                    i32.load offset=8
                                    i32.gt_s
                                    if  ;; label = @17
                                      local.get 1
                                      local.get 3
                                      i32.store offset=8
                                    end
                                    local.get 2
                                    local.get 2
                                    i32.load offset=64
                                    local.tee 1
                                    local.get 2
                                    i32.load offset=68
                                    i32.ge_s
                                    if (result i32)  ;; label = @17
                                      local.get 11
                                      call $fn_306
                                      i32.eqz
                                      br_if 10 (;@7;)
                                      local.get 2
                                      i32.load offset=64
                                    else
                                      local.get 1
                                    end
                                    i32.const 1
                                    i32.add
                                    i32.store offset=64
                                    local.get 2
                                    local.get 2
                                    i32.load offset=60
                                    local.tee 1
                                    local.get 2
                                    i32.load offset=52
                                    i32.add
                                    i32.store offset=60
                                    local.get 1
                                    i32.eqz
                                    br_if 9 (;@7;)
                                  end
                                  local.get 1
                                  i32.const 2139095040
                                  i32.store offset=28 align=1
                                  local.get 1
                                  local.get 27
                                  f32.store offset=24 align=1
                                  local.get 1
                                  local.get 28
                                  f32.store offset=20 align=1
                                  local.get 1
                                  local.get 29
                                  f32.store offset=16 align=1
                                  local.get 1
                                  local.get 51
                                  v128.store align=1
                                  local.get 1
                                  local.get 2
                                  i64.load offset=164 align=4
                                  i64.store offset=32 align=1
                                  local.get 2
                                  i32.load8_u offset=184
                                  i32.const 1
                                  i32.ne
                                  if (result i32)  ;; label = @16
                                    local.get 1
                                    i32.const 40
                                    i32.add
                                  else
                                    local.get 1
                                    local.get 2
                                    i64.load offset=176
                                    i64.store offset=40 align=1
                                    local.get 1
                                    i32.const 48
                                    i32.add
                                  end
                                  local.set 1
                                  block  ;; label = @16
                                    local.get 2
                                    i32.load8_u offset=208
                                    i32.const 1
                                    i32.ne
                                    br_if 0 (;@16;)
                                    local.get 1
                                    local.get 2
                                    i32.load offset=188
                                    i32.store align=1
                                    local.get 2
                                    i32.load8_u offset=204
                                    i32.const 1
                                    i32.ne
                                    if  ;; label = @17
                                      local.get 1
                                      i32.const 4
                                      i32.add
                                      local.set 1
                                      br 1 (;@16;)
                                    end
                                    local.get 1
                                    local.get 2
                                    i32.load offset=192
                                    i32.store offset=4 align=1
                                    local.get 1
                                    local.get 2
                                    i32.load offset=196
                                    i32.store offset=8 align=1
                                    local.get 1
                                    local.get 2
                                    i32.load offset=200
                                    i32.store offset=12 align=1
                                    local.get 1
                                    i32.const 16
                                    i32.add
                                    local.set 1
                                  end
                                  local.get 2
                                  i32.load8_u
                                  i32.const 32
                                  i32.and
                                  if  ;; label = @16
                                    local.get 1
                                    i32.const 1065353216
                                    i32.store align=1
                                  end
                                  local.get 2
                                  local.get 28
                                  f32.store offset=84
                                  local.get 2
                                  local.get 29
                                  f32.store offset=80
                                  local.get 2
                                  local.get 29
                                  i32.reinterpret_f32
                                  i64.extend_i32_u
                                  local.get 28
                                  i32.reinterpret_f32
                                  i64.extend_i32_u
                                  i64.const 32
                                  i64.shl
                                  i64.or
                                  local.get 30
                                  i32.reinterpret_f32
                                  i64.extend_i32_u
                                  local.get 31
                                  i32.reinterpret_f32
                                  i64.extend_i32_u
                                  i64.const 32
                                  i64.shl
                                  i64.or
                                  local.tee 47
                                  local.get 47
                                  local.get 33
                                  i32.reinterpret_f32
                                  i64.extend_i32_u
                                  local.get 32
                                  i32.reinterpret_f32
                                  i64.extend_i32_u
                                  i64.const 32
                                  i64.shl
                                  i64.or
                                  local.get 28
                                  local.get 31
                                  f32.ne
                                  select
                                  local.get 29
                                  local.get 30
                                  f32.ne
                                  select
                                  local.get 29
                                  local.get 29
                                  f32.ne
                                  local.get 28
                                  local.get 28
                                  f32.ne
                                  i32.or
                                  select
                                  i64.store offset=164 align=4
                                  br 8 (;@7;)
                                end
                                block  ;; label = @15
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      block (result i32)  ;; label = @18
                                        block  ;; label = @19
                                          local.get 1
                                          v128.load64_zero offset=8 align=1
                                          local.tee 53
                                          local.get 1
                                          v128.load64_zero align=1
                                          local.tee 52
                                          f32x4.sub
                                          local.tee 51
                                          f32x4.extract_lane 1
                                          local.tee 30
                                          local.get 1
                                          v128.load64_zero offset=24 align=1
                                          local.get 52
                                          f32x4.sub
                                          local.get 1
                                          v128.load64_zero offset=16 align=1
                                          local.tee 55
                                          local.get 53
                                          f32x4.sub
                                          local.tee 54
                                          v128.const i32x4 0xc0400000 0xc0400000 0xc0400000 0xc0400000
                                          f32x4.mul
                                          f32x4.add
                                          local.tee 53
                                          f32x4.extract_lane 0
                                          local.tee 26
                                          f32.mul
                                          local.get 51
                                          f32x4.extract_lane 0
                                          local.tee 31
                                          local.get 53
                                          f32x4.extract_lane 1
                                          local.tee 29
                                          f32.mul
                                          f32.sub
                                          f32.const -0x1p-1 (;=-0.5;)
                                          f32.mul
                                          local.tee 27
                                          local.get 27
                                          f32.mul
                                          local.get 30
                                          local.get 54
                                          local.get 51
                                          f32x4.sub
                                          local.tee 54
                                          f32x4.extract_lane 0
                                          local.tee 33
                                          f32.mul
                                          local.get 31
                                          local.get 54
                                          f32x4.extract_lane 1
                                          local.tee 32
                                          f32.mul
                                          f32.sub
                                          local.tee 28
                                          local.get 32
                                          local.get 26
                                          f32.mul
                                          local.get 33
                                          local.get 29
                                          f32.mul
                                          f32.sub
                                          local.tee 26
                                          f32.mul
                                          f32.sub
                                          local.tee 29
                                          local.get 26
                                          f32.const 0x1p-12 (;=0.000244141;)
                                          f32.mul
                                          local.tee 34
                                          local.get 34
                                          f32.mul
                                          local.tee 34
                                          f32.neg
                                          local.tee 36
                                          f32.lt
                                          if  ;; label = @20
                                            local.get 4
                                            i32.const 0
                                            i32.store8 offset=279
                                            i32.const 0
                                            local.get 28
                                            local.get 27
                                            f32.div
                                            local.tee 27
                                            f32.const -0x1p-11 (;=-0.000488281;)
                                            f32.add
                                            i32.reinterpret_f32
                                            i32.const 1065336831
                                            i32.gt_u
                                            br_if 2 (;@18;)
                                            drop
                                            br 1 (;@19;)
                                          end
                                          local.get 4
                                          local.get 29
                                          local.get 34
                                          f32.le
                                          local.tee 3
                                          i32.store8 offset=279
                                          local.get 3
                                          if  ;; label = @20
                                            block  ;; label = @21
                                              block  ;; label = @22
                                                local.get 28
                                                f32.const 0x0p+0 (;=0;)
                                                f32.ne
                                                br_if 0 (;@22;)
                                                local.get 26
                                                f32.const 0x0p+0 (;=0;)
                                                f32.ne
                                                br_if 0 (;@22;)
                                                local.get 27
                                                f32.const 0x0p+0 (;=0;)
                                                f32.eq
                                                br_if 1 (;@21;)
                                              end
                                              i32.const 0
                                              local.get 27
                                              local.get 26
                                              f32.div
                                              local.tee 27
                                              f32.const -0x1p-11 (;=-0.000488281;)
                                              f32.add
                                              i32.reinterpret_f32
                                              i32.const 1065336831
                                              i32.gt_u
                                              br_if 3 (;@18;)
                                              drop
                                              br 2 (;@19;)
                                            end
                                            i32.const 0
                                            local.get 36
                                            local.get 55
                                            local.get 52
                                            f32x4.sub
                                            local.get 51
                                            local.get 51
                                            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                                            f32x4.eq
                                            v128.bitselect
                                            local.tee 51
                                            f32x4.extract_lane 0
                                            local.tee 26
                                            local.get 33
                                            f32.mul
                                            local.get 51
                                            f32x4.extract_lane 1
                                            local.tee 28
                                            local.get 32
                                            f32.mul
                                            f32.add
                                            local.tee 27
                                            local.get 27
                                            f32.mul
                                            local.get 31
                                            local.get 26
                                            f32.mul
                                            local.get 30
                                            local.get 28
                                            f32.mul
                                            f32.add
                                            local.tee 28
                                            local.get 51
                                            local.get 53
                                            f32x4.mul
                                            local.tee 51
                                            f32x4.extract_lane 0
                                            local.get 51
                                            f32x4.extract_lane 1
                                            f32.add
                                            local.tee 26
                                            f32.mul
                                            f32.sub
                                            local.tee 29
                                            f32.gt
                                            br_if 2 (;@18;)
                                            drop
                                            f32.const 0x0p+0 (;=0;)
                                            local.get 29
                                            local.get 29
                                            f32.const 0x0p+0 (;=0;)
                                            f32.lt
                                            select
                                            local.set 29
                                            local.get 27
                                            f32.neg
                                            local.set 27
                                          end
                                          local.get 28
                                          local.get 27
                                          local.get 29
                                          f32.sqrt
                                          local.get 27
                                          f32.copysign
                                          f32.add
                                          local.tee 28
                                          f32.div
                                          local.tee 27
                                          f32.const 0x1.ffcp-1 (;=0.999512;)
                                          f32.lt
                                          local.get 27
                                          f32.const 0x1p-11 (;=0.000488281;)
                                          f32.gt
                                          i32.and
                                          local.set 3
                                          block  ;; label = @20
                                            local.get 28
                                            local.get 26
                                            f32.div
                                            local.tee 26
                                            f32.const 0x1.ffcp-1 (;=0.999512;)
                                            f32.lt
                                            i32.eqz
                                            br_if 0 (;@20;)
                                            local.get 26
                                            f32.const 0x1p-11 (;=0.000488281;)
                                            f32.gt
                                            i32.eqz
                                            br_if 0 (;@20;)
                                            local.get 3
                                            i32.eqz
                                            local.get 26
                                            local.get 27
                                            f32.eq
                                            i32.or
                                            i32.eqz
                                            if  ;; label = @21
                                              local.get 4
                                              local.get 26
                                              local.get 27
                                              local.get 26
                                              local.get 27
                                              f32.gt
                                              local.tee 3
                                              select
                                              f32.store offset=284 align=1
                                              local.get 4
                                              local.get 27
                                              local.get 26
                                              local.get 3
                                              select
                                              f32.store offset=280 align=1
                                              i32.const 2
                                              br 3 (;@18;)
                                            end
                                            local.get 4
                                            local.get 26
                                            f32.store offset=280
                                            i32.const 1
                                            br 2 (;@18;)
                                          end
                                          i32.const 0
                                          local.get 3
                                          i32.eqz
                                          br_if 1 (;@18;)
                                          drop
                                        end
                                        local.get 4
                                        local.get 27
                                        f32.store offset=280
                                        i32.const 1
                                      end
                                      br_table 0 (;@17;) 1 (;@16;) 2 (;@15;)
                                    end
                                    local.get 1
                                    i32.load offset=16 align=1
                                    local.tee 3
                                    i64.extend_i32_u
                                    local.get 1
                                    i32.load offset=20 align=1
                                    local.tee 5
                                    i64.extend_i32_u
                                    i64.const 32
                                    i64.shl
                                    i64.or
                                    local.set 47
                                    local.get 1
                                    i32.load offset=24 align=1
                                    local.tee 6
                                    i64.extend_i32_u
                                    local.get 1
                                    i32.load offset=28 align=1
                                    local.tee 7
                                    i64.extend_i32_u
                                    i64.const 32
                                    i64.shl
                                    i64.or
                                    local.set 49
                                    local.get 1
                                    v128.load align=1
                                    local.tee 51
                                    i32x4.extract_lane 1
                                    local.tee 1
                                    i64.extend_i32_u
                                    i64.const 32
                                    i64.shl
                                    local.get 51
                                    i32x4.extract_lane 0
                                    local.tee 8
                                    i64.extend_i32_u
                                    i64.or
                                    local.set 50
                                    local.get 51
                                    i32x4.extract_lane 2
                                    local.tee 10
                                    i64.extend_i32_u
                                    local.get 51
                                    i32x4.extract_lane 3
                                    local.tee 14
                                    i64.extend_i32_u
                                    i64.const 32
                                    i64.shl
                                    i64.or
                                    local.set 48
                                    block  ;; label = @17
                                      local.get 10
                                      f32.reinterpret_i32
                                      local.tee 29
                                      local.get 3
                                      f32.reinterpret_i32
                                      local.tee 27
                                      local.get 27
                                      f32.add
                                      f32.sub
                                      local.get 6
                                      f32.reinterpret_i32
                                      local.tee 31
                                      f32.add
                                      local.tee 26
                                      local.get 2
                                      f32.load offset=8
                                      local.tee 32
                                      f32.mul
                                      local.get 14
                                      f32.reinterpret_i32
                                      local.tee 30
                                      local.get 5
                                      f32.reinterpret_i32
                                      local.tee 28
                                      local.get 28
                                      f32.add
                                      f32.sub
                                      local.get 7
                                      f32.reinterpret_i32
                                      local.tee 33
                                      f32.add
                                      local.tee 34
                                      local.get 2
                                      f32.load offset=16
                                      local.tee 36
                                      f32.mul
                                      f32.add
                                      local.tee 35
                                      local.get 35
                                      f32.mul
                                      local.get 26
                                      local.get 2
                                      f32.load offset=12
                                      local.tee 26
                                      f32.mul
                                      local.get 34
                                      local.get 2
                                      f32.load offset=20
                                      local.tee 34
                                      f32.mul
                                      f32.add
                                      local.tee 35
                                      local.get 35
                                      f32.mul
                                      f32.add
                                      local.tee 35
                                      local.get 8
                                      f32.reinterpret_i32
                                      local.tee 37
                                      local.get 29
                                      local.get 29
                                      f32.add
                                      f32.sub
                                      local.get 27
                                      f32.add
                                      local.tee 38
                                      local.get 32
                                      f32.mul
                                      local.get 1
                                      f32.reinterpret_i32
                                      local.tee 32
                                      local.get 30
                                      local.get 30
                                      f32.add
                                      f32.sub
                                      local.get 28
                                      f32.add
                                      local.tee 39
                                      local.get 36
                                      f32.mul
                                      f32.add
                                      local.tee 36
                                      local.get 36
                                      f32.mul
                                      local.get 38
                                      local.get 26
                                      f32.mul
                                      local.get 39
                                      local.get 34
                                      f32.mul
                                      f32.add
                                      local.tee 26
                                      local.get 26
                                      f32.mul
                                      f32.add
                                      local.tee 26
                                      local.get 26
                                      local.get 35
                                      f32.lt
                                      select
                                      f32.const 0x1.2p+3 (;=9;)
                                      f32.mul
                                      local.tee 26
                                      f32.const 0x1p+20 (;=1.04858e+06;)
                                      f32.le
                                      if  ;; label = @18
                                        local.get 2
                                        local.get 26
                                        f32.const 0x1p+0 (;=1;)
                                        local.get 26
                                        f32.const 0x1p+0 (;=1;)
                                        f32.gt
                                        select
                                        local.tee 26
                                        f32.store offset=28
                                        br 1 (;@17;)
                                      end
                                      local.get 2
                                      i32.const 1233125376
                                      i32.store offset=28
                                      f32.const 0x1p+40 (;=1.09951e+12;)
                                      local.get 26
                                      local.get 26
                                      f32.const 0x1p+40 (;=1.09951e+12;)
                                      f32.gt
                                      select
                                      f32.const 0x1p-20 (;=9.53674e-07;)
                                      f32.mul
                                      f32.sqrt
                                      f32.sqrt
                                      f32.ceil
                                      local.tee 26
                                      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                                      local.get 26
                                      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                                      f32.lt
                                      select
                                      local.tee 26
                                      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                                      local.get 26
                                      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                                      f32.gt
                                      select
                                      i32.trunc_sat_f32_s
                                      local.tee 1
                                      br_if 5 (;@12;)
                                      f32.const 0x1p+20 (;=1.04858e+06;)
                                      local.set 26
                                    end
                                    local.get 2
                                    i32.const 0
                                    i32.store offset=88
                                    block  ;; label = @17
                                      local.get 29
                                      local.get 37
                                      f32.ne
                                      br_if 0 (;@17;)
                                      local.get 27
                                      local.get 29
                                      f32.ne
                                      br_if 0 (;@17;)
                                      local.get 27
                                      local.get 31
                                      f32.ne
                                      br_if 0 (;@17;)
                                      local.get 30
                                      local.get 32
                                      f32.ne
                                      br_if 0 (;@17;)
                                      local.get 28
                                      local.get 30
                                      f32.ne
                                      br_if 0 (;@17;)
                                      local.get 28
                                      local.get 33
                                      f32.eq
                                      br_if 10 (;@7;)
                                    end
                                    block  ;; label = @17
                                      local.get 2
                                      f32.load offset=92
                                      f32.const 0x0p+0 (;=0;)
                                      f32.lt
                                      if  ;; label = @18
                                        local.get 2
                                        local.get 26
                                        f32.store offset=92
                                        local.get 0
                                        local.set 1
                                        br 1 (;@17;)
                                      end
                                      local.get 2
                                      i32.load offset=40
                                      local.tee 1
                                      f32.load
                                      local.get 26
                                      f32.lt
                                      if  ;; label = @18
                                        local.get 1
                                        local.get 26
                                        f32.store
                                      end
                                      local.get 2
                                      f32.load offset=32
                                      local.tee 26
                                      local.get 1
                                      f32.load offset=4
                                      f32.gt
                                      if  ;; label = @18
                                        local.get 1
                                        local.get 26
                                        f32.store offset=4
                                      end
                                      local.get 2
                                      i32.load offset=36
                                      local.tee 8
                                      local.get 1
                                      i32.load offset=8
                                      i32.gt_s
                                      if  ;; label = @18
                                        local.get 1
                                        local.get 8
                                        i32.store offset=8
                                      end
                                      local.get 2
                                      local.get 2
                                      i32.load offset=64
                                      local.tee 1
                                      local.get 2
                                      i32.load offset=68
                                      i32.ge_s
                                      if (result i32)  ;; label = @18
                                        local.get 11
                                        call $fn_306
                                        i32.eqz
                                        br_if 11 (;@7;)
                                        local.get 2
                                        i32.load offset=64
                                      else
                                        local.get 1
                                      end
                                      i32.const 1
                                      i32.add
                                      i32.store offset=64
                                      local.get 2
                                      local.get 2
                                      i32.load offset=60
                                      local.tee 1
                                      local.get 2
                                      i32.load offset=52
                                      i32.add
                                      i32.store offset=60
                                      local.get 1
                                      i32.eqz
                                      br_if 10 (;@7;)
                                    end
                                    local.get 1
                                    local.get 49
                                    i64.store offset=24 align=1
                                    local.get 1
                                    local.get 5
                                    i32.store offset=20 align=1
                                    local.get 1
                                    local.get 3
                                    i32.store offset=16 align=1
                                    local.get 1
                                    local.get 51
                                    v128.store align=1
                                    local.get 1
                                    local.get 2
                                    i64.load offset=164 align=4
                                    i64.store offset=32 align=1
                                    local.get 2
                                    i32.load8_u offset=184
                                    i32.const 1
                                    i32.ne
                                    if (result i32)  ;; label = @17
                                      local.get 1
                                      i32.const 40
                                      i32.add
                                    else
                                      local.get 1
                                      local.get 2
                                      i64.load offset=176
                                      i64.store offset=40 align=1
                                      local.get 1
                                      i32.const 48
                                      i32.add
                                    end
                                    local.set 1
                                    block  ;; label = @17
                                      local.get 2
                                      i32.load8_u offset=208
                                      i32.const 1
                                      i32.ne
                                      br_if 0 (;@17;)
                                      local.get 1
                                      local.get 2
                                      i32.load offset=188
                                      i32.store align=1
                                      local.get 2
                                      i32.load8_u offset=204
                                      i32.const 1
                                      i32.ne
                                      if  ;; label = @18
                                        local.get 1
                                        i32.const 4
                                        i32.add
                                        local.set 1
                                        br 1 (;@17;)
                                      end
                                      local.get 1
                                      local.get 2
                                      i32.load offset=192
                                      i32.store offset=4 align=1
                                      local.get 1
                                      local.get 2
                                      i32.load offset=196
                                      i32.store offset=8 align=1
                                      local.get 1
                                      local.get 2
                                      i32.load offset=200
                                      i32.store offset=12 align=1
                                      local.get 1
                                      i32.const 16
                                      i32.add
                                      local.set 1
                                    end
                                    local.get 2
                                    i32.load8_u
                                    i32.const 32
                                    i32.and
                                    if  ;; label = @17
                                      local.get 1
                                      i32.const 0
                                      i32.store align=1
                                    end
                                    local.get 2
                                    local.get 7
                                    i32.store offset=84
                                    local.get 2
                                    local.get 6
                                    i32.store offset=80
                                    local.get 2
                                    local.get 47
                                    local.get 47
                                    local.get 48
                                    local.get 48
                                    local.get 50
                                    local.get 28
                                    local.get 30
                                    f32.ne
                                    select
                                    local.get 27
                                    local.get 29
                                    f32.ne
                                    select
                                    local.get 28
                                    local.get 33
                                    f32.ne
                                    select
                                    local.get 27
                                    local.get 31
                                    f32.ne
                                    select
                                    i64.store offset=164 align=4
                                    br 9 (;@7;)
                                  end
                                  local.get 1
                                  local.get 4
                                  i32.const 288
                                  i32.add
                                  local.get 4
                                  f32.load offset=280
                                  call $fn_943
                                  block (result i32)  ;; label = @16
                                    local.get 4
                                    i32.load8_u offset=279
                                    i32.eqz
                                    if  ;; label = @17
                                      local.get 4
                                      i32.load offset=316
                                      local.set 1
                                      local.get 4
                                      i32.load offset=312
                                      local.set 5
                                      local.get 4
                                      i32.load offset=304
                                      local.set 6
                                      local.get 4
                                      i32.load offset=308
                                      br 1 (;@16;)
                                    end
                                    local.get 4
                                    i64.load offset=312
                                    local.set 47
                                    local.get 2
                                    i32.const 1065353216
                                    i32.store offset=28
                                    local.get 2
                                    i32.load offset=40
                                    local.tee 1
                                    f32.load
                                    f32.const 0x1p+0 (;=1;)
                                    f32.lt
                                    if  ;; label = @17
                                      local.get 1
                                      i32.const 1065353216
                                      i32.store
                                    end
                                    local.get 2
                                    f32.load offset=32
                                    local.tee 26
                                    local.get 1
                                    f32.load offset=4
                                    f32.gt
                                    if  ;; label = @17
                                      local.get 1
                                      local.get 26
                                      f32.store offset=4
                                    end
                                    local.get 2
                                    i32.load offset=36
                                    local.tee 3
                                    local.get 1
                                    i32.load offset=8
                                    i32.gt_s
                                    if  ;; label = @17
                                      local.get 1
                                      local.get 3
                                      i32.store offset=8
                                    end
                                    block  ;; label = @17
                                      local.get 2
                                      local.get 2
                                      i32.load offset=64
                                      local.tee 1
                                      local.get 2
                                      i32.load offset=68
                                      i32.ge_s
                                      if (result i32)  ;; label = @18
                                        local.get 11
                                        call $fn_306
                                        i32.eqz
                                        br_if 1 (;@17;)
                                        local.get 2
                                        i32.load offset=64
                                      else
                                        local.get 1
                                      end
                                      i32.const 1
                                      i32.add
                                      i32.store offset=64
                                      local.get 2
                                      local.get 2
                                      i32.load offset=60
                                      local.tee 1
                                      local.get 2
                                      i32.load offset=52
                                      i32.add
                                      i32.store offset=60
                                      local.get 1
                                      i32.eqz
                                      br_if 0 (;@17;)
                                      local.get 1
                                      local.get 47
                                      i64.store offset=32 align=1
                                      local.get 1
                                      local.get 47
                                      i64.store offset=24 align=1
                                      local.get 1
                                      local.get 47
                                      i64.store offset=16 align=1
                                      local.get 1
                                      local.get 47
                                      i64.store offset=8 align=1
                                      local.get 1
                                      local.get 47
                                      i64.store align=1
                                      local.get 2
                                      i32.load8_u offset=184
                                      i32.const 1
                                      i32.ne
                                      if (result i32)  ;; label = @18
                                        local.get 1
                                        i32.const 40
                                        i32.add
                                      else
                                        local.get 1
                                        local.get 2
                                        i64.load offset=176
                                        i64.store offset=40 align=1
                                        local.get 1
                                        i32.const 48
                                        i32.add
                                      end
                                      local.set 1
                                      block  ;; label = @18
                                        local.get 2
                                        i32.load8_u offset=208
                                        i32.const 1
                                        i32.ne
                                        br_if 0 (;@18;)
                                        local.get 1
                                        local.get 2
                                        i32.load offset=188
                                        i32.store align=1
                                        local.get 2
                                        i32.load8_u offset=204
                                        i32.const 1
                                        i32.ne
                                        if  ;; label = @19
                                          local.get 1
                                          i32.const 4
                                          i32.add
                                          local.set 1
                                          br 1 (;@18;)
                                        end
                                        local.get 1
                                        local.get 2
                                        i32.load offset=192
                                        i32.store offset=4 align=1
                                        local.get 1
                                        local.get 2
                                        i32.load offset=196
                                        i32.store offset=8 align=1
                                        local.get 1
                                        local.get 2
                                        i32.load offset=200
                                        i32.store offset=12 align=1
                                        local.get 1
                                        i32.const 16
                                        i32.add
                                        local.set 1
                                      end
                                      local.get 2
                                      i32.load8_u
                                      i32.const 32
                                      i32.and
                                      i32.eqz
                                      br_if 0 (;@17;)
                                      local.get 1
                                      i32.const 0
                                      i32.store align=1
                                    end
                                    local.get 4
                                    local.get 4
                                    i64.load offset=312
                                    local.tee 47
                                    i64.store offset=320
                                    local.get 4
                                    local.get 47
                                    i64.store offset=304
                                    local.get 47
                                    i32.wrap_i64
                                    local.tee 5
                                    local.set 6
                                    local.get 47
                                    i64.const 32
                                    i64.shr_u
                                    i32.wrap_i64
                                    local.tee 1
                                  end
                                  local.set 7
                                  local.get 6
                                  i64.extend_i32_u
                                  local.get 7
                                  i64.extend_i32_u
                                  i64.const 32
                                  i64.shl
                                  i64.or
                                  local.set 47
                                  local.get 5
                                  i64.extend_i32_u
                                  local.get 1
                                  i64.extend_i32_u
                                  i64.const 32
                                  i64.shl
                                  i64.or
                                  local.set 49
                                  local.get 4
                                  v128.load offset=288
                                  local.tee 51
                                  i32x4.extract_lane 1
                                  local.tee 3
                                  i64.extend_i32_u
                                  i64.const 32
                                  i64.shl
                                  local.get 51
                                  i32x4.extract_lane 0
                                  local.tee 8
                                  i64.extend_i32_u
                                  i64.or
                                  local.set 50
                                  local.get 51
                                  i32x4.extract_lane 2
                                  local.tee 10
                                  i64.extend_i32_u
                                  local.get 51
                                  i32x4.extract_lane 3
                                  local.tee 14
                                  i64.extend_i32_u
                                  i64.const 32
                                  i64.shl
                                  i64.or
                                  local.set 48
                                  block  ;; label = @16
                                    local.get 10
                                    f32.reinterpret_i32
                                    local.tee 29
                                    local.get 6
                                    f32.reinterpret_i32
                                    local.tee 27
                                    local.get 27
                                    f32.add
                                    f32.sub
                                    local.get 5
                                    f32.reinterpret_i32
                                    local.tee 31
                                    f32.add
                                    local.tee 26
                                    local.get 2
                                    f32.load offset=8
                                    local.tee 32
                                    f32.mul
                                    local.get 14
                                    f32.reinterpret_i32
                                    local.tee 30
                                    local.get 7
                                    f32.reinterpret_i32
                                    local.tee 28
                                    local.get 28
                                    f32.add
                                    f32.sub
                                    local.get 1
                                    f32.reinterpret_i32
                                    local.tee 33
                                    f32.add
                                    local.tee 34
                                    local.get 2
                                    f32.load offset=16
                                    local.tee 36
                                    f32.mul
                                    f32.add
                                    local.tee 35
                                    local.get 35
                                    f32.mul
                                    local.get 26
                                    local.get 2
                                    f32.load offset=12
                                    local.tee 26
                                    f32.mul
                                    local.get 34
                                    local.get 2
                                    f32.load offset=20
                                    local.tee 34
                                    f32.mul
                                    f32.add
                                    local.tee 35
                                    local.get 35
                                    f32.mul
                                    f32.add
                                    local.tee 35
                                    local.get 8
                                    f32.reinterpret_i32
                                    local.tee 37
                                    local.get 29
                                    local.get 29
                                    f32.add
                                    f32.sub
                                    local.get 27
                                    f32.add
                                    local.tee 38
                                    local.get 32
                                    f32.mul
                                    local.get 3
                                    f32.reinterpret_i32
                                    local.tee 32
                                    local.get 30
                                    local.get 30
                                    f32.add
                                    f32.sub
                                    local.get 28
                                    f32.add
                                    local.tee 39
                                    local.get 36
                                    f32.mul
                                    f32.add
                                    local.tee 36
                                    local.get 36
                                    f32.mul
                                    local.get 38
                                    local.get 26
                                    f32.mul
                                    local.get 39
                                    local.get 34
                                    f32.mul
                                    f32.add
                                    local.tee 26
                                    local.get 26
                                    f32.mul
                                    f32.add
                                    local.tee 26
                                    local.get 26
                                    local.get 35
                                    f32.lt
                                    select
                                    f32.const 0x1.2p+3 (;=9;)
                                    f32.mul
                                    local.tee 26
                                    f32.const 0x1p+20 (;=1.04858e+06;)
                                    f32.le
                                    if  ;; label = @17
                                      local.get 2
                                      local.get 26
                                      f32.const 0x1p+0 (;=1;)
                                      local.get 26
                                      f32.const 0x1p+0 (;=1;)
                                      f32.gt
                                      select
                                      local.tee 26
                                      f32.store offset=28
                                      br 1 (;@16;)
                                    end
                                    local.get 2
                                    i32.const 1233125376
                                    i32.store offset=28
                                    f32.const 0x1p+40 (;=1.09951e+12;)
                                    local.get 26
                                    local.get 26
                                    f32.const 0x1p+40 (;=1.09951e+12;)
                                    f32.gt
                                    select
                                    f32.const 0x1p-20 (;=9.53674e-07;)
                                    f32.mul
                                    f32.sqrt
                                    f32.sqrt
                                    f32.ceil
                                    local.tee 26
                                    f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                                    local.get 26
                                    f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                                    f32.lt
                                    select
                                    local.tee 26
                                    f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                                    local.get 26
                                    f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                                    f32.gt
                                    select
                                    i32.trunc_sat_f32_s
                                    local.tee 3
                                    br_if 5 (;@11;)
                                    f32.const 0x1p+20 (;=1.04858e+06;)
                                    local.set 26
                                  end
                                  local.get 2
                                  i32.const 0
                                  i32.store offset=88
                                  block  ;; label = @16
                                    local.get 29
                                    local.get 37
                                    f32.ne
                                    br_if 0 (;@16;)
                                    local.get 27
                                    local.get 29
                                    f32.ne
                                    br_if 0 (;@16;)
                                    local.get 27
                                    local.get 31
                                    f32.ne
                                    br_if 0 (;@16;)
                                    local.get 30
                                    local.get 32
                                    f32.ne
                                    br_if 0 (;@16;)
                                    local.get 28
                                    local.get 30
                                    f32.ne
                                    br_if 0 (;@16;)
                                    local.get 28
                                    local.get 33
                                    f32.eq
                                    br_if 8 (;@8;)
                                  end
                                  block  ;; label = @16
                                    local.get 2
                                    f32.load offset=92
                                    f32.const 0x0p+0 (;=0;)
                                    f32.lt
                                    if  ;; label = @17
                                      local.get 2
                                      local.get 26
                                      f32.store offset=92
                                      local.get 0
                                      local.set 3
                                      br 1 (;@16;)
                                    end
                                    local.get 2
                                    i32.load offset=40
                                    local.tee 3
                                    f32.load
                                    local.get 26
                                    f32.lt
                                    if  ;; label = @17
                                      local.get 3
                                      local.get 26
                                      f32.store
                                    end
                                    local.get 2
                                    f32.load offset=32
                                    local.tee 26
                                    local.get 3
                                    f32.load offset=4
                                    f32.gt
                                    if  ;; label = @17
                                      local.get 3
                                      local.get 26
                                      f32.store offset=4
                                    end
                                    local.get 2
                                    i32.load offset=36
                                    local.tee 8
                                    local.get 3
                                    i32.load offset=8
                                    i32.gt_s
                                    if  ;; label = @17
                                      local.get 3
                                      local.get 8
                                      i32.store offset=8
                                    end
                                    local.get 2
                                    local.get 2
                                    i32.load offset=64
                                    local.tee 3
                                    local.get 2
                                    i32.load offset=68
                                    i32.ge_s
                                    if (result i32)  ;; label = @17
                                      local.get 11
                                      call $fn_306
                                      i32.eqz
                                      br_if 9 (;@8;)
                                      local.get 2
                                      i32.load offset=64
                                    else
                                      local.get 3
                                    end
                                    i32.const 1
                                    i32.add
                                    i32.store offset=64
                                    local.get 2
                                    local.get 2
                                    i32.load offset=60
                                    local.tee 3
                                    local.get 2
                                    i32.load offset=52
                                    i32.add
                                    i32.store offset=60
                                    local.get 3
                                    i32.eqz
                                    br_if 8 (;@8;)
                                  end
                                  local.get 3
                                  local.get 49
                                  i64.store offset=24 align=1
                                  local.get 3
                                  local.get 7
                                  i32.store offset=20 align=1
                                  local.get 3
                                  local.get 6
                                  i32.store offset=16 align=1
                                  local.get 3
                                  local.get 51
                                  v128.store align=1
                                  local.get 3
                                  local.get 2
                                  i64.load offset=164 align=4
                                  i64.store offset=32 align=1
                                  local.get 2
                                  i32.load8_u offset=184
                                  i32.const 1
                                  i32.ne
                                  if (result i32)  ;; label = @16
                                    local.get 3
                                    i32.const 40
                                    i32.add
                                  else
                                    local.get 3
                                    local.get 2
                                    i64.load offset=176
                                    i64.store offset=40 align=1
                                    local.get 3
                                    i32.const 48
                                    i32.add
                                  end
                                  local.set 3
                                  block  ;; label = @16
                                    local.get 2
                                    i32.load8_u offset=208
                                    i32.const 1
                                    i32.ne
                                    br_if 0 (;@16;)
                                    local.get 3
                                    local.get 2
                                    i32.load offset=188
                                    i32.store align=1
                                    local.get 2
                                    i32.load8_u offset=204
                                    i32.const 1
                                    i32.ne
                                    if  ;; label = @17
                                      local.get 3
                                      i32.const 4
                                      i32.add
                                      local.set 3
                                      br 1 (;@16;)
                                    end
                                    local.get 3
                                    local.get 2
                                    i32.load offset=192
                                    i32.store offset=4 align=1
                                    local.get 3
                                    local.get 2
                                    i32.load offset=196
                                    i32.store offset=8 align=1
                                    local.get 3
                                    local.get 2
                                    i32.load offset=200
                                    i32.store offset=12 align=1
                                    local.get 3
                                    i32.const 16
                                    i32.add
                                    local.set 3
                                  end
                                  local.get 2
                                  i32.load8_u
                                  i32.const 32
                                  i32.and
                                  if  ;; label = @16
                                    local.get 3
                                    i32.const 0
                                    i32.store align=1
                                  end
                                  local.get 2
                                  local.get 1
                                  i32.store offset=84
                                  local.get 2
                                  local.get 5
                                  i32.store offset=80
                                  local.get 2
                                  local.get 47
                                  local.get 47
                                  local.get 48
                                  local.get 48
                                  local.get 50
                                  local.get 28
                                  local.get 30
                                  f32.ne
                                  select
                                  local.get 27
                                  local.get 29
                                  f32.ne
                                  select
                                  local.get 28
                                  local.get 33
                                  f32.ne
                                  select
                                  local.get 27
                                  local.get 31
                                  f32.ne
                                  select
                                  i64.store offset=164 align=4
                                  br 7 (;@8;)
                                end
                                local.get 1
                                local.get 4
                                i32.const 288
                                i32.add
                                local.get 4
                                f32.load offset=280
                                local.get 4
                                f32.load offset=284
                                call $fn_2882
                                local.get 4
                                i32.load8_u offset=279
                                i32.const 1
                                i32.eq
                                if  ;; label = @15
                                  local.get 4
                                  i64.load offset=312
                                  local.set 47
                                  local.get 2
                                  i32.const 1065353216
                                  i32.store offset=28
                                  local.get 2
                                  i32.load offset=40
                                  local.tee 1
                                  f32.load
                                  f32.const 0x1p+0 (;=1;)
                                  f32.lt
                                  if  ;; label = @16
                                    local.get 1
                                    i32.const 1065353216
                                    i32.store
                                  end
                                  local.get 2
                                  f32.load offset=32
                                  local.tee 26
                                  local.get 1
                                  f32.load offset=4
                                  f32.gt
                                  if  ;; label = @16
                                    local.get 1
                                    local.get 26
                                    f32.store offset=4
                                  end
                                  local.get 2
                                  i32.load offset=36
                                  local.tee 3
                                  local.get 1
                                  i32.load offset=8
                                  i32.gt_s
                                  if  ;; label = @16
                                    local.get 1
                                    local.get 3
                                    i32.store offset=8
                                  end
                                  block  ;; label = @16
                                    local.get 2
                                    local.get 2
                                    i32.load offset=64
                                    local.tee 1
                                    local.get 2
                                    i32.load offset=68
                                    i32.ge_s
                                    if (result i32)  ;; label = @17
                                      local.get 11
                                      call $fn_306
                                      i32.eqz
                                      br_if 1 (;@16;)
                                      local.get 2
                                      i32.load offset=64
                                    else
                                      local.get 1
                                    end
                                    i32.const 1
                                    i32.add
                                    i32.store offset=64
                                    local.get 2
                                    local.get 2
                                    i32.load offset=60
                                    local.tee 1
                                    local.get 2
                                    i32.load offset=52
                                    i32.add
                                    i32.store offset=60
                                    local.get 1
                                    i32.eqz
                                    br_if 0 (;@16;)
                                    local.get 1
                                    local.get 47
                                    i64.store offset=32 align=1
                                    local.get 1
                                    local.get 47
                                    i64.store offset=24 align=1
                                    local.get 1
                                    local.get 47
                                    i64.store offset=16 align=1
                                    local.get 1
                                    local.get 47
                                    i64.store offset=8 align=1
                                    local.get 1
                                    local.get 47
                                    i64.store align=1
                                    local.get 2
                                    i32.load8_u offset=184
                                    i32.const 1
                                    i32.ne
                                    if (result i32)  ;; label = @17
                                      local.get 1
                                      i32.const 40
                                      i32.add
                                    else
                                      local.get 1
                                      local.get 2
                                      i64.load offset=176
                                      i64.store offset=40 align=1
                                      local.get 1
                                      i32.const 48
                                      i32.add
                                    end
                                    local.set 1
                                    block  ;; label = @17
                                      local.get 2
                                      i32.load8_u offset=208
                                      i32.const 1
                                      i32.ne
                                      br_if 0 (;@17;)
                                      local.get 1
                                      local.get 2
                                      i32.load offset=188
                                      i32.store align=1
                                      local.get 2
                                      i32.load8_u offset=204
                                      i32.const 1
                                      i32.ne
                                      if  ;; label = @18
                                        local.get 1
                                        i32.const 4
                                        i32.add
                                        local.set 1
                                        br 1 (;@17;)
                                      end
                                      local.get 1
                                      local.get 2
                                      i32.load offset=192
                                      i32.store offset=4 align=1
                                      local.get 1
                                      local.get 2
                                      i32.load offset=196
                                      i32.store offset=8 align=1
                                      local.get 1
                                      local.get 2
                                      i32.load offset=200
                                      i32.store offset=12 align=1
                                      local.get 1
                                      i32.const 16
                                      i32.add
                                      local.set 1
                                    end
                                    local.get 2
                                    i32.load8_u
                                    i32.const 32
                                    i32.and
                                    i32.eqz
                                    br_if 0 (;@16;)
                                    local.get 1
                                    i32.const 0
                                    i32.store align=1
                                  end
                                  local.get 4
                                  i64.load offset=336
                                  local.set 47
                                  local.get 2
                                  i32.const 1065353216
                                  i32.store offset=28
                                  local.get 2
                                  i32.load offset=40
                                  local.tee 1
                                  f32.load
                                  f32.const 0x1p+0 (;=1;)
                                  f32.lt
                                  if  ;; label = @16
                                    local.get 1
                                    i32.const 1065353216
                                    i32.store
                                  end
                                  local.get 2
                                  f32.load offset=32
                                  local.tee 26
                                  local.get 1
                                  f32.load offset=4
                                  f32.gt
                                  if  ;; label = @16
                                    local.get 1
                                    local.get 26
                                    f32.store offset=4
                                  end
                                  local.get 2
                                  i32.load offset=36
                                  local.tee 3
                                  local.get 1
                                  i32.load offset=8
                                  i32.gt_s
                                  if  ;; label = @16
                                    local.get 1
                                    local.get 3
                                    i32.store offset=8
                                  end
                                  block  ;; label = @16
                                    local.get 2
                                    local.get 2
                                    i32.load offset=64
                                    local.tee 1
                                    local.get 2
                                    i32.load offset=68
                                    i32.ge_s
                                    if (result i32)  ;; label = @17
                                      local.get 11
                                      call $fn_306
                                      i32.eqz
                                      br_if 1 (;@16;)
                                      local.get 2
                                      i32.load offset=64
                                    else
                                      local.get 1
                                    end
                                    i32.const 1
                                    i32.add
                                    i32.store offset=64
                                    local.get 2
                                    local.get 2
                                    i32.load offset=60
                                    local.tee 1
                                    local.get 2
                                    i32.load offset=52
                                    i32.add
                                    i32.store offset=60
                                    local.get 1
                                    i32.eqz
                                    br_if 0 (;@16;)
                                    local.get 1
                                    local.get 47
                                    i64.store offset=32 align=1
                                    local.get 1
                                    local.get 47
                                    i64.store offset=24 align=1
                                    local.get 1
                                    local.get 47
                                    i64.store offset=16 align=1
                                    local.get 1
                                    local.get 47
                                    i64.store offset=8 align=1
                                    local.get 1
                                    local.get 47
                                    i64.store align=1
                                    local.get 2
                                    i32.load8_u offset=184
                                    i32.const 1
                                    i32.ne
                                    if (result i32)  ;; label = @17
                                      local.get 1
                                      i32.const 40
                                      i32.add
                                    else
                                      local.get 1
                                      local.get 2
                                      i64.load offset=176
                                      i64.store offset=40 align=1
                                      local.get 1
                                      i32.const 48
                                      i32.add
                                    end
                                    local.set 1
                                    block  ;; label = @17
                                      local.get 2
                                      i32.load8_u offset=208
                                      i32.const 1
                                      i32.ne
                                      br_if 0 (;@17;)
                                      local.get 1
                                      local.get 2
                                      i32.load offset=188
                                      i32.store align=1
                                      local.get 2
                                      i32.load8_u offset=204
                                      i32.const 1
                                      i32.ne
                                      if  ;; label = @18
                                        local.get 1
                                        i32.const 4
                                        i32.add
                                        local.set 1
                                        br 1 (;@17;)
                                      end
                                      local.get 1
                                      local.get 2
                                      i32.load offset=192
                                      i32.store offset=4 align=1
                                      local.get 1
                                      local.get 2
                                      i32.load offset=196
                                      i32.store offset=8 align=1
                                      local.get 1
                                      local.get 2
                                      i32.load offset=200
                                      i32.store offset=12 align=1
                                      local.get 1
                                      i32.const 16
                                      i32.add
                                      local.set 1
                                    end
                                    local.get 2
                                    i32.load8_u
                                    i32.const 32
                                    i32.and
                                    i32.eqz
                                    br_if 0 (;@16;)
                                    local.get 1
                                    i32.const 0
                                    i32.store align=1
                                  end
                                  local.get 4
                                  i64.load offset=288
                                  local.set 48
                                  local.get 4
                                  i64.load offset=312
                                  local.set 47
                                  local.get 2
                                  i32.const 0
                                  i32.store offset=88
                                  local.get 2
                                  i32.const 1065353216
                                  i32.store offset=28
                                  block  ;; label = @16
                                    local.get 47
                                    i32.wrap_i64
                                    local.tee 3
                                    f32.reinterpret_i32
                                    local.tee 26
                                    local.get 48
                                    i32.wrap_i64
                                    local.tee 5
                                    f32.reinterpret_i32
                                    f32.eq
                                    local.get 47
                                    i64.const 32
                                    i64.shr_u
                                    i32.wrap_i64
                                    local.tee 6
                                    f32.reinterpret_i32
                                    local.tee 27
                                    local.get 48
                                    i64.const 32
                                    i64.shr_u
                                    i32.wrap_i64
                                    local.tee 7
                                    f32.reinterpret_i32
                                    f32.eq
                                    i32.and
                                    br_if 0 (;@16;)
                                    block  ;; label = @17
                                      local.get 2
                                      f32.load offset=92
                                      f32.const 0x0p+0 (;=0;)
                                      f32.lt
                                      if  ;; label = @18
                                        local.get 2
                                        i32.const 1065353216
                                        i32.store offset=92
                                        local.get 0
                                        local.set 1
                                        br 1 (;@17;)
                                      end
                                      local.get 2
                                      i32.load offset=40
                                      local.tee 1
                                      f32.load
                                      f32.const 0x1p+0 (;=1;)
                                      f32.lt
                                      if  ;; label = @18
                                        local.get 1
                                        i32.const 1065353216
                                        i32.store
                                      end
                                      local.get 2
                                      f32.load offset=32
                                      local.tee 28
                                      local.get 1
                                      f32.load offset=4
                                      f32.gt
                                      if  ;; label = @18
                                        local.get 1
                                        local.get 28
                                        f32.store offset=4
                                      end
                                      local.get 2
                                      i32.load offset=36
                                      local.tee 8
                                      local.get 1
                                      i32.load offset=8
                                      i32.gt_s
                                      if  ;; label = @18
                                        local.get 1
                                        local.get 8
                                        i32.store offset=8
                                      end
                                      local.get 2
                                      local.get 2
                                      i32.load offset=64
                                      local.tee 1
                                      local.get 2
                                      i32.load offset=68
                                      i32.ge_s
                                      if (result i32)  ;; label = @18
                                        local.get 11
                                        call $fn_306
                                        i32.eqz
                                        br_if 2 (;@16;)
                                        local.get 2
                                        i32.load offset=64
                                      else
                                        local.get 1
                                      end
                                      i32.const 1
                                      i32.add
                                      i32.store offset=64
                                      local.get 2
                                      local.get 2
                                      i32.load offset=60
                                      local.tee 1
                                      local.get 2
                                      i32.load offset=52
                                      i32.add
                                      i32.store offset=60
                                      local.get 1
                                      i32.eqz
                                      br_if 1 (;@16;)
                                    end
                                    local.get 1
                                    local.get 47
                                    i64.store offset=24 align=1
                                    local.get 1
                                    local.get 6
                                    i32.store offset=20 align=1
                                    local.get 1
                                    local.get 3
                                    i32.store offset=16 align=1
                                    local.get 1
                                    local.get 7
                                    i32.store offset=12 align=1
                                    local.get 1
                                    local.get 5
                                    i32.store offset=8 align=1
                                    local.get 1
                                    local.get 7
                                    i32.store offset=4 align=1
                                    local.get 1
                                    local.get 5
                                    i32.store align=1
                                    local.get 1
                                    local.get 2
                                    i64.load offset=164 align=4
                                    i64.store offset=32 align=1
                                    local.get 2
                                    i32.load8_u offset=184
                                    i32.const 1
                                    i32.ne
                                    if (result i32)  ;; label = @17
                                      local.get 1
                                      i32.const 40
                                      i32.add
                                    else
                                      local.get 1
                                      local.get 2
                                      i64.load offset=176
                                      i64.store offset=40 align=1
                                      local.get 1
                                      i32.const 48
                                      i32.add
                                    end
                                    local.set 1
                                    block  ;; label = @17
                                      local.get 2
                                      i32.load8_u offset=208
                                      i32.const 1
                                      i32.ne
                                      br_if 0 (;@17;)
                                      local.get 1
                                      local.get 2
                                      i32.load offset=188
                                      i32.store align=1
                                      local.get 2
                                      i32.load8_u offset=204
                                      i32.const 1
                                      i32.ne
                                      if  ;; label = @18
                                        local.get 1
                                        i32.const 4
                                        i32.add
                                        local.set 1
                                        br 1 (;@17;)
                                      end
                                      local.get 1
                                      local.get 2
                                      i32.load offset=192
                                      i32.store offset=4 align=1
                                      local.get 1
                                      local.get 2
                                      i32.load offset=196
                                      i32.store offset=8 align=1
                                      local.get 1
                                      local.get 2
                                      i32.load offset=200
                                      i32.store offset=12 align=1
                                      local.get 1
                                      i32.const 16
                                      i32.add
                                      local.set 1
                                    end
                                    local.get 2
                                    i32.load8_u
                                    i32.const 32
                                    i32.and
                                    if  ;; label = @17
                                      local.get 1
                                      i32.const 0
                                      i32.store align=1
                                    end
                                    local.get 2
                                    local.get 6
                                    i32.store offset=84
                                    local.get 2
                                    local.get 3
                                    i32.store offset=80
                                    local.get 2
                                    local.get 47
                                    local.get 47
                                    local.get 48
                                    local.get 27
                                    local.get 27
                                    f32.ne
                                    select
                                    local.get 26
                                    local.get 26
                                    f32.ne
                                    select
                                    i64.store offset=164 align=4
                                  end
                                  local.get 4
                                  i64.load offset=312
                                  local.set 48
                                  local.get 4
                                  i64.load offset=336
                                  local.set 47
                                  local.get 2
                                  i32.const 0
                                  i32.store offset=88
                                  local.get 2
                                  i32.const 1065353216
                                  i32.store offset=28
                                  block  ;; label = @16
                                    local.get 47
                                    i32.wrap_i64
                                    local.tee 3
                                    f32.reinterpret_i32
                                    local.tee 26
                                    local.get 48
                                    i32.wrap_i64
                                    local.tee 5
                                    f32.reinterpret_i32
                                    f32.eq
                                    local.get 47
                                    i64.const 32
                                    i64.shr_u
                                    i32.wrap_i64
                                    local.tee 6
                                    f32.reinterpret_i32
                                    local.tee 27
                                    local.get 48
                                    i64.const 32
                                    i64.shr_u
                                    i32.wrap_i64
                                    local.tee 7
                                    f32.reinterpret_i32
                                    f32.eq
                                    i32.and
                                    br_if 0 (;@16;)
                                    block  ;; label = @17
                                      local.get 2
                                      f32.load offset=92
                                      f32.const 0x0p+0 (;=0;)
                                      f32.lt
                                      if  ;; label = @18
                                        local.get 2
                                        i32.const 1065353216
                                        i32.store offset=92
                                        local.get 0
                                        local.set 1
                                        br 1 (;@17;)
                                      end
                                      local.get 2
                                      i32.load offset=40
                                      local.tee 1
                                      f32.load
                                      f32.const 0x1p+0 (;=1;)
                                      f32.lt
                                      if  ;; label = @18
                                        local.get 1
                                        i32.const 1065353216
                                        i32.store
                                      end
                                      local.get 2
                                      f32.load offset=32
                                      local.tee 28
                                      local.get 1
                                      f32.load offset=4
                                      f32.gt
                                      if  ;; label = @18
                                        local.get 1
                                        local.get 28
                                        f32.store offset=4
                                      end
                                      local.get 2
                                      i32.load offset=36
                                      local.tee 8
                                      local.get 1
                                      i32.load offset=8
                                      i32.gt_s
                                      if  ;; label = @18
                                        local.get 1
                                        local.get 8
                                        i32.store offset=8
                                      end
                                      local.get 2
                                      local.get 2
                                      i32.load offset=64
                                      local.tee 1
                                      local.get 2
                                      i32.load offset=68
                                      i32.ge_s
                                      if (result i32)  ;; label = @18
                                        local.get 11
                                        call $fn_306
                                        i32.eqz
                                        br_if 2 (;@16;)
                                        local.get 2
                                        i32.load offset=64
                                      else
                                        local.get 1
                                      end
                                      i32.const 1
                                      i32.add
                                      i32.store offset=64
                                      local.get 2
                                      local.get 2
                                      i32.load offset=60
                                      local.tee 1
                                      local.get 2
                                      i32.load offset=52
                                      i32.add
                                      i32.store offset=60
                                      local.get 1
                                      i32.eqz
                                      br_if 1 (;@16;)
                                    end
                                    local.get 1
                                    local.get 47
                                    i64.store offset=24 align=1
                                    local.get 1
                                    local.get 6
                                    i32.store offset=20 align=1
                                    local.get 1
                                    local.get 3
                                    i32.store offset=16 align=1
                                    local.get 1
                                    local.get 7
                                    i32.store offset=12 align=1
                                    local.get 1
                                    local.get 5
                                    i32.store offset=8 align=1
                                    local.get 1
                                    local.get 7
                                    i32.store offset=4 align=1
                                    local.get 1
                                    local.get 5
                                    i32.store align=1
                                    local.get 1
                                    local.get 2
                                    i64.load offset=164 align=4
                                    i64.store offset=32 align=1
                                    local.get 2
                                    i32.load8_u offset=184
                                    i32.const 1
                                    i32.ne
                                    if (result i32)  ;; label = @17
                                      local.get 1
                                      i32.const 40
                                      i32.add
                                    else
                                      local.get 1
                                      local.get 2
                                      i64.load offset=176
                                      i64.store offset=40 align=1
                                      local.get 1
                                      i32.const 48
                                      i32.add
                                    end
                                    local.set 1
                                    block  ;; label = @17
                                      local.get 2
                                      i32.load8_u offset=208
                                      i32.const 1
                                      i32.ne
                                      br_if 0 (;@17;)
                                      local.get 1
                                      local.get 2
                                      i32.load offset=188
                                      i32.store align=1
                                      local.get 2
                                      i32.load8_u offset=204
                                      i32.const 1
                                      i32.ne
                                      if  ;; label = @18
                                        local.get 1
                                        i32.const 4
                                        i32.add
                                        local.set 1
                                        br 1 (;@17;)
                                      end
                                      local.get 1
                                      local.get 2
                                      i32.load offset=192
                                      i32.store offset=4 align=1
                                      local.get 1
                                      local.get 2
                                      i32.load offset=196
                                      i32.store offset=8 align=1
                                      local.get 1
                                      local.get 2
                                      i32.load offset=200
                                      i32.store offset=12 align=1
                                      local.get 1
                                      i32.const 16
                                      i32.add
                                      local.set 1
                                    end
                                    local.get 2
                                    i32.load8_u
                                    i32.const 32
                                    i32.and
                                    if  ;; label = @17
                                      local.get 1
                                      i32.const 0
                                      i32.store align=1
                                    end
                                    local.get 2
                                    local.get 6
                                    i32.store offset=84
                                    local.get 2
                                    local.get 3
                                    i32.store offset=80
                                    local.get 2
                                    local.get 47
                                    local.get 47
                                    local.get 48
                                    local.get 27
                                    local.get 27
                                    f32.ne
                                    select
                                    local.get 26
                                    local.get 26
                                    f32.ne
                                    select
                                    i64.store offset=164 align=4
                                  end
                                  local.get 4
                                  i64.load offset=336
                                  local.set 48
                                  local.get 4
                                  i64.load offset=360
                                  local.set 47
                                  local.get 2
                                  i32.const 0
                                  i32.store offset=88
                                  local.get 2
                                  i32.const 1065353216
                                  i32.store offset=28
                                  local.get 47
                                  i32.wrap_i64
                                  local.tee 3
                                  f32.reinterpret_i32
                                  local.tee 26
                                  local.get 48
                                  i32.wrap_i64
                                  local.tee 5
                                  f32.reinterpret_i32
                                  f32.eq
                                  local.get 47
                                  i64.const 32
                                  i64.shr_u
                                  i32.wrap_i64
                                  local.tee 6
                                  f32.reinterpret_i32
                                  local.tee 27
                                  local.get 48
                                  i64.const 32
                                  i64.shr_u
                                  i32.wrap_i64
                                  local.tee 7
                                  f32.reinterpret_i32
                                  f32.eq
                                  i32.and
                                  br_if 8 (;@7;)
                                  block  ;; label = @16
                                    local.get 2
                                    f32.load offset=92
                                    f32.const 0x0p+0 (;=0;)
                                    f32.lt
                                    if  ;; label = @17
                                      local.get 2
                                      i32.const 1065353216
                                      i32.store offset=92
                                      local.get 0
                                      local.set 1
                                      br 1 (;@16;)
                                    end
                                    local.get 2
                                    i32.load offset=40
                                    local.tee 1
                                    f32.load
                                    f32.const 0x1p+0 (;=1;)
                                    f32.lt
                                    if  ;; label = @17
                                      local.get 1
                                      i32.const 1065353216
                                      i32.store
                                    end
                                    local.get 2
                                    f32.load offset=32
                                    local.tee 28
                                    local.get 1
                                    f32.load offset=4
                                    f32.gt
                                    if  ;; label = @17
                                      local.get 1
                                      local.get 28
                                      f32.store offset=4
                                    end
                                    local.get 2
                                    i32.load offset=36
                                    local.tee 8
                                    local.get 1
                                    i32.load offset=8
                                    i32.gt_s
                                    if  ;; label = @17
                                      local.get 1
                                      local.get 8
                                      i32.store offset=8
                                    end
                                    local.get 2
                                    local.get 2
                                    i32.load offset=64
                                    local.tee 1
                                    local.get 2
                                    i32.load offset=68
                                    i32.ge_s
                                    if (result i32)  ;; label = @17
                                      local.get 11
                                      call $fn_306
                                      i32.eqz
                                      br_if 10 (;@7;)
                                      local.get 2
                                      i32.load offset=64
                                    else
                                      local.get 1
                                    end
                                    i32.const 1
                                    i32.add
                                    i32.store offset=64
                                    local.get 2
                                    local.get 2
                                    i32.load offset=60
                                    local.tee 1
                                    local.get 2
                                    i32.load offset=52
                                    i32.add
                                    i32.store offset=60
                                    local.get 1
                                    i32.eqz
                                    br_if 9 (;@7;)
                                  end
                                  local.get 1
                                  local.get 47
                                  i64.store offset=24 align=1
                                  local.get 1
                                  local.get 6
                                  i32.store offset=20 align=1
                                  local.get 1
                                  local.get 3
                                  i32.store offset=16 align=1
                                  local.get 1
                                  local.get 7
                                  i32.store offset=12 align=1
                                  local.get 1
                                  local.get 5
                                  i32.store offset=8 align=1
                                  local.get 1
                                  local.get 7
                                  i32.store offset=4 align=1
                                  local.get 1
                                  local.get 5
                                  i32.store align=1
                                  local.get 1
                                  local.get 2
                                  i64.load offset=164 align=4
                                  i64.store offset=32 align=1
                                  local.get 2
                                  i32.load8_u offset=184
                                  i32.const 1
                                  i32.ne
                                  if (result i32)  ;; label = @16
                                    local.get 1
                                    i32.const 40
                                    i32.add
                                  else
                                    local.get 1
                                    local.get 2
                                    i64.load offset=176
                                    i64.store offset=40 align=1
                                    local.get 1
                                    i32.const 48
                                    i32.add
                                  end
                                  local.set 1
                                  block  ;; label = @16
                                    local.get 2
                                    i32.load8_u offset=208
                                    i32.const 1
                                    i32.ne
                                    br_if 0 (;@16;)
                                    local.get 1
                                    local.get 2
                                    i32.load offset=188
                                    i32.store align=1
                                    local.get 2
                                    i32.load8_u offset=204
                                    i32.const 1
                                    i32.ne
                                    if  ;; label = @17
                                      local.get 1
                                      i32.const 4
                                      i32.add
                                      local.set 1
                                      br 1 (;@16;)
                                    end
                                    local.get 1
                                    local.get 2
                                    i32.load offset=192
                                    i32.store offset=4 align=1
                                    local.get 1
                                    local.get 2
                                    i32.load offset=196
                                    i32.store offset=8 align=1
                                    local.get 1
                                    local.get 2
                                    i32.load offset=200
                                    i32.store offset=12 align=1
                                    local.get 1
                                    i32.const 16
                                    i32.add
                                    local.set 1
                                  end
                                  local.get 2
                                  i32.load8_u
                                  i32.const 32
                                  i32.and
                                  if  ;; label = @16
                                    local.get 1
                                    i32.const 0
                                    i32.store align=1
                                  end
                                  local.get 2
                                  local.get 6
                                  i32.store offset=84
                                  local.get 2
                                  local.get 3
                                  i32.store offset=80
                                  local.get 2
                                  local.get 47
                                  local.get 47
                                  local.get 48
                                  local.get 27
                                  local.get 27
                                  f32.ne
                                  select
                                  local.get 26
                                  local.get 26
                                  f32.ne
                                  select
                                  i64.store offset=164 align=4
                                  br 8 (;@7;)
                                end
                                local.get 4
                                i32.load offset=304
                                local.tee 5
                                i64.extend_i32_u
                                local.get 4
                                i32.load offset=308
                                local.tee 6
                                i64.extend_i32_u
                                i64.const 32
                                i64.shl
                                i64.or
                                local.set 47
                                local.get 4
                                i32.load offset=312
                                local.tee 7
                                i64.extend_i32_u
                                local.get 4
                                i32.load offset=316
                                local.tee 8
                                i64.extend_i32_u
                                i64.const 32
                                i64.shl
                                i64.or
                                local.set 49
                                local.get 4
                                v128.load offset=288
                                local.tee 51
                                i32x4.extract_lane 1
                                local.tee 1
                                i64.extend_i32_u
                                i64.const 32
                                i64.shl
                                local.get 51
                                i32x4.extract_lane 0
                                local.tee 3
                                i64.extend_i32_u
                                i64.or
                                local.set 50
                                local.get 51
                                i32x4.extract_lane 2
                                local.tee 10
                                i64.extend_i32_u
                                local.get 51
                                i32x4.extract_lane 3
                                local.tee 14
                                i64.extend_i32_u
                                i64.const 32
                                i64.shl
                                i64.or
                                local.set 48
                                block  ;; label = @15
                                  local.get 10
                                  f32.reinterpret_i32
                                  local.tee 29
                                  local.get 5
                                  f32.reinterpret_i32
                                  local.tee 27
                                  local.get 27
                                  f32.add
                                  f32.sub
                                  local.get 7
                                  f32.reinterpret_i32
                                  local.tee 31
                                  f32.add
                                  local.tee 26
                                  local.get 2
                                  f32.load offset=8
                                  local.tee 32
                                  f32.mul
                                  local.get 14
                                  f32.reinterpret_i32
                                  local.tee 30
                                  local.get 6
                                  f32.reinterpret_i32
                                  local.tee 28
                                  local.get 28
                                  f32.add
                                  f32.sub
                                  local.get 8
                                  f32.reinterpret_i32
                                  local.tee 33
                                  f32.add
                                  local.tee 34
                                  local.get 2
                                  f32.load offset=16
                                  local.tee 36
                                  f32.mul
                                  f32.add
                                  local.tee 35
                                  local.get 35
                                  f32.mul
                                  local.get 26
                                  local.get 2
                                  f32.load offset=12
                                  local.tee 26
                                  f32.mul
                                  local.get 34
                                  local.get 2
                                  f32.load offset=20
                                  local.tee 34
                                  f32.mul
                                  f32.add
                                  local.tee 35
                                  local.get 35
                                  f32.mul
                                  f32.add
                                  local.tee 35
                                  local.get 3
                                  f32.reinterpret_i32
                                  local.tee 37
                                  local.get 29
                                  local.get 29
                                  f32.add
                                  f32.sub
                                  local.get 27
                                  f32.add
                                  local.tee 38
                                  local.get 32
                                  f32.mul
                                  local.get 1
                                  f32.reinterpret_i32
                                  local.tee 32
                                  local.get 30
                                  local.get 30
                                  f32.add
                                  f32.sub
                                  local.get 28
                                  f32.add
                                  local.tee 39
                                  local.get 36
                                  f32.mul
                                  f32.add
                                  local.tee 36
                                  local.get 36
                                  f32.mul
                                  local.get 38
                                  local.get 26
                                  f32.mul
                                  local.get 39
                                  local.get 34
                                  f32.mul
                                  f32.add
                                  local.tee 26
                                  local.get 26
                                  f32.mul
                                  f32.add
                                  local.tee 26
                                  local.get 26
                                  local.get 35
                                  f32.lt
                                  select
                                  f32.const 0x1.2p+3 (;=9;)
                                  f32.mul
                                  local.tee 26
                                  f32.const 0x1p+20 (;=1.04858e+06;)
                                  f32.le
                                  if  ;; label = @16
                                    local.get 2
                                    local.get 26
                                    f32.const 0x1p+0 (;=1;)
                                    local.get 26
                                    f32.const 0x1p+0 (;=1;)
                                    f32.gt
                                    select
                                    local.tee 26
                                    f32.store offset=28
                                    br 1 (;@15;)
                                  end
                                  local.get 2
                                  i32.const 1233125376
                                  i32.store offset=28
                                  f32.const 0x1p+40 (;=1.09951e+12;)
                                  local.get 26
                                  local.get 26
                                  f32.const 0x1p+40 (;=1.09951e+12;)
                                  f32.gt
                                  select
                                  f32.const 0x1p-20 (;=9.53674e-07;)
                                  f32.mul
                                  f32.sqrt
                                  f32.sqrt
                                  f32.ceil
                                  local.tee 26
                                  f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                                  local.get 26
                                  f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                                  f32.lt
                                  select
                                  local.tee 26
                                  f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                                  local.get 26
                                  f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                                  f32.gt
                                  select
                                  i32.trunc_sat_f32_s
                                  local.tee 1
                                  br_if 5 (;@10;)
                                  f32.const 0x1p+20 (;=1.04858e+06;)
                                  local.set 26
                                end
                                local.get 2
                                i32.const 0
                                i32.store offset=88
                                block  ;; label = @15
                                  local.get 29
                                  local.get 37
                                  f32.ne
                                  br_if 0 (;@15;)
                                  local.get 27
                                  local.get 29
                                  f32.ne
                                  br_if 0 (;@15;)
                                  local.get 27
                                  local.get 31
                                  f32.ne
                                  br_if 0 (;@15;)
                                  local.get 30
                                  local.get 32
                                  f32.ne
                                  br_if 0 (;@15;)
                                  local.get 28
                                  local.get 30
                                  f32.ne
                                  br_if 0 (;@15;)
                                  local.get 28
                                  local.get 33
                                  f32.eq
                                  br_if 6 (;@9;)
                                end
                                block  ;; label = @15
                                  local.get 2
                                  f32.load offset=92
                                  f32.const 0x0p+0 (;=0;)
                                  f32.lt
                                  if  ;; label = @16
                                    local.get 2
                                    local.get 26
                                    f32.store offset=92
                                    local.get 0
                                    local.set 3
                                    br 1 (;@15;)
                                  end
                                  local.get 2
                                  i32.load offset=40
                                  local.tee 1
                                  f32.load
                                  local.get 26
                                  f32.lt
                                  if  ;; label = @16
                                    local.get 1
                                    local.get 26
                                    f32.store
                                  end
                                  local.get 2
                                  f32.load offset=32
                                  local.tee 26
                                  local.get 1
                                  f32.load offset=4
                                  f32.gt
                                  if  ;; label = @16
                                    local.get 1
                                    local.get 26
                                    f32.store offset=4
                                  end
                                  local.get 2
                                  i32.load offset=36
                                  local.tee 3
                                  local.get 1
                                  i32.load offset=8
                                  i32.gt_s
                                  if  ;; label = @16
                                    local.get 1
                                    local.get 3
                                    i32.store offset=8
                                  end
                                  local.get 2
                                  local.get 2
                                  i32.load offset=64
                                  local.tee 1
                                  local.get 2
                                  i32.load offset=68
                                  i32.ge_s
                                  if (result i32)  ;; label = @16
                                    local.get 11
                                    call $fn_306
                                    i32.eqz
                                    br_if 7 (;@9;)
                                    local.get 2
                                    i32.load offset=64
                                  else
                                    local.get 1
                                  end
                                  i32.const 1
                                  i32.add
                                  i32.store offset=64
                                  local.get 2
                                  local.get 2
                                  i32.load offset=60
                                  local.tee 3
                                  local.get 2
                                  i32.load offset=52
                                  i32.add
                                  i32.store offset=60
                                  local.get 3
                                  i32.eqz
                                  br_if 6 (;@9;)
                                end
                                local.get 3
                                local.get 49
                                i64.store offset=24 align=1
                                local.get 3
                                local.get 6
                                i32.store offset=20 align=1
                                local.get 3
                                local.get 5
                                i32.store offset=16 align=1
                                local.get 3
                                local.get 51
                                v128.store align=1
                                local.get 3
                                local.get 2
                                i64.load offset=164 align=4
                                i64.store offset=32 align=1
                                local.get 2
                                i32.load8_u offset=184
                                i32.const 1
                                i32.ne
                                if (result i32)  ;; label = @15
                                  local.get 3
                                  i32.const 40
                                  i32.add
                                else
                                  local.get 3
                                  local.get 2
                                  i64.load offset=176
                                  i64.store offset=40 align=1
                                  local.get 3
                                  i32.const 48
                                  i32.add
                                end
                                local.set 1
                                block  ;; label = @15
                                  local.get 2
                                  i32.load8_u offset=208
                                  i32.const 1
                                  i32.ne
                                  br_if 0 (;@15;)
                                  local.get 1
                                  local.get 2
                                  i32.load offset=188
                                  i32.store align=1
                                  local.get 2
                                  i32.load8_u offset=204
                                  i32.const 1
                                  i32.ne
                                  if  ;; label = @16
                                    local.get 1
                                    i32.const 4
                                    i32.add
                                    local.set 1
                                    br 1 (;@15;)
                                  end
                                  local.get 1
                                  local.get 2
                                  i32.load offset=192
                                  i32.store offset=4 align=1
                                  local.get 1
                                  local.get 2
                                  i32.load offset=196
                                  i32.store offset=8 align=1
                                  local.get 1
                                  local.get 2
                                  i32.load offset=200
                                  i32.store offset=12 align=1
                                  local.get 1
                                  i32.const 16
                                  i32.add
                                  local.set 1
                                end
                                local.get 2
                                i32.load8_u
                                i32.const 32
                                i32.and
                                if  ;; label = @15
                                  local.get 1
                                  i32.const 0
                                  i32.store align=1
                                end
                                local.get 2
                                local.get 8
                                i32.store offset=84
                                local.get 2
                                local.get 7
                                i32.store offset=80
                                local.get 2
                                local.get 47
                                local.get 47
                                local.get 48
                                local.get 48
                                local.get 50
                                local.get 28
                                local.get 30
                                f32.ne
                                select
                                local.get 27
                                local.get 29
                                f32.ne
                                select
                                local.get 28
                                local.get 33
                                f32.ne
                                select
                                local.get 27
                                local.get 31
                                f32.ne
                                select
                                i64.store offset=164 align=4
                                br 5 (;@9;)
                              end
                              local.get 4
                              local.get 27
                              f32.store offset=596
                              local.get 4
                              local.get 28
                              f32.store offset=592
                              local.get 4
                              local.get 51
                              f32x4.extract_lane 1
                              f32.store offset=292
                              local.get 4
                              local.get 51
                              f32x4.extract_lane 0
                              f32.store offset=288
                              local.get 4
                              local.get 52
                              f32x4.extract_lane 1
                              f32.store offset=604
                              local.get 4
                              local.get 52
                              f32x4.extract_lane 0
                              f32.store offset=600
                              local.get 4
                              local.get 4
                              i64.load offset=592
                              i64.store offset=32
                              local.get 4
                              local.get 4
                              i64.load offset=288
                              i64.store offset=48
                              local.get 4
                              local.get 4
                              i64.load offset=600
                              i64.store offset=40
                              local.get 4
                              i32.const 40
                              i32.add
                              local.set 6
                              local.get 4
                              i32.const 32
                              i32.add
                              local.set 7
                              local.get 1
                              i32.const 3
                              i32.ge_s
                              if  ;; label = @14
                                local.get 2
                                i32.const 96
                                i32.add
                                local.set 3
                                local.get 2
                                i32.const 44
                                i32.add
                                local.set 8
                                loop  ;; label = @15
                                  local.get 7
                                  i64.load
                                  local.set 48
                                  local.get 6
                                  i64.load
                                  local.set 49
                                  local.get 4
                                  i64.load offset=48
                                  local.set 47
                                  local.get 2
                                  i32.const 0
                                  i32.store offset=88
                                  f32.const 0x1p+0 (;=1;)
                                  local.get 1
                                  local.tee 5
                                  f32.convert_i32_u
                                  local.tee 27
                                  f32.div
                                  local.tee 26
                                  local.get 49
                                  i64.const 32
                                  i64.shr_u
                                  i32.wrap_i64
                                  f32.reinterpret_i32
                                  local.tee 32
                                  local.get 47
                                  i64.const 32
                                  i64.shr_u
                                  i32.wrap_i64
                                  local.tee 17
                                  f32.reinterpret_i32
                                  local.tee 30
                                  f32.sub
                                  local.tee 37
                                  f32.mul
                                  local.get 30
                                  f32.add
                                  local.tee 34
                                  local.get 26
                                  local.get 26
                                  local.get 48
                                  i64.const 32
                                  i64.shr_u
                                  i32.wrap_i64
                                  f32.reinterpret_i32
                                  local.get 32
                                  f32.sub
                                  local.tee 38
                                  f32.mul
                                  local.get 32
                                  f32.add
                                  local.get 34
                                  f32.sub
                                  local.tee 39
                                  f32.mul
                                  f32.add
                                  local.tee 28
                                  local.get 34
                                  local.get 28
                                  f32.sub
                                  f32.const 0x1.555556p-1 (;=0.666667;)
                                  f32.mul
                                  f32.add
                                  local.set 29
                                  f32.const 0x1p+1 (;=2;)
                                  local.get 27
                                  f32.div
                                  local.tee 27
                                  local.get 49
                                  i32.wrap_i64
                                  f32.reinterpret_i32
                                  local.tee 36
                                  local.get 47
                                  i32.wrap_i64
                                  local.tee 18
                                  f32.reinterpret_i32
                                  local.tee 31
                                  f32.sub
                                  local.tee 40
                                  f32.mul
                                  local.get 31
                                  f32.add
                                  local.tee 35
                                  local.get 27
                                  local.get 26
                                  local.get 27
                                  f32.sub
                                  f32.const 0x1.555556p-1 (;=0.666667;)
                                  f32.mul
                                  f32.add
                                  local.tee 41
                                  local.get 27
                                  local.get 48
                                  i32.wrap_i64
                                  f32.reinterpret_i32
                                  local.get 36
                                  f32.sub
                                  local.tee 42
                                  f32.mul
                                  local.get 36
                                  f32.add
                                  local.tee 43
                                  local.get 35
                                  f32.sub
                                  local.tee 44
                                  f32.mul
                                  f32.add
                                  local.set 33
                                  local.get 26
                                  local.get 27
                                  local.get 26
                                  f32.sub
                                  f32.const 0x1.555556p-1 (;=0.666667;)
                                  f32.mul
                                  f32.add
                                  local.tee 45
                                  local.get 26
                                  local.get 42
                                  f32.mul
                                  local.get 36
                                  f32.add
                                  local.get 26
                                  local.get 40
                                  f32.mul
                                  local.get 31
                                  f32.add
                                  local.tee 36
                                  f32.sub
                                  local.tee 40
                                  f32.mul
                                  local.set 42
                                  local.get 41
                                  local.get 27
                                  local.get 38
                                  f32.mul
                                  local.get 32
                                  f32.add
                                  local.tee 41
                                  local.get 27
                                  local.get 37
                                  f32.mul
                                  local.get 30
                                  f32.add
                                  local.tee 38
                                  f32.sub
                                  local.tee 32
                                  f32.mul
                                  local.set 46
                                  local.get 45
                                  local.get 39
                                  f32.mul
                                  local.set 39
                                  local.get 36
                                  local.get 26
                                  local.get 40
                                  f32.mul
                                  f32.add
                                  local.tee 26
                                  i32.reinterpret_f32
                                  local.set 10
                                  local.get 35
                                  local.get 27
                                  local.get 44
                                  f32.mul
                                  f32.add
                                  local.set 35
                                  local.get 28
                                  i32.reinterpret_f32
                                  local.set 14
                                  local.get 27
                                  local.get 32
                                  f32.mul
                                  local.set 40
                                  local.get 36
                                  local.get 31
                                  f32.sub
                                  f32.const 0x1.555556p-1 (;=0.666667;)
                                  f32.mul
                                  local.get 31
                                  f32.add
                                  local.set 27
                                  local.get 34
                                  local.get 30
                                  f32.sub
                                  f32.const 0x1.555556p-1 (;=0.666667;)
                                  f32.mul
                                  local.get 30
                                  f32.add
                                  local.set 32
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      local.get 26
                                      local.get 36
                                      local.get 26
                                      f32.sub
                                      f32.const 0x1.555556p-1 (;=0.666667;)
                                      f32.mul
                                      f32.add
                                      local.tee 37
                                      local.get 26
                                      f32.ne
                                      local.tee 24
                                      br_if 0 (;@17;)
                                      local.get 27
                                      local.get 31
                                      f32.ne
                                      br_if 0 (;@17;)
                                      local.get 27
                                      local.get 37
                                      f32.ne
                                      br_if 0 (;@17;)
                                      local.get 28
                                      local.get 29
                                      f32.ne
                                      br_if 0 (;@17;)
                                      local.get 30
                                      local.get 32
                                      f32.ne
                                      br_if 0 (;@17;)
                                      local.get 29
                                      local.get 32
                                      f32.eq
                                      br_if 1 (;@16;)
                                    end
                                    block  ;; label = @17
                                      local.get 2
                                      f32.load offset=92
                                      f32.const 0x0p+0 (;=0;)
                                      f32.lt
                                      if  ;; label = @18
                                        local.get 2
                                        local.get 2
                                        f32.load offset=28
                                        f32.store offset=92
                                        local.get 3
                                        local.set 1
                                        br 1 (;@17;)
                                      end
                                      local.get 2
                                      f32.load offset=28
                                      local.tee 30
                                      local.get 2
                                      i32.load offset=40
                                      local.tee 1
                                      f32.load
                                      f32.gt
                                      if  ;; label = @18
                                        local.get 1
                                        local.get 30
                                        f32.store
                                      end
                                      local.get 2
                                      f32.load offset=32
                                      local.tee 30
                                      local.get 1
                                      f32.load offset=4
                                      f32.gt
                                      if  ;; label = @18
                                        local.get 1
                                        local.get 30
                                        f32.store offset=4
                                      end
                                      local.get 2
                                      i32.load offset=36
                                      local.tee 25
                                      local.get 1
                                      i32.load offset=8
                                      i32.gt_s
                                      if  ;; label = @18
                                        local.get 1
                                        local.get 25
                                        i32.store offset=8
                                      end
                                      local.get 2
                                      local.get 2
                                      i32.load offset=64
                                      local.tee 1
                                      local.get 2
                                      i32.load offset=68
                                      i32.ge_s
                                      if (result i32)  ;; label = @18
                                        local.get 8
                                        call $fn_306
                                        i32.eqz
                                        br_if 2 (;@16;)
                                        local.get 2
                                        i32.load offset=64
                                      else
                                        local.get 1
                                      end
                                      i32.const 1
                                      i32.add
                                      i32.store offset=64
                                      local.get 2
                                      local.get 2
                                      i32.load offset=60
                                      local.tee 1
                                      local.get 2
                                      i32.load offset=52
                                      i32.add
                                      i32.store offset=60
                                      local.get 1
                                      i32.eqz
                                      br_if 1 (;@16;)
                                    end
                                    local.get 1
                                    local.get 29
                                    f32.store offset=20 align=1
                                    local.get 1
                                    local.get 37
                                    f32.store offset=16 align=1
                                    local.get 1
                                    local.get 32
                                    f32.store offset=12 align=1
                                    local.get 1
                                    local.get 27
                                    f32.store offset=8 align=1
                                    local.get 1
                                    local.get 17
                                    i32.store offset=4 align=1
                                    local.get 1
                                    local.get 18
                                    i32.store align=1
                                    local.get 1
                                    local.get 10
                                    i64.extend_i32_u
                                    local.get 14
                                    i64.extend_i32_u
                                    i64.const 32
                                    i64.shl
                                    i64.or
                                    i64.store offset=24 align=1
                                    local.get 1
                                    local.get 2
                                    i64.load offset=164 align=4
                                    i64.store offset=32 align=1
                                    local.get 2
                                    i32.load8_u offset=184
                                    i32.const 1
                                    i32.ne
                                    if (result i32)  ;; label = @17
                                      local.get 1
                                      i32.const 40
                                      i32.add
                                    else
                                      local.get 1
                                      local.get 2
                                      i64.load offset=176
                                      i64.store offset=40 align=1
                                      local.get 1
                                      i32.const 48
                                      i32.add
                                    end
                                    local.set 1
                                    block  ;; label = @17
                                      local.get 2
                                      i32.load8_u offset=208
                                      i32.const 1
                                      i32.ne
                                      br_if 0 (;@17;)
                                      local.get 1
                                      local.get 2
                                      i32.load offset=188
                                      i32.store align=1
                                      local.get 2
                                      i32.load8_u offset=204
                                      i32.const 1
                                      i32.ne
                                      if  ;; label = @18
                                        local.get 1
                                        i32.const 4
                                        i32.add
                                        local.set 1
                                        br 1 (;@17;)
                                      end
                                      local.get 1
                                      local.get 2
                                      i32.load offset=192
                                      i32.store offset=4 align=1
                                      local.get 1
                                      local.get 2
                                      i32.load offset=196
                                      i32.store offset=8 align=1
                                      local.get 1
                                      local.get 2
                                      i32.load offset=200
                                      i32.store offset=12 align=1
                                      local.get 1
                                      i32.const 16
                                      i32.add
                                      local.set 1
                                    end
                                    local.get 2
                                    i32.load8_u
                                    i32.const 32
                                    i32.and
                                    if  ;; label = @17
                                      local.get 1
                                      i32.const 0
                                      i32.store align=1
                                    end
                                    local.get 2
                                    local.get 28
                                    f32.store offset=84
                                    local.get 2
                                    local.get 26
                                    f32.store offset=80
                                    local.get 2
                                    local.get 37
                                    i32.reinterpret_f32
                                    i64.extend_i32_u
                                    local.get 29
                                    i32.reinterpret_f32
                                    i64.extend_i32_u
                                    i64.const 32
                                    i64.shl
                                    i64.or
                                    local.tee 48
                                    local.get 48
                                    local.get 27
                                    i32.reinterpret_f32
                                    i64.extend_i32_u
                                    local.get 32
                                    i32.reinterpret_f32
                                    i64.extend_i32_u
                                    i64.const 32
                                    i64.shl
                                    i64.or
                                    local.tee 48
                                    local.get 48
                                    local.get 47
                                    local.get 29
                                    local.get 32
                                    f32.ne
                                    select
                                    local.get 27
                                    local.get 37
                                    f32.ne
                                    select
                                    local.get 28
                                    local.get 29
                                    f32.ne
                                    select
                                    local.get 24
                                    select
                                    i64.store offset=164 align=4
                                  end
                                  local.get 38
                                  local.get 40
                                  f32.add
                                  local.set 29
                                  local.get 36
                                  local.get 42
                                  f32.add
                                  local.set 30
                                  local.get 38
                                  local.get 46
                                  f32.add
                                  local.set 27
                                  local.get 34
                                  local.get 39
                                  f32.add
                                  local.set 31
                                  local.get 2
                                  i32.const 0
                                  i32.store offset=88
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      local.get 33
                                      local.get 35
                                      f32.ne
                                      local.tee 17
                                      br_if 0 (;@17;)
                                      local.get 30
                                      local.get 33
                                      f32.ne
                                      br_if 0 (;@17;)
                                      local.get 26
                                      local.get 30
                                      f32.ne
                                      br_if 0 (;@17;)
                                      local.get 27
                                      local.get 29
                                      f32.ne
                                      br_if 0 (;@17;)
                                      local.get 27
                                      local.get 31
                                      f32.ne
                                      br_if 0 (;@17;)
                                      local.get 28
                                      local.get 31
                                      f32.eq
                                      br_if 1 (;@16;)
                                    end
                                    block  ;; label = @17
                                      local.get 2
                                      f32.load offset=92
                                      f32.const 0x0p+0 (;=0;)
                                      f32.lt
                                      if  ;; label = @18
                                        local.get 2
                                        local.get 2
                                        f32.load offset=28
                                        f32.store offset=92
                                        local.get 3
                                        local.set 1
                                        br 1 (;@17;)
                                      end
                                      local.get 2
                                      f32.load offset=28
                                      local.tee 32
                                      local.get 2
                                      i32.load offset=40
                                      local.tee 1
                                      f32.load
                                      f32.gt
                                      if  ;; label = @18
                                        local.get 1
                                        local.get 32
                                        f32.store
                                      end
                                      local.get 2
                                      f32.load offset=32
                                      local.tee 32
                                      local.get 1
                                      f32.load offset=4
                                      f32.gt
                                      if  ;; label = @18
                                        local.get 1
                                        local.get 32
                                        f32.store offset=4
                                      end
                                      local.get 2
                                      i32.load offset=36
                                      local.tee 18
                                      local.get 1
                                      i32.load offset=8
                                      i32.gt_s
                                      if  ;; label = @18
                                        local.get 1
                                        local.get 18
                                        i32.store offset=8
                                      end
                                      local.get 2
                                      local.get 2
                                      i32.load offset=64
                                      local.tee 1
                                      local.get 2
                                      i32.load offset=68
                                      i32.ge_s
                                      if (result i32)  ;; label = @18
                                        local.get 8
                                        call $fn_306
                                        i32.eqz
                                        br_if 2 (;@16;)
                                        local.get 2
                                        i32.load offset=64
                                      else
                                        local.get 1
                                      end
                                      i32.const 1
                                      i32.add
                                      i32.store offset=64
                                      local.get 2
                                      local.get 2
                                      i32.load offset=60
                                      local.tee 1
                                      local.get 2
                                      i32.load offset=52
                                      i32.add
                                      i32.store offset=60
                                      local.get 1
                                      i32.eqz
                                      br_if 1 (;@16;)
                                    end
                                    local.get 1
                                    local.get 27
                                    f32.store offset=20 align=1
                                    local.get 1
                                    local.get 33
                                    f32.store offset=16 align=1
                                    local.get 1
                                    local.get 31
                                    f32.store offset=12 align=1
                                    local.get 1
                                    local.get 30
                                    f32.store offset=8 align=1
                                    local.get 1
                                    local.get 28
                                    f32.store offset=4 align=1
                                    local.get 1
                                    local.get 26
                                    f32.store align=1
                                    local.get 1
                                    local.get 35
                                    i32.reinterpret_f32
                                    i64.extend_i32_u
                                    local.get 29
                                    i32.reinterpret_f32
                                    i64.extend_i32_u
                                    i64.const 32
                                    i64.shl
                                    i64.or
                                    i64.store offset=24 align=1
                                    local.get 1
                                    local.get 2
                                    i64.load offset=164 align=4
                                    i64.store offset=32 align=1
                                    local.get 2
                                    i32.load8_u offset=184
                                    i32.const 1
                                    i32.ne
                                    if (result i32)  ;; label = @17
                                      local.get 1
                                      i32.const 40
                                      i32.add
                                    else
                                      local.get 1
                                      local.get 2
                                      i64.load offset=176
                                      i64.store offset=40 align=1
                                      local.get 1
                                      i32.const 48
                                      i32.add
                                    end
                                    local.set 1
                                    block  ;; label = @17
                                      local.get 2
                                      i32.load8_u offset=208
                                      i32.const 1
                                      i32.ne
                                      br_if 0 (;@17;)
                                      local.get 1
                                      local.get 2
                                      i32.load offset=188
                                      i32.store align=1
                                      local.get 2
                                      i32.load8_u offset=204
                                      i32.const 1
                                      i32.ne
                                      if  ;; label = @18
                                        local.get 1
                                        i32.const 4
                                        i32.add
                                        local.set 1
                                        br 1 (;@17;)
                                      end
                                      local.get 1
                                      local.get 2
                                      i32.load offset=192
                                      i32.store offset=4 align=1
                                      local.get 1
                                      local.get 2
                                      i32.load offset=196
                                      i32.store offset=8 align=1
                                      local.get 1
                                      local.get 2
                                      i32.load offset=200
                                      i32.store offset=12 align=1
                                      local.get 1
                                      i32.const 16
                                      i32.add
                                      local.set 1
                                    end
                                    local.get 2
                                    i32.load8_u
                                    i32.const 32
                                    i32.and
                                    if  ;; label = @17
                                      local.get 1
                                      i32.const 0
                                      i32.store align=1
                                    end
                                    local.get 2
                                    local.get 29
                                    f32.store offset=84
                                    local.get 2
                                    local.get 35
                                    f32.store offset=80
                                    local.get 2
                                    local.get 33
                                    i32.reinterpret_f32
                                    i64.extend_i32_u
                                    local.get 27
                                    i32.reinterpret_f32
                                    i64.extend_i32_u
                                    i64.const 32
                                    i64.shl
                                    i64.or
                                    local.tee 47
                                    local.get 47
                                    local.get 30
                                    i32.reinterpret_f32
                                    i64.extend_i32_u
                                    local.get 31
                                    i32.reinterpret_f32
                                    i64.extend_i32_u
                                    i64.const 32
                                    i64.shl
                                    i64.or
                                    local.tee 47
                                    local.get 47
                                    local.get 10
                                    i64.extend_i32_u
                                    local.get 14
                                    i64.extend_i32_u
                                    i64.const 32
                                    i64.shl
                                    i64.or
                                    local.get 27
                                    local.get 31
                                    f32.ne
                                    select
                                    local.get 30
                                    local.get 33
                                    f32.ne
                                    select
                                    local.get 27
                                    local.get 29
                                    f32.ne
                                    select
                                    local.get 17
                                    select
                                    i64.store offset=164 align=4
                                  end
                                  local.get 4
                                  local.get 29
                                  f32.store offset=52
                                  local.get 4
                                  local.get 35
                                  f32.store offset=48
                                  local.get 6
                                  local.get 41
                                  f32.store offset=4
                                  local.get 6
                                  local.get 43
                                  f32.store
                                  local.get 5
                                  i32.const 2
                                  i32.sub
                                  local.set 1
                                  local.get 5
                                  i32.const 4
                                  i32.gt_s
                                  br_if 0 (;@15;)
                                end
                              end
                              block  ;; label = @14
                                local.get 1
                                i32.const 2
                                i32.eq
                                if  ;; label = @15
                                  local.get 4
                                  i64.load offset=48
                                  local.set 47
                                  local.get 7
                                  v128.load64_zero
                                  local.set 53
                                  local.get 6
                                  v128.load64_zero
                                  local.set 51
                                  local.get 2
                                  i32.const 0
                                  i32.store offset=88
                                  local.get 51
                                  local.get 47
                                  i64x2.splat
                                  f32x4.add
                                  v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
                                  f32x4.mul
                                  local.tee 52
                                  local.get 51
                                  i8x16.shuffle 0 1 2 3 4 5 6 7 0 1 2 3 4 5 6 7
                                  local.get 47
                                  i32.wrap_i64
                                  local.tee 6
                                  f32.reinterpret_i32
                                  local.tee 33
                                  f32x4.splat
                                  local.get 47
                                  i64.const 32
                                  i64.shr_u
                                  i32.wrap_i64
                                  local.tee 8
                                  f32.reinterpret_i32
                                  local.tee 32
                                  f32x4.replace_lane 1
                                  local.get 52
                                  f32x4.extract_lane 0
                                  local.get 51
                                  local.get 53
                                  f32x4.add
                                  v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
                                  f32x4.mul
                                  local.tee 53
                                  f32x4.extract_lane 0
                                  local.tee 34
                                  f32.add
                                  f32.const 0x1p-1 (;=0.5;)
                                  f32.mul
                                  local.tee 26
                                  f32x4.replace_lane 2
                                  local.get 52
                                  f32x4.extract_lane 1
                                  local.get 53
                                  f32x4.extract_lane 1
                                  local.tee 36
                                  f32.add
                                  f32.const 0x1p-1 (;=0.5;)
                                  f32.mul
                                  local.tee 27
                                  f32x4.replace_lane 3
                                  local.tee 52
                                  f32x4.sub
                                  v128.const i32x4 0x3f2aaaab 0x3f2aaaab 0x3f2aaaab 0x3f2aaaab
                                  f32x4.mul
                                  local.get 52
                                  f32x4.add
                                  local.tee 51
                                  f32x4.extract_lane 3
                                  local.set 28
                                  local.get 51
                                  f32x4.extract_lane 1
                                  local.set 29
                                  local.get 51
                                  f32x4.extract_lane 0
                                  local.set 30
                                  local.get 27
                                  i32.reinterpret_f32
                                  local.set 3
                                  local.get 26
                                  i32.reinterpret_f32
                                  local.set 5
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      local.get 51
                                      f32x4.extract_lane 2
                                      local.tee 31
                                      local.get 26
                                      f32.ne
                                      br_if 0 (;@17;)
                                      local.get 30
                                      local.get 31
                                      f32.ne
                                      br_if 0 (;@17;)
                                      local.get 30
                                      local.get 33
                                      f32.ne
                                      br_if 0 (;@17;)
                                      local.get 27
                                      local.get 28
                                      f32.ne
                                      br_if 0 (;@17;)
                                      local.get 28
                                      local.get 29
                                      f32.ne
                                      br_if 0 (;@17;)
                                      local.get 29
                                      local.get 32
                                      f32.eq
                                      br_if 1 (;@16;)
                                    end
                                    block  ;; label = @17
                                      local.get 2
                                      f32.load offset=92
                                      f32.const 0x0p+0 (;=0;)
                                      f32.lt
                                      if  ;; label = @18
                                        local.get 2
                                        local.get 2
                                        f32.load offset=28
                                        f32.store offset=92
                                        local.get 2
                                        i32.const 96
                                        i32.add
                                        local.set 1
                                        br 1 (;@17;)
                                      end
                                      local.get 2
                                      f32.load offset=28
                                      local.tee 33
                                      local.get 2
                                      i32.load offset=40
                                      local.tee 1
                                      f32.load
                                      f32.gt
                                      if  ;; label = @18
                                        local.get 1
                                        local.get 33
                                        f32.store
                                      end
                                      local.get 2
                                      f32.load offset=32
                                      local.tee 33
                                      local.get 1
                                      f32.load offset=4
                                      f32.gt
                                      if  ;; label = @18
                                        local.get 1
                                        local.get 33
                                        f32.store offset=4
                                      end
                                      local.get 2
                                      i32.load offset=36
                                      local.tee 10
                                      local.get 1
                                      i32.load offset=8
                                      i32.gt_s
                                      if  ;; label = @18
                                        local.get 1
                                        local.get 10
                                        i32.store offset=8
                                      end
                                      local.get 2
                                      local.get 2
                                      i32.load offset=64
                                      local.tee 1
                                      local.get 2
                                      i32.load offset=68
                                      i32.ge_s
                                      if (result i32)  ;; label = @18
                                        local.get 2
                                        i32.const 44
                                        i32.add
                                        call $fn_306
                                        i32.eqz
                                        br_if 2 (;@16;)
                                        local.get 2
                                        i32.load offset=64
                                      else
                                        local.get 1
                                      end
                                      i32.const 1
                                      i32.add
                                      i32.store offset=64
                                      local.get 2
                                      local.get 2
                                      i32.load offset=60
                                      local.tee 1
                                      local.get 2
                                      i32.load offset=52
                                      i32.add
                                      i32.store offset=60
                                      local.get 1
                                      i32.eqz
                                      br_if 1 (;@16;)
                                    end
                                    local.get 1
                                    local.get 51
                                    v128.store offset=8 align=1
                                    local.get 1
                                    local.get 8
                                    i32.store offset=4 align=1
                                    local.get 1
                                    local.get 6
                                    i32.store align=1
                                    local.get 1
                                    local.get 5
                                    i64.extend_i32_u
                                    local.get 3
                                    i64.extend_i32_u
                                    i64.const 32
                                    i64.shl
                                    i64.or
                                    i64.store offset=24 align=1
                                    local.get 1
                                    local.get 2
                                    i64.load offset=164 align=4
                                    i64.store offset=32 align=1
                                    local.get 2
                                    i32.load8_u offset=184
                                    i32.const 1
                                    i32.ne
                                    if (result i32)  ;; label = @17
                                      local.get 1
                                      i32.const 40
                                      i32.add
                                    else
                                      local.get 1
                                      local.get 2
                                      i64.load offset=176
                                      i64.store offset=40 align=1
                                      local.get 1
                                      i32.const 48
                                      i32.add
                                    end
                                    local.set 1
                                    block  ;; label = @17
                                      local.get 2
                                      i32.load8_u offset=208
                                      i32.const 1
                                      i32.ne
                                      br_if 0 (;@17;)
                                      local.get 1
                                      local.get 2
                                      i32.load offset=188
                                      i32.store align=1
                                      local.get 2
                                      i32.load8_u offset=204
                                      i32.const 1
                                      i32.ne
                                      if  ;; label = @18
                                        local.get 1
                                        i32.const 4
                                        i32.add
                                        local.set 1
                                        br 1 (;@17;)
                                      end
                                      local.get 1
                                      local.get 2
                                      i32.load offset=192
                                      i32.store offset=4 align=1
                                      local.get 1
                                      local.get 2
                                      i32.load offset=196
                                      i32.store offset=8 align=1
                                      local.get 1
                                      local.get 2
                                      i32.load offset=200
                                      i32.store offset=12 align=1
                                      local.get 1
                                      i32.const 16
                                      i32.add
                                      local.set 1
                                    end
                                    local.get 2
                                    i32.load8_u
                                    i32.const 32
                                    i32.and
                                    if  ;; label = @17
                                      local.get 1
                                      i32.const 0
                                      i32.store align=1
                                    end
                                    local.get 2
                                    local.get 27
                                    f32.store offset=84
                                    local.get 2
                                    local.get 26
                                    f32.store offset=80
                                    local.get 2
                                    local.get 31
                                    i32.reinterpret_f32
                                    i64.extend_i32_u
                                    local.get 28
                                    i32.reinterpret_f32
                                    i64.extend_i32_u
                                    i64.const 32
                                    i64.shl
                                    i64.or
                                    local.tee 48
                                    local.get 48
                                    local.get 30
                                    i32.reinterpret_f32
                                    i64.extend_i32_u
                                    local.get 29
                                    i32.reinterpret_f32
                                    i64.extend_i32_u
                                    i64.const 32
                                    i64.shl
                                    i64.or
                                    local.tee 48
                                    local.get 48
                                    local.get 47
                                    local.get 51
                                    local.get 52
                                    local.get 51
                                    i8x16.shuffle 24 25 26 27 28 29 30 31 8 9 10 11 12 13 14 15
                                    f32x4.ne
                                    local.tee 51
                                    i32x4.extract_lane 1
                                    i32.const 1
                                    i32.and
                                    select
                                    local.get 51
                                    i32x4.extract_lane 0
                                    i32.const 1
                                    i32.and
                                    select
                                    local.get 51
                                    i32x4.extract_lane 3
                                    i32.const 1
                                    i32.and
                                    select
                                    local.get 51
                                    i32x4.extract_lane 2
                                    i32.const 1
                                    i32.and
                                    select
                                    i64.store offset=164 align=4
                                  end
                                  local.get 7
                                  i64.load
                                  local.set 47
                                  local.get 2
                                  i32.const 0
                                  i32.store offset=88
                                  local.get 27
                                  local.get 36
                                  local.get 27
                                  f32.sub
                                  f32.const 0x1.555556p-1 (;=0.666667;)
                                  f32.mul
                                  f32.add
                                  local.set 28
                                  local.get 26
                                  local.get 34
                                  local.get 26
                                  f32.sub
                                  f32.const 0x1.555556p-1 (;=0.666667;)
                                  f32.mul
                                  f32.add
                                  local.set 29
                                  local.get 53
                                  local.get 47
                                  i64x2.splat
                                  local.tee 51
                                  f32x4.sub
                                  v128.const i32x4 0x3f2aaaab 0x3f2aaaab 0x3f2aaaab 0x3f2aaaab
                                  f32x4.mul
                                  local.get 51
                                  f32x4.add
                                  local.tee 52
                                  f32x4.extract_lane 1
                                  local.set 30
                                  local.get 52
                                  f32x4.extract_lane 0
                                  local.set 31
                                  block  ;; label = @16
                                    local.get 52
                                    local.get 51
                                    f32x4.eq
                                    local.tee 53
                                    i32x4.extract_lane 0
                                    i32.const 1
                                    i32.and
                                    i32.eqz
                                    br_if 0 (;@16;)
                                    local.get 26
                                    local.get 29
                                    f32.ne
                                    br_if 0 (;@16;)
                                    local.get 29
                                    local.get 31
                                    f32.ne
                                    br_if 0 (;@16;)
                                    local.get 53
                                    i64x2.extend_low_i32x4_s
                                    i32x4.extract_lane 2
                                    i32.const 1
                                    i32.and
                                    i32.eqz
                                    br_if 0 (;@16;)
                                    local.get 27
                                    local.get 28
                                    f32.ne
                                    br_if 0 (;@16;)
                                    local.get 28
                                    local.get 30
                                    f32.eq
                                    br_if 2 (;@14;)
                                  end
                                  block  ;; label = @16
                                    local.get 2
                                    f32.load offset=92
                                    f32.const 0x0p+0 (;=0;)
                                    f32.lt
                                    if  ;; label = @17
                                      local.get 2
                                      local.get 2
                                      f32.load offset=28
                                      f32.store offset=92
                                      local.get 2
                                      i32.const 96
                                      i32.add
                                      local.set 1
                                      br 1 (;@16;)
                                    end
                                    local.get 2
                                    f32.load offset=28
                                    local.tee 33
                                    local.get 2
                                    i32.load offset=40
                                    local.tee 1
                                    f32.load
                                    f32.gt
                                    if  ;; label = @17
                                      local.get 1
                                      local.get 33
                                      f32.store
                                    end
                                    local.get 2
                                    f32.load offset=32
                                    local.tee 33
                                    local.get 1
                                    f32.load offset=4
                                    f32.gt
                                    if  ;; label = @17
                                      local.get 1
                                      local.get 33
                                      f32.store offset=4
                                    end
                                    local.get 2
                                    i32.load offset=36
                                    local.tee 6
                                    local.get 1
                                    i32.load offset=8
                                    i32.gt_s
                                    if  ;; label = @17
                                      local.get 1
                                      local.get 6
                                      i32.store offset=8
                                    end
                                    local.get 2
                                    local.get 2
                                    i32.load offset=64
                                    local.tee 1
                                    local.get 2
                                    i32.load offset=68
                                    i32.ge_s
                                    if (result i32)  ;; label = @17
                                      local.get 2
                                      i32.const 44
                                      i32.add
                                      call $fn_306
                                      i32.eqz
                                      br_if 3 (;@14;)
                                      local.get 2
                                      i32.load offset=64
                                    else
                                      local.get 1
                                    end
                                    i32.const 1
                                    i32.add
                                    i32.store offset=64
                                    local.get 2
                                    local.get 2
                                    i32.load offset=60
                                    local.tee 1
                                    local.get 2
                                    i32.load offset=52
                                    i32.add
                                    i32.store offset=60
                                    local.get 1
                                    i32.eqz
                                    br_if 2 (;@14;)
                                  end
                                  local.get 1
                                  local.get 47
                                  i64.store offset=24 align=1
                                  local.get 1
                                  local.get 30
                                  f32.store offset=20 align=1
                                  local.get 1
                                  local.get 31
                                  f32.store offset=16 align=1
                                  local.get 1
                                  local.get 28
                                  f32.store offset=12 align=1
                                  local.get 1
                                  local.get 29
                                  f32.store offset=8 align=1
                                  local.get 1
                                  local.get 27
                                  f32.store offset=4 align=1
                                  local.get 1
                                  local.get 26
                                  f32.store align=1
                                  local.get 1
                                  local.get 2
                                  i64.load offset=164 align=4
                                  i64.store offset=32 align=1
                                  local.get 2
                                  i32.load8_u offset=184
                                  i32.const 1
                                  i32.ne
                                  if (result i32)  ;; label = @16
                                    local.get 1
                                    i32.const 40
                                    i32.add
                                  else
                                    local.get 1
                                    local.get 2
                                    i64.load offset=176
                                    i64.store offset=40 align=1
                                    local.get 1
                                    i32.const 48
                                    i32.add
                                  end
                                  local.set 1
                                  block  ;; label = @16
                                    local.get 2
                                    i32.load8_u offset=208
                                    i32.const 1
                                    i32.ne
                                    br_if 0 (;@16;)
                                    local.get 1
                                    local.get 2
                                    i32.load offset=188
                                    i32.store align=1
                                    local.get 2
                                    i32.load8_u offset=204
                                    i32.const 1
                                    i32.ne
                                    if  ;; label = @17
                                      local.get 1
                                      i32.const 4
                                      i32.add
                                      local.set 1
                                      br 1 (;@16;)
                                    end
                                    local.get 1
                                    local.get 2
                                    i32.load offset=192
                                    i32.store offset=4 align=1
                                    local.get 1
                                    local.get 2
                                    i32.load offset=196
                                    i32.store offset=8 align=1
                                    local.get 1
                                    local.get 2
                                    i32.load offset=200
                                    i32.store offset=12 align=1
                                    local.get 1
                                    i32.const 16
                                    i32.add
                                    local.set 1
                                  end
                                  local.get 2
                                  i32.load8_u
                                  i32.const 32
                                  i32.and
                                  if  ;; label = @16
                                    local.get 1
                                    i32.const 0
                                    i32.store align=1
                                  end
                                  local.get 2
                                  local.get 47
                                  i64.const 32
                                  i64.shr_u
                                  i64.store32 offset=84
                                  local.get 2
                                  local.get 47
                                  i64.store32 offset=80
                                  local.get 2
                                  local.get 31
                                  i32.reinterpret_f32
                                  i64.extend_i32_u
                                  local.get 30
                                  i32.reinterpret_f32
                                  i64.extend_i32_u
                                  i64.const 32
                                  i64.shl
                                  i64.or
                                  local.tee 47
                                  local.get 47
                                  local.get 29
                                  i32.reinterpret_f32
                                  i64.extend_i32_u
                                  local.get 28
                                  i32.reinterpret_f32
                                  i64.extend_i32_u
                                  i64.const 32
                                  i64.shl
                                  i64.or
                                  local.tee 47
                                  local.get 47
                                  local.get 5
                                  i64.extend_i32_u
                                  local.get 3
                                  i64.extend_i32_u
                                  i64.const 32
                                  i64.shl
                                  i64.or
                                  local.get 28
                                  local.get 30
                                  f32.ne
                                  select
                                  local.get 29
                                  local.get 31
                                  f32.ne
                                  select
                                  local.get 52
                                  local.get 51
                                  f32x4.ne
                                  local.tee 51
                                  i64x2.extend_low_i32x4_s
                                  i32x4.extract_lane 2
                                  i32.const 1
                                  i32.and
                                  select
                                  local.get 51
                                  i32x4.extract_lane 0
                                  i32.const 1
                                  i32.and
                                  select
                                  i64.store offset=164 align=4
                                  br 1 (;@14;)
                                end
                                local.get 4
                                i64.load offset=48
                                local.set 47
                                local.get 6
                                v128.load64_zero
                                local.set 52
                                local.get 7
                                i64.load
                                local.set 48
                                local.get 2
                                i32.const 0
                                i32.store offset=88
                                local.get 52
                                local.get 48
                                i64x2.splat
                                local.tee 53
                                f32x4.sub
                                v128.const i32x4 0x3f2aaaab 0x3f2aaaab 0x3f2aaaab 0x3f2aaaab
                                f32x4.mul
                                local.get 53
                                f32x4.add
                                local.tee 51
                                f32x4.extract_lane 1
                                local.set 26
                                local.get 51
                                f32x4.extract_lane 0
                                local.set 27
                                local.get 52
                                local.get 47
                                i64x2.splat
                                local.tee 55
                                f32x4.sub
                                v128.const i32x4 0x3f2aaaab 0x3f2aaaab 0x3f2aaaab 0x3f2aaaab
                                f32x4.mul
                                local.get 55
                                f32x4.add
                                local.tee 52
                                f32x4.extract_lane 1
                                local.set 28
                                local.get 52
                                f32x4.extract_lane 0
                                local.set 29
                                block  ;; label = @15
                                  local.get 51
                                  local.get 53
                                  f32x4.eq
                                  local.tee 54
                                  i32x4.extract_lane 0
                                  i32.const 1
                                  i32.and
                                  i32.eqz
                                  br_if 0 (;@15;)
                                  local.get 52
                                  local.get 55
                                  f32x4.eq
                                  i64x2.extend_low_i32x4_s
                                  local.tee 55
                                  i32x4.extract_lane 0
                                  i32.const 1
                                  i32.and
                                  i32.eqz
                                  br_if 0 (;@15;)
                                  local.get 27
                                  local.get 29
                                  f32.ne
                                  br_if 0 (;@15;)
                                  local.get 54
                                  i64x2.extend_low_i32x4_s
                                  i32x4.extract_lane 2
                                  i32.const 1
                                  i32.and
                                  i32.eqz
                                  br_if 0 (;@15;)
                                  local.get 55
                                  i32x4.extract_lane 2
                                  i32.const 1
                                  i32.and
                                  i32.eqz
                                  br_if 0 (;@15;)
                                  local.get 26
                                  local.get 28
                                  f32.eq
                                  br_if 1 (;@14;)
                                end
                                block  ;; label = @15
                                  local.get 2
                                  f32.load offset=92
                                  f32.const 0x0p+0 (;=0;)
                                  f32.lt
                                  if  ;; label = @16
                                    local.get 2
                                    local.get 2
                                    f32.load offset=28
                                    f32.store offset=92
                                    local.get 2
                                    i32.const 96
                                    i32.add
                                    local.set 1
                                    br 1 (;@15;)
                                  end
                                  local.get 2
                                  f32.load offset=28
                                  local.tee 30
                                  local.get 2
                                  i32.load offset=40
                                  local.tee 1
                                  f32.load
                                  f32.gt
                                  if  ;; label = @16
                                    local.get 1
                                    local.get 30
                                    f32.store
                                  end
                                  local.get 2
                                  f32.load offset=32
                                  local.tee 30
                                  local.get 1
                                  f32.load offset=4
                                  f32.gt
                                  if  ;; label = @16
                                    local.get 1
                                    local.get 30
                                    f32.store offset=4
                                  end
                                  local.get 2
                                  i32.load offset=36
                                  local.tee 3
                                  local.get 1
                                  i32.load offset=8
                                  i32.gt_s
                                  if  ;; label = @16
                                    local.get 1
                                    local.get 3
                                    i32.store offset=8
                                  end
                                  local.get 2
                                  local.get 2
                                  i32.load offset=64
                                  local.tee 1
                                  local.get 2
                                  i32.load offset=68
                                  i32.ge_s
                                  if (result i32)  ;; label = @16
                                    local.get 2
                                    i32.const 44
                                    i32.add
                                    call $fn_306
                                    i32.eqz
                                    br_if 2 (;@14;)
                                    local.get 2
                                    i32.load offset=64
                                  else
                                    local.get 1
                                  end
                                  i32.const 1
                                  i32.add
                                  i32.store offset=64
                                  local.get 2
                                  local.get 2
                                  i32.load offset=60
                                  local.tee 1
                                  local.get 2
                                  i32.load offset=52
                                  i32.add
                                  i32.store offset=60
                                  local.get 1
                                  i32.eqz
                                  br_if 1 (;@14;)
                                end
                                local.get 1
                                local.get 48
                                i64.store offset=24 align=1
                                local.get 1
                                local.get 47
                                i64.const 32
                                i64.shr_u
                                i64.store32 offset=4 align=1
                                local.get 1
                                local.get 47
                                i64.store32 align=1
                                local.get 1
                                local.get 52
                                local.get 51
                                i8x16.shuffle 0 1 2 3 4 5 6 7 16 17 18 19 20 21 22 23
                                v128.store offset=8 align=1
                                local.get 1
                                local.get 2
                                i64.load offset=164 align=4
                                i64.store offset=32 align=1
                                local.get 2
                                i32.load8_u offset=184
                                i32.const 1
                                i32.ne
                                if (result i32)  ;; label = @15
                                  local.get 1
                                  i32.const 40
                                  i32.add
                                else
                                  local.get 1
                                  local.get 2
                                  i64.load offset=176
                                  i64.store offset=40 align=1
                                  local.get 1
                                  i32.const 48
                                  i32.add
                                end
                                local.set 1
                                block  ;; label = @15
                                  local.get 2
                                  i32.load8_u offset=208
                                  i32.const 1
                                  i32.ne
                                  br_if 0 (;@15;)
                                  local.get 1
                                  local.get 2
                                  i32.load offset=188
                                  i32.store align=1
                                  local.get 2
                                  i32.load8_u offset=204
                                  i32.const 1
                                  i32.ne
                                  if  ;; label = @16
                                    local.get 1
                                    i32.const 4
                                    i32.add
                                    local.set 1
                                    br 1 (;@15;)
                                  end
                                  local.get 1
                                  local.get 2
                                  i32.load offset=192
                                  i32.store offset=4 align=1
                                  local.get 1
                                  local.get 2
                                  i32.load offset=196
                                  i32.store offset=8 align=1
                                  local.get 1
                                  local.get 2
                                  i32.load offset=200
                                  i32.store offset=12 align=1
                                  local.get 1
                                  i32.const 16
                                  i32.add
                                  local.set 1
                                end
                                local.get 2
                                i32.load8_u
                                i32.const 32
                                i32.and
                                if  ;; label = @15
                                  local.get 1
                                  i32.const 0
                                  i32.store align=1
                                end
                                local.get 2
                                local.get 48
                                i64.const 32
                                i64.shr_u
                                i64.store32 offset=84
                                local.get 2
                                local.get 48
                                i64.store32 offset=80
                                local.get 2
                                local.get 27
                                i32.reinterpret_f32
                                i64.extend_i32_u
                                local.get 26
                                i32.reinterpret_f32
                                i64.extend_i32_u
                                i64.const 32
                                i64.shl
                                i64.or
                                local.tee 48
                                local.get 48
                                local.get 29
                                i32.reinterpret_f32
                                i64.extend_i32_u
                                local.get 28
                                i32.reinterpret_f32
                                i64.extend_i32_u
                                i64.const 32
                                i64.shl
                                i64.or
                                local.tee 48
                                local.get 48
                                local.get 47
                                local.get 52
                                local.get 51
                                f32x4.ne
                                local.tee 52
                                i64x2.extend_low_i32x4_s
                                i32x4.extract_lane 2
                                i32.const 1
                                i32.and
                                select
                                local.get 52
                                i32x4.extract_lane 0
                                i32.const 1
                                i32.and
                                select
                                local.get 51
                                local.get 53
                                f32x4.ne
                                local.tee 51
                                i64x2.extend_low_i32x4_s
                                i32x4.extract_lane 2
                                i32.const 1
                                i32.and
                                select
                                local.get 51
                                i32x4.extract_lane 0
                                i32.const 1
                                i32.and
                                select
                                i64.store offset=164 align=4
                              end
                              br 6 (;@7;)
                            end
                            local.get 4
                            local.get 32
                            f32.store offset=292
                            local.get 4
                            local.get 33
                            f32.store offset=288
                            local.get 4
                            local.get 31
                            f32.store offset=604
                            local.get 4
                            local.get 30
                            f32.store offset=600
                            local.get 4
                            local.get 28
                            f32.store offset=596
                            local.get 4
                            local.get 29
                            f32.store offset=592
                            local.get 4
                            local.get 4
                            i64.load offset=288
                            i64.store offset=72
                            local.get 4
                            local.get 4
                            i64.load offset=600
                            i64.store offset=64
                            local.get 4
                            local.get 4
                            i64.load offset=592
                            i64.store offset=56
                            local.get 27
                            local.get 4
                            i32.const -64
                            i32.sub
                            i64.load
                            local.tee 47
                            i32.wrap_i64
                            f32.reinterpret_i32
                            f32.mul
                            local.set 31
                            local.get 27
                            local.get 47
                            i64.const 32
                            i64.shr_u
                            i32.wrap_i64
                            f32.reinterpret_i32
                            f32.mul
                            local.set 28
                            local.get 4
                            i64.load offset=56
                            local.tee 47
                            i64.const 32
                            i64.shr_u
                            i32.wrap_i64
                            local.tee 6
                            f32.reinterpret_i32
                            local.set 33
                            local.get 4
                            f32.load offset=76
                            local.set 36
                            local.get 4
                            f32.load offset=72
                            local.set 26
                            local.get 47
                            i32.wrap_i64
                            local.tee 7
                            f32.reinterpret_i32
                            local.set 34
                            f32.const 0x1p+0 (;=1;)
                            local.set 30
                            local.get 1
                            i32.const 2
                            i32.ge_s
                            if  ;; label = @13
                              v128.const i32x4 0x00000000 0x3f800000 0x00000000 0x00000000
                              local.get 33
                              f32x4.replace_lane 0
                              local.set 54
                              v128.const i32x4 0x00000000 0x3f800000 0x00000000 0x00000000
                              local.get 36
                              f32x4.replace_lane 0
                              local.set 51
                              local.get 2
                              i32.const 96
                              i32.add
                              local.set 5
                              local.get 2
                              i32.const 44
                              i32.add
                              local.set 8
                              local.get 28
                              f32x4.splat
                              local.get 27
                              f32x4.replace_lane 1
                              local.set 53
                              loop  ;; label = @14
                                local.get 2
                                i32.const 1065353216
                                i32.store offset=88
                                local.get 51
                                local.tee 52
                                local.get 53
                                local.get 51
                                f32x4.sub
                                f32.const 0x1p+0 (;=1;)
                                local.get 1
                                local.tee 3
                                f32.convert_i32_u
                                f32.div
                                local.tee 29
                                f32x4.splat
                                local.tee 51
                                f32x4.mul
                                f32x4.add
                                local.tee 55
                                local.get 51
                                local.get 53
                                local.get 51
                                local.get 54
                                local.get 53
                                f32x4.sub
                                f32x4.mul
                                f32x4.add
                                local.tee 53
                                local.get 55
                                f32x4.sub
                                f32x4.mul
                                f32x4.add
                                local.tee 51
                                f32x4.extract_lane 0
                                local.tee 36
                                local.get 51
                                f32x4.extract_lane 1
                                local.tee 30
                                f32.div
                                local.set 28
                                local.get 26
                                local.tee 27
                                local.get 31
                                local.get 26
                                f32.sub
                                local.get 29
                                f32.mul
                                f32.add
                                local.tee 37
                                local.get 29
                                local.get 31
                                local.get 29
                                local.get 34
                                local.get 31
                                f32.sub
                                f32.mul
                                f32.add
                                local.tee 31
                                local.get 37
                                f32.sub
                                f32.mul
                                f32.add
                                local.tee 26
                                local.get 30
                                f32.div
                                local.set 29
                                local.get 55
                                f32x4.extract_lane 0
                                local.get 55
                                f32x4.extract_lane 1
                                local.tee 38
                                f32.div
                                local.set 32
                                local.get 52
                                f32x4.extract_lane 0
                                local.get 52
                                f32x4.extract_lane 1
                                local.tee 39
                                f32.div
                                local.set 35
                                block  ;; label = @15
                                  block  ;; label = @16
                                    local.get 27
                                    local.get 39
                                    f32.div
                                    local.tee 40
                                    local.get 37
                                    local.get 38
                                    f32.div
                                    local.tee 27
                                    f32.ne
                                    br_if 0 (;@16;)
                                    local.get 27
                                    local.get 29
                                    f32.ne
                                    br_if 0 (;@16;)
                                    local.get 32
                                    local.get 35
                                    f32.ne
                                    br_if 0 (;@16;)
                                    local.get 28
                                    local.get 32
                                    f32.eq
                                    br_if 1 (;@15;)
                                  end
                                  block  ;; label = @16
                                    local.get 2
                                    f32.load offset=92
                                    f32.const 0x0p+0 (;=0;)
                                    f32.lt
                                    if  ;; label = @17
                                      local.get 2
                                      local.get 2
                                      f32.load offset=28
                                      f32.store offset=92
                                      local.get 5
                                      local.set 1
                                      br 1 (;@16;)
                                    end
                                    local.get 2
                                    f32.load offset=28
                                    local.tee 37
                                    local.get 2
                                    i32.load offset=40
                                    local.tee 1
                                    f32.load
                                    f32.gt
                                    if  ;; label = @17
                                      local.get 1
                                      local.get 37
                                      f32.store
                                    end
                                    local.get 2
                                    f32.load offset=32
                                    local.tee 37
                                    local.get 1
                                    f32.load offset=4
                                    f32.gt
                                    if  ;; label = @17
                                      local.get 1
                                      local.get 37
                                      f32.store offset=4
                                    end
                                    local.get 2
                                    i32.load offset=36
                                    local.tee 10
                                    local.get 1
                                    i32.load offset=8
                                    i32.gt_s
                                    if  ;; label = @17
                                      local.get 1
                                      local.get 10
                                      i32.store offset=8
                                    end
                                    local.get 2
                                    local.get 2
                                    i32.load offset=64
                                    local.tee 1
                                    local.get 2
                                    i32.load offset=68
                                    i32.ge_s
                                    if (result i32)  ;; label = @17
                                      local.get 8
                                      call $fn_306
                                      i32.eqz
                                      br_if 2 (;@15;)
                                      local.get 2
                                      i32.load offset=64
                                    else
                                      local.get 1
                                    end
                                    i32.const 1
                                    i32.add
                                    i32.store offset=64
                                    local.get 2
                                    local.get 2
                                    i32.load offset=60
                                    local.tee 1
                                    local.get 2
                                    i32.load offset=52
                                    i32.add
                                    i32.store offset=60
                                    local.get 1
                                    i32.eqz
                                    br_if 1 (;@15;)
                                  end
                                  local.get 1
                                  i32.const 2139095040
                                  i32.store offset=28 align=1
                                  local.get 1
                                  local.get 38
                                  local.get 39
                                  local.get 30
                                  f32.mul
                                  f32.sqrt
                                  f32.div
                                  f32.store offset=24 align=1
                                  local.get 1
                                  local.get 28
                                  f32.store offset=20 align=1
                                  local.get 1
                                  local.get 29
                                  f32.store offset=16 align=1
                                  local.get 1
                                  local.get 32
                                  f32.store offset=12 align=1
                                  local.get 1
                                  local.get 27
                                  f32.store offset=8 align=1
                                  local.get 1
                                  local.get 35
                                  f32.store offset=4 align=1
                                  local.get 1
                                  local.get 40
                                  f32.store align=1
                                  local.get 1
                                  local.get 2
                                  i64.load offset=164 align=4
                                  i64.store offset=32 align=1
                                  local.get 2
                                  i32.load8_u offset=184
                                  i32.const 1
                                  i32.ne
                                  if (result i32)  ;; label = @16
                                    local.get 1
                                    i32.const 40
                                    i32.add
                                  else
                                    local.get 1
                                    local.get 2
                                    i64.load offset=176
                                    i64.store offset=40 align=1
                                    local.get 1
                                    i32.const 48
                                    i32.add
                                  end
                                  local.set 1
                                  block  ;; label = @16
                                    local.get 2
                                    i32.load8_u offset=208
                                    i32.const 1
                                    i32.ne
                                    br_if 0 (;@16;)
                                    local.get 1
                                    local.get 2
                                    i32.load offset=188
                                    i32.store align=1
                                    local.get 2
                                    i32.load8_u offset=204
                                    i32.const 1
                                    i32.ne
                                    if  ;; label = @17
                                      local.get 1
                                      i32.const 4
                                      i32.add
                                      local.set 1
                                      br 1 (;@16;)
                                    end
                                    local.get 1
                                    local.get 2
                                    i32.load offset=192
                                    i32.store offset=4 align=1
                                    local.get 1
                                    local.get 2
                                    i32.load offset=196
                                    i32.store offset=8 align=1
                                    local.get 1
                                    local.get 2
                                    i32.load offset=200
                                    i32.store offset=12 align=1
                                    local.get 1
                                    i32.const 16
                                    i32.add
                                    local.set 1
                                  end
                                  local.get 2
                                  i32.load8_u
                                  i32.const 32
                                  i32.and
                                  if  ;; label = @16
                                    local.get 1
                                    i32.const 1065353216
                                    i32.store align=1
                                  end
                                  local.get 2
                                  local.get 28
                                  f32.store offset=84
                                  local.get 2
                                  local.get 29
                                  f32.store offset=80
                                  local.get 2
                                  local.get 29
                                  i32.reinterpret_f32
                                  i64.extend_i32_u
                                  local.get 28
                                  i32.reinterpret_f32
                                  i64.extend_i32_u
                                  i64.const 32
                                  i64.shl
                                  i64.or
                                  local.tee 48
                                  local.get 48
                                  local.get 27
                                  i32.reinterpret_f32
                                  i64.extend_i32_u
                                  local.get 32
                                  i32.reinterpret_f32
                                  i64.extend_i32_u
                                  i64.const 32
                                  i64.shl
                                  i64.or
                                  local.tee 48
                                  local.get 48
                                  local.get 40
                                  i32.reinterpret_f32
                                  i64.extend_i32_u
                                  local.get 35
                                  i32.reinterpret_f32
                                  i64.extend_i32_u
                                  i64.const 32
                                  i64.shl
                                  i64.or
                                  local.get 28
                                  local.get 32
                                  f32.ne
                                  select
                                  local.get 27
                                  local.get 29
                                  f32.ne
                                  select
                                  local.get 28
                                  local.get 28
                                  f32.ne
                                  select
                                  local.get 29
                                  local.get 29
                                  f32.ne
                                  select
                                  i64.store offset=164 align=4
                                end
                                local.get 3
                                i32.const 1
                                i32.sub
                                local.set 1
                                local.get 3
                                i32.const 2
                                i32.gt_s
                                br_if 0 (;@14;)
                              end
                              local.get 53
                              f32x4.extract_lane 0
                              local.set 28
                              local.get 53
                              f32x4.extract_lane 1
                              local.set 27
                            end
                            local.get 2
                            i32.const 1065353216
                            i32.store offset=88
                            local.get 28
                            local.get 27
                            f32.div
                            local.set 28
                            local.get 36
                            local.get 30
                            f32.div
                            local.set 29
                            local.get 26
                            local.get 30
                            f32.div
                            local.set 26
                            block  ;; label = @13
                              block  ;; label = @14
                                local.get 31
                                local.get 27
                                f32.div
                                local.tee 31
                                local.get 34
                                f32.ne
                                local.tee 3
                                br_if 0 (;@14;)
                                local.get 26
                                local.get 31
                                f32.ne
                                br_if 0 (;@14;)
                                local.get 28
                                local.get 33
                                f32.ne
                                br_if 0 (;@14;)
                                local.get 28
                                local.get 29
                                f32.eq
                                br_if 1 (;@13;)
                              end
                              block  ;; label = @14
                                local.get 2
                                f32.load offset=92
                                f32.const 0x0p+0 (;=0;)
                                f32.lt
                                if  ;; label = @15
                                  local.get 2
                                  local.get 2
                                  f32.load offset=28
                                  f32.store offset=92
                                  local.get 2
                                  i32.const 96
                                  i32.add
                                  local.set 1
                                  br 1 (;@14;)
                                end
                                local.get 2
                                f32.load offset=28
                                local.tee 32
                                local.get 2
                                i32.load offset=40
                                local.tee 1
                                f32.load
                                f32.gt
                                if  ;; label = @15
                                  local.get 1
                                  local.get 32
                                  f32.store
                                end
                                local.get 2
                                f32.load offset=32
                                local.tee 32
                                local.get 1
                                f32.load offset=4
                                f32.gt
                                if  ;; label = @15
                                  local.get 1
                                  local.get 32
                                  f32.store offset=4
                                end
                                local.get 2
                                i32.load offset=36
                                local.tee 5
                                local.get 1
                                i32.load offset=8
                                i32.gt_s
                                if  ;; label = @15
                                  local.get 1
                                  local.get 5
                                  i32.store offset=8
                                end
                                local.get 2
                                local.get 2
                                i32.load offset=64
                                local.tee 1
                                local.get 2
                                i32.load offset=68
                                i32.ge_s
                                if (result i32)  ;; label = @15
                                  local.get 2
                                  i32.const 44
                                  i32.add
                                  call $fn_306
                                  i32.eqz
                                  br_if 2 (;@13;)
                                  local.get 2
                                  i32.load offset=64
                                else
                                  local.get 1
                                end
                                i32.const 1
                                i32.add
                                i32.store offset=64
                                local.get 2
                                local.get 2
                                i32.load offset=60
                                local.tee 1
                                local.get 2
                                i32.load offset=52
                                i32.add
                                i32.store offset=60
                                local.get 1
                                i32.eqz
                                br_if 1 (;@13;)
                              end
                              local.get 1
                              i32.const 2139095040
                              i32.store offset=28 align=1
                              local.get 1
                              local.get 27
                              local.get 30
                              f32.sqrt
                              f32.div
                              f32.store offset=24 align=1
                              local.get 1
                              local.get 6
                              i32.store offset=20 align=1
                              local.get 1
                              local.get 7
                              i32.store offset=16 align=1
                              local.get 1
                              local.get 28
                              f32.store offset=12 align=1
                              local.get 1
                              local.get 31
                              f32.store offset=8 align=1
                              local.get 1
                              local.get 29
                              f32.store offset=4 align=1
                              local.get 1
                              local.get 26
                              f32.store align=1
                              local.get 1
                              local.get 2
                              i64.load offset=164 align=4
                              i64.store offset=32 align=1
                              local.get 2
                              i32.load8_u offset=184
                              i32.const 1
                              i32.ne
                              if (result i32)  ;; label = @14
                                local.get 1
                                i32.const 40
                                i32.add
                              else
                                local.get 1
                                local.get 2
                                i64.load offset=176
                                i64.store offset=40 align=1
                                local.get 1
                                i32.const 48
                                i32.add
                              end
                              local.set 1
                              block  ;; label = @14
                                local.get 2
                                i32.load8_u offset=208
                                i32.const 1
                                i32.ne
                                br_if 0 (;@14;)
                                local.get 1
                                local.get 2
                                i32.load offset=188
                                i32.store align=1
                                local.get 2
                                i32.load8_u offset=204
                                i32.const 1
                                i32.ne
                                if  ;; label = @15
                                  local.get 1
                                  i32.const 4
                                  i32.add
                                  local.set 1
                                  br 1 (;@14;)
                                end
                                local.get 1
                                local.get 2
                                i32.load offset=192
                                i32.store offset=4 align=1
                                local.get 1
                                local.get 2
                                i32.load offset=196
                                i32.store offset=8 align=1
                                local.get 1
                                local.get 2
                                i32.load offset=200
                                i32.store offset=12 align=1
                                local.get 1
                                i32.const 16
                                i32.add
                                local.set 1
                              end
                              local.get 2
                              i32.load8_u
                              i32.const 32
                              i32.and
                              if  ;; label = @14
                                local.get 1
                                i32.const 1065353216
                                i32.store align=1
                              end
                              local.get 2
                              local.get 6
                              i32.store offset=84
                              local.get 2
                              local.get 7
                              i32.store offset=80
                              local.get 2
                              local.get 47
                              local.get 47
                              local.get 31
                              i32.reinterpret_f32
                              i64.extend_i32_u
                              local.get 28
                              i32.reinterpret_f32
                              i64.extend_i32_u
                              i64.const 32
                              i64.shl
                              i64.or
                              local.tee 47
                              local.get 47
                              local.get 26
                              i32.reinterpret_f32
                              i64.extend_i32_u
                              local.get 29
                              i32.reinterpret_f32
                              i64.extend_i32_u
                              i64.const 32
                              i64.shl
                              i64.or
                              local.get 28
                              local.get 33
                              f32.ne
                              select
                              local.get 3
                              select
                              local.get 33
                              local.get 33
                              f32.ne
                              select
                              local.get 34
                              local.get 34
                              f32.ne
                              select
                              i64.store offset=164 align=4
                            end
                            br 5 (;@7;)
                          end
                          local.get 4
                          local.get 48
                          i64.store offset=600
                          local.get 4
                          local.get 50
                          i64.store offset=288
                          local.get 4
                          local.get 47
                          i64.store offset=592
                          local.get 4
                          local.get 49
                          i64.store offset=584
                          local.get 4
                          local.get 50
                          i64.store offset=200
                          local.get 4
                          local.get 48
                          i64.store offset=192
                          local.get 4
                          local.get 47
                          i64.store offset=184
                          local.get 4
                          local.get 49
                          i64.store offset=176
                          local.get 2
                          local.get 4
                          i32.const 200
                          i32.add
                          local.get 4
                          i32.const 192
                          i32.add
                          local.get 4
                          i32.const 184
                          i32.add
                          local.get 4
                          i32.const 176
                          i32.add
                          local.get 1
                          call $fn_1842
                          br 4 (;@7;)
                        end
                        local.get 4
                        local.get 48
                        i64.store offset=592
                        local.get 4
                        local.get 50
                        i64.store offset=600
                        local.get 4
                        local.get 47
                        i64.store offset=584
                        local.get 4
                        local.get 49
                        i64.store offset=576
                        local.get 4
                        local.get 50
                        i64.store offset=264
                        local.get 4
                        local.get 48
                        i64.store offset=256
                        local.get 4
                        local.get 47
                        i64.store offset=248
                        local.get 4
                        local.get 49
                        i64.store offset=240
                        local.get 2
                        local.get 4
                        i32.const 264
                        i32.add
                        local.get 4
                        i32.const 256
                        i32.add
                        local.get 4
                        i32.const 248
                        i32.add
                        local.get 4
                        i32.const 240
                        i32.add
                        local.get 3
                        call $fn_1842
                        br 2 (;@8;)
                      end
                      local.get 4
                      local.get 48
                      i64.store offset=592
                      local.get 4
                      local.get 50
                      i64.store offset=600
                      local.get 4
                      local.get 47
                      i64.store offset=584
                      local.get 4
                      local.get 49
                      i64.store offset=576
                      local.get 4
                      local.get 50
                      i64.store offset=168
                      local.get 4
                      local.get 48
                      i64.store offset=160
                      local.get 4
                      local.get 47
                      i64.store offset=152
                      local.get 4
                      local.get 49
                      i64.store offset=144
                      local.get 2
                      local.get 4
                      i32.const 168
                      i32.add
                      local.get 4
                      i32.const 160
                      i32.add
                      local.get 4
                      i32.const 152
                      i32.add
                      local.get 4
                      i32.const 144
                      i32.add
                      local.get 1
                      call $fn_1842
                    end
                    local.get 4
                    i32.load offset=328
                    local.tee 5
                    i64.extend_i32_u
                    local.get 4
                    i32.load offset=332
                    local.tee 6
                    i64.extend_i32_u
                    i64.const 32
                    i64.shl
                    i64.or
                    local.set 47
                    local.get 4
                    i32.load offset=336
                    local.tee 7
                    i64.extend_i32_u
                    local.get 4
                    i32.load offset=340
                    local.tee 8
                    i64.extend_i32_u
                    i64.const 32
                    i64.shl
                    i64.or
                    local.set 49
                    local.get 4
                    v128.load offset=312 align=8
                    local.tee 51
                    i32x4.extract_lane 1
                    local.tee 1
                    i64.extend_i32_u
                    i64.const 32
                    i64.shl
                    local.get 51
                    i32x4.extract_lane 0
                    local.tee 3
                    i64.extend_i32_u
                    i64.or
                    local.set 50
                    local.get 51
                    i32x4.extract_lane 2
                    local.tee 10
                    i64.extend_i32_u
                    local.get 51
                    i32x4.extract_lane 3
                    local.tee 14
                    i64.extend_i32_u
                    i64.const 32
                    i64.shl
                    i64.or
                    local.set 48
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 10
                          f32.reinterpret_i32
                          local.tee 29
                          local.get 5
                          f32.reinterpret_i32
                          local.tee 27
                          local.get 27
                          f32.add
                          f32.sub
                          local.get 7
                          f32.reinterpret_i32
                          local.tee 31
                          f32.add
                          local.tee 26
                          local.get 2
                          f32.load offset=8
                          local.tee 32
                          f32.mul
                          local.get 14
                          f32.reinterpret_i32
                          local.tee 30
                          local.get 6
                          f32.reinterpret_i32
                          local.tee 28
                          local.get 28
                          f32.add
                          f32.sub
                          local.get 8
                          f32.reinterpret_i32
                          local.tee 33
                          f32.add
                          local.tee 34
                          local.get 2
                          f32.load offset=16
                          local.tee 36
                          f32.mul
                          f32.add
                          local.tee 35
                          local.get 35
                          f32.mul
                          local.get 26
                          local.get 2
                          f32.load offset=12
                          local.tee 26
                          f32.mul
                          local.get 34
                          local.get 2
                          f32.load offset=20
                          local.tee 34
                          f32.mul
                          f32.add
                          local.tee 35
                          local.get 35
                          f32.mul
                          f32.add
                          local.tee 35
                          local.get 3
                          f32.reinterpret_i32
                          local.tee 37
                          local.get 29
                          local.get 29
                          f32.add
                          f32.sub
                          local.get 27
                          f32.add
                          local.tee 38
                          local.get 32
                          f32.mul
                          local.get 1
                          f32.reinterpret_i32
                          local.tee 32
                          local.get 30
                          local.get 30
                          f32.add
                          f32.sub
                          local.get 28
                          f32.add
                          local.tee 39
                          local.get 36
                          f32.mul
                          f32.add
                          local.tee 36
                          local.get 36
                          f32.mul
                          local.get 38
                          local.get 26
                          f32.mul
                          local.get 39
                          local.get 34
                          f32.mul
                          f32.add
                          local.tee 26
                          local.get 26
                          f32.mul
                          f32.add
                          local.tee 26
                          local.get 26
                          local.get 35
                          f32.lt
                          select
                          f32.const 0x1.2p+3 (;=9;)
                          f32.mul
                          local.tee 26
                          f32.const 0x1p+20 (;=1.04858e+06;)
                          f32.le
                          if  ;; label = @12
                            local.get 2
                            local.get 26
                            f32.const 0x1p+0 (;=1;)
                            local.get 26
                            f32.const 0x1p+0 (;=1;)
                            f32.gt
                            select
                            local.tee 26
                            f32.store offset=28
                            br 1 (;@11;)
                          end
                          local.get 2
                          i32.const 1233125376
                          i32.store offset=28
                          f32.const 0x1p+40 (;=1.09951e+12;)
                          local.get 26
                          local.get 26
                          f32.const 0x1p+40 (;=1.09951e+12;)
                          f32.gt
                          select
                          f32.const 0x1p-20 (;=9.53674e-07;)
                          f32.mul
                          f32.sqrt
                          f32.sqrt
                          f32.ceil
                          local.tee 26
                          f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                          local.get 26
                          f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                          f32.lt
                          select
                          local.tee 26
                          f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                          local.get 26
                          f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                          f32.gt
                          select
                          i32.trunc_sat_f32_s
                          local.tee 1
                          br_if 1 (;@10;)
                          f32.const 0x1p+20 (;=1.04858e+06;)
                          local.set 26
                        end
                        local.get 2
                        i32.const 0
                        i32.store offset=88
                        block  ;; label = @11
                          local.get 29
                          local.get 37
                          f32.ne
                          br_if 0 (;@11;)
                          local.get 27
                          local.get 29
                          f32.ne
                          br_if 0 (;@11;)
                          local.get 27
                          local.get 31
                          f32.ne
                          br_if 0 (;@11;)
                          local.get 30
                          local.get 32
                          f32.ne
                          br_if 0 (;@11;)
                          local.get 28
                          local.get 30
                          f32.ne
                          br_if 0 (;@11;)
                          local.get 28
                          local.get 33
                          f32.eq
                          br_if 2 (;@9;)
                        end
                        block  ;; label = @11
                          local.get 2
                          f32.load offset=92
                          f32.const 0x0p+0 (;=0;)
                          f32.lt
                          if  ;; label = @12
                            local.get 2
                            local.get 26
                            f32.store offset=92
                            local.get 0
                            local.set 3
                            br 1 (;@11;)
                          end
                          local.get 2
                          i32.load offset=40
                          local.tee 1
                          f32.load
                          local.get 26
                          f32.lt
                          if  ;; label = @12
                            local.get 1
                            local.get 26
                            f32.store
                          end
                          local.get 2
                          f32.load offset=32
                          local.tee 26
                          local.get 1
                          f32.load offset=4
                          f32.gt
                          if  ;; label = @12
                            local.get 1
                            local.get 26
                            f32.store offset=4
                          end
                          local.get 2
                          i32.load offset=36
                          local.tee 3
                          local.get 1
                          i32.load offset=8
                          i32.gt_s
                          if  ;; label = @12
                            local.get 1
                            local.get 3
                            i32.store offset=8
                          end
                          local.get 2
                          local.get 2
                          i32.load offset=64
                          local.tee 1
                          local.get 2
                          i32.load offset=68
                          i32.ge_s
                          if (result i32)  ;; label = @12
                            local.get 11
                            call $fn_306
                            i32.eqz
                            br_if 3 (;@9;)
                            local.get 2
                            i32.load offset=64
                          else
                            local.get 1
                          end
                          i32.const 1
                          i32.add
                          i32.store offset=64
                          local.get 2
                          local.get 2
                          i32.load offset=60
                          local.tee 3
                          local.get 2
                          i32.load offset=52
                          i32.add
                          i32.store offset=60
                          local.get 3
                          i32.eqz
                          br_if 2 (;@9;)
                        end
                        local.get 3
                        local.get 49
                        i64.store offset=24 align=1
                        local.get 3
                        local.get 6
                        i32.store offset=20 align=1
                        local.get 3
                        local.get 5
                        i32.store offset=16 align=1
                        local.get 3
                        local.get 51
                        v128.store align=1
                        local.get 3
                        local.get 2
                        i64.load offset=164 align=4
                        i64.store offset=32 align=1
                        local.get 2
                        i32.load8_u offset=184
                        i32.const 1
                        i32.ne
                        if (result i32)  ;; label = @11
                          local.get 3
                          i32.const 40
                          i32.add
                        else
                          local.get 3
                          local.get 2
                          i64.load offset=176
                          i64.store offset=40 align=1
                          local.get 3
                          i32.const 48
                          i32.add
                        end
                        local.set 1
                        block  ;; label = @11
                          local.get 2
                          i32.load8_u offset=208
                          i32.const 1
                          i32.ne
                          br_if 0 (;@11;)
                          local.get 1
                          local.get 2
                          i32.load offset=188
                          i32.store align=1
                          local.get 2
                          i32.load8_u offset=204
                          i32.const 1
                          i32.ne
                          if  ;; label = @12
                            local.get 1
                            i32.const 4
                            i32.add
                            local.set 1
                            br 1 (;@11;)
                          end
                          local.get 1
                          local.get 2
                          i32.load offset=192
                          i32.store offset=4 align=1
                          local.get 1
                          local.get 2
                          i32.load offset=196
                          i32.store offset=8 align=1
                          local.get 1
                          local.get 2
                          i32.load offset=200
                          i32.store offset=12 align=1
                          local.get 1
                          i32.const 16
                          i32.add
                          local.set 1
                        end
                        local.get 2
                        i32.load8_u
                        i32.const 32
                        i32.and
                        if  ;; label = @11
                          local.get 1
                          i32.const 0
                          i32.store align=1
                        end
                        local.get 2
                        local.get 8
                        i32.store offset=84
                        local.get 2
                        local.get 7
                        i32.store offset=80
                        local.get 2
                        local.get 47
                        local.get 47
                        local.get 48
                        local.get 48
                        local.get 50
                        local.get 28
                        local.get 30
                        f32.ne
                        select
                        local.get 27
                        local.get 29
                        f32.ne
                        select
                        local.get 28
                        local.get 33
                        f32.ne
                        select
                        local.get 27
                        local.get 31
                        f32.ne
                        select
                        i64.store offset=164 align=4
                        br 1 (;@9;)
                      end
                      local.get 4
                      local.get 48
                      i64.store offset=592
                      local.get 4
                      local.get 50
                      i64.store offset=600
                      local.get 4
                      local.get 47
                      i64.store offset=584
                      local.get 4
                      local.get 49
                      i64.store offset=576
                      local.get 4
                      local.get 50
                      i64.store offset=136
                      local.get 4
                      local.get 48
                      i64.store offset=128
                      local.get 4
                      local.get 47
                      i64.store offset=120
                      local.get 4
                      local.get 49
                      i64.store offset=112
                      local.get 2
                      local.get 4
                      i32.const 136
                      i32.add
                      local.get 4
                      i32.const 128
                      i32.add
                      local.get 4
                      i32.const 120
                      i32.add
                      local.get 4
                      i32.const 112
                      i32.add
                      local.get 1
                      call $fn_1842
                    end
                    local.get 4
                    i32.load offset=352
                    local.tee 5
                    i64.extend_i32_u
                    local.get 4
                    i32.load offset=356
                    local.tee 6
                    i64.extend_i32_u
                    i64.const 32
                    i64.shl
                    i64.or
                    local.set 47
                    local.get 4
                    i32.load offset=360
                    local.tee 7
                    i64.extend_i32_u
                    local.get 4
                    i32.load offset=364
                    local.tee 8
                    i64.extend_i32_u
                    i64.const 32
                    i64.shl
                    i64.or
                    local.set 49
                    local.get 4
                    v128.load offset=336
                    local.tee 51
                    i32x4.extract_lane 1
                    local.tee 1
                    i64.extend_i32_u
                    i64.const 32
                    i64.shl
                    local.get 51
                    i32x4.extract_lane 0
                    local.tee 3
                    i64.extend_i32_u
                    i64.or
                    local.set 50
                    local.get 51
                    i32x4.extract_lane 2
                    local.tee 10
                    i64.extend_i32_u
                    local.get 51
                    i32x4.extract_lane 3
                    local.tee 14
                    i64.extend_i32_u
                    i64.const 32
                    i64.shl
                    i64.or
                    local.set 48
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 10
                        f32.reinterpret_i32
                        local.tee 29
                        local.get 5
                        f32.reinterpret_i32
                        local.tee 27
                        local.get 27
                        f32.add
                        f32.sub
                        local.get 7
                        f32.reinterpret_i32
                        local.tee 31
                        f32.add
                        local.tee 26
                        local.get 2
                        f32.load offset=8
                        local.tee 32
                        f32.mul
                        local.get 14
                        f32.reinterpret_i32
                        local.tee 30
                        local.get 6
                        f32.reinterpret_i32
                        local.tee 28
                        local.get 28
                        f32.add
                        f32.sub
                        local.get 8
                        f32.reinterpret_i32
                        local.tee 33
                        f32.add
                        local.tee 34
                        local.get 2
                        f32.load offset=16
                        local.tee 36
                        f32.mul
                        f32.add
                        local.tee 35
                        local.get 35
                        f32.mul
                        local.get 26
                        local.get 2
                        f32.load offset=12
                        local.tee 26
                        f32.mul
                        local.get 34
                        local.get 2
                        f32.load offset=20
                        local.tee 34
                        f32.mul
                        f32.add
                        local.tee 35
                        local.get 35
                        f32.mul
                        f32.add
                        local.tee 35
                        local.get 3
                        f32.reinterpret_i32
                        local.tee 37
                        local.get 29
                        local.get 29
                        f32.add
                        f32.sub
                        local.get 27
                        f32.add
                        local.tee 38
                        local.get 32
                        f32.mul
                        local.get 1
                        f32.reinterpret_i32
                        local.tee 32
                        local.get 30
                        local.get 30
                        f32.add
                        f32.sub
                        local.get 28
                        f32.add
                        local.tee 39
                        local.get 36
                        f32.mul
                        f32.add
                        local.tee 36
                        local.get 36
                        f32.mul
                        local.get 38
                        local.get 26
                        f32.mul
                        local.get 39
                        local.get 34
                        f32.mul
                        f32.add
                        local.tee 26
                        local.get 26
                        f32.mul
                        f32.add
                        local.tee 26
                        local.get 26
                        local.get 35
                        f32.lt
                        select
                        f32.const 0x1.2p+3 (;=9;)
                        f32.mul
                        local.tee 26
                        f32.const 0x1p+20 (;=1.04858e+06;)
                        f32.le
                        if  ;; label = @11
                          local.get 2
                          local.get 26
                          f32.const 0x1p+0 (;=1;)
                          local.get 26
                          f32.const 0x1p+0 (;=1;)
                          f32.gt
                          select
                          local.tee 26
                          f32.store offset=28
                          br 1 (;@10;)
                        end
                        local.get 2
                        i32.const 1233125376
                        i32.store offset=28
                        f32.const 0x1p+40 (;=1.09951e+12;)
                        local.get 26
                        local.get 26
                        f32.const 0x1p+40 (;=1.09951e+12;)
                        f32.gt
                        select
                        f32.const 0x1p-20 (;=9.53674e-07;)
                        f32.mul
                        f32.sqrt
                        f32.sqrt
                        f32.ceil
                        local.tee 26
                        f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                        local.get 26
                        f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                        f32.lt
                        select
                        local.tee 26
                        f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                        local.get 26
                        f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                        f32.gt
                        select
                        i32.trunc_sat_f32_s
                        local.tee 1
                        br_if 1 (;@9;)
                        f32.const 0x1p+20 (;=1.04858e+06;)
                        local.set 26
                      end
                      local.get 2
                      i32.const 0
                      i32.store offset=88
                      block  ;; label = @10
                        local.get 29
                        local.get 37
                        f32.ne
                        br_if 0 (;@10;)
                        local.get 27
                        local.get 29
                        f32.ne
                        br_if 0 (;@10;)
                        local.get 27
                        local.get 31
                        f32.ne
                        br_if 0 (;@10;)
                        local.get 30
                        local.get 32
                        f32.ne
                        br_if 0 (;@10;)
                        local.get 28
                        local.get 30
                        f32.ne
                        br_if 0 (;@10;)
                        local.get 28
                        local.get 33
                        f32.eq
                        br_if 3 (;@7;)
                      end
                      block  ;; label = @10
                        local.get 2
                        f32.load offset=92
                        f32.const 0x0p+0 (;=0;)
                        f32.lt
                        if  ;; label = @11
                          local.get 2
                          local.get 26
                          f32.store offset=92
                          local.get 0
                          local.set 3
                          br 1 (;@10;)
                        end
                        local.get 2
                        i32.load offset=40
                        local.tee 1
                        f32.load
                        local.get 26
                        f32.lt
                        if  ;; label = @11
                          local.get 1
                          local.get 26
                          f32.store
                        end
                        local.get 2
                        f32.load offset=32
                        local.tee 26
                        local.get 1
                        f32.load offset=4
                        f32.gt
                        if  ;; label = @11
                          local.get 1
                          local.get 26
                          f32.store offset=4
                        end
                        local.get 2
                        i32.load offset=36
                        local.tee 3
                        local.get 1
                        i32.load offset=8
                        i32.gt_s
                        if  ;; label = @11
                          local.get 1
                          local.get 3
                          i32.store offset=8
                        end
                        local.get 2
                        local.get 2
                        i32.load offset=64
                        local.tee 1
                        local.get 2
                        i32.load offset=68
                        i32.ge_s
                        if (result i32)  ;; label = @11
                          local.get 11
                          call $fn_306
                          i32.eqz
                          br_if 4 (;@7;)
                          local.get 2
                          i32.load offset=64
                        else
                          local.get 1
                        end
                        i32.const 1
                        i32.add
                        i32.store offset=64
                        local.get 2
                        local.get 2
                        i32.load offset=60
                        local.tee 3
                        local.get 2
                        i32.load offset=52
                        i32.add
                        i32.store offset=60
                        local.get 3
                        i32.eqz
                        br_if 3 (;@7;)
                      end
                      local.get 3
                      local.get 49
                      i64.store offset=24 align=1
                      local.get 3
                      local.get 6
                      i32.store offset=20 align=1
                      local.get 3
                      local.get 5
                      i32.store offset=16 align=1
                      local.get 3
                      local.get 51
                      v128.store align=1
                      local.get 3
                      local.get 2
                      i64.load offset=164 align=4
                      i64.store offset=32 align=1
                      local.get 2
                      i32.load8_u offset=184
                      i32.const 1
                      i32.ne
                      if (result i32)  ;; label = @10
                        local.get 3
                        i32.const 40
                        i32.add
                      else
                        local.get 3
                        local.get 2
                        i64.load offset=176
                        i64.store offset=40 align=1
                        local.get 3
                        i32.const 48
                        i32.add
                      end
                      local.set 1
                      block  ;; label = @10
                        local.get 2
                        i32.load8_u offset=208
                        i32.const 1
                        i32.ne
                        br_if 0 (;@10;)
                        local.get 1
                        local.get 2
                        i32.load offset=188
                        i32.store align=1
                        local.get 2
                        i32.load8_u offset=204
                        i32.const 1
                        i32.ne
                        if  ;; label = @11
                          local.get 1
                          i32.const 4
                          i32.add
                          local.set 1
                          br 1 (;@10;)
                        end
                        local.get 1
                        local.get 2
                        i32.load offset=192
                        i32.store offset=4 align=1
                        local.get 1
                        local.get 2
                        i32.load offset=196
                        i32.store offset=8 align=1
                        local.get 1
                        local.get 2
                        i32.load offset=200
                        i32.store offset=12 align=1
                        local.get 1
                        i32.const 16
                        i32.add
                        local.set 1
                      end
                      local.get 2
                      i32.load8_u
                      i32.const 32
                      i32.and
                      if  ;; label = @10
                        local.get 1
                        i32.const 0
                        i32.store align=1
                      end
                      local.get 2
                      local.get 8
                      i32.store offset=84
                      local.get 2
                      local.get 7
                      i32.store offset=80
                      local.get 2
                      local.get 47
                      local.get 47
                      local.get 48
                      local.get 48
                      local.get 50
                      local.get 28
                      local.get 30
                      f32.ne
                      select
                      local.get 27
                      local.get 29
                      f32.ne
                      select
                      local.get 28
                      local.get 33
                      f32.ne
                      select
                      local.get 27
                      local.get 31
                      f32.ne
                      select
                      i64.store offset=164 align=4
                      br 2 (;@7;)
                    end
                    local.get 4
                    local.get 48
                    i64.store offset=592
                    local.get 4
                    local.get 50
                    i64.store offset=600
                    local.get 4
                    local.get 47
                    i64.store offset=584
                    local.get 4
                    local.get 49
                    i64.store offset=576
                    local.get 4
                    local.get 50
                    i64.store offset=104
                    local.get 4
                    local.get 48
                    i64.store offset=96
                    local.get 4
                    local.get 47
                    i64.store offset=88
                    local.get 4
                    local.get 49
                    i64.store offset=80
                    local.get 2
                    local.get 4
                    i32.const 104
                    i32.add
                    local.get 4
                    i32.const 96
                    i32.add
                    local.get 4
                    i32.const 88
                    i32.add
                    local.get 4
                    i32.const 80
                    i32.add
                    local.get 1
                    call $fn_1842
                    br 1 (;@7;)
                  end
                  local.get 4
                  i32.load offset=328
                  local.tee 5
                  i64.extend_i32_u
                  local.get 4
                  i32.load offset=332
                  local.tee 6
                  i64.extend_i32_u
                  i64.const 32
                  i64.shl
                  i64.or
                  local.set 47
                  local.get 4
                  i32.load offset=336
                  local.tee 7
                  i64.extend_i32_u
                  local.get 4
                  i32.load offset=340
                  local.tee 8
                  i64.extend_i32_u
                  i64.const 32
                  i64.shl
                  i64.or
                  local.set 49
                  local.get 4
                  v128.load offset=312 align=8
                  local.tee 51
                  i32x4.extract_lane 1
                  local.tee 1
                  i64.extend_i32_u
                  i64.const 32
                  i64.shl
                  local.get 51
                  i32x4.extract_lane 0
                  local.tee 3
                  i64.extend_i32_u
                  i64.or
                  local.set 50
                  local.get 51
                  i32x4.extract_lane 2
                  local.tee 10
                  i64.extend_i32_u
                  local.get 51
                  i32x4.extract_lane 3
                  local.tee 14
                  i64.extend_i32_u
                  i64.const 32
                  i64.shl
                  i64.or
                  local.set 48
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 10
                      f32.reinterpret_i32
                      local.tee 29
                      local.get 5
                      f32.reinterpret_i32
                      local.tee 27
                      local.get 27
                      f32.add
                      f32.sub
                      local.get 7
                      f32.reinterpret_i32
                      local.tee 31
                      f32.add
                      local.tee 26
                      local.get 2
                      f32.load offset=8
                      local.tee 32
                      f32.mul
                      local.get 14
                      f32.reinterpret_i32
                      local.tee 30
                      local.get 6
                      f32.reinterpret_i32
                      local.tee 28
                      local.get 28
                      f32.add
                      f32.sub
                      local.get 8
                      f32.reinterpret_i32
                      local.tee 33
                      f32.add
                      local.tee 34
                      local.get 2
                      f32.load offset=16
                      local.tee 36
                      f32.mul
                      f32.add
                      local.tee 35
                      local.get 35
                      f32.mul
                      local.get 26
                      local.get 2
                      f32.load offset=12
                      local.tee 26
                      f32.mul
                      local.get 34
                      local.get 2
                      f32.load offset=20
                      local.tee 34
                      f32.mul
                      f32.add
                      local.tee 35
                      local.get 35
                      f32.mul
                      f32.add
                      local.tee 35
                      local.get 3
                      f32.reinterpret_i32
                      local.tee 37
                      local.get 29
                      local.get 29
                      f32.add
                      f32.sub
                      local.get 27
                      f32.add
                      local.tee 38
                      local.get 32
                      f32.mul
                      local.get 1
                      f32.reinterpret_i32
                      local.tee 32
                      local.get 30
                      local.get 30
                      f32.add
                      f32.sub
                      local.get 28
                      f32.add
                      local.tee 39
                      local.get 36
                      f32.mul
                      f32.add
                      local.tee 36
                      local.get 36
                      f32.mul
                      local.get 38
                      local.get 26
                      f32.mul
                      local.get 39
                      local.get 34
                      f32.mul
                      f32.add
                      local.tee 26
                      local.get 26
                      f32.mul
                      f32.add
                      local.tee 26
                      local.get 26
                      local.get 35
                      f32.lt
                      select
                      f32.const 0x1.2p+3 (;=9;)
                      f32.mul
                      local.tee 26
                      f32.const 0x1p+20 (;=1.04858e+06;)
                      f32.le
                      if  ;; label = @10
                        local.get 2
                        local.get 26
                        f32.const 0x1p+0 (;=1;)
                        local.get 26
                        f32.const 0x1p+0 (;=1;)
                        f32.gt
                        select
                        local.tee 26
                        f32.store offset=28
                        br 1 (;@9;)
                      end
                      local.get 2
                      i32.const 1233125376
                      i32.store offset=28
                      f32.const 0x1p+40 (;=1.09951e+12;)
                      local.get 26
                      local.get 26
                      f32.const 0x1p+40 (;=1.09951e+12;)
                      f32.gt
                      select
                      f32.const 0x1p-20 (;=9.53674e-07;)
                      f32.mul
                      f32.sqrt
                      f32.sqrt
                      f32.ceil
                      local.tee 26
                      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                      local.get 26
                      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                      f32.lt
                      select
                      local.tee 26
                      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                      local.get 26
                      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                      f32.gt
                      select
                      i32.trunc_sat_f32_s
                      local.tee 1
                      br_if 1 (;@8;)
                      f32.const 0x1p+20 (;=1.04858e+06;)
                      local.set 26
                    end
                    local.get 2
                    i32.const 0
                    i32.store offset=88
                    block  ;; label = @9
                      local.get 29
                      local.get 37
                      f32.ne
                      br_if 0 (;@9;)
                      local.get 27
                      local.get 29
                      f32.ne
                      br_if 0 (;@9;)
                      local.get 27
                      local.get 31
                      f32.ne
                      br_if 0 (;@9;)
                      local.get 30
                      local.get 32
                      f32.ne
                      br_if 0 (;@9;)
                      local.get 28
                      local.get 30
                      f32.ne
                      br_if 0 (;@9;)
                      local.get 28
                      local.get 33
                      f32.eq
                      br_if 2 (;@7;)
                    end
                    block  ;; label = @9
                      local.get 2
                      f32.load offset=92
                      f32.const 0x0p+0 (;=0;)
                      f32.lt
                      if  ;; label = @10
                        local.get 2
                        local.get 26
                        f32.store offset=92
                        local.get 0
                        local.set 3
                        br 1 (;@9;)
                      end
                      local.get 2
                      i32.load offset=40
                      local.tee 1
                      f32.load
                      local.get 26
                      f32.lt
                      if  ;; label = @10
                        local.get 1
                        local.get 26
                        f32.store
                      end
                      local.get 2
                      f32.load offset=32
                      local.tee 26
                      local.get 1
                      f32.load offset=4
                      f32.gt
                      if  ;; label = @10
                        local.get 1
                        local.get 26
                        f32.store offset=4
                      end
                      local.get 2
                      i32.load offset=36
                      local.tee 3
                      local.get 1
                      i32.load offset=8
                      i32.gt_s
                      if  ;; label = @10
                        local.get 1
                        local.get 3
                        i32.store offset=8
                      end
                      local.get 2
                      local.get 2
                      i32.load offset=64
                      local.tee 1
                      local.get 2
                      i32.load offset=68
                      i32.ge_s
                      if (result i32)  ;; label = @10
                        local.get 11
                        call $fn_306
                        i32.eqz
                        br_if 3 (;@7;)
                        local.get 2
                        i32.load offset=64
                      else
                        local.get 1
                      end
                      i32.const 1
                      i32.add
                      i32.store offset=64
                      local.get 2
                      local.get 2
                      i32.load offset=60
                      local.tee 3
                      local.get 2
                      i32.load offset=52
                      i32.add
                      i32.store offset=60
                      local.get 3
                      i32.eqz
                      br_if 2 (;@7;)
                    end
                    local.get 3
                    local.get 49
                    i64.store offset=24 align=1
                    local.get 3
                    local.get 6
                    i32.store offset=20 align=1
                    local.get 3
                    local.get 5
                    i32.store offset=16 align=1
                    local.get 3
                    local.get 51
                    v128.store align=1
                    local.get 3
                    local.get 2
                    i64.load offset=164 align=4
                    i64.store offset=32 align=1
                    local.get 2
                    i32.load8_u offset=184
                    i32.const 1
                    i32.ne
                    if (result i32)  ;; label = @9
                      local.get 3
                      i32.const 40
                      i32.add
                    else
                      local.get 3
                      local.get 2
                      i64.load offset=176
                      i64.store offset=40 align=1
                      local.get 3
                      i32.const 48
                      i32.add
                    end
                    local.set 1
                    block  ;; label = @9
                      local.get 2
                      i32.load8_u offset=208
                      i32.const 1
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 1
                      local.get 2
                      i32.load offset=188
                      i32.store align=1
                      local.get 2
                      i32.load8_u offset=204
                      i32.const 1
                      i32.ne
                      if  ;; label = @10
                        local.get 1
                        i32.const 4
                        i32.add
                        local.set 1
                        br 1 (;@9;)
                      end
                      local.get 1
                      local.get 2
                      i32.load offset=192
                      i32.store offset=4 align=1
                      local.get 1
                      local.get 2
                      i32.load offset=196
                      i32.store offset=8 align=1
                      local.get 1
                      local.get 2
                      i32.load offset=200
                      i32.store offset=12 align=1
                      local.get 1
                      i32.const 16
                      i32.add
                      local.set 1
                    end
                    local.get 2
                    i32.load8_u
                    i32.const 32
                    i32.and
                    if  ;; label = @9
                      local.get 1
                      i32.const 0
                      i32.store align=1
                    end
                    local.get 2
                    local.get 8
                    i32.store offset=84
                    local.get 2
                    local.get 7
                    i32.store offset=80
                    local.get 2
                    local.get 47
                    local.get 47
                    local.get 48
                    local.get 48
                    local.get 50
                    local.get 28
                    local.get 30
                    f32.ne
                    select
                    local.get 27
                    local.get 29
                    f32.ne
                    select
                    local.get 28
                    local.get 33
                    f32.ne
                    select
                    local.get 27
                    local.get 31
                    f32.ne
                    select
                    i64.store offset=164 align=4
                    br 1 (;@7;)
                  end
                  local.get 4
                  local.get 48
                  i64.store offset=592
                  local.get 4
                  local.get 50
                  i64.store offset=600
                  local.get 4
                  local.get 47
                  i64.store offset=584
                  local.get 4
                  local.get 49
                  i64.store offset=576
                  local.get 4
                  local.get 50
                  i64.store offset=232
                  local.get 4
                  local.get 48
                  i64.store offset=224
                  local.get 4
                  local.get 47
                  i64.store offset=216
                  local.get 4
                  local.get 49
                  i64.store offset=208
                  local.get 2
                  local.get 4
                  i32.const 232
                  i32.add
                  local.get 4
                  i32.const 224
                  i32.add
                  local.get 4
                  i32.const 216
                  i32.add
                  local.get 4
                  i32.const 208
                  i32.add
                  local.get 1
                  call $fn_1842
                end
                local.get 4
                i32.const 376
                i32.add
                call $fn_6300
                br_if 0 (;@6;)
              end
            end
            local.get 12
            i32.load offset=40
            local.tee 12
            br_if 0 (;@4;)
          end
        end
        local.get 4
        i32.const 0
        i32.store8 offset=292
        local.get 4
        i32.const 0
        i32.store8 offset=288
        local.get 4
        i64.const 0
        i64.store offset=376 align=4
        local.get 4
        i64.const 0
        i64.store offset=8
        local.get 4
        local.get 4
        i64.load offset=288 align=4
        i64.store
        local.get 2
        local.get 4
        i32.const 8
        i32.add
        local.get 4
        call $fn_6299
        local.get 4
        i32.const 608
        i32.add
        global.set 0
        br 1 (;@1;)
      end
      unreachable
    end
    local.get 15
    i32.const 16383
    local.get 9
    f32.load offset=228
    f32.sqrt
    f32.sqrt
    f32.ceil
    local.tee 26
    f32.const 0x1.fffffep+30 (;=2.14748e+09;)
    local.get 26
    f32.const 0x1.fffffep+30 (;=2.14748e+09;)
    f32.lt
    select
    local.tee 26
    f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
    local.get 26
    f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
    f32.gt
    select
    i32.trunc_sat_f32_s
    local.get 9
    i32.load offset=236
    i32.const 1
    local.get 9
    f32.load offset=232
    f32.const 0x1.921fb6p+1 (;=3.14159;)
    f32.mul
    f32.ceil
    local.tee 26
    f32.const 0x1.fffffep+30 (;=2.14748e+09;)
    local.get 26
    f32.const 0x1.fffffep+30 (;=2.14748e+09;)
    f32.lt
    select
    local.tee 26
    f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
    local.get 26
    f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
    f32.gt
    select
    i32.trunc_sat_f32_s
    local.tee 0
    local.get 0
    i32.const 1
    i32.le_s
    select
    i32.add
    i32.add
    local.tee 0
    local.get 0
    i32.const 16383
    i32.ge_s
    select
    i32.const 1
    i32.shl
    i32.store offset=28
    local.get 9
    i32.const 52
    i32.add
    block  ;; label = @1
      local.get 16
      local.get 16
      i32.load
      i32.load offset=108
      call_indirect (type 1)
      i32.load offset=12
      i32.load8_u offset=74
      i32.eqz
      if  ;; label = @2
        local.get 15
        i32.const 2048
        local.get 15
        i32.load offset=28
        local.tee 0
        local.get 0
        i32.const 2048
        i32.ge_s
        select
        i32.store offset=28
        block  ;; label = @3
          i32.const 1869240
          i32.atomic.load8_u
          i32.const 1
          i32.and
          br_if 0 (;@3;)
          i32.const 1869240
          call $fn_215
          i32.eqz
          br_if 0 (;@3;)
          i32.const 1869240
          i32.const 257
          i32.store16 align=1
        end
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              i32.const 1869252
              i32.atomic.load8_u
              br_table 0 (;@5;) 1 (;@4;) 2 (;@3;) 1 (;@4;)
            end
            i32.const 1869252
            i32.const 0
            i32.const 1
            i32.atomic.rmw8.cmpxchg_u
            br_if 0 (;@4;)
            i32.const 1869232
            i64.const 0
            i64.store align=4
            i32.const 1869200
            i64.const 0
            i64.store align=4
            i32.const 1869196
            i32.const 1869200
            i32.store
            call $fn_514
            local.set 0
            i32.const 1869196
            i32.load
            local.tee 1
            i32.const 1869200
            i32.ne
            if  ;; label = @5
              local.get 1
              call $free_if_nonzero_208
            end
            i32.const 1869236
            i32.const 0
            i32.store
            i32.const 1869204
            local.get 0
            i32.store
            i32.const 1869196
            i32.const 1869200
            i32.store
            i32.const 1869200
            i32.const 1869204
            i32.const 4
            i32.const 0
            call $fn_250
            i32.store
            i32.const 1869252
            i32.const 2
            i32.atomic.store8
            br 1 (;@3;)
          end
          loop  ;; label = @4
            i32.const 1869252
            i32.atomic.load8_u
            i32.const 2
            i32.ne
            br_if 0 (;@4;)
          end
        end
        block  ;; label = @3
          i32.const 1869248
          i32.atomic.load8_u
          i32.const 1
          i32.and
          br_if 0 (;@3;)
          i32.const 1869248
          call $fn_215
          i32.eqz
          br_if 0 (;@3;)
          i32.const 1869244
          i32.const 1869196
          i32.store
          i32.const 1869248
          i32.const 257
          i32.store16 align=1
        end
        i32.const 0
        local.set 1
        local.get 9
        i32.const 4
        i32.add
        local.get 16
        local.get 16
        i32.load
        i32.load offset=88
        call_indirect (type 1)
        i32.const 0
        i32.const 8192
        i32.const 1869244
        i32.load
        i32.const 7792
        call $fn_1852
        local.get 9
        i32.load offset=4
        local.set 3
        local.get 9
        i32.const 0
        i32.store offset=4
        local.get 15
        i32.load offset=32
        local.set 0
        local.get 15
        local.get 3
        i32.store offset=32
        local.get 0
        if (result i32)  ;; label = @3
          local.get 0
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 0
            call $fn_241
          end
          block  ;; label = @4
            local.get 9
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
            call $fn_241
          end
          local.get 15
          i32.load offset=32
        else
          local.get 3
        end
        i32.eqz
        br_if 1 (;@1;)
      end
      i32.const 1
      local.set 1
    end
    call $fn_3775
    local.get 9
    i32.const 240
    i32.add
    global.set 0
    local.get 13
    i32.const 96
    i32.add
    global.set 0
    local.get 1)
  ;; Function 12675
  ;; Public source: portable::min_2_ints(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 641
  (func $fn_12675 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.get 12
    v128.load offset=32
    i32x4.min_s
    v128.store
    local.get 12
    local.get 12
    v128.load offset=16
    local.get 12
    v128.load offset=48
    i32x4.min_s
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
  ;; Function 12676
  ;; Public source: skgpu::ganesh::StrokeTessellateOp::onPrePrepare(GrRecordingContext*, GrSurfaceProxyView const&, GrAppliedClip*, GrDstProxyView const&, GrXferBarrierFlags, GrLoadOp) | src/gpu/ganesh/ops/StrokeTessellateOp.cpp | match: exact
  ;; Initial table slot: 7802
  (func $fn_12676 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 96
    i32.sub
    local.tee 7
    global.set 0
    local.get 2
    i32.load
    local.tee 8
    if (result i32)  ;; label = @1
      local.get 8
      local.get 8
      i32.load
      i32.load offset=20
      call_indirect (type 1)
    else
      i32.const 0
    end
    i32.load8_s offset=4
    local.set 8
    local.get 7
    i32.const 8
    i32.add
    local.get 1
    i32.const 20
    i32.add
    call $fn_1263
    local.get 7
    local.get 6
    i32.store offset=88
    local.get 7
    local.get 5
    i32.store offset=84
    local.get 7
    local.get 4
    i32.store offset=80
    local.get 7
    local.get 8
    i32.const 1
    i32.gt_s
    i32.store8 offset=76
    local.get 7
    local.get 2
    i32.store offset=72
    local.get 7
    local.get 7
    i32.load offset=8
    i32.store offset=68
    local.get 7
    local.get 1
    i32.load offset=8
    i32.load offset=120
    i32.store offset=92
    block  ;; label = @1
      local.get 3
      if  ;; label = @2
        local.get 7
        local.get 3
        i64.load offset=16 align=4
        i64.store offset=24
        local.get 7
        local.get 3
        v128.load align=4
        v128.store offset=8 align=8
        local.get 7
        local.get 3
        i32.load8_u offset=24
        i32.store8 offset=32
        local.get 7
        local.get 3
        i32.load offset=28
        local.tee 2
        i32.store offset=36
        block  ;; label = @3
          local.get 2
          i32.const 1
          i32.le_s
          if  ;; label = @4
            local.get 7
            local.get 3
            v128.load offset=32 align=4
            v128.store offset=40 align=4
            br 1 (;@3;)
          end
          local.get 3
          i32.load offset=32
          local.tee 2
          local.get 2
          i32.load
          i32.const 1
          i32.add
          i32.store
          local.get 7
          local.get 2
          i32.store offset=40
        end
        local.get 7
        local.get 3
        i32.load offset=48
        i32.store offset=56
        local.get 3
        i32.load offset=52
        local.set 2
        local.get 3
        i32.const 0
        i32.store offset=52
        local.get 7
        local.get 2
        i32.store offset=60
        br 1 (;@1;)
      end
      local.get 7
      i64.const 0
      i64.store offset=56
      local.get 7
      i32.const 0
      i32.store offset=36
      local.get 7
      i32.const 0
      i32.store8 offset=32
      local.get 7
      v128.const i32x4 0x00000000 0x00000000 0x20000000 0x20000000
      v128.store offset=16 align=8
      local.get 7
      i64.const 2305843009750564864
      i64.store offset=8
    end
    local.get 0
    local.get 7
    i32.const 68
    i32.add
    local.get 7
    i32.const 8
    i32.add
    call $fn_6296
    local.get 7
    i32.load offset=60
    local.set 2
    local.get 7
    i32.const 0
    i32.store offset=60
    local.get 2
    if  ;; label = @1
      local.get 2
      local.get 2
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    block  ;; label = @1
      local.get 7
      i32.load offset=36
      i32.const 2
      i32.lt_s
      br_if 0 (;@1;)
      local.get 7
      i32.load offset=40
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      local.get 2
      i32.load
      i32.const 1
      i32.sub
      local.tee 3
      i32.store
      local.get 3
      br_if 0 (;@1;)
      local.get 2
      call $free
    end
    local.get 0
    i32.load offset=164
    local.tee 2
    if  ;; label = @1
      local.get 1
      local.get 2
      local.get 1
      i32.load
      i32.load offset=36
      call_indirect (type 2)
    end
    local.get 0
    i32.load offset=168
    local.tee 0
    if  ;; label = @1
      local.get 1
      local.get 0
      local.get 1
      i32.load
      i32.load offset=36
      call_indirect (type 2)
    end
    local.get 7
    i32.const 96
    i32.add
    global.set 0)
  ;; Function 12677
  ;; Initial table slot: 7795
  (func $fn_12677 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 237
    i32.sub
    local.tee 0
    local.get 0
    i32.load
    i32.load
    call_indirect (type 1)
    drop
    local.get 0)
  ;; Function 12678
  ;; Initial table slot: 7794
  (func $fn_12678 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.const 9
      i32.sub
      i32.load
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
      call $fn_241
    end
    local.get 0
    i32.const 25
    i32.sub
    local.set 3
    local.get 0
    i32.const 21
    i32.sub
    i32.load
    local.tee 2
    if  ;; label = @1
      local.get 3
      i32.load
      local.tee 1
      local.get 2
      i32.const 12
      i32.mul
      i32.add
      local.set 4
      loop  ;; label = @2
        local.get 1
        i32.load
        local.tee 2
        if  ;; label = @3
          local.get 2
          local.get 2
          i32.load
          i32.load offset=12
          call_indirect (type 0)
        end
        local.get 1
        i32.const 12
        i32.add
        local.tee 1
        local.get 4
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.const 17
    i32.sub
    i32.load8_u
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 3
      i32.load
      call $free_if_nonzero_208
    end
    local.get 0
    i32.const 41
    i32.sub)
  ;; Function 12679
  ;; Initial table slot: 7793
  (func $fn_12679 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 49
    i32.sub
    call $fn_217)
  ;; Function 12680
  ;; Initial table slot: 7801
  (func $fn_12680 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i64)
    i32.const 2
    local.set 4
    block  ;; label = @1
      local.get 1
      i64.load32_s offset=132
      local.get 0
      i64.load32_s offset=132
      i64.add
      local.tee 7
      i64.const 2147483648
      i64.add
      i64.const 4294967295
      i64.gt_u
      br_if 0 (;@1;)
      local.get 0
      i32.load8_u offset=152
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      local.get 1
      i32.load8_u offset=152
      br_if 0 (;@1;)
      local.get 0
      i32.const 40
      i32.add
      local.get 1
      i32.const 40
      i32.add
      call $fn_590
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=36
      local.get 1
      i32.load offset=36
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.const 136
      i32.add
      local.get 1
      i32.const 136
      i32.add
      call $fn_1849
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 92
      i32.add
      local.tee 5
      call $fn_263
      i32.eqz
      local.get 1
      i32.const 92
      i32.add
      call $fn_263
      i32.eqz
      i32.xor
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 1
        i32.load offset=80
        local.get 0
        i32.load offset=80
        i32.or
        local.tee 3
        i32.const 4
        i32.and
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 0
          f32.load offset=96
          local.get 1
          f32.load offset=96
          f32.ne
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=104
          i32.const 16
          i32.shr_u
          i32.const 255
          i32.and
          local.tee 6
          local.get 1
          i32.load8_u offset=106
          i32.ne
          br_if 0 (;@3;)
          local.get 6
          br_if 1 (;@2;)
          local.get 0
          f32.load offset=100
          local.get 1
          f32.load offset=100
          f32.eq
          br_if 1 (;@2;)
        end
        local.get 5
        call $fn_263
        i32.eqz
        br_if 1 (;@1;)
        local.get 3
        i32.const 4
        i32.or
        local.set 3
      end
      block  ;; label = @2
        local.get 3
        i32.const 8
        i32.and
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 0
          f32.load offset=120
          local.get 1
          f32.load offset=120
          f32.ne
          br_if 0 (;@3;)
          local.get 0
          f32.load offset=108
          local.get 1
          f32.load offset=108
          f32.ne
          br_if 0 (;@3;)
          local.get 0
          f32.load offset=112
          local.get 1
          f32.load offset=112
          f32.ne
          br_if 0 (;@3;)
          local.get 0
          f32.load offset=116
          local.get 1
          f32.load offset=116
          f32.eq
          br_if 1 (;@2;)
        end
        local.get 3
        i32.const 8
        i32.or
        local.set 3
      end
      block  ;; label = @2
        local.get 3
        i32.const 12
        i32.and
        local.tee 5
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        local.get 0
        i32.load offset=80
        i32.const -1
        i32.xor
        i32.and
        if  ;; label = @3
          local.get 0
          i32.load offset=132
          i32.const 50
          i32.gt_s
          br_if 2 (;@1;)
        end
        local.get 5
        local.get 1
        i32.load offset=80
        i32.const -1
        i32.xor
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=132
        i32.const 50
        i32.gt_s
        br_if 1 (;@1;)
      end
      local.get 0
      local.get 3
      i32.store offset=80
      local.get 2
      i32.const 49
      i32.const 4
      call $fn_261
      local.set 3
      local.get 2
      i32.load offset=4
      local.set 4
      local.get 2
      local.get 3
      i32.const 44
      i32.add
      i32.store offset=4
      local.get 2
      i32.const 7793
      local.get 3
      local.get 4
      i32.sub
      call $fn_262
      local.get 1
      i32.load offset=84
      local.set 2
      local.get 1
      i32.const 0
      i32.store offset=84
      local.get 3
      local.get 2
      i32.store
      local.get 3
      local.get 1
      i32.load16_u offset=88
      i32.store16 offset=4
      local.get 3
      local.get 1
      i32.load offset=124
      i32.store offset=40
      local.get 3
      local.get 1
      v128.load offset=108 align=4
      v128.store offset=24 align=4
      local.get 3
      local.get 1
      v128.load offset=92 align=4
      v128.store offset=8 align=4
      local.get 0
      i32.load offset=128
      local.get 3
      i32.store
      local.get 1
      i32.load offset=128
      local.set 2
      local.get 0
      local.get 7
      i64.store32 offset=132
      local.get 0
      local.get 3
      i32.const 40
      i32.add
      local.get 2
      local.get 2
      local.get 1
      i32.const 124
      i32.add
      i32.eq
      select
      i32.store offset=128
      i32.const 0
      local.set 4
    end
    local.get 4)
  ;; Function 12681
  ;; Public source: skgpu::ganesh::StrokeTessellateOp::finalize(GrCaps const&, GrAppliedClip const*, GrClampType) | src/gpu/ganesh/ops/StrokeTessellateOp.cpp | match: exact
  ;; Initial table slot: 7806
  (func $fn_12681 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 5
    global.set 0
    local.get 2
    i32.load offset=12
    i32.load8_u offset=23
    i32.eqz
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load offset=80
      i32.const 32
      i32.or
      i32.store offset=80
    end
    local.get 5
    local.get 1
    v128.load offset=108 align=4
    v128.store offset=12 align=4
    local.get 5
    i32.const 3
    i32.const 1
    local.get 1
    f32.load offset=120
    f32.const 0x1p+0 (;=1;)
    f32.eq
    select
    i32.store offset=8
    i32.const 1838316
    i32.load
    local.set 6
    local.get 5
    i32.const 28
    i32.add
    local.get 1
    i32.const 136
    i32.add
    local.get 5
    i32.const 8
    i32.add
    i32.const 0
    local.get 3
    local.get 2
    local.get 4
    local.get 1
    i32.const 108
    i32.add
    call $fn_1269
    local.get 1
    local.get 5
    i32.load16_u offset=28
    i32.const 128
    i32.and
    i32.eqz
    i32.store8 offset=152
    local.get 0
    local.get 5
    i32.load offset=28
    i32.store
    local.get 5
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 12682
  ;; Public source: skgpu::ganesh::StrokeTessellateOp::visitProxies(std::__2::function<void (GrSurfaceProxy*, skgpu::Mipmapped)> const&) const | src/gpu/ganesh/ops/StrokeTessellateOp.cpp | match: exact
  ;; Initial table slot: 7800
  (func $fn_12682 (type 2) (param i32 i32)
    (local i32)
    local.get 0
    i32.load offset=168
    local.tee 2
    if  ;; label = @1
      local.get 2
      i32.load offset=124
      local.get 1
      call $fn_546
      return
    end
    local.get 0
    i32.load offset=164
    local.tee 2
    if  ;; label = @1
      local.get 2
      i32.load offset=124
      local.get 1
      call $fn_546
      return
    end
    local.get 0
    i32.const 136
    i32.add
    local.get 1
    call $fn_596)
  ;; Function 12683
  ;; Public source: portable::min_int(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 640
  (func $fn_12683 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.get 12
    v128.load offset=16
    i32x4.min_s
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
  ;; Function 12684
  ;; Public source: skgpu::tess::FixedCountStrokes::WriteVertexBuffer(skgpu::VertexWriter, unsigned long) | src/gpu/tessellate/FixedCountBufferUtils.cpp | match: exact
  ;; Initial table slot: 7792
  (func $fn_12684 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 1
      i32.const 8
      i32.lt_u
      br_if 0 (;@1;)
      local.get 1
      i32.const 3
      i32.shr_u
      local.tee 4
      i32.const 1
      i32.ne
      if  ;; label = @2
        local.get 4
        i32.const 536870910
        i32.and
        local.set 5
        i32.const 0
        local.set 4
        loop  ;; label = @3
          local.get 0
          local.get 0
          i32.load
          local.tee 3
          i32.const 4
          i32.add
          i32.store
          local.get 3
          local.get 2
          f32.convert_i32_u
          f32.store align=1
          local.get 0
          local.get 0
          i32.load
          local.tee 3
          i32.const 4
          i32.add
          i32.store
          local.get 3
          i32.const 0
          local.get 2
          i32.sub
          f32.convert_i32_s
          f32.store align=1
          local.get 0
          local.get 0
          i32.load
          local.tee 3
          i32.const 4
          i32.add
          i32.store
          local.get 3
          local.get 2
          i32.const 1
          i32.or
          local.tee 3
          f32.convert_i32_u
          f32.store align=1
          local.get 0
          local.get 0
          i32.load
          local.tee 6
          i32.const 4
          i32.add
          i32.store
          local.get 6
          i32.const 0
          local.get 3
          i32.sub
          f32.convert_i32_s
          f32.store align=1
          local.get 2
          i32.const 2
          i32.add
          local.set 2
          local.get 4
          i32.const 2
          i32.add
          local.tee 4
          local.get 5
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 1
      i32.const 8
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      local.tee 1
      i32.const 4
      i32.add
      i32.store
      local.get 1
      local.get 2
      f32.convert_i32_u
      f32.store align=1
      local.get 0
      local.get 0
      i32.load
      local.tee 0
      i32.const 4
      i32.add
      i32.store
      local.get 0
      i32.const 0
      local.get 2
      i32.sub
      f32.convert_i32_s
      f32.store align=1
    end)
  ;; Function 12685
  ;; Public source: skgpu::tess::FixedCountWedges::WriteIndexBuffer(skgpu::VertexWriter, unsigned long) | src/gpu/tessellate/FixedCountBufferUtils.cpp | match: exact
  ;; Initial table slot: 7834
  (func $fn_12685 (type 2) (param i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    local.get 0
    i32.load
    local.tee 2
    i32.const 2
    i32.add
    i32.store
    local.get 2
    i32.const 0
    i32.store16 align=1
    local.get 0
    local.get 0
    i32.load
    local.tee 2
    i32.const 2
    i32.add
    i32.store
    local.get 2
    i32.const 1
    i32.store16 align=1
    local.get 0
    local.get 0
    i32.load
    local.tee 2
    i32.const 2
    i32.add
    i32.store
    local.get 2
    i32.const 2
    i32.store16 align=1
    local.get 3
    local.get 0
    i32.load
    i32.store offset=12
    local.get 0
    i32.const 0
    i32.store
    local.get 3
    i32.const 12
    i32.add
    local.get 1
    i32.const 6
    i32.sub
    i32.const 1
    call $fn_6302
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 12686
  ;; Public source: skgpu::tess::FixedCountWedges::WriteVertexBuffer(skgpu::VertexWriter, unsigned long) | src/gpu/tessellate/FixedCountBufferUtils.cpp | match: exact
  ;; Initial table slot: 7833
  (func $fn_12686 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 f32 v128 v128)
    local.get 0
    local.get 0
    i32.load
    local.tee 2
    i32.const 4
    i32.add
    i32.store
    local.get 2
    i32.const -1082130432
    i32.store align=1
    local.get 0
    local.get 0
    i32.load
    local.tee 2
    i32.const 4
    i32.add
    i32.store
    local.get 2
    i32.const -1082130432
    i32.store align=1
    local.get 0
    i32.load
    local.set 2
    local.get 0
    i32.const 0
    i32.store
    local.get 2
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x3f800000
    v128.store align=1
    local.get 1
    i32.const 8
    i32.sub
    i32.const 3
    i32.shr_u
    i32.const 1
    i32.sub
    local.tee 0
    i32.const 2
    i32.ge_u
    if  ;; label = @1
      i32.const 1
      i32.const 32
      local.get 0
      i32.const 1
      i32.shr_u
      i32.clz
      i32.sub
      local.tee 0
      local.get 0
      i32.const 1
      i32.le_u
      select
      local.set 8
      local.get 2
      i32.const 16
      i32.add
      local.set 2
      i32.const 1
      local.set 0
      loop  ;; label = @2
        block  ;; label = @3
          i32.const 1
          local.get 0
          local.tee 6
          i32.shl
          local.tee 7
          i32.const 2
          i32.lt_s
          br_if 0 (;@3;)
          i32.const 1
          local.set 1
          local.get 0
          f32.convert_i32_u
          local.set 10
          block  ;; label = @4
            local.get 7
            i32.const 2
            i32.sub
            local.tee 0
            i32.const 6
            i32.lt_u
            if  ;; label = @5
              local.get 2
              local.set 0
              br 1 (;@4;)
            end
            local.get 0
            i32.const 1
            i32.shr_u
            i32.const 1
            i32.add
            local.tee 9
            i32.const -4
            i32.and
            local.tee 4
            i32.const 1
            i32.shl
            i32.const 1
            i32.or
            local.set 1
            local.get 2
            local.get 4
            i32.const 3
            i32.shl
            i32.add
            local.set 0
            v128.const i32x4 0x00000001 0x00000003 0x00000005 0x00000007
            local.set 11
            i32.const 0
            local.set 5
            loop  ;; label = @5
              local.get 2
              local.get 5
              i32.const 3
              i32.shl
              i32.add
              local.tee 3
              local.get 10
              f32.store align=1
              local.get 3
              local.get 11
              f32x4.convert_i32x4_u
              local.tee 12
              f32x4.extract_lane 0
              f32.store offset=4 align=1
              local.get 3
              local.get 10
              f32.store offset=24 align=1
              local.get 3
              local.get 10
              f32.store offset=16 align=1
              local.get 3
              local.get 10
              f32.store offset=8 align=1
              local.get 3
              local.get 12
              f32x4.extract_lane 3
              f32.store offset=28 align=1
              local.get 3
              local.get 12
              f32x4.extract_lane 2
              f32.store offset=20 align=1
              local.get 3
              local.get 12
              f32x4.extract_lane 1
              f32.store offset=12 align=1
              local.get 11
              v128.const i32x4 0x00000008 0x00000008 0x00000008 0x00000008
              i32x4.add
              local.set 11
              local.get 5
              i32.const 4
              i32.add
              local.tee 5
              local.get 4
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 0
            local.set 2
            local.get 4
            local.get 9
            i32.eq
            br_if 1 (;@3;)
          end
          local.get 0
          local.set 2
          loop  ;; label = @4
            local.get 2
            local.get 10
            f32.store align=1
            local.get 2
            local.get 1
            f32.convert_i32_u
            f32.store offset=4 align=1
            local.get 2
            i32.const 8
            i32.add
            local.set 2
            local.get 1
            i32.const 2
            i32.add
            local.tee 1
            local.get 7
            i32.lt_s
            br_if 0 (;@4;)
          end
        end
        local.get 6
        i32.const 1
        i32.add
        local.set 0
        local.get 6
        local.get 8
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 12687
  ;; Public source: portable::min_n_ints(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 639
  (func $fn_12687 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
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
      i32x4.min_s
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
  ;; Function 12688
  ;; Public source: skgpu::tess::FixedCountCurves::WriteIndexBuffer(skgpu::VertexWriter, unsigned long) | src/gpu/tessellate/FixedCountBufferUtils.cpp | match: exact
  ;; Initial table slot: 7832
  (func $fn_12688 (type 2) (param i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    local.get 0
    i32.load
    i32.store offset=12
    local.get 0
    i32.const 0
    i32.store
    local.get 2
    i32.const 12
    i32.add
    local.get 1
    i32.const 0
    call $fn_6302
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 12689
  ;; Public source: skgpu::tess::FixedCountCurves::WriteVertexBuffer(skgpu::VertexWriter, unsigned long) | src/gpu/tessellate/FixedCountBufferUtils.cpp | match: exact
  ;; Initial table slot: 7831
  (func $fn_12689 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 f32 f32)
    local.get 0
    local.get 0
    i32.load
    local.tee 2
    i32.const 4
    i32.add
    i32.store
    local.get 2
    i32.const 0
    i32.store align=1
    local.get 0
    local.get 0
    i32.load
    local.tee 2
    i32.const 4
    i32.add
    i32.store
    local.get 2
    i32.const 0
    i32.store align=1
    local.get 0
    local.get 0
    i32.load
    local.tee 2
    i32.const 4
    i32.add
    i32.store
    local.get 2
    i32.const 0
    i32.store align=1
    local.get 0
    local.get 0
    i32.load
    local.tee 2
    i32.const 4
    i32.add
    i32.store
    local.get 2
    i32.const 1065353216
    i32.store align=1
    local.get 1
    i32.const 3
    i32.shr_u
    i32.const 1
    i32.sub
    local.tee 1
    i32.const 2
    i32.ge_u
    if  ;; label = @1
      i32.const 1
      i32.const 32
      local.get 1
      i32.const 1
      i32.shr_u
      i32.clz
      i32.sub
      local.tee 1
      local.get 1
      i32.const 1
      i32.le_u
      select
      local.set 6
      i32.const 1
      local.set 1
      loop  ;; label = @2
        block  ;; label = @3
          i32.const 1
          local.get 1
          local.tee 2
          i32.shl
          local.tee 1
          i32.const 2
          i32.lt_s
          br_if 0 (;@3;)
          local.get 2
          f32.convert_i32_u
          local.set 8
          f32.const 0x1p+0 (;=1;)
          local.set 9
          local.get 1
          i32.const 2
          i32.sub
          local.tee 4
          i32.const 2
          i32.ge_u
          if  ;; label = @4
            i32.const 1
            local.set 1
            local.get 4
            i32.const 1
            i32.shr_u
            i32.const 1
            i32.add
            i32.const -2
            i32.and
            local.set 7
            i32.const 0
            local.set 5
            loop  ;; label = @5
              local.get 0
              local.get 0
              i32.load
              local.tee 3
              i32.const 4
              i32.add
              i32.store
              local.get 3
              local.get 8
              f32.store align=1
              local.get 0
              local.get 0
              i32.load
              local.tee 3
              i32.const 4
              i32.add
              i32.store
              local.get 3
              local.get 1
              f32.convert_i32_u
              f32.store align=1
              local.get 0
              local.get 0
              i32.load
              local.tee 3
              i32.const 4
              i32.add
              i32.store
              local.get 3
              local.get 8
              f32.store align=1
              local.get 0
              local.get 0
              i32.load
              local.tee 3
              i32.const 4
              i32.add
              i32.store
              local.get 3
              local.get 1
              i32.const 2
              i32.add
              f32.convert_i32_u
              f32.store align=1
              local.get 1
              i32.const 4
              i32.add
              local.set 1
              local.get 5
              i32.const 2
              i32.add
              local.tee 5
              local.get 7
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 1
            f32.convert_i32_u
            local.set 9
          end
          local.get 4
          i32.const 2
          i32.and
          br_if 0 (;@3;)
          local.get 0
          local.get 0
          i32.load
          local.tee 1
          i32.const 4
          i32.add
          i32.store
          local.get 1
          local.get 8
          f32.store align=1
          local.get 0
          local.get 0
          i32.load
          local.tee 1
          i32.const 4
          i32.add
          i32.store
          local.get 1
          local.get 9
          f32.store align=1
        end
        local.get 2
        i32.const 1
        i32.add
        local.set 1
        local.get 2
        local.get 6
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 12690
  ;; Public source: GrStrokeTessellationShader::Impl::~Impl() | match: likely
  ;; Initial table slot: 7788
  (func $fn_12690 (type 0) (param i32)
    (local i32 i32)
    local.get 0
    i32.const 1842396
    i32.store
    local.get 0
    i32.const 40
    i32.add
    call $fn_209
    drop
    local.get 0
    i32.const 1839628
    i32.store
    local.get 0
    i32.load offset=12
    local.tee 1
    if  ;; label = @1
      loop  ;; label = @2
        local.get 1
        i32.load
        local.get 1
        i32.const 48
        i32.add
        call $fn_209
        drop
        local.get 1
        i32.const 44
        i32.add
        call $fn_209
        drop
        local.get 1
        i32.const 40
        i32.add
        call $fn_209
        drop
        local.get 1
        call $free
        local.tee 1
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load offset=4
    local.set 2
    local.get 0
    i32.const 0
    i32.store offset=4
    local.get 2
    if  ;; label = @1
      local.get 0
      i32.load offset=8
      drop
      local.get 2
      call $free
    end
    local.get 0
    call $free)
  ;; Function 12691
  ;; Public source: GrStrokeTessellationShader::Impl::~Impl() | src/gpu/ganesh/tessellate/GrStrokeTessellationShader.cpp | match: exact
  ;; Initial table slot: 7787
  (func $fn_12691 (type 1) (param i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.const 1842396
    i32.store
    local.get 0
    i32.const 40
    i32.add
    call $fn_209
    drop
    local.get 0
    i32.const 1839628
    i32.store
    local.get 0
    i32.load offset=12
    local.tee 1
    if  ;; label = @1
      loop  ;; label = @2
        local.get 1
        i32.load
        local.get 1
        i32.const 48
        i32.add
        call $fn_209
        drop
        local.get 1
        i32.const 44
        i32.add
        call $fn_209
        drop
        local.get 1
        i32.const 40
        i32.add
        call $fn_209
        drop
        local.get 1
        call $free
        local.tee 1
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load offset=4
    local.set 2
    local.get 0
    i32.const 0
    i32.store offset=4
    local.get 2
    if  ;; label = @1
      local.get 0
      i32.load offset=8
      drop
      local.get 2
      call $free
    end
    local.get 0)
  ;; Function 12692
  ;; Public source: GrStrokeTessellationShader::name() const | src/gpu/ganesh/tessellate/GrStrokeTessellationShader.cpp | match: exact
  ;; Initial table slot: 7784
  (func $fn_12692 (type 1) (param i32) (result i32)
    i32.const 41964)
  ;; Function 12693
  ;; Public source: GrStrokeTessellationShader::~GrStrokeTessellationShader() | match: likely
  ;; Initial table slot: 7783
  (func $fn_12693 (type 0) (param i32)
    local.get 0
    i32.const 1842348
    i32.store
    local.get 0
    i32.load8_u offset=228
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=220
      call $free_if_nonzero_208
    end
    local.get 0
    call $fn_676)
  ;; Function 12694
  ;; Public source: GrStrokeTessellationShader::~GrStrokeTessellationShader() | src/gpu/ganesh/tessellate/GrStrokeTessellationShader.cpp | match: exact
  ;; Initial table slot: 7782
  (func $fn_12694 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 1842348
    i32.store
    local.get 0
    i32.load8_u offset=228
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=220
      call $free_if_nonzero_208
    end
    local.get 0)
  ;; Function 12695
  ;; Public source: GrStrokeTessellationShader::makeProgramImpl(GrShaderCaps const&) const | src/gpu/ganesh/tessellate/GrStrokeTessellationShader.cpp | match: exact
  ;; Initial table slot: 7786
  (func $fn_12695 (type 3) (param i32 i32) (result i32)
    i32.const 44
    call $allocate_or_abort_207
    local.tee 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=8
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=16 align=8
    local.get 0
    i32.const 40
    i32.add
    local.tee 1
    i32.const 0
    i32.store
    local.get 0
    i32.const 1842396
    i32.store
    local.get 0
    i64.const -1
    i64.store offset=32 align=4
    local.get 0
    i32.const 1065353216
    i32.store offset=20
    local.get 0
    i64.const -1
    i64.store offset=24 align=4
    local.get 1
    i32.const 1853300
    i32.store
    local.get 0)
  ;; Function 12696
  ;; Public source: GrStrokeTessellationShader::addToKey(GrShaderCaps const&, skgpu::KeyBuilder*) const | src/gpu/ganesh/tessellate/GrStrokeTessellationShader.cpp | match: exact
  ;; Initial table slot: 7785
  (func $fn_12696 (type 4) (param i32 i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    global.set 0
    local.get 0
    i32.load8_u offset=122
    local.set 4
    local.get 0
    i32.load offset=104
    local.set 3
    local.get 0
    i32.const 108
    i32.add
    call $fn_263
    local.set 0
    local.get 1
    i32.const 7
    i32.store offset=12
    local.get 1
    i32.const 46881
    i32.store offset=8
    local.get 2
    i32.load
    i32.load offset=8
    local.set 5
    local.get 1
    local.get 1
    i64.load offset=8 align=4
    i64.store
    local.get 2
    i32.const 32
    local.get 0
    i32.eqz
    local.get 3
    i32.const 3
    i32.shl
    i32.const -72
    i32.and
    i32.const 0
    local.get 4
    i32.const 1
    i32.shl
    local.get 3
    i32.const 4
    i32.and
    select
    i32.or
    i32.or
    local.get 1
    local.get 5
    call_indirect (type 6)
    local.get 1
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 12697
  ;; Public source: GrStrokeTessellationShader::Impl::setData(GrGLSLProgramDataManager const&, GrShaderCaps const&, GrGeometryProcessor const&) | src/gpu/ganesh/tessellate/GrStrokeTessellationShader.cpp | match: exact
  ;; Initial table slot: 7789
  (func $fn_12697 (type 6) (param i32 i32 i32 i32)
    (local f32 f32 f32)
    local.get 3
    i32.const 48
    i32.add
    call $fn_829
    f32.abs
    local.set 4
    block  ;; label = @1
      local.get 3
      i32.load8_u offset=104
      i32.const 4
      i32.and
      i32.eqz
      if  ;; label = @2
        f32.const 0x1p-1 (;=0.5;)
        local.set 5
        f32.const -0x1p+0 (;=-1;)
        local.set 6
        local.get 3
        i32.const 108
        i32.add
        local.tee 2
        call $fn_263
        if  ;; label = @3
          local.get 3
          f32.load offset=112
          f32.const 0x1p-1 (;=0.5;)
          f32.mul
          local.set 5
        end
        f32.const -0x1p+0 (;=-1;)
        f32.const -0x1p-2 (;=-0.25;)
        local.get 5
        local.get 4
        f32.const 0x1p+0 (;=1;)
        local.get 2
        call $fn_263
        select
        f32.mul
        f32.div
        f32.const 0x1p+0 (;=1;)
        f32.add
        local.tee 4
        local.get 4
        f32.const -0x1p+0 (;=-1;)
        f32.lt
        select
        call $fn_2155
        local.set 4
        local.get 0
        i32.load offset=24
        local.set 2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 3
                i32.load8_u offset=122
                br_table 0 (;@6;) 3 (;@3;) 2 (;@4;) 1 (;@5;)
              end
              local.get 3
              f32.load offset=116
              local.set 6
              br 2 (;@3;)
            end
            unreachable
          end
          f32.const 0x0p+0 (;=0;)
          local.set 6
        end
        local.get 1
        local.get 2
        f32.const 0x1p-1 (;=0.5;)
        local.get 4
        f32.div
        local.get 6
        local.get 5
        local.get 1
        i32.load
        i32.load offset=48
        call_indirect (type 80)
        br 1 (;@1;)
      end
      local.get 1
      local.get 0
      i32.load offset=24
      local.get 4
      local.get 1
      i32.load
      i32.load offset=16
      call_indirect (type 34)
    end
    local.get 1
    local.get 0
    i32.load offset=28
    local.get 3
    f32.load offset=56
    local.get 3
    f32.load offset=68
    local.get 1
    i32.load
    i32.load offset=32
    call_indirect (type 30)
    local.get 1
    local.get 0
    i32.load offset=32
    local.get 3
    f32.load offset=48
    local.get 3
    f32.load offset=60
    local.get 3
    f32.load offset=52
    local.get 3
    f32.load offset=64
    local.get 1
    i32.load
    i32.load offset=64
    call_indirect (type 43)
    local.get 3
    i32.load8_u offset=104
    i32.const 8
    i32.and
    i32.eqz
    if  ;; label = @1
      local.get 1
      local.get 0
      i32.load offset=36
      i32.const 1
      local.get 3
      i32.const 88
      i32.add
      local.get 1
      i32.load
      i32.load offset=68
      call_indirect (type 6)
    end)
  ;; Function 12698
  ;; Public source: portable::min_4_floats(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 638
  (func $fn_12698 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load offset=64
    local.get 12
    v128.load
    f32x4.pmin
    v128.store
    local.get 12
    local.get 12
    v128.load offset=80
    local.get 12
    v128.load offset=16
    f32x4.pmin
    v128.store offset=16
    local.get 12
    local.get 12
    v128.load offset=96
    local.get 12
    v128.load offset=32
    f32x4.pmin
    v128.store offset=32
    local.get 12
    local.get 12
    v128.load offset=112
    local.get 12
    v128.load offset=48
    f32x4.pmin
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
  ;; Function 12699
  ;; Public source: GrStrokeTessellationShader::Impl::onEmitCode(GrGeometryProcessor::ProgramImpl::EmitArgs&, GrGeometryProcessor::ProgramImpl::GrGPArgs*) | src/gpu/ganesh/tessellate/GrStrokeTessellationShader.cpp | match: close
  ;; Initial table slot: 7790
  (func $fn_12699 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 224
    i32.sub
    local.tee 4
    global.set 0
    local.get 1
    i32.load offset=20
    local.tee 6
    i32.load16_u offset=122
    local.set 7
    local.get 1
    i32.load offset=8
    local.get 6
    call $fn_597
    block  ;; label = @1
      local.get 1
      i32.load
      local.tee 3
      i32.load offset=88
      i32.const 1
      i32.le_s
      br_if 0 (;@1;)
      local.get 3
      i32.load offset=84
      local.get 4
      i32.const 105084
      i32.store offset=184
      local.get 4
      i32.const 76645
      i32.store offset=180
      local.get 4
      i32.const 32022
      i32.store offset=176
      i32.const 4
      i32.add
      i32.const 119268
      local.get 4
      i32.const 176
      i32.add
      call $fn_291
      local.get 1
      i32.load
      local.tee 3
      i32.load offset=88
      i32.const 1
      i32.le_s
      br_if 0 (;@1;)
      local.get 3
      i32.load offset=84
      local.get 4
      i64.const 4616189618054758400
      i64.store offset=168
      local.get 4
      i32.const 75528
      i32.store offset=160
      i32.const 4
      i32.add
      i32.const 119496
      local.get 4
      i32.const 160
      i32.add
      call $fn_291
      local.get 1
      i32.load
      local.tee 3
      i32.load offset=88
      i32.const 1
      i32.le_s
      br_if 0 (;@1;)
      local.get 3
      i32.load offset=84
      local.get 1
      i32.load offset=16
      i32.load8_u offset=74
      local.set 5
      local.get 4
      i32.const 72489
      i32.store offset=144
      local.get 4
      f64.const 0x1.fff8p+13 (;=16383;)
      f64.const 0x1p+10 (;=1024;)
      local.get 5
      select
      f64.store offset=152
      i32.const 4
      i32.add
      i32.const 119496
      local.get 4
      i32.const 144
      i32.add
      call $fn_291
      local.get 6
      i32.load8_u offset=104
      i32.const 4
      i32.and
      if  ;; label = @2
        local.get 1
        i32.load
        local.tee 3
        i32.load offset=88
        i32.const 7
        i32.le_s
        br_if 1 (;@1;)
        local.get 3
        i32.load offset=84
        i32.const 28
        i32.add
        i32.const 21624
        call $fn_224
      end
      local.get 1
      i32.load
      local.tee 3
      i32.load offset=88
      i32.const 7
      i32.le_s
      br_if 0 (;@1;)
      local.get 3
      i32.load offset=84
      i32.const 28
      i32.add
      i32.const 2904
      call $fn_224
      local.get 1
      i32.load
      local.tee 3
      i32.load offset=88
      i32.const 7
      i32.le_s
      br_if 0 (;@1;)
      local.get 3
      i32.load offset=84
      i32.const 28
      i32.add
      i32.const 18874
      call $fn_224
      local.get 1
      i32.load
      local.tee 3
      i32.load offset=88
      i32.const 7
      i32.le_s
      br_if 0 (;@1;)
      local.get 3
      i32.load offset=84
      i32.const 28
      i32.add
      i32.const 13103
      call $fn_224
      local.get 1
      i32.load
      local.tee 3
      i32.load offset=88
      i32.const 7
      i32.le_s
      br_if 0 (;@1;)
      local.get 3
      i32.load offset=84
      i32.const 28
      i32.add
      i32.const 16816
      call $fn_224
      local.get 1
      i32.load
      local.tee 3
      i32.load offset=88
      i32.const 7
      i32.le_s
      br_if 0 (;@1;)
      local.get 3
      i32.load offset=84
      i32.const 28
      i32.add
      i32.const 17132
      call $fn_224
      block  ;; label = @2
        local.get 6
        i32.load8_u offset=104
        i32.const 4
        i32.and
        i32.eqz
        if  ;; label = @3
          local.get 0
          local.get 1
          i32.load offset=12
          local.tee 3
          i32.const 0
          i32.const 1
          i32.const 15
          i32.const 35595
          i32.const 1
          i32.const 0
          local.get 4
          i32.const 208
          i32.add
          local.get 3
          i32.load
          i32.load offset=52
          call_indirect (type 15)
          i32.store offset=24
          local.get 1
          i32.load
          local.get 4
          local.get 4
          i32.load offset=208
          local.tee 3
          i32.store offset=112
          local.get 4
          local.get 3
          i32.store offset=116
          local.get 4
          local.get 3
          i32.store offset=120
          i32.const 80819
          local.get 4
          i32.const 112
          i32.add
          call $fn_213
          br 1 (;@2;)
        end
        local.get 0
        local.get 1
        i32.load offset=12
        local.tee 3
        i32.const 0
        i32.const 1
        i32.const 13
        i32.const 61381
        i32.const 1
        i32.const 0
        local.get 4
        i32.const 208
        i32.add
        local.get 3
        i32.load
        i32.load offset=52
        call_indirect (type 15)
        i32.store offset=24
        local.get 1
        i32.load
        local.get 4
        local.get 4
        i32.load offset=208
        i32.store offset=128
        i32.const 98327
        local.get 4
        i32.const 128
        i32.add
        call $fn_213
      end
      local.get 6
      i32.load8_u offset=104
      i32.const 8
      i32.and
      if  ;; label = @2
        local.get 4
        i32.const 0
        i32.store offset=220
        local.get 4
        i64.const 0
        i64.store offset=212 align=4
        local.get 4
        i32.const 23
        i32.store8 offset=208
        local.get 1
        i32.load offset=8
        i32.const 39413
        local.get 4
        i32.const 208
        i32.add
        i32.const 0
        call $fn_431
        local.get 1
        i32.load
        local.get 4
        local.get 4
        i32.load offset=216
        i32.store offset=96
        i32.const 84610
        local.get 4
        i32.const 96
        i32.add
        call $fn_213
        local.get 0
        i32.const 40
        i32.add
        local.get 4
        i32.load offset=220
        call $fn_382
      end
      local.get 0
      local.get 1
      i32.load offset=12
      local.tee 3
      i32.const 0
      i32.const 1
      i32.const 16
      i32.const 25776
      i32.const 1
      i32.const 0
      local.get 4
      i32.const 204
      i32.add
      local.get 3
      i32.load
      i32.load offset=52
      call_indirect (type 15)
      i32.store offset=32
      local.get 0
      local.get 1
      i32.load offset=12
      local.tee 3
      i32.const 0
      i32.const 1
      i32.const 14
      i32.const 58892
      i32.const 1
      i32.const 0
      local.get 4
      i32.const 208
      i32.add
      local.get 3
      i32.load
      i32.load offset=52
      call_indirect (type 15)
      i32.store offset=28
      local.get 1
      i32.load
      local.get 4
      local.get 4
      i32.load offset=204
      local.tee 5
      i32.store offset=80
      local.get 4
      local.get 5
      i32.store offset=84
      i32.const 119837
      local.get 4
      i32.const 80
      i32.add
      call $fn_213
      local.get 1
      i32.load
      local.get 4
      local.get 4
      i32.load offset=208
      i32.store offset=64
      i32.const 119320
      local.get 4
      i32.const -64
      i32.sub
      call $fn_213
      local.get 1
      i32.load
      local.set 3
      block  ;; label = @2
        local.get 6
        i32.load8_u offset=104
        i32.const 32
        i32.and
        if  ;; label = @3
          local.get 4
          i64.const 0
          i64.store offset=48
          local.get 4
          i32.const 200
          i32.add
          local.tee 5
          i32.const 23503
          local.get 4
          i32.const 48
          i32.add
          call $fn_373
          local.get 3
          i32.load offset=88
          i32.const 7
          i32.le_s
          br_if 2 (;@1;)
          local.get 3
          i32.load offset=84
          i32.const 28
          i32.add
          local.get 4
          i32.load offset=200
          i32.const 8
          i32.add
          call $fn_224
          local.get 5
          call $fn_209
          drop
          br 1 (;@2;)
        end
        local.get 3
        i32.load offset=88
        i32.const 7
        i32.le_s
        br_if 1 (;@1;)
        local.get 3
        i32.load offset=84
        i32.const 28
        i32.add
        i32.const 23711
        call $fn_224
      end
      local.get 1
      i32.load
      local.tee 3
      i32.load offset=300
      local.tee 5
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 5
      local.get 3
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 3
      i32.load offset=84
      local.get 5
      i32.const 2
      i32.shl
      i32.add
      i32.const 11098
      call $fn_224
      local.get 1
      i32.load
      local.tee 3
      i32.load offset=300
      local.tee 5
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 5
      local.get 3
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 3
      i32.load offset=84
      local.get 5
      i32.const 2
      i32.shl
      i32.add
      i32.const 13262
      call $fn_224
      local.get 6
      i32.const 108
      i32.add
      local.tee 8
      call $fn_263
      i32.eqz
      if  ;; label = @2
        local.get 1
        i32.load
        local.tee 3
        i32.load offset=300
        local.tee 5
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 5
        local.get 3
        i32.load offset=88
        i32.ge_s
        br_if 1 (;@1;)
        local.get 3
        i32.load offset=84
        local.get 5
        i32.const 2
        i32.shl
        i32.add
        i32.const 82824
        call $fn_224
      end
      local.get 1
      i32.load
      local.tee 3
      i32.load offset=300
      local.tee 5
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 5
      local.get 3
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 3
      i32.load offset=84
      local.get 5
      i32.const 2
      i32.shl
      i32.add
      i32.const 18966
      call $fn_224
      local.get 1
      i32.load offset=16
      i32.load8_u offset=74
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 1
        i32.load
        local.tee 3
        i32.load offset=300
        local.tee 5
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 5
        local.get 3
        i32.load offset=88
        i32.ge_s
        br_if 1 (;@1;)
        local.get 3
        i32.load offset=84
        local.get 5
        i32.const 2
        i32.shl
        i32.add
        i32.const 8525
        call $fn_224
      end
      block  ;; label = @2
        block  ;; label = @3
          local.get 6
          i32.load8_u offset=122
          i32.const 16
          i32.shl
          i32.const 65536
          i32.ne
          if  ;; label = @4
            local.get 6
            i32.load8_u offset=104
            i32.const 4
            i32.and
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 1
          i32.load
          local.tee 3
          i32.load offset=300
          local.tee 5
          i32.const 0
          i32.lt_s
          br_if 2 (;@1;)
          local.get 5
          local.get 3
          i32.load offset=88
          i32.ge_s
          br_if 2 (;@1;)
          local.get 3
          i32.load offset=84
          local.get 5
          i32.const 2
          i32.shl
          i32.add
          i32.const 99463
          call $fn_224
          local.get 6
          i32.load8_u offset=104
          i32.const 4
          i32.and
          i32.eqz
          br_if 1 (;@2;)
          local.get 1
          i32.load
          local.tee 3
          i32.load offset=300
          local.tee 5
          i32.const 0
          i32.lt_s
          br_if 2 (;@1;)
          local.get 5
          local.get 3
          i32.load offset=88
          i32.ge_s
          br_if 2 (;@1;)
          local.get 3
          i32.load offset=84
          local.get 5
          i32.const 2
          i32.shl
          i32.add
          i32.const 11265
          call $fn_224
          br 1 (;@2;)
        end
        local.get 7
        i32.const 255
        i32.and
        i32.const 3
        i32.ge_u
        br_if 1 (;@1;)
        local.get 1
        i32.load
        local.get 4
        local.get 7
        i32.const 3
        i32.and
        i32.const 2
        i32.shl
        i32.const 864600
        i32.add
        i32.load
        i32.store offset=32
        i32.const 85227
        local.get 4
        i32.const 32
        i32.add
        call $fn_213
      end
      local.get 1
      i32.load
      local.tee 3
      i32.load offset=300
      local.tee 5
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 5
      local.get 3
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 3
      i32.load offset=84
      local.get 5
      i32.const 2
      i32.shl
      i32.add
      i32.const 11636
      call $fn_224
      local.get 6
      i32.load offset=104
      i32.const 4
      i32.and
      local.set 3
      block  ;; label = @2
        local.get 7
        i32.const 255
        i32.and
        if (result i32)  ;; label = @3
          local.get 3
          i32.eqz
          br_if 1 (;@2;)
          i32.const 106746
        else
          i32.const 106746
          i32.const 58527
          local.get 3
          select
        end
        local.set 3
        local.get 1
        i32.load
        local.get 4
        local.get 3
        i32.store offset=16
        i32.const 17051
        local.get 4
        i32.const 16
        i32.add
        call $fn_213
      end
      local.get 1
      i32.load
      local.tee 3
      i32.load offset=300
      local.tee 7
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 7
      local.get 3
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 3
      i32.load offset=84
      local.get 4
      i32.const 5
      i32.store
      local.get 7
      i32.const 2
      i32.shl
      i32.add
      local.tee 3
      i32.const 8612
      local.get 4
      call $fn_291
      local.get 3
      i32.const 94026
      call $fn_224
      local.get 3
      i32.const 88772
      i32.const 86100
      local.get 8
      call $fn_263
      local.tee 3
      select
      call $fn_224
      local.get 2
      i32.const 14
      i32.store8
      local.get 2
      i32.const 12
      i32.add
      i32.const 63817
      call $fn_382
      local.get 2
      i32.const 14
      i32.store8 offset=24
      local.get 2
      i32.const 36
      i32.add
      i32.const 63894
      i32.const 63857
      local.get 3
      select
      call $fn_382
      global.get 0
      i32.const 48
      i32.sub
      local.tee 2
      global.set 0
      block  ;; label = @2
        local.get 6
        i32.load8_u offset=104
        i32.const 8
        i32.and
        i32.eqz
        if  ;; label = @3
          local.get 0
          local.get 1
          i32.load offset=12
          local.tee 0
          i32.const 0
          i32.const 2
          i32.const 23
          i32.const 39168
          i32.const 1
          i32.const 0
          local.get 2
          i32.const 44
          i32.add
          local.get 0
          i32.load
          i32.load offset=52
          call_indirect (type 15)
          i32.store offset=36
          local.get 1
          i32.load offset=4
          local.tee 0
          i32.load
          i32.const 12
          i32.sub
          i32.load
          local.set 6
          local.get 2
          local.get 1
          i32.load offset=24
          i32.store offset=16
          local.get 2
          local.get 2
          i32.load offset=44
          i32.store offset=20
          local.get 0
          local.get 6
          i32.add
          i32.const 83814
          local.get 2
          i32.const 16
          i32.add
          call $fn_213
          br 1 (;@2;)
        end
        local.get 1
        i32.load offset=4
        local.tee 6
        i32.load
        i32.const 12
        i32.sub
        i32.load
        local.get 1
        i32.load offset=24
        local.set 7
        local.get 2
        local.get 0
        i32.load offset=40
        i32.const 8
        i32.add
        i32.store offset=36
        local.get 2
        local.get 7
        i32.store offset=32
        local.get 6
        i32.add
        i32.const 83814
        local.get 2
        i32.const 32
        i32.add
        call $fn_213
      end
      local.get 1
      i32.load offset=4
      local.tee 0
      i32.load
      i32.const 12
      i32.sub
      i32.load
      local.set 6
      local.get 2
      local.get 1
      i32.load offset=28
      i32.store
      local.get 0
      local.get 6
      i32.add
      i32.const 100028
      local.get 2
      call $fn_213
      local.get 2
      i32.const 48
      i32.add
      global.set 0
      local.get 4
      i32.const 224
      i32.add
      global.set 0
      return
    end
    unreachable)
