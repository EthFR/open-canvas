  ;; Function 12700
  ;; Public source: GrConvexPolyEffect::onMakeProgramImpl() const::Impl::onSetData(GrGLSLProgramDataManager const&, GrFragmentProcessor const&) | src/gpu/ganesh/effects/GrConvexPolyEffect.cpp | match: exact
  ;; Initial table slot: 7781
  (func $fn_12700 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 2
      i32.load offset=48
      local.tee 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 24
      i32.add
      local.tee 5
      local.get 4
      i32.const 12
      i32.mul
      local.tee 6
      i32.add
      local.set 8
      local.get 2
      i32.const 52
      i32.add
      local.tee 7
      local.set 2
      local.get 5
      local.set 3
      loop  ;; label = @2
        local.get 3
        f32.load
        local.get 2
        f32.load
        f32.eq
        if  ;; label = @3
          local.get 2
          i32.const 4
          i32.add
          local.set 2
          local.get 3
          i32.const 4
          i32.add
          local.tee 3
          local.get 8
          i32.ne
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
      end
      local.get 1
      local.get 0
      i32.load offset=20
      local.get 4
      local.get 7
      local.get 1
      i32.load
      i32.load offset=52
      call_indirect (type 6)
      local.get 6
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      local.get 7
      local.get 6
      memory.copy
    end)
  ;; Function 12701
  ;; Public source: GrConvexPolyEffect::onMakeProgramImpl() const::Impl::emitCode(GrFragmentProcessor::ProgramImpl::EmitArgs&) | src/gpu/ganesh/effects/GrConvexPolyEffect.cpp | match: close
  ;; Initial table slot: 7780
  (func $fn_12701 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    local.get 1
    i32.load offset=4
    local.tee 3
    local.get 1
    i32.load offset=12
    local.tee 5
    i32.const 2
    i32.const 22
    i32.const 25370
    i32.const 1
    local.get 5
    i32.load offset=48
    local.get 2
    i32.const 36
    i32.add
    local.get 3
    i32.load
    i32.load offset=52
    call_indirect (type 15)
    i32.store offset=20
    block  ;; label = @1
      local.get 1
      i32.load
      local.tee 3
      local.get 3
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      local.tee 4
      i32.load offset=300
      local.tee 6
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 6
      local.get 4
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 4
      i32.load offset=84
      local.get 6
      i32.const 2
      i32.shl
      i32.add
      i32.const 119518
      call $fn_224
      local.get 5
      i32.load offset=48
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        i32.const 0
        local.set 4
        loop  ;; label = @3
          local.get 3
          i32.load
          i32.const 12
          i32.sub
          i32.load
          local.set 6
          local.get 2
          local.get 2
          i32.load offset=36
          i32.store offset=16
          local.get 2
          local.get 4
          i32.store offset=20
          local.get 3
          local.get 6
          i32.add
          i32.const 120278
          local.get 2
          i32.const 16
          i32.add
          call $fn_213
          local.get 3
          local.get 3
          i32.load
          i32.const 12
          i32.sub
          i32.load
          i32.add
          local.tee 6
          i32.load offset=300
          local.tee 8
          i32.const 0
          i32.ge_s
          local.get 8
          local.get 6
          i32.load offset=88
          i32.lt_s
          i32.and
          local.set 7
          block (result i32)  ;; label = @4
            local.get 5
            i32.load offset=44
            i32.const -3
            i32.and
            if  ;; label = @5
              local.get 7
              i32.eqz
              br_if 4 (;@1;)
              i32.const 119921
              br 1 (;@4;)
            end
            local.get 7
            i32.eqz
            br_if 3 (;@1;)
            i32.const 119947
          end
          local.set 7
          local.get 6
          i32.load offset=84
          local.get 8
          i32.const 2
          i32.shl
          i32.add
          local.get 7
          call $fn_224
          local.get 4
          i32.const 1
          i32.add
          local.tee 4
          local.get 5
          i32.load offset=48
          i32.lt_s
          br_if 0 (;@3;)
        end
      end
      local.get 5
      i32.load offset=44
      i32.const -2
      i32.and
      i32.const 2
      i32.eq
      if  ;; label = @2
        local.get 3
        local.get 3
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        local.tee 5
        i32.load offset=300
        local.tee 4
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 4
        local.get 5
        i32.load offset=88
        i32.ge_s
        br_if 1 (;@1;)
        local.get 5
        i32.load offset=84
        local.get 4
        i32.const 2
        i32.shl
        i32.add
        i32.const 119581
        call $fn_224
      end
      local.get 2
      i64.const 0
      i64.store offset=8
      local.get 2
      i64.const 0
      i64.store offset=40 align=4
      local.get 2
      i32.const 32
      i32.add
      local.tee 4
      local.get 0
      i32.const 0
      i32.const 0
      i32.const 0
      local.get 1
      local.get 2
      i32.const 8
      i32.add
      call $fn_430
      local.get 3
      i32.load
      i32.const 12
      i32.sub
      i32.load
      local.get 2
      local.get 2
      i32.load offset=32
      i32.const 8
      i32.add
      i32.store
      local.get 3
      i32.add
      i32.const 119974
      local.get 2
      call $fn_213
      local.get 4
      call $fn_209
      drop
      local.get 2
      i32.const 48
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 12702
  ;; Public source: GrConvexPolyEffect::name() const | src/gpu/ganesh/effects/GrConvexPolyEffect.cpp | match: exact
  ;; Initial table slot: 7774
  (func $fn_12702 (type 1) (param i32) (result i32)
    i32.const 25127)
  ;; Function 12703
  ;; Public source: GrConvexPolyEffect::onIsEqual(GrFragmentProcessor const&) const | src/gpu/ganesh/effects/GrConvexPolyEffect.cpp | match: exact
  ;; Initial table slot: 7778
  (func $fn_12703 (type 3) (param i32 i32) (result i32)
    (local i32 i32 f32 f32)
    block  ;; label = @1
      local.get 1
      i32.load offset=44
      local.get 0
      i32.load offset=44
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=48
      local.tee 2
      local.get 0
      i32.load offset=48
      i32.ne
      br_if 0 (;@1;)
      local.get 2
      i32.eqz
      if  ;; label = @2
        i32.const 1
        return
      end
      local.get 1
      local.get 2
      i32.const 12
      i32.mul
      i32.add
      i32.const 52
      i32.add
      local.set 2
      local.get 1
      i32.const 52
      i32.add
      local.set 1
      local.get 0
      i32.const 52
      i32.add
      local.set 0
      loop  ;; label = @2
        local.get 1
        f32.load
        local.tee 4
        local.get 0
        f32.load
        local.tee 5
        f32.eq
        local.set 3
        local.get 4
        local.get 5
        f32.ne
        br_if 1 (;@1;)
        local.get 0
        i32.const 4
        i32.add
        local.set 0
        local.get 1
        i32.const 4
        i32.add
        local.tee 1
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 3)
  ;; Function 12704
  ;; Public source: GrConvexPolyEffect::clone() const | src/gpu/ganesh/effects/GrConvexPolyEffect.cpp | match: exact
  ;; Initial table slot: 7775
  (func $fn_12704 (type 1) (param i32) (result i32)
    (local i32 i32)
    i32.const 148
    call $fn_357
    local.set 1
    local.get 0
    i32.load offset=4
    local.set 2
    local.get 1
    local.get 1
    i32.const 8
    i32.add
    i32.store offset=16
    local.get 1
    i32.const 1837784
    i32.store
    local.get 1
    local.get 2
    i32.store offset=4
    local.get 1
    i32.const 0
    i32.store offset=28
    local.get 1
    i64.const 17179869184
    i64.store offset=20 align=4
    local.get 0
    i32.load offset=32
    local.set 2
    local.get 1
    i32.const 0
    i32.store8 offset=40
    local.get 1
    i32.const 0
    i32.store offset=36
    local.get 1
    local.get 2
    i32.store offset=32
    local.get 1
    local.get 0
    call $fn_800
    local.get 1
    i32.const 1842284
    i32.store
    local.get 1
    local.get 0
    i32.load offset=44
    i32.store offset=44
    local.get 1
    local.get 0
    i32.load offset=48
    local.tee 2
    i32.store offset=48
    block  ;; label = @1
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.const 12
      i32.mul
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const 52
      i32.add
      local.get 0
      i32.const 52
      i32.add
      local.get 2
      memory.copy
    end
    local.get 1)
  ;; Function 12705
  ;; Public source: GrConvexPolyEffect::onMakeProgramImpl() const | src/gpu/ganesh/effects/GrConvexPolyEffect.cpp | match: exact
  ;; Initial table slot: 7776
  (func $fn_12705 (type 1) (param i32) (result i32)
    i32.const 120
    call $allocate_or_abort_207
    local.tee 0
    i32.const 0
    i32.const 120
    memory.fill
    local.get 0
    i32.const 1837868
    i32.store
    local.get 0
    i32.const 4
    i32.add
    i32.const 1853300
    i32.store
    local.get 0
    i64.const 0
    i64.store offset=8 align=4
    local.get 0
    i64.const -4294967295
    i64.store offset=16 align=4
    local.get 0
    i32.const 1842324
    i32.store
    local.get 0
    i32.const 28
    i32.add
    i32.const 0
    i32.const 92
    memory.fill
    local.get 0
    i32.const 2143289344
    i32.store offset=24
    local.get 0)
  ;; Function 12706
  ;; Public source: GrConvexPolyEffect::onAddToKey(GrShaderCaps const&, skgpu::KeyBuilder*) const | src/gpu/ganesh/effects/GrConvexPolyEffect.cpp | match: exact
  ;; Initial table slot: 7777
  (func $fn_12706 (type 4) (param i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    global.set 0
    local.get 0
    i32.load offset=44
    local.set 3
    local.get 0
    i32.load offset=48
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
    local.set 4
    local.get 1
    local.get 1
    i64.load offset=8 align=4
    i64.store
    local.get 2
    i32.const 32
    local.get 3
    local.get 0
    i32.const 3
    i32.shl
    i32.or
    local.get 1
    local.get 4
    call_indirect (type 6)
    local.get 1
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 12707
  ;; Public source: portable::min_3_floats(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 637
  (func $fn_12707 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load offset=48
    local.get 12
    v128.load
    f32x4.pmin
    v128.store
    local.get 12
    local.get 12
    v128.load offset=64
    local.get 12
    v128.load offset=16
    f32x4.pmin
    v128.store offset=16
    local.get 12
    local.get 12
    v128.load offset=80
    local.get 12
    v128.load offset=32
    f32x4.pmin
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
  ;; Function 12708
  ;; Public source: (anonymous namespace)::EllipticalRRectEffect::Impl::onSetData(GrGLSLProgramDataManager const&, GrFragmentProcessor const&) | src/gpu/ganesh/effects/GrRRectEffect.cpp | match: close
  ;; Initial table slot: 7771
  (func $fn_12708 (type 4) (param i32 i32 i32)
    (local f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 13
    global.set 0
    local.get 2
    f32.load offset=48
    local.set 9
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        f32.load offset=44
        local.tee 10
        local.get 0
        f32.load offset=32
        f32.ne
        br_if 0 (;@2;)
        local.get 9
        local.get 0
        f32.load offset=36
        f32.ne
        br_if 0 (;@2;)
        local.get 2
        f32.load offset=52
        local.get 0
        f32.load offset=40
        f32.ne
        br_if 0 (;@2;)
        local.get 2
        f32.load offset=56
        local.get 0
        f32.load offset=44
        f32.ne
        br_if 0 (;@2;)
        local.get 2
        f32.load offset=60
        local.get 0
        f32.load offset=48
        f32.ne
        br_if 0 (;@2;)
        local.get 2
        f32.load offset=64
        local.get 0
        f32.load offset=52
        f32.ne
        br_if 0 (;@2;)
        local.get 2
        f32.load offset=68
        local.get 0
        f32.load offset=56
        f32.ne
        br_if 0 (;@2;)
        local.get 2
        f32.load offset=72
        local.get 0
        f32.load offset=60
        f32.ne
        br_if 0 (;@2;)
        local.get 2
        f32.load offset=76
        local.get 0
        f32.load offset=64
        f32.ne
        br_if 0 (;@2;)
        local.get 2
        f32.load offset=80
        local.get 0
        f32.load offset=68
        f32.ne
        br_if 0 (;@2;)
        local.get 2
        f32.load offset=84
        local.get 0
        f32.load offset=72
        f32.ne
        br_if 0 (;@2;)
        local.get 2
        f32.load offset=88
        local.get 0
        f32.load offset=76
        f32.eq
        br_if 1 (;@1;)
      end
      local.get 2
      f32.load offset=64
      local.set 3
      local.get 2
      f32.load offset=60
      local.set 4
      local.get 2
      f32.load offset=56
      local.set 11
      local.get 2
      f32.load offset=52
      local.set 12
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 2
                i32.load offset=92
                i32.const 3
                i32.sub
                br_table 0 (;@6;) 1 (;@5;) 2 (;@4;)
              end
              block  ;; label = @6
                local.get 0
                i32.load offset=28
                i32.const -1
                i32.ne
                if  ;; label = @7
                  local.get 0
                  i32.load offset=24
                  local.set 14
                  local.get 1
                  i32.load
                  i32.load offset=32
                  local.set 15
                  local.get 3
                  local.get 4
                  f32.lt
                  if  ;; label = @8
                    local.get 1
                    local.get 14
                    f32.const 0x1p+0 (;=1;)
                    local.get 4
                    local.get 4
                    f32.mul
                    local.get 3
                    local.get 3
                    f32.mul
                    f32.div
                    local.get 15
                    call_indirect (type 30)
                    local.get 1
                    local.get 0
                    i32.load offset=28
                    local.get 4
                    f32.const 0x1p+0 (;=1;)
                    local.get 4
                    f32.div
                    local.get 1
                    i32.load
                    i32.load offset=32
                    call_indirect (type 30)
                    br 2 (;@6;)
                  end
                  local.get 1
                  local.get 14
                  local.get 3
                  local.get 3
                  f32.mul
                  local.get 4
                  local.get 4
                  f32.mul
                  f32.div
                  f32.const 0x1p+0 (;=1;)
                  local.get 15
                  call_indirect (type 30)
                  local.get 1
                  local.get 0
                  i32.load offset=28
                  local.get 3
                  f32.const 0x1p+0 (;=1;)
                  local.get 3
                  f32.div
                  local.get 1
                  i32.load
                  i32.load offset=32
                  call_indirect (type 30)
                  br 1 (;@6;)
                end
                local.get 1
                local.get 0
                i32.load offset=24
                f32.const 0x1p+0 (;=1;)
                local.get 4
                local.get 4
                f32.mul
                f32.div
                f32.const 0x1p+0 (;=1;)
                local.get 3
                local.get 3
                f32.mul
                f32.div
                local.get 1
                i32.load
                i32.load offset=32
                call_indirect (type 30)
              end
              local.get 3
              local.set 5
              local.get 4
              local.set 6
              br 3 (;@2;)
            end
            local.get 2
            f32.load offset=80
            local.set 5
            local.get 2
            f32.load offset=76
            local.set 6
            local.get 0
            i32.load offset=28
            i32.const -1
            i32.eq
            br_if 1 (;@3;)
            local.get 1
            local.get 0
            i32.load offset=24
            local.get 5
            local.get 6
            local.get 5
            local.get 6
            f32.gt
            select
            local.tee 7
            local.get 3
            local.get 4
            local.get 3
            local.get 4
            f32.gt
            select
            local.tee 8
            local.get 7
            local.get 8
            f32.gt
            select
            local.tee 7
            local.get 7
            f32.mul
            local.tee 8
            local.get 4
            local.get 4
            f32.mul
            f32.div
            local.get 8
            local.get 3
            local.get 3
            f32.mul
            f32.div
            local.get 8
            local.get 6
            local.get 6
            f32.mul
            f32.div
            local.get 8
            local.get 5
            local.get 5
            f32.mul
            f32.div
            local.get 1
            i32.load
            i32.load offset=64
            call_indirect (type 43)
            local.get 1
            local.get 0
            i32.load offset=28
            local.get 7
            f32.const 0x1p+0 (;=1;)
            local.get 7
            f32.div
            local.get 1
            i32.load
            i32.load offset=32
            call_indirect (type 30)
            br 2 (;@2;)
          end
          local.get 13
          i32.const 690
          i32.store offset=4
          local.get 13
          i32.const 43206
          i32.store
          i32.const 124678
          local.get 13
          call $fn_231
          unreachable
        end
        local.get 1
        local.get 0
        i32.load offset=24
        f32.const 0x1p+0 (;=1;)
        local.get 4
        local.get 4
        f32.mul
        f32.div
        f32.const 0x1p+0 (;=1;)
        local.get 3
        local.get 3
        f32.mul
        f32.div
        f32.const 0x1p+0 (;=1;)
        local.get 6
        local.get 6
        f32.mul
        f32.div
        f32.const 0x1p+0 (;=1;)
        local.get 5
        local.get 5
        f32.mul
        f32.div
        local.get 1
        i32.load
        i32.load offset=64
        call_indirect (type 43)
      end
      local.get 1
      local.get 0
      i32.load offset=20
      local.get 10
      local.get 4
      f32.add
      local.get 9
      local.get 3
      f32.add
      local.get 12
      local.get 6
      f32.sub
      local.get 11
      local.get 5
      f32.sub
      local.get 1
      i32.load
      i32.load offset=64
      call_indirect (type 43)
      local.get 0
      local.get 2
      i32.load offset=92
      i32.store offset=80
      local.get 0
      local.get 2
      v128.load offset=76 align=4
      v128.store offset=64 align=4
      local.get 0
      local.get 2
      v128.load offset=60 align=4
      v128.store offset=48 align=4
      local.get 0
      local.get 2
      v128.load offset=44 align=4
      v128.store offset=32 align=4
    end
    local.get 13
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 12709
  ;; Public source: (anonymous namespace)::EllipticalRRectEffect::Impl::emitCode(GrFragmentProcessor::ProgramImpl::EmitArgs&) | src/gpu/ganesh/effects/GrRRectEffect.cpp | match: close
  ;; Initial table slot: 7770
  (func $fn_12709 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 f32 f32 f32 i64)
    global.get 0
    i32.const 176
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    local.get 1
    i32.load offset=4
    local.tee 2
    local.get 1
    i32.load offset=12
    local.tee 6
    i32.const 2
    i32.const 16
    i32.const 31730
    i32.const 1
    i32.const 0
    local.get 3
    i32.const 164
    i32.add
    local.get 2
    i32.load
    i32.load offset=52
    call_indirect (type 15)
    i32.store offset=20
    local.get 1
    i32.load
    local.tee 5
    i32.load
    i32.const 12
    i32.sub
    i32.load
    local.get 3
    local.get 3
    i32.load offset=164
    i32.store offset=144
    local.get 5
    i32.add
    i32.const 81702
    local.get 3
    i32.const 144
    i32.add
    call $fn_213
    local.get 5
    i32.load
    i32.const 12
    i32.sub
    i32.load
    local.get 3
    local.get 3
    i32.load offset=164
    i32.store offset=128
    local.get 5
    i32.add
    i32.const 88945
    local.get 3
    i32.const 128
    i32.add
    call $fn_213
    local.get 3
    i32.const 0
    i32.store offset=160
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load offset=8
        local.tee 4
        i32.load8_u offset=79
        br_if 0 (;@2;)
        local.get 4
        i32.load8_u
        i32.const 1
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        f32.const 0x1p+0 (;=1;)
        local.get 6
        i64.load offset=76 align=4
        local.tee 11
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        f32.reinterpret_i32
        local.tee 8
        local.get 11
        i32.wrap_i64
        f32.reinterpret_i32
        local.tee 9
        local.get 8
        local.get 9
        f32.gt
        select
        local.tee 8
        local.get 6
        i64.load offset=60 align=4
        local.tee 11
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        f32.reinterpret_i32
        local.tee 9
        local.get 11
        i32.wrap_i64
        f32.reinterpret_i32
        local.tee 10
        local.get 9
        local.get 10
        f32.gt
        select
        local.tee 9
        local.get 8
        local.get 9
        f32.gt
        select
        local.tee 8
        local.get 8
        f32.mul
        f32.div
        f32.abs
        f32.const 0x1p-12 (;=0.000244141;)
        f32.le
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 0
      local.get 2
      local.get 6
      i32.const 2
      i32.const 21
      i32.const 61375
      i32.const 1
      i32.const 0
      local.get 3
      i32.const 160
      i32.add
      local.get 2
      i32.load
      i32.load offset=52
      call_indirect (type 15)
      i32.store offset=28
    end
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 6
              i32.load offset=92
              i32.const 3
              i32.sub
              br_table 0 (;@5;) 1 (;@4;) 4 (;@1;)
            end
            local.get 0
            local.get 2
            local.get 6
            i32.const 2
            i32.const 14
            i32.const 70486
            i32.const 1
            i32.const 0
            local.get 3
            i32.const 168
            i32.add
            local.get 2
            i32.load
            i32.load offset=52
            call_indirect (type 15)
            i32.store offset=24
            local.get 5
            local.get 5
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
            br_if 2 (;@2;)
            local.get 4
            local.get 2
            i32.load offset=88
            i32.ge_s
            br_if 2 (;@2;)
            local.get 2
            i32.load offset=84
            local.get 4
            i32.const 2
            i32.shl
            i32.add
            i32.const 101482
            call $fn_224
            local.get 3
            i32.load offset=160
            local.tee 2
            if  ;; label = @5
              local.get 5
              i32.load
              i32.const 12
              i32.sub
              i32.load
              local.get 3
              local.get 2
              i32.store offset=64
              local.get 5
              i32.add
              i32.const 81825
              local.get 3
              i32.const -64
              i32.sub
              call $fn_213
            end
            local.get 5
            i32.load
            i32.const 12
            i32.sub
            i32.load
            local.get 3
            local.get 3
            i32.load offset=168
            i32.store offset=48
            local.get 5
            i32.add
            i32.const 81551
            local.get 3
            i32.const 48
            i32.add
            call $fn_213
            br 1 (;@3;)
          end
          local.get 0
          local.get 2
          local.get 6
          i32.const 2
          i32.const 16
          i32.const 79516
          i32.const 1
          i32.const 0
          local.get 3
          i32.const 168
          i32.add
          local.get 2
          i32.load
          i32.load offset=52
          call_indirect (type 15)
          i32.store offset=24
          local.get 3
          i32.load offset=160
          local.tee 2
          if  ;; label = @4
            local.get 5
            i32.load
            i32.const 12
            i32.sub
            i32.load
            local.get 3
            local.get 2
            i32.store offset=112
            local.get 5
            i32.add
            i32.const 81852
            local.get 3
            i32.const 112
            i32.add
            call $fn_213
            local.get 5
            i32.load
            i32.const 12
            i32.sub
            i32.load
            local.get 3
            local.get 3
            i32.load offset=160
            i32.store offset=96
            local.get 5
            i32.add
            i32.const 81838
            local.get 3
            i32.const 96
            i32.add
            call $fn_213
          end
          local.get 5
          local.get 5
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
          br_if 1 (;@2;)
          local.get 4
          local.get 2
          i32.load offset=88
          i32.ge_s
          br_if 1 (;@2;)
          local.get 2
          i32.load offset=84
          local.get 4
          i32.const 2
          i32.shl
          i32.add
          i32.const 101482
          call $fn_224
          local.get 5
          i32.load
          i32.const 12
          i32.sub
          i32.load
          local.get 3
          local.get 3
          i32.load offset=168
          local.tee 4
          i32.store offset=80
          local.get 3
          local.get 4
          i32.store offset=84
          local.get 5
          i32.add
          i32.const 101351
          local.get 3
          i32.const 80
          i32.add
          call $fn_213
        end
        local.get 5
        local.get 5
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
        br_if 0 (;@2;)
        local.get 4
        local.get 2
        i32.load offset=88
        i32.ge_s
        br_if 0 (;@2;)
        local.get 2
        i32.load offset=84
        local.get 4
        i32.const 2
        i32.shl
        i32.add
        i32.const 100330
        call $fn_224
        local.get 5
        local.get 5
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
        br_if 0 (;@2;)
        local.get 4
        local.get 2
        i32.load offset=88
        i32.ge_s
        br_if 0 (;@2;)
        local.get 2
        i32.load offset=84
        local.get 4
        i32.const 2
        i32.shl
        i32.add
        i32.const 103339
        call $fn_224
        local.get 5
        local.get 5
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
        br_if 0 (;@2;)
        local.get 4
        local.get 2
        i32.load offset=88
        i32.ge_s
        br_if 0 (;@2;)
        local.get 2
        i32.load offset=84
        local.get 4
        i32.const 2
        i32.shl
        i32.add
        i32.const 99341
        call $fn_224
        local.get 5
        local.get 5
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
        br_if 0 (;@2;)
        local.get 4
        local.get 2
        i32.load offset=88
        i32.ge_s
        br_if 0 (;@2;)
        local.get 2
        i32.load offset=84
        local.get 4
        i32.const 2
        i32.shl
        i32.add
        i32.const 102671
        call $fn_224
        local.get 3
        i32.load offset=160
        local.tee 2
        if  ;; label = @3
          local.get 5
          i32.load
          i32.const 12
          i32.sub
          i32.load
          local.get 3
          local.get 2
          i32.store offset=32
          local.get 5
          i32.add
          i32.const 82160
          local.get 3
          i32.const 32
          i32.add
          call $fn_213
        end
        local.get 5
        local.get 5
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        local.tee 2
        i32.load offset=300
        local.tee 4
        i32.const 0
        i32.ge_s
        local.get 4
        local.get 2
        i32.load offset=88
        i32.lt_s
        i32.and
        local.set 7
        block (result i32)  ;; label = @3
          local.get 6
          i32.load offset=96
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 7
            i32.eqz
            br_if 2 (;@2;)
            i32.const 100644
            br 1 (;@3;)
          end
          local.get 7
          i32.eqz
          br_if 1 (;@2;)
          i32.const 100693
        end
        local.set 6
        local.get 2
        i32.load offset=84
        local.get 4
        i32.const 2
        i32.shl
        i32.add
        local.get 6
        call $fn_224
        local.get 3
        i64.const 0
        i64.store offset=24
        local.get 3
        i64.const 0
        i64.store offset=168 align=4
        local.get 3
        i32.const 156
        i32.add
        local.tee 2
        local.get 0
        i32.const 0
        i32.const 0
        i32.const 0
        local.get 1
        local.get 3
        i32.const 24
        i32.add
        call $fn_430
        local.get 5
        i32.load
        i32.const 12
        i32.sub
        i32.load
        local.get 3
        local.get 3
        i32.load offset=156
        i32.const 8
        i32.add
        i32.store offset=16
        local.get 5
        i32.add
        i32.const 86325
        local.get 3
        i32.const 16
        i32.add
        call $fn_213
        local.get 2
        call $fn_209
        drop
        local.get 3
        i32.const 176
        i32.add
        global.set 0
        return
      end
      unreachable
    end
    local.get 3
    i32.const 614
    i32.store offset=4
    local.get 3
    i32.const 43206
    i32.store
    i32.const 124678
    local.get 3
    call $fn_231
    unreachable)
  ;; Function 12710
  ;; Public source: (anonymous namespace)::EllipticalRRectEffect::onAddToKey(GrShaderCaps const&, skgpu::KeyBuilder*) const | src/gpu/ganesh/effects/GrRRectEffect.cpp | match: exact
  ;; Initial table slot: 7767
  (func $fn_12710 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 f32 f32 f32 i64)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    i32.load offset=96
    local.set 4
    local.get 3
    i32.const 9
    i32.store offset=36
    local.get 3
    i32.const 59584
    i32.store offset=32
    local.get 2
    i32.load
    i32.load offset=8
    local.set 5
    local.get 3
    local.get 3
    i64.load offset=32 align=4
    i64.store offset=16
    local.get 2
    i32.const 2
    local.get 4
    local.get 3
    i32.const 16
    i32.add
    local.get 5
    call_indirect (type 6)
    local.get 0
    i32.load offset=92
    local.set 4
    local.get 3
    i32.const 10
    i32.store offset=28
    local.get 3
    i32.const 59573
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
    i32.const 3
    local.get 4
    local.get 3
    i32.const 8
    i32.add
    local.get 5
    call_indirect (type 6)
    block (result i32)  ;; label = @1
      i32.const 1
      local.get 1
      i32.load8_u offset=79
      br_if 0 (;@1;)
      drop
      i32.const 1
      local.get 1
      i32.load8_u
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      drop
      f32.const 0x1p+0 (;=1;)
      local.get 0
      i64.load offset=76 align=4
      local.tee 9
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      f32.reinterpret_i32
      local.tee 6
      local.get 9
      i32.wrap_i64
      f32.reinterpret_i32
      local.tee 7
      local.get 6
      local.get 7
      f32.gt
      select
      local.tee 6
      local.get 0
      i64.load offset=60 align=4
      local.tee 9
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      f32.reinterpret_i32
      local.tee 7
      local.get 9
      i32.wrap_i64
      f32.reinterpret_i32
      local.tee 8
      local.get 7
      local.get 8
      f32.gt
      select
      local.tee 7
      local.get 6
      local.get 7
      f32.gt
      select
      local.tee 6
      local.get 6
      f32.mul
      f32.div
      f32.abs
      f32.const 0x1p-12 (;=0.000244141;)
      f32.le
    end
    local.set 4
    local.get 3
    i32.const 11
    i32.store offset=44
    local.get 3
    i32.const 54042
    i32.store offset=40
    local.get 2
    i32.load
    i32.load offset=8
    local.set 0
    local.get 3
    local.get 3
    i64.load offset=40 align=4
    i64.store
    local.get 2
    i32.const 1
    local.get 4
    local.get 3
    local.get 0
    call_indirect (type 6)
    local.get 3
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 12711
  ;; Public source: (anonymous namespace)::EllipticalRRectEffect::onMakeProgramImpl() const | src/gpu/ganesh/effects/GrRRectEffect.cpp | match: exact
  ;; Initial table slot: 7766
  (func $fn_12711 (type 1) (param i32) (result i32)
    i32.const 84
    call $allocate_or_abort_207
    local.tee 0
    i32.const 0
    i32.const 84
    memory.fill
    local.get 0
    i32.const 1837868
    i32.store
    local.get 0
    i32.const 4
    i32.add
    i32.const 1853300
    i32.store
    local.get 0
    i32.const -1
    i32.store offset=28
    local.get 0
    v128.const i32x4 0x00000000 0x00000001 0xffffffff 0xffffffff
    v128.store offset=12 align=4
    local.get 0
    i32.const 1842260
    i32.store
    local.get 0
    i32.const 0
    i32.store offset=8
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=32 align=4
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=48 align=4
    local.get 0
    i32.const -64
    i32.sub
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=4
    local.get 0
    i32.const 0
    i32.store offset=80
    local.get 0)
  ;; Function 12712
  ;; Public source: (anonymous namespace)::EllipticalRRectEffect::clone() const | src/gpu/ganesh/effects/GrRRectEffect.cpp | match: exact
  ;; Initial table slot: 7765
  (func $fn_12712 (type 1) (param i32) (result i32)
    (local i32 i32)
    i32.const 100
    call $fn_357
    local.set 1
    local.get 0
    i32.load offset=4
    local.set 2
    local.get 1
    local.get 1
    i32.const 8
    i32.add
    i32.store offset=16
    local.get 1
    i32.const 1837784
    i32.store
    local.get 1
    local.get 2
    i32.store offset=4
    local.get 1
    i32.const 0
    i32.store offset=28
    local.get 1
    i64.const 17179869184
    i64.store offset=20 align=4
    local.get 0
    i32.load offset=32
    local.set 2
    local.get 1
    i32.const 0
    i32.store8 offset=40
    local.get 1
    i32.const 0
    i32.store offset=36
    local.get 1
    local.get 2
    i32.store offset=32
    local.get 1
    local.get 0
    call $fn_800
    local.get 1
    i32.const 1842220
    i32.store
    local.get 1
    local.get 0
    v128.load offset=44 align=4
    v128.store offset=44 align=4
    local.get 1
    local.get 0
    v128.load offset=60 align=4
    v128.store offset=60 align=4
    local.get 1
    local.get 0
    v128.load offset=76 align=4
    v128.store offset=76 align=4
    local.get 1
    local.get 0
    i32.load offset=92
    i32.store offset=92
    local.get 1
    local.get 0
    i32.load offset=96
    i32.store offset=96
    local.get 1)
  ;; Function 12713
  ;; Public source: (anonymous namespace)::EllipticalRRectEffect::name() const | src/gpu/ganesh/effects/GrRRectEffect.cpp | match: exact
  ;; Initial table slot: 7764
  (func $fn_12713 (type 1) (param i32) (result i32)
    i32.const 31837)
  ;; Function 12714
  ;; Public source: (anonymous namespace)::CircularRRectEffect::Impl::onSetData(GrGLSLProgramDataManager const&, GrFragmentProcessor const&) | src/gpu/ganesh/effects/GrRRectEffect.cpp | match: close
  ;; Initial table slot: 7762
  (func $fn_12714 (type 4) (param i32 i32 i32)
    (local f32 f32 f32 f32 f32 f32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 9
    global.set 0
    local.get 2
    f32.load offset=48
    local.set 7
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        f32.load offset=44
        local.tee 8
        local.get 0
        f32.load offset=28
        f32.ne
        br_if 0 (;@2;)
        local.get 7
        local.get 0
        f32.load offset=32
        f32.ne
        br_if 0 (;@2;)
        local.get 2
        f32.load offset=52
        local.get 0
        f32.load offset=36
        f32.ne
        br_if 0 (;@2;)
        local.get 2
        f32.load offset=56
        local.get 0
        f32.load offset=40
        f32.ne
        br_if 0 (;@2;)
        local.get 2
        f32.load offset=60
        local.get 0
        f32.load offset=44
        f32.ne
        br_if 0 (;@2;)
        local.get 2
        f32.load offset=64
        local.get 0
        f32.load offset=48
        f32.ne
        br_if 0 (;@2;)
        local.get 2
        f32.load offset=68
        local.get 0
        f32.load offset=52
        f32.ne
        br_if 0 (;@2;)
        local.get 2
        f32.load offset=72
        local.get 0
        f32.load offset=56
        f32.ne
        br_if 0 (;@2;)
        local.get 2
        f32.load offset=76
        local.get 0
        f32.load offset=60
        f32.ne
        br_if 0 (;@2;)
        local.get 2
        f32.load offset=80
        local.get 0
        f32.load offset=64
        f32.ne
        br_if 0 (;@2;)
        local.get 2
        f32.load offset=84
        local.get 0
        f32.load offset=68
        f32.ne
        br_if 0 (;@2;)
        local.get 2
        f32.load offset=88
        local.get 0
        f32.load offset=72
        f32.eq
        br_if 1 (;@1;)
      end
      local.get 2
      f32.load offset=56
      local.set 3
      local.get 2
      f32.load offset=52
      local.set 4
      block (result f32)  ;; label = @2
        block (result f32)  ;; label = @3
          block  ;; label = @4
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
                                block  ;; label = @15
                                  local.get 2
                                  i32.load offset=100
                                  i32.const 1
                                  i32.sub
                                  br_table 1 (;@14;) 2 (;@13;) 5 (;@10;) 10 (;@5;) 9 (;@6;) 6 (;@9;) 9 (;@6;) 3 (;@12;) 4 (;@11;) 9 (;@6;) 9 (;@6;) 8 (;@7;) 9 (;@6;) 9 (;@6;) 0 (;@15;) 9 (;@6;)
                                end
                                local.get 3
                                local.get 2
                                f32.load offset=60
                                local.tee 5
                                f32.sub
                                local.set 6
                                br 10 (;@4;)
                              end
                              local.get 3
                              f32.const 0x1p-1 (;=0.5;)
                              f32.add
                              local.set 6
                              local.get 2
                              f32.load offset=60
                              local.set 5
                              local.get 4
                              f32.const 0x1p-1 (;=0.5;)
                              f32.add
                              br 10 (;@3;)
                            end
                            local.get 3
                            f32.const 0x1p-1 (;=0.5;)
                            f32.add
                            local.set 6
                            local.get 2
                            f32.load offset=68
                            local.set 3
                            br 4 (;@8;)
                          end
                          local.get 4
                          f32.const 0x1p-1 (;=0.5;)
                          f32.add
                          local.set 4
                          local.get 3
                          local.get 2
                          f32.load offset=84
                          local.tee 5
                          f32.sub
                          local.set 6
                          local.get 5
                          local.set 3
                          local.get 7
                          f32.const -0x1p-1 (;=-0.5;)
                          f32.add
                          br 9 (;@2;)
                        end
                        local.get 3
                        local.get 2
                        f32.load offset=60
                        local.tee 5
                        f32.sub
                        local.set 6
                        local.get 4
                        f32.const 0x1p-1 (;=0.5;)
                        f32.add
                        br 7 (;@3;)
                      end
                      local.get 3
                      f32.const 0x1p-1 (;=0.5;)
                      f32.add
                      local.set 6
                      local.get 2
                      f32.load offset=60
                      local.set 5
                      br 5 (;@4;)
                    end
                    local.get 3
                    local.get 2
                    f32.load offset=68
                    local.tee 3
                    f32.sub
                    local.set 6
                  end
                  local.get 4
                  local.get 3
                  f32.sub
                  local.set 4
                  f32.const -0x1p-1 (;=-0.5;)
                  local.set 5
                  local.get 7
                  local.get 3
                  f32.add
                  br 5 (;@2;)
                end
                local.get 3
                local.get 2
                f32.load offset=84
                local.tee 5
                f32.sub
                local.set 6
                local.get 4
                local.get 5
                f32.sub
                local.set 4
                local.get 5
                local.set 3
                local.get 7
                f32.const -0x1p-1 (;=-0.5;)
                f32.add
                br 4 (;@2;)
              end
              local.get 9
              i32.const 379
              i32.store offset=4
              local.get 9
              i32.const 43206
              i32.store
              i32.const 124258
              local.get 9
              call $fn_231
              unreachable
            end
            f32.const -0x1p-1 (;=-0.5;)
            local.set 5
            local.get 3
            local.get 2
            f32.load offset=76
            local.tee 3
            f32.sub
            local.set 6
            local.get 4
            local.get 3
            f32.sub
            local.set 4
            local.get 7
            f32.const -0x1p-1 (;=-0.5;)
            f32.add
            br 2 (;@2;)
          end
          local.get 4
          local.get 5
          f32.sub
        end
        local.set 4
        local.get 7
        local.get 5
        local.tee 3
        f32.add
      end
      local.set 7
      local.get 1
      local.get 0
      i32.load offset=20
      local.get 8
      local.get 5
      f32.add
      local.get 7
      local.get 4
      local.get 6
      local.get 1
      i32.load
      i32.load offset=64
      call_indirect (type 43)
      local.get 1
      local.get 0
      i32.load offset=24
      local.get 3
      f32.const 0x1p-1 (;=0.5;)
      f32.add
      local.tee 3
      f32.const 0x1p+0 (;=1;)
      local.get 3
      f32.div
      local.get 1
      i32.load
      i32.load offset=32
      call_indirect (type 30)
      local.get 0
      local.get 2
      i32.load offset=92
      i32.store offset=76
      local.get 0
      local.get 2
      v128.load offset=76 align=4
      v128.store offset=60 align=4
      local.get 0
      local.get 2
      v128.load offset=60 align=4
      v128.store offset=44 align=4
      local.get 0
      local.get 2
      v128.load offset=44 align=4
      v128.store offset=28 align=4
    end
    local.get 9
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 12715
  ;; Public source: (anonymous namespace)::CircularRRectEffect::Impl::emitCode(GrFragmentProcessor::ProgramImpl::EmitArgs&) | src/gpu/ganesh/effects/GrRRectEffect.cpp | match: close
  ;; Initial table slot: 7761
  (func $fn_12715 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 496
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    local.get 1
    i32.load offset=4
    local.tee 3
    local.get 1
    i32.load offset=12
    local.tee 6
    i32.const 2
    i32.const 16
    i32.const 31730
    i32.const 1
    i32.const 0
    local.get 2
    i32.const 484
    i32.add
    local.get 3
    i32.load
    i32.load offset=52
    call_indirect (type 15)
    i32.store offset=20
    local.get 0
    local.get 3
    local.get 6
    i32.const 2
    i32.const 21
    i32.const 57691
    i32.const 1
    i32.const 0
    local.get 2
    i32.const 480
    i32.add
    local.get 3
    i32.load
    i32.load offset=52
    call_indirect (type 15)
    i32.store offset=24
    local.get 2
    i32.const 476
    i32.add
    local.tee 3
    i32.const 1853300
    i32.store
    local.get 3
    local.set 7
    local.get 2
    i32.load offset=480
    local.set 3
    block  ;; label = @1
      local.get 1
      i32.load offset=8
      i32.load8_u
      i32.eqz
      if  ;; label = @2
        local.get 2
        local.get 3
        i32.store offset=468
        local.get 2
        local.get 3
        i32.store offset=464
        local.get 7
        i32.const 110887
        local.get 2
        i32.const 464
        i32.add
        call $fn_586
        br 1 (;@1;)
      end
      local.get 2
      local.get 3
      i32.store offset=448
      local.get 7
      i32.const 110586
      local.get 2
      i32.const 448
      i32.add
      call $fn_586
    end
    local.get 1
    i32.load
    local.set 3
    block  ;; label = @1
      block  ;; label = @2
        block (result i32)  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            local.get 6
                            i32.load offset=100
                            i32.const 1
                            i32.sub
                            br_table 1 (;@11;) 2 (;@10;) 6 (;@6;) 3 (;@9;) 10 (;@2;) 7 (;@5;) 10 (;@2;) 4 (;@8;) 5 (;@7;) 10 (;@2;) 10 (;@2;) 8 (;@4;) 10 (;@2;) 10 (;@2;) 0 (;@12;) 10 (;@2;)
                          end
                          local.get 3
                          i32.load
                          i32.const 12
                          i32.sub
                          i32.load
                          local.set 4
                          local.get 2
                          local.get 2
                          i32.load offset=484
                          i32.store offset=48
                          local.get 3
                          local.get 4
                          i32.add
                          i32.const 81702
                          local.get 2
                          i32.const 48
                          i32.add
                          call $fn_213
                          local.get 3
                          i32.load
                          i32.const 12
                          i32.sub
                          i32.load
                          local.set 4
                          local.get 2
                          local.get 2
                          i32.load offset=484
                          i32.store offset=32
                          local.get 3
                          local.get 4
                          i32.add
                          i32.const 88945
                          local.get 2
                          i32.const 32
                          i32.add
                          call $fn_213
                          local.get 3
                          local.get 3
                          i32.load
                          i32.const 12
                          i32.sub
                          i32.load
                          i32.add
                          local.tee 4
                          i32.load offset=300
                          local.tee 5
                          i32.const 0
                          i32.lt_s
                          br_if 10 (;@1;)
                          local.get 5
                          local.get 4
                          i32.load offset=88
                          i32.ge_s
                          br_if 10 (;@1;)
                          local.get 4
                          i32.load offset=84
                          local.get 5
                          i32.const 2
                          i32.shl
                          i32.add
                          i32.const 101482
                          call $fn_224
                          i32.const 94360
                          br 8 (;@3;)
                        end
                        local.get 3
                        i32.load
                        i32.const 12
                        i32.sub
                        i32.load
                        local.set 4
                        local.get 2
                        local.get 2
                        i32.load offset=484
                        i32.store offset=96
                        local.get 3
                        local.get 4
                        i32.add
                        i32.const 100922
                        local.get 2
                        i32.const 96
                        i32.add
                        call $fn_213
                        local.get 3
                        i32.load
                        i32.const 12
                        i32.sub
                        i32.load
                        local.set 4
                        local.get 2
                        local.get 2
                        i32.load offset=484
                        i32.store offset=80
                        local.get 3
                        local.get 4
                        i32.add
                        i32.const 102413
                        local.get 2
                        i32.const 80
                        i32.add
                        call $fn_213
                        local.get 3
                        i32.load
                        i32.const 12
                        i32.sub
                        i32.load
                        local.set 4
                        local.get 2
                        local.get 2
                        i32.load offset=484
                        i32.store offset=64
                        local.get 3
                        local.get 4
                        i32.add
                        i32.const 102318
                        local.get 2
                        i32.const -64
                        i32.sub
                        call $fn_213
                        i32.const 94466
                        br 7 (;@3;)
                      end
                      local.get 3
                      i32.load
                      i32.const 12
                      i32.sub
                      i32.load
                      local.set 4
                      local.get 2
                      local.get 2
                      i32.load offset=484
                      local.tee 5
                      i32.store offset=144
                      local.get 2
                      local.get 5
                      i32.store offset=148
                      local.get 3
                      local.get 4
                      i32.add
                      i32.const 101160
                      local.get 2
                      i32.const 144
                      i32.add
                      call $fn_213
                      local.get 3
                      i32.load
                      i32.const 12
                      i32.sub
                      i32.load
                      local.set 4
                      local.get 2
                      local.get 2
                      i32.load offset=484
                      i32.store offset=128
                      local.get 3
                      local.get 4
                      i32.add
                      i32.const 103433
                      local.get 2
                      i32.const 128
                      i32.add
                      call $fn_213
                      local.get 3
                      i32.load
                      i32.const 12
                      i32.sub
                      i32.load
                      local.set 4
                      local.get 2
                      local.get 2
                      i32.load offset=484
                      i32.store offset=112
                      local.get 3
                      local.get 4
                      i32.add
                      i32.const 102318
                      local.get 2
                      i32.const 112
                      i32.add
                      call $fn_213
                      i32.const 94597
                      br 6 (;@3;)
                    end
                    local.get 3
                    i32.load
                    i32.const 12
                    i32.sub
                    i32.load
                    local.set 4
                    local.get 2
                    local.get 2
                    i32.load offset=484
                    i32.store offset=192
                    local.get 3
                    local.get 4
                    i32.add
                    i32.const 101112
                    local.get 2
                    i32.const 192
                    i32.add
                    call $fn_213
                    local.get 3
                    i32.load
                    i32.const 12
                    i32.sub
                    i32.load
                    local.set 4
                    local.get 2
                    local.get 2
                    i32.load offset=484
                    i32.store offset=176
                    local.get 3
                    local.get 4
                    i32.add
                    i32.const 103433
                    local.get 2
                    i32.const 176
                    i32.add
                    call $fn_213
                    local.get 3
                    i32.load
                    i32.const 12
                    i32.sub
                    i32.load
                    local.set 4
                    local.get 2
                    local.get 2
                    i32.load offset=484
                    i32.store offset=160
                    local.get 3
                    local.get 4
                    i32.add
                    i32.const 103378
                    local.get 2
                    i32.const 160
                    i32.add
                    call $fn_213
                    i32.const 94551
                    br 5 (;@3;)
                  end
                  local.get 3
                  i32.load
                  i32.const 12
                  i32.sub
                  i32.load
                  local.set 4
                  local.get 2
                  local.get 2
                  i32.load offset=484
                  local.tee 5
                  i32.store offset=240
                  local.get 2
                  local.get 5
                  i32.store offset=244
                  local.get 3
                  local.get 4
                  i32.add
                  i32.const 101405
                  local.get 2
                  i32.const 240
                  i32.add
                  call $fn_213
                  local.get 3
                  i32.load
                  i32.const 12
                  i32.sub
                  i32.load
                  local.set 4
                  local.get 2
                  local.get 2
                  i32.load offset=484
                  i32.store offset=224
                  local.get 3
                  local.get 4
                  i32.add
                  i32.const 102413
                  local.get 2
                  i32.const 224
                  i32.add
                  call $fn_213
                  local.get 3
                  i32.load
                  i32.const 12
                  i32.sub
                  i32.load
                  local.set 4
                  local.get 2
                  local.get 2
                  i32.load offset=484
                  i32.store offset=208
                  local.get 3
                  local.get 4
                  i32.add
                  i32.const 103378
                  local.get 2
                  i32.const 208
                  i32.add
                  call $fn_213
                  i32.const 94419
                  br 4 (;@3;)
                end
                local.get 3
                i32.load
                i32.const 12
                i32.sub
                i32.load
                local.set 4
                local.get 2
                local.get 2
                i32.load offset=484
                i32.store offset=288
                local.get 3
                local.get 4
                i32.add
                i32.const 81702
                local.get 2
                i32.const 288
                i32.add
                call $fn_213
                local.get 3
                i32.load
                i32.const 12
                i32.sub
                i32.load
                local.set 4
                local.get 2
                local.get 2
                i32.load offset=484
                i32.store offset=272
                local.get 3
                local.get 4
                i32.add
                i32.const 88984
                local.get 2
                i32.const 272
                i32.add
                call $fn_213
                local.get 3
                local.get 3
                i32.load
                i32.const 12
                i32.sub
                i32.load
                i32.add
                local.tee 4
                i32.load offset=300
                local.tee 5
                i32.const 0
                i32.lt_s
                br_if 5 (;@1;)
                local.get 5
                local.get 4
                i32.load offset=88
                i32.ge_s
                br_if 5 (;@1;)
                local.get 4
                i32.load offset=84
                local.get 5
                i32.const 2
                i32.shl
                i32.add
                i32.const 101579
                call $fn_224
                local.get 3
                i32.load
                i32.const 12
                i32.sub
                i32.load
                local.set 4
                local.get 2
                local.get 2
                i32.load offset=484
                i32.store offset=256
                local.get 3
                local.get 4
                i32.add
                i32.const 102413
                local.get 2
                i32.const 256
                i32.add
                call $fn_213
                i32.const 94383
                br 3 (;@3;)
              end
              local.get 3
              i32.load
              i32.const 12
              i32.sub
              i32.load
              local.set 4
              local.get 2
              local.get 2
              i32.load offset=484
              i32.store offset=336
              local.get 3
              local.get 4
              i32.add
              i32.const 81702
              local.get 2
              i32.const 336
              i32.add
              call $fn_213
              local.get 3
              i32.load
              i32.const 12
              i32.sub
              i32.load
              local.set 4
              local.get 2
              local.get 2
              i32.load offset=484
              i32.store offset=320
              local.get 3
              local.get 4
              i32.add
              i32.const 87256
              local.get 2
              i32.const 320
              i32.add
              call $fn_213
              local.get 3
              local.get 3
              i32.load
              i32.const 12
              i32.sub
              i32.load
              i32.add
              local.tee 4
              i32.load offset=300
              local.tee 5
              i32.const 0
              i32.lt_s
              br_if 4 (;@1;)
              local.get 5
              local.get 4
              i32.load offset=88
              i32.ge_s
              br_if 4 (;@1;)
              local.get 4
              i32.load offset=84
              local.get 5
              i32.const 2
              i32.shl
              i32.add
              i32.const 101294
              call $fn_224
              local.get 3
              i32.load
              i32.const 12
              i32.sub
              i32.load
              local.set 4
              local.get 2
              local.get 2
              i32.load offset=484
              i32.store offset=304
              local.get 3
              local.get 4
              i32.add
              i32.const 102318
              local.get 2
              i32.const 304
              i32.add
              call $fn_213
              i32.const 94680
              br 2 (;@3;)
            end
            local.get 3
            i32.load
            i32.const 12
            i32.sub
            i32.load
            local.set 4
            local.get 2
            local.get 2
            i32.load offset=484
            i32.store offset=384
            local.get 3
            local.get 4
            i32.add
            i32.const 82024
            local.get 2
            i32.const 384
            i32.add
            call $fn_213
            local.get 3
            i32.load
            i32.const 12
            i32.sub
            i32.load
            local.set 4
            local.get 2
            local.get 2
            i32.load offset=484
            i32.store offset=368
            local.get 3
            local.get 4
            i32.add
            i32.const 88945
            local.get 2
            i32.const 368
            i32.add
            call $fn_213
            local.get 3
            local.get 3
            i32.load
            i32.const 12
            i32.sub
            i32.load
            i32.add
            local.tee 4
            i32.load offset=300
            local.tee 5
            i32.const 0
            i32.lt_s
            br_if 3 (;@1;)
            local.get 5
            local.get 4
            i32.load offset=88
            i32.ge_s
            br_if 3 (;@1;)
            local.get 4
            i32.load offset=84
            local.get 5
            i32.const 2
            i32.shl
            i32.add
            i32.const 101522
            call $fn_224
            local.get 3
            i32.load
            i32.const 12
            i32.sub
            i32.load
            local.set 4
            local.get 2
            local.get 2
            i32.load offset=484
            i32.store offset=352
            local.get 3
            local.get 4
            i32.add
            i32.const 103433
            local.get 2
            i32.const 352
            i32.add
            call $fn_213
            i32.const 94516
            br 1 (;@3;)
          end
          local.get 3
          i32.load
          i32.const 12
          i32.sub
          i32.load
          local.set 4
          local.get 2
          local.get 2
          i32.load offset=484
          i32.store offset=432
          local.get 3
          local.get 4
          i32.add
          i32.const 82277
          local.get 2
          i32.const 432
          i32.add
          call $fn_213
          local.get 3
          i32.load
          i32.const 12
          i32.sub
          i32.load
          local.set 4
          local.get 2
          local.get 2
          i32.load offset=484
          i32.store offset=416
          local.get 3
          local.get 4
          i32.add
          i32.const 88945
          local.get 2
          i32.const 416
          i32.add
          call $fn_213
          local.get 3
          local.get 3
          i32.load
          i32.const 12
          i32.sub
          i32.load
          i32.add
          local.tee 4
          i32.load offset=300
          local.tee 5
          i32.const 0
          i32.lt_s
          br_if 2 (;@1;)
          local.get 5
          local.get 4
          i32.load offset=88
          i32.ge_s
          br_if 2 (;@1;)
          local.get 4
          i32.load offset=84
          local.get 5
          i32.const 2
          i32.shl
          i32.add
          i32.const 101237
          call $fn_224
          local.get 3
          i32.load
          i32.const 12
          i32.sub
          i32.load
          local.set 4
          local.get 2
          local.get 2
          i32.load offset=484
          i32.store offset=400
          local.get 3
          local.get 4
          i32.add
          i32.const 103378
          local.get 2
          i32.const 400
          i32.add
          call $fn_213
          i32.const 94646
        end
        local.set 4
        local.get 3
        i32.load
        i32.const 12
        i32.sub
        i32.load
        local.set 5
        local.get 2
        local.get 7
        i32.load
        i32.const 8
        i32.add
        i32.store offset=16
        local.get 3
        local.get 5
        i32.add
        local.get 4
        local.get 2
        i32.const 16
        i32.add
        call $fn_213
      end
      local.get 6
      i32.load offset=96
      i32.const 3
      i32.eq
      if  ;; label = @2
        local.get 3
        local.get 3
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        local.tee 6
        i32.load offset=300
        local.tee 4
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 4
        local.get 6
        i32.load offset=88
        i32.ge_s
        br_if 1 (;@1;)
        local.get 6
        i32.load offset=84
        local.get 4
        i32.const 2
        i32.shl
        i32.add
        i32.const 86304
        call $fn_224
      end
      local.get 2
      i64.const 0
      i64.store offset=8
      local.get 2
      i64.const 0
      i64.store offset=488 align=4
      local.get 2
      i32.const 472
      i32.add
      local.tee 6
      local.get 0
      i32.const 0
      i32.const 0
      i32.const 0
      local.get 1
      local.get 2
      i32.const 8
      i32.add
      call $fn_430
      local.get 3
      i32.load
      i32.const 12
      i32.sub
      i32.load
      local.get 2
      local.get 2
      i32.load offset=472
      i32.const 8
      i32.add
      i32.store
      local.get 3
      i32.add
      i32.const 86325
      local.get 2
      call $fn_213
      local.get 6
      call $fn_209
      drop
      local.get 7
      call $fn_209
      drop
      local.get 2
      i32.const 496
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 12716
  ;; Public source: (anonymous namespace)::CircularRRectEffect::onAddToKey(GrShaderCaps const&, skgpu::KeyBuilder*) const | src/gpu/ganesh/effects/GrRRectEffect.cpp | match: exact
  ;; Initial table slot: 7758
  (func $fn_12716 (type 4) (param i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    global.set 0
    local.get 0
    i32.load offset=96
    local.set 3
    local.get 0
    i32.load offset=100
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
    local.set 4
    local.get 1
    local.get 1
    i64.load offset=8 align=4
    i64.store
    local.get 2
    i32.const 32
    local.get 3
    local.get 0
    i32.const 3
    i32.shl
    i32.or
    local.get 1
    local.get 4
    call_indirect (type 6)
    local.get 1
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 12717
  ;; Public source: portable::min_2_floats(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 636
  (func $fn_12717 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load offset=32
    local.get 12
    v128.load
    f32x4.pmin
    v128.store
    local.get 12
    local.get 12
    v128.load offset=48
    local.get 12
    v128.load offset=16
    f32x4.pmin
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
  ;; Function 12718
  ;; Public source: (anonymous namespace)::CircularRRectEffect::onMakeProgramImpl() const | src/gpu/ganesh/effects/GrRRectEffect.cpp | match: exact
  ;; Initial table slot: 7757
  (func $fn_12718 (type 1) (param i32) (result i32)
    i32.const 80
    call $allocate_or_abort_207
    local.tee 0
    i32.const 0
    i32.const 80
    memory.fill
    local.get 0
    i32.const 1837868
    i32.store
    local.get 0
    i32.const 4
    i32.add
    i32.const 1853300
    i32.store
    local.get 0
    v128.const i32x4 0x00000000 0x00000001 0xffffffff 0xffffffff
    v128.store offset=12 align=4
    local.get 0
    i32.const 1842196
    i32.store
    local.get 0
    i32.const 0
    i32.store offset=8
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=28 align=4
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=44 align=4
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=60 align=4
    local.get 0
    i32.const 0
    i32.store offset=76
    local.get 0)
  ;; Function 12719
  ;; Public source: (anonymous namespace)::CircularRRectEffect::clone() const | src/gpu/ganesh/effects/GrRRectEffect.cpp | match: exact
  ;; Initial table slot: 7756
  (func $fn_12719 (type 1) (param i32) (result i32)
    (local i32 i32)
    i32.const 104
    call $fn_357
    local.set 1
    local.get 0
    i32.load offset=4
    local.set 2
    local.get 1
    local.get 1
    i32.const 8
    i32.add
    i32.store offset=16
    local.get 1
    i32.const 1837784
    i32.store
    local.get 1
    local.get 2
    i32.store offset=4
    local.get 1
    i32.const 0
    i32.store offset=28
    local.get 1
    i64.const 17179869184
    i64.store offset=20 align=4
    local.get 0
    i32.load offset=32
    local.set 2
    local.get 1
    i32.const 0
    i32.store8 offset=40
    local.get 1
    i32.const 0
    i32.store offset=36
    local.get 1
    local.get 2
    i32.store offset=32
    local.get 1
    local.get 0
    call $fn_800
    local.get 1
    i32.const 1842156
    i32.store
    local.get 1
    local.get 0
    v128.load offset=44 align=4
    v128.store offset=44 align=4
    local.get 1
    local.get 0
    v128.load offset=60 align=4
    v128.store offset=60 align=4
    local.get 1
    local.get 0
    v128.load offset=76 align=4
    v128.store offset=76 align=4
    local.get 1
    local.get 0
    i32.load offset=92
    i32.store offset=92
    local.get 1
    local.get 0
    i32.load offset=96
    i32.store offset=96
    local.get 1
    local.get 0
    i32.load offset=100
    i32.store offset=100
    local.get 1)
  ;; Function 12720
  ;; Public source: (anonymous namespace)::CircularRRectEffect::name() const | src/gpu/ganesh/effects/GrRRectEffect.cpp | match: exact
  ;; Initial table slot: 7755
  (func $fn_12720 (type 1) (param i32) (result i32)
    i32.const 31823)
  ;; Function 12721
  ;; Initial table slot: 7753
  (func $fn_12721 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i64 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 5
    global.set 0
    local.get 1
    i32.load
    local.set 7
    local.get 2
    i64.load align=4
    local.set 6
    local.get 4
    i32.load
    local.set 1
    local.get 4
    i32.const 0
    i32.store
    local.get 5
    local.get 1
    i32.store offset=20
    local.get 0
    i32.load offset=4
    local.set 1
    local.get 0
    i32.load offset=12
    local.set 2
    local.get 0
    i32.load offset=8
    i32.load
    local.set 0
    local.get 5
    local.get 6
    i64.store offset=8
    local.get 5
    local.get 6
    i64.store offset=48
    local.get 5
    i32.const 56
    i32.add
    local.get 1
    local.get 7
    local.get 0
    local.get 2
    local.get 5
    i32.const 8
    i32.add
    local.get 3
    local.get 5
    i32.const 20
    i32.add
    call $fn_6130
    block  ;; label = @1
      local.get 5
      i32.load offset=60
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      i32.const 0
      i32.store offset=60
      local.get 5
      i32.load offset=56
      local.set 2
      local.get 5
      i32.const 0
      i32.store offset=40
      local.get 1
      local.get 2
      local.get 0
      local.get 5
      i32.const 24
      i32.add
      call $fn_454
      local.get 5
      i32.load offset=60
      local.set 0
      local.get 5
      i32.const 0
      i32.store offset=60
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    block  ;; label = @1
      local.get 5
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
    local.get 5
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 12722
  ;; Initial table slot: 7750
  (func $fn_12722 (type 2) (param i32 i32)
    local.get 1
    i32.const 1842120
    i32.store
    local.get 1
    local.get 0
    i64.load offset=4 align=4
    i64.store offset=4 align=4
    local.get 1
    local.get 0
    i32.load offset=12
    i32.store offset=12)
  ;; Function 12723
  ;; Initial table slot: 7749
  (func $fn_12723 (type 1) (param i32) (result i32)
    (local i32)
    i32.const 16
    call $allocate_or_abort_207
    local.tee 1
    i32.const 1842120
    i32.store
    local.get 1
    local.get 0
    i64.load offset=4 align=4
    i64.store offset=4 align=4
    local.get 1
    local.get 0
    i32.load offset=12
    i32.store offset=12
    local.get 1)
  ;; Function 12724
  ;; Public source: portable::min_float(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 635
  (func $fn_12724 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load offset=16
    local.get 12
    v128.load
    f32x4.pmin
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
  ;; Function 12725
  ;; Initial table slot: 7742
  (func $fn_12725 (type 1) (param i32) (result i32)
    local.get 0
    i32.load8_u offset=69
    i32.const -1
    i32.xor
    i32.const 1
    i32.and)
  ;; Function 12726
  ;; Public source: portable::min_n_floats(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 634
  (func $fn_12726 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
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
      f32x4.pmin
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
  ;; Function 12727
  ;; Public source: portable::min_imm_float(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 633
  (func $fn_12727 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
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
    f32x4.pmin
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
  ;; Function 12728
  ;; Public source: skgpu::ganesh::SurfaceDrawContext::willReplaceOpsTask(skgpu::ganesh::OpsTask*, skgpu::ganesh::OpsTask*) | src/gpu/ganesh/SurfaceDrawContext.cpp | match: exact
  ;; Initial table slot: 7741
  (func $fn_12728 (type 4) (param i32 i32 i32)
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load8_u offset=69
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const 1
      i32.store8 offset=136
      local.get 2
      i32.const 2
      i32.store offset=132
    end)
  ;; Function 12729
  ;; Public source: DisableColorXP::makeProgramImpl() const::Impl::emitOutputsForBlendState(GrXferProcessor::ProgramImpl::EmitArgs const&) | src/gpu/ganesh/effects/GrDisableColorXP.cpp | match: exact
  ;; Initial table slot: 7735
  (func $fn_12729 (type 2) (param i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 0
    global.set 0
    local.get 1
    i32.load offset=8
    i32.load8_u offset=82
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 1
      i32.load
      local.tee 2
      i32.load
      i32.const 12
      i32.sub
      i32.load
      local.set 3
      local.get 0
      local.get 1
      i32.load offset=24
      i32.store
      local.get 2
      local.get 3
      i32.add
      i32.const 101636
      local.get 0
      call $fn_213
    end
    local.get 0
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 12730
  ;; Initial table slot: 7732
  (func $fn_12730 (type 2) (param i32 i32)
    local.get 1
    i32.const 0
    i32.store8 offset=20)
  ;; Function 12731
  ;; Public source: DisableColorXP::name() const | src/gpu/ganesh/effects/GrDisableColorXP.cpp | match: exact
  ;; Initial table slot: 7729
  (func $fn_12731 (type 1) (param i32) (result i32)
    i32.const 39426)
  ;; Function 12732
  ;; Public source: portable::max_4_uints(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 632
  (func $fn_12732 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.get 12
    v128.load offset=64
    i32x4.max_u
    v128.store
    local.get 12
    local.get 12
    v128.load offset=16
    local.get 12
    v128.load offset=80
    i32x4.max_u
    v128.store offset=16
    local.get 12
    local.get 12
    v128.load offset=32
    local.get 12
    v128.load offset=96
    i32x4.max_u
    v128.store offset=32
    local.get 12
    local.get 12
    v128.load offset=48
    local.get 12
    v128.load offset=112
    i32x4.max_u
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
  ;; Function 12733
  ;; Initial table slot: 7730
  (func $fn_12733 (type 1) (param i32) (result i32)
    i32.const 4
    call $allocate_or_abort_207
    local.tee 0
    i32.const 1842032
    i32.store
    local.get 0)
  ;; Function 12734
  ;; Public source: skgpu::ganesh::DrawableOp::name() const | src/gpu/ganesh/ops/DrawableOp.cpp | match: exact
  ;; Initial table slot: 7723
  (func $fn_12734 (type 1) (param i32) (result i32)
    i32.const 61312)
  ;; Function 12735
  ;; Public source: skgpu::ganesh::DrawableOp::~DrawableOp() | match: likely
  ;; Initial table slot: 7722
  (func $fn_12735 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.load offset=36
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=36
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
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
  ;; Function 12736
  ;; Public source: skgpu::ganesh::DrawableOp::~DrawableOp() | src/gpu/ganesh/ops/DrawableOp.cpp | match: exact
  ;; Initial table slot: 7721
  (func $fn_12736 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=36
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=36
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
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
  ;; Function 12737
  ;; Public source: skgpu::ganesh::DrawableOp::onExecute(GrOpFlushState*, SkRect const&) | src/gpu/ganesh/ops/DrawableOp.cpp | match: exact
  ;; Initial table slot: 7727
  (func $fn_12737 (type 5) (param i32 i32 i32) (result i32)
    local.get 0
    i32.load offset=36
    local.set 2
    local.get 1
    i32.load offset=216
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=36
    local.get 1
    i32.const 1
    i32.store offset=24
    local.get 1
    local.get 2
    local.get 1
    i32.load
    i32.load offset=72
    call_indirect (type 3))
  ;; Function 12738
  ;; Public source: skgpu::ganesh::LatticeOp::(anonymous namespace)::LatticeGP::makeProgramImpl(GrShaderCaps const&) const::Impl::onEmitCode(GrGeometryProcessor::ProgramImpl::EmitArgs&, GrGeometryProcessor::ProgramImpl::GrGPArgs*) | src/gpu/ganesh/ops/LatticeOp.cpp | match: close
  ;; Initial table slot: 7720
  (func $fn_12738 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 3
    global.set 0
    local.get 0
    i32.const 24
    i32.add
    local.tee 13
    local.get 1
    i32.load offset=12
    local.get 1
    i32.load offset=20
    local.tee 0
    i32.load offset=108
    call $fn_1855
    local.get 1
    i32.load offset=8
    local.get 0
    call $fn_597
    local.get 1
    i32.load
    local.get 2
    local.get 0
    i32.load offset=44
    call $fn_1278
    local.get 0
    i32.load8_u offset=68
    local.set 6
    local.get 3
    i32.const 60
    i32.add
    local.tee 10
    local.get 0
    i32.load offset=60
    call $fn_236
    local.set 7
    local.get 3
    i64.const 2
    i64.store offset=40 align=4
    local.get 3
    local.get 6
    i32.store8 offset=36
    local.get 3
    i32.const 48
    i32.add
    local.tee 12
    local.get 7
    call $fn_234
    local.set 4
    local.get 3
    i32.const 52
    i32.add
    local.tee 6
    i32.const 1853300
    i32.store
    local.get 6
    local.set 5
    local.get 3
    i32.const 56
    i32.add
    local.tee 8
    i32.const 1853300
    i32.store
    local.get 8
    local.set 9
    local.get 7
    call $fn_209
    drop
    local.get 2
    local.get 3
    i32.load offset=44
    i32.store offset=32
    local.get 2
    local.get 3
    i64.load offset=36 align=4
    i64.store offset=24 align=4
    local.get 2
    i32.load offset=36
    local.tee 7
    local.get 4
    i32.load
    local.tee 11
    i32.ne
    if  ;; label = @1
      local.get 2
      local.get 11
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
    local.tee 11
    i32.ne
    if  ;; label = @1
      local.get 2
      local.get 11
      i32.store offset=40
      local.get 5
      local.get 7
      i32.store
    end
    local.get 2
    i32.load offset=44
    local.tee 7
    local.get 9
    i32.load
    local.tee 11
    i32.ne
    if  ;; label = @1
      local.get 2
      local.get 11
      i32.store offset=44
      local.get 9
      local.get 7
      i32.store
    end
    local.get 9
    call $fn_209
    drop
    local.get 5
    call $fn_209
    drop
    local.get 4
    call $fn_209
    drop
    block  ;; label = @1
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
      br_if 0 (;@1;)
      local.get 4
      local.get 2
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=84
      local.get 4
      i32.const 2
      i32.shl
      i32.add
      i32.const 83181
      call $fn_224
      local.get 1
      i32.load offset=8
      local.get 0
      i32.load8_u offset=68
      local.set 5
      local.get 10
      local.get 0
      i32.load offset=60
      call $fn_236
      local.set 2
      local.get 3
      i64.const 2
      i64.store offset=40 align=4
      local.get 3
      local.get 5
      i32.store8 offset=36
      local.get 12
      local.get 2
      call $fn_234
      local.set 5
      local.get 6
      i32.const 1853300
      i32.store
      local.get 8
      i32.const 1853300
      i32.store
      local.get 2
      call $fn_209
      drop
      local.get 3
      i32.const 36
      i32.add
      local.tee 2
      i32.const 36946
      i32.const 0
      call $fn_525
      local.get 8
      call $fn_209
      drop
      local.get 6
      call $fn_209
      drop
      local.get 5
      call $fn_209
      drop
      local.get 1
      i32.load offset=4
      local.tee 4
      local.get 4
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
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
      i32.const 85085
      call $fn_224
      local.get 1
      i32.load offset=8
      local.get 0
      i32.load8_u offset=84
      local.set 9
      local.get 10
      local.get 0
      i32.load offset=76
      call $fn_236
      local.set 4
      local.get 3
      i64.const 2
      i64.store offset=40 align=4
      local.get 3
      local.get 9
      i32.store8 offset=36
      local.get 12
      local.get 4
      call $fn_234
      local.set 9
      local.get 6
      i32.const 1853300
      i32.store
      local.get 8
      i32.const 1853300
      i32.store
      local.get 4
      call $fn_209
      drop
      local.get 2
      i32.const 49277
      i32.const 1
      call $fn_525
      local.get 8
      call $fn_209
      drop
      local.get 6
      call $fn_209
      drop
      local.get 9
      call $fn_209
      drop
      local.get 1
      i32.load offset=4
      local.tee 4
      i32.load
      i32.const 12
      i32.sub
      i32.load
      local.set 5
      local.get 3
      local.get 1
      i32.load offset=24
      i32.store offset=32
      local.get 4
      local.get 5
      i32.add
      i32.const 84103
      local.get 3
      i32.const 32
      i32.add
      call $fn_213
      local.get 1
      i32.load offset=8
      local.get 0
      i32.load8_u offset=100
      local.set 5
      local.get 10
      local.get 0
      i32.load offset=92
      call $fn_236
      local.set 0
      local.get 3
      i64.const 2
      i64.store offset=40 align=4
      local.get 3
      local.get 5
      i32.store8 offset=36
      local.get 12
      local.get 0
      call $fn_234
      local.set 10
      local.get 6
      i32.const 1853300
      i32.store
      local.get 8
      i32.const 1853300
      i32.store
      local.get 0
      call $fn_209
      drop
      local.get 2
      local.get 1
      i32.load offset=24
      i32.const 1
      call $fn_525
      local.get 8
      call $fn_209
      drop
      local.get 6
      call $fn_209
      drop
      local.get 10
      call $fn_209
      drop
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
      local.get 0
      local.get 2
      i32.add
      i32.const 115185
      local.get 3
      i32.const 16
      i32.add
      call $fn_213
      local.get 1
      i32.load offset=4
      local.tee 0
      local.get 0
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      local.get 1
      i32.load offset=24
      local.get 1
      i32.load offset=32
      i32.load
      i32.const 108744
      local.get 13
      call $fn_3893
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
      i32.const 104767
      call $fn_224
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
      i32.const -64
      i32.sub
      global.set 0
      return
    end
    unreachable)
  ;; Function 12739
  ;; Public source: skgpu::ganesh::LatticeOp::(anonymous namespace)::LatticeGP::makeProgramImpl(GrShaderCaps const&) const::Impl::setData(GrGLSLProgramDataManager const&, GrShaderCaps const&, GrGeometryProcessor const&) | src/gpu/ganesh/ops/LatticeOp.cpp | match: exact
  ;; Initial table slot: 7719
  (func $fn_12739 (type 6) (param i32 i32 i32 i32)
    local.get 3
    i32.load offset=108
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
  ;; Function 12740
  ;; Initial table slot: 7717
  (func $fn_12740 (type 3) (param i32 i32) (result i32)
    local.get 0
    i32.const 112
    i32.add)
  ;; Function 12741
  ;; Initial table slot: 7716
  (func $fn_12741 (type 3) (param i32 i32) (result i32)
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
    i32.const 1841924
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
  ;; Function 12742
  ;; Public source: portable::max_3_uints(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 631
  (func $fn_12742 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.get 12
    v128.load offset=48
    i32x4.max_u
    v128.store
    local.get 12
    local.get 12
    v128.load offset=16
    local.get 12
    v128.load offset=64
    i32x4.max_u
    v128.store offset=16
    local.get 12
    local.get 12
    v128.load offset=32
    local.get 12
    v128.load offset=80
    i32x4.max_u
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
  ;; Function 12743
  ;; Public source: skgpu::ganesh::LatticeOp::(anonymous namespace)::LatticeGP::addToKey(GrShaderCaps const&, skgpu::KeyBuilder*) const | src/gpu/ganesh/ops/LatticeOp.cpp | match: exact
  ;; Initial table slot: 7715
  (func $fn_12743 (type 4) (param i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    global.set 0
    local.get 0
    i32.load offset=108
    call $fn_2205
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
    local.get 1
    local.get 3
    call_indirect (type 6)
    local.get 1
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 12744
  ;; Initial table slot: 7714
  (func $fn_12744 (type 1) (param i32) (result i32)
    i32.const 74915)
  ;; Function 12745
  ;; Initial table slot: 7713
  (func $fn_12745 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.const 1841892
    i32.store
    local.get 0
    i32.const 128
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
      i32.load offset=108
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
  ;; Function 12746
  ;; Initial table slot: 7712
  (func $fn_12746 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 1841892
    i32.store
    local.get 0
    i32.const 128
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
      i32.load offset=108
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
  ;; Function 12747
  ;; Initial table slot: 7711
  (func $fn_12747 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 i64 i64 v128 v128)
    global.get 0
    i32.const 144
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=164
          local.tee 8
          br_if 0 (;@3;)
          local.get 0
          local.get 1
          call $fn_632
          local.get 0
          i32.load offset=164
          local.tee 8
          br_if 0 (;@3;)
          br 1 (;@2;)
        end
        i32.const 1
        local.set 2
        local.get 0
        i32.load offset=124
        local.tee 14
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        i32.const 1
        local.set 4
        local.get 14
        i32.const 1
        i32.and
        local.set 10
        local.get 0
        i32.load offset=120
        local.set 13
        block (result i64)  ;; label = @3
          local.get 14
          i32.const 1
          i32.eq
          if  ;; label = @4
            i32.const 0
            local.set 2
            i64.const 0
            br 1 (;@3;)
          end
          local.get 14
          i32.const 2147483646
          i32.and
          local.set 11
          i32.const 0
          local.set 2
          loop  ;; label = @4
            local.get 13
            local.get 2
            i32.const 1
            i32.or
            i32.const 76
            i32.mul
            i32.add
            i32.load offset=40
            i64.load32_s offset=84
            local.get 13
            local.get 2
            i32.const 76
            i32.mul
            i32.add
            i32.load offset=40
            i64.load32_s offset=84
            local.get 38
            i64.extend32_s
            i64.add
            local.tee 39
            i64.extend32_s
            i64.add
            local.tee 38
            i64.const 2147483648
            i64.add
            i64.const 4294967296
            i64.lt_u
            local.get 39
            i64.const 2147483648
            i64.add
            i64.const 4294967296
            i64.lt_u
            i32.and
            local.get 4
            i32.and
            local.set 4
            local.get 2
            i32.const 2
            i32.add
            local.set 2
            local.get 5
            i32.const 2
            i32.add
            local.tee 5
            local.get 11
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 38
          i64.extend32_s
        end
        local.set 39
        local.get 10
        if  ;; label = @3
          local.get 39
          local.get 13
          local.get 2
          i32.const 76
          i32.mul
          i32.add
          i32.load offset=40
          i64.load32_s offset=84
          i64.add
          local.tee 38
          i64.const 2147483648
          i64.add
          i64.const 4294967296
          i64.lt_u
          local.get 4
          i32.and
          local.set 4
        end
        i32.const 1
        local.set 2
        local.get 4
        i32.eqz
        if  ;; label = @3
          i32.const 0
          local.set 2
          br 1 (;@2;)
        end
        local.get 38
        i64.eqz
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 3
          i32.const 84
          i32.add
          local.get 1
          local.get 8
          i32.load offset=132
          i32.load offset=20
          local.get 38
          i32.wrap_i64
          call $fn_1847
          local.tee 17
          i32.load
          local.tee 13
          if  ;; label = @4
            local.get 13
            local.set 2
            loop  ;; label = @5
              local.get 16
              local.get 0
              i32.load offset=124
              i32.ge_s
              br_if 4 (;@1;)
              local.get 0
              i32.load offset=120
              local.get 16
              i32.const 76
              i32.mul
              i32.add
              local.set 4
              block (result i32)  ;; label = @6
                local.get 0
                i32.load8_u offset=156
                local.tee 11
                i32.const 1
                i32.eq
                if  ;; label = @7
                  local.get 4
                  i32.load offset=72
                  local.set 1
                  local.get 4
                  i32.load offset=68
                  local.set 8
                  local.get 4
                  i32.load offset=64
                  local.set 10
                  local.get 4
                  i32.load offset=60
                  br 1 (;@6;)
                end
                local.get 4
                i32.const 60
                i32.add
                call $fn_449
              end
              local.set 12
              local.get 4
              i32.load offset=36
              local.tee 5
              i32.const 128
              i32.and
              if  ;; label = @6
                local.get 4
                local.get 4
                call $fn_252
                local.tee 5
                i32.store offset=36
              end
              local.get 5
              i32.const 12
              i32.and
              local.tee 18
              i32.eqz
              if  ;; label = @6
                i32.const 0
                local.set 5
                i32.const 0
                local.set 6
                block  ;; label = @7
                  local.get 4
                  i32.load offset=40
                  local.tee 9
                  i32.load offset=28
                  local.tee 7
                  i32.const 0
                  i32.le_s
                  br_if 0 (;@7;)
                  local.get 4
                  f32.load
                  local.set 20
                  local.get 4
                  f32.load offset=8
                  local.set 21
                  local.get 9
                  i32.load offset=24
                  local.set 15
                  local.get 7
                  i32.const 4
                  i32.ge_u
                  if  ;; label = @8
                    local.get 7
                    i32.const 2147483644
                    i32.and
                    local.set 5
                    local.get 21
                    f32x4.splat
                    local.set 40
                    local.get 20
                    f32x4.splat
                    local.set 41
                    loop  ;; label = @9
                      local.get 15
                      local.get 6
                      i32.const 2
                      i32.shl
                      i32.add
                      local.tee 19
                      local.get 40
                      local.get 41
                      local.get 19
                      v128.load align=4
                      f32x4.mul
                      f32x4.add
                      v128.store align=4
                      local.get 6
                      i32.const 4
                      i32.add
                      local.tee 6
                      local.get 5
                      i32.ne
                      br_if 0 (;@9;)
                    end
                    local.get 5
                    local.get 7
                    i32.eq
                    br_if 1 (;@7;)
                  end
                  loop  ;; label = @8
                    local.get 15
                    local.get 5
                    i32.const 2
                    i32.shl
                    i32.add
                    local.tee 6
                    local.get 21
                    local.get 20
                    local.get 6
                    f32.load
                    f32.mul
                    f32.add
                    f32.store
                    local.get 5
                    i32.const 1
                    i32.add
                    local.tee 5
                    local.get 7
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                block  ;; label = @7
                  local.get 9
                  i32.load offset=40
                  local.tee 7
                  i32.const 0
                  i32.le_s
                  br_if 0 (;@7;)
                  local.get 4
                  f32.load offset=16
                  local.set 20
                  local.get 4
                  f32.load offset=20
                  local.set 21
                  local.get 9
                  i32.load offset=36
                  local.set 9
                  i32.const 0
                  local.set 5
                  local.get 7
                  i32.const 4
                  i32.ge_u
                  if  ;; label = @8
                    local.get 7
                    i32.const 2147483644
                    i32.and
                    local.set 5
                    local.get 21
                    f32x4.splat
                    local.set 40
                    local.get 20
                    f32x4.splat
                    local.set 41
                    i32.const 0
                    local.set 6
                    loop  ;; label = @9
                      local.get 9
                      local.get 6
                      i32.const 2
                      i32.shl
                      i32.add
                      local.tee 15
                      local.get 40
                      local.get 41
                      local.get 15
                      v128.load align=4
                      f32x4.mul
                      f32x4.add
                      v128.store align=4
                      local.get 6
                      i32.const 4
                      i32.add
                      local.tee 6
                      local.get 5
                      i32.ne
                      br_if 0 (;@9;)
                    end
                    local.get 5
                    local.get 7
                    i32.eq
                    br_if 1 (;@7;)
                  end
                  loop  ;; label = @8
                    local.get 9
                    local.get 5
                    i32.const 2
                    i32.shl
                    i32.add
                    local.tee 6
                    local.get 21
                    local.get 20
                    local.get 6
                    f32.load
                    f32.mul
                    f32.add
                    f32.store
                    local.get 5
                    i32.const 1
                    i32.add
                    local.tee 5
                    local.get 7
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
              end
              local.get 3
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=64 align=8
              local.get 3
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=48 align=8
              local.get 0
              i32.load offset=132
              i64.load offset=120
              local.set 38
              block  ;; label = @6
                i32.const 1869120
                i32.atomic.load8_u
                i32.const 1
                i32.and
                br_if 0 (;@6;)
                i32.const 1869120
                call $fn_215
                i32.eqz
                br_if 0 (;@6;)
                i32.const 1869104
                v128.const i32x4 0x3f000000 0x3f000000 0xbf000000 0xbf000000
                v128.store
                i32.const 1869120
                i32.const 257
                i32.store16 align=1
              end
              block  ;; label = @6
                i32.const 1869152
                i32.atomic.load8_u
                i32.const 1
                i32.and
                br_if 0 (;@6;)
                i32.const 1869152
                call $fn_215
                i32.eqz
                br_if 0 (;@6;)
                i32.const 1869136
                v128.const i32x4 0x00000000 0x3f800000 0x00000000 0x3f800000
                v128.store
                i32.const 1869152
                i32.const 257
                i32.store16 align=1
              end
              block  ;; label = @6
                i32.const 1869184
                i32.atomic.load8_u
                i32.const 1
                i32.and
                br_if 0 (;@6;)
                i32.const 1869184
                call $fn_215
                i32.eqz
                br_if 0 (;@6;)
                i32.const 1869168
                v128.const i32x4 0x3f800000 0xbf800000 0x3f800000 0xbf800000
                v128.store
                i32.const 1869184
                i32.const 257
                i32.store16 align=1
              end
              local.get 4
              i32.load offset=40
              local.get 3
              i32.const -64
              i32.sub
              local.get 3
              i32.const 48
              i32.add
              i32.const 0
              i32.const 0
              call $fn_2661
              if  ;; label = @6
                f32.const 0x1p+0 (;=1;)
                local.get 38
                i32.wrap_i64
                f32.convert_i32_s
                f32.div
                local.set 29
                f32.const 0x1p+0 (;=1;)
                local.get 38
                i64.const 32
                i64.shr_u
                i32.wrap_i64
                f32.convert_i32_s
                f32.div
                local.set 30
                loop  ;; label = @7
                  local.get 30
                  local.get 3
                  i32.load offset=76
                  f32.convert_i32_s
                  local.tee 20
                  f32.mul
                  local.set 25
                  local.get 29
                  local.get 3
                  i32.load offset=72
                  f32.convert_i32_s
                  local.tee 21
                  f32.mul
                  local.set 26
                  local.get 30
                  local.get 3
                  i32.load offset=68
                  f32.convert_i32_s
                  local.tee 22
                  f32.mul
                  local.set 27
                  local.get 29
                  local.get 3
                  i32.load offset=64
                  f32.convert_i32_s
                  local.tee 31
                  f32.mul
                  local.set 28
                  local.get 30
                  i32.const 1869116
                  f32.load
                  local.get 20
                  f32.add
                  f32.mul
                  local.set 23
                  local.get 29
                  i32.const 1869112
                  f32.load
                  local.get 21
                  f32.add
                  f32.mul
                  local.set 24
                  local.get 30
                  i32.const 1869108
                  f32.load
                  local.get 22
                  f32.add
                  f32.mul
                  local.set 21
                  local.get 29
                  i32.const 1869104
                  f32.load
                  local.get 31
                  f32.add
                  f32.mul
                  local.set 22
                  block  ;; label = @8
                    local.get 0
                    i32.load offset=136
                    i32.const 1
                    i32.ne
                    if  ;; label = @9
                      local.get 21
                      local.set 20
                      br 1 (;@8;)
                    end
                    local.get 23
                    i32.const 1869180
                    f32.load
                    local.tee 31
                    f32.mul
                    i32.const 1869148
                    f32.load
                    local.tee 32
                    f32.add
                    local.set 20
                    local.get 24
                    i32.const 1869176
                    f32.load
                    local.tee 33
                    f32.mul
                    i32.const 1869144
                    f32.load
                    local.tee 34
                    f32.add
                    local.set 24
                    local.get 21
                    i32.const 1869172
                    f32.load
                    local.tee 21
                    f32.mul
                    i32.const 1869140
                    f32.load
                    local.tee 35
                    f32.add
                    local.set 23
                    local.get 22
                    i32.const 1869168
                    f32.load
                    local.tee 36
                    f32.mul
                    i32.const 1869136
                    f32.load
                    local.tee 37
                    f32.add
                    local.set 22
                    local.get 25
                    local.get 31
                    f32.mul
                    local.get 32
                    f32.add
                    local.set 25
                    local.get 26
                    local.get 33
                    f32.mul
                    local.get 34
                    f32.add
                    local.set 26
                    local.get 27
                    local.get 21
                    f32.mul
                    local.get 35
                    f32.add
                    local.set 27
                    local.get 28
                    local.get 36
                    f32.mul
                    local.get 37
                    f32.add
                    local.set 28
                  end
                  block (result i32)  ;; label = @8
                    local.get 18
                    i32.eqz
                    if  ;; label = @9
                      local.get 3
                      i32.load offset=60
                      local.set 5
                      local.get 3
                      i32.load offset=56
                      local.set 6
                      local.get 3
                      i32.load offset=48
                      local.set 7
                      local.get 3
                      i32.load offset=52
                      local.set 9
                      local.get 2
                      local.get 12
                      i32.store offset=32 align=1
                      local.get 2
                      local.get 23
                      f32.store offset=28 align=1
                      local.get 2
                      local.get 24
                      f32.store offset=24 align=1
                      local.get 2
                      local.get 20
                      f32.store offset=20 align=1
                      local.get 2
                      local.get 22
                      f32.store offset=16 align=1
                      local.get 2
                      local.get 27
                      f32.store offset=12 align=1
                      local.get 2
                      local.get 28
                      f32.store offset=8 align=1
                      local.get 2
                      local.get 9
                      i32.store offset=4 align=1
                      local.get 2
                      local.get 7
                      i32.store align=1
                      local.get 11
                      if (result i32)  ;; label = @10
                        local.get 2
                        local.get 1
                        i32.store offset=44 align=1
                        local.get 2
                        local.get 8
                        i32.store offset=40 align=1
                        local.get 2
                        local.get 10
                        i32.store offset=36 align=1
                        local.get 2
                        i32.const 48
                        i32.add
                      else
                        local.get 2
                        i32.const 36
                        i32.add
                      end
                      local.tee 2
                      local.get 12
                      i32.store offset=32 align=1
                      local.get 2
                      local.get 23
                      f32.store offset=28 align=1
                      local.get 2
                      local.get 24
                      f32.store offset=24 align=1
                      local.get 2
                      local.get 20
                      f32.store offset=20 align=1
                      local.get 2
                      local.get 22
                      f32.store offset=16 align=1
                      local.get 2
                      local.get 25
                      f32.store offset=12 align=1
                      local.get 2
                      local.get 28
                      f32.store offset=8 align=1
                      local.get 2
                      local.get 5
                      i32.store offset=4 align=1
                      local.get 2
                      local.get 7
                      i32.store align=1
                      local.get 11
                      if (result i32)  ;; label = @10
                        local.get 2
                        local.get 1
                        i32.store offset=44 align=1
                        local.get 2
                        local.get 8
                        i32.store offset=40 align=1
                        local.get 2
                        local.get 10
                        i32.store offset=36 align=1
                        local.get 2
                        i32.const 48
                        i32.add
                      else
                        local.get 2
                        i32.const 36
                        i32.add
                      end
                      local.tee 2
                      local.get 12
                      i32.store offset=32 align=1
                      local.get 2
                      local.get 23
                      f32.store offset=28 align=1
                      local.get 2
                      local.get 24
                      f32.store offset=24 align=1
                      local.get 2
                      local.get 20
                      f32.store offset=20 align=1
                      local.get 2
                      local.get 22
                      f32.store offset=16 align=1
                      local.get 2
                      local.get 27
                      f32.store offset=12 align=1
                      local.get 2
                      local.get 26
                      f32.store offset=8 align=1
                      local.get 2
                      local.get 9
                      i32.store offset=4 align=1
                      local.get 2
                      local.get 6
                      i32.store align=1
                      local.get 11
                      if (result i32)  ;; label = @10
                        local.get 2
                        local.get 1
                        i32.store offset=44 align=1
                        local.get 2
                        local.get 8
                        i32.store offset=40 align=1
                        local.get 2
                        local.get 10
                        i32.store offset=36 align=1
                        local.get 2
                        i32.const 48
                        i32.add
                      else
                        local.get 2
                        i32.const 36
                        i32.add
                      end
                      local.tee 2
                      local.get 12
                      i32.store offset=32 align=1
                      local.get 2
                      local.get 23
                      f32.store offset=28 align=1
                      local.get 2
                      local.get 24
                      f32.store offset=24 align=1
                      local.get 2
                      local.get 20
                      f32.store offset=20 align=1
                      local.get 2
                      local.get 22
                      f32.store offset=16 align=1
                      local.get 2
                      local.get 25
                      f32.store offset=12 align=1
                      local.get 2
                      local.get 26
                      f32.store offset=8 align=1
                      local.get 2
                      local.get 5
                      i32.store offset=4 align=1
                      local.get 2
                      local.get 6
                      i32.store align=1
                      local.get 2
                      i32.const 36
                      i32.add
                      local.get 11
                      i32.eqz
                      br_if 1 (;@8;)
                      drop
                      local.get 2
                      local.get 1
                      i32.store offset=44 align=1
                      local.get 2
                      local.get 8
                      i32.store offset=40 align=1
                      local.get 2
                      local.get 10
                      i32.store offset=36 align=1
                      local.get 2
                      i32.const 48
                      i32.add
                      br 1 (;@8;)
                    end
                    local.get 3
                    i32.const 4
                    i32.store offset=140
                    local.get 3
                    i32.const 4
                    i32.store offset=132
                    local.get 3
                    local.get 3
                    i32.const 16
                    i32.add
                    i32.store offset=136
                    local.get 3
                    local.get 3
                    i32.load offset=52
                    local.tee 5
                    i32.store offset=100
                    local.get 3
                    local.get 3
                    i32.load offset=48
                    local.tee 6
                    i32.store offset=96
                    local.get 3
                    local.get 3
                    i32.load offset=60
                    local.tee 7
                    i32.store offset=116
                    local.get 3
                    local.get 3
                    i32.load offset=56
                    local.tee 9
                    i32.store offset=112
                    local.get 3
                    local.get 7
                    i32.store offset=124
                    local.get 3
                    local.get 6
                    i32.store offset=120
                    local.get 3
                    local.get 5
                    i32.store offset=108
                    local.get 3
                    local.get 9
                    i32.store offset=104
                    local.get 3
                    local.get 3
                    i32.const 96
                    i32.add
                    i32.store offset=128
                    local.get 3
                    local.get 3
                    i64.load offset=136 align=4
                    i64.store offset=8
                    local.get 3
                    local.get 3
                    i64.load offset=128 align=4
                    i64.store
                    local.get 4
                    local.get 3
                    i32.const 8
                    i32.add
                    local.get 3
                    call $fn_362
                    local.get 3
                    i64.load offset=16
                    local.set 38
                    local.get 2
                    local.get 12
                    i32.store offset=32 align=1
                    local.get 2
                    local.get 23
                    f32.store offset=28 align=1
                    local.get 2
                    local.get 24
                    f32.store offset=24 align=1
                    local.get 2
                    local.get 20
                    f32.store offset=20 align=1
                    local.get 2
                    local.get 22
                    f32.store offset=16 align=1
                    local.get 2
                    local.get 27
                    f32.store offset=12 align=1
                    local.get 2
                    local.get 28
                    f32.store offset=8 align=1
                    local.get 2
                    local.get 38
                    i64.store align=1
                    local.get 11
                    if (result i32)  ;; label = @9
                      local.get 2
                      local.get 1
                      i32.store offset=44 align=1
                      local.get 2
                      local.get 8
                      i32.store offset=40 align=1
                      local.get 2
                      local.get 10
                      i32.store offset=36 align=1
                      local.get 2
                      i32.const 48
                      i32.add
                    else
                      local.get 2
                      i32.const 36
                      i32.add
                    end
                    local.set 2
                    local.get 3
                    i64.load offset=40
                    local.set 38
                    local.get 2
                    local.get 12
                    i32.store offset=32 align=1
                    local.get 2
                    local.get 23
                    f32.store offset=28 align=1
                    local.get 2
                    local.get 24
                    f32.store offset=24 align=1
                    local.get 2
                    local.get 20
                    f32.store offset=20 align=1
                    local.get 2
                    local.get 22
                    f32.store offset=16 align=1
                    local.get 2
                    local.get 25
                    f32.store offset=12 align=1
                    local.get 2
                    local.get 28
                    f32.store offset=8 align=1
                    local.get 2
                    local.get 38
                    i64.store align=1
                    local.get 11
                    if (result i32)  ;; label = @9
                      local.get 2
                      local.get 1
                      i32.store offset=44 align=1
                      local.get 2
                      local.get 8
                      i32.store offset=40 align=1
                      local.get 2
                      local.get 10
                      i32.store offset=36 align=1
                      local.get 2
                      i32.const 48
                      i32.add
                    else
                      local.get 2
                      i32.const 36
                      i32.add
                    end
                    local.set 2
                    local.get 3
                    i64.load offset=24
                    local.set 38
                    local.get 2
                    local.get 12
                    i32.store offset=32 align=1
                    local.get 2
                    local.get 23
                    f32.store offset=28 align=1
                    local.get 2
                    local.get 24
                    f32.store offset=24 align=1
                    local.get 2
                    local.get 20
                    f32.store offset=20 align=1
                    local.get 2
                    local.get 22
                    f32.store offset=16 align=1
                    local.get 2
                    local.get 27
                    f32.store offset=12 align=1
                    local.get 2
                    local.get 26
                    f32.store offset=8 align=1
                    local.get 2
                    local.get 38
                    i64.store align=1
                    local.get 11
                    if (result i32)  ;; label = @9
                      local.get 2
                      local.get 1
                      i32.store offset=44 align=1
                      local.get 2
                      local.get 8
                      i32.store offset=40 align=1
                      local.get 2
                      local.get 10
                      i32.store offset=36 align=1
                      local.get 2
                      i32.const 48
                      i32.add
                    else
                      local.get 2
                      i32.const 36
                      i32.add
                    end
                    local.set 2
                    local.get 3
                    i64.load offset=32
                    local.set 38
                    local.get 2
                    local.get 12
                    i32.store offset=32 align=1
                    local.get 2
                    local.get 23
                    f32.store offset=28 align=1
                    local.get 2
                    local.get 24
                    f32.store offset=24 align=1
                    local.get 2
                    local.get 20
                    f32.store offset=20 align=1
                    local.get 2
                    local.get 22
                    f32.store offset=16 align=1
                    local.get 2
                    local.get 25
                    f32.store offset=12 align=1
                    local.get 2
                    local.get 26
                    f32.store offset=8 align=1
                    local.get 2
                    local.get 38
                    i64.store align=1
                    local.get 2
                    i32.const 36
                    i32.add
                    local.get 11
                    i32.eqz
                    br_if 0 (;@8;)
                    drop
                    local.get 2
                    local.get 1
                    i32.store offset=44 align=1
                    local.get 2
                    local.get 8
                    i32.store offset=40 align=1
                    local.get 2
                    local.get 10
                    i32.store offset=36 align=1
                    local.get 2
                    i32.const 48
                    i32.add
                  end
                  local.set 2
                  local.get 4
                  i32.load offset=40
                  local.get 3
                  i32.const -64
                  i32.sub
                  local.get 3
                  i32.const 48
                  i32.add
                  i32.const 0
                  i32.const 0
                  call $fn_2661
                  br_if 0 (;@7;)
                end
              end
              local.get 16
              i32.const 1
              i32.add
              local.tee 16
              local.get 14
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 0
            local.get 17
            i32.load offset=4
            i32.store offset=160
            br 1 (;@3;)
          end
          i32.const 116476
          i32.const 0
          call $fn_231
        end
        local.get 13
        i32.const 0
        i32.ne
        local.set 2
      end
      local.get 3
      i32.const 144
      i32.add
      global.set 0
      local.get 2
      return
    end
    unreachable)
  ;; Function 12748
  ;; Initial table slot: 7700
  (func $fn_12748 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 245
    i32.sub
    local.tee 0
    local.get 0
    i32.load
    i32.load
    call_indirect (type 1)
    drop
    local.get 0)
  ;; Function 12749
  ;; Initial table slot: 7710
  (func $fn_12749 (type 21) (param i32 i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 10
    global.set 0
    local.get 0
    i32.load offset=148
    local.tee 11
    if  ;; label = @1
      local.get 11
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 0
    i32.load8_u offset=156
    local.set 13
    local.get 0
    i32.load offset=152
    local.set 12
    local.get 2
    i32.const 245
    i32.const 8
    call $fn_261
    local.set 9
    local.get 2
    i32.load offset=4
    local.set 14
    local.get 2
    local.get 9
    i32.const 240
    i32.add
    i32.store offset=4
    local.get 2
    i32.const 7700
    local.get 9
    local.get 14
    i32.sub
    call $fn_262
    local.get 9
    i32.const 49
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
    i64.const 0
    i64.store offset=44 align=4
    local.get 9
    i32.const 1841892
    i32.store
    local.get 9
    i64.const 0
    i64.store offset=60 align=4
    local.get 9
    i32.const 1
    i32.store offset=56
    local.get 9
    i64.const 0
    i64.store offset=76 align=4
    local.get 9
    i32.const 1
    i32.store offset=72
    local.get 9
    i64.const 0
    i64.store offset=92 align=4
    local.get 9
    i32.const 1
    i32.store offset=88
    local.get 9
    i32.const 1
    i32.store offset=124
    local.get 9
    i64.const 0
    i64.store offset=116 align=4
    local.get 9
    i32.const 0
    i32.store16 offset=112 align=1
    local.get 9
    local.get 11
    i32.store offset=108
    local.get 9
    i32.const 1
    i32.store offset=104
    local.get 9
    i32.const 0
    i32.store8 offset=52
    local.get 9
    i32.const 0
    i32.store8 offset=68
    local.get 9
    i32.const 0
    i32.store8 offset=84
    local.get 9
    i32.const 0
    i32.store8 offset=100
    local.get 9
    i32.const 128
    i32.add
    local.tee 11
    i32.const 0
    i32.store8 offset=96
    local.get 11
    i64.const 5
    i64.store offset=88
    local.get 11
    i32.const 0
    i32.store8 offset=80
    local.get 9
    i32.const 0
    i32.store8 offset=234
    local.get 9
    i32.const 12816
    i32.store16 offset=232
    local.get 10
    i64.const 4294967296
    i64.store offset=40 align=4
    local.get 10
    local.get 12
    i32.store offset=36
    local.get 10
    i32.const 0
    i32.store16 offset=32
    local.get 0
    i32.load offset=132
    local.set 11
    local.get 0
    i32.load16_u offset=140
    local.set 12
    local.get 10
    i64.const 4294967296
    i64.store offset=16
    local.get 10
    local.get 12
    i32.store16 offset=30
    local.get 10
    local.get 10
    i64.load offset=32 align=4
    i64.store offset=8
    local.get 9
    i32.const 112
    i32.add
    local.get 10
    i32.const 8
    i32.add
    local.get 11
    i32.const 16
    i32.add
    local.get 10
    i32.const 30
    i32.add
    call $fn_1167
    local.get 9
    i32.const 1
    i32.store offset=104
    local.get 9
    i32.const 23
    i32.store8 offset=100
    local.get 9
    i32.const 3
    i32.const 17
    local.get 13
    select
    i32.store offset=96
    local.get 9
    i32.const 39168
    i32.store offset=92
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
    i32.const 49277
    i32.store offset=76
    local.get 9
    i32.const 1
    i32.store offset=72
    local.get 9
    i32.const 14
    i32.store8 offset=68
    local.get 9
    i32.const 1
    i32.store offset=64
    local.get 9
    i32.const 36946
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
    i32.const 47230
    i32.store offset=44
    local.get 9
    i32.const 1
    i32.store offset=40
    local.get 9
    i32.const 8
    i32.add
    local.get 9
    i32.const 44
    i32.add
    i32.const 4
    call $fn_501
    block  ;; label = @1
      local.get 0
      i32.load offset=36
      local.tee 11
      if  ;; label = @2
        local.get 10
        i32.const 32
        i32.add
        local.get 11
        call $fn_2190
        br 1 (;@1;)
      end
      local.get 10
      i32.const 1
      i32.store8 offset=44
      local.get 10
      i32.const 0
      i32.store offset=40
      local.get 10
      i64.const 0
      i64.store offset=32 align=4
    end
    local.get 0
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 6
    local.get 9
    local.get 10
    i32.const 32
    i32.add
    local.tee 1
    i32.const 0
    local.get 7
    local.get 8
    local.get 0
    i32.load8_u offset=40
    i32.const 1838316
    i32.load
    call $fn_1846
    i32.store offset=164
    local.get 1
    call $fn_633
    local.get 10
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 12750
  ;; Public source: skgpu::ganesh::LatticeOp::(anonymous namespace)::NonAALatticeOp::finalize(GrCaps const&, GrAppliedClip const*, GrClampType) | src/gpu/ganesh/ops/LatticeOp.cpp | match: exact
  ;; Initial table slot: 7707
  (func $fn_12750 (type 9) (param i32 i32 i32 i32 i32)
    (local f32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 6
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.load offset=124
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=120
      f32.load offset=72
      local.set 5
      local.get 1
      i32.load offset=144
      local.set 7
      local.get 6
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=16 align=4
      local.get 6
      i32.const 2
      i32.const 0
      local.get 7
      i32.const 1
      i32.eq
      select
      i32.const 0
      local.get 5
      f32.const 0x1p+0 (;=1;)
      f32.eq
      select
      i32.store offset=12
      i32.const 1838316
      i32.load
      local.set 8
      local.get 0
      local.get 1
      i32.const 36
      i32.add
      local.get 2
      local.get 3
      local.get 4
      i32.const 0
      local.get 6
      i32.const 12
      i32.add
      call $fn_2189
      local.get 1
      i32.load offset=124
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 6
      i32.load8_u offset=12
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 1
        i32.load offset=120
        local.get 6
        v128.load offset=16 align=4
        v128.store offset=60 align=4
        local.get 1
        i32.load offset=124
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
      end
      i32.const 1
      local.set 4
      block  ;; label = @2
        local.get 1
        i32.load offset=120
        local.tee 0
        f32.load offset=60
        local.tee 5
        f32.const 0x0p+0 (;=0;)
        f32.ge
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        f32.const 0x1p+0 (;=1;)
        f32.le
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        f32.load offset=64
        local.tee 5
        f32.const 0x0p+0 (;=0;)
        f32.ge
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        f32.const 0x1p+0 (;=1;)
        f32.le
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        f32.load offset=68
        local.tee 5
        f32.const 0x0p+0 (;=0;)
        f32.ge
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        f32.const 0x1p+0 (;=1;)
        f32.le
        i32.eqz
        local.set 4
      end
      local.get 1
      local.get 4
      i32.store8 offset=156
      local.get 6
      i32.const 32
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 12751
  ;; Public source: skgpu::ganesh::LatticeOp::(anonymous namespace)::NonAALatticeOp::onExecute(GrOpFlushState*, SkRect const&) | src/gpu/ganesh/ops/LatticeOp.cpp | match: exact
  ;; Initial table slot: 7706
  (func $fn_12751 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    block (result i32)  ;; label = @1
      i32.const 1
      local.get 0
      i32.load offset=160
      i32.eqz
      br_if 0 (;@1;)
      drop
      i32.const 0
      local.get 0
      i32.load offset=164
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      drop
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
      if  ;; label = @2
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
        if  ;; label = @3
          local.get 2
          local.get 3
          local.get 2
          i32.load
          i32.load offset=28
          call_indirect (type 2)
        end
      end
      local.get 0
      i32.load offset=164
      local.tee 2
      i32.load offset=124
      local.set 3
      local.get 2
      i32.load offset=132
      local.set 5
      local.get 4
      local.get 0
      i32.load offset=132
      i32.store offset=12
      local.get 4
      i32.const 12
      i32.add
      local.set 6
      block  ;; label = @2
        local.get 1
        i32.load offset=216
        local.tee 2
        i32.load offset=24
        br_if 0 (;@2;)
        local.get 2
        local.get 5
        local.get 6
        local.get 3
        local.get 2
        i32.load
        i32.load offset=32
        call_indirect (type 8)
        br_if 0 (;@2;)
        local.get 2
        i32.const 2
        i32.store offset=24
      end
      local.get 1
      local.get 0
      i32.load offset=160
      call $fn_704
    end
    local.get 4
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 12752
  ;; Public source: skgpu::ganesh::LatticeOp::(anonymous namespace)::NonAALatticeOp::onCombineIfPossible(GrOp*, SkArenaAlloc*, GrCaps const&) | src/gpu/ganesh/ops/LatticeOp.cpp | match: exact
  ;; Initial table slot: 7705
  (func $fn_12752 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 6
    global.set 0
    i32.const 2
    local.set 2
    block  ;; label = @1
      local.get 0
      i32.const 132
      i32.add
      local.get 1
      i32.const 132
      i32.add
      call $fn_1864
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=152
      local.get 1
      i32.load offset=152
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=148
      local.get 1
      i32.load offset=148
      call $fn_2815
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 36
      i32.add
      local.get 1
      i32.const 36
      i32.add
      i32.const 0
      call $fn_991
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=120
      local.set 7
      block  ;; label = @2
        local.get 1
        i32.load offset=124
        local.tee 5
        local.get 0
        i32.load offset=128
        i32.const 1
        i32.shr_u
        local.get 0
        i32.load offset=124
        local.tee 3
        i32.sub
        i32.le_s
        if  ;; label = @3
          local.get 0
          i32.load offset=120
          local.set 2
          br 1 (;@2;)
        end
        i32.const 56512727
        local.get 3
        i32.sub
        local.get 5
        i32.lt_s
        if  ;; label = @3
          call $fn_230
          local.get 0
          i32.load offset=124
          local.set 3
        end
        local.get 6
        i64.const 56512727
        i64.store offset=24
        local.get 6
        i32.const 76
        i32.store offset=16
        local.get 6
        i32.const 8
        i32.add
        local.get 6
        i32.const 16
        i32.add
        local.get 3
        local.get 5
        i32.add
        f64.const 0x1.8p+0 (;=1.5;)
        call $fn_220
        local.get 6
        i32.load offset=12
        local.set 4
        local.get 6
        i32.load offset=8
        local.set 2
        block  ;; label = @3
          local.get 0
          i32.load offset=124
          i32.const 76
          i32.mul
          local.tee 3
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          local.get 0
          i32.load offset=120
          local.get 3
          memory.copy
        end
        local.get 0
        i32.load8_u offset=128
        i32.const 1
        i32.and
        if  ;; label = @3
          local.get 0
          i32.load offset=120
          call $free_if_nonzero_208
        end
        local.get 0
        local.get 2
        i32.store offset=120
        local.get 0
        local.get 4
        i32.const 76
        i32.div_u
        i32.const 1
        i32.shl
        i32.const 1
        i32.or
        i32.store offset=128
        local.get 0
        i32.load offset=124
        local.set 3
      end
      local.get 0
      local.get 3
      local.get 5
      i32.add
      i32.store offset=124
      block  ;; label = @2
        local.get 5
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 2
        local.get 3
        i32.const 76
        i32.mul
        i32.add
        local.set 8
        i32.const 0
        local.set 2
        local.get 5
        i32.const 1
        i32.ne
        if  ;; label = @3
          local.get 5
          i32.const 2147483646
          i32.and
          local.set 11
          loop  ;; label = @4
            local.get 8
            local.get 2
            i32.const 76
            i32.mul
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
            local.get 3
            i32.load offset=40
            local.set 9
            local.get 3
            i32.const 0
            i32.store offset=40
            local.get 4
            local.get 9
            i32.store offset=40
            local.get 4
            local.get 3
            v128.load offset=60 align=4
            v128.store offset=60 align=4
            local.get 4
            local.get 3
            v128.load offset=44 align=4
            v128.store offset=44 align=4
            local.get 8
            local.get 2
            i32.const 1
            i32.or
            i32.const 76
            i32.mul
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
            v128.load offset=16 align=4
            v128.store offset=16 align=4
            local.get 4
            local.get 3
            i64.load offset=32 align=4
            i64.store offset=32 align=4
            local.get 3
            i32.load offset=40
            local.set 9
            local.get 3
            i32.const 0
            i32.store offset=40
            local.get 4
            local.get 9
            i32.store offset=40
            local.get 4
            local.get 3
            v128.load offset=44 align=4
            v128.store offset=44 align=4
            local.get 4
            local.get 3
            v128.load offset=60 align=4
            v128.store offset=60 align=4
            local.get 2
            i32.const 2
            i32.add
            local.set 2
            local.get 10
            i32.const 2
            i32.add
            local.tee 10
            local.get 11
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 5
        i32.const 1
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 8
        local.get 2
        i32.const 76
        i32.mul
        local.tee 2
        i32.add
        local.tee 3
        local.get 2
        local.get 7
        i32.add
        local.tee 2
        v128.load align=4
        v128.store align=4
        local.get 3
        local.get 2
        i64.load offset=32 align=4
        i64.store offset=32 align=4
        local.get 3
        local.get 2
        v128.load offset=16 align=4
        v128.store offset=16 align=4
        local.get 2
        i32.load offset=40
        local.set 5
        local.get 2
        i32.const 0
        i32.store offset=40
        local.get 3
        local.get 5
        i32.store offset=40
        local.get 3
        local.get 2
        v128.load offset=44 align=4
        v128.store offset=44 align=4
        local.get 3
        local.get 2
        v128.load offset=60 align=4
        v128.store offset=60 align=4
      end
      local.get 0
      local.get 0
      i32.load8_u offset=156
      local.get 1
      i32.load8_u offset=156
      i32.or
      i32.store8 offset=156
      i32.const 0
      local.set 2
    end
    local.get 6
    i32.const 32
    i32.add
    global.set 0
    local.get 2)
  ;; Function 12753
  ;; Public source: portable::max_2_uints(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 630
  (func $fn_12753 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.get 12
    v128.load offset=32
    i32x4.max_u
    v128.store
    local.get 12
    local.get 12
    v128.load offset=16
    local.get 12
    v128.load offset=48
    i32x4.max_u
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
  ;; Function 12754
  ;; Public source: skgpu::ganesh::LatticeOp::(anonymous namespace)::NonAALatticeOp::visitProxies(std::__2::function<void (GrSurfaceProxy*, skgpu::Mipmapped)> const&) const | src/gpu/ganesh/ops/LatticeOp.cpp | match: exact
  ;; Initial table slot: 7704
  (func $fn_12754 (type 2) (param i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    local.get 0
    i32.load offset=132
    i32.store offset=12
    local.get 2
    i32.const 0
    i32.store8 offset=11
    local.get 1
    i32.load offset=16
    local.tee 3
    if  ;; label = @1
      local.get 3
      local.get 2
      i32.const 12
      i32.add
      local.get 2
      i32.const 11
      i32.add
      local.get 3
      i32.load
      i32.load offset=24
      call_indirect (type 4)
      block  ;; label = @2
        local.get 0
        i32.load offset=164
        local.tee 3
        if  ;; label = @3
          local.get 3
          i32.load offset=124
          local.get 1
          call $fn_546
          br 1 (;@2;)
        end
        local.get 0
        i32.load offset=36
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        call $fn_596
      end
      local.get 2
      i32.const 16
      i32.add
      global.set 0
      return
    end
    call $fn_237
    unreachable)
  ;; Function 12755
  ;; Public source: skgpu::ganesh::LatticeOp::(anonymous namespace)::NonAALatticeOp::name() const | src/gpu/ganesh/ops/LatticeOp.cpp | match: exact
  ;; Initial table slot: 7703
  (func $fn_12755 (type 1) (param i32) (result i32)
    i32.const 46199)
  ;; Function 12756
  ;; Initial table slot: 7702
  (func $fn_12756 (type 0) (param i32)
    local.get 0
    call $fn_6321
    call $free)
  ;; Function 12757
  ;; Public source: skgpu::ganesh::RegionOp::(anonymous namespace)::RegionOpImpl::onPrepareDraws(GrMeshDrawTarget*) | src/gpu/ganesh/ops/RegionOp.cpp | match: likely
  ;; Initial table slot: 7699
  (func $fn_12757 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 f32 i64)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      block (result i32)  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=144
          br_if 0 (;@3;)
          local.get 0
          local.get 1
          call $fn_632
          local.get 0
          i32.load offset=144
          br_if 0 (;@3;)
          i32.const 0
          br 1 (;@2;)
        end
        i32.const 1
        local.tee 4
        local.get 0
        i32.load offset=128
        local.tee 13
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        drop
        loop  ;; label = @3
          local.get 2
          local.get 0
          i32.load offset=128
          i32.ge_s
          br_if 2 (;@1;)
          block (result i32)  ;; label = @4
            i32.const 0
            local.set 6
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 0
                  i32.load offset=124
                  local.get 2
                  i32.const 36
                  i32.mul
                  i32.add
                  i32.load offset=32
                  local.tee 9
                  i32.const 1
                  i32.add
                  br_table 2 (;@5;) 1 (;@6;) 0 (;@7;)
                end
                local.get 9
                i32.load offset=12
                br 2 (;@4;)
              end
              i32.const 1
              local.set 6
            end
            local.get 6
          end
          i64.extend_i32_s
          local.get 19
          i64.extend32_s
          i64.add
          local.tee 19
          i64.const 2147483648
          i64.add
          i64.const 4294967296
          i64.lt_u
          local.get 4
          i32.and
          local.set 4
          local.get 2
          i32.const 1
          i32.add
          local.tee 2
          local.get 13
          i32.ne
          br_if 0 (;@3;)
        end
        i32.const 0
        local.get 4
        i32.eqz
        br_if 0 (;@2;)
        drop
        i32.const 1
        local.get 19
        i64.eqz
        br_if 0 (;@2;)
        drop
        block  ;; label = @3
          local.get 3
          i32.const 36
          i32.add
          local.get 1
          local.get 0
          i32.load offset=144
          i32.load offset=132
          i32.load offset=20
          local.get 19
          i32.wrap_i64
          call $fn_1847
          local.tee 15
          i32.load
          local.tee 9
          if  ;; label = @4
            local.get 9
            local.set 2
            loop  ;; label = @5
              local.get 10
              local.get 0
              i32.load offset=128
              local.tee 7
              i32.ge_s
              br_if 4 (;@1;)
              local.get 10
              i32.const 36
              i32.mul
              local.tee 8
              local.get 0
              i32.load offset=124
              i32.add
              local.set 5
              block  ;; label = @6
                local.get 0
                i32.load8_u offset=136
                local.tee 6
                i32.const 1
                i32.eq
                if  ;; label = @7
                  local.get 5
                  i32.load offset=12
                  local.set 1
                  local.get 5
                  i32.load offset=8
                  local.set 11
                  local.get 5
                  i32.load offset=4
                  local.set 12
                  local.get 5
                  i32.load
                  local.set 4
                  br 1 (;@6;)
                end
                local.get 5
                call $fn_449
                local.set 4
                local.get 0
                i32.load offset=128
                local.set 7
              end
              local.get 7
              local.get 10
              i32.le_s
              br_if 4 (;@1;)
              local.get 3
              i32.const 8
              i32.add
              local.get 0
              i32.load offset=124
              local.get 8
              i32.add
              i32.const 16
              i32.add
              call $fn_2055
              local.set 14
              block  ;; label = @6
                local.get 3
                i32.load8_u offset=32
                br_if 0 (;@6;)
                local.get 6
                if  ;; label = @7
                  loop  ;; label = @8
                    local.get 3
                    i32.load offset=16
                    local.set 5
                    local.get 3
                    i32.load offset=20
                    local.set 7
                    local.get 3
                    i32.load offset=24
                    local.set 8
                    local.get 3
                    i32.load offset=28
                    local.set 6
                    local.get 2
                    local.get 1
                    i32.store offset=92 align=1
                    local.get 2
                    local.get 11
                    i32.store offset=88 align=1
                    local.get 2
                    local.get 12
                    i32.store offset=84 align=1
                    local.get 2
                    local.get 4
                    i32.store offset=80 align=1
                    local.get 2
                    local.get 1
                    i32.store offset=68 align=1
                    local.get 2
                    local.get 11
                    i32.store offset=64 align=1
                    local.get 2
                    local.get 12
                    i32.store offset=60 align=1
                    local.get 2
                    local.get 4
                    i32.store offset=56 align=1
                    local.get 2
                    local.get 1
                    i32.store offset=44 align=1
                    local.get 2
                    local.get 11
                    i32.store offset=40 align=1
                    local.get 2
                    local.get 12
                    i32.store offset=36 align=1
                    local.get 2
                    local.get 4
                    i32.store offset=32 align=1
                    local.get 2
                    local.get 1
                    i32.store offset=20 align=1
                    local.get 2
                    local.get 11
                    i32.store offset=16 align=1
                    local.get 2
                    local.get 12
                    i32.store offset=12 align=1
                    local.get 2
                    local.get 4
                    i32.store offset=8 align=1
                    local.get 2
                    local.get 6
                    f32.convert_i32_s
                    local.tee 17
                    f32.store offset=76 align=1
                    local.get 2
                    local.get 8
                    f32.convert_i32_s
                    local.tee 16
                    f32.store offset=72 align=1
                    local.get 2
                    local.get 7
                    f32.convert_i32_s
                    local.tee 18
                    f32.store offset=52 align=1
                    local.get 2
                    local.get 16
                    f32.store offset=48 align=1
                    local.get 2
                    local.get 17
                    f32.store offset=28 align=1
                    local.get 2
                    local.get 5
                    f32.convert_i32_s
                    local.tee 16
                    f32.store offset=24 align=1
                    local.get 2
                    local.get 18
                    f32.store offset=4 align=1
                    local.get 2
                    local.get 16
                    f32.store align=1
                    local.get 14
                    call $fn_1763
                    local.get 2
                    i32.const 96
                    i32.add
                    local.set 2
                    local.get 3
                    i32.load8_u offset=32
                    i32.eqz
                    br_if 0 (;@8;)
                    br 2 (;@6;)
                  end
                  unreachable
                end
                loop  ;; label = @7
                  local.get 3
                  i32.load offset=16
                  local.set 5
                  local.get 3
                  i32.load offset=20
                  local.set 7
                  local.get 3
                  i32.load offset=24
                  local.set 8
                  local.get 3
                  i32.load offset=28
                  local.set 6
                  local.get 2
                  local.get 4
                  i32.store offset=44 align=1
                  local.get 2
                  local.get 4
                  i32.store offset=32 align=1
                  local.get 2
                  local.get 4
                  i32.store offset=20 align=1
                  local.get 2
                  local.get 4
                  i32.store offset=8 align=1
                  local.get 2
                  local.get 6
                  f32.convert_i32_s
                  local.tee 17
                  f32.store offset=40 align=1
                  local.get 2
                  local.get 8
                  f32.convert_i32_s
                  local.tee 16
                  f32.store offset=36 align=1
                  local.get 2
                  local.get 7
                  f32.convert_i32_s
                  local.tee 18
                  f32.store offset=28 align=1
                  local.get 2
                  local.get 16
                  f32.store offset=24 align=1
                  local.get 2
                  local.get 17
                  f32.store offset=16 align=1
                  local.get 2
                  local.get 5
                  f32.convert_i32_s
                  local.tee 16
                  f32.store offset=12 align=1
                  local.get 2
                  local.get 18
                  f32.store offset=4 align=1
                  local.get 2
                  local.get 16
                  f32.store align=1
                  local.get 14
                  call $fn_1763
                  local.get 2
                  i32.const 48
                  i32.add
                  local.set 2
                  local.get 3
                  i32.load8_u offset=32
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              local.get 10
              i32.const 1
              i32.add
              local.tee 10
              local.get 13
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 0
            local.get 15
            i32.load offset=4
            i32.store offset=140
            br 1 (;@3;)
          end
          i32.const 116476
          i32.const 0
          call $fn_231
        end
        local.get 9
        i32.const 0
        i32.ne
      end
      local.get 3
      i32.const 48
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 12758
  ;; Public source: skgpu::ganesh::RegionOp::(anonymous namespace)::RegionOpImpl::onCreateProgramInfo(GrCaps const*, SkArenaAlloc*, GrSurfaceProxyView const&, bool, GrAppliedClip&&, GrDstProxyView const&, GrXferBarrierFlags, GrLoadOp) | src/gpu/ganesh/ops/RegionOp.cpp | match: exact
  ;; Initial table slot: 7698
  (func $fn_12758 (type 21) (param i32 i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 9
    global.set 0
    local.get 9
    i32.const 2
    i32.const 1
    local.get 0
    i32.load8_u offset=136
    select
    i32.store offset=28
    local.get 9
    i32.const 864344
    v128.load align=4
    v128.store offset=32 align=4
    local.get 9
    i32.const 255
    i32.store8 offset=24
    local.get 9
    i32.const 0
    i32.store offset=20
    local.get 9
    i64.const 1
    i64.store offset=12 align=4
    block  ;; label = @1
      local.get 2
      local.get 9
      i32.const 28
      i32.add
      local.get 9
      i32.const 20
      i32.add
      local.get 9
      i32.const 12
      i32.add
      local.get 0
      i32.const 48
      i32.add
      call $fn_1600
      local.tee 10
      i32.eqz
      if  ;; label = @2
        i32.const 116912
        i32.const 0
        call $fn_423
        br 1 (;@1;)
      end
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
      local.get 10
      i32.const 0
      local.get 7
      local.get 8
      call $fn_1845
      i32.store offset=144
    end
    local.get 9
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 12759
  ;; Public source: skgpu::ganesh::RegionOp::(anonymous namespace)::RegionOpImpl::finalize(GrCaps const&, GrAppliedClip const*, GrClampType) | src/gpu/ganesh/ops/RegionOp.cpp | match: exact
  ;; Initial table slot: 7695
  (func $fn_12759 (type 9) (param i32 i32 i32 i32 i32)
    local.get 1
    i32.load offset=128
    i32.const 0
    i32.le_s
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
    i32.const 0
    local.get 1
    i32.load offset=124
    local.get 1
    i32.const 136
    i32.add
    call $fn_1604)
  ;; Function 12760
  ;; Public source: skgpu::ganesh::RegionOp::(anonymous namespace)::RegionOpImpl::onExecute(GrOpFlushState*, SkRect const&) | src/gpu/ganesh/ops/RegionOp.cpp | match: exact
  ;; Initial table slot: 7694
  (func $fn_12760 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32)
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
    local.get 0
    i32.load offset=144
    local.tee 2
    i32.load offset=132
    local.set 3
    local.get 2
    i32.load offset=124
    local.set 4
    block  ;; label = @1
      local.get 1
      i32.load offset=216
      local.tee 2
      i32.load offset=24
      br_if 0 (;@1;)
      local.get 2
      local.get 3
      i32.const 0
      local.get 4
      local.get 2
      i32.load
      i32.load offset=32
      call_indirect (type 8)
      br_if 0 (;@1;)
      local.get 2
      i32.const 2
      i32.store offset=24
    end
    local.get 1
    local.get 0
    i32.load offset=140
    call $fn_704)
  ;; Function 12761
  ;; Public source: portable::max_uint(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 629
  (func $fn_12761 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.get 12
    v128.load offset=16
    i32x4.max_u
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
  ;; Function 12762
  ;; Public source: skgpu::ganesh::RegionOp::(anonymous namespace)::RegionOpImpl::onCombineIfPossible(GrOp*, SkArenaAlloc*, GrCaps const&) | src/gpu/ganesh/ops/RegionOp.cpp | match: exact
  ;; Initial table slot: 7693
  (func $fn_12762 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 4
    global.set 0
    i32.const 2
    local.set 2
    block  ;; label = @1
      local.get 0
      i32.const 36
      i32.add
      local.get 1
      i32.const 36
      i32.add
      i32.const 0
      call $fn_1603
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 48
      i32.add
      local.get 1
      i32.const 48
      i32.add
      call $fn_590
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=124
      local.set 7
      block  ;; label = @2
        local.get 1
        i32.load offset=128
        local.tee 5
        local.get 0
        i32.load offset=132
        i32.const 1
        i32.shr_u
        local.get 0
        i32.load offset=128
        local.tee 2
        i32.sub
        i32.le_s
        if  ;; label = @3
          local.get 0
          i32.load offset=124
          local.set 3
          br 1 (;@2;)
        end
        i32.const 119304647
        local.get 2
        i32.sub
        local.get 5
        i32.lt_s
        if  ;; label = @3
          call $fn_230
          local.get 0
          i32.load offset=128
          local.set 2
        end
        local.get 4
        i64.const 119304647
        i64.store offset=24
        local.get 4
        i32.const 36
        i32.store offset=16
        local.get 4
        i32.const 8
        i32.add
        local.get 4
        i32.const 16
        i32.add
        local.get 2
        local.get 5
        i32.add
        f64.const 0x1.8p+0 (;=1.5;)
        call $fn_220
        local.get 4
        i32.load offset=12
        local.set 6
        local.get 4
        i32.load offset=8
        local.set 3
        block  ;; label = @3
          local.get 0
          i32.load offset=128
          i32.const 36
          i32.mul
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          local.get 0
          i32.load offset=124
          local.get 2
          memory.copy
        end
        local.get 0
        i32.load8_u offset=132
        i32.const 1
        i32.and
        if  ;; label = @3
          local.get 0
          i32.load offset=124
          call $free_if_nonzero_208
        end
        local.get 0
        local.get 3
        i32.store offset=124
        local.get 0
        local.get 6
        i32.const 36
        i32.div_u
        i32.const 1
        i32.shl
        i32.const 1
        i32.or
        i32.store offset=132
        local.get 0
        i32.load offset=128
        local.set 2
      end
      local.get 0
      local.get 2
      local.get 5
      i32.add
      i32.store offset=128
      local.get 5
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        local.get 3
        local.get 2
        i32.const 36
        i32.mul
        i32.add
        local.set 3
        i32.const 0
        local.set 2
        loop  ;; label = @3
          local.get 3
          local.get 2
          i32.const 36
          i32.mul
          local.tee 6
          i32.add
          local.tee 8
          local.get 6
          local.get 7
          i32.add
          local.tee 6
          v128.load align=4
          v128.store align=4
          local.get 8
          i32.const 16
          i32.add
          local.get 6
          i32.const 16
          i32.add
          call $fn_2561
          drop
          local.get 2
          i32.const 1
          i32.add
          local.tee 2
          local.get 5
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 0
      local.get 0
      i32.load8_u offset=136
      local.get 1
      i32.load8_u offset=136
      i32.or
      i32.store8 offset=136
      i32.const 0
      local.set 2
    end
    local.get 4
    i32.const 32
    i32.add
    global.set 0
    local.get 2)
  ;; Function 12763
  ;; Public source: skgpu::ganesh::RegionOp::(anonymous namespace)::RegionOpImpl::name() const | src/gpu/ganesh/ops/RegionOp.cpp | match: exact
  ;; Initial table slot: 7691
  (func $fn_12763 (type 1) (param i32) (result i32)
    i32.const 45953)
  ;; Function 12764
  ;; Public source: skgpu::ganesh::RegionOp::(anonymous namespace)::RegionOpImpl::~RegionOpImpl() | match: close
  ;; Initial table slot: 7690
  (func $fn_12764 (type 0) (param i32)
    (local i32 i32)
    local.get 0
    i32.load offset=128
    local.tee 2
    if  ;; label = @1
      local.get 0
      i32.load offset=124
      local.tee 1
      local.get 2
      i32.const 36
      i32.mul
      i32.add
      local.set 2
      loop  ;; label = @2
        local.get 1
        i32.const 16
        i32.add
        call $via_picture_recorder_finish_368
        local.get 1
        i32.const 36
        i32.add
        local.tee 1
        local.get 2
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load8_u offset=132
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=124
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
  ;; Function 12765
  ;; Public source: skgpu::ganesh::RegionOp::(anonymous namespace)::RegionOpImpl::~RegionOpImpl() | src/gpu/ganesh/ops/RegionOp.cpp | match: close
  ;; Initial table slot: 7689
  (func $fn_12765 (type 1) (param i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.load offset=128
    local.tee 2
    if  ;; label = @1
      local.get 0
      i32.load offset=124
      local.tee 1
      local.get 2
      i32.const 36
      i32.mul
      i32.add
      local.set 2
      loop  ;; label = @2
        local.get 1
        i32.const 16
        i32.add
        call $via_picture_recorder_finish_368
        local.get 1
        i32.const 36
        i32.add
        local.tee 1
        local.get 2
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load8_u offset=132
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=124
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
  ;; Function 12766
  ;; Public source: (anonymous namespace)::ShadowCircularRRectOp::onPrepareDraws(GrMeshDrawTarget*) | src/gpu/ganesh/ops/ShadowRRectOp.cpp | match: close
  ;; Initial table slot: 7688
  (func $fn_12766 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 i64 v128)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 6
    global.set 0
    local.get 0
    i32.load offset=84
    local.set 15
    local.get 6
    i32.const 0
    i32.store offset=20
    block  ;; label = @1
      local.get 1
      i32.const 24
      local.get 0
      i32.load offset=92
      local.get 6
      i32.const 20
      i32.add
      local.get 6
      i32.const 16
      i32.add
      local.get 1
      i32.load
      i32.load offset=12
      call_indirect (type 10)
      local.tee 2
      i32.eqz
      if  ;; label = @2
        i32.const 116476
        i32.const 0
        call $fn_231
        br 1 (;@1;)
      end
      local.get 6
      i32.const 0
      i32.store offset=12
      local.get 6
      i32.const 0
      i32.store offset=8
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 1
              local.get 0
              i32.load offset=96
              local.get 6
              i32.const 12
              i32.add
              local.get 6
              i32.const 8
              i32.add
              local.get 1
              i32.load
              i32.load offset=16
              call_indirect (type 8)
              local.tee 16
              if  ;; label = @6
                local.get 15
                i32.const 0
                i32.le_s
                br_if 3 (;@3;)
                local.get 16
                local.set 5
                loop  ;; label = @7
                  local.get 14
                  local.get 0
                  i32.load offset=84
                  i32.ge_s
                  br_if 2 (;@5;)
                  block (result i32)  ;; label = @8
                    local.get 0
                    i32.load offset=80
                    local.get 14
                    i32.const 44
                    i32.mul
                    i32.add
                    local.tee 4
                    i32.load8_u offset=40
                    i32.const 1
                    i32.eq
                    if  ;; label = @9
                      local.get 4
                      f32.load offset=12
                      local.set 23
                      local.get 4
                      i32.load offset=36
                      local.set 10
                      local.get 4
                      f32.load offset=24
                      local.set 18
                      local.get 4
                      f32.load offset=32
                      local.set 22
                      local.get 4
                      f32.load offset=28
                      local.set 20
                      local.get 4
                      f32.load offset=20
                      local.set 21
                      local.get 4
                      f32.load offset=16
                      local.set 17
                      local.get 4
                      f32.load offset=4
                      local.set 24
                      local.get 4
                      i32.load
                      local.set 3
                      local.get 2
                      i64.const -4696106737038524416
                      i64.store offset=180 align=4
                      local.get 2
                      local.get 3
                      i32.store offset=176
                      local.get 2
                      i64.const 4527265299816251392
                      i64.store offset=156 align=4
                      local.get 2
                      local.get 3
                      i32.store offset=152
                      local.get 2
                      i64.const 4575657224609993677
                      i64.store offset=132 align=4
                      local.get 2
                      local.get 3
                      i32.store offset=128
                      local.get 2
                      i64.const 4575657222462510029
                      i64.store offset=108 align=4
                      local.get 2
                      local.get 3
                      i32.store offset=104
                      local.get 2
                      i64.const 4527265297668767744
                      i64.store offset=84 align=4
                      local.get 2
                      local.get 3
                      i32.store offset=80
                      local.get 2
                      i64.const -4696106739186008064
                      i64.store offset=60 align=4
                      local.get 2
                      local.get 3
                      i32.store offset=56
                      local.get 2
                      i64.const -4647714814392265779
                      i64.store offset=36 align=4
                      local.get 2
                      local.get 3
                      i32.store offset=32
                      local.get 2
                      i64.const -4647714812244782131
                      i64.store offset=12 align=4
                      local.get 2
                      local.get 3
                      i32.store offset=8
                      local.get 2
                      local.get 24
                      local.get 17
                      f32.div
                      local.tee 17
                      f32.store offset=188
                      local.get 2
                      local.get 17
                      f32.store offset=164
                      local.get 2
                      local.get 17
                      f32.store offset=140
                      local.get 2
                      local.get 17
                      f32.store offset=116
                      local.get 2
                      local.get 17
                      f32.store offset=92
                      local.get 2
                      local.get 17
                      f32.store offset=68
                      local.get 2
                      local.get 17
                      f32.store offset=44
                      local.get 2
                      local.get 17
                      f32.store offset=20
                      local.get 2
                      local.get 20
                      local.get 21
                      f32.sub
                      f32.const 0x1p-1 (;=0.5;)
                      f32.mul
                      local.tee 19
                      f32.const -0x1.a8279ap-2 (;=-0.414214;)
                      f32.mul
                      local.tee 25
                      local.get 18
                      f64.promote_f32
                      local.get 22
                      f64.promote_f32
                      f64.add
                      f64.const 0x1p-1 (;=0.5;)
                      f64.mul
                      f32.demote_f64
                      local.tee 18
                      f32.add
                      local.tee 22
                      f32.store offset=172
                      local.get 2
                      local.get 21
                      f64.promote_f32
                      local.get 20
                      f64.promote_f32
                      f64.add
                      f64.const 0x1p-1 (;=0.5;)
                      f64.mul
                      f32.demote_f64
                      local.tee 20
                      local.get 19
                      f32.sub
                      local.tee 21
                      f32.store offset=168
                      local.get 2
                      local.get 19
                      f32.const 0x1.a8279ap-2 (;=0.414214;)
                      f32.mul
                      local.tee 26
                      local.get 18
                      f32.add
                      local.tee 27
                      f32.store offset=148
                      local.get 2
                      local.get 21
                      f32.store offset=144
                      local.get 2
                      local.get 19
                      local.get 18
                      f32.add
                      local.tee 21
                      f32.store offset=124
                      local.get 2
                      local.get 25
                      local.get 20
                      f32.add
                      local.tee 25
                      f32.store offset=120
                      local.get 2
                      local.get 21
                      f32.store offset=100
                      local.get 2
                      local.get 26
                      local.get 20
                      f32.add
                      local.tee 21
                      f32.store offset=96
                      local.get 2
                      local.get 27
                      f32.store offset=76
                      local.get 2
                      local.get 19
                      local.get 20
                      f32.add
                      local.tee 26
                      f32.store offset=72
                      local.get 2
                      local.get 22
                      f32.store offset=52
                      local.get 2
                      local.get 26
                      f32.store offset=48
                      local.get 2
                      local.get 18
                      local.get 19
                      f32.sub
                      local.tee 19
                      f32.store offset=28
                      local.get 2
                      local.get 21
                      f32.store offset=24
                      local.get 2
                      local.get 19
                      f32.store offset=4
                      local.get 2
                      local.get 25
                      f32.store
                      block (result i32)  ;; label = @10
                        local.get 10
                        i32.const 1
                        i32.ne
                        local.tee 7
                        i32.eqz
                        if  ;; label = @11
                          local.get 4
                          f32.load offset=12
                          local.set 19
                          local.get 2
                          local.get 3
                          i32.store offset=368
                          local.get 2
                          local.get 17
                          f32.store offset=356
                          local.get 2
                          local.get 3
                          i32.store offset=344
                          local.get 2
                          local.get 17
                          f32.store offset=332
                          local.get 2
                          local.get 3
                          i32.store offset=320
                          local.get 2
                          local.get 17
                          f32.store offset=308
                          local.get 2
                          local.get 3
                          i32.store offset=296
                          local.get 2
                          local.get 17
                          f32.store offset=284
                          local.get 2
                          local.get 3
                          i32.store offset=272
                          local.get 2
                          local.get 17
                          f32.store offset=260
                          local.get 2
                          local.get 3
                          i32.store offset=248
                          local.get 2
                          local.get 17
                          f32.store offset=236
                          local.get 2
                          local.get 3
                          i32.store offset=224
                          local.get 2
                          local.get 17
                          f32.store offset=212
                          local.get 2
                          local.get 3
                          i32.store offset=200
                          local.get 2
                          local.get 23
                          local.get 24
                          f32.div
                          local.tee 21
                          f32.const -0x1.87de2ap-2 (;=-0.382683;)
                          f32.mul
                          local.tee 24
                          f32.store offset=376
                          local.get 2
                          local.get 21
                          f32.const -0x1.d8df6ap-1 (;=-0.92358;)
                          f32.mul
                          local.tee 23
                          f32.store offset=372
                          local.get 2
                          local.get 21
                          f32.const 0x1.87de2ap-2 (;=0.382683;)
                          f32.mul
                          local.tee 22
                          f32.store offset=352
                          local.get 2
                          local.get 23
                          f32.store offset=348
                          local.get 2
                          local.get 21
                          f32.const 0x1.d8df6ap-1 (;=0.92358;)
                          f32.mul
                          local.tee 21
                          f32.store offset=328
                          local.get 2
                          local.get 24
                          f32.store offset=324
                          local.get 2
                          local.get 21
                          f32.store offset=304
                          local.get 2
                          local.get 22
                          f32.store offset=300
                          local.get 2
                          local.get 22
                          f32.store offset=280
                          local.get 2
                          local.get 21
                          f32.store offset=276
                          local.get 2
                          local.get 24
                          f32.store offset=256
                          local.get 2
                          local.get 21
                          f32.store offset=252
                          local.get 2
                          local.get 23
                          f32.store offset=232
                          local.get 2
                          local.get 22
                          f32.store offset=228
                          local.get 2
                          local.get 23
                          f32.store offset=208
                          local.get 2
                          local.get 24
                          f32.store offset=204
                          local.get 2
                          local.get 19
                          f32.const -0x1.87de2ap-2 (;=-0.382683;)
                          f32.mul
                          local.tee 21
                          local.get 18
                          f32.add
                          local.tee 24
                          f32.store offset=364
                          local.get 2
                          local.get 19
                          f32.const -0x1.d8df6ap-1 (;=-0.92358;)
                          f32.mul
                          local.tee 23
                          local.get 20
                          f32.add
                          local.tee 22
                          f32.store offset=360
                          local.get 2
                          local.get 19
                          f32.const 0x1.87de2ap-2 (;=0.382683;)
                          f32.mul
                          local.tee 25
                          local.get 18
                          f32.add
                          local.tee 26
                          f32.store offset=340
                          local.get 2
                          local.get 22
                          f32.store offset=336
                          local.get 2
                          local.get 19
                          f32.const 0x1.d8df6ap-1 (;=0.92358;)
                          f32.mul
                          local.tee 19
                          local.get 18
                          f32.add
                          local.tee 22
                          f32.store offset=316
                          local.get 2
                          local.get 21
                          local.get 20
                          f32.add
                          local.tee 21
                          f32.store offset=312
                          local.get 2
                          local.get 22
                          f32.store offset=292
                          local.get 2
                          local.get 25
                          local.get 20
                          f32.add
                          local.tee 22
                          f32.store offset=288
                          local.get 2
                          local.get 26
                          f32.store offset=268
                          local.get 2
                          local.get 19
                          local.get 20
                          f32.add
                          local.tee 20
                          f32.store offset=264
                          local.get 2
                          local.get 24
                          f32.store offset=244
                          local.get 2
                          local.get 20
                          f32.store offset=240
                          local.get 2
                          local.get 23
                          local.get 18
                          f32.add
                          local.tee 18
                          f32.store offset=220
                          local.get 2
                          local.get 22
                          f32.store offset=216
                          local.get 2
                          local.get 18
                          f32.store offset=196
                          local.get 2
                          local.get 21
                          f32.store offset=192
                          local.get 2
                          i32.const 360
                          i32.add
                          local.set 8
                          i32.const 48
                          local.set 2
                          i32.const 863984
                          br 1 (;@10;)
                        end
                        local.get 2
                        i32.const 192
                        i32.add
                        local.set 8
                        local.get 2
                        i64.const 0
                        i64.store offset=204 align=4
                        local.get 2
                        local.get 3
                        i32.store offset=200
                        local.get 2
                        local.get 18
                        f32.store offset=196
                        local.get 2
                        local.get 20
                        f32.store offset=192
                        i32.const 24
                        local.set 2
                        i32.const 864080
                      end
                      local.set 4
                      local.get 8
                      local.get 17
                      f32.store offset=20
                      block  ;; label = @10
                        local.get 5
                        local.get 4
                        i32.sub
                        i32.const 15
                        i32.le_u
                        if  ;; label = @11
                          local.get 4
                          i32.const 6
                          i32.add
                          local.set 13
                          local.get 4
                          i32.const 4
                          i32.add
                          local.set 12
                          local.get 4
                          i32.const 2
                          i32.add
                          local.set 11
                          i32.const 0
                          local.set 3
                          loop  ;; label = @12
                            local.get 5
                            local.get 13
                            local.get 3
                            i32.const 1
                            i32.shl
                            local.tee 7
                            i32.add
                            i32.load16_u
                            local.get 9
                            i32.add
                            i32.store16 offset=6
                            local.get 5
                            local.get 7
                            local.get 12
                            i32.add
                            i32.load16_u
                            local.get 9
                            i32.add
                            i32.store16 offset=4
                            local.get 5
                            local.get 7
                            local.get 11
                            i32.add
                            i32.load16_u
                            local.get 9
                            i32.add
                            i32.store16 offset=2
                            local.get 5
                            local.get 4
                            local.get 7
                            i32.add
                            i32.load16_u
                            local.get 9
                            i32.add
                            i32.store16
                            local.get 5
                            i32.const 8
                            i32.add
                            local.set 5
                            local.get 3
                            i32.const 4
                            i32.add
                            local.tee 3
                            local.get 2
                            i32.ne
                            br_if 0 (;@12;)
                          end
                          br 1 (;@10;)
                        end
                        local.get 5
                        local.get 4
                        v128.load offset=32
                        local.get 9
                        i16x8.splat
                        local.tee 33
                        i16x8.add
                        v128.store offset=32 align=2
                        local.get 5
                        local.get 4
                        v128.load offset=16
                        local.get 33
                        i16x8.add
                        v128.store offset=16 align=2
                        local.get 5
                        local.get 4
                        v128.load
                        local.get 33
                        i16x8.add
                        v128.store align=2
                        local.get 7
                        i32.eqz
                        if  ;; label = @11
                          local.get 5
                          local.get 4
                          v128.load offset=80
                          local.get 33
                          i16x8.add
                          v128.store offset=80 align=2
                          local.get 5
                          i32.const -64
                          i32.sub
                          local.get 4
                          v128.load offset=64
                          local.get 33
                          i16x8.add
                          v128.store align=2
                          local.get 5
                          local.get 4
                          v128.load offset=48
                          local.get 33
                          i16x8.add
                          v128.store offset=48 align=2
                        end
                        local.get 5
                        local.get 2
                        i32.const 1
                        i32.shl
                        i32.add
                        local.set 5
                      end
                      local.get 8
                      i32.const 24
                      i32.add
                      local.set 2
                      i32.const 16
                      i32.const 9
                      local.get 10
                      i32.const 1
                      i32.eq
                      select
                      br 1 (;@8;)
                    end
                    local.get 4
                    f32.load offset=16
                    local.set 17
                    local.get 4
                    i32.load
                    local.set 3
                    local.get 6
                    local.get 4
                    f32.load offset=4
                    local.tee 22
                    f32.neg
                    local.get 4
                    f32.load offset=32
                    local.tee 18
                    local.get 4
                    f32.load offset=24
                    local.tee 20
                    f32.sub
                    local.tee 24
                    local.get 4
                    f32.load offset=28
                    local.tee 19
                    local.get 4
                    f32.load offset=20
                    local.tee 21
                    f32.sub
                    local.tee 23
                    local.get 23
                    local.get 24
                    f32.gt
                    select
                    f32.const 0x1p-1 (;=0.5;)
                    f32.mul
                    local.tee 24
                    local.get 4
                    f32.load offset=8
                    local.tee 23
                    local.get 23
                    local.get 24
                    f32.gt
                    select
                    local.tee 24
                    f32.sub
                    f32.store offset=28
                    local.get 6
                    local.get 22
                    local.get 24
                    f32.sub
                    local.tee 23
                    f32.store offset=24
                    local.get 6
                    i32.const 24
                    i32.add
                    call $fn_412
                    drop
                    local.get 2
                    local.get 3
                    i32.store offset=56
                    local.get 2
                    local.get 22
                    local.get 20
                    f32.add
                    local.tee 29
                    f32.store offset=52
                    local.get 2
                    local.get 21
                    f32.store offset=48
                    local.get 2
                    local.get 24
                    local.get 17
                    f32.div
                    local.tee 17
                    f32.store offset=44
                    local.get 2
                    i64.const -4647714815446351872
                    i64.store offset=36 align=4
                    local.get 2
                    local.get 3
                    i32.store offset=32
                    local.get 2
                    local.get 20
                    local.get 24
                    f32.add
                    local.tee 25
                    f32.store offset=28
                    local.get 2
                    local.get 21
                    f32.store offset=24
                    local.get 2
                    local.get 17
                    f32.store offset=20
                    local.get 2
                    i64.const 0
                    i64.store offset=12 align=4
                    local.get 2
                    local.get 3
                    i32.store offset=8
                    local.get 2
                    local.get 25
                    f32.store offset=4
                    local.get 2
                    local.get 21
                    local.get 24
                    f32.add
                    local.tee 26
                    f32.store
                    local.get 6
                    i64.load offset=24
                    local.set 32
                    local.get 2
                    local.get 17
                    f32.store offset=572
                    local.get 2
                    i64.const -4647714815446351872
                    i64.store offset=564 align=4
                    local.get 2
                    local.get 3
                    i32.store offset=560
                    local.get 2
                    local.get 18
                    f32.store offset=556
                    local.get 2
                    local.get 19
                    local.get 24
                    f32.sub
                    local.tee 27
                    f32.store offset=552
                    local.get 2
                    local.get 17
                    f32.store offset=548
                    local.get 2
                    local.get 32
                    i64.store offset=540 align=4
                    local.get 2
                    local.get 3
                    i32.store offset=536
                    local.get 2
                    local.get 18
                    f32.store offset=532
                    local.get 2
                    local.get 19
                    local.get 22
                    f32.sub
                    local.tee 30
                    f32.store offset=528
                    local.get 2
                    local.get 17
                    f32.store offset=524
                    local.get 2
                    local.get 24
                    local.get 23
                    f32.const 0x1.6a09e6p+0 (;=1.41421;)
                    f32.mul
                    local.get 22
                    f32.sub
                    f32.div
                    local.tee 23
                    f32.store offset=520
                    local.get 2
                    local.get 23
                    f32.store offset=516
                    local.get 2
                    local.get 3
                    i32.store offset=512
                    local.get 2
                    local.get 18
                    f32.store offset=508
                    local.get 2
                    local.get 19
                    f32.store offset=504
                    local.get 2
                    local.get 17
                    f32.store offset=500
                    local.get 2
                    local.get 32
                    i64.store offset=492 align=4
                    local.get 2
                    local.get 3
                    i32.store offset=488
                    local.get 2
                    local.get 18
                    local.get 22
                    f32.sub
                    local.tee 31
                    f32.store offset=484
                    local.get 2
                    local.get 19
                    f32.store offset=480
                    local.get 2
                    local.get 17
                    f32.store offset=476
                    local.get 2
                    i64.const -4647714815446351872
                    i64.store offset=468 align=4
                    local.get 2
                    local.get 3
                    i32.store offset=464
                    local.get 2
                    local.get 18
                    local.get 24
                    f32.sub
                    local.tee 28
                    f32.store offset=460
                    local.get 2
                    local.get 19
                    f32.store offset=456
                    local.get 2
                    local.get 17
                    f32.store offset=452
                    local.get 2
                    i64.const 0
                    i64.store offset=444 align=4
                    local.get 2
                    local.get 3
                    i32.store offset=440
                    local.get 2
                    local.get 28
                    f32.store offset=436
                    local.get 2
                    local.get 27
                    f32.store offset=432
                    local.get 2
                    local.get 17
                    f32.store offset=428
                    local.get 2
                    i64.const -4647714815446351872
                    i64.store offset=420 align=4
                    local.get 2
                    local.get 3
                    i32.store offset=416
                    local.get 2
                    local.get 18
                    f32.store offset=412
                    local.get 2
                    local.get 26
                    f32.store offset=408
                    local.get 2
                    local.get 17
                    f32.store offset=404
                    local.get 2
                    local.get 32
                    i64.store offset=396 align=4
                    local.get 2
                    local.get 3
                    i32.store offset=392
                    local.get 2
                    local.get 18
                    f32.store offset=388
                    local.get 2
                    local.get 22
                    local.get 21
                    f32.add
                    local.tee 22
                    f32.store offset=384
                    local.get 2
                    local.get 17
                    f32.store offset=380
                    local.get 2
                    local.get 23
                    f32.store offset=376
                    local.get 2
                    local.get 23
                    f32.store offset=372
                    local.get 2
                    local.get 3
                    i32.store offset=368
                    local.get 2
                    local.get 18
                    f32.store offset=364
                    local.get 2
                    local.get 21
                    f32.store offset=360
                    local.get 2
                    local.get 17
                    f32.store offset=356
                    local.get 2
                    local.get 32
                    i64.store offset=348 align=4
                    local.get 2
                    local.get 3
                    i32.store offset=344
                    local.get 2
                    local.get 31
                    f32.store offset=340
                    local.get 2
                    local.get 21
                    f32.store offset=336
                    local.get 2
                    local.get 17
                    f32.store offset=332
                    local.get 2
                    i64.const -4647714815446351872
                    i64.store offset=324 align=4
                    local.get 2
                    local.get 3
                    i32.store offset=320
                    local.get 2
                    local.get 28
                    f32.store offset=316
                    local.get 2
                    local.get 21
                    f32.store offset=312
                    local.get 2
                    local.get 17
                    f32.store offset=308
                    local.get 2
                    i64.const 0
                    i64.store offset=300 align=4
                    local.get 2
                    local.get 3
                    i32.store offset=296
                    local.get 2
                    local.get 28
                    f32.store offset=292
                    local.get 2
                    local.get 26
                    f32.store offset=288
                    local.get 2
                    local.get 17
                    f32.store offset=284
                    local.get 2
                    i64.const -4647714815446351872
                    i64.store offset=276 align=4
                    local.get 2
                    local.get 3
                    i32.store offset=272
                    local.get 2
                    local.get 20
                    f32.store offset=268
                    local.get 2
                    local.get 27
                    f32.store offset=264
                    local.get 2
                    local.get 17
                    f32.store offset=260
                    local.get 2
                    local.get 32
                    i64.store offset=252 align=4
                    local.get 2
                    local.get 3
                    i32.store offset=248
                    local.get 2
                    local.get 20
                    f32.store offset=244
                    local.get 2
                    local.get 30
                    f32.store offset=240
                    local.get 2
                    local.get 17
                    f32.store offset=236
                    local.get 2
                    local.get 23
                    f32.store offset=232
                    local.get 2
                    local.get 23
                    f32.store offset=228
                    local.get 2
                    local.get 3
                    i32.store offset=224
                    local.get 2
                    local.get 20
                    f32.store offset=220
                    local.get 2
                    local.get 19
                    f32.store offset=216
                    local.get 2
                    local.get 17
                    f32.store offset=212
                    local.get 2
                    local.get 32
                    i64.store offset=204 align=4
                    local.get 2
                    local.get 3
                    i32.store offset=200
                    local.get 2
                    local.get 29
                    f32.store offset=196
                    local.get 2
                    local.get 19
                    f32.store offset=192
                    local.get 2
                    local.get 17
                    f32.store offset=188
                    local.get 2
                    i64.const -4647714815446351872
                    i64.store offset=180 align=4
                    local.get 2
                    local.get 3
                    i32.store offset=176
                    local.get 2
                    local.get 25
                    f32.store offset=172
                    local.get 2
                    local.get 19
                    f32.store offset=168
                    local.get 2
                    local.get 17
                    f32.store offset=164
                    local.get 2
                    i64.const 0
                    i64.store offset=156 align=4
                    local.get 2
                    local.get 3
                    i32.store offset=152
                    local.get 2
                    local.get 25
                    f32.store offset=148
                    local.get 2
                    local.get 27
                    f32.store offset=144
                    local.get 2
                    local.get 17
                    f32.store offset=140
                    local.get 2
                    i64.const -4647714815446351872
                    i64.store offset=132 align=4
                    local.get 2
                    local.get 3
                    i32.store offset=128
                    local.get 2
                    local.get 20
                    f32.store offset=124
                    local.get 2
                    local.get 26
                    f32.store offset=120
                    local.get 2
                    local.get 17
                    f32.store offset=116
                    local.get 2
                    local.get 32
                    i64.store offset=108 align=4
                    local.get 2
                    local.get 3
                    i32.store offset=104
                    local.get 2
                    local.get 20
                    f32.store offset=100
                    local.get 2
                    local.get 22
                    f32.store offset=96
                    local.get 2
                    local.get 17
                    f32.store offset=92
                    local.get 2
                    local.get 23
                    f32.store offset=88
                    local.get 2
                    local.get 23
                    f32.store offset=84
                    local.get 2
                    local.get 3
                    i32.store offset=80
                    local.get 2
                    local.get 20
                    f32.store offset=76
                    local.get 2
                    local.get 21
                    f32.store offset=72
                    local.get 2
                    local.get 17
                    f32.store offset=68
                    local.get 2
                    local.get 32
                    i64.store offset=60 align=4
                    local.get 4
                    i32.load offset=36
                    i32.const 2
                    i32.ne
                    if (result i32)  ;; label = @9
                      local.get 2
                      i32.const 576
                      i32.add
                    else
                      local.get 4
                      f32.load offset=20
                      local.set 20
                      local.get 4
                      f32.load offset=24
                      local.set 18
                      local.get 4
                      f32.load offset=12
                      local.set 19
                      local.get 2
                      local.get 17
                      f32.store offset=596
                      local.get 2
                      i64.const 0
                      i64.store offset=588 align=4
                      local.get 2
                      local.get 3
                      i32.store offset=584
                      local.get 2
                      local.get 18
                      local.get 24
                      local.get 19
                      f32.add
                      local.tee 18
                      f32.add
                      f32.store offset=580
                      local.get 2
                      local.get 20
                      local.get 18
                      f32.add
                      f32.store offset=576
                      local.get 4
                      f32.load offset=28
                      local.set 20
                      local.get 4
                      f32.load offset=24
                      local.set 19
                      local.get 2
                      local.get 17
                      f32.store offset=620
                      local.get 2
                      i64.const 0
                      i64.store offset=612 align=4
                      local.get 2
                      local.get 3
                      i32.store offset=608
                      local.get 2
                      local.get 18
                      local.get 19
                      f32.add
                      f32.store offset=604
                      local.get 2
                      local.get 20
                      local.get 18
                      f32.sub
                      f32.store offset=600
                      local.get 4
                      f32.load offset=20
                      local.set 20
                      local.get 4
                      f32.load offset=32
                      local.set 19
                      local.get 2
                      local.get 17
                      f32.store offset=644
                      local.get 2
                      i64.const 0
                      i64.store offset=636 align=4
                      local.get 2
                      local.get 3
                      i32.store offset=632
                      local.get 2
                      local.get 19
                      local.get 18
                      f32.sub
                      f32.store offset=628
                      local.get 2
                      local.get 18
                      local.get 20
                      f32.add
                      f32.store offset=624
                      local.get 4
                      f32.load offset=28
                      local.set 20
                      local.get 4
                      f32.load offset=32
                      local.set 19
                      local.get 2
                      local.get 17
                      f32.store offset=668
                      local.get 2
                      i64.const 0
                      i64.store offset=660 align=4
                      local.get 2
                      local.get 3
                      i32.store offset=656
                      local.get 2
                      local.get 19
                      local.get 18
                      f32.sub
                      f32.store offset=652
                      local.get 2
                      local.get 20
                      local.get 18
                      f32.sub
                      f32.store offset=648
                      local.get 2
                      i32.const 672
                      i32.add
                    end
                    local.set 2
                    local.get 4
                    i32.load offset=36
                    local.tee 13
                    i32.const 3
                    i32.ge_u
                    br_if 4 (;@4;)
                    local.get 13
                    i32.const 2
                    i32.shl
                    local.tee 4
                    i32.const 864332
                    i32.add
                    i32.load
                    local.set 10
                    i32.const 0
                    local.set 12
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 5
                        local.get 4
                        i32.const 1841720
                        i32.add
                        i32.load
                        local.tee 7
                        i32.sub
                        i32.const 16
                        i32.lt_u
                        if  ;; label = @11
                          i32.const 0
                          local.set 8
                          local.get 5
                          local.set 4
                          br 1 (;@10;)
                        end
                        local.get 5
                        local.get 10
                        i32.const 104
                        i32.and
                        local.tee 8
                        i32.const 1
                        i32.shl
                        i32.add
                        local.set 4
                        local.get 9
                        i16x8.splat
                        local.set 33
                        i32.const 0
                        local.set 3
                        loop  ;; label = @11
                          local.get 5
                          local.get 3
                          i32.const 1
                          i32.shl
                          local.tee 11
                          i32.add
                          local.get 7
                          local.get 11
                          i32.add
                          v128.load align=2
                          local.get 33
                          i16x8.add
                          v128.store align=2
                          local.get 3
                          i32.const 8
                          i32.add
                          local.tee 3
                          local.get 8
                          i32.ne
                          br_if 0 (;@11;)
                        end
                        local.get 4
                        local.set 5
                        local.get 8
                        local.get 10
                        i32.eq
                        br_if 1 (;@9;)
                      end
                      block  ;; label = @10
                        local.get 13
                        i32.const 1
                        i32.sub
                        i32.const 2
                        i32.lt_u
                        if  ;; label = @11
                          local.get 8
                          local.set 3
                          local.get 4
                          local.set 5
                          br 1 (;@10;)
                        end
                        local.get 10
                        i32.const 3
                        i32.and
                        local.set 11
                        local.get 8
                        local.set 3
                        local.get 4
                        local.set 5
                        loop  ;; label = @11
                          local.get 5
                          local.get 7
                          local.get 3
                          i32.const 1
                          i32.shl
                          i32.add
                          i32.load16_u
                          local.get 9
                          i32.add
                          i32.store16
                          local.get 3
                          i32.const 1
                          i32.add
                          local.set 3
                          local.get 5
                          i32.const 2
                          i32.add
                          local.set 5
                          local.get 12
                          i32.const 1
                          i32.add
                          local.tee 12
                          local.get 11
                          i32.ne
                          br_if 0 (;@11;)
                        end
                      end
                      local.get 8
                      local.get 10
                      i32.sub
                      i32.const -4
                      i32.gt_u
                      br_if 0 (;@9;)
                      local.get 7
                      i32.const 6
                      i32.add
                      local.set 8
                      local.get 7
                      i32.const 4
                      i32.add
                      local.set 12
                      local.get 7
                      i32.const 2
                      i32.add
                      local.set 11
                      loop  ;; label = @10
                        local.get 5
                        local.get 7
                        local.get 3
                        i32.const 1
                        i32.shl
                        local.tee 4
                        i32.add
                        i32.load16_u
                        local.get 9
                        i32.add
                        i32.store16
                        local.get 5
                        local.get 4
                        local.get 11
                        i32.add
                        i32.load16_u
                        local.get 9
                        i32.add
                        i32.store16 offset=2
                        local.get 5
                        local.get 4
                        local.get 12
                        i32.add
                        i32.load16_u
                        local.get 9
                        i32.add
                        i32.store16 offset=4
                        local.get 5
                        local.get 4
                        local.get 8
                        i32.add
                        i32.load16_u
                        local.get 9
                        i32.add
                        i32.store16 offset=6
                        local.get 5
                        i32.const 8
                        i32.add
                        local.set 5
                        local.get 3
                        i32.const 4
                        i32.add
                        local.tee 3
                        local.get 10
                        i32.ne
                        br_if 0 (;@10;)
                      end
                    end
                    i32.const 28
                    i32.const 24
                    local.get 13
                    i32.const 2
                    i32.eq
                    select
                  end
                  local.get 9
                  i32.add
                  local.set 9
                  local.get 14
                  i32.const 1
                  i32.add
                  local.tee 14
                  local.get 15
                  i32.ne
                  br_if 0 (;@7;)
                end
                br 3 (;@3;)
              end
              i32.const 116524
              i32.const 0
              call $fn_231
              br 3 (;@2;)
            end
            unreachable
          end
          local.get 6
          i32.const 239
          i32.store offset=4
          local.get 6
          i32.const 44039
          i32.store
          i32.const 122796
          local.get 6
          call $fn_231
          unreachable
        end
        local.get 1
        local.get 1
        i32.load
        i32.load offset=116
        call_indirect (type 1)
        local.tee 5
        i32.const 45
        i32.const 4
        call $fn_261
        local.set 1
        local.get 5
        i32.load offset=4
        local.set 4
        local.get 5
        local.get 1
        i32.const 40
        i32.add
        i32.store offset=4
        local.get 5
        i32.const 7383
        local.get 1
        local.get 4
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
        local.get 0
        local.get 1
        i32.store offset=112
        local.get 6
        i32.load offset=12
        local.set 5
        local.get 6
        i32.const 0
        i32.store offset=12
        local.get 0
        i32.load offset=96
        local.set 4
        local.get 0
        i32.load16_u offset=92
        local.set 3
        local.get 6
        i32.load offset=20
        local.set 8
        local.get 6
        i32.const 0
        i32.store offset=20
        local.get 1
        i32.load
        local.set 0
        local.get 6
        i32.load offset=8
        local.set 9
        local.get 6
        i32.load offset=16
        local.set 7
        local.get 1
        local.get 5
        i32.store
        i32.const 0
        local.set 2
        local.get 0
        if  ;; label = @3
          local.get 0
          local.get 0
          i32.load
          i32.load offset=12
          call_indirect (type 0)
          local.get 1
          i32.load offset=28
          local.set 2
        end
        local.get 1
        local.get 8
        i32.store offset=28
        local.get 1
        i32.const 0
        i32.store8 offset=24
        local.get 1
        local.get 3
        i32.const 1
        i32.sub
        i32.store16 offset=22
        local.get 1
        i32.const 0
        i32.store16 offset=20
        local.get 1
        local.get 9
        i32.store offset=16
        local.get 1
        i32.const 0
        i32.store offset=8
        local.get 1
        local.get 4
        i32.store offset=4
        local.get 2
        if  ;; label = @3
          local.get 2
          local.get 2
          i32.load
          i32.load offset=12
          call_indirect (type 0)
        end
        local.get 1
        local.get 7
        i32.store offset=36
      end
      local.get 6
      i32.load offset=12
      local.tee 0
      if  ;; label = @2
        local.get 0
        local.get 0
        i32.load
        i32.load offset=12
        call_indirect (type 0)
      end
      local.get 16
      i32.const 0
      i32.ne
      local.set 5
    end
    local.get 6
    i32.load offset=20
    local.tee 0
    if  ;; label = @1
      local.get 0
      local.get 0
      i32.load
      i32.load offset=12
      call_indirect (type 0)
    end
    local.get 6
    i32.const 32
    i32.add
    global.set 0
    local.get 5)
  ;; Function 12767
  ;; Initial table slot: 7677
  (func $fn_12767 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 229
    i32.sub
    local.tee 0
    local.get 0
    i32.load
    i32.load
    call_indirect (type 1)
    drop
    local.get 0)
  ;; Function 12768
  ;; Public source: (anonymous namespace)::ShadowCircularRRectOp::onCreateProgramInfo(GrCaps const*, SkArenaAlloc*, GrSurfaceProxyView const&, bool, GrAppliedClip&&, GrDstProxyView const&, GrXferBarrierFlags, GrLoadOp) | src/gpu/ganesh/ops/ShadowRRectOp.cpp | match: close
  ;; Initial table slot: 7687
  (func $fn_12768 (type 21) (param i32 i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 11
    global.set 0
    local.get 2
    i32.const 229
    i32.const 8
    call $fn_261
    local.set 9
    local.get 2
    i32.load offset=4
    local.set 12
    local.get 2
    local.get 9
    i32.const 224
    i32.add
    i32.store offset=4
    local.get 2
    i32.const 7677
    local.get 9
    local.get 12
    i32.sub
    call $fn_262
    global.get 0
    i32.const 48
    i32.sub
    local.tee 10
    global.set 0
    local.get 9
    i32.const 42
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
    i32.const 1
    i32.store offset=60
    local.get 9
    i64.const 0
    i64.store offset=52 align=4
    local.get 9
    i32.const 0
    i32.store16 offset=48
    local.get 9
    i32.const 1841596
    i32.store
    local.get 9
    i32.const -64
    i32.sub
    local.tee 12
    i32.const 0
    i32.store8 offset=96
    local.get 12
    i64.const 5
    i64.store offset=88
    local.get 12
    i32.const 0
    i32.store8 offset=80
    local.get 9
    i32.const 1
    i32.store offset=220
    local.get 9
    i32.const 22
    i32.store8 offset=216
    local.get 9
    i32.const 2
    i32.store offset=212
    local.get 9
    i32.const 34847
    i32.store offset=208
    local.get 9
    i32.const 1
    i32.store offset=204
    local.get 9
    i32.const 23
    i32.store8 offset=200
    local.get 9
    i32.const 17
    i32.store offset=196
    local.get 9
    i32.const 39275
    i32.store offset=192
    local.get 9
    i32.const 1
    i32.store offset=188
    local.get 9
    i32.const 14
    i32.store8 offset=184
    local.get 9
    i32.const 1
    i32.store offset=180
    local.get 9
    i32.const 47239
    i32.store offset=176
    local.get 9
    i32.const 0
    i32.store8 offset=170
    local.get 9
    i32.const 12816
    i32.store16 offset=168
    local.get 9
    i32.const 8
    i32.add
    local.get 9
    i32.const 176
    i32.add
    i32.const 3
    call $fn_501
    local.get 10
    i64.const 4294967296
    i64.store offset=40 align=4
    local.get 10
    i32.const 1
    i32.store offset=36
    local.get 10
    i32.const 0
    i32.store16 offset=32
    local.get 0
    i32.load offset=100
    local.set 13
    local.get 0
    i32.load16_u offset=108
    local.set 12
    local.get 10
    i64.const 4294967296
    i64.store offset=16
    local.get 10
    local.get 12
    i32.store16 offset=30
    local.get 10
    local.get 10
    i64.load offset=32 align=4
    i64.store offset=8
    local.get 9
    i32.const 48
    i32.add
    local.get 10
    i32.const 8
    i32.add
    local.get 13
    i32.const 16
    i32.add
    local.get 10
    i32.const 30
    i32.add
    call $fn_1167
    local.get 9
    i32.const 1
    i32.store offset=40
    local.get 10
    i32.const 48
    i32.add
    global.set 0
    local.get 11
    i32.const 1
    i32.store8 offset=12
    local.get 11
    i32.const 0
    i32.store offset=8
    local.get 11
    i64.const 0
    i64.store align=4
    local.get 0
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 6
    local.get 9
    local.get 11
    i32.const 0
    local.get 7
    local.get 8
    i32.const 0
    i32.const 1838316
    i32.load
    call $fn_1846
    i32.store offset=116
    local.get 11
    call $fn_633
    local.get 11
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 12769
  ;; Public source: (anonymous namespace)::ShadowCircularRRectOp::programInfo() | src/gpu/ganesh/ops/ShadowRRectOp.cpp | match: exact
  ;; Initial table slot: 7686
  (func $fn_12769 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=116)
  ;; Function 12770
  ;; Public source: portable::max_n_uints(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 628
  (func $fn_12770 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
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
      i32x4.max_u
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
  ;; Function 12771
  ;; Public source: (anonymous namespace)::ShadowCircularRRectOp::finalize(GrCaps const&, GrAppliedClip const*, GrClampType) | src/gpu/ganesh/ops/ShadowRRectOp.cpp | match: likely
  ;; Initial table slot: 7684
  (func $fn_12771 (type 9) (param i32 i32 i32 i32 i32)
    local.get 0
    local.get 0
    i32.load16_u
    i32.const 64512
    i32.and
    i32.const 34
    i32.or
    i32.store16)
  ;; Function 12772
  ;; Public source: (anonymous namespace)::ShadowCircularRRectOp::onExecute(GrOpFlushState*, SkRect const&) | src/gpu/ganesh/ops/ShadowRRectOp.cpp | match: exact
  ;; Initial table slot: 7683
  (func $fn_12772 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    block (result i32)  ;; label = @1
      i32.const 1
      local.get 0
      i32.load offset=112
      i32.eqz
      br_if 0 (;@1;)
      drop
      local.get 0
      i32.load offset=116
      local.tee 3
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.const 4
        i32.add
        i32.const 0
        local.get 1
        select
        call $fn_632
        i32.const 0
        local.get 0
        i32.load offset=116
        local.tee 3
        i32.eqz
        br_if 1 (;@1;)
        drop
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
      if  ;; label = @2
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
        if  ;; label = @3
          local.get 2
          local.get 3
          local.get 2
          i32.load
          i32.load offset=28
          call_indirect (type 2)
        end
      end
      local.get 0
      i32.load offset=116
      local.tee 2
      i32.load offset=124
      local.set 3
      local.get 2
      i32.load offset=132
      local.set 5
      local.get 4
      local.get 0
      i32.load offset=100
      i32.store offset=12
      local.get 4
      i32.const 12
      i32.add
      local.set 6
      block  ;; label = @2
        local.get 1
        i32.load offset=216
        local.tee 2
        i32.load offset=24
        br_if 0 (;@2;)
        local.get 2
        local.get 5
        local.get 6
        local.get 3
        local.get 2
        i32.load
        i32.load offset=32
        call_indirect (type 8)
        br_if 0 (;@2;)
        local.get 2
        i32.const 2
        i32.store offset=24
      end
      local.get 1
      local.get 0
      i32.load offset=112
      call $fn_704
    end
    local.get 4
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 12773
  ;; Public source: (anonymous namespace)::ShadowCircularRRectOp::onCombineIfPossible(GrOp*, SkArenaAlloc*, GrCaps const&) | src/gpu/ganesh/ops/ShadowRRectOp.cpp | match: exact
  ;; Initial table slot: 7682
  (func $fn_12773 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
    global.set 0
    i32.const 2
    local.set 2
    block  ;; label = @1
      local.get 0
      i32.load offset=96
      local.get 1
      i32.load offset=96
      i32.const 2147483647
      i32.xor
      i32.gt_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=92
      i32.const 65535
      local.get 1
      i32.load offset=92
      i32.sub
      i32.gt_s
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=80
      local.set 8
      block  ;; label = @2
        local.get 1
        i32.load offset=84
        local.tee 6
        local.get 0
        i32.load offset=88
        i32.const 1
        i32.shr_u
        local.get 0
        i32.load offset=84
        local.tee 2
        i32.sub
        i32.le_s
        if  ;; label = @3
          local.get 0
          i32.load offset=80
          local.set 7
          br 1 (;@2;)
        end
        i32.const 97612893
        local.get 2
        i32.sub
        local.get 6
        i32.lt_s
        if  ;; label = @3
          call $fn_230
          local.get 0
          i32.load offset=84
          local.set 2
        end
        local.get 3
        i64.const 97612893
        i64.store offset=24
        local.get 3
        i32.const 44
        i32.store offset=16
        local.get 3
        i32.const 8
        i32.add
        local.get 3
        i32.const 16
        i32.add
        local.get 2
        local.get 6
        i32.add
        f64.const 0x1.8p+0 (;=1.5;)
        call $fn_220
        local.get 3
        i32.load offset=12
        local.set 5
        local.get 3
        i32.load offset=8
        local.set 7
        block  ;; label = @3
          local.get 0
          i32.load offset=84
          i32.const 44
          i32.mul
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 7
          local.get 0
          i32.load offset=80
          local.get 2
          memory.copy
        end
        local.get 0
        i32.load8_u offset=88
        i32.const 1
        i32.and
        if  ;; label = @3
          local.get 0
          i32.load offset=80
          call $free_if_nonzero_208
        end
        local.get 0
        local.get 7
        i32.store offset=80
        local.get 0
        local.get 5
        i32.const 44
        i32.div_u
        i32.const 1
        i32.shl
        i32.const 1
        i32.or
        i32.store offset=88
        local.get 0
        i32.load offset=84
        local.set 2
      end
      local.get 0
      local.get 2
      local.get 6
      i32.add
      i32.store offset=84
      block  ;; label = @2
        local.get 6
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 7
        local.get 2
        i32.const 44
        i32.mul
        i32.add
        local.set 7
        i32.const 0
        local.set 2
        local.get 6
        i32.const 4
        i32.ge_u
        if  ;; label = @3
          local.get 6
          i32.const 2147483644
          i32.and
          local.set 11
          loop  ;; label = @4
            local.get 7
            local.get 2
            i32.const 44
            i32.mul
            local.tee 4
            i32.add
            local.tee 5
            local.get 4
            local.get 8
            i32.add
            local.tee 4
            v128.load align=4
            v128.store align=4
            local.get 5
            local.get 4
            i32.load offset=40
            i32.store offset=40
            local.get 5
            local.get 4
            i64.load offset=32 align=4
            i64.store offset=32 align=4
            local.get 5
            local.get 4
            v128.load offset=16 align=4
            v128.store offset=16 align=4
            local.get 7
            local.get 2
            i32.const 1
            i32.or
            i32.const 44
            i32.mul
            local.tee 4
            i32.add
            local.tee 5
            local.get 4
            local.get 8
            i32.add
            local.tee 4
            i32.load offset=40
            i32.store offset=40
            local.get 5
            local.get 4
            i64.load offset=32 align=4
            i64.store offset=32 align=4
            local.get 5
            local.get 4
            v128.load offset=16 align=4
            v128.store offset=16 align=4
            local.get 5
            local.get 4
            v128.load align=4
            v128.store align=4
            local.get 7
            local.get 2
            i32.const 2
            i32.or
            i32.const 44
            i32.mul
            local.tee 4
            i32.add
            local.tee 5
            local.get 4
            local.get 8
            i32.add
            local.tee 4
            i32.load offset=40
            i32.store offset=40
            local.get 5
            local.get 4
            i64.load offset=32 align=4
            i64.store offset=32 align=4
            local.get 5
            local.get 4
            v128.load offset=16 align=4
            v128.store offset=16 align=4
            local.get 5
            local.get 4
            v128.load align=4
            v128.store align=4
            local.get 7
            local.get 2
            i32.const 3
            i32.or
            i32.const 44
            i32.mul
            local.tee 4
            i32.add
            local.tee 5
            local.get 4
            local.get 8
            i32.add
            local.tee 4
            i32.load offset=40
            i32.store offset=40
            local.get 5
            local.get 4
            i64.load offset=32 align=4
            i64.store offset=32 align=4
            local.get 5
            local.get 4
            v128.load offset=16 align=4
            v128.store offset=16 align=4
            local.get 5
            local.get 4
            v128.load align=4
            v128.store align=4
            local.get 2
            i32.const 4
            i32.add
            local.set 2
            local.get 10
            i32.const 4
            i32.add
            local.tee 10
            local.get 11
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 6
        i32.const 3
        i32.and
        local.tee 4
        i32.eqz
        br_if 0 (;@2;)
        loop  ;; label = @3
          local.get 7
          local.get 2
          i32.const 44
          i32.mul
          local.tee 5
          i32.add
          local.tee 6
          local.get 5
          local.get 8
          i32.add
          local.tee 5
          v128.load align=4
          v128.store align=4
          local.get 6
          local.get 5
          i32.load offset=40
          i32.store offset=40
          local.get 6
          local.get 5
          i64.load offset=32 align=4
          i64.store offset=32 align=4
          local.get 6
          local.get 5
          v128.load offset=16 align=4
          v128.store offset=16 align=4
          local.get 2
          i32.const 1
          i32.add
          local.set 2
          local.get 9
          i32.const 1
          i32.add
          local.tee 9
          local.get 4
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 0
      local.get 0
      i32.load offset=92
      local.get 1
      i32.load offset=92
      i32.add
      i32.store offset=92
      local.get 0
      local.get 0
      i32.load offset=96
      local.get 1
      i32.load offset=96
      i32.add
      i32.store offset=96
      i32.const 0
      local.set 2
    end
    local.get 3
    i32.const 32
    i32.add
    global.set 0
    local.get 2)
  ;; Function 12774
  ;; Public source: (anonymous namespace)::ShadowCircularRRectOp::visitProxies(std::__2::function<void (GrSurfaceProxy*, skgpu::Mipmapped)> const&) const | src/gpu/ganesh/ops/ShadowRRectOp.cpp | match: exact
  ;; Initial table slot: 7681
  (func $fn_12774 (type 2) (param i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    local.get 0
    i32.load offset=100
    i32.store offset=12
    local.get 2
    i32.const 0
    i32.store8 offset=11
    local.get 1
    i32.load offset=16
    local.tee 3
    if  ;; label = @1
      local.get 3
      local.get 2
      i32.const 12
      i32.add
      local.get 2
      i32.const 11
      i32.add
      local.get 3
      i32.load
      i32.load offset=24
      call_indirect (type 4)
      local.get 0
      i32.load offset=116
      local.tee 0
      if  ;; label = @2
        local.get 0
        i32.load offset=124
        local.get 1
        call $fn_546
      end
      local.get 2
      i32.const 16
      i32.add
      global.set 0
      return
    end
    call $fn_237
    unreachable)
  ;; Function 12775
  ;; Public source: (anonymous namespace)::ShadowCircularRRectOp::name() const | src/gpu/ganesh/ops/ShadowRRectOp.cpp | match: exact
  ;; Initial table slot: 7680
  (func $fn_12775 (type 1) (param i32) (result i32)
    i32.const 45870)
  ;; Function 12776
  ;; Public source: (anonymous namespace)::ShadowCircularRRectOp::~ShadowCircularRRectOp() | match: likely
  ;; Initial table slot: 7679
  (func $fn_12776 (type 0) (param i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=100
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
  ;; Function 12777
  ;; Public source: (anonymous namespace)::ShadowCircularRRectOp::~ShadowCircularRRectOp() | src/gpu/ganesh/ops/ShadowRRectOp.cpp | match: likely
  ;; Initial table slot: 7678
  (func $fn_12777 (type 1) (param i32) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=100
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
  ;; Function 12778
  ;; Public source: GrRRectShadowGeoProc::Impl::onEmitCode(GrGeometryProcessor::ProgramImpl::EmitArgs&, GrGeometryProcessor::ProgramImpl::GrGPArgs*) | src/gpu/ganesh/effects/GrShadowGeoProc.cpp | match: close
  ;; Initial table slot: 7676
  (func $fn_12778 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 0
    global.set 0
    local.get 1
    i32.load
    local.set 11
    local.get 1
    i32.load offset=4
    local.set 4
    local.get 1
    i32.load offset=8
    local.tee 10
    local.get 1
    i32.load offset=20
    local.tee 3
    call $fn_597
    block  ;; label = @1
      local.get 4
      local.get 4
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      local.tee 5
      i32.load offset=300
      local.tee 6
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 6
      local.get 5
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 5
      i32.load offset=84
      local.get 6
      i32.const 2
      i32.shl
      i32.add
      i32.const 83093
      call $fn_224
      local.get 3
      i32.load8_u offset=216
      local.set 6
      local.get 0
      i32.const 44
      i32.add
      local.tee 7
      local.get 3
      i32.load offset=208
      call $fn_236
      local.set 5
      local.get 0
      i64.const 2
      i64.store offset=24 align=4
      local.get 0
      local.get 6
      i32.store8 offset=20
      local.get 0
      i32.const 32
      i32.add
      local.tee 12
      local.get 5
      call $fn_234
      local.get 0
      i32.const 36
      i32.add
      local.tee 6
      i32.const 1853300
      i32.store
      local.get 0
      i32.const 40
      i32.add
      local.tee 9
      i32.const 1853300
      i32.store
      local.get 5
      call $fn_209
      drop
      local.get 10
      local.get 0
      i32.const 20
      i32.add
      local.tee 13
      i32.const 34834
      i32.const 0
      call $fn_525
      local.get 9
      call $fn_209
      drop
      local.get 6
      call $fn_209
      drop
      call $fn_209
      drop
      local.get 4
      i32.load
      i32.const 12
      i32.sub
      i32.load
      local.set 5
      local.get 0
      local.get 1
      i32.load offset=24
      i32.store offset=16
      local.get 4
      local.get 5
      i32.add
      i32.const 84103
      local.get 0
      i32.const 16
      i32.add
      call $fn_213
      local.get 3
      i32.load8_u offset=200
      local.set 8
      local.get 7
      local.get 3
      i32.load offset=192
      call $fn_236
      local.set 5
      local.get 0
      i64.const 2
      i64.store offset=24 align=4
      local.get 0
      local.get 8
      i32.store8 offset=20
      local.get 12
      local.get 5
      call $fn_234
      local.get 6
      i32.const 1853300
      i32.store
      local.get 9
      i32.const 1853300
      i32.store
      local.get 5
      call $fn_209
      drop
      local.get 10
      local.get 13
      local.get 1
      i32.load offset=24
      i32.const 0
      call $fn_525
      local.get 9
      call $fn_209
      drop
      local.get 6
      call $fn_209
      drop
      call $fn_209
      drop
      local.get 11
      local.get 2
      local.get 3
      i32.load offset=176
      call $fn_1278
      local.get 4
      local.get 4
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      local.tee 2
      i32.load offset=300
      local.tee 3
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 3
      local.get 2
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=84
      local.get 3
      i32.const 2
      i32.shl
      i32.add
      i32.const 91803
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
      local.tee 3
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 3
      local.get 2
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=84
      local.get 3
      i32.const 2
      i32.shl
      i32.add
      i32.const 99019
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
      local.tee 3
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 3
      local.get 2
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=84
      local.get 3
      i32.const 2
      i32.shl
      i32.add
      i32.const 115191
      call $fn_224
      local.get 4
      local.get 4
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      local.get 1
      i32.load offset=32
      i32.load
      i32.const 27320
      call $fn_940
      local.get 4
      local.get 4
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      local.tee 2
      i32.load offset=300
      local.tee 3
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 3
      local.get 2
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=84
      local.get 3
      i32.const 2
      i32.shl
      i32.add
      i32.const 86685
      call $fn_224
      local.get 4
      i32.load
      i32.const 12
      i32.sub
      i32.load
      local.get 0
      local.get 1
      i32.load offset=28
      i32.store
      local.get 4
      i32.add
      i32.const 94958
      local.get 0
      call $fn_213
      local.get 0
      i32.const 48
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 12779
  ;; Public source: GrRRectShadowGeoProc::onTextureSampler(int) const | src/gpu/ganesh/effects/GrShadowGeoProc.cpp | match: exact
  ;; Initial table slot: 7673
  (func $fn_12779 (type 3) (param i32 i32) (result i32)
    local.get 0
    i32.const 48
    i32.add)
  ;; Function 12780
  ;; Public source: portable::max_4_ints(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 627
  (func $fn_12780 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.get 12
    v128.load offset=64
    i32x4.max_s
    v128.store
    local.get 12
    local.get 12
    v128.load offset=16
    local.get 12
    v128.load offset=80
    i32x4.max_s
    v128.store offset=16
    local.get 12
    local.get 12
    v128.load offset=32
    local.get 12
    v128.load offset=96
    i32x4.max_s
    v128.store offset=32
    local.get 12
    local.get 12
    v128.load offset=48
    local.get 12
    v128.load offset=112
    i32x4.max_s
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
  ;; Function 12781
  ;; Public source: GrRRectShadowGeoProc::name() const | src/gpu/ganesh/effects/GrShadowGeoProc.cpp | match: exact
  ;; Initial table slot: 7670
  (func $fn_12781 (type 1) (param i32) (result i32)
    i32.const 26817)
  ;; Function 12782
  ;; Public source: GrRRectShadowGeoProc::~GrRRectShadowGeoProc() | match: likely
  ;; Initial table slot: 7669
  (func $fn_12782 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.const 1841596
    i32.store
    local.get 0
    i32.const -64
    i32.sub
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
    local.get 0
    call $fn_676)
  ;; Function 12783
  ;; Public source: GrRRectShadowGeoProc::~GrRRectShadowGeoProc() | src/gpu/ganesh/effects/GrShadowGeoProc.cpp | match: exact
  ;; Initial table slot: 7668
  (func $fn_12783 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 1841596
    i32.store
    local.get 0
    i32.const -64
    i32.sub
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
    local.get 0)
  ;; Function 12784
  ;; Public source: GrRRectShadowGeoProc::makeProgramImpl(GrShaderCaps const&) const | src/gpu/ganesh/effects/GrShadowGeoProc.cpp | match: exact
  ;; Initial table slot: 7672
  (func $fn_12784 (type 3) (param i32 i32) (result i32)
    i32.const 24
    call $allocate_or_abort_207
    local.tee 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=8
    local.get 0
    i64.const 0
    i64.store offset=16
    local.get 0
    i32.const 1841628
    i32.store
    local.get 0
    i32.const 1065353216
    i32.store offset=20
    local.get 0)
  ;; Function 12785
  ;; Public source: (anonymous namespace)::DrawAtlasOpImpl::onPrepareDraws(GrMeshDrawTarget*) | src/gpu/ganesh/ops/DrawAtlasOp.cpp | match: close
  ;; Initial table slot: 7667
  (func $fn_12785 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      block (result i32)  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=152
          local.tee 2
          br_if 0 (;@3;)
          local.get 0
          local.get 1
          call $fn_632
          local.get 0
          i32.load offset=152
          local.tee 2
          br_if 0 (;@3;)
          i32.const 0
          br 1 (;@2;)
        end
        local.get 0
        i32.load offset=68
        local.set 4
        block  ;; label = @3
          local.get 3
          i32.const 4
          i32.add
          local.get 1
          local.get 2
          i32.load offset=132
          i32.load offset=20
          local.get 0
          i32.load offset=140
          call $fn_1847
          local.tee 7
          i32.load
          local.tee 5
          if  ;; label = @4
            local.get 4
            i32.const 0
            i32.gt_s
            if  ;; label = @5
              i32.const 0
              local.set 1
              local.get 5
              local.set 2
              loop  ;; label = @6
                local.get 1
                local.get 0
                i32.load offset=68
                i32.ge_s
                br_if 5 (;@1;)
                local.get 0
                i32.load offset=64
                local.get 1
                i32.const 28
                i32.mul
                i32.add
                local.tee 8
                i32.load offset=20
                local.tee 6
                if  ;; label = @7
                  local.get 2
                  local.get 8
                  i32.load offset=16
                  local.get 6
                  memory.copy
                end
                local.get 2
                local.get 6
                i32.add
                local.set 2
                local.get 1
                i32.const 1
                i32.add
                local.tee 1
                local.get 4
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 0
            local.get 7
            i32.load offset=4
            i32.store offset=148
            br 1 (;@3;)
          end
          i32.const 116476
          i32.const 0
          call $fn_231
        end
        local.get 5
        i32.const 0
        i32.ne
      end
      local.get 3
      i32.const 16
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 12786
  ;; Public source: (anonymous namespace)::DrawAtlasOpImpl::onCreateProgramInfo(GrCaps const*, SkArenaAlloc*, GrSurfaceProxyView const&, bool, GrAppliedClip&&, GrDstProxyView const&, GrXferBarrierFlags, GrLoadOp) | src/gpu/ganesh/ops/DrawAtlasOp.cpp | match: exact
  ;; Initial table slot: 7666
  (func $fn_12786 (type 21) (param i32 i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 9
    global.set 0
    local.get 0
    i32.load8_u offset=144
    local.get 9
    i32.const 0
    i32.store offset=28
    local.get 9
    local.get 0
    v128.load offset=124 align=4
    v128.store offset=32 align=4
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 9
      i32.const 1
      i32.store offset=28
    end
    local.get 9
    i32.const 255
    i32.store8 offset=24
    local.get 9
    i32.const 0
    i32.store offset=20
    local.get 9
    i64.const 2
    i64.store offset=12 align=4
    local.get 0
    local.get 0
    i32.const 76
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 6
    local.get 2
    local.get 9
    i32.const 28
    i32.add
    local.get 9
    i32.const 20
    i32.add
    local.get 9
    i32.const 12
    i32.add
    local.get 0
    i32.const 84
    i32.add
    call $fn_1600
    i32.const 0
    local.get 7
    local.get 8
    call $fn_1162
    i32.store offset=152
    local.get 9
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 12787
  ;; Public source: (anonymous namespace)::DrawAtlasOpImpl::finalize(GrCaps const&, GrAppliedClip const*, GrClampType) | src/gpu/ganesh/ops/DrawAtlasOp.cpp | match: exact
  ;; Initial table slot: 7663
  (func $fn_12787 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=16 align=4
    local.get 5
    local.get 1
    i32.load8_u offset=144
    if (result i32)  ;; label = @1
      i32.const 0
    else
      local.get 5
      local.get 1
      v128.load offset=124 align=4
      v128.store offset=16 align=4
      i32.const 3
      i32.const 1
      local.get 1
      f32.load offset=136
      f32.const 0x1p+0 (;=1;)
      f32.eq
      select
    end
    i32.store offset=12
    i32.const 1838316
    i32.load
    local.set 7
    local.get 0
    local.get 1
    i32.const 76
    i32.add
    local.get 2
    local.get 3
    local.get 4
    i32.const 0
    local.get 5
    i32.const 12
    i32.add
    call $fn_2189
    local.get 5
    i32.load8_u offset=12
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 1
      local.get 5
      v128.load offset=16 align=4
      v128.store offset=124 align=4
      local.get 1
      i32.const 0
      i32.store8 offset=144
    end
    local.get 5
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 12788
  ;; Public source: (anonymous namespace)::DrawAtlasOpImpl::onCombineIfPossible(GrOp*, SkArenaAlloc*, GrCaps const&) | src/gpu/ganesh/ops/DrawAtlasOp.cpp | match: exact
  ;; Initial table slot: 7661
  (func $fn_12788 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    i32.const 2
    local.set 4
    block  ;; label = @1
      local.get 0
      i32.const 76
      i32.add
      local.get 1
      i32.const 76
      i32.add
      i32.const 0
      call $fn_991
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.ne
      if  ;; label = @2
        local.get 0
        i32.const 84
        i32.add
        local.get 1
        i32.const 84
        i32.add
        i32.const 36
        call $fn_219
        br_if 1 (;@1;)
      end
      local.get 0
      i32.load8_u offset=144
      local.tee 3
      local.get 1
      i32.load8_u offset=144
      i32.ne
      br_if 0 (;@1;)
      local.get 3
      i32.eqz
      if  ;; label = @2
        local.get 0
        f32.load offset=136
        local.get 1
        f32.load offset=136
        f32.ne
        br_if 1 (;@1;)
        local.get 0
        f32.load offset=124
        local.get 1
        f32.load offset=124
        f32.ne
        br_if 1 (;@1;)
        local.get 0
        f32.load offset=128
        local.get 1
        f32.load offset=128
        f32.ne
        br_if 1 (;@1;)
        local.get 0
        f32.load offset=132
        local.get 1
        f32.load offset=132
        f32.ne
        br_if 1 (;@1;)
      end
      local.get 1
      i64.load32_s offset=140
      local.get 0
      i64.load32_s offset=140
      i64.add
      local.tee 11
      i64.const 2147483648
      i64.add
      i64.const 4294967295
      i64.gt_u
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=64
      local.set 8
      block  ;; label = @2
        local.get 1
        i32.load offset=68
        local.tee 5
        local.get 0
        i32.load offset=72
        i32.const 1
        i32.shr_u
        local.get 0
        i32.load offset=68
        local.tee 4
        i32.sub
        i32.le_s
        if  ;; label = @3
          local.get 0
          i32.load offset=64
          local.set 1
          br 1 (;@2;)
        end
        i32.const 153391689
        local.get 4
        i32.sub
        local.get 5
        i32.lt_s
        if  ;; label = @3
          call $fn_230
          local.get 0
          i32.load offset=68
          local.set 4
        end
        local.get 2
        i64.const 153391689
        i64.store offset=24
        local.get 2
        i32.const 28
        i32.store offset=16
        local.get 2
        i32.const 8
        i32.add
        local.get 2
        i32.const 16
        i32.add
        local.get 4
        local.get 5
        i32.add
        f64.const 0x1.8p+0 (;=1.5;)
        call $fn_220
        local.get 2
        i32.load offset=12
        local.set 4
        local.get 2
        i32.load offset=8
        local.set 1
        block  ;; label = @3
          local.get 0
          i32.load offset=68
          i32.const 28
          i32.mul
          local.tee 3
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          local.get 0
          i32.load offset=64
          local.get 3
          memory.copy
        end
        local.get 0
        i32.load8_u offset=72
        i32.const 1
        i32.and
        if  ;; label = @3
          local.get 0
          i32.load offset=64
          call $free_if_nonzero_208
        end
        local.get 0
        local.get 1
        i32.store offset=64
        local.get 0
        local.get 4
        i32.const 28
        i32.div_u
        i32.const 1
        i32.shl
        i32.const 1
        i32.or
        i32.store offset=72
        local.get 0
        i32.load offset=68
        local.set 4
      end
      local.get 0
      local.get 4
      local.get 5
      i32.add
      i32.store offset=68
      local.get 5
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        local.get 1
        local.get 4
        i32.const 28
        i32.mul
        i32.add
        local.set 9
        i32.const 0
        local.set 3
        loop  ;; label = @3
          local.get 9
          local.get 3
          i32.const 28
          i32.mul
          local.tee 1
          i32.add
          local.tee 4
          local.get 1
          local.get 8
          i32.add
          local.tee 1
          v128.load align=4
          v128.store align=4
          local.get 1
          i32.load offset=16
          local.set 6
          local.get 1
          i32.load offset=20
          local.set 1
          local.get 4
          i64.const 0
          i64.store offset=16 align=4
          local.get 2
          i64.const 2147483647
          i64.store offset=24
          local.get 2
          i32.const 1
          i32.store offset=16
          local.get 2
          i32.const 8
          i32.add
          local.get 2
          i32.const 16
          i32.add
          local.get 1
          f64.const 0x1p+0 (;=1;)
          call $fn_220
          local.get 2
          i32.load offset=12
          local.set 7
          local.get 4
          local.get 2
          i32.load offset=8
          local.tee 10
          i32.store offset=16
          local.get 4
          local.get 1
          i32.store offset=20
          local.get 4
          i32.const 2147483647
          local.get 7
          local.get 7
          i32.const 2147483647
          i32.ge_u
          select
          i32.const 1
          i32.shl
          i32.const 1
          i32.or
          i32.store offset=24
          block  ;; label = @4
            local.get 6
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            i32.eqz
            local.tee 4
            br_if 0 (;@4;)
            local.get 4
            br_if 0 (;@4;)
            local.get 10
            local.get 6
            local.get 1
            memory.copy
          end
          local.get 3
          i32.const 1
          i32.add
          local.tee 3
          local.get 5
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 0
      local.get 11
      i64.store32 offset=140
      i32.const 0
      local.set 4
    end
    local.get 2
    i32.const 32
    i32.add
    global.set 0
    local.get 4)
  ;; Function 12789
  ;; Public source: (anonymous namespace)::DrawAtlasOpImpl::name() const | src/gpu/ganesh/ops/DrawAtlasOp.cpp | match: exact
  ;; Initial table slot: 7659
  (func $fn_12789 (type 1) (param i32) (result i32)
    i32.const 45922)
  ;; Function 12790
  ;; Public source: (anonymous namespace)::DrawAtlasOpImpl::~DrawAtlasOpImpl() | match: likely
  ;; Initial table slot: 7658
  (func $fn_12790 (type 0) (param i32)
    (local i32 i32)
    local.get 0
    i32.const 76
    i32.add
    call $fn_487
    local.get 0
    i32.load offset=68
    local.tee 2
    if  ;; label = @1
      local.get 0
      i32.load offset=64
      local.tee 1
      local.get 2
      i32.const 28
      i32.mul
      i32.add
      local.set 2
      loop  ;; label = @2
        local.get 1
        i32.load8_u offset=24
        i32.const 1
        i32.and
        if  ;; label = @3
          local.get 1
          i32.load offset=16
          call $free_if_nonzero_208
        end
        local.get 1
        i32.const 28
        i32.add
        local.tee 1
        local.get 2
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load8_u offset=72
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=64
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
  ;; Function 12791
  ;; Public source: portable::max_3_ints(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 626
  (func $fn_12791 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.get 12
    v128.load offset=48
    i32x4.max_s
    v128.store
    local.get 12
    local.get 12
    v128.load offset=16
    local.get 12
    v128.load offset=64
    i32x4.max_s
    v128.store offset=16
    local.get 12
    local.get 12
    v128.load offset=32
    local.get 12
    v128.load offset=80
    i32x4.max_s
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
  ;; Function 12792
  ;; Public source: (anonymous namespace)::DrawAtlasOpImpl::~DrawAtlasOpImpl() | src/gpu/ganesh/ops/DrawAtlasOp.cpp | match: exact
  ;; Initial table slot: 7657
  (func $fn_12792 (type 1) (param i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.const 76
    i32.add
    call $fn_487
    local.get 0
    i32.load offset=68
    local.tee 2
    if  ;; label = @1
      local.get 0
      i32.load offset=64
      local.tee 1
      local.get 2
      i32.const 28
      i32.mul
      i32.add
      local.set 2
      loop  ;; label = @2
        local.get 1
        i32.load8_u offset=24
        i32.const 1
        i32.and
        if  ;; label = @3
          local.get 1
          i32.load offset=16
          call $free_if_nonzero_208
        end
        local.get 1
        i32.const 28
        i32.add
        local.tee 1
        local.get 2
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load8_u offset=72
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=64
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
  ;; Function 12793
  ;; Public source: std::__2::__function::__func<(anonymous namespace)::MeshGP::Impl::onEmitCode(GrGeometryProcessor::ProgramImpl::EmitArgs&, GrGeometryProcessor::ProgramImpl::GrGPArgs*)::'lambda'(GrFragmentProcessor const&, GrFragmentProcessor::ProgramImpl&), std::__2::allocator<(anonymous namespace)::MeshGP::Impl::onEmitCode(GrGeometryProcessor::ProgramImpl::EmitArgs&, GrGeometryProcessor::ProgramImpl::GrGPArgs*)::'lambda'(GrFragmentProcessor const&, GrFragmentProcessor::ProgramImpl&)>, void (GrFragmentProcessor const&, GrFragmentProcessor::ProgramImpl&)>::operator()(GrFragmentProcessor const&, GrFragmentProcessor::ProgramImpl&) | src/gpu/ganesh/ops/DrawMeshOp.cpp | match: likely
  ;; Initial table slot: 7656
  (func $fn_12793 (type 4) (param i32 i32 i32)
    local.get 1
    i32.const 0
    local.get 1
    i32.load offset=4
    i32.const 45
    i32.eq
    select
    if  ;; label = @1
      local.get 0
      i32.load offset=4
      i32.load offset=32
      local.set 1
      local.get 0
      i32.load offset=8
      local.tee 0
      local.get 0
      i32.load
      local.tee 0
      i32.const 1
      i32.add
      i32.store
      local.get 2
      local.get 1
      local.get 0
      i32.const 2
      i32.shl
      i32.add
      i32.load
      i32.store offset=36
    end)
  ;; Function 12794
  ;; Public source: std::__2::__function::__func<(anonymous namespace)::MeshGP::Impl::onEmitCode(GrGeometryProcessor::ProgramImpl::EmitArgs&, GrGeometryProcessor::ProgramImpl::GrGPArgs*)::'lambda'(GrFragmentProcessor const&, GrFragmentProcessor::ProgramImpl&), std::__2::allocator<(anonymous namespace)::MeshGP::Impl::onEmitCode(GrGeometryProcessor::ProgramImpl::EmitArgs&, GrGeometryProcessor::ProgramImpl::GrGPArgs*)::'lambda'(GrFragmentProcessor const&, GrFragmentProcessor::ProgramImpl&)>, void (GrFragmentProcessor const&, GrFragmentProcessor::ProgramImpl&)>::__clone(std::__2::__function::__base<void (GrFragmentProcessor const&, GrFragmentProcessor::ProgramImpl&)>*) const | src/gpu/ganesh/ops/DrawMeshOp.cpp | match: likely
  ;; Initial table slot: 7653
  (func $fn_12794 (type 2) (param i32 i32)
    local.get 1
    i32.const 1841484
    i32.store
    local.get 1
    local.get 0
    i64.load offset=4 align=4
    i64.store offset=4 align=4)
  ;; Function 12795
  ;; Public source: std::__2::__function::__func<(anonymous namespace)::MeshGP::Impl::onEmitCode(GrGeometryProcessor::ProgramImpl::EmitArgs&, GrGeometryProcessor::ProgramImpl::GrGPArgs*)::'lambda'(GrFragmentProcessor const&, GrFragmentProcessor::ProgramImpl&), std::__2::allocator<(anonymous namespace)::MeshGP::Impl::onEmitCode(GrGeometryProcessor::ProgramImpl::EmitArgs&, GrGeometryProcessor::ProgramImpl::GrGPArgs*)::'lambda'(GrFragmentProcessor const&, GrFragmentProcessor::ProgramImpl&)>, void (GrFragmentProcessor const&, GrFragmentProcessor::ProgramImpl&)>::__clone() const | src/gpu/ganesh/ops/DrawMeshOp.cpp | match: likely
  ;; Initial table slot: 7652
  (func $fn_12795 (type 1) (param i32) (result i32)
    (local i32)
    i32.const 12
    call $allocate_or_abort_207
    local.tee 1
    i32.const 1841484
    i32.store
    local.get 1
    local.get 0
    i64.load offset=4 align=4
    i64.store offset=4 align=4
    local.get 1)
  ;; Function 12796
  ;; Public source: (anonymous namespace)::MeshGP::Impl::MeshCallbacks::fromLinearSrgb(std::__2::basic_string<char, std::__2::char_traits<char>, std::__2::allocator<char>>) | src/gpu/ganesh/ops/DrawMeshOp.cpp | match: likely
  ;; Initial table slot: 7650
  (func $fn_12796 (type 4) (param i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    i32.const 346
    i32.store offset=4
    local.get 0
    i32.const 44123
    i32.store
    i32.const 125180
    local.get 0
    call $fn_231
    unreachable)
  ;; Function 12797
  ;; Public source: (anonymous namespace)::MeshGP::Impl::MeshCallbacks::toLinearSrgb(std::__2::basic_string<char, std::__2::char_traits<char>, std::__2::allocator<char>>) | src/gpu/ganesh/ops/DrawMeshOp.cpp | match: likely
  ;; Initial table slot: 7649
  (func $fn_12797 (type 4) (param i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    i32.const 342
    i32.store offset=4
    local.get 0
    i32.const 44123
    i32.store
    i32.const 125180
    local.get 0
    call $fn_231
    unreachable)
  ;; Function 12798
  ;; Public source: portable::max_2_ints(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 625
  (func $fn_12798 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.get 12
    v128.load offset=32
    i32x4.max_s
    v128.store
    local.get 12
    local.get 12
    v128.load offset=16
    local.get 12
    v128.load offset=48
    i32x4.max_s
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
  ;; Function 12799
  ;; Public source: (anonymous namespace)::MeshGP::Impl::MeshCallbacks::sampleBlender(int, std::__2::basic_string<char, std::__2::char_traits<char>, std::__2::allocator<char>>, std::__2::basic_string<char, std::__2::char_traits<char>, std::__2::allocator<char>>) | src/gpu/ganesh/ops/DrawMeshOp.cpp | match: exact
  ;; Initial table slot: 7648
  (func $fn_12799 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      local.get 2
      local.get 1
      i32.load offset=8
      local.tee 6
      i32.load offset=56
      i32.ge_u
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 6
        i32.load offset=52
        local.get 2
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.tee 6
        i32.eqz
        if  ;; label = @3
          local.get 3
          i32.load
          local.set 1
          local.get 3
          i32.load8_s offset=11
          local.set 2
          local.get 5
          local.get 4
          i32.load
          local.get 4
          local.get 4
          i32.load8_s offset=11
          i32.const 0
          i32.lt_s
          select
          i32.store offset=4
          local.get 5
          local.get 1
          local.get 3
          local.get 2
          i32.const 0
          i32.lt_s
          select
          i32.store
          local.get 0
          i32.const 109123
          local.get 5
          call $fn_421
          br 1 (;@2;)
        end
        local.get 2
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 2
        local.get 1
        i32.load offset=4
        local.tee 7
        i32.load offset=80
        i32.ge_s
        br_if 1 (;@1;)
        local.get 0
        local.get 1
        i32.load offset=12
        i32.load offset=4
        local.get 6
        local.get 7
        i32.load offset=76
        local.get 2
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.get 3
        i32.load
        local.get 3
        local.get 3
        i32.load8_s offset=11
        i32.const 0
        i32.lt_s
        select
        local.get 4
        i32.load
        local.get 4
        local.get 4
        i32.load8_s offset=11
        i32.const 0
        i32.lt_s
        select
        i32.const 110576
        call $fn_2827
      end
      local.get 5
      i32.const 16
      i32.add
      global.set 0
      return
    end
    unreachable)
