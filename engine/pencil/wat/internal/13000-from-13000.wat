  ;; Function 13000
  ;; Public source: (anonymous namespace)::FillRectOpImpl::visitProxies(std::__2::function<void (GrSurfaceProxy*, skgpu::Mipmapped)> const&) const | src/gpu/ganesh/ops/FillRectOp.cpp | match: exact
  ;; Initial table slot: 7397
  (func $fn_13000 (type 2) (param i32 i32)
    (local i32)
    local.get 0
    i32.load offset=80
    local.tee 2
    if  ;; label = @1
      local.get 2
      i32.load offset=124
      local.get 1
      call $fn_546
      return
    end
    local.get 0
    i32.load offset=36
    local.tee 0
    if  ;; label = @1
      local.get 0
      local.get 1
      call $fn_596
    end)
  ;; Function 13001
  ;; Public source: (anonymous namespace)::FillRectOpImpl::name() const | src/gpu/ganesh/ops/FillRectOp.cpp | match: exact
  ;; Initial table slot: 7396
  (func $fn_13001 (type 1) (param i32) (result i32)
    i32.const 45841)
  ;; Function 13002
  ;; Public source: (anonymous namespace)::FillRectOpImpl::~FillRectOpImpl() | match: likely
  ;; Initial table slot: 7395
  (func $fn_13002 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.load offset=92
    local.tee 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=12
      call_indirect (type 0)
    end
    local.get 0
    i32.load offset=88
    local.tee 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=12
      call_indirect (type 0)
    end
    local.get 0
    i32.const 48
    i32.add
    call $fn_264
    drop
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
  ;; Function 13003
  ;; Public source: (anonymous namespace)::FillRectOpImpl::~FillRectOpImpl() | src/gpu/ganesh/ops/FillRectOp.cpp | match: exact
  ;; Initial table slot: 7394
  (func $fn_13003 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=92
    local.tee 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=12
      call_indirect (type 0)
    end
    local.get 0
    i32.load offset=88
    local.tee 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=12
      call_indirect (type 0)
    end
    local.get 0
    i32.const 48
    i32.add
    call $fn_264
    drop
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
  ;; Function 13004
  ;; Public source: portable::mul_2_ints(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 599
  (func $fn_13004 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.get 12
    v128.load offset=32
    i32x4.mul
    v128.store
    local.get 12
    local.get 12
    v128.load offset=16
    local.get 12
    v128.load offset=48
    i32x4.mul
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
  ;; Function 13005
  ;; Public source: portable::mul_int(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 598
  (func $fn_13005 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.get 12
    v128.load offset=16
    i32x4.mul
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
  ;; Function 13006
  ;; Public source: GrDrawOp::fixedFunctionFlags() const | src/gpu/ganesh/ops/GrMeshDrawOp.cpp (shared by several files) | match: likely
  ;; Initial table slot: 7390
  (func $fn_13006 (type 1) (param i32) (result i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    i32.const 115
    i32.store offset=4
    local.get 0
    i32.const 56556
    i32.store
    i32.const 125568
    local.get 0
    call $fn_231
    unreachable)
  ;; Function 13007
  ;; Public source: portable::mul_n_ints(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 597
  (func $fn_13007 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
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
      i32x4.mul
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
  ;; Function 13008
  ;; Public source: GrMeshDrawOp::onPrepare(GrOpFlushState*) | src/gpu/ganesh/ops/GrMeshDrawOp.cpp | match: exact
  ;; Initial table slot: 7386
  (func $fn_13008 (type 3) (param i32 i32) (result i32)
    local.get 0
    local.get 1
    i32.const 4
    i32.add
    i32.const 0
    local.get 1
    select
    local.get 0
    i32.load
    i32.load offset=64
    call_indirect (type 3))
  ;; Function 13009
  ;; Public source: skgpu::ganesh::QuadPerEdgeAA::QuadPerEdgeAAGeometryProcessor::makeProgramImpl(GrShaderCaps const&) const::Impl::onEmitCode(GrGeometryProcessor::ProgramImpl::EmitArgs&, GrGeometryProcessor::ProgramImpl::GrGPArgs*) | src/gpu/ganesh/ops/QuadPerEdgeAA.cpp | match: close
  ;; Initial table slot: 7381
  (func $fn_13009 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 208
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    i32.const 24
    i32.add
    local.tee 10
    local.get 1
    i32.load offset=12
    local.get 1
    i32.load offset=20
    local.tee 0
    i32.load offset=148
    call $fn_1855
    local.get 1
    i32.load offset=8
    local.get 0
    call $fn_597
    block  ;; label = @1
      local.get 0
      i32.load offset=144
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 1
        i32.load
        local.get 0
        i32.load8_u offset=140
        local.set 5
        local.get 3
        local.get 0
        i32.load offset=44
        i32.store offset=160
        i32.const 80442
        i32.const 81526
        local.get 5
        select
        local.get 3
        i32.const 160
        i32.add
        call $fn_213
        local.get 0
        i32.load8_u offset=140
        local.set 5
        local.get 3
        i32.const 164
        i32.add
        i32.const 47230
        call $fn_236
        local.set 4
        local.get 3
        i64.const 0
        i64.store offset=184 align=4
        local.get 3
        local.get 5
        i32.const 14
        i32.or
        i32.store8 offset=180
        br 1 (;@1;)
      end
      local.get 0
      i32.load8_u offset=52
      local.set 5
      local.get 3
      i32.const 164
      i32.add
      local.get 0
      i32.load offset=44
      call $fn_236
      local.set 4
      local.get 3
      i64.const 2
      i64.store offset=184 align=4
      local.get 3
      local.get 5
      i32.store8 offset=180
    end
    local.get 3
    i32.const 192
    i32.add
    local.get 4
    call $fn_234
    local.set 5
    local.get 3
    i32.const 196
    i32.add
    local.tee 6
    i32.const 1853300
    i32.store
    local.get 3
    i32.const 200
    i32.add
    local.tee 7
    i32.const 1853300
    i32.store
    local.get 4
    call $fn_209
    drop
    local.get 2
    local.get 3
    i32.load offset=188
    i32.store offset=8
    local.get 2
    local.get 3
    i64.load offset=180 align=4
    i64.store align=4
    local.get 2
    i32.load offset=12
    local.tee 4
    local.get 5
    i32.load
    local.tee 8
    i32.ne
    if  ;; label = @1
      local.get 2
      local.get 8
      i32.store offset=12
      local.get 5
      local.get 4
      i32.store
    end
    local.get 2
    i32.load offset=16
    local.tee 4
    local.get 6
    i32.load
    local.tee 8
    i32.ne
    if  ;; label = @1
      local.get 2
      local.get 8
      i32.store offset=16
      local.get 6
      local.get 4
      i32.store
    end
    local.get 2
    i32.load offset=20
    local.tee 4
    local.get 7
    i32.load
    local.tee 8
    i32.ne
    if  ;; label = @1
      local.get 2
      local.get 8
      i32.store offset=20
      local.get 7
      local.get 4
      i32.store
    end
    local.get 7
    call $fn_209
    drop
    local.get 6
    call $fn_209
    drop
    local.get 5
    call $fn_209
    drop
    local.get 0
    i32.load8_u offset=100
    local.set 4
    local.get 3
    i32.const 164
    i32.add
    local.tee 11
    local.get 0
    i32.load offset=92
    call $fn_236
    local.set 7
    local.get 3
    i64.const 2
    i64.store offset=184 align=4
    local.get 3
    local.get 4
    i32.store8 offset=180
    local.get 3
    i32.const 192
    i32.add
    local.tee 12
    local.get 7
    call $fn_234
    local.set 4
    local.get 3
    i32.const 196
    i32.add
    local.tee 8
    local.tee 5
    i32.const 1853300
    i32.store
    local.get 3
    i32.const 200
    i32.add
    local.tee 6
    i32.const 1853300
    i32.store
    local.get 7
    call $fn_209
    drop
    local.get 2
    local.get 3
    i32.load offset=188
    i32.store offset=32
    local.get 2
    local.get 3
    i64.load offset=180 align=4
    i64.store offset=24 align=4
    local.get 2
    i32.load offset=36
    local.tee 7
    local.get 4
    i32.load
    local.tee 9
    i32.ne
    if  ;; label = @1
      local.get 2
      local.get 9
      i32.store offset=36
      local.get 4
      local.get 7
      i32.store
    end
    local.get 2
    i32.load offset=40
    local.tee 7
    local.get 5
    i32.load
    local.tee 9
    i32.ne
    if  ;; label = @1
      local.get 2
      local.get 9
      i32.store offset=40
      local.get 5
      local.get 7
      i32.store
    end
    local.get 2
    i32.load offset=44
    local.tee 7
    local.get 6
    i32.load
    local.tee 9
    i32.ne
    if  ;; label = @1
      local.get 2
      local.get 9
      i32.store offset=44
      local.get 6
      local.get 7
      i32.store
    end
    local.get 6
    call $fn_209
    drop
    local.get 5
    call $fn_209
    drop
    local.get 4
    call $fn_209
    drop
    block (result i32)  ;; label = @1
      local.get 0
      i32.load8_u offset=84
      if  ;; label = @2
        local.get 1
        i32.load offset=4
        local.tee 2
        i32.load
        i32.const 12
        i32.sub
        i32.load
        local.set 4
        local.get 3
        local.get 1
        i32.load offset=24
        i32.store offset=144
        local.get 2
        local.get 4
        i32.add
        i32.const 84103
        local.get 3
        i32.const 144
        i32.add
        call $fn_213
        local.get 1
        i32.load offset=8
        local.get 0
        i32.load8_u offset=84
        local.set 5
        local.get 11
        local.get 0
        i32.load offset=76
        call $fn_236
        local.set 2
        local.get 3
        i64.const 2
        i64.store offset=184 align=4
        local.get 3
        local.get 5
        i32.store8 offset=180
        local.get 12
        local.get 2
        call $fn_234
        local.set 5
        local.get 8
        i32.const 1853300
        i32.store
        local.get 6
        i32.const 1853300
        i32.store
        local.get 2
        call $fn_209
        drop
        local.get 3
        i32.const 180
        i32.add
        local.get 1
        i32.load offset=24
        local.get 0
        i32.load offset=144
        i32.const 2
        i32.ne
        call $fn_525
        local.get 6
        call $fn_209
        drop
        local.get 8
        call $fn_209
        drop
        local.get 5
        call $fn_209
        drop
        local.get 1
        i32.load offset=24
        br 1 (;@1;)
      end
      local.get 1
      i32.load offset=4
      local.tee 2
      i32.load
      i32.const 12
      i32.sub
      i32.load
      local.set 4
      local.get 3
      local.get 1
      i32.load offset=24
      i32.store offset=128
      local.get 2
      local.get 4
      i32.add
      i32.const 100034
      local.get 3
      i32.const 128
      i32.add
      call $fn_213
      i32.const 0
    end
    local.set 5
    block  ;; label = @1
      local.get 0
      i32.load8_u offset=274
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 1
        i32.load offset=4
        local.tee 2
        local.get 2
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        local.tee 2
        i32.load offset=300
        local.tee 4
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 4
        local.get 2
        i32.load offset=88
        i32.ge_s
        br_if 1 (;@1;)
        local.get 2
        i32.load offset=84
        local.get 4
        i32.const 2
        i32.shl
        i32.add
        i32.const 86038
        call $fn_224
        block  ;; label = @3
          local.get 0
          i32.load offset=96
          i32.const 2
          i32.eq
          if  ;; label = @4
            local.get 0
            i32.load8_u offset=100
            local.set 2
            local.get 3
            i32.const 0
            i32.store offset=192
            local.get 3
            i64.const 0
            i64.store offset=184 align=4
            local.get 3
            local.get 2
            i32.store8 offset=180
            local.get 1
            i32.load offset=8
            local.get 0
            i32.load offset=92
            local.get 3
            i32.const 180
            i32.add
            i32.const 0
            call $fn_431
            local.get 1
            i32.load
            local.get 0
            i32.load offset=92
            local.set 4
            local.get 3
            local.get 3
            i32.load offset=188
            i32.store offset=112
            local.get 3
            local.get 4
            i32.store offset=116
            i32.const 83820
            local.get 3
            i32.const 112
            i32.add
            call $fn_213
            local.get 1
            i32.load offset=4
            local.tee 2
            i32.load
            i32.const 12
            i32.sub
            i32.load
            local.set 4
            local.get 3
            local.get 3
            i32.load offset=192
            local.tee 6
            i32.store offset=96
            local.get 3
            local.get 6
            i32.store offset=100
            local.get 2
            local.get 4
            i32.add
            i32.const 80991
            local.get 3
            i32.const 96
            i32.add
            call $fn_213
            br 1 (;@3;)
          end
          local.get 1
          i32.load offset=8
          local.get 0
          i32.load8_u offset=100
          local.set 6
          local.get 3
          i32.const 164
          i32.add
          local.get 0
          i32.load offset=92
          call $fn_236
          local.set 2
          local.get 3
          i64.const 2
          i64.store offset=184 align=4
          local.get 3
          local.get 6
          i32.store8 offset=180
          local.get 3
          i32.const 192
          i32.add
          local.get 2
          call $fn_234
          local.set 6
          local.get 3
          i32.const 196
          i32.add
          local.tee 7
          i32.const 1853300
          i32.store
          local.get 3
          i32.const 200
          i32.add
          local.tee 8
          i32.const 1853300
          i32.store
          local.get 2
          call $fn_209
          drop
          local.get 3
          i32.const 180
          i32.add
          i32.const 63795
          i32.const 0
          call $fn_525
          local.get 8
          call $fn_209
          drop
          local.get 7
          call $fn_209
          drop
          local.get 6
          call $fn_209
          drop
        end
        local.get 0
        i32.load8_u offset=132
        if  ;; label = @3
          local.get 1
          i32.load offset=4
          local.tee 2
          local.get 2
          i32.load
          i32.const 12
          i32.sub
          i32.load
          i32.add
          local.tee 2
          i32.load offset=300
          local.tee 4
          i32.const 0
          i32.lt_s
          br_if 2 (;@1;)
          local.get 4
          local.get 2
          i32.load offset=88
          i32.ge_s
          br_if 2 (;@1;)
          local.get 2
          i32.load offset=84
          local.get 4
          i32.const 2
          i32.shl
          i32.add
          i32.const 83036
          call $fn_224
          local.get 1
          i32.load offset=8
          local.get 0
          i32.load8_u offset=132
          local.set 6
          local.get 3
          i32.const 164
          i32.add
          local.get 0
          i32.load offset=124
          call $fn_236
          local.set 2
          local.get 3
          i64.const 2
          i64.store offset=184 align=4
          local.get 3
          local.get 6
          i32.store8 offset=180
          local.get 3
          i32.const 192
          i32.add
          local.get 2
          call $fn_234
          local.set 6
          local.get 3
          i32.const 196
          i32.add
          local.tee 7
          i32.const 1853300
          i32.store
          local.get 3
          i32.const 200
          i32.add
          local.tee 8
          i32.const 1853300
          i32.store
          local.get 2
          call $fn_209
          drop
          local.get 3
          i32.const 180
          i32.add
          i32.const 30963
          i32.const 1
          call $fn_525
          local.get 8
          call $fn_209
          drop
          local.get 7
          call $fn_209
          drop
          local.get 6
          call $fn_209
          drop
          local.get 1
          i32.load offset=4
          local.tee 2
          local.get 2
          i32.load
          i32.const 12
          i32.sub
          i32.load
          i32.add
          local.tee 2
          i32.load offset=300
          local.tee 4
          i32.const 0
          i32.lt_s
          br_if 2 (;@1;)
          local.get 4
          local.get 2
          i32.load offset=88
          i32.ge_s
          br_if 2 (;@1;)
          local.get 2
          i32.load offset=84
          local.get 4
          i32.const 2
          i32.shl
          i32.add
          i32.const 98559
          call $fn_224
        end
        local.get 1
        i32.load offset=4
        local.tee 2
        i32.load
        i32.const 12
        i32.sub
        i32.load
        local.set 4
        local.get 1
        i32.load offset=24
        local.set 6
        local.get 3
        i32.const 58868
        i32.const 126303
        local.get 0
        i32.load8_u offset=141
        select
        i32.store offset=84
        local.get 3
        local.get 6
        i32.store offset=80
        local.get 2
        local.get 4
        i32.add
        i32.const 111379
        local.get 3
        i32.const 80
        i32.add
        call $fn_213
        local.get 1
        i32.load offset=4
        local.tee 2
        local.get 2
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        local.get 5
        local.get 1
        i32.load offset=32
        i32.load
        i32.const 63795
        local.get 10
        call $fn_3893
        local.get 1
        i32.load offset=4
        local.tee 2
        local.get 2
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        local.tee 2
        i32.load offset=300
        local.tee 4
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 4
        local.get 2
        i32.load offset=88
        i32.ge_s
        br_if 1 (;@1;)
        local.get 2
        i32.load offset=84
        local.get 4
        i32.const 2
        i32.shl
        i32.add
        i32.const 104737
        call $fn_224
      end
      block  ;; label = @2
        local.get 0
        i32.load offset=144
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 3
          i32.const 0
          i32.store offset=176
          local.get 3
          i64.const 0
          i64.store offset=168 align=4
          local.get 3
          i32.const 13
          i32.store8 offset=164
          local.get 1
          i32.load offset=8
          i32.const 61963
          local.get 3
          i32.const 164
          i32.add
          i32.const 0
          call $fn_431
          local.get 1
          i32.load
          local.set 2
          local.get 3
          i32.load offset=172
          local.set 4
          block (result i32)  ;; label = @4
            local.get 0
            i32.load8_u offset=140
            i32.const 1
            i32.eq
            if  ;; label = @5
              local.get 3
              local.get 0
              i32.load offset=44
              local.tee 5
              i32.store offset=40
              local.get 3
              local.get 5
              i32.store offset=36
              local.get 3
              local.get 4
              i32.store offset=32
              local.get 2
              i32.const 81016
              local.get 3
              i32.const 32
              i32.add
              call $fn_213
              i32.const 82720
              br 1 (;@4;)
            end
            local.get 3
            local.get 0
            i32.load offset=60
            i32.store offset=52
            local.get 3
            local.get 4
            i32.store offset=48
            local.get 2
            i32.const 83820
            local.get 3
            i32.const 48
            i32.add
            call $fn_213
            i32.const 83924
          end
          local.set 2
          local.get 1
          i32.load offset=4
          local.tee 4
          i32.load
          i32.const 12
          i32.sub
          i32.load
          local.set 5
          local.get 3
          local.get 3
          i32.load offset=176
          i32.store offset=16
          local.get 4
          local.get 5
          i32.add
          local.get 2
          local.get 3
          i32.const 16
          i32.add
          call $fn_213
          local.get 0
          i32.load8_u offset=116
          if  ;; label = @4
            local.get 1
            i32.load offset=4
            local.tee 2
            local.get 2
            i32.load
            i32.const 12
            i32.sub
            i32.load
            i32.add
            local.tee 2
            i32.load offset=300
            local.tee 4
            i32.const 0
            i32.lt_s
            br_if 3 (;@1;)
            local.get 4
            local.get 2
            i32.load offset=88
            i32.ge_s
            br_if 3 (;@1;)
            local.get 2
            i32.load offset=84
            local.get 4
            i32.const 2
            i32.shl
            i32.add
            i32.const 83051
            call $fn_224
            local.get 1
            i32.load offset=8
            local.get 0
            i32.load8_u offset=116
            local.set 4
            local.get 3
            i32.const 204
            i32.add
            local.get 0
            i32.load offset=108
            call $fn_236
            local.set 0
            local.get 3
            i64.const 2
            i64.store offset=184 align=4
            local.get 3
            local.get 4
            i32.store8 offset=180
            local.get 3
            i32.const 192
            i32.add
            local.get 0
            call $fn_234
            local.set 4
            local.get 3
            i32.const 196
            i32.add
            local.tee 5
            i32.const 1853300
            i32.store
            local.get 3
            i32.const 200
            i32.add
            local.tee 6
            i32.const 1853300
            i32.store
            local.get 0
            call $fn_209
            drop
            local.get 3
            i32.const 180
            i32.add
            i32.const 30980
            i32.const 1
            call $fn_525
            local.get 6
            call $fn_209
            drop
            local.get 5
            call $fn_209
            drop
            local.get 4
            call $fn_209
            drop
            local.get 1
            i32.load offset=4
            local.tee 0
            local.get 0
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
            i32.const 92962
            call $fn_224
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
          i32.const 97092
          local.get 3
          call $fn_213
          br 1 (;@2;)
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
        i32.store offset=64
        local.get 0
        local.get 2
        i32.add
        i32.const 100028
        local.get 3
        i32.const -64
        i32.sub
        call $fn_213
      end
      local.get 3
      i32.const 208
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 13010
  ;; Public source: skgpu::ganesh::QuadPerEdgeAA::QuadPerEdgeAAGeometryProcessor::makeProgramImpl(GrShaderCaps const&) const::Impl::setData(GrGLSLProgramDataManager const&, GrShaderCaps const&, GrGeometryProcessor const&) | src/gpu/ganesh/ops/QuadPerEdgeAA.cpp | match: exact
  ;; Initial table slot: 7380
  (func $fn_13010 (type 6) (param i32 i32 i32 i32)
    local.get 3
    i32.load offset=148
    local.set 2
    local.get 0
    i32.load8_u offset=45
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 1
      local.get 0
      i32.load offset=24
      i32.const 7
      local.get 2
      i32.const 16
      i32.add
      local.get 1
      i32.load
      i32.load offset=20
      call_indirect (type 6)
    end
    local.get 0
    i32.load8_u offset=46
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 1
      local.get 0
      i32.load offset=28
      i32.const 1
      local.get 2
      i32.const 108
      i32.add
      local.get 1
      i32.load
      i32.load offset=68
      call_indirect (type 6)
    end
    local.get 0
    i32.load8_u offset=47
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 1
      local.get 0
      i32.load offset=32
      local.get 2
      i32.const 72
      i32.add
      local.get 1
      i32.load
      i32.load offset=76
      call_indirect (type 4)
    end
    local.get 0
    i32.load8_u offset=48
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 1
      local.get 0
      i32.load offset=36
      i32.const 1
      local.get 2
      i32.const 124
      i32.add
      local.get 1
      i32.load
      i32.load offset=68
      call_indirect (type 6)
    end
    local.get 0
    i32.load8_u offset=49
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 1
      local.get 0
      i32.load offset=40
      i32.const 7
      local.get 2
      i32.const 44
      i32.add
      local.get 1
      i32.load
      i32.load offset=20
      call_indirect (type 6)
    end)
  ;; Function 13011
  ;; Public source: GrGeometryProcessor::ProgramImpl::~ProgramImpl() | src/gpu/ganesh/GrDefaultGeoProcFactory.cpp (shared by several files) | match: exact
  ;; Initial table slot: 7378
  (func $fn_13011 (type 1) (param i32) (result i32)
    (local i32 i32)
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
  ;; Function 13012
  ;; Initial table slot: 7377
  (func $fn_13012 (type 3) (param i32 i32) (result i32)
    local.get 0
    i32.const 152
    i32.add)
  ;; Function 13013
  ;; Initial table slot: 7376
  (func $fn_13013 (type 3) (param i32 i32) (result i32)
    i32.const 60
    call $allocate_or_abort_207
    local.tee 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=8
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=16 align=8
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=40 align=8
    local.get 0
    i32.const 0
    i32.store offset=56
    local.get 0
    i32.const 1839604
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
    local.get 0
    i64.const 4294967295
    i64.store offset=40 align=4
    local.get 0
    i32.const 0
    i32.store offset=47 align=1
    local.get 0)
  ;; Function 13014
  ;; Public source: skgpu::ganesh::QuadPerEdgeAA::QuadPerEdgeAAGeometryProcessor::addToKey(GrShaderCaps const&, skgpu::KeyBuilder*) const | src/gpu/ganesh/ops/QuadPerEdgeAA.cpp | match: exact
  ;; Initial table slot: 7375
  (func $fn_13014 (type 4) (param i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 112
    i32.sub
    local.tee 1
    global.set 0
    local.get 0
    i32.load8_u offset=132
    local.set 3
    local.get 1
    i32.const 6
    i32.store offset=108
    local.get 1
    i32.const 30963
    i32.store offset=104
    local.get 2
    i32.load
    i32.load offset=8
    local.set 4
    local.get 1
    local.get 1
    i64.load offset=104 align=4
    i64.store offset=72
    local.get 2
    i32.const 1
    local.get 3
    i32.const 0
    i32.ne
    local.get 1
    i32.const 72
    i32.add
    local.get 4
    call_indirect (type 6)
    local.get 0
    i32.load8_u offset=274
    local.set 3
    local.get 1
    i32.const 8
    i32.store offset=108
    local.get 1
    i32.const 65472
    i32.store offset=104
    local.get 2
    i32.load
    i32.load offset=8
    local.set 4
    local.get 1
    local.get 1
    i64.load offset=104 align=4
    i64.store offset=64
    local.get 2
    i32.const 1
    local.get 3
    local.get 1
    i32.const -64
    i32.sub
    local.get 4
    call_indirect (type 6)
    local.get 0
    i32.load8_u offset=140
    local.set 3
    local.get 1
    i32.const 11
    i32.store offset=108
    local.get 1
    i32.const 58497
    i32.store offset=104
    local.get 2
    i32.load
    i32.load offset=8
    local.set 4
    local.get 1
    local.get 1
    i64.load offset=104 align=4
    i64.store offset=56
    local.get 2
    i32.const 1
    local.get 3
    local.get 1
    i32.const 56
    i32.add
    local.get 4
    call_indirect (type 6)
    local.get 0
    i32.load8_u offset=141
    local.set 3
    local.get 1
    i32.const 8
    i32.store offset=108
    local.get 1
    i32.const 58868
    i32.store offset=104
    local.get 2
    i32.load
    i32.load offset=8
    local.set 4
    local.get 1
    local.get 1
    i64.load offset=104 align=4
    i64.store offset=48
    local.get 2
    i32.const 1
    local.get 3
    local.get 1
    i32.const 48
    i32.add
    local.get 4
    call_indirect (type 6)
    local.get 0
    i32.load8_u offset=100
    local.set 3
    local.get 1
    i32.const 14
    i32.store offset=108
    local.get 1
    i32.const 36931
    i32.store offset=104
    local.get 2
    i32.load
    i32.load offset=8
    local.set 4
    local.get 1
    local.get 1
    i64.load offset=104 align=4
    i64.store offset=40
    local.get 2
    i32.const 1
    local.get 3
    i32.const 0
    i32.ne
    local.get 1
    i32.const 40
    i32.add
    local.get 4
    call_indirect (type 6)
    local.get 0
    i32.load8_u offset=100
    if  ;; label = @1
      local.get 0
      i32.load offset=96
      local.set 3
      local.get 1
      i32.const 15
      i32.store offset=100
      local.get 1
      i32.const 60070
      i32.store offset=96
      local.get 2
      i32.load
      i32.load offset=8
      local.set 4
      local.get 1
      local.get 1
      i64.load offset=96 align=4
      i64.store offset=32
      local.get 2
      i32.const 1
      local.get 3
      i32.const 2
      i32.eq
      local.get 1
      i32.const 32
      i32.add
      local.get 4
      call_indirect (type 6)
    end
    local.get 0
    i32.load8_u offset=84
    local.set 3
    local.get 1
    i32.const 8
    i32.store offset=108
    local.get 1
    i32.const 39233
    i32.store offset=104
    local.get 2
    i32.load
    i32.load offset=8
    local.set 4
    local.get 1
    local.get 1
    i64.load offset=104 align=4
    i64.store offset=24
    local.get 2
    i32.const 1
    local.get 3
    i32.const 0
    i32.ne
    local.get 1
    i32.const 24
    i32.add
    local.get 4
    call_indirect (type 6)
    local.get 0
    i32.load8_u offset=84
    if  ;; label = @1
      local.get 0
      i32.load offset=80
      local.set 3
      local.get 1
      i32.const 9
      i32.store offset=92
      local.get 1
      i32.const 60095
      i32.store offset=88
      local.get 2
      i32.load
      i32.load offset=8
      local.set 4
      local.get 1
      local.get 1
      i64.load offset=88 align=4
      i64.store offset=16
      local.get 2
      i32.const 1
      local.get 3
      i32.const 3
      i32.eq
      local.get 1
      i32.const 16
      i32.add
      local.get 4
      call_indirect (type 6)
    end
    local.get 0
    i32.load offset=144
    local.tee 3
    if (result i32)  ;; label = @1
      i32.const 3
      i32.const 1
      i32.const 2
      local.get 3
      i32.const 1
      i32.eq
      select
      local.get 0
      i32.load8_u offset=116
      select
    else
      i32.const 0
    end
    local.set 3
    local.get 1
    i32.const 12
    i32.store offset=84
    local.get 1
    i32.const 62747
    i32.store offset=80
    local.get 2
    i32.load
    i32.load offset=8
    local.set 4
    local.get 1
    local.get 1
    i64.load offset=80 align=4
    i64.store offset=8
    local.get 2
    i32.const 2
    local.get 3
    local.get 1
    i32.const 8
    i32.add
    local.get 4
    call_indirect (type 6)
    local.get 0
    i32.load offset=148
    call $fn_2205
    local.set 0
    local.get 1
    i32.const 15
    i32.store offset=108
    local.get 1
    i32.const 49982
    i32.store offset=104
    local.get 2
    i32.load
    i32.load offset=8
    local.set 3
    local.get 1
    local.get 1
    i64.load offset=104 align=4
    i64.store
    local.get 2
    i32.const 32
    local.get 0
    local.get 1
    local.get 3
    call_indirect (type 6)
    local.get 1
    i32.const 112
    i32.add
    global.set 0)
  ;; Function 13015
  ;; Public source: skgpu::ganesh::QuadPerEdgeAA::QuadPerEdgeAAGeometryProcessor::name() const | src/gpu/ganesh/ops/QuadPerEdgeAA.cpp | match: exact
  ;; Initial table slot: 7374
  (func $fn_13015 (type 1) (param i32) (result i32)
    i32.const 38733)
  ;; Function 13016
  ;; Initial table slot: 7373
  (func $fn_13016 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.const 1839572
    i32.store
    local.get 0
    i32.const 168
    i32.add
    local.tee 1
    i32.load8_u offset=80
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load
      call_indirect (type 1)
      drop
    end
    local.get 1
    i32.const 0
    i32.store8 offset=80
    block  ;; label = @1
      local.get 0
      i32.load offset=148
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
    call $fn_676)
  ;; Function 13017
  ;; Public source: portable::mul_imm_int(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 596
  (func $fn_13017 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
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
    i32x4.mul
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
  ;; Function 13018
  ;; Initial table slot: 7372
  (func $fn_13018 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 1839572
    i32.store
    local.get 0
    i32.const 168
    i32.add
    local.tee 1
    i32.load8_u offset=80
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load
      call_indirect (type 1)
      drop
    end
    local.get 1
    i32.const 0
    i32.store8 offset=80
    block  ;; label = @1
      local.get 0
      i32.load offset=148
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
  ;; Function 13019
  ;; Public source: skgpu::ganesh::QuadPerEdgeAA::(anonymous namespace)::write_2d_uv(skgpu::VertexWriter*, skgpu::ganesh::QuadPerEdgeAA::VertexSpec const&, GrQuad const*, GrQuad const*, float const*, SkRGBA4f<(SkAlphaType)2> const&, SkRect const&, SkRect const&) | src/gpu/ganesh/ops/QuadPerEdgeAA.cpp | match: exact
  ;; Initial table slot: 7369
  (func $fn_13019 (type 18) (param i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 2
    i32.load
    local.set 1
    local.get 0
    local.get 0
    i32.load
    local.tee 4
    i32.const 4
    i32.add
    i32.store
    local.get 4
    local.get 1
    i32.store align=1
    local.get 2
    i32.load offset=16
    local.set 1
    local.get 0
    local.get 0
    i32.load
    local.tee 4
    i32.const 4
    i32.add
    i32.store
    local.get 4
    local.get 1
    i32.store align=1
    local.get 3
    i32.load
    local.set 1
    local.get 0
    local.get 0
    i32.load
    local.tee 4
    i32.const 4
    i32.add
    i32.store
    local.get 4
    local.get 1
    i32.store align=1
    local.get 3
    i32.load offset=16
    local.set 1
    local.get 0
    local.get 0
    i32.load
    local.tee 4
    i32.const 4
    i32.add
    i32.store
    local.get 4
    local.get 1
    i32.store align=1
    local.get 2
    i32.load offset=4
    local.set 1
    local.get 0
    local.get 0
    i32.load
    local.tee 4
    i32.const 4
    i32.add
    i32.store
    local.get 4
    local.get 1
    i32.store align=1
    local.get 2
    i32.load offset=20
    local.set 1
    local.get 0
    local.get 0
    i32.load
    local.tee 4
    i32.const 4
    i32.add
    i32.store
    local.get 4
    local.get 1
    i32.store align=1
    local.get 3
    i32.load offset=4
    local.set 1
    local.get 0
    local.get 0
    i32.load
    local.tee 4
    i32.const 4
    i32.add
    i32.store
    local.get 4
    local.get 1
    i32.store align=1
    local.get 3
    i32.load offset=20
    local.set 1
    local.get 0
    local.get 0
    i32.load
    local.tee 4
    i32.const 4
    i32.add
    i32.store
    local.get 4
    local.get 1
    i32.store align=1
    local.get 2
    i32.load offset=8
    local.set 1
    local.get 0
    local.get 0
    i32.load
    local.tee 4
    i32.const 4
    i32.add
    i32.store
    local.get 4
    local.get 1
    i32.store align=1
    local.get 2
    i32.load offset=24
    local.set 1
    local.get 0
    local.get 0
    i32.load
    local.tee 4
    i32.const 4
    i32.add
    i32.store
    local.get 4
    local.get 1
    i32.store align=1
    local.get 3
    i32.load offset=8
    local.set 1
    local.get 0
    local.get 0
    i32.load
    local.tee 4
    i32.const 4
    i32.add
    i32.store
    local.get 4
    local.get 1
    i32.store align=1
    local.get 3
    i32.load offset=24
    local.set 1
    local.get 0
    local.get 0
    i32.load
    local.tee 4
    i32.const 4
    i32.add
    i32.store
    local.get 4
    local.get 1
    i32.store align=1
    local.get 2
    i32.load offset=12
    local.set 1
    local.get 0
    local.get 0
    i32.load
    local.tee 4
    i32.const 4
    i32.add
    i32.store
    local.get 4
    local.get 1
    i32.store align=1
    local.get 2
    i32.load offset=28
    local.set 1
    local.get 0
    local.get 0
    i32.load
    local.tee 2
    i32.const 4
    i32.add
    i32.store
    local.get 2
    local.get 1
    i32.store align=1
    local.get 3
    i32.load offset=12
    local.set 1
    local.get 0
    local.get 0
    i32.load
    local.tee 2
    i32.const 4
    i32.add
    i32.store
    local.get 2
    local.get 1
    i32.store align=1
    local.get 3
    i32.load offset=28
    local.set 1
    local.get 0
    local.get 0
    i32.load
    local.tee 0
    i32.const 4
    i32.add
    i32.store
    local.get 0
    local.get 1
    i32.store align=1)
  ;; Function 13020
  ;; Public source: skgpu::ganesh::QuadPerEdgeAA::(anonymous namespace)::write_2d_uv_strict(skgpu::VertexWriter*, skgpu::ganesh::QuadPerEdgeAA::VertexSpec const&, GrQuad const*, GrQuad const*, float const*, SkRGBA4f<(SkAlphaType)2> const&, SkRect const&, SkRect const&) | src/gpu/ganesh/ops/QuadPerEdgeAA.cpp | match: exact
  ;; Initial table slot: 7368
  (func $fn_13020 (type 18) (param i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 2
    i32.load
    local.set 1
    local.get 0
    local.get 0
    i32.load
    local.tee 4
    i32.const 4
    i32.add
    i32.store
    local.get 4
    local.get 1
    i32.store align=1
    local.get 2
    i32.load offset=16
    local.set 1
    local.get 0
    local.get 0
    i32.load
    local.tee 4
    i32.const 4
    i32.add
    i32.store
    local.get 4
    local.get 1
    i32.store align=1
    local.get 3
    i32.load
    local.set 1
    local.get 0
    local.get 0
    i32.load
    local.tee 4
    i32.const 4
    i32.add
    i32.store
    local.get 4
    local.get 1
    i32.store align=1
    local.get 3
    i32.load offset=16
    local.set 1
    local.get 0
    local.get 0
    i32.load
    local.tee 4
    i32.const 4
    i32.add
    i32.store
    local.get 4
    local.get 1
    i32.store align=1
    local.get 0
    local.get 0
    i32.load
    local.tee 1
    i32.const 16
    i32.add
    i32.store
    local.get 1
    local.get 7
    v128.load align=1
    v128.store align=1
    local.get 2
    i32.load offset=4
    local.set 1
    local.get 0
    local.get 0
    i32.load
    local.tee 4
    i32.const 4
    i32.add
    i32.store
    local.get 4
    local.get 1
    i32.store align=1
    local.get 2
    i32.load offset=20
    local.set 1
    local.get 0
    local.get 0
    i32.load
    local.tee 4
    i32.const 4
    i32.add
    i32.store
    local.get 4
    local.get 1
    i32.store align=1
    local.get 3
    i32.load offset=4
    local.set 1
    local.get 0
    local.get 0
    i32.load
    local.tee 4
    i32.const 4
    i32.add
    i32.store
    local.get 4
    local.get 1
    i32.store align=1
    local.get 3
    i32.load offset=20
    local.set 1
    local.get 0
    local.get 0
    i32.load
    local.tee 4
    i32.const 4
    i32.add
    i32.store
    local.get 4
    local.get 1
    i32.store align=1
    local.get 0
    local.get 0
    i32.load
    local.tee 1
    i32.const 16
    i32.add
    i32.store
    local.get 1
    local.get 7
    v128.load align=1
    v128.store align=1
    local.get 2
    i32.load offset=8
    local.set 1
    local.get 0
    local.get 0
    i32.load
    local.tee 4
    i32.const 4
    i32.add
    i32.store
    local.get 4
    local.get 1
    i32.store align=1
    local.get 2
    i32.load offset=24
    local.set 1
    local.get 0
    local.get 0
    i32.load
    local.tee 4
    i32.const 4
    i32.add
    i32.store
    local.get 4
    local.get 1
    i32.store align=1
    local.get 3
    i32.load offset=8
    local.set 1
    local.get 0
    local.get 0
    i32.load
    local.tee 4
    i32.const 4
    i32.add
    i32.store
    local.get 4
    local.get 1
    i32.store align=1
    local.get 3
    i32.load offset=24
    local.set 1
    local.get 0
    local.get 0
    i32.load
    local.tee 4
    i32.const 4
    i32.add
    i32.store
    local.get 4
    local.get 1
    i32.store align=1
    local.get 0
    local.get 0
    i32.load
    local.tee 1
    i32.const 16
    i32.add
    i32.store
    local.get 1
    local.get 7
    v128.load align=1
    v128.store align=1
    local.get 2
    i32.load offset=12
    local.set 1
    local.get 0
    local.get 0
    i32.load
    local.tee 4
    i32.const 4
    i32.add
    i32.store
    local.get 4
    local.get 1
    i32.store align=1
    local.get 2
    i32.load offset=28
    local.set 1
    local.get 0
    local.get 0
    i32.load
    local.tee 2
    i32.const 4
    i32.add
    i32.store
    local.get 2
    local.get 1
    i32.store align=1
    local.get 3
    i32.load offset=12
    local.set 1
    local.get 0
    local.get 0
    i32.load
    local.tee 2
    i32.const 4
    i32.add
    i32.store
    local.get 2
    local.get 1
    i32.store align=1
    local.get 3
    i32.load offset=28
    local.set 1
    local.get 0
    local.get 0
    i32.load
    local.tee 2
    i32.const 4
    i32.add
    i32.store
    local.get 2
    local.get 1
    i32.store align=1
    local.get 0
    local.get 0
    i32.load
    local.tee 0
    i32.const 16
    i32.add
    i32.store
    local.get 0
    local.get 7
    v128.load align=1
    v128.store align=1)
  ;; Function 13021
  ;; Public source: portable::mul_4_floats(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 595
  (func $fn_13021 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load offset=64
    local.get 12
    v128.load
    f32x4.mul
    v128.store
    local.get 12
    local.get 12
    v128.load offset=80
    local.get 12
    v128.load offset=16
    f32x4.mul
    v128.store offset=16
    local.get 12
    local.get 12
    v128.load offset=96
    local.get 12
    v128.load offset=32
    f32x4.mul
    v128.store offset=32
    local.get 12
    local.get 12
    v128.load offset=112
    local.get 12
    v128.load offset=48
    f32x4.mul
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
  ;; Function 13022
  ;; Public source: skgpu::ganesh::QuadPerEdgeAA::(anonymous namespace)::write_2d_cov_uv(skgpu::VertexWriter*, skgpu::ganesh::QuadPerEdgeAA::VertexSpec const&, GrQuad const*, GrQuad const*, float const*, SkRGBA4f<(SkAlphaType)2> const&, SkRect const&, SkRect const&) | src/gpu/ganesh/ops/QuadPerEdgeAA.cpp | match: exact
  ;; Initial table slot: 7367
  (func $fn_13022 (type 18) (param i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 2
    i32.load
    local.set 1
    local.get 0
    local.get 0
    i32.load
    local.tee 5
    i32.const 4
    i32.add
    i32.store
    local.get 5
    local.get 1
    i32.store align=1
    local.get 2
    i32.load offset=16
    local.set 1
    local.get 0
    local.get 0
    i32.load
    local.tee 5
    i32.const 4
    i32.add
    i32.store
    local.get 5
    local.get 1
    i32.store align=1
    local.get 0
    local.get 0
    i32.load
    local.tee 1
    i32.const 4
    i32.add
    i32.store
    local.get 1
    local.get 4
    i32.load
    i32.store align=1
    local.get 3
    i32.load
    local.set 1
    local.get 0
    local.get 0
    i32.load
    local.tee 5
    i32.const 4
    i32.add
    i32.store
    local.get 5
    local.get 1
    i32.store align=1
    local.get 3
    i32.load offset=16
    local.set 1
    local.get 0
    local.get 0
    i32.load
    local.tee 5
    i32.const 4
    i32.add
    i32.store
    local.get 5
    local.get 1
    i32.store align=1
    local.get 2
    i32.load offset=4
    local.set 1
    local.get 0
    local.get 0
    i32.load
    local.tee 5
    i32.const 4
    i32.add
    i32.store
    local.get 5
    local.get 1
    i32.store align=1
    local.get 2
    i32.load offset=20
    local.set 1
    local.get 0
    local.get 0
    i32.load
    local.tee 5
    i32.const 4
    i32.add
    i32.store
    local.get 5
    local.get 1
    i32.store align=1
    local.get 0
    local.get 0
    i32.load
    local.tee 1
    i32.const 4
    i32.add
    i32.store
    local.get 1
    local.get 4
    i32.load offset=4
    i32.store align=1
    local.get 3
    i32.load offset=4
    local.set 1
    local.get 0
    local.get 0
    i32.load
    local.tee 5
    i32.const 4
    i32.add
    i32.store
    local.get 5
    local.get 1
    i32.store align=1
    local.get 3
    i32.load offset=20
    local.set 1
    local.get 0
    local.get 0
    i32.load
    local.tee 5
    i32.const 4
    i32.add
    i32.store
    local.get 5
    local.get 1
    i32.store align=1
    local.get 2
    i32.load offset=8
    local.set 1
    local.get 0
    local.get 0
    i32.load
    local.tee 5
    i32.const 4
    i32.add
    i32.store
    local.get 5
    local.get 1
    i32.store align=1
    local.get 2
    i32.load offset=24
    local.set 1
    local.get 0
    local.get 0
    i32.load
    local.tee 5
    i32.const 4
    i32.add
    i32.store
    local.get 5
    local.get 1
    i32.store align=1
    local.get 0
    local.get 0
    i32.load
    local.tee 1
    i32.const 4
    i32.add
    i32.store
    local.get 1
    local.get 4
    i32.load offset=8
    i32.store align=1
    local.get 3
    i32.load offset=8
    local.set 1
    local.get 0
    local.get 0
    i32.load
    local.tee 5
    i32.const 4
    i32.add
    i32.store
    local.get 5
    local.get 1
    i32.store align=1
    local.get 3
    i32.load offset=24
    local.set 1
    local.get 0
    local.get 0
    i32.load
    local.tee 5
    i32.const 4
    i32.add
    i32.store
    local.get 5
    local.get 1
    i32.store align=1
    local.get 2
    i32.load offset=12
    local.set 1
    local.get 0
    local.get 0
    i32.load
    local.tee 5
    i32.const 4
    i32.add
    i32.store
    local.get 5
    local.get 1
    i32.store align=1
    local.get 2
    i32.load offset=28
    local.set 1
    local.get 0
    local.get 0
    i32.load
    local.tee 2
    i32.const 4
    i32.add
    i32.store
    local.get 2
    local.get 1
    i32.store align=1
    local.get 0
    local.get 0
    i32.load
    local.tee 1
    i32.const 4
    i32.add
    i32.store
    local.get 1
    local.get 4
    i32.load offset=12
    i32.store align=1
    local.get 3
    i32.load offset=12
    local.set 1
    local.get 0
    local.get 0
    i32.load
    local.tee 2
    i32.const 4
    i32.add
    i32.store
    local.get 2
    local.get 1
    i32.store align=1
    local.get 3
    i32.load offset=28
    local.set 1
    local.get 0
    local.get 0
    i32.load
    local.tee 0
    i32.const 4
    i32.add
    i32.store
    local.get 0
    local.get 1
    i32.store align=1)
  ;; Function 13023
  ;; Public source: skgpu::ganesh::QuadPerEdgeAA::(anonymous namespace)::write_2d_cov_uv_strict(skgpu::VertexWriter*, skgpu::ganesh::QuadPerEdgeAA::VertexSpec const&, GrQuad const*, GrQuad const*, float const*, SkRGBA4f<(SkAlphaType)2> const&, SkRect const&, SkRect const&) | src/gpu/ganesh/ops/QuadPerEdgeAA.cpp | match: exact
  ;; Initial table slot: 7366
  (func $fn_13023 (type 18) (param i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 2
    i32.load
    local.set 1
    local.get 0
    local.get 0
    i32.load
    local.tee 5
    i32.const 4
    i32.add
    i32.store
    local.get 5
    local.get 1
    i32.store align=1
    local.get 2
    i32.load offset=16
    local.set 1
    local.get 0
    local.get 0
    i32.load
    local.tee 5
    i32.const 4
    i32.add
    i32.store
    local.get 5
    local.get 1
    i32.store align=1
    local.get 0
    local.get 0
    i32.load
    local.tee 1
    i32.const 4
    i32.add
    i32.store
    local.get 1
    local.get 4
    i32.load
    i32.store align=1
    local.get 3
    i32.load
    local.set 1
    local.get 0
    local.get 0
    i32.load
    local.tee 5
    i32.const 4
    i32.add
    i32.store
    local.get 5
    local.get 1
    i32.store align=1
    local.get 3
    i32.load offset=16
    local.set 1
    local.get 0
    local.get 0
    i32.load
    local.tee 5
    i32.const 4
    i32.add
    i32.store
    local.get 5
    local.get 1
    i32.store align=1
    local.get 0
    local.get 0
    i32.load
    local.tee 1
    i32.const 16
    i32.add
    i32.store
    local.get 1
    local.get 7
    v128.load align=1
    v128.store align=1
    local.get 2
    i32.load offset=4
    local.set 1
    local.get 0
    local.get 0
    i32.load
    local.tee 5
    i32.const 4
    i32.add
    i32.store
    local.get 5
    local.get 1
    i32.store align=1
    local.get 2
    i32.load offset=20
    local.set 1
    local.get 0
    local.get 0
    i32.load
    local.tee 5
    i32.const 4
    i32.add
    i32.store
    local.get 5
    local.get 1
    i32.store align=1
    local.get 0
    local.get 0
    i32.load
    local.tee 1
    i32.const 4
    i32.add
    i32.store
    local.get 1
    local.get 4
    i32.load offset=4
    i32.store align=1
    local.get 3
    i32.load offset=4
    local.set 1
    local.get 0
    local.get 0
    i32.load
    local.tee 5
    i32.const 4
    i32.add
    i32.store
    local.get 5
    local.get 1
    i32.store align=1
    local.get 3
    i32.load offset=20
    local.set 1
    local.get 0
    local.get 0
    i32.load
    local.tee 5
    i32.const 4
    i32.add
    i32.store
    local.get 5
    local.get 1
    i32.store align=1
    local.get 0
    local.get 0
    i32.load
    local.tee 1
    i32.const 16
    i32.add
    i32.store
    local.get 1
    local.get 7
    v128.load align=1
    v128.store align=1
    local.get 2
    i32.load offset=8
    local.set 1
    local.get 0
    local.get 0
    i32.load
    local.tee 5
    i32.const 4
    i32.add
    i32.store
    local.get 5
    local.get 1
    i32.store align=1
    local.get 2
    i32.load offset=24
    local.set 1
    local.get 0
    local.get 0
    i32.load
    local.tee 5
    i32.const 4
    i32.add
    i32.store
    local.get 5
    local.get 1
    i32.store align=1
    local.get 0
    local.get 0
    i32.load
    local.tee 1
    i32.const 4
    i32.add
    i32.store
    local.get 1
    local.get 4
    i32.load offset=8
    i32.store align=1
    local.get 3
    i32.load offset=8
    local.set 1
    local.get 0
    local.get 0
    i32.load
    local.tee 5
    i32.const 4
    i32.add
    i32.store
    local.get 5
    local.get 1
    i32.store align=1
    local.get 3
    i32.load offset=24
    local.set 1
    local.get 0
    local.get 0
    i32.load
    local.tee 5
    i32.const 4
    i32.add
    i32.store
    local.get 5
    local.get 1
    i32.store align=1
    local.get 0
    local.get 0
    i32.load
    local.tee 1
    i32.const 16
    i32.add
    i32.store
    local.get 1
    local.get 7
    v128.load align=1
    v128.store align=1
    local.get 2
    i32.load offset=12
    local.set 1
    local.get 0
    local.get 0
    i32.load
    local.tee 5
    i32.const 4
    i32.add
    i32.store
    local.get 5
    local.get 1
    i32.store align=1
    local.get 2
    i32.load offset=28
    local.set 1
    local.get 0
    local.get 0
    i32.load
    local.tee 2
    i32.const 4
    i32.add
    i32.store
    local.get 2
    local.get 1
    i32.store align=1
    local.get 0
    local.get 0
    i32.load
    local.tee 1
    i32.const 4
    i32.add
    i32.store
    local.get 1
    local.get 4
    i32.load offset=12
    i32.store align=1
    local.get 3
    i32.load offset=12
    local.set 1
    local.get 0
    local.get 0
    i32.load
    local.tee 2
    i32.const 4
    i32.add
    i32.store
    local.get 2
    local.get 1
    i32.store align=1
    local.get 3
    i32.load offset=28
    local.set 1
    local.get 0
    local.get 0
    i32.load
    local.tee 2
    i32.const 4
    i32.add
    i32.store
    local.get 2
    local.get 1
    i32.store align=1
    local.get 0
    local.get 0
    i32.load
    local.tee 0
    i32.const 16
    i32.add
    i32.store
    local.get 0
    local.get 7
    v128.load align=1
    v128.store align=1)
  ;; Function 13024
  ;; Public source: skgpu::ganesh::QuadPerEdgeAA::(anonymous namespace)::write_2d_color_uv(skgpu::VertexWriter*, skgpu::ganesh::QuadPerEdgeAA::VertexSpec const&, GrQuad const*, GrQuad const*, float const*, SkRGBA4f<(SkAlphaType)2> const&, SkRect const&, SkRect const&) | src/gpu/ganesh/ops/QuadPerEdgeAA.cpp | match: exact
  ;; Initial table slot: 7365
  (func $fn_13024 (type 18) (param i32 i32 i32 i32 i32 i32 i32 i32)
    (local f32 f32 f32 f32 f32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    local.get 1
    i32.load16_u
    local.set 1
    local.get 2
    i32.load
    local.set 7
    local.get 0
    local.get 0
    i32.load
    local.tee 13
    i32.const 4
    i32.add
    i32.store
    local.get 13
    local.get 7
    i32.store align=1
    local.get 2
    i32.load offset=16
    local.set 7
    local.get 0
    local.get 0
    i32.load
    local.tee 13
    i32.const 4
    i32.add
    i32.store
    local.get 13
    local.get 7
    i32.store align=1
    local.get 4
    f32.load
    local.tee 8
    local.get 5
    f32.load
    f32.mul
    local.set 9
    block  ;; label = @1
      local.get 1
      i32.const 384
      i32.and
      i32.const 256
      i32.ne
      if  ;; label = @2
        local.get 6
        local.get 9
        f32.store
        local.get 6
        local.get 8
        local.get 5
        f32.load offset=4
        f32.mul
        f32.store offset=4
        local.get 6
        local.get 8
        local.get 5
        f32.load offset=8
        f32.mul
        f32.store offset=8
        local.get 6
        local.get 8
        local.get 5
        f32.load offset=12
        f32.mul
        f32.store offset=12
        local.get 6
        call $fn_449
        local.set 1
        local.get 0
        local.get 0
        i32.load
        local.tee 7
        i32.const 4
        i32.add
        i32.store
        local.get 7
        local.get 1
        i32.store align=1
        local.get 3
        i32.load
        local.set 1
        local.get 0
        local.get 0
        i32.load
        local.tee 7
        i32.const 4
        i32.add
        i32.store
        local.get 7
        local.get 1
        i32.store align=1
        local.get 3
        i32.load offset=16
        local.set 1
        local.get 0
        local.get 0
        i32.load
        local.tee 7
        i32.const 4
        i32.add
        i32.store
        local.get 7
        local.get 1
        i32.store align=1
        local.get 2
        i32.load offset=4
        local.set 1
        local.get 0
        local.get 0
        i32.load
        local.tee 7
        i32.const 4
        i32.add
        i32.store
        local.get 7
        local.get 1
        i32.store align=1
        local.get 2
        i32.load offset=20
        local.set 1
        local.get 0
        local.get 0
        i32.load
        local.tee 7
        i32.const 4
        i32.add
        i32.store
        local.get 7
        local.get 1
        i32.store align=1
        local.get 6
        local.get 4
        v128.load32_splat offset=4
        local.get 5
        v128.load align=4
        f32x4.mul
        v128.store
        local.get 6
        call $fn_449
        local.set 1
        local.get 0
        local.get 0
        i32.load
        local.tee 7
        i32.const 4
        i32.add
        i32.store
        local.get 7
        local.get 1
        i32.store align=1
        local.get 3
        i32.load offset=4
        local.set 1
        local.get 0
        local.get 0
        i32.load
        local.tee 7
        i32.const 4
        i32.add
        i32.store
        local.get 7
        local.get 1
        i32.store align=1
        local.get 3
        i32.load offset=20
        local.set 1
        local.get 0
        local.get 0
        i32.load
        local.tee 7
        i32.const 4
        i32.add
        i32.store
        local.get 7
        local.get 1
        i32.store align=1
        local.get 2
        i32.load offset=8
        local.set 1
        local.get 0
        local.get 0
        i32.load
        local.tee 7
        i32.const 4
        i32.add
        i32.store
        local.get 7
        local.get 1
        i32.store align=1
        local.get 2
        i32.load offset=24
        local.set 1
        local.get 0
        local.get 0
        i32.load
        local.tee 7
        i32.const 4
        i32.add
        i32.store
        local.get 7
        local.get 1
        i32.store align=1
        local.get 6
        local.get 4
        v128.load32_splat offset=8
        local.get 5
        v128.load align=4
        f32x4.mul
        v128.store
        local.get 6
        call $fn_449
        local.set 1
        local.get 0
        local.get 0
        i32.load
        local.tee 7
        i32.const 4
        i32.add
        i32.store
        local.get 7
        local.get 1
        i32.store align=1
        local.get 3
        i32.load offset=8
        local.set 1
        local.get 0
        local.get 0
        i32.load
        local.tee 7
        i32.const 4
        i32.add
        i32.store
        local.get 7
        local.get 1
        i32.store align=1
        local.get 3
        i32.load offset=24
        local.set 1
        local.get 0
        local.get 0
        i32.load
        local.tee 7
        i32.const 4
        i32.add
        i32.store
        local.get 7
        local.get 1
        i32.store align=1
        local.get 2
        i32.load offset=12
        local.set 1
        local.get 0
        local.get 0
        i32.load
        local.tee 7
        i32.const 4
        i32.add
        i32.store
        local.get 7
        local.get 1
        i32.store align=1
        local.get 2
        i32.load offset=28
        local.set 1
        local.get 0
        local.get 0
        i32.load
        local.tee 2
        i32.const 4
        i32.add
        i32.store
        local.get 2
        local.get 1
        i32.store align=1
        local.get 6
        local.get 4
        v128.load32_splat offset=12
        local.get 5
        v128.load align=4
        f32x4.mul
        v128.store
        local.get 6
        call $fn_449
        local.set 1
        local.get 0
        local.get 0
        i32.load
        local.tee 2
        i32.const 4
        i32.add
        i32.store
        local.get 2
        local.get 1
        i32.store align=1
        br 1 (;@1;)
      end
      local.get 5
      f32.load offset=12
      local.set 10
      local.get 5
      f32.load offset=8
      local.set 11
      local.get 5
      f32.load offset=4
      local.set 12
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
      local.get 0
      local.get 0
      i32.load
      local.tee 1
      i32.const 4
      i32.add
      i32.store
      local.get 1
      local.get 8
      local.get 12
      f32.mul
      f32.store align=1
      local.get 0
      local.get 0
      i32.load
      local.tee 1
      i32.const 4
      i32.add
      i32.store
      local.get 1
      local.get 8
      local.get 11
      f32.mul
      f32.store align=1
      local.get 0
      local.get 0
      i32.load
      local.tee 1
      i32.const 4
      i32.add
      i32.store
      local.get 1
      local.get 8
      local.get 10
      f32.mul
      f32.store align=1
      local.get 3
      i32.load
      local.set 1
      local.get 0
      local.get 0
      i32.load
      local.tee 7
      i32.const 4
      i32.add
      i32.store
      local.get 7
      local.get 1
      i32.store align=1
      local.get 3
      i32.load offset=16
      local.set 1
      local.get 0
      local.get 0
      i32.load
      local.tee 7
      i32.const 4
      i32.add
      i32.store
      local.get 7
      local.get 1
      i32.store align=1
      local.get 2
      i32.load offset=4
      local.set 1
      local.get 0
      local.get 0
      i32.load
      local.tee 7
      i32.const 4
      i32.add
      i32.store
      local.get 7
      local.get 1
      i32.store align=1
      local.get 2
      i32.load offset=20
      local.set 1
      local.get 0
      local.get 0
      i32.load
      local.tee 7
      i32.const 4
      i32.add
      i32.store
      local.get 7
      local.get 1
      i32.store align=1
      local.get 5
      f32.load offset=12
      local.set 9
      local.get 5
      f32.load offset=8
      local.set 10
      local.get 5
      f32.load offset=4
      local.set 11
      local.get 5
      f32.load
      local.set 12
      local.get 4
      f32.load offset=4
      local.set 8
      local.get 0
      local.get 0
      i32.load
      local.tee 1
      i32.const 4
      i32.add
      i32.store
      local.get 1
      local.get 8
      local.get 12
      f32.mul
      f32.store align=1
      local.get 0
      local.get 0
      i32.load
      local.tee 1
      i32.const 4
      i32.add
      i32.store
      local.get 1
      local.get 8
      local.get 11
      f32.mul
      f32.store align=1
      local.get 0
      local.get 0
      i32.load
      local.tee 1
      i32.const 4
      i32.add
      i32.store
      local.get 1
      local.get 8
      local.get 10
      f32.mul
      f32.store align=1
      local.get 0
      local.get 0
      i32.load
      local.tee 1
      i32.const 4
      i32.add
      i32.store
      local.get 1
      local.get 8
      local.get 9
      f32.mul
      f32.store align=1
      local.get 3
      i32.load offset=4
      local.set 1
      local.get 0
      local.get 0
      i32.load
      local.tee 7
      i32.const 4
      i32.add
      i32.store
      local.get 7
      local.get 1
      i32.store align=1
      local.get 3
      i32.load offset=20
      local.set 1
      local.get 0
      local.get 0
      i32.load
      local.tee 7
      i32.const 4
      i32.add
      i32.store
      local.get 7
      local.get 1
      i32.store align=1
      local.get 2
      i32.load offset=8
      local.set 1
      local.get 0
      local.get 0
      i32.load
      local.tee 7
      i32.const 4
      i32.add
      i32.store
      local.get 7
      local.get 1
      i32.store align=1
      local.get 2
      i32.load offset=24
      local.set 1
      local.get 0
      local.get 0
      i32.load
      local.tee 7
      i32.const 4
      i32.add
      i32.store
      local.get 7
      local.get 1
      i32.store align=1
      local.get 5
      f32.load offset=12
      local.set 9
      local.get 5
      f32.load offset=8
      local.set 10
      local.get 5
      f32.load offset=4
      local.set 11
      local.get 5
      f32.load
      local.set 12
      local.get 4
      f32.load offset=8
      local.set 8
      local.get 0
      local.get 0
      i32.load
      local.tee 1
      i32.const 4
      i32.add
      i32.store
      local.get 1
      local.get 8
      local.get 12
      f32.mul
      f32.store align=1
      local.get 0
      local.get 0
      i32.load
      local.tee 1
      i32.const 4
      i32.add
      i32.store
      local.get 1
      local.get 8
      local.get 11
      f32.mul
      f32.store align=1
      local.get 0
      local.get 0
      i32.load
      local.tee 1
      i32.const 4
      i32.add
      i32.store
      local.get 1
      local.get 8
      local.get 10
      f32.mul
      f32.store align=1
      local.get 0
      local.get 0
      i32.load
      local.tee 1
      i32.const 4
      i32.add
      i32.store
      local.get 1
      local.get 8
      local.get 9
      f32.mul
      f32.store align=1
      local.get 3
      i32.load offset=8
      local.set 1
      local.get 0
      local.get 0
      i32.load
      local.tee 7
      i32.const 4
      i32.add
      i32.store
      local.get 7
      local.get 1
      i32.store align=1
      local.get 3
      i32.load offset=24
      local.set 1
      local.get 0
      local.get 0
      i32.load
      local.tee 7
      i32.const 4
      i32.add
      i32.store
      local.get 7
      local.get 1
      i32.store align=1
      local.get 2
      i32.load offset=12
      local.set 1
      local.get 0
      local.get 0
      i32.load
      local.tee 7
      i32.const 4
      i32.add
      i32.store
      local.get 7
      local.get 1
      i32.store align=1
      local.get 2
      i32.load offset=28
      local.set 1
      local.get 0
      local.get 0
      i32.load
      local.tee 2
      i32.const 4
      i32.add
      i32.store
      local.get 2
      local.get 1
      i32.store align=1
      local.get 5
      f32.load offset=12
      local.set 9
      local.get 5
      f32.load offset=8
      local.set 10
      local.get 5
      f32.load offset=4
      local.set 11
      local.get 5
      f32.load
      local.set 12
      local.get 4
      f32.load offset=12
      local.set 8
      local.get 0
      local.get 0
      i32.load
      local.tee 1
      i32.const 4
      i32.add
      i32.store
      local.get 1
      local.get 8
      local.get 12
      f32.mul
      f32.store align=1
      local.get 0
      local.get 0
      i32.load
      local.tee 1
      i32.const 4
      i32.add
      i32.store
      local.get 1
      local.get 8
      local.get 11
      f32.mul
      f32.store align=1
      local.get 0
      local.get 0
      i32.load
      local.tee 1
      i32.const 4
      i32.add
      i32.store
      local.get 1
      local.get 8
      local.get 10
      f32.mul
      f32.store align=1
      local.get 0
      local.get 0
      i32.load
      local.tee 1
      i32.const 4
      i32.add
      i32.store
      local.get 1
      local.get 8
      local.get 9
      f32.mul
      f32.store align=1
    end
    local.get 3
    i32.load offset=12
    local.set 1
    local.get 0
    local.get 0
    i32.load
    local.tee 2
    i32.const 4
    i32.add
    i32.store
    local.get 2
    local.get 1
    i32.store align=1
    local.get 3
    i32.load offset=28
    local.set 1
    local.get 0
    local.get 0
    i32.load
    local.tee 0
    i32.const 4
    i32.add
    i32.store
    local.get 0
    local.get 1
    i32.store align=1
    local.get 6
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 13025
  ;; Public source: skgpu::ganesh::QuadPerEdgeAA::(anonymous namespace)::write_2d_color_uv_strict(skgpu::VertexWriter*, skgpu::ganesh::QuadPerEdgeAA::VertexSpec const&, GrQuad const*, GrQuad const*, float const*, SkRGBA4f<(SkAlphaType)2> const&, SkRect const&, SkRect const&) | src/gpu/ganesh/ops/QuadPerEdgeAA.cpp | match: exact
  ;; Initial table slot: 7364
  (func $fn_13025 (type 18) (param i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 f32 f32 f32 f32 f32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    local.get 1
    i32.load16_u
    local.set 1
    local.get 2
    i32.load
    local.set 8
    local.get 0
    local.get 0
    i32.load
    local.tee 9
    i32.const 4
    i32.add
    i32.store
    local.get 9
    local.get 8
    i32.store align=1
    local.get 2
    i32.load offset=16
    local.set 8
    local.get 0
    local.get 0
    i32.load
    local.tee 9
    i32.const 4
    i32.add
    i32.store
    local.get 9
    local.get 8
    i32.store align=1
    local.get 4
    f32.load
    local.tee 10
    local.get 5
    f32.load
    f32.mul
    local.set 11
    block  ;; label = @1
      local.get 1
      i32.const 384
      i32.and
      i32.const 256
      i32.ne
      if  ;; label = @2
        local.get 6
        local.get 11
        f32.store
        local.get 6
        local.get 10
        local.get 5
        f32.load offset=4
        f32.mul
        f32.store offset=4
        local.get 6
        local.get 10
        local.get 5
        f32.load offset=8
        f32.mul
        f32.store offset=8
        local.get 6
        local.get 10
        local.get 5
        f32.load offset=12
        f32.mul
        f32.store offset=12
        local.get 6
        call $fn_449
        local.set 1
        local.get 0
        local.get 0
        i32.load
        local.tee 8
        i32.const 4
        i32.add
        i32.store
        local.get 8
        local.get 1
        i32.store align=1
        local.get 3
        i32.load
        local.set 1
        local.get 0
        local.get 0
        i32.load
        local.tee 8
        i32.const 4
        i32.add
        i32.store
        local.get 8
        local.get 1
        i32.store align=1
        local.get 3
        i32.load offset=16
        local.set 1
        local.get 0
        local.get 0
        i32.load
        local.tee 8
        i32.const 4
        i32.add
        i32.store
        local.get 8
        local.get 1
        i32.store align=1
        local.get 0
        local.get 0
        i32.load
        local.tee 1
        i32.const 16
        i32.add
        i32.store
        local.get 1
        local.get 7
        v128.load align=1
        v128.store align=1
        local.get 2
        i32.load offset=4
        local.set 1
        local.get 0
        local.get 0
        i32.load
        local.tee 8
        i32.const 4
        i32.add
        i32.store
        local.get 8
        local.get 1
        i32.store align=1
        local.get 2
        i32.load offset=20
        local.set 1
        local.get 0
        local.get 0
        i32.load
        local.tee 8
        i32.const 4
        i32.add
        i32.store
        local.get 8
        local.get 1
        i32.store align=1
        local.get 6
        local.get 4
        v128.load32_splat offset=4
        local.get 5
        v128.load align=4
        f32x4.mul
        v128.store
        local.get 6
        call $fn_449
        local.set 1
        local.get 0
        local.get 0
        i32.load
        local.tee 8
        i32.const 4
        i32.add
        i32.store
        local.get 8
        local.get 1
        i32.store align=1
        local.get 3
        i32.load offset=4
        local.set 1
        local.get 0
        local.get 0
        i32.load
        local.tee 8
        i32.const 4
        i32.add
        i32.store
        local.get 8
        local.get 1
        i32.store align=1
        local.get 3
        i32.load offset=20
        local.set 1
        local.get 0
        local.get 0
        i32.load
        local.tee 8
        i32.const 4
        i32.add
        i32.store
        local.get 8
        local.get 1
        i32.store align=1
        local.get 0
        local.get 0
        i32.load
        local.tee 1
        i32.const 16
        i32.add
        i32.store
        local.get 1
        local.get 7
        v128.load align=1
        v128.store align=1
        local.get 2
        i32.load offset=8
        local.set 1
        local.get 0
        local.get 0
        i32.load
        local.tee 8
        i32.const 4
        i32.add
        i32.store
        local.get 8
        local.get 1
        i32.store align=1
        local.get 2
        i32.load offset=24
        local.set 1
        local.get 0
        local.get 0
        i32.load
        local.tee 8
        i32.const 4
        i32.add
        i32.store
        local.get 8
        local.get 1
        i32.store align=1
        local.get 6
        local.get 4
        v128.load32_splat offset=8
        local.get 5
        v128.load align=4
        f32x4.mul
        v128.store
        local.get 6
        call $fn_449
        local.set 1
        local.get 0
        local.get 0
        i32.load
        local.tee 8
        i32.const 4
        i32.add
        i32.store
        local.get 8
        local.get 1
        i32.store align=1
        local.get 3
        i32.load offset=8
        local.set 1
        local.get 0
        local.get 0
        i32.load
        local.tee 8
        i32.const 4
        i32.add
        i32.store
        local.get 8
        local.get 1
        i32.store align=1
        local.get 3
        i32.load offset=24
        local.set 1
        local.get 0
        local.get 0
        i32.load
        local.tee 8
        i32.const 4
        i32.add
        i32.store
        local.get 8
        local.get 1
        i32.store align=1
        local.get 0
        local.get 0
        i32.load
        local.tee 1
        i32.const 16
        i32.add
        i32.store
        local.get 1
        local.get 7
        v128.load align=1
        v128.store align=1
        local.get 2
        i32.load offset=12
        local.set 1
        local.get 0
        local.get 0
        i32.load
        local.tee 8
        i32.const 4
        i32.add
        i32.store
        local.get 8
        local.get 1
        i32.store align=1
        local.get 2
        i32.load offset=28
        local.set 1
        local.get 0
        local.get 0
        i32.load
        local.tee 2
        i32.const 4
        i32.add
        i32.store
        local.get 2
        local.get 1
        i32.store align=1
        local.get 6
        local.get 4
        v128.load32_splat offset=12
        local.get 5
        v128.load align=4
        f32x4.mul
        v128.store
        local.get 6
        call $fn_449
        local.set 1
        local.get 0
        local.get 0
        i32.load
        local.tee 2
        i32.const 4
        i32.add
        i32.store
        local.get 2
        local.get 1
        i32.store align=1
        br 1 (;@1;)
      end
      local.get 5
      f32.load offset=12
      local.set 12
      local.get 5
      f32.load offset=8
      local.set 13
      local.get 5
      f32.load offset=4
      local.set 14
      local.get 0
      local.get 0
      i32.load
      local.tee 1
      i32.const 4
      i32.add
      i32.store
      local.get 1
      local.get 11
      f32.store align=1
      local.get 0
      local.get 0
      i32.load
      local.tee 1
      i32.const 4
      i32.add
      i32.store
      local.get 1
      local.get 10
      local.get 14
      f32.mul
      f32.store align=1
      local.get 0
      local.get 0
      i32.load
      local.tee 1
      i32.const 4
      i32.add
      i32.store
      local.get 1
      local.get 10
      local.get 13
      f32.mul
      f32.store align=1
      local.get 0
      local.get 0
      i32.load
      local.tee 1
      i32.const 4
      i32.add
      i32.store
      local.get 1
      local.get 10
      local.get 12
      f32.mul
      f32.store align=1
      local.get 3
      i32.load
      local.set 1
      local.get 0
      local.get 0
      i32.load
      local.tee 8
      i32.const 4
      i32.add
      i32.store
      local.get 8
      local.get 1
      i32.store align=1
      local.get 3
      i32.load offset=16
      local.set 1
      local.get 0
      local.get 0
      i32.load
      local.tee 8
      i32.const 4
      i32.add
      i32.store
      local.get 8
      local.get 1
      i32.store align=1
      local.get 0
      local.get 0
      i32.load
      local.tee 1
      i32.const 16
      i32.add
      i32.store
      local.get 1
      local.get 7
      v128.load align=1
      v128.store align=1
      local.get 2
      i32.load offset=4
      local.set 1
      local.get 0
      local.get 0
      i32.load
      local.tee 8
      i32.const 4
      i32.add
      i32.store
      local.get 8
      local.get 1
      i32.store align=1
      local.get 2
      i32.load offset=20
      local.set 1
      local.get 0
      local.get 0
      i32.load
      local.tee 8
      i32.const 4
      i32.add
      i32.store
      local.get 8
      local.get 1
      i32.store align=1
      local.get 5
      f32.load offset=12
      local.set 11
      local.get 5
      f32.load offset=8
      local.set 12
      local.get 5
      f32.load offset=4
      local.set 13
      local.get 5
      f32.load
      local.set 14
      local.get 4
      f32.load offset=4
      local.set 10
      local.get 0
      local.get 0
      i32.load
      local.tee 1
      i32.const 4
      i32.add
      i32.store
      local.get 1
      local.get 10
      local.get 14
      f32.mul
      f32.store align=1
      local.get 0
      local.get 0
      i32.load
      local.tee 1
      i32.const 4
      i32.add
      i32.store
      local.get 1
      local.get 10
      local.get 13
      f32.mul
      f32.store align=1
      local.get 0
      local.get 0
      i32.load
      local.tee 1
      i32.const 4
      i32.add
      i32.store
      local.get 1
      local.get 10
      local.get 12
      f32.mul
      f32.store align=1
      local.get 0
      local.get 0
      i32.load
      local.tee 1
      i32.const 4
      i32.add
      i32.store
      local.get 1
      local.get 10
      local.get 11
      f32.mul
      f32.store align=1
      local.get 3
      i32.load offset=4
      local.set 1
      local.get 0
      local.get 0
      i32.load
      local.tee 8
      i32.const 4
      i32.add
      i32.store
      local.get 8
      local.get 1
      i32.store align=1
      local.get 3
      i32.load offset=20
      local.set 1
      local.get 0
      local.get 0
      i32.load
      local.tee 8
      i32.const 4
      i32.add
      i32.store
      local.get 8
      local.get 1
      i32.store align=1
      local.get 0
      local.get 0
      i32.load
      local.tee 1
      i32.const 16
      i32.add
      i32.store
      local.get 1
      local.get 7
      v128.load align=1
      v128.store align=1
      local.get 2
      i32.load offset=8
      local.set 1
      local.get 0
      local.get 0
      i32.load
      local.tee 8
      i32.const 4
      i32.add
      i32.store
      local.get 8
      local.get 1
      i32.store align=1
      local.get 2
      i32.load offset=24
      local.set 1
      local.get 0
      local.get 0
      i32.load
      local.tee 8
      i32.const 4
      i32.add
      i32.store
      local.get 8
      local.get 1
      i32.store align=1
      local.get 5
      f32.load offset=12
      local.set 11
      local.get 5
      f32.load offset=8
      local.set 12
      local.get 5
      f32.load offset=4
      local.set 13
      local.get 5
      f32.load
      local.set 14
      local.get 4
      f32.load offset=8
      local.set 10
      local.get 0
      local.get 0
      i32.load
      local.tee 1
      i32.const 4
      i32.add
      i32.store
      local.get 1
      local.get 10
      local.get 14
      f32.mul
      f32.store align=1
      local.get 0
      local.get 0
      i32.load
      local.tee 1
      i32.const 4
      i32.add
      i32.store
      local.get 1
      local.get 10
      local.get 13
      f32.mul
      f32.store align=1
      local.get 0
      local.get 0
      i32.load
      local.tee 1
      i32.const 4
      i32.add
      i32.store
      local.get 1
      local.get 10
      local.get 12
      f32.mul
      f32.store align=1
      local.get 0
      local.get 0
      i32.load
      local.tee 1
      i32.const 4
      i32.add
      i32.store
      local.get 1
      local.get 10
      local.get 11
      f32.mul
      f32.store align=1
      local.get 3
      i32.load offset=8
      local.set 1
      local.get 0
      local.get 0
      i32.load
      local.tee 8
      i32.const 4
      i32.add
      i32.store
      local.get 8
      local.get 1
      i32.store align=1
      local.get 3
      i32.load offset=24
      local.set 1
      local.get 0
      local.get 0
      i32.load
      local.tee 8
      i32.const 4
      i32.add
      i32.store
      local.get 8
      local.get 1
      i32.store align=1
      local.get 0
      local.get 0
      i32.load
      local.tee 1
      i32.const 16
      i32.add
      i32.store
      local.get 1
      local.get 7
      v128.load align=1
      v128.store align=1
      local.get 2
      i32.load offset=12
      local.set 1
      local.get 0
      local.get 0
      i32.load
      local.tee 8
      i32.const 4
      i32.add
      i32.store
      local.get 8
      local.get 1
      i32.store align=1
      local.get 2
      i32.load offset=28
      local.set 1
      local.get 0
      local.get 0
      i32.load
      local.tee 2
      i32.const 4
      i32.add
      i32.store
      local.get 2
      local.get 1
      i32.store align=1
      local.get 5
      f32.load offset=12
      local.set 11
      local.get 5
      f32.load offset=8
      local.set 12
      local.get 5
      f32.load offset=4
      local.set 13
      local.get 5
      f32.load
      local.set 14
      local.get 4
      f32.load offset=12
      local.set 10
      local.get 0
      local.get 0
      i32.load
      local.tee 1
      i32.const 4
      i32.add
      i32.store
      local.get 1
      local.get 10
      local.get 14
      f32.mul
      f32.store align=1
      local.get 0
      local.get 0
      i32.load
      local.tee 1
      i32.const 4
      i32.add
      i32.store
      local.get 1
      local.get 10
      local.get 13
      f32.mul
      f32.store align=1
      local.get 0
      local.get 0
      i32.load
      local.tee 1
      i32.const 4
      i32.add
      i32.store
      local.get 1
      local.get 10
      local.get 12
      f32.mul
      f32.store align=1
      local.get 0
      local.get 0
      i32.load
      local.tee 1
      i32.const 4
      i32.add
      i32.store
      local.get 1
      local.get 10
      local.get 11
      f32.mul
      f32.store align=1
    end
    local.get 3
    i32.load offset=12
    local.set 1
    local.get 0
    local.get 0
    i32.load
    local.tee 2
    i32.const 4
    i32.add
    i32.store
    local.get 2
    local.get 1
    i32.store align=1
    local.get 3
    i32.load offset=28
    local.set 1
    local.get 0
    local.get 0
    i32.load
    local.tee 2
    i32.const 4
    i32.add
    i32.store
    local.get 2
    local.get 1
    i32.store align=1
    local.get 0
    local.get 0
    i32.load
    local.tee 0
    i32.const 16
    i32.add
    i32.store
    local.get 0
    local.get 7
    v128.load align=1
    v128.store align=1
    local.get 6
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 13026
  ;; Public source: skgpu::ganesh::QuadPerEdgeAA::(anonymous namespace)::write_2d_color(skgpu::VertexWriter*, skgpu::ganesh::QuadPerEdgeAA::VertexSpec const&, GrQuad const*, GrQuad const*, float const*, SkRGBA4f<(SkAlphaType)2> const&, SkRect const&, SkRect const&) | src/gpu/ganesh/ops/QuadPerEdgeAA.cpp | match: exact
  ;; Initial table slot: 7363
  (func $fn_13026 (type 18) (param i32 i32 i32 i32 i32 i32 i32 i32)
    (local f32 f32 f32 f32 f32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 1
    i32.load16_u
    local.set 1
    local.get 2
    i32.load
    local.set 6
    local.get 0
    local.get 0
    i32.load
    local.tee 7
    i32.const 4
    i32.add
    i32.store
    local.get 7
    local.get 6
    i32.store align=1
    local.get 2
    i32.load offset=16
    local.set 6
    local.get 0
    local.get 0
    i32.load
    local.tee 7
    i32.const 4
    i32.add
    i32.store
    local.get 7
    local.get 6
    i32.store align=1
    local.get 4
    f32.load
    local.tee 8
    local.get 5
    f32.load
    f32.mul
    local.set 9
    block  ;; label = @1
      local.get 1
      i32.const 384
      i32.and
      i32.const 256
      i32.ne
      if  ;; label = @2
        local.get 3
        local.get 9
        f32.store
        local.get 3
        local.get 8
        local.get 5
        f32.load offset=4
        f32.mul
        f32.store offset=4
        local.get 3
        local.get 8
        local.get 5
        f32.load offset=8
        f32.mul
        f32.store offset=8
        local.get 3
        local.get 8
        local.get 5
        f32.load offset=12
        f32.mul
        f32.store offset=12
        local.get 3
        call $fn_449
        local.set 1
        local.get 0
        local.get 0
        i32.load
        local.tee 6
        i32.const 4
        i32.add
        i32.store
        local.get 6
        local.get 1
        i32.store align=1
        local.get 2
        i32.load offset=4
        local.set 1
        local.get 0
        local.get 0
        i32.load
        local.tee 6
        i32.const 4
        i32.add
        i32.store
        local.get 6
        local.get 1
        i32.store align=1
        local.get 2
        i32.load offset=20
        local.set 1
        local.get 0
        local.get 0
        i32.load
        local.tee 6
        i32.const 4
        i32.add
        i32.store
        local.get 6
        local.get 1
        i32.store align=1
        local.get 3
        local.get 4
        v128.load32_splat offset=4
        local.get 5
        v128.load align=4
        f32x4.mul
        v128.store
        local.get 3
        call $fn_449
        local.set 1
        local.get 0
        local.get 0
        i32.load
        local.tee 6
        i32.const 4
        i32.add
        i32.store
        local.get 6
        local.get 1
        i32.store align=1
        local.get 2
        i32.load offset=8
        local.set 1
        local.get 0
        local.get 0
        i32.load
        local.tee 6
        i32.const 4
        i32.add
        i32.store
        local.get 6
        local.get 1
        i32.store align=1
        local.get 2
        i32.load offset=24
        local.set 1
        local.get 0
        local.get 0
        i32.load
        local.tee 6
        i32.const 4
        i32.add
        i32.store
        local.get 6
        local.get 1
        i32.store align=1
        local.get 3
        local.get 4
        v128.load32_splat offset=8
        local.get 5
        v128.load align=4
        f32x4.mul
        v128.store
        local.get 3
        call $fn_449
        local.set 1
        local.get 0
        local.get 0
        i32.load
        local.tee 6
        i32.const 4
        i32.add
        i32.store
        local.get 6
        local.get 1
        i32.store align=1
        local.get 2
        i32.load offset=12
        local.set 1
        local.get 0
        local.get 0
        i32.load
        local.tee 6
        i32.const 4
        i32.add
        i32.store
        local.get 6
        local.get 1
        i32.store align=1
        local.get 2
        i32.load offset=28
        local.set 1
        local.get 0
        local.get 0
        i32.load
        local.tee 2
        i32.const 4
        i32.add
        i32.store
        local.get 2
        local.get 1
        i32.store align=1
        local.get 3
        local.get 4
        v128.load32_splat offset=12
        local.get 5
        v128.load align=4
        f32x4.mul
        v128.store
        local.get 3
        call $fn_449
        local.set 1
        local.get 0
        local.get 0
        i32.load
        local.tee 0
        i32.const 4
        i32.add
        i32.store
        local.get 0
        local.get 1
        i32.store align=1
        br 1 (;@1;)
      end
      local.get 5
      f32.load offset=12
      local.set 10
      local.get 5
      f32.load offset=8
      local.set 11
      local.get 5
      f32.load offset=4
      local.set 12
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
      local.get 0
      local.get 0
      i32.load
      local.tee 1
      i32.const 4
      i32.add
      i32.store
      local.get 1
      local.get 8
      local.get 12
      f32.mul
      f32.store align=1
      local.get 0
      local.get 0
      i32.load
      local.tee 1
      i32.const 4
      i32.add
      i32.store
      local.get 1
      local.get 8
      local.get 11
      f32.mul
      f32.store align=1
      local.get 0
      local.get 0
      i32.load
      local.tee 1
      i32.const 4
      i32.add
      i32.store
      local.get 1
      local.get 8
      local.get 10
      f32.mul
      f32.store align=1
      local.get 2
      i32.load offset=4
      local.set 1
      local.get 0
      local.get 0
      i32.load
      local.tee 6
      i32.const 4
      i32.add
      i32.store
      local.get 6
      local.get 1
      i32.store align=1
      local.get 2
      i32.load offset=20
      local.set 1
      local.get 0
      local.get 0
      i32.load
      local.tee 6
      i32.const 4
      i32.add
      i32.store
      local.get 6
      local.get 1
      i32.store align=1
      local.get 5
      f32.load offset=12
      local.set 9
      local.get 5
      f32.load offset=8
      local.set 10
      local.get 5
      f32.load offset=4
      local.set 11
      local.get 5
      f32.load
      local.set 12
      local.get 4
      f32.load offset=4
      local.set 8
      local.get 0
      local.get 0
      i32.load
      local.tee 1
      i32.const 4
      i32.add
      i32.store
      local.get 1
      local.get 8
      local.get 12
      f32.mul
      f32.store align=1
      local.get 0
      local.get 0
      i32.load
      local.tee 1
      i32.const 4
      i32.add
      i32.store
      local.get 1
      local.get 8
      local.get 11
      f32.mul
      f32.store align=1
      local.get 0
      local.get 0
      i32.load
      local.tee 1
      i32.const 4
      i32.add
      i32.store
      local.get 1
      local.get 8
      local.get 10
      f32.mul
      f32.store align=1
      local.get 0
      local.get 0
      i32.load
      local.tee 1
      i32.const 4
      i32.add
      i32.store
      local.get 1
      local.get 8
      local.get 9
      f32.mul
      f32.store align=1
      local.get 2
      i32.load offset=8
      local.set 1
      local.get 0
      local.get 0
      i32.load
      local.tee 6
      i32.const 4
      i32.add
      i32.store
      local.get 6
      local.get 1
      i32.store align=1
      local.get 2
      i32.load offset=24
      local.set 1
      local.get 0
      local.get 0
      i32.load
      local.tee 6
      i32.const 4
      i32.add
      i32.store
      local.get 6
      local.get 1
      i32.store align=1
      local.get 5
      f32.load offset=12
      local.set 9
      local.get 5
      f32.load offset=8
      local.set 10
      local.get 5
      f32.load offset=4
      local.set 11
      local.get 5
      f32.load
      local.set 12
      local.get 4
      f32.load offset=8
      local.set 8
      local.get 0
      local.get 0
      i32.load
      local.tee 1
      i32.const 4
      i32.add
      i32.store
      local.get 1
      local.get 8
      local.get 12
      f32.mul
      f32.store align=1
      local.get 0
      local.get 0
      i32.load
      local.tee 1
      i32.const 4
      i32.add
      i32.store
      local.get 1
      local.get 8
      local.get 11
      f32.mul
      f32.store align=1
      local.get 0
      local.get 0
      i32.load
      local.tee 1
      i32.const 4
      i32.add
      i32.store
      local.get 1
      local.get 8
      local.get 10
      f32.mul
      f32.store align=1
      local.get 0
      local.get 0
      i32.load
      local.tee 1
      i32.const 4
      i32.add
      i32.store
      local.get 1
      local.get 8
      local.get 9
      f32.mul
      f32.store align=1
      local.get 2
      i32.load offset=12
      local.set 1
      local.get 0
      local.get 0
      i32.load
      local.tee 6
      i32.const 4
      i32.add
      i32.store
      local.get 6
      local.get 1
      i32.store align=1
      local.get 2
      i32.load offset=28
      local.set 1
      local.get 0
      local.get 0
      i32.load
      local.tee 2
      i32.const 4
      i32.add
      i32.store
      local.get 2
      local.get 1
      i32.store align=1
      local.get 5
      f32.load offset=12
      local.set 9
      local.get 5
      f32.load offset=8
      local.set 10
      local.get 5
      f32.load offset=4
      local.set 11
      local.get 5
      f32.load
      local.set 12
      local.get 4
      f32.load offset=12
      local.set 8
      local.get 0
      local.get 0
      i32.load
      local.tee 1
      i32.const 4
      i32.add
      i32.store
      local.get 1
      local.get 8
      local.get 12
      f32.mul
      f32.store align=1
      local.get 0
      local.get 0
      i32.load
      local.tee 1
      i32.const 4
      i32.add
      i32.store
      local.get 1
      local.get 8
      local.get 11
      f32.mul
      f32.store align=1
      local.get 0
      local.get 0
      i32.load
      local.tee 1
      i32.const 4
      i32.add
      i32.store
      local.get 1
      local.get 8
      local.get 10
      f32.mul
      f32.store align=1
      local.get 0
      local.get 0
      i32.load
      local.tee 0
      i32.const 4
      i32.add
      i32.store
      local.get 0
      local.get 8
      local.get 9
      f32.mul
      f32.store align=1
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 13027
  ;; Initial table slot: 7362
  (func $fn_13027 (type 18) (param i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128 f32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 11
    global.set 0
    local.get 3
    i32.const 32
    i32.add
    local.set 15
    local.get 3
    i32.const 16
    i32.add
    local.set 16
    local.get 2
    i32.const 32
    i32.add
    local.set 17
    local.get 2
    i32.const 16
    i32.add
    local.set 18
    local.get 1
    i32.load16_u
    local.tee 8
    i32.const 1024
    i32.and
    if  ;; label = @1
      i32.const 1
      i32.const 2
      i32.const 1
      local.get 8
      i32.const 384
      i32.and
      select
      local.get 8
      i32.const 6144
      i32.and
      i32.const 2048
      i32.ne
      select
      local.set 13
    end
    local.get 13
    i32.const 1
    i32.ne
    local.set 19
    loop  ;; label = @1
      local.get 2
      local.get 12
      i32.const 2
      i32.shl
      local.tee 10
      i32.add
      i32.load
      local.set 8
      local.get 0
      local.get 0
      i32.load
      local.tee 9
      i32.const 4
      i32.add
      i32.store
      local.get 9
      local.get 8
      i32.store align=1
      local.get 10
      local.get 18
      i32.add
      i32.load
      local.set 8
      local.get 0
      local.get 0
      i32.load
      local.tee 9
      i32.const 4
      i32.add
      i32.store
      local.get 9
      local.get 8
      i32.store align=1
      local.get 1
      i32.load16_u
      i32.const 3
      i32.and
      i32.const 3
      i32.eq
      if  ;; label = @2
        local.get 10
        local.get 17
        i32.add
        i32.load
        local.set 8
        local.get 0
        local.get 0
        i32.load
        local.tee 9
        i32.const 4
        i32.add
        i32.store
        local.get 9
        local.get 8
        i32.store align=1
      end
      local.get 4
      local.get 10
      i32.add
      local.set 9
      local.get 19
      i32.eqz
      if  ;; label = @2
        local.get 9
        i32.load
        local.set 8
        local.get 0
        local.get 0
        i32.load
        local.tee 14
        i32.const 4
        i32.add
        i32.store
        local.get 14
        local.get 8
        i32.store align=1
      end
      local.get 1
      i32.load16_u
      local.tee 8
      i32.const 384
      i32.and
      local.tee 14
      if  ;; label = @2
        f32.const 0x1p+0 (;=1;)
        local.set 21
        local.get 11
        local.get 13
        i32.const 2
        i32.eq
        if (result f32)  ;; label = @3
          local.get 9
          f32.load
        else
          f32.const 0x1p+0 (;=1;)
        end
        f32x4.splat
        local.get 5
        v128.load align=4
        f32x4.mul
        local.tee 20
        v128.store
        block  ;; label = @3
          local.get 14
          i32.const 256
          i32.ne
          if  ;; label = @4
            local.get 11
            call $fn_449
            local.set 8
            local.get 0
            local.get 0
            i32.load
            local.tee 9
            i32.const 4
            i32.add
            i32.store
            local.get 9
            local.get 8
            i32.store align=1
            br 1 (;@3;)
          end
          local.get 0
          local.get 0
          i32.load
          local.tee 8
          i32.const 4
          i32.add
          i32.store
          local.get 8
          local.get 20
          f32x4.extract_lane 0
          f32.store align=1
          local.get 0
          local.get 0
          i32.load
          local.tee 8
          i32.const 4
          i32.add
          i32.store
          local.get 8
          local.get 20
          f32x4.extract_lane 1
          f32.store align=1
          local.get 0
          local.get 0
          i32.load
          local.tee 8
          i32.const 4
          i32.add
          i32.store
          local.get 8
          local.get 20
          f32x4.extract_lane 2
          f32.store align=1
          local.get 0
          local.get 0
          i32.load
          local.tee 8
          i32.const 4
          i32.add
          i32.store
          local.get 8
          local.get 20
          f32x4.extract_lane 3
          f32.store align=1
        end
        local.get 1
        i32.load16_u
        local.set 8
      end
      block  ;; label = @2
        local.get 8
        i32.const 64
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        local.get 10
        i32.add
        i32.load
        local.set 8
        local.get 0
        local.get 0
        i32.load
        local.tee 9
        i32.const 4
        i32.add
        i32.store
        local.get 9
        local.get 8
        i32.store align=1
        local.get 10
        local.get 16
        i32.add
        i32.load
        local.set 8
        local.get 0
        local.get 0
        i32.load
        local.tee 9
        i32.const 4
        i32.add
        i32.store
        local.get 9
        local.get 8
        i32.store align=1
        local.get 1
        i32.load16_u
        local.tee 8
        i32.const 12
        i32.and
        i32.const 12
        i32.ne
        br_if 0 (;@2;)
        local.get 10
        local.get 15
        i32.add
        i32.load
        local.set 8
        local.get 0
        local.get 0
        i32.load
        local.tee 10
        i32.const 4
        i32.add
        i32.store
        local.get 10
        local.get 8
        i32.store align=1
        local.get 1
        i32.load16_u
        local.set 8
      end
      local.get 8
      i32.const 4096
      i32.and
      if (result i32)  ;; label = @2
        local.get 0
        local.get 0
        i32.load
        local.tee 8
        i32.const 16
        i32.add
        i32.store
        local.get 8
        local.get 6
        v128.load align=1
        v128.store align=1
        local.get 1
        i32.load16_u
      else
        local.get 8
      end
      i32.const 512
      i32.and
      if  ;; label = @2
        local.get 0
        local.get 0
        i32.load
        local.tee 8
        i32.const 16
        i32.add
        i32.store
        local.get 8
        local.get 7
        v128.load align=1
        v128.store align=1
      end
      local.get 12
      i32.const 1
      i32.add
      local.tee 12
      i32.const 4
      i32.ne
      br_if 0 (;@1;)
    end
    local.get 11
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 13028
  ;; Public source: portable::mul_3_floats(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 594
  (func $fn_13028 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load offset=48
    local.get 12
    v128.load
    f32x4.mul
    v128.store
    local.get 12
    local.get 12
    v128.load offset=64
    local.get 12
    v128.load offset=16
    f32x4.mul
    v128.store offset=16
    local.get 12
    local.get 12
    v128.load offset=80
    local.get 12
    v128.load offset=32
    f32x4.mul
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
  ;; Function 13029
  ;; Public source: portable::mul_2_floats(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 593
  (func $fn_13029 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load offset=32
    local.get 12
    v128.load
    f32x4.mul
    v128.store
    local.get 12
    local.get 12
    v128.load offset=48
    local.get 12
    v128.load offset=16
    f32x4.mul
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
  ;; Function 13030
  ;; Public source: portable::mul_float(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 592
  (func $fn_13030 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load offset=16
    local.get 12
    v128.load
    f32x4.mul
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
  ;; Function 13031
  ;; Public source: CoverageSetOpXP::makeProgramImpl() const::Impl::emitOutputsForBlendState(GrXferProcessor::ProgramImpl::EmitArgs const&) | src/gpu/ganesh/effects/GrCoverageSetOpXP.cpp | match: exact
  ;; Initial table slot: 7361
  (func $fn_13031 (type 2) (param i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 0
    global.set 0
    local.get 1
    i32.load
    local.tee 2
    i32.load
    i32.const 12
    i32.sub
    i32.load
    local.set 3
    local.get 1
    i32.load offset=12
    i32.load8_u offset=20
    local.set 4
    local.get 0
    local.get 1
    i64.load offset=20 align=4
    i64.const 32
    i64.rotl
    i64.store
    local.get 2
    local.get 3
    i32.add
    i32.const 84143
    i32.const 83820
    local.get 4
    select
    local.get 0
    call $fn_213
    local.get 0
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 13032
  ;; Initial table slot: 7353
  (func $fn_13032 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    i32.const 132
    i32.const 4
    local.get 0
    i32.load offset=4
    i32.const 5
    i32.eq
    select)
  ;; Function 13033
  ;; Public source: CoverageSetOpXP::name() const | src/gpu/ganesh/effects/GrCoverageSetOpXP.cpp | match: exact
  ;; Initial table slot: 7355
  (func $fn_13033 (type 1) (param i32) (result i32)
    i32.const 46214)
  ;; Function 13034
  ;; Initial table slot: 7352
  (func $fn_13034 (type 11) (param i32 i32 i32 i32 i32 i32)
    i32.const 24
    call $fn_357
    local.set 2
    local.get 1
    i32.load offset=4
    local.set 3
    local.get 1
    i32.load8_u offset=8
    local.set 4
    local.get 2
    i32.const 1
    i32.store offset=8
    local.get 2
    i32.const 10
    i32.store offset=4
    local.get 2
    i32.const 0
    i32.store16 offset=12
    local.get 2
    i32.const 1836372
    i32.store
    local.get 2
    local.get 4
    i32.store8 offset=20
    local.get 2
    local.get 3
    i32.store offset=16
    local.get 2
    i32.const 1839496
    i32.store
    local.get 0
    local.get 2
    i32.store)
  ;; Function 13035
  ;; Public source: CoverageSetOpXP::onGetBlendInfo(skgpu::BlendInfo*) const | src/gpu/ganesh/effects/GrCoverageSetOpXP.cpp | match: exact
  ;; Initial table slot: 7358
  (func $fn_13035 (type 2) (param i32 i32)
    (local i64)
    local.get 0
    i32.load offset=16
    local.tee 0
    i32.const 5
    i32.le_u
    if  ;; label = @1
      local.get 1
      i64.const 50528259
      local.get 0
      i32.const 3
      i32.shl
      i64.extend_i32_u
      local.tee 2
      i64.shr_u
      i64.store8 offset=2
      local.get 1
      i64.const 1121070416896
      local.get 2
      i64.shr_u
      i64.store8 offset=1
    end
    local.get 1
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=4 align=4)
  ;; Function 13036
  ;; Public source: portable::mul_n_floats(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 591
  (func $fn_13036 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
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
      local.get 12
      v128.load
      local.get 13
      v128.load
      f32x4.mul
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
  ;; Function 13037
  ;; Initial table slot: 7356
  (func $fn_13037 (type 1) (param i32) (result i32)
    i32.const 4
    call $allocate_or_abort_207
    local.tee 0
    i32.const 1839540
    i32.store
    local.get 0)
  ;; Function 13038
  ;; Public source: CoverageSetOpXP::onAddToKey(GrShaderCaps const&, skgpu::KeyBuilder*) const | src/gpu/ganesh/effects/GrCoverageSetOpXP.cpp | match: exact
  ;; Initial table slot: 7357
  (func $fn_13038 (type 4) (param i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    global.set 0
    local.get 0
    i32.load8_u offset=20
    local.set 0
    local.get 1
    i32.const 15
    i32.store offset=12
    local.get 1
    i32.const 61956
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
    i32.const 1
    local.get 0
    local.get 1
    local.get 3
    call_indirect (type 6)
    local.get 1
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 13039
  ;; Public source: std::__2::__function::__func<skgpu::ganesh::OpsTask::gatherProxyIntervals(GrResourceAllocator*) const::$_0, std::__2::allocator<skgpu::ganesh::OpsTask::gatherProxyIntervals(GrResourceAllocator*) const::$_0>, void (GrSurfaceProxy*, skgpu::Mipmapped)>::operator()(GrSurfaceProxy*&&, skgpu::Mipmapped&&) | src/gpu/ganesh/ops/OpsTask.cpp | match: likely
  ;; Initial table slot: 7351
  (func $fn_13039 (type 4) (param i32 i32 i32)
    local.get 0
    i32.load offset=4
    local.tee 2
    local.get 1
    i32.load
    local.get 2
    i32.load offset=3680
    local.tee 1
    local.get 1
    i32.const 1
    local.get 0
    i32.load8_u offset=8
    call $fn_1072)
  ;; Function 13040
  ;; Public source: std::__2::__function::__func<skgpu::ganesh::OpsTask::gatherProxyIntervals(GrResourceAllocator*) const::$_0, std::__2::allocator<skgpu::ganesh::OpsTask::gatherProxyIntervals(GrResourceAllocator*) const::$_0>, void (GrSurfaceProxy*, skgpu::Mipmapped)>::__clone(std::__2::__function::__base<void (GrSurfaceProxy*, skgpu::Mipmapped)>*) const | src/gpu/ganesh/ops/OpsTask.cpp | match: exact
  ;; Initial table slot: 7348
  (func $fn_13040 (type 2) (param i32 i32)
    local.get 1
    i32.const 1839300
    i32.store
    local.get 1
    local.get 0
    i64.load offset=4 align=4
    i64.store offset=4 align=4)
  ;; Function 13041
  ;; Public source: std::__2::__function::__func<skgpu::ganesh::OpsTask::gatherProxyIntervals(GrResourceAllocator*) const::$_0, std::__2::allocator<skgpu::ganesh::OpsTask::gatherProxyIntervals(GrResourceAllocator*) const::$_0>, void (GrSurfaceProxy*, skgpu::Mipmapped)>::__clone() const | src/gpu/ganesh/ops/OpsTask.cpp | match: exact
  ;; Initial table slot: 7347
  (func $fn_13041 (type 1) (param i32) (result i32)
    (local i32)
    i32.const 12
    call $allocate_or_abort_207
    local.tee 1
    i32.const 1839300
    i32.store
    local.get 1
    local.get 0
    i64.load offset=4 align=4
    i64.store offset=4 align=4
    local.get 1)
  ;; Function 13042
  ;; Initial table slot: 7345
  (func $fn_13042 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.load offset=4
    i32.load
    local.tee 1
    i32.load offset=24
    local.set 0
    local.get 1
    i32.const 0
    i32.store offset=24
    block  ;; label = @1
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.const 20
      i32.add
      call $fn_438
      drop
      local.get 0
      i32.const 4
      i32.add
      call $fn_280
      drop
      local.get 0
      call $free
    end)
  ;; Function 13043
  ;; Initial table slot: 7342
  (func $fn_13043 (type 2) (param i32 i32)
    local.get 1
    local.get 0
    i32.load offset=4
    i32.store offset=4
    local.get 1
    i32.const 1839264
    i32.store)
  ;; Function 13044
  ;; Initial table slot: 7341
  (func $fn_13044 (type 1) (param i32) (result i32)
    (local i32)
    i32.const 8
    call $allocate_or_abort_207
    local.tee 1
    local.get 0
    i32.load offset=4
    i32.store offset=4
    local.get 1
    i32.const 1839264
    i32.store
    local.get 1)
  ;; Function 13045
  ;; Public source: std::__2::__function::__func<skgpu::ganesh::OpsTask::addDrawOp(GrDrawingManager*, std::__2::unique_ptr<GrOp, std::__2::default_delete<GrOp>>, bool, GrProcessorSet::Analysis const&, GrAppliedClip&&, GrDstProxyView const&, GrTextureResolveManager, GrCaps const&)::$_0, std::__2::allocator<skgpu::ganesh::OpsTask::addDrawOp(GrDrawingManager*, std::__2::unique_ptr<GrOp, std::__2::default_delete<GrOp>>, bool, GrProcessorSet::Analysis const&, GrAppliedClip&&, GrDstProxyView const&, GrTextureResolveManager, GrCaps const&)::$_0>, void (GrSurfaceProxy*, skgpu::Mipmapped)>::operator()(GrSurfaceProxy*&&, skgpu::Mipmapped&&) | src/gpu/ganesh/ops/OpsTask.cpp | match: likely
  ;; Initial table slot: 7339
  (func $fn_13045 (type 4) (param i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 2
    i32.load8_u
    local.set 4
    local.get 0
    i32.load offset=4
    local.set 2
    local.get 3
    local.get 1
    i32.load
    local.tee 1
    i32.store offset=12
    local.get 2
    i32.const 1984
    i32.add
    local.get 3
    i32.const 12
    i32.add
    call $fn_403
    local.get 2
    local.get 0
    i32.load offset=8
    i32.load
    local.get 1
    local.get 4
    local.get 0
    i32.load offset=12
    i32.load
    local.get 0
    i32.load offset=16
    call $fn_1610
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 13046
  ;; Public source: std::__2::__function::__func<skgpu::ganesh::OpsTask::addDrawOp(GrDrawingManager*, std::__2::unique_ptr<GrOp, std::__2::default_delete<GrOp>>, bool, GrProcessorSet::Analysis const&, GrAppliedClip&&, GrDstProxyView const&, GrTextureResolveManager, GrCaps const&)::$_0, std::__2::allocator<skgpu::ganesh::OpsTask::addDrawOp(GrDrawingManager*, std::__2::unique_ptr<GrOp, std::__2::default_delete<GrOp>>, bool, GrProcessorSet::Analysis const&, GrAppliedClip&&, GrDstProxyView const&, GrTextureResolveManager, GrCaps const&)::$_0>, void (GrSurfaceProxy*, skgpu::Mipmapped)>::__clone(std::__2::__function::__base<void (GrSurfaceProxy*, skgpu::Mipmapped)>*) const | src/gpu/ganesh/ops/OpsTask.cpp | match: likely
  ;; Initial table slot: 7336
  (func $fn_13046 (type 2) (param i32 i32)
    local.get 1
    i32.const 1839228
    i32.store
    local.get 1
    local.get 0
    v128.load offset=4 align=4
    v128.store offset=4 align=4)
  ;; Function 13047
  ;; Public source: portable::mul_imm_float(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 590
  (func $fn_13047 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32 i32)
    local.get 3
    local.get 0
    i32.load offset=4
    local.tee 12
    i32.load offset=4
    i32.add
    local.tee 13
    local.get 12
    v128.load32_splat
    local.get 13
    v128.load
    f32x4.mul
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
  ;; Function 13048
  ;; Public source: std::__2::__function::__func<skgpu::ganesh::OpsTask::addDrawOp(GrDrawingManager*, std::__2::unique_ptr<GrOp, std::__2::default_delete<GrOp>>, bool, GrProcessorSet::Analysis const&, GrAppliedClip&&, GrDstProxyView const&, GrTextureResolveManager, GrCaps const&)::$_0, std::__2::allocator<skgpu::ganesh::OpsTask::addDrawOp(GrDrawingManager*, std::__2::unique_ptr<GrOp, std::__2::default_delete<GrOp>>, bool, GrProcessorSet::Analysis const&, GrAppliedClip&&, GrDstProxyView const&, GrTextureResolveManager, GrCaps const&)::$_0>, void (GrSurfaceProxy*, skgpu::Mipmapped)>::__clone() const | src/gpu/ganesh/ops/OpsTask.cpp | match: likely
  ;; Initial table slot: 7335
  (func $fn_13048 (type 1) (param i32) (result i32)
    (local i32)
    i32.const 20
    call $allocate_or_abort_207
    local.tee 1
    i32.const 1839228
    i32.store
    local.get 1
    local.get 0
    v128.load offset=4 align=4
    v128.store offset=4 align=4
    local.get 1)
  ;; Function 13049
  ;; Public source: std::__2::__function::__func<skgpu::ganesh::OpsTask::addOp(GrDrawingManager*, std::__2::unique_ptr<GrOp, std::__2::default_delete<GrOp>>, GrTextureResolveManager, GrCaps const&)::$_0, std::__2::allocator<skgpu::ganesh::OpsTask::addOp(GrDrawingManager*, std::__2::unique_ptr<GrOp, std::__2::default_delete<GrOp>>, GrTextureResolveManager, GrCaps const&)::$_0>, void (GrSurfaceProxy*, skgpu::Mipmapped)>::operator()(GrSurfaceProxy*&&, skgpu::Mipmapped&&) | src/gpu/ganesh/ops/OpsTask.cpp | match: likely
  ;; Initial table slot: 7333
  (func $fn_13049 (type 4) (param i32 i32 i32)
    local.get 0
    i32.load offset=4
    local.get 0
    i32.load offset=8
    i32.load
    local.get 1
    i32.load
    local.get 2
    i32.load8_u
    local.get 0
    i32.load offset=12
    i32.load
    local.get 0
    i32.load offset=16
    call $fn_1610)
  ;; Function 13050
  ;; Public source: std::__2::__function::__func<skgpu::ganesh::OpsTask::addOp(GrDrawingManager*, std::__2::unique_ptr<GrOp, std::__2::default_delete<GrOp>>, GrTextureResolveManager, GrCaps const&)::$_0, std::__2::allocator<skgpu::ganesh::OpsTask::addOp(GrDrawingManager*, std::__2::unique_ptr<GrOp, std::__2::default_delete<GrOp>>, GrTextureResolveManager, GrCaps const&)::$_0>, void (GrSurfaceProxy*, skgpu::Mipmapped)>::__clone(std::__2::__function::__base<void (GrSurfaceProxy*, skgpu::Mipmapped)>*) const | src/gpu/ganesh/ops/OpsTask.cpp | match: likely
  ;; Initial table slot: 7330
  (func $fn_13050 (type 2) (param i32 i32)
    local.get 1
    i32.const 1839192
    i32.store
    local.get 1
    local.get 0
    v128.load offset=4 align=4
    v128.store offset=4 align=4)
  ;; Function 13051
  ;; Public source: std::__2::__function::__func<skgpu::ganesh::OpsTask::addOp(GrDrawingManager*, std::__2::unique_ptr<GrOp, std::__2::default_delete<GrOp>>, GrTextureResolveManager, GrCaps const&)::$_0, std::__2::allocator<skgpu::ganesh::OpsTask::addOp(GrDrawingManager*, std::__2::unique_ptr<GrOp, std::__2::default_delete<GrOp>>, GrTextureResolveManager, GrCaps const&)::$_0>, void (GrSurfaceProxy*, skgpu::Mipmapped)>::__clone() const | src/gpu/ganesh/ops/OpsTask.cpp | match: likely
  ;; Initial table slot: 7329
  (func $fn_13051 (type 1) (param i32) (result i32)
    (local i32)
    i32.const 20
    call $allocate_or_abort_207
    local.tee 1
    i32.const 1839192
    i32.store
    local.get 1
    local.get 0
    v128.load offset=4 align=4
    v128.store offset=4 align=4
    local.get 1)
  ;; Function 13052
  ;; Public source: skgpu::ganesh::OpsTask::gatherProxyIntervals(GrResourceAllocator*) const | src/gpu/ganesh/ops/OpsTask.cpp | match: exact
  ;; Initial table slot: 7320
  (func $fn_13052 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=1972
          local.get 0
          i32.load offset=112
          i32.or
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=40
          i32.const 0
          i32.gt_s
          if  ;; label = @4
            loop  ;; label = @5
              local.get 1
              local.get 0
              i32.load offset=36
              local.get 2
              i32.const 2
              i32.shl
              i32.add
              i32.load
              local.tee 4
              if (result i32)  ;; label = @6
                local.get 4
                local.get 4
                i32.load
                i32.const 12
                i32.sub
                i32.load
                i32.add
              else
                i32.const 0
              end
              i32.const 0
              i32.const 0
              i32.const 0
              i32.const 1
              call $fn_1072
              local.get 2
              i32.const 1
              i32.add
              local.tee 2
              local.get 0
              i32.load offset=40
              i32.lt_s
              br_if 0 (;@5;)
            end
          end
          local.get 0
          i32.load offset=28
          i32.const 0
          i32.le_s
          br_if 1 (;@2;)
          local.get 0
          i32.load offset=24
          i32.load
          local.tee 2
          local.get 2
          i32.load
          i32.load offset=20
          call_indirect (type 1)
          local.set 4
          block  ;; label = @4
            local.get 0
            i32.load offset=1972
            local.tee 2
            if  ;; label = @5
              local.get 1
              i32.load offset=3680
              local.set 6
              local.get 1
              local.get 4
              if (result i32)  ;; label = @6
                local.get 4
                local.get 4
                i32.load
                i32.const 12
                i32.sub
                i32.load
                i32.add
              else
                i32.const 0
              end
              local.get 6
              local.get 2
              local.get 6
              i32.add
              i32.const 1
              i32.sub
              i32.const 1
              i32.const 1
              call $fn_1072
              br 1 (;@4;)
            end
            local.get 1
            local.get 4
            if (result i32)  ;; label = @5
              local.get 4
              local.get 4
              i32.load
              i32.const 12
              i32.sub
              i32.load
              i32.add
            else
              i32.const 0
            end
            local.get 1
            i32.load offset=3680
            local.tee 2
            local.get 2
            i32.const 1
            i32.const 1
            call $fn_1072
            local.get 1
            local.get 1
            i32.load offset=3680
            i32.const 1
            i32.add
            i32.store offset=3680
          end
          local.get 0
          i32.load offset=1972
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=1968
          local.tee 5
          local.get 2
          i32.const 72
          i32.mul
          i32.add
          local.set 6
          local.get 4
          i32.load8_u offset=6
          i32.const -1
          i32.xor
          i32.const 1
          i32.and
          local.set 4
          loop  ;; label = @4
            local.get 3
            local.get 4
            i32.store8 offset=8
            local.get 3
            local.get 1
            i32.store offset=4
            local.get 3
            i32.const 1839300
            i32.store
            local.get 3
            local.get 3
            i32.store offset=16
            i32.const 16
            local.set 0
            block  ;; label = @5
              block  ;; label = @6
                local.get 5
                i32.load
                local.tee 2
                i32.eqz
                if  ;; label = @7
                  local.get 3
                  local.set 2
                  br 1 (;@6;)
                end
                loop  ;; label = @7
                  local.get 2
                  local.get 3
                  local.get 2
                  i32.load
                  i32.load offset=12
                  call_indirect (type 2)
                  local.get 2
                  i32.load offset=4
                  local.tee 2
                  br_if 0 (;@7;)
                end
                local.get 5
                i32.load offset=12
                local.tee 2
                if  ;; label = @7
                  local.get 3
                  local.get 2
                  i32.store offset=28
                  local.get 3
                  i32.const 0
                  i32.store8 offset=27
                  local.get 3
                  i32.load offset=16
                  local.tee 2
                  i32.eqz
                  br_if 6 (;@1;)
                  local.get 2
                  local.get 3
                  i32.const 28
                  i32.add
                  local.get 3
                  i32.const 27
                  i32.add
                  local.get 2
                  i32.load
                  i32.load offset=24
                  call_indirect (type 4)
                end
                block  ;; label = @7
                  local.get 5
                  i32.load offset=52
                  local.tee 2
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 2
                  i32.load offset=52
                  local.tee 2
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 2
                  local.get 3
                  call $fn_1615
                end
                local.get 3
                i32.load offset=16
                local.tee 2
                local.get 3
                i32.eq
                br_if 0 (;@6;)
                local.get 2
                i32.eqz
                br_if 1 (;@5;)
                i32.const 20
                local.set 0
              end
              local.get 2
              local.get 2
              i32.load
              local.get 0
              i32.add
              i32.load
              call_indirect (type 0)
            end
            local.get 1
            local.get 1
            i32.load offset=3680
            i32.const 1
            i32.add
            i32.store offset=3680
            local.get 5
            i32.const 72
            i32.add
            local.tee 5
            local.get 6
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 3
        i32.const 32
        i32.add
        global.set 0
        return
      end
      unreachable
    end
    call $fn_237
    unreachable)
  ;; Function 13053
  ;; Public source: skgpu::ganesh::OpsTask::onIsUsed(GrSurfaceProxy*) const | src/gpu/ganesh/ops/OpsTask.cpp | match: exact
  ;; Initial table slot: 7322
  (func $fn_13053 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.load offset=1988
    local.tee 2
    i32.eqz
    if  ;; label = @1
      i32.const 0
      return
    end
    local.get 0
    i32.load offset=1984
    local.tee 0
    local.get 2
    i32.const 2
    i32.shl
    i32.add
    local.set 2
    loop  ;; label = @1
      local.get 0
      i32.load
      local.get 1
      i32.eq
      local.tee 3
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 4
        i32.add
        local.tee 0
        local.get 2
        i32.ne
        br_if 1 (;@1;)
      end
    end
    local.get 3)
  ;; Function 13054
  ;; Public source: skgpu::ganesh::OpsTask::onMakeSkippable() | src/gpu/ganesh/ops/OpsTask.cpp | match: exact
  ;; Initial table slot: 7323
  (func $fn_13054 (type 0) (param i32)
    local.get 0
    call $fn_2793
    local.get 0
    i32.const 0
    i32.store offset=112
    local.get 0
    i32.const 0
    i32.store offset=40)
  ;; Function 13055
  ;; Public source: portable::sub_4_ints(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 589
  (func $fn_13055 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.get 12
    v128.load offset=64
    i32x4.sub
    v128.store
    local.get 12
    local.get 12
    v128.load offset=16
    local.get 12
    v128.load offset=80
    i32x4.sub
    v128.store offset=16
    local.get 12
    local.get 12
    v128.load offset=32
    local.get 12
    v128.load offset=96
    i32x4.sub
    v128.store offset=32
    local.get 12
    local.get 12
    v128.load offset=48
    local.get 12
    v128.load offset=112
    i32x4.sub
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
  ;; Function 13056
  ;; Initial table slot: 7325
  (func $fn_13056 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 2
    global.set 0
    i32.const 1
    local.set 5
    block  ;; label = @1
      local.get 0
      i32.load offset=1972
      local.tee 3
      local.get 0
      i32.load offset=112
      local.tee 4
      i32.or
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i64.load32_s offset=2020
      local.get 0
      i64.load32_s offset=2012
      i64.sub
      local.tee 12
      i64.const 0
      i64.gt_s
      local.get 0
      i64.load32_s offset=2024
      local.get 0
      i64.load32_s offset=2016
      i64.sub
      local.tee 13
      i64.const 0
      i64.gt_s
      i32.and
      local.get 12
      local.get 13
      i64.or
      i64.const 2147483648
      i64.lt_u
      i32.and
      i32.eqz
      local.get 4
      i32.const 2
      i32.ne
      i32.and
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      i32.const 1984
      i32.add
      i32.store offset=200
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=28
          i32.const 0
          i32.gt_s
          if  ;; label = @4
            local.get 0
            i32.load offset=24
            i32.load
            local.tee 4
            if  ;; label = @5
              local.get 4
              i32.const 1
              i32.atomic.rmw.add offset=4
              drop
              local.get 0
              i32.load offset=1972
              local.set 3
            end
            local.get 0
            i32.load offset=108
            local.set 5
            local.get 2
            local.get 0
            i32.load16_u offset=106
            i32.store16 offset=76
            local.get 2
            local.get 5
            i32.store offset=72
            local.get 2
            local.get 4
            i32.store offset=68
            local.get 3
            i32.eqz
            if  ;; label = @5
              i32.const 1
              local.set 5
              br 3 (;@2;)
            end
            local.get 0
            i32.load offset=1968
            local.tee 4
            local.get 3
            i32.const 72
            i32.mul
            i32.add
            local.set 7
            local.get 2
            i32.const 20
            i32.add
            local.set 8
            i32.const 1
            local.set 5
            loop  ;; label = @5
              local.get 4
              i32.load
              local.tee 3
              if  ;; label = @6
                local.get 0
                i32.load offset=112
                local.set 9
                local.get 0
                i32.load offset=164
                local.set 10
                local.get 0
                i32.load8_u offset=104
                local.set 6
                local.get 4
                i32.load offset=52
                local.set 11
                local.get 2
                local.get 3
                i32.store
                local.get 2
                local.get 2
                i32.const 68
                i32.add
                local.tee 3
                i32.store offset=4
                local.get 3
                i32.load
                local.tee 3
                if (result i32)  ;; label = @7
                  local.get 3
                  local.get 3
                  i32.load
                  i32.load offset=20
                  call_indirect (type 1)
                else
                  i32.const 0
                end
                local.set 3
                local.get 2
                i32.const 0
                i32.store offset=56
                local.get 2
                i64.const 2305843009750564864
                i64.store offset=48 align=4
                local.get 2
                v128.const i32x4 0x00000000 0x00000000 0xe0000000 0xe0000000
                v128.store offset=32 align=4
                local.get 2
                i32.const 12816
                i32.store16 offset=28
                local.get 2
                i64.const 0
                i64.store offset=20 align=4
                local.get 2
                local.get 11
                i32.store offset=16
                local.get 2
                local.get 6
                i32.store8 offset=12
                local.get 2
                local.get 3
                i32.store offset=8
                block  ;; label = @7
                  local.get 8
                  local.get 4
                  i32.const 12
                  i32.add
                  i32.eq
                  br_if 0 (;@7;)
                  local.get 4
                  i32.load offset=12
                  local.tee 6
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 6
                  i32.const 1
                  i32.atomic.rmw.add offset=4
                  drop
                  local.get 2
                  i32.load offset=20
                  local.set 3
                  local.get 2
                  local.get 6
                  i32.store offset=20
                  local.get 3
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 3
                  i32.const -1
                  i32.atomic.rmw.add offset=4
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 3
                  local.get 3
                  i32.load
                  i32.load offset=4
                  call_indirect (type 0)
                end
                local.get 2
                local.get 4
                i32.load offset=16
                i32.store offset=24
                local.get 2
                local.get 4
                i32.load16_u offset=20
                i32.store16 offset=28
                local.get 2
                local.get 4
                i64.load offset=24 align=4
                i64.store offset=32 align=4
                local.get 2
                local.get 4
                v128.load offset=32 align=4
                v128.store offset=40 align=4
                local.get 4
                i32.load offset=48
                local.set 3
                local.get 2
                local.get 10
                i32.store offset=60
                local.get 2
                local.get 9
                i32.store offset=64
                local.get 2
                local.get 3
                i32.store offset=56
                local.get 1
                local.get 2
                i32.store offset=196
                local.get 4
                i32.load
                local.tee 3
                local.get 1
                local.get 3
                i32.load
                i32.load offset=24
                call_indirect (type 3)
                local.set 6
                local.get 1
                i32.const 0
                i32.store offset=196
                block  ;; label = @7
                  local.get 2
                  i32.load offset=20
                  local.tee 3
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 3
                  i32.const -1
                  i32.atomic.rmw.add offset=4
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 3
                  local.get 3
                  i32.load
                  i32.load offset=4
                  call_indirect (type 0)
                end
                local.get 5
                local.get 6
                i32.and
                local.set 5
              end
              local.get 7
              local.get 4
              i32.const 72
              i32.add
              local.tee 4
              i32.ne
              br_if 0 (;@5;)
            end
            br 1 (;@3;)
          end
          unreachable
        end
        local.get 2
        i32.load offset=68
        local.set 4
      end
      local.get 1
      i32.const 0
      i32.store offset=200
      local.get 4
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
    local.get 2
    i32.const 80
    i32.add
    global.set 0
    local.get 5
    i32.const 1
    i32.and)
  ;; Function 13057
  ;; Initial table slot: 7324
  (func $fn_13057 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i64 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=1972
        local.tee 3
        local.get 0
        i32.load offset=112
        local.tee 2
        i32.or
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i64.load32_s offset=2020
        local.get 0
        i64.load32_s offset=2012
        i64.sub
        local.tee 6
        i64.const 0
        i64.gt_s
        local.get 0
        i64.load32_s offset=2024
        local.get 0
        i64.load32_s offset=2016
        i64.sub
        local.tee 7
        i64.const 0
        i64.gt_s
        i32.and
        local.get 6
        local.get 7
        i64.or
        i64.const 2147483648
        i64.lt_u
        i32.and
        i32.eqz
        local.get 2
        i32.const 2
        i32.ne
        i32.and
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=28
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=24
        i32.load
        local.tee 2
        if  ;; label = @3
          local.get 2
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
          local.get 0
          i32.load offset=1972
          local.set 3
        end
        local.get 0
        i32.load offset=108
        local.set 5
        local.get 4
        local.get 0
        i32.load16_u offset=106
        i32.store16 offset=12
        local.get 4
        local.get 5
        i32.store offset=8
        local.get 4
        local.get 2
        i32.store offset=4
        local.get 3
        if  ;; label = @3
          local.get 0
          i32.load offset=1968
          local.tee 2
          local.get 3
          i32.const 72
          i32.mul
          i32.add
          local.set 5
          loop  ;; label = @4
            local.get 2
            i32.load
            local.tee 3
            if  ;; label = @5
              local.get 3
              local.get 1
              local.get 4
              i32.const 4
              i32.add
              local.get 2
              i32.load offset=52
              local.get 2
              i32.const 12
              i32.add
              local.get 0
              i32.load offset=164
              local.get 0
              i32.load offset=112
              local.get 3
              i32.load
              i32.load offset=20
              call_indirect (type 13)
            end
            local.get 2
            i32.const 72
            i32.add
            local.tee 2
            local.get 5
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 4
          i32.load offset=4
          local.set 2
        end
        local.get 2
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
        i32.load offset=4
        call_indirect (type 0)
      end
      local.get 4
      i32.const 16
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 13058
  ;; Public source: skgpu::ganesh::OpsTask::endFlush(GrDrawingManager*) | src/gpu/ganesh/ops/OpsTask.cpp | match: exact
  ;; Initial table slot: 7318
  (func $fn_13058 (type 2) (param i32 i32)
    local.get 0
    i32.const 0
    i32.store offset=140
    local.get 0
    call $fn_2793
    local.get 0
    i32.const 0
    i32.store offset=1988
    local.get 0
    i32.const 0
    i32.store offset=40
    local.get 0
    i32.const 0
    i32.store offset=100)
  ;; Function 13059
  ;; Public source: decltype(fp(nullptr)) SkArenaAlloc::make<GrAppliedClip* SkArenaAlloc::make<GrAppliedClip, GrAppliedClip>(GrAppliedClip&&)::'lambda'(void*)>(GrAppliedClip&&)::'lambda'(char*)::__invoke(char*) | src/gpu/ganesh/ops/OpsTask.cpp | match: exact
  ;; Initial table slot: 7315
  (func $fn_13059 (type 1) (param i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.const 9
    i32.sub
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
      i32.load offset=4
      call_indirect (type 0)
    end
    block  ;; label = @1
      local.get 0
      i32.const 33
      i32.sub
      i32.load
      i32.const 2
      i32.lt_s
      br_if 0 (;@1;)
      local.get 0
      i32.const 29
      i32.sub
      i32.load
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load
      i32.const 1
      i32.sub
      local.tee 2
      i32.store
      local.get 2
      br_if 0 (;@1;)
      local.get 1
      call $free
    end
    local.get 0
    i32.const 61
    i32.sub)
  ;; Function 13060
  ;; Initial table slot: 7317
  (func $fn_13060 (type 0) (param i32)
    local.get 0
    call $fn_2792
    call $free)
  ;; Function 13061
  ;; Public source: portable::sub_3_ints(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 588
  (func $fn_13061 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.get 12
    v128.load offset=48
    i32x4.sub
    v128.store
    local.get 12
    local.get 12
    v128.load offset=16
    local.get 12
    v128.load offset=64
    i32x4.sub
    v128.store offset=16
    local.get 12
    local.get 12
    v128.load offset=32
    local.get 12
    v128.load offset=80
    i32x4.sub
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
  ;; Function 13062
  ;; Initial table slot: 7314
  (func $fn_13062 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    local.get 1
    i32.store offset=12
    local.get 2
    local.get 0
    i32.store offset=8
    local.get 2
    local.get 2
    i64.load offset=8 align=4
    i64.store
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      i32.const 1868560
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1868560
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 28
      call $allocate_or_abort_207
      local.tee 0
      i32.const 0
      i32.store offset=12
      local.get 0
      i64.const 0
      i64.store offset=4 align=4
      local.get 0
      i32.const 4
      i32.store
      local.get 0
      i32.const 0
      i32.store offset=24
      local.get 0
      i32.const 0
      i32.store8 offset=20
      local.get 0
      i32.const 1
      i32.store offset=16
      i32.const 1868556
      local.get 0
      i32.store
      i32.const 1868560
      i32.const 257
      i32.store16 align=1
    end
    i32.const 1868556
    i32.load
    local.tee 0
    i32.const 16
    i32.add
    local.set 5
    local.get 0
    i32.const 1
    i32.atomic.rmw.sub offset=16
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 5
      call $fn_253
    end
    local.get 0
    i32.load offset=12
    local.tee 3
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      loop  ;; label = @2
        local.get 2
        i32.load offset=4
        local.get 0
        i32.load offset=4
        local.get 6
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.tee 1
        i32.load offset=24
        i32.eq
        if  ;; label = @3
          local.get 4
          local.get 2
          i64.load align=4
          i64.store offset=8
          local.get 1
          i32.const 12
          i32.add
          local.set 3
          local.get 1
          i32.const 1
          i32.atomic.rmw.sub offset=12
          i32.const 0
          i32.le_s
          if  ;; label = @4
            local.get 3
            call $fn_253
          end
          local.get 1
          local.get 4
          i32.const 8
          i32.add
          call $fn_281
          local.get 1
          i32.const 1
          i32.atomic.rmw.add offset=12
          i32.const 0
          i32.lt_s
          if  ;; label = @4
            local.get 3
            i32.const 1
            call $fn_255
          end
          local.get 0
          i32.load offset=12
          local.set 3
        end
        local.get 6
        i32.const 1
        i32.add
        local.tee 6
        local.get 3
        i32.lt_s
        br_if 0 (;@2;)
      end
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
    end
    local.get 4
    i32.const 16
    i32.add
    global.set 0
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 13063
  ;; Public source: portable::sub_2_ints(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 587
  (func $fn_13063 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.get 12
    v128.load offset=32
    i32x4.sub
    v128.store
    local.get 12
    local.get 12
    v128.load offset=16
    local.get 12
    v128.load offset=48
    i32x4.sub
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
  ;; Function 13064
  ;; Initial table slot: 7312
  (func $fn_13064 (type 0) (param i32)
    local.get 0
    call $fn_2795)
  ;; Function 13065
  ;; Public source: GrAtlasManager::postFlush(skgpu::Token) | src/gpu/ganesh/text/GrAtlasManager.cpp | match: exact
  ;; Initial table slot: 7311
  (func $fn_13065 (type 41) (param i32 i64)
    (local i32)
    local.get 0
    i32.load offset=20
    local.tee 2
    if  ;; label = @1
      local.get 2
      local.get 1
      call $fn_2195
    end
    local.get 0
    i32.load offset=24
    local.tee 2
    if  ;; label = @1
      local.get 2
      local.get 1
      call $fn_2195
    end
    local.get 0
    i32.load offset=28
    local.tee 0
    if  ;; label = @1
      local.get 0
      local.get 1
      call $fn_2195
    end)
  ;; Function 13066
  ;; Public source: GrAtlasManager::preFlush(GrOnFlushResourceProvider*) | src/gpu/ganesh/text/GrAtlasManager.cpp | match: exact
  ;; Initial table slot: 7310
  (func $fn_13066 (type 3) (param i32 i32) (result i32)
    local.get 0
    i32.load offset=20
    drop
    local.get 0
    i32.load offset=24
    drop
    local.get 0
    i32.load offset=28
    drop
    i32.const 1)
  ;; Function 13067
  ;; Initial table slot: 7309
  (func $fn_13067 (type 0) (param i32)
    local.get 0
    call $fn_6414
    call $free)
  ;; Function 13068
  ;; Public source: std::__2::__function::__func<SkTaskGroup::add(std::__2::function<void ()>, int)::$_0, std::__2::allocator<SkTaskGroup::add(std::__2::function<void ()>, int)::$_0>, void ()>::operator()() | src/core/SkTaskGroup.cpp | match: likely
  ;; Initial table slot: 7307
  (func $fn_13068 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.load offset=32
    local.tee 1
    i32.eqz
    if  ;; label = @1
      call $fn_237
      unreachable
    end
    local.get 0
    i32.load offset=8
    local.get 1
    local.get 1
    i32.load
    i32.load offset=24
    call_indirect (type 0)
    i32.const -1
    i32.atomic.rmw.add
    drop)
  ;; Function 13069
  ;; Public source: portable::sub_int(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 586
  (func $fn_13069 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.get 12
    v128.load offset=16
    i32x4.sub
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
  ;; Function 13070
  ;; Public source: std::__2::__function::__func<SkTaskGroup::add(std::__2::function<void ()>, int)::$_0, std::__2::allocator<SkTaskGroup::add(std::__2::function<void ()>, int)::$_0>, void ()>::destroy_deallocate() | src/core/SkTaskGroup.cpp | match: exact
  ;; Initial table slot: 7306
  (func $fn_13070 (type 0) (param i32)
    (local i32 i32)
    i32.const 16
    local.set 2
    block  ;; label = @1
      local.get 0
      i32.load offset=32
      local.tee 1
      local.get 0
      i32.const 16
      i32.add
      i32.ne
      if  ;; label = @2
        i32.const 20
        local.set 2
        local.get 1
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 1
      local.get 1
      i32.load
      local.get 2
      i32.add
      i32.load
      call_indirect (type 0)
    end
    local.get 0
    call $free)
  ;; Function 13071
  ;; Public source: std::__2::__function::__func<SkTaskGroup::add(std::__2::function<void ()>, int)::$_0, std::__2::allocator<SkTaskGroup::add(std::__2::function<void ()>, int)::$_0>, void ()>::destroy() | src/core/SkTaskGroup.cpp | match: likely
  ;; Initial table slot: 7305
  (func $fn_13071 (type 0) (param i32)
    (local i32 i32)
    i32.const 16
    local.set 2
    block  ;; label = @1
      local.get 0
      i32.load offset=32
      local.tee 1
      local.get 0
      i32.const 16
      i32.add
      i32.ne
      if  ;; label = @2
        i32.const 20
        local.set 2
        local.get 1
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 1
      local.get 1
      i32.load
      local.get 2
      i32.add
      i32.load
      call_indirect (type 0)
    end)
  ;; Function 13072
  ;; Public source: std::__2::__function::__func<SkTaskGroup::add(std::__2::function<void ()>, int)::$_0, std::__2::allocator<SkTaskGroup::add(std::__2::function<void ()>, int)::$_0>, void ()>::__clone(std::__2::__function::__base<void ()>*) const | src/core/SkTaskGroup.cpp | match: likely
  ;; Initial table slot: 7304
  (func $fn_13072 (type 2) (param i32 i32)
    (local i32)
    local.get 1
    i32.const 1839060
    i32.store
    local.get 1
    local.get 0
    i32.load offset=8
    i32.store offset=8
    local.get 0
    i32.load offset=32
    local.tee 2
    i32.eqz
    if  ;; label = @1
      local.get 1
      i32.const 0
      i32.store offset=32
      return
    end
    local.get 0
    i32.const 16
    i32.add
    local.get 2
    i32.eq
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.const 16
      i32.add
      local.tee 1
      i32.store offset=32
      local.get 0
      i32.load offset=32
      local.tee 0
      local.get 1
      local.get 0
      i32.load
      i32.load offset=12
      call_indirect (type 2)
      return
    end
    local.get 1
    local.get 2
    local.get 2
    i32.load
    i32.load offset=8
    call_indirect (type 1)
    i32.store offset=32)
  ;; Function 13073
  ;; Public source: std::__2::__function::__func<SkTaskGroup::add(std::__2::function<void ()>, int)::$_0, std::__2::allocator<SkTaskGroup::add(std::__2::function<void ()>, int)::$_0>, void ()>::__clone() const | src/core/SkTaskGroup.cpp | match: likely
  ;; Initial table slot: 7303
  (func $fn_13073 (type 1) (param i32) (result i32)
    (local i32 i32)
    i32.const 40
    call $allocate_or_abort_207
    local.tee 1
    i32.const 1839060
    i32.store
    local.get 1
    local.get 0
    i32.load offset=8
    i32.store offset=8
    local.get 0
    i32.load offset=32
    local.tee 2
    i32.eqz
    if  ;; label = @1
      local.get 1
      i32.const 0
      i32.store offset=32
      local.get 1
      return
    end
    local.get 0
    i32.const 16
    i32.add
    local.get 2
    i32.eq
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.const 16
      i32.add
      local.tee 0
      i32.store offset=32
      local.get 2
      local.get 0
      local.get 2
      i32.load
      i32.load offset=12
      call_indirect (type 2)
      local.get 1
      return
    end
    local.get 1
    local.get 2
    local.get 2
    i32.load
    i32.load offset=8
    call_indirect (type 1)
    i32.store offset=32
    local.get 1)
  ;; Function 13074
  ;; Public source: std::__2::__function::__func<SkTaskGroup::add(std::__2::function<void ()>, int)::$_0, std::__2::allocator<SkTaskGroup::add(std::__2::function<void ()>, int)::$_0>, void ()>::~__func() | match: likely
  ;; Initial table slot: 7302
  (func $fn_13074 (type 0) (param i32)
    (local i32 i32)
    local.get 0
    i32.const 1839060
    i32.store
    i32.const 16
    local.set 2
    block  ;; label = @1
      local.get 0
      i32.load offset=32
      local.tee 1
      local.get 0
      i32.const 16
      i32.add
      i32.ne
      if  ;; label = @2
        i32.const 20
        local.set 2
        local.get 1
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 1
      local.get 1
      i32.load
      local.get 2
      i32.add
      i32.load
      call_indirect (type 0)
    end
    local.get 0
    call $free)
  ;; Function 13075
  ;; Public source: std::__2::__function::__func<SkTaskGroup::add(std::__2::function<void ()>, int)::$_0, std::__2::allocator<SkTaskGroup::add(std::__2::function<void ()>, int)::$_0>, void ()>::~__func() | src/core/SkTaskGroup.cpp | match: likely
  ;; Initial table slot: 7301
  (func $fn_13075 (type 1) (param i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.const 1839060
    i32.store
    i32.const 16
    local.set 2
    block  ;; label = @1
      local.get 0
      i32.load offset=32
      local.tee 1
      local.get 0
      i32.const 16
      i32.add
      i32.ne
      if  ;; label = @2
        i32.const 20
        local.set 2
        local.get 1
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 1
      local.get 1
      i32.load
      local.get 2
      i32.add
      i32.load
      call_indirect (type 0)
    end
    local.get 0)
  ;; Function 13076
  ;; Public source: portable::sub_n_ints(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 585
  (func $fn_13076 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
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
      i32x4.sub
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
  ;; Function 13077
  ;; Public source: sktext::gpu::TextBlob::~TextBlob() | match: likely
  ;; Initial table slot: 7300
  (func $fn_13077 (type 0) (param i32)
    (local i32 i32)
    local.get 0
    i32.load offset=28
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=28
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=40
      local.set 2
      local.get 1
      i32.const 0
      i32.store offset=40
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      local.get 2
      i32.load
      i32.load
      call_indirect (type 1)
      drop
    end
    local.get 0
    i32.const 16
    i32.add
    call $fn_438
    drop
    local.get 0
    call $free)
  ;; Function 13078
  ;; Public source: sktext::gpu::TextBlob::~TextBlob() | src/text/gpu/TextBlob.cpp | match: exact
  ;; Initial table slot: 7299
  (func $fn_13078 (type 1) (param i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.load offset=28
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=28
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=40
      local.set 2
      local.get 1
      i32.const 0
      i32.store offset=40
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      local.get 2
      i32.load
      i32.load
      call_indirect (type 1)
      drop
    end
    local.get 0
    i32.const 16
    i32.add
    call $fn_438
    drop
    local.get 0)
  ;; Function 13079
  ;; Public source: sktext::gpu::SlugImpl::sourceBoundsWithOrigin() const | src/text/gpu/SlugImpl.cpp | match: exact
  ;; Initial table slot: 7296
  (func $fn_13079 (type 2) (param i32 i32)
    (local i64)
    local.get 0
    local.get 1
    v128.load offset=28 align=4
    local.get 1
    i64.load offset=44 align=4
    local.tee 2
    i32.wrap_i64
    i32x4.splat
    local.get 2
    i64.const 32
    i64.shr_u
    i32.wrap_i64
    i32x4.replace_lane 1
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    i8x16.shuffle 0 1 2 3 4 5 6 7 0 1 2 3 4 5 6 7
    f32x4.add
    v128.store align=4)
  ;; Function 13080
  ;; Initial table slot: 7295
  (func $fn_13080 (type 2) (param i32 i32)
    local.get 0
    local.get 1
    v128.load offset=28 align=4
    v128.store align=4)
  ;; Function 13081
  ;; Public source: sktext::gpu::SlugImpl::~SlugImpl() | match: likely
  ;; Initial table slot: 7294
  (func $fn_13081 (type 0) (param i32)
    (local i32 i32)
    local.get 0
    i32.load offset=24
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=24
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=40
      local.set 2
      local.get 1
      i32.const 0
      i32.store offset=40
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      local.get 2
      i32.load
      i32.load
      call_indirect (type 1)
      drop
    end
    local.get 0
    i32.const 12
    i32.add
    call $fn_438
    drop
    local.get 0
    call $free)
  ;; Function 13082
  ;; Public source: sktext::gpu::SlugImpl::~SlugImpl() | src/text/gpu/SlugImpl.cpp | match: exact
  ;; Initial table slot: 7293
  (func $fn_13082 (type 1) (param i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.load offset=24
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=24
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=40
      local.set 2
      local.get 1
      i32.const 0
      i32.store offset=40
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      local.get 2
      i32.load
      i32.load
      call_indirect (type 1)
      drop
    end
    local.get 0
    i32.const 12
    i32.add
    call $fn_438
    drop
    local.get 0)
  ;; Function 13083
  ;; Public source: portable::sub_4_floats(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 584
  (func $fn_13083 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.get 12
    v128.load offset=64
    f32x4.sub
    v128.store
    local.get 12
    local.get 12
    v128.load offset=16
    local.get 12
    v128.load offset=80
    f32x4.sub
    v128.store offset=16
    local.get 12
    local.get 12
    v128.load offset=32
    local.get 12
    v128.load offset=96
    f32x4.sub
    v128.store offset=32
    local.get 12
    local.get 12
    v128.load offset=48
    local.get 12
    v128.load offset=112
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
  ;; Function 13084
  ;; Public source: sktext::gpu::SlugImpl::doFlatten(SkWriteBuffer&) const | src/text/gpu/SlugImpl.cpp | match: exact
  ;; Initial table slot: 7297
  (func $fn_13084 (type 2) (param i32 i32)
    (local i32 i32)
    local.get 1
    local.get 0
    i32.const 28
    i32.add
    local.get 1
    i32.load
    i32.load offset=88
    call_indirect (type 2)
    local.get 1
    local.get 0
    i32.const 44
    i32.add
    local.get 1
    i32.load
    i32.load offset=64
    call_indirect (type 2)
    local.get 0
    i32.load offset=24
    i32.load offset=40
    local.tee 2
    if  ;; label = @1
      loop  ;; label = @2
        local.get 2
        local.get 2
        i32.load
        i32.load offset=12
        call_indirect (type 1)
        local.get 3
        i32.add
        local.set 3
        local.get 2
        i32.load offset=4
        local.tee 2
        br_if 0 (;@2;)
      end
    end
    local.get 1
    local.get 3
    local.get 1
    i32.load
    i32.load offset=28
    call_indirect (type 2)
    i32.const 0
    local.set 2
    local.get 1
    local.get 0
    i32.load offset=24
    local.tee 0
    local.get 1
    i32.load
    i32.load offset=80
    call_indirect (type 2)
    local.get 0
    i32.load offset=40
    local.tee 3
    if  ;; label = @1
      loop  ;; label = @2
        local.get 2
        i32.const 1
        i32.add
        local.set 2
        local.get 3
        i32.load offset=4
        local.tee 3
        br_if 0 (;@2;)
      end
    end
    local.get 1
    local.get 2
    local.get 1
    i32.load
    i32.load offset=28
    call_indirect (type 2)
    local.get 0
    i32.load offset=40
    local.tee 2
    if  ;; label = @1
      loop  ;; label = @2
        local.get 1
        local.get 2
        local.get 2
        i32.load
        i32.load offset=28
        call_indirect (type 1)
        local.get 1
        i32.load
        i32.load offset=28
        call_indirect (type 2)
        local.get 2
        local.get 1
        local.get 2
        i32.load
        i32.load offset=32
        call_indirect (type 2)
        local.get 2
        i32.load offset=4
        local.tee 2
        br_if 0 (;@2;)
      end
    end)
  ;; Function 13085
  ;; Public source: (anonymous namespace)::DrawableSubRun::doFlatten(SkWriteBuffer&) const | src/text/gpu/SubRunContainer.cpp | match: exact
  ;; Initial table slot: 7292
  (func $fn_13085 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    i32.const 28
    i32.add
    local.get 1
    call $fn_3537
    local.get 1
    local.get 0
    f32.load offset=8
    local.get 1
    i32.load
    i32.load offset=20
    call_indirect (type 20)
    local.get 3
    local.get 0
    i64.load offset=12 align=4
    local.tee 7
    i64.store offset=8 align=4
    local.get 1
    i32.load
    i32.load offset=68
    local.set 2
    local.get 3
    local.get 7
    i64.store
    local.get 1
    local.get 3
    local.get 2
    call_indirect (type 2)
    block  ;; label = @1
      local.get 0
      i32.load offset=24
      local.tee 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=20
      local.tee 2
      local.set 0
      local.get 4
      i32.const 3
      i32.and
      local.tee 6
      if  ;; label = @2
        loop  ;; label = @3
          local.get 1
          local.get 0
          i32.load16_u offset=4
          local.get 1
          i32.load
          i32.load offset=28
          call_indirect (type 2)
          local.get 0
          i32.const 8
          i32.add
          local.set 0
          local.get 5
          i32.const 1
          i32.add
          local.tee 5
          local.get 6
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 4
      i32.const 1
      i32.sub
      i32.const 536870911
      i32.and
      i32.const 3
      i32.lt_u
      br_if 0 (;@1;)
      local.get 2
      local.get 4
      i32.const 3
      i32.shl
      i32.add
      local.set 2
      loop  ;; label = @2
        local.get 1
        local.get 0
        i32.load16_u offset=4
        local.get 1
        i32.load
        i32.load offset=28
        call_indirect (type 2)
        local.get 1
        local.get 0
        i32.load16_u offset=12
        local.get 1
        i32.load
        i32.load offset=28
        call_indirect (type 2)
        local.get 1
        local.get 0
        i32.load16_u offset=20
        local.get 1
        i32.load
        i32.load offset=28
        call_indirect (type 2)
        local.get 1
        local.get 0
        i32.load16_u offset=28
        local.get 1
        i32.load
        i32.load offset=28
        call_indirect (type 2)
        local.get 0
        i32.const 32
        i32.add
        local.tee 0
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 13086
  ;; Public source: (anonymous namespace)::DrawableSubRun::unflattenSize() const | src/text/gpu/SubRunContainer.cpp | match: exact
  ;; Initial table slot: 7288
  (func $fn_13086 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=24
    local.get 0
    i32.load offset=16
    i32.add
    i32.const 3
    i32.shl
    i32.const 40
    i32.add)
  ;; Function 13087
  ;; Public source: (anonymous namespace)::DrawableSubRun::draw(SkCanvas*, SkPoint, SkPaint const&, sk_sp<SkRefCnt>, std::__2::function<void (sktext::gpu::AtlasSubRun const*, SkPoint, SkPaint const&, sk_sp<SkRefCnt>, sktext::gpu::RendererData)> const&) const | src/text/gpu/SubRunContainer.cpp | match: likely
  ;; Initial table slot: 7287
  (func $fn_13087 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i64 f32 f32 f32)
    global.get 0
    i32.const 112
    i32.sub
    local.tee 4
    global.set 0
    local.get 2
    i64.load align=4
    local.tee 12
    i64.const 32
    i64.shr_u
    i32.wrap_i64
    f32.reinterpret_i32
    local.set 14
    local.get 12
    i32.wrap_i64
    f32.reinterpret_i32
    local.set 15
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.atomic.load8_u offset=36
          br_table 0 (;@3;) 1 (;@2;) 2 (;@1;) 1 (;@2;)
        end
        local.get 0
        i32.const 0
        i32.const 1
        i32.atomic.rmw8.cmpxchg_u offset=36
        br_if 0 (;@2;)
        local.get 0
        i32.const 28
        i32.add
        call $fn_2633
        local.set 2
        local.get 4
        local.get 0
        i64.load offset=20 align=4
        local.tee 12
        i64.store
        local.get 4
        local.get 12
        i64.store offset=64
        i32.const 0
        local.set 5
        global.get 0
        i32.const 16
        i32.sub
        local.tee 6
        global.set 0
        local.get 2
        i32.const 236
        i32.add
        local.set 7
        local.get 2
        i32.const 1
        i32.atomic.rmw.sub offset=236
        i32.const 0
        i32.le_s
        if  ;; label = @3
          local.get 7
          call $fn_253
        end
        local.get 2
        i32.const 0
        i32.store offset=276
        local.get 4
        i32.load offset=4
        local.tee 8
        if  ;; label = @3
          local.get 4
          i32.load
          local.tee 5
          local.get 8
          i32.const 3
          i32.shl
          i32.add
          local.set 10
          local.get 2
          i32.const 280
          i32.add
          local.set 11
          loop  ;; label = @4
            local.get 6
            local.get 2
            i32.const 0
            local.get 5
            i32.load16_u offset=4
            i32.const 2
            i32.shl
            call $fn_1051
            local.get 2
            i32.load offset=260
            local.get 6
            i64.load32_u
            local.get 6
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
            local.tee 8
            local.get 11
            local.get 2
            i32.load offset=272
            call $fn_3563
            if  ;; label = @5
              local.get 2
              local.get 8
              i32.load offset=16
              local.tee 9
              i32.load8_u offset=8
              i32.const 1
              i32.eq
              if (result i32)  ;; label = @6
                local.get 9
                i32.load offset=4
              else
                i32.const 0
              end
              local.tee 9
              local.get 9
              i32.load
              i32.load offset=32
              call_indirect (type 1)
              local.get 2
              i32.load offset=276
              i32.add
              i32.store offset=276
            end
            local.get 8
            i32.load offset=16
            local.tee 9
            i32.load8_u offset=8
            i32.const 1
            i32.eq
            if (result i32)  ;; label = @5
              local.get 9
              i32.load offset=4
            else
              i32.const 0
            end
            drop
            local.get 5
            local.get 8
            i32.load offset=16
            local.tee 8
            i32.load8_u offset=8
            i32.const 1
            i32.eq
            if (result i32)  ;; label = @5
              local.get 8
              i32.load offset=4
            else
              i32.const 0
            end
            i32.store
            local.get 5
            i32.const 8
            i32.add
            local.tee 5
            local.get 10
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 2
          i32.load offset=276
          local.set 5
        end
        local.get 7
        i32.const 1
        i32.atomic.rmw.add
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 7
          i32.const 1
          call $fn_255
        end
        block  ;; label = @3
          local.get 5
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.load offset=232
          local.tee 8
          i32.const 4
          i32.add
          local.set 7
          local.get 8
          i32.const 1
          i32.atomic.rmw.sub offset=4
          i32.const 0
          i32.le_s
          if  ;; label = @4
            local.get 7
            call $fn_253
          end
          local.get 2
          local.get 2
          i32.load offset=308
          local.get 5
          i32.add
          i32.store offset=308
          local.get 2
          i32.load8_u offset=312
          i32.eqz
          if  ;; label = @4
            local.get 2
            i32.load offset=232
            local.tee 2
            local.get 2
            i32.load offset=40
            local.get 5
            i32.add
            i32.store offset=40
          end
          local.get 7
          i32.const 1
          i32.atomic.rmw.add
          i32.const 0
          i32.ge_s
          br_if 0 (;@3;)
          local.get 7
          i32.const 1
          call $fn_255
        end
        local.get 6
        i32.const 16
        i32.add
        global.set 0
        local.get 0
        i32.const 2
        i32.atomic.store8 offset=36
        br 1 (;@1;)
      end
      loop  ;; label = @2
        local.get 0
        i32.atomic.load8_u offset=36
        i32.const 2
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 0
    f32.load offset=8
    local.set 13
    local.get 4
    i64.const 69784829952
    i64.store offset=96
    local.get 4
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store offset=80
    local.get 4
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store offset=64
    local.get 4
    i32.const -64
    i32.sub
    local.tee 2
    local.get 13
    local.get 13
    call $fn_462
    local.get 2
    local.get 15
    local.get 14
    call $fn_397
    block  ;; label = @1
      local.get 0
      i32.load offset=16
      local.tee 2
      if  ;; label = @2
        local.get 0
        i32.load offset=12
        local.tee 5
        local.get 2
        i32.const 3
        i32.shl
        i32.add
        local.set 8
        local.get 0
        i32.const 28
        i32.add
        local.set 10
        i32.const 0
        local.set 2
        loop  ;; label = @3
          local.get 2
          local.get 0
          i32.load offset=24
          i32.ge_u
          br_if 2 (;@1;)
          block  ;; label = @4
            local.get 0
            i32.load offset=20
            local.get 2
            i32.const 3
            i32.shl
            i32.add
            i32.load
            local.tee 6
            i32.eqz
            if  ;; label = @5
              local.get 10
              call $fn_2633
              i32.load offset=304
              local.tee 6
              i32.eqz
              br_if 1 (;@4;)
              local.get 6
              local.get 6
              i32.load
              i32.load offset=12
              call_indirect (type 0)
              br 1 (;@4;)
            end
            local.get 4
            local.get 4
            i64.load offset=96
            i64.store offset=56
            local.get 4
            local.get 4
            v128.load offset=80
            v128.store offset=40 align=8
            local.get 4
            local.get 4
            v128.load offset=64
            v128.store offset=24 align=8
            local.get 4
            i32.const 24
            i32.add
            local.get 5
            f32.load
            local.get 5
            f32.load offset=4
            call $fn_397
            local.get 1
            if (result i32)  ;; label = @5
              local.get 1
              i32.load offset=2620
            else
              i32.const 0
            end
            local.set 11
            local.get 4
            i32.const 8
            i32.add
            local.tee 7
            local.get 6
            local.get 6
            i32.load
            i32.load offset=28
            call_indirect (type 2)
            local.get 4
            i32.const 24
            i32.add
            local.tee 9
            local.get 7
            local.get 7
            call $fn_259
            drop
            local.get 1
            local.get 7
            local.get 3
            call $fn_1344
            drop
            local.get 6
            local.get 1
            local.get 9
            call $fn_2521
            local.get 1
            local.get 11
            call $fn_578
          end
          local.get 2
          i32.const 1
          i32.add
          local.set 2
          local.get 5
          i32.const 8
          i32.add
          local.tee 5
          local.get 8
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 4
      i32.const 112
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 13088
  ;; Public source: (anonymous namespace)::DrawableSubRun::~DrawableSubRun() | match: likely
  ;; Initial table slot: 7286
  (func $fn_13088 (type 0) (param i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    i32.const 1838920
    i32.store
    local.get 0
    i32.load8_u offset=32
    local.tee 1
    i32.const 255
    i32.ne
    if  ;; label = @1
      local.get 2
      i32.const 15
      i32.add
      local.get 0
      i32.const 28
      i32.add
      local.get 1
      i32.const 2
      i32.shl
      i32.const 1838956
      i32.add
      i32.load
      call_indirect (type 2)
    end
    local.get 0
    i32.const 255
    i32.store8 offset=32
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
    local.get 0
    call $free
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 13089
  ;; Public source: (anonymous namespace)::DrawableSubRun::~DrawableSubRun() | src/text/gpu/SubRunContainer.cpp | match: exact
  ;; Initial table slot: 7285
  (func $fn_13089 (type 1) (param i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    i32.const 1838920
    i32.store
    local.get 0
    i32.load8_u offset=32
    local.tee 1
    i32.const 255
    i32.ne
    if  ;; label = @1
      local.get 2
      i32.const 15
      i32.add
      local.get 0
      i32.const 28
      i32.add
      local.get 1
      i32.const 2
      i32.shl
      i32.const 1838956
      i32.add
      i32.load
      call_indirect (type 2)
    end
    local.get 0
    i32.const 255
    i32.store8 offset=32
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
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    local.get 0)
  ;; Function 13090
  ;; Public source: portable::sub_3_floats(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 583
  (func $fn_13090 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.get 12
    v128.load offset=48
    f32x4.sub
    v128.store
    local.get 12
    local.get 12
    v128.load offset=16
    local.get 12
    v128.load offset=64
    f32x4.sub
    v128.store offset=16
    local.get 12
    local.get 12
    v128.load offset=32
    local.get 12
    v128.load offset=80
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
  ;; Function 13091
  ;; Public source: (anonymous namespace)::PathSubRun::doFlatten(SkWriteBuffer&) const | src/text/gpu/SubRunContainer.cpp | match: exact
  ;; Initial table slot: 7284
  (func $fn_13091 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    i32.const 32
    i32.add
    local.get 1
    call $fn_3537
    local.get 1
    local.get 0
    i32.load8_u offset=28
    local.get 1
    i32.load
    i32.load offset=16
    call_indirect (type 2)
    local.get 1
    local.get 0
    f32.load offset=24
    local.get 1
    i32.load
    i32.load offset=20
    call_indirect (type 20)
    local.get 3
    local.get 0
    i64.load offset=16 align=4
    local.tee 7
    i64.store offset=8
    local.get 1
    i32.load
    i32.load offset=68
    local.set 2
    local.get 3
    local.get 7
    i64.store
    local.get 1
    local.get 3
    local.get 2
    call_indirect (type 2)
    block  ;; label = @1
      local.get 0
      i32.load offset=12
      local.tee 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=8
      local.tee 2
      local.set 0
      local.get 4
      i32.const 3
      i32.and
      local.tee 6
      if  ;; label = @2
        loop  ;; label = @3
          local.get 1
          local.get 0
          i32.load16_u offset=8
          local.get 1
          i32.load
          i32.load offset=28
          call_indirect (type 2)
          local.get 0
          i32.const 12
          i32.add
          local.set 0
          local.get 5
          i32.const 1
          i32.add
          local.tee 5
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
      i32.const 3
      i32.lt_u
      br_if 0 (;@1;)
      local.get 2
      local.get 4
      i32.const 12
      i32.mul
      i32.add
      local.set 2
      loop  ;; label = @2
        local.get 1
        local.get 0
        i32.load16_u offset=8
        local.get 1
        i32.load
        i32.load offset=28
        call_indirect (type 2)
        local.get 1
        local.get 0
        i32.load16_u offset=20
        local.get 1
        i32.load
        i32.load offset=28
        call_indirect (type 2)
        local.get 1
        local.get 0
        i32.load16_u offset=32
        local.get 1
        i32.load
        i32.load offset=28
        call_indirect (type 2)
        local.get 1
        local.get 0
        i32.load16_u offset=44
        local.get 1
        i32.load
        i32.load offset=28
        call_indirect (type 2)
        local.get 0
        i32.const 48
        i32.add
        local.tee 0
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 13092
  ;; Public source: (anonymous namespace)::PathSubRun::unflattenSize() const | src/text/gpu/SubRunContainer.cpp | match: exact
  ;; Initial table slot: 7280
  (func $fn_13092 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=12
    i32.const 12
    i32.mul
    local.get 0
    i32.load offset=20
    i32.const 3
    i32.shl
    i32.add
    i32.const 44
    i32.add)
  ;; Function 13093
  ;; Initial table slot: 7279
  (func $fn_13093 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i64 f32 f32 f32)
    global.get 0
    i32.const 176
    i32.sub
    local.tee 4
    global.set 0
    local.get 2
    i64.load align=4
    local.tee 13
    i64.const 32
    i64.shr_u
    i32.wrap_i64
    f32.reinterpret_i32
    local.set 15
    local.get 13
    i32.wrap_i64
    f32.reinterpret_i32
    local.set 16
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.atomic.load8_u offset=40
          br_table 0 (;@3;) 1 (;@2;) 2 (;@1;) 1 (;@2;)
        end
        local.get 0
        i32.const 0
        i32.const 1
        i32.atomic.rmw8.cmpxchg_u offset=40
        br_if 0 (;@2;)
        local.get 0
        i32.const 32
        i32.add
        local.tee 10
        call $fn_2633
        local.tee 2
        if  ;; label = @3
          local.get 4
          local.get 0
          i64.load offset=8 align=4
          local.tee 13
          i64.store
          local.get 4
          local.get 13
          i64.store offset=120
          i32.const 0
          local.set 5
          global.get 0
          i32.const 16
          i32.sub
          local.tee 8
          global.set 0
          local.get 2
          i32.const 236
          i32.add
          local.set 7
          local.get 2
          i32.const 1
          i32.atomic.rmw.sub offset=236
          i32.const 0
          i32.le_s
          if  ;; label = @4
            local.get 7
            call $fn_253
          end
          local.get 2
          i32.const 0
          i32.store offset=276
          local.get 4
          i32.load offset=4
          local.tee 6
          if  ;; label = @4
            local.get 4
            i32.load
            local.tee 5
            local.get 6
            i32.const 12
            i32.mul
            i32.add
            local.set 11
            local.get 2
            i32.const 280
            i32.add
            local.set 12
            loop  ;; label = @5
              local.get 8
              local.get 2
              i32.const 0
              local.get 5
              i32.load16_u offset=8
              i32.const 2
              i32.shl
              call $fn_1051
              local.get 2
              i32.load offset=260
              local.get 8
              i64.load32_u
              local.get 8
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
              local.tee 6
              local.get 12
              local.get 2
              i32.load offset=272
              call $fn_3565
              if  ;; label = @6
                local.get 2
                local.get 2
                i32.load offset=276
                local.get 6
                i32.load offset=12
                local.tee 9
                i32.const 4
                i32.add
                i32.const 0
                local.get 9
                i32.load8_u offset=12
                select
                i32.load
                local.tee 9
                i32.load offset=40
                i32.const 3
                i32.shl
                local.get 9
                i32.load offset=56
                i32.add
                local.get 9
                i32.load offset=48
                i32.const 2
                i32.shl
                i32.add
                i32.const 8
                i32.add
                i32.add
                i32.store offset=276
              end
              local.get 6
              i32.load offset=12
              local.tee 6
              i32.load8_u offset=12
              drop
              local.get 5
              local.get 6
              i32.const 4
              i32.add
              i32.const 0
              local.get 6
              i32.load8_u offset=12
              select
              call $fn_731
              local.get 5
              i32.const 12
              i32.add
              local.tee 5
              local.get 11
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 2
            i32.load offset=276
            local.set 5
          end
          local.get 7
          i32.const 1
          i32.atomic.rmw.add
          i32.const 0
          i32.lt_s
          if  ;; label = @4
            local.get 7
            i32.const 1
            call $fn_255
          end
          block  ;; label = @4
            local.get 5
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            i32.load offset=232
            local.tee 6
            i32.const 4
            i32.add
            local.set 7
            local.get 6
            i32.const 1
            i32.atomic.rmw.sub offset=4
            i32.const 0
            i32.le_s
            if  ;; label = @5
              local.get 7
              call $fn_253
            end
            local.get 2
            local.get 2
            i32.load offset=308
            local.get 5
            i32.add
            i32.store offset=308
            local.get 2
            i32.load8_u offset=312
            i32.eqz
            if  ;; label = @5
              local.get 2
              i32.load offset=232
              local.tee 2
              local.get 2
              i32.load offset=40
              local.get 5
              i32.add
              i32.store offset=40
            end
            local.get 7
            i32.const 1
            i32.atomic.rmw.add
            i32.const 0
            i32.ge_s
            br_if 0 (;@4;)
            local.get 7
            i32.const 1
            call $fn_255
          end
          local.get 8
          i32.const 16
          i32.add
          global.set 0
          local.get 10
          call $fn_5735
        end
        local.get 0
        i32.const 2
        i32.atomic.store8 offset=40
        br 1 (;@1;)
      end
      loop  ;; label = @2
        local.get 0
        i32.atomic.load8_u offset=40
        i32.const 2
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 4
    i32.const 120
    i32.add
    local.get 3
    call $fn_286
    local.tee 2
    local.get 0
    i32.load8_u offset=28
    local.get 2
    i32.load offset=48
    i32.const -2
    i32.and
    i32.or
    i32.store offset=48
    local.get 2
    i32.load offset=8
    local.set 3
    local.get 0
    f32.load offset=24
    local.set 14
    local.get 4
    i64.const 69784829952
    i64.store offset=112
    local.get 4
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store offset=96
    local.get 4
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store offset=80
    local.get 4
    i32.const 80
    i32.add
    local.tee 5
    local.get 14
    local.get 14
    call $fn_462
    local.get 5
    local.get 16
    local.get 15
    call $fn_397
    local.get 4
    i32.const -64
    i32.sub
    local.get 2
    f32.const 0x1p+0 (;=1;)
    call $via_path_make_stroked_791
    local.set 5
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.load offset=4
        local.get 2
        i32.load
        i32.or
        br_if 0 (;@2;)
        local.get 5
        call $fn_263
        i32.const 1
        i32.ne
        if  ;; label = @3
          local.get 5
          call $fn_263
          br_if 1 (;@2;)
        end
        block  ;; label = @3
          local.get 3
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          i32.const 0
          local.get 3
          i32.load
          i32.load offset=44
          call_indirect (type 3)
          i32.eqz
          br_if 1 (;@2;)
          local.get 3
          local.get 4
          i32.const 56
          i32.add
          local.get 3
          i32.load
          i32.load offset=44
          call_indirect (type 3)
          i32.eqz
          br_if 0 (;@3;)
          local.get 4
          i32.const 52
          i32.add
          local.tee 3
          local.get 4
          i32.load offset=60
          local.get 4
          f32.load offset=56
          local.get 0
          f32.load offset=24
          f32.div
          i32.const 1
          call $via_mask_filter_make_blur_1742
          local.get 2
          local.get 3
          call $fn_602
          local.get 4
          i32.load offset=52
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
        local.get 0
        i32.load offset=12
        local.tee 3
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=16
        local.set 5
        local.get 0
        i32.load offset=8
        local.set 8
        i32.const 0
        local.set 0
        local.get 1
        i32.eqz
        if  ;; label = @3
          loop  ;; label = @4
            local.get 4
            local.get 4
            i64.load offset=112
            i64.store offset=40
            local.get 4
            local.get 4
            v128.load offset=96
            v128.store offset=24 align=8
            local.get 4
            local.get 4
            v128.load offset=80
            v128.store offset=8 align=8
            local.get 4
            i32.const 8
            i32.add
            local.tee 1
            local.get 5
            local.get 0
            i32.const 3
            i32.shl
            i32.add
            local.tee 7
            f32.load
            local.get 7
            f32.load offset=4
            call $fn_397
            i32.const 0
            local.get 1
            call $canvas_concat_matrix_469
            i32.const 0
            local.get 8
            local.get 0
            i32.const 12
            i32.mul
            i32.add
            local.get 2
            i32.const 0
            i32.load
            i32.load offset=116
            call_indirect (type 4)
            i32.const 0
            i32.const 0
            call $fn_578
            local.get 0
            i32.const 1
            i32.add
            local.tee 0
            local.get 3
            i32.ne
            br_if 0 (;@4;)
            br 3 (;@1;)
          end
          unreachable
        end
        loop  ;; label = @3
          local.get 4
          local.get 4
          i64.load offset=112
          i64.store offset=40
          local.get 4
          local.get 4
          v128.load offset=96
          v128.store offset=24 align=8
          local.get 4
          local.get 4
          v128.load offset=80
          v128.store offset=8 align=8
          local.get 4
          i32.const 8
          i32.add
          local.tee 7
          local.get 5
          local.get 0
          i32.const 3
          i32.shl
          i32.add
          local.tee 6
          f32.load
          local.get 6
          f32.load offset=4
          call $fn_397
          local.get 1
          local.get 1
          i32.load offset=2620
          local.tee 6
          i32.const 1
          i32.add
          i32.store offset=2620
          local.get 1
          i32.load offset=2596
          local.tee 9
          local.get 9
          i32.load offset=76
          i32.const 1
          i32.add
          i32.store offset=76
          local.get 1
          local.get 7
          call $canvas_concat_matrix_469
          local.get 1
          local.get 8
          local.get 0
          i32.const 12
          i32.mul
          i32.add
          local.get 2
          local.get 1
          i32.load
          i32.load offset=116
          call_indirect (type 4)
          local.get 1
          local.get 6
          call $fn_578
          local.get 0
          i32.const 1
          i32.add
          local.tee 0
          local.get 3
          i32.ne
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=12
      local.tee 5
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=16
      local.set 8
      local.get 0
      i32.load offset=8
      local.set 7
      i32.const 0
      local.set 0
      loop  ;; label = @2
        local.get 4
        local.get 4
        i64.load offset=112
        i64.store offset=40
        local.get 4
        local.get 4
        v128.load offset=96
        v128.store offset=24 align=8
        local.get 4
        local.get 4
        v128.load offset=80
        v128.store offset=8 align=8
        local.get 4
        i32.const 8
        i32.add
        local.tee 6
        local.get 8
        local.get 0
        i32.const 3
        i32.shl
        i32.add
        local.tee 3
        f32.load
        local.get 3
        f32.load offset=4
        call $fn_397
        local.get 4
        i32.const 56
        i32.add
        local.tee 3
        local.get 7
        local.get 0
        i32.const 12
        i32.mul
        i32.add
        local.get 6
        call $fn_652
        local.get 4
        i32.const 1
        i32.store8 offset=61
        local.get 1
        local.get 3
        local.get 2
        local.get 1
        i32.load
        i32.load offset=116
        call_indirect (type 4)
        local.get 3
        call $fn_217
        drop
        local.get 0
        i32.const 1
        i32.add
        local.tee 0
        local.get 5
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 2
    call $fn_249
    drop
    local.get 4
    i32.const 176
    i32.add
    global.set 0)
  ;; Function 13094
  ;; Public source: (anonymous namespace)::PathSubRun::~PathSubRun() | match: likely
  ;; Initial table slot: 7278
  (func $fn_13094 (type 0) (param i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    i32.load offset=12
    local.tee 2
    if  ;; label = @1
      local.get 0
      i32.load offset=8
      local.tee 1
      local.get 2
      i32.const 12
      i32.mul
      i32.add
      local.set 2
      loop  ;; label = @2
        local.get 1
        call $fn_217
        i32.const 12
        i32.add
        local.tee 1
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load8_u offset=36
    local.tee 1
    i32.const 255
    i32.ne
    if  ;; label = @1
      local.get 3
      i32.const 15
      i32.add
      local.get 0
      i32.const 32
      i32.add
      local.get 1
      i32.const 2
      i32.shl
      i32.const 1838956
      i32.add
      i32.load
      call_indirect (type 2)
    end
    local.get 0
    i32.const 255
    i32.store8 offset=36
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
    local.get 0
    call $free
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 13095
  ;; Public source: (anonymous namespace)::PathSubRun::~PathSubRun() | src/text/gpu/SubRunContainer.cpp | match: exact
  ;; Initial table slot: 7277
  (func $fn_13095 (type 1) (param i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    i32.load offset=12
    local.tee 2
    if  ;; label = @1
      local.get 0
      i32.load offset=8
      local.tee 1
      local.get 2
      i32.const 12
      i32.mul
      i32.add
      local.set 2
      loop  ;; label = @2
        local.get 1
        call $fn_217
        i32.const 12
        i32.add
        local.tee 1
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load8_u offset=36
    local.tee 1
    i32.const 255
    i32.ne
    if  ;; label = @1
      local.get 3
      i32.const 15
      i32.add
      local.get 0
      i32.const 32
      i32.add
      local.get 1
      i32.const 2
      i32.shl
      i32.const 1838956
      i32.add
      i32.load
      call_indirect (type 2)
    end
    local.get 0
    i32.const 255
    i32.store8 offset=36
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
    local.get 3
    i32.const 16
    i32.add
    global.set 0
    local.get 0)
  ;; Function 13096
  ;; Public source: (anonymous namespace)::TransformedMaskSubRun::canReuse(SkPaint const&, SkMatrix const&) const | src/text/gpu/SubRunContainer.cpp | match: exact
  ;; Initial table slot: 7270
  (func $fn_13096 (type 5) (param i32 i32 i32) (result i32)
    local.get 0
    i32.load8_u offset=208)
  ;; Function 13097
  ;; Public source: (anonymous namespace)::TransformedMaskSubRun::unflattenSize() const | src/text/gpu/SubRunContainer.cpp | match: exact
  ;; Initial table slot: 7269
  (func $fn_13097 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=204
    i32.const 2
    i32.shl
    local.get 0
    i32.load offset=76
    i32.const 3
    i32.shl
    i32.add
    i32.const 344
    i32.add)
  ;; Function 13098
  ;; Public source: (anonymous namespace)::TransformedMaskSubRun::draw(SkCanvas*, SkPoint, SkPaint const&, sk_sp<SkRefCnt>, std::__2::function<void (sktext::gpu::AtlasSubRun const*, SkPoint, SkPaint const&, sk_sp<SkRefCnt>, sktext::gpu::RendererData)> const&) const | src/text/gpu/SubRunContainer.cpp | match: likely
  ;; Initial table slot: 7268
  (func $fn_13098 (type 11) (param i32 i32 i32 i32 i32 i32)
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
    i32.const 1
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
  ;; Function 13099
  ;; Public source: sktext::gpu::AtlasSubRun::~AtlasSubRun() | match: likely
  ;; Initial table slot: 7244
  (func $fn_13099 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 1838708
    i32.store
    local.get 0
    i32.const 80
    i32.add
    call $fn_1851
    local.get 0
    i32.const 1838608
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
      i32.load
      call_indirect (type 1)
      drop
    end
    local.get 0)
