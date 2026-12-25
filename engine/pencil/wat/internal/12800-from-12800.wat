  ;; Function 12800
  ;; Public source: (anonymous namespace)::MeshGP::Impl::MeshCallbacks::sampleColorFilter(int, std::__2::basic_string<char, std::__2::char_traits<char>, std::__2::allocator<char>>) | src/gpu/ganesh/ops/DrawMeshOp.cpp | match: exact
  ;; Initial table slot: 7647
  (func $fn_12800 (type 6) (param i32 i32 i32 i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 2
      local.get 1
      i32.load offset=8
      local.tee 4
      i32.load offset=56
      i32.ge_u
      br_if 0 (;@1;)
      local.get 4
      i32.load offset=52
      local.get 2
      i32.const 2
      i32.shl
      i32.add
      i32.load
      local.tee 4
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 3
        i64.load align=4
        i64.store align=4
        local.get 0
        local.get 3
        i32.load offset=8
        i32.store offset=8
        local.get 3
        i64.const 0
        i64.store align=4
        local.get 3
        i32.const 0
        i32.store offset=8
        return
      end
      local.get 2
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 2
      local.get 1
      i32.load offset=4
      local.tee 5
      i32.load offset=80
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.load offset=12
      i32.load offset=4
      local.get 4
      local.get 5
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
      i32.const 110494
      i32.const 110576
      call $fn_2827
      return
    end
    unreachable)
  ;; Function 12801
  ;; Public source: (anonymous namespace)::MeshGP::Impl::MeshCallbacks::sampleShader(int, std::__2::basic_string<char, std::__2::char_traits<char>, std::__2::allocator<char>>) | src/gpu/ganesh/ops/DrawMeshOp.cpp | match: exact
  ;; Initial table slot: 7646
  (func $fn_12801 (type 6) (param i32 i32 i32 i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 2
      local.get 1
      i32.load offset=8
      local.tee 4
      i32.load offset=56
      i32.ge_u
      br_if 0 (;@1;)
      local.get 4
      i32.load offset=52
      local.get 2
      i32.const 2
      i32.shl
      i32.add
      i32.load
      local.tee 4
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store8 offset=8
        local.get 0
        i64.const 2967916359958946152
        i64.store align=4
        local.get 0
        i32.const 8
        i32.store8 offset=11
        return
      end
      local.get 2
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 2
      local.get 1
      i32.load offset=4
      local.tee 5
      i32.load offset=80
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.load offset=12
      i32.load offset=4
      local.get 4
      local.get 5
      i32.load offset=76
      local.get 2
      i32.const 2
      i32.shl
      i32.add
      i32.load
      i32.const 110567
      i32.const 110494
      local.get 3
      i32.load
      local.get 3
      local.get 3
      i32.load8_s offset=11
      i32.const 0
      i32.lt_s
      select
      call $fn_2827
      return
    end
    unreachable)
  ;; Function 12802
  ;; Public source: (anonymous namespace)::MeshGP::Impl::MeshCallbacks::declareUniform(SkSL::VarDeclaration const*) | src/gpu/ganesh/ops/DrawMeshOp.cpp | match: close
  ;; Initial table slot: 7645
  (func $fn_12802 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 2
            i32.load offset=12
            local.tee 5
            i32.load offset=20
            local.tee 2
            i32.load8_u offset=28
            local.tee 3
            i32.const 15
            i32.gt_u
            br_if 0 (;@4;)
            i32.const 1
            local.get 3
            i32.shl
            i32.const 58562
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            local.get 5
            i64.load offset=12 align=4
            local.tee 13
            i64.const 9223372002495037440
            i64.ge_u
            br_if 2 (;@2;)
            local.get 13
            i64.const 32
            i64.shr_u
            local.tee 14
            i32.wrap_i64
            local.set 2
            block  ;; label = @5
              block  ;; label = @6
                local.get 13
                i64.const 47244640256
                i64.ge_u
                if  ;; label = @7
                  local.get 2
                  i32.const 7
                  i32.or
                  local.tee 3
                  i32.const 1
                  i32.add
                  call $allocate_or_abort_207
                  local.set 1
                  local.get 0
                  local.get 3
                  i32.const 2147483647
                  i32.sub
                  i32.store offset=8
                  local.get 0
                  local.get 1
                  i32.store
                  local.get 0
                  local.get 2
                  i32.store offset=4
                  local.get 1
                  local.set 0
                  br 1 (;@6;)
                end
                local.get 0
                local.get 14
                i64.store8 offset=11
                local.get 13
                i64.const 4294967296
                i64.lt_u
                br_if 1 (;@5;)
              end
              local.get 2
              i32.eqz
              br_if 0 (;@5;)
              local.get 0
              local.get 13
              i32.wrap_i64
              local.get 2
              memory.copy
            end
            local.get 0
            local.get 2
            i32.add
            i32.const 0
            i32.store8
            br 1 (;@3;)
          end
          local.get 2
          local.get 2
          i32.load
          i32.load offset=112
          call_indirect (type 1)
          local.tee 7
          if  ;; label = @4
            local.get 2
            local.get 2
            i32.load
            i32.load offset=40
            call_indirect (type 1)
            local.set 2
          end
          local.get 1
          i32.load offset=24
          local.get 2
          local.get 4
          i32.const 31
          i32.add
          call $fn_3878
          local.get 4
          local.get 5
          i64.load offset=12 align=4
          local.tee 13
          i64.store
          local.get 4
          local.get 13
          i64.store offset=16
          local.get 4
          i32.const 24
          i32.add
          local.get 4
          call $fn_2635
          local.set 8
          block  ;; label = @4
            local.get 1
            i32.load offset=8
            local.tee 11
            i32.load offset=44
            local.tee 2
            i32.load offset=28
            local.tee 3
            local.get 2
            i32.load offset=32
            local.tee 9
            i32.eq
            if  ;; label = @5
              local.get 3
              local.set 2
              br 1 (;@4;)
            end
            local.get 8
            i32.load
            local.tee 2
            i32.const 8
            i32.add
            local.set 10
            local.get 2
            i32.load
            local.set 6
            local.get 3
            local.set 2
            loop  ;; label = @5
              local.get 2
              i64.load align=4
              local.tee 13
              i64.const 32
              i64.shr_u
              i32.wrap_i64
              local.get 6
              i32.eq
              if  ;; label = @6
                local.get 13
                i32.wrap_i64
                local.get 10
                local.get 6
                call $fn_219
                i32.eqz
                br_if 2 (;@4;)
              end
              local.get 2
              i32.const 24
              i32.add
              local.tee 2
              local.get 9
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 2
          local.get 3
          i32.sub
          local.tee 6
          i32.const 24
          i32.div_s
          local.set 3
          local.get 6
          i32.const -23
          i32.lt_s
          br_if 2 (;@1;)
          local.get 3
          local.get 1
          i32.load offset=4
          local.tee 6
          i32.load offset=132
          i32.ge_s
          br_if 2 (;@1;)
          block  ;; label = @4
            local.get 6
            i32.load offset=128
            local.get 3
            i32.const 2
            i32.shl
            i32.add
            local.tee 9
            i32.load
            local.tee 3
            i32.const -1
            i32.ne
            if  ;; label = @5
              local.get 1
              i32.load offset=16
              local.tee 1
              local.get 3
              local.get 1
              i32.load
              i32.load offset=8
              call_indirect (type 3)
              i32.load offset=12
              i32.const 8
              i32.add
              local.tee 3
              call $fn_218
              local.tee 2
              i32.const 2147483640
              i32.ge_u
              br_if 3 (;@2;)
              br 1 (;@4;)
            end
            local.get 2
            i32.load offset=20
            i32.const 0
            local.set 2
            local.get 4
            i32.const 0
            i32.store offset=12
            local.get 8
            i32.load
            local.tee 3
            i32.const 8
            i32.add
            local.set 6
            local.get 1
            i32.load offset=16
            local.set 1
            local.get 4
            i32.load8_s offset=31
            local.set 12
            local.get 7
            if  ;; label = @5
              local.get 5
              i32.load offset=20
              local.tee 2
              local.get 2
              i32.load
              i32.load offset=48
              call_indirect (type 1)
              local.set 2
            end
            i32.const 2
            i32.shr_u
            i32.const 3
            i32.and
            local.set 7
            i32.const 1
            local.set 5
            block  ;; label = @5
              local.get 6
              i32.load8_u
              i32.const 115
              i32.ne
              br_if 0 (;@5;)
              local.get 3
              i32.load8_u offset=9
              i32.const 107
              i32.ne
              br_if 0 (;@5;)
              local.get 3
              i32.load8_u offset=10
              i32.const 95
              i32.ne
              local.set 5
            end
            local.get 9
            local.get 1
            local.get 11
            local.get 7
            local.get 12
            local.get 6
            local.get 5
            local.get 2
            local.get 4
            i32.const 12
            i32.add
            local.get 1
            i32.load
            i32.load offset=52
            call_indirect (type 15)
            i32.store
            local.get 4
            i32.load offset=12
            local.tee 3
            call $fn_218
            local.tee 2
            i32.const 2147483640
            i32.ge_u
            br_if 2 (;@2;)
          end
          block  ;; label = @4
            block  ;; label = @5
              local.get 2
              i32.const 11
              i32.ge_u
              if  ;; label = @6
                local.get 2
                i32.const 7
                i32.or
                local.tee 5
                i32.const 1
                i32.add
                call $allocate_or_abort_207
                local.set 1
                local.get 0
                local.get 5
                i32.const 2147483647
                i32.sub
                i32.store offset=8
                local.get 0
                local.get 1
                i32.store
                local.get 0
                local.get 2
                i32.store offset=4
                local.get 1
                local.set 0
                br 1 (;@5;)
              end
              local.get 0
              local.get 2
              i32.store8 offset=11
              local.get 2
              i32.eqz
              br_if 1 (;@4;)
            end
            local.get 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            local.get 3
            local.get 2
            memory.copy
          end
          local.get 0
          local.get 2
          i32.add
          i32.const 0
          i32.store8
          local.get 8
          call $fn_209
          drop
        end
        local.get 4
        i32.const 32
        i32.add
        global.set 0
        return
      end
      call $fn_225
    end
    unreachable)
  ;; Function 12803
  ;; Public source: (anonymous namespace)::MeshGP::Impl::MeshCallbacks::declareFunction(char const*) | src/gpu/ganesh/ops/DrawMeshOp.cpp | match: exact
  ;; Initial table slot: 7642
  (func $fn_12803 (type 2) (param i32 i32)
    local.get 0
    i32.load offset=12
    local.get 1
    call $fn_3894)
  ;; Function 12804
  ;; Public source: (anonymous namespace)::MeshGP::Impl::MeshCallbacks::defineFunction(char const*, char const*, bool) | src/gpu/ganesh/ops/DrawMeshOp.cpp | match: exact
  ;; Initial table slot: 7641
  (func $fn_12804 (type 6) (param i32 i32 i32 i32)
    local.get 0
    i32.load offset=12
    local.get 1
    local.get 2
    call $fn_3895)
  ;; Function 12805
  ;; Public source: (anonymous namespace)::MeshGP::Impl::MeshCallbacks::getMainName() | src/gpu/ganesh/ops/DrawMeshOp.cpp | match: exact
  ;; Initial table slot: 7639
  (func $fn_12805 (type 2) (param i32 i32)
    (local i32 i32 i32)
    local.get 1
    i32.load offset=20
    local.tee 3
    call $fn_218
    local.tee 2
    i32.const 2147483640
    i32.lt_u
    if  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.const 11
          i32.ge_u
          if  ;; label = @4
            local.get 2
            i32.const 7
            i32.or
            local.tee 4
            i32.const 1
            i32.add
            call $allocate_or_abort_207
            local.set 1
            local.get 0
            local.get 4
            i32.const 2147483647
            i32.sub
            i32.store offset=8
            local.get 0
            local.get 1
            i32.store
            local.get 0
            local.get 2
            i32.store offset=4
            local.get 1
            local.set 0
            br 1 (;@3;)
          end
          local.get 0
          local.get 2
          i32.store8 offset=11
          local.get 2
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        local.get 3
        local.get 2
        memory.copy
      end
      local.get 0
      local.get 2
      i32.add
      i32.const 0
      i32.store8
      return
    end
    call $fn_225
    unreachable)
  ;; Function 12806
  ;; Public source: (anonymous namespace)::MeshGP::Impl::MeshCallbacks::getMangledName(char const*) | src/gpu/ganesh/ops/DrawMeshOp.cpp | match: exact
  ;; Initial table slot: 7640
  (func $fn_12806 (type 4) (param i32 i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i32.const 12
    i32.add
    local.get 1
    i32.load offset=12
    local.get 2
    call $fn_994
    local.get 3
    i32.load offset=12
    i32.const 8
    i32.add
    local.tee 4
    call $fn_218
    local.tee 2
    i32.const 2147483640
    i32.lt_u
    if  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.const 11
          i32.ge_u
          if  ;; label = @4
            local.get 2
            i32.const 7
            i32.or
            local.tee 5
            i32.const 1
            i32.add
            call $allocate_or_abort_207
            local.set 1
            local.get 0
            local.get 5
            i32.const 2147483647
            i32.sub
            i32.store offset=8
            local.get 0
            local.get 1
            i32.store
            local.get 0
            local.get 2
            i32.store offset=4
            local.get 1
            local.set 0
            br 1 (;@3;)
          end
          local.get 0
          local.get 2
          i32.store8 offset=11
          local.get 2
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        local.get 4
        local.get 2
        memory.copy
      end
      local.get 0
      local.get 2
      i32.add
      i32.const 0
      i32.store8
      local.get 3
      i32.const 12
      i32.add
      call $fn_209
      drop
      local.get 3
      i32.const 16
      i32.add
      global.set 0
      return
    end
    call $fn_225
    unreachable)
  ;; Function 12807
  ;; Public source: std::__2::__function::__func<(anonymous namespace)::MeshGP::Impl::setData(GrGLSLProgramDataManager const&, GrShaderCaps const&, GrGeometryProcessor const&)::'lambda'(GrFragmentProcessor const&, GrFragmentProcessor::ProgramImpl&), std::__2::allocator<(anonymous namespace)::MeshGP::Impl::setData(GrGLSLProgramDataManager const&, GrShaderCaps const&, GrGeometryProcessor const&)::'lambda'(GrFragmentProcessor const&, GrFragmentProcessor::ProgramImpl&)>, void (GrFragmentProcessor const&, GrFragmentProcessor::ProgramImpl&)>::operator()(GrFragmentProcessor const&, GrFragmentProcessor::ProgramImpl&) | src/gpu/ganesh/ops/DrawMeshOp.cpp | match: exact
  ;; Initial table slot: 7637
  (func $fn_12807 (type 4) (param i32 i32 i32)
    local.get 2
    local.get 0
    i32.load offset=4
    local.get 1
    local.get 2
    i32.load
    i32.load offset=12
    call_indirect (type 4))
  ;; Function 12808
  ;; Public source: portable::max_int(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 624
  (func $fn_12808 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.get 12
    v128.load offset=16
    i32x4.max_s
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
  ;; Function 12809
  ;; Public source: std::__2::__function::__func<(anonymous namespace)::MeshGP::Impl::setData(GrGLSLProgramDataManager const&, GrShaderCaps const&, GrGeometryProcessor const&)::'lambda'(GrFragmentProcessor const&, GrFragmentProcessor::ProgramImpl&), std::__2::allocator<(anonymous namespace)::MeshGP::Impl::setData(GrGLSLProgramDataManager const&, GrShaderCaps const&, GrGeometryProcessor const&)::'lambda'(GrFragmentProcessor const&, GrFragmentProcessor::ProgramImpl&)>, void (GrFragmentProcessor const&, GrFragmentProcessor::ProgramImpl&)>::__clone(std::__2::__function::__base<void (GrFragmentProcessor const&, GrFragmentProcessor::ProgramImpl&)>*) const | src/gpu/ganesh/ops/DrawMeshOp.cpp | match: likely
  ;; Initial table slot: 7634
  (func $fn_12809 (type 2) (param i32 i32)
    local.get 1
    local.get 0
    i32.load offset=4
    i32.store offset=4
    local.get 1
    i32.const 1841384
    i32.store)
  ;; Function 12810
  ;; Public source: std::__2::__function::__func<(anonymous namespace)::MeshGP::Impl::setData(GrGLSLProgramDataManager const&, GrShaderCaps const&, GrGeometryProcessor const&)::'lambda'(GrFragmentProcessor const&, GrFragmentProcessor::ProgramImpl&), std::__2::allocator<(anonymous namespace)::MeshGP::Impl::setData(GrGLSLProgramDataManager const&, GrShaderCaps const&, GrGeometryProcessor const&)::'lambda'(GrFragmentProcessor const&, GrFragmentProcessor::ProgramImpl&)>, void (GrFragmentProcessor const&, GrFragmentProcessor::ProgramImpl&)>::__clone() const | src/gpu/ganesh/ops/DrawMeshOp.cpp | match: likely
  ;; Initial table slot: 7633
  (func $fn_12810 (type 1) (param i32) (result i32)
    (local i32)
    i32.const 8
    call $allocate_or_abort_207
    local.tee 1
    local.get 0
    i32.load offset=4
    i32.store offset=4
    local.get 1
    i32.const 1841384
    i32.store
    local.get 1)
  ;; Function 12811
  ;; Public source: (anonymous namespace)::MeshGP::Impl::onEmitCode(GrGeometryProcessor::ProgramImpl::EmitArgs&, GrGeometryProcessor::ProgramImpl::GrGPArgs*) | src/gpu/ganesh/ops/DrawMeshOp.cpp | match: close
  ;; Initial table slot: 7631
  (func $fn_12811 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64)
    global.get 0
    i32.const 448
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    i32.const 76
    i32.add
    local.set 19
    local.get 1
    i32.load offset=12
    local.set 17
    local.get 1
    i32.load offset=8
    local.set 20
    local.get 1
    i32.load offset=4
    local.set 9
    local.get 1
    i32.load
    local.set 8
    local.get 1
    i32.load offset=20
    local.tee 10
    i32.load offset=52
    local.set 5
    block  ;; label = @1
      local.get 10
      i32.load offset=56
      local.tee 4
      local.get 0
      i32.load offset=80
      local.tee 6
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=84
      i32.const 1
      i32.shr_u
      local.get 4
      i32.ge_s
      br_if 0 (;@1;)
      local.get 4
      local.get 6
      i32.sub
      local.set 7
      local.get 4
      i32.const 1073741824
      i32.ge_u
      if  ;; label = @2
        call $fn_230
        local.get 0
        i32.load offset=80
        local.set 6
      end
      local.get 3
      i64.const 1073741823
      i64.store offset=288
      local.get 3
      i32.const 4
      i32.store offset=280
      local.get 3
      i32.const 412
      i32.add
      local.get 3
      i32.const 280
      i32.add
      local.get 6
      local.get 7
      i32.add
      f64.const 0x1p+0 (;=1;)
      call $fn_220
      local.get 3
      i32.load offset=416
      local.set 13
      local.get 3
      i32.load offset=412
      local.set 6
      block  ;; label = @2
        local.get 0
        i32.load offset=80
        i32.const 2
        i32.shl
        local.tee 7
        i32.eqz
        br_if 0 (;@2;)
        local.get 7
        i32.eqz
        br_if 0 (;@2;)
        local.get 6
        local.get 19
        i32.load
        local.get 7
        memory.copy
      end
      local.get 0
      i32.load8_u offset=84
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 19
        i32.load
        call $free_if_nonzero_208
      end
      local.get 0
      local.get 6
      i32.store offset=76
      local.get 0
      local.get 13
      i32.const 1
      i32.shr_u
      i32.const 1
      i32.or
      i32.store offset=84
    end
    local.get 4
    if  ;; label = @1
      local.get 5
      local.get 4
      i32.const 2
      i32.shl
      i32.add
      local.set 6
      loop  ;; label = @2
        local.get 3
        local.get 5
        i32.load
        local.tee 4
        if (result i32)  ;; label = @3
          local.get 4
          call $fn_2822
        else
          i32.const 0
        end
        i32.store offset=280
        local.get 19
        local.get 3
        i32.const 280
        i32.add
        call $fn_311
        drop
        local.get 3
        i32.load offset=280
        local.set 4
        local.get 3
        i32.const 0
        i32.store offset=280
        local.get 4
        if  ;; label = @3
          local.get 4
          local.get 4
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        local.get 5
        i32.const 4
        i32.add
        local.tee 5
        local.get 6
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.const 128
    i32.add
    local.set 4
    block  ;; label = @1
      local.get 10
      i32.load offset=44
      local.tee 6
      i32.load offset=32
      local.get 6
      i32.load offset=28
      i32.sub
      local.tee 5
      i32.const 24
      i32.div_s
      local.tee 7
      local.get 0
      i32.load offset=132
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=136
      i32.const 1
      i32.shr_u
      local.get 7
      i32.ge_s
      br_if 0 (;@1;)
      local.get 3
      i64.const 1073741823
      i64.store offset=288
      local.get 3
      i32.const 4
      i32.store offset=280
      local.get 3
      i32.const 412
      i32.add
      local.get 3
      i32.const 280
      i32.add
      local.get 7
      f64.const 0x1p+0 (;=1;)
      call $fn_220
      local.get 3
      i32.load offset=416
      local.set 5
      local.get 3
      i32.load offset=412
      local.set 6
      block  ;; label = @2
        local.get 0
        i32.load offset=132
        i32.const 2
        i32.shl
        local.tee 7
        i32.eqz
        br_if 0 (;@2;)
        local.get 7
        i32.eqz
        br_if 0 (;@2;)
        local.get 6
        local.get 4
        i32.load
        local.get 7
        memory.copy
      end
      local.get 0
      i32.load8_u offset=136
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 4
        i32.load
        call $free_if_nonzero_208
      end
      local.get 0
      local.get 6
      i32.store offset=128
      local.get 0
      local.get 5
      i32.const 1
      i32.shr_u
      i32.const 1
      i32.or
      i32.store offset=136
      local.get 10
      i32.load offset=44
      local.tee 6
      i32.load offset=32
      local.get 6
      i32.load offset=28
      i32.sub
      local.tee 5
      i32.const 24
      i32.div_s
      local.set 7
    end
    local.get 4
    local.get 7
    call $fn_408
    local.set 4
    block  ;; label = @1
      local.get 5
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 7
      i32.const 2
      i32.shl
      local.tee 6
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      i32.const 255
      local.get 6
      memory.fill
    end
    local.get 10
    i32.load offset=44
    local.tee 4
    i32.load offset=20
    local.set 11
    local.get 4
    i32.load offset=16
    local.set 13
    local.get 4
    i32.load offset=76
    local.set 18
    local.get 4
    i32.load offset=68
    local.set 6
    local.get 10
    i32.load8_u offset=144
    local.set 14
    local.get 20
    local.get 10
    call $fn_597
    local.get 3
    i32.const 440
    i32.add
    local.get 8
    i32.const 32333
    call $fn_994
    local.get 3
    local.get 10
    i32.load offset=44
    i32.load offset=52
    local.tee 4
    i32.load offset=8
    i32.store offset=436
    local.get 3
    local.get 3
    i32.load offset=440
    i32.const 8
    i32.add
    i32.store offset=432
    local.get 3
    local.get 17
    i32.store offset=428
    local.get 3
    local.get 8
    i32.store offset=424
    local.get 3
    local.get 10
    i32.store offset=420
    local.get 3
    local.get 0
    i32.store offset=416
    local.get 3
    i32.const 1841420
    i32.store offset=412
    local.get 4
    i32.const 126303
    i32.const 126303
    i32.const 126303
    local.get 3
    i32.const 412
    i32.add
    call $fn_2824
    local.get 3
    i32.const 240
    i32.add
    local.get 3
    i32.load offset=424
    i32.const 35757
    call $fn_994
    block  ;; label = @1
      block  ;; label = @2
        local.get 3
        i32.load offset=240
        i32.const 8
        i32.add
        local.tee 7
        call $fn_218
        local.tee 4
        i32.const 2147483639
        i32.gt_u
        br_if 0 (;@2;)
        block  ;; label = @3
          block  ;; label = @4
            local.get 4
            i32.const 11
            i32.ge_u
            if  ;; label = @5
              local.get 4
              i32.const 7
              i32.or
              local.tee 16
              i32.const 1
              i32.add
              call $allocate_or_abort_207
              local.set 5
              local.get 3
              local.get 16
              i32.const 2147483647
              i32.sub
              i32.store offset=288
              local.get 3
              local.get 5
              i32.store offset=280
              local.get 3
              local.get 4
              i32.store offset=284
              br 1 (;@4;)
            end
            local.get 3
            local.get 4
            i32.store8 offset=291
            local.get 3
            i32.const 280
            i32.add
            local.set 5
            local.get 4
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 4
          i32.eqz
          br_if 0 (;@3;)
          local.get 5
          local.get 7
          local.get 4
          memory.copy
        end
        i32.const 0
        local.set 7
        local.get 4
        local.get 5
        i32.add
        i32.const 0
        i32.store8
        local.get 3
        i32.const 240
        i32.add
        call $fn_209
        drop
        local.get 3
        local.get 3
        i32.load offset=280
        local.get 3
        i32.const 280
        i32.add
        local.get 3
        i32.load8_s offset=291
        i32.const 0
        i32.lt_s
        select
        i32.store offset=192
        local.get 8
        i32.const 83145
        local.get 3
        i32.const 192
        i32.add
        call $fn_213
        local.get 3
        i32.load8_s offset=291
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 3
          i32.load offset=288
          drop
          local.get 3
          i32.load offset=280
          call $free
        end
        local.get 3
        i32.const 240
        i32.add
        local.get 10
        i32.const 8
        i32.add
        call $fn_1426
        local.get 3
        i64.const 0
        i64.store offset=208 align=4
        local.get 3
        i32.const 0
        i32.store offset=216
        local.get 3
        i32.load offset=240
        local.get 3
        i32.load offset=208
        i32.ne
        if  ;; label = @3
          loop  ;; label = @4
            local.get 3
            i32.const 280
            i32.add
            local.get 3
            i32.const 240
            i32.add
            local.tee 4
            call $fn_1166
            local.get 7
            local.get 10
            i32.load offset=44
            local.tee 5
            i32.load offset=8
            local.get 5
            i32.load offset=4
            local.tee 5
            i32.sub
            i32.const 12
            i32.div_s
            i32.ge_u
            br_if 3 (;@1;)
            local.get 5
            local.get 7
            i32.const 12
            i32.mul
            i32.add
            i32.load offset=8
            local.set 5
            local.get 3
            local.get 3
            i32.load offset=280
            i32.store offset=180
            local.get 3
            local.get 5
            i32.const 8
            i32.add
            i32.store offset=176
            local.get 8
            i32.const 83777
            local.get 3
            i32.const 176
            i32.add
            call $fn_213
            local.get 7
            i32.const 1
            i32.add
            local.set 7
            local.get 4
            call $fn_1165
            local.get 3
            i32.load offset=240
            local.get 3
            i32.load offset=208
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 3
        i32.const 240
        i32.add
        local.get 3
        i32.load offset=424
        i32.const 35611
        call $fn_994
        local.get 3
        i32.load offset=240
        i32.const 8
        i32.add
        local.tee 7
        call $fn_218
        local.tee 4
        i32.const 2147483640
        i32.ge_u
        br_if 0 (;@2;)
        local.get 6
        local.get 6
        i32.const -1
        local.get 14
        i32.const 1
        i32.and
        select
        i32.const -1
        local.get 6
        i32.const 0
        i32.ge_s
        local.tee 5
        select
        local.get 18
        select
        local.set 16
        local.get 5
        local.get 14
        i32.const 1
        i32.xor
        i32.or
        local.tee 12
        i32.const 1
        i32.and
        local.set 15
        block  ;; label = @3
          block  ;; label = @4
            local.get 4
            i32.const 11
            i32.ge_u
            if  ;; label = @5
              local.get 4
              i32.const 7
              i32.or
              local.tee 14
              i32.const 1
              i32.add
              call $allocate_or_abort_207
              local.set 5
              local.get 3
              local.get 14
              i32.const 2147483647
              i32.sub
              i32.store offset=288
              local.get 3
              local.get 5
              i32.store offset=280
              local.get 3
              local.get 4
              i32.store offset=284
              br 1 (;@4;)
            end
            local.get 3
            local.get 4
            i32.store8 offset=291
            local.get 3
            i32.const 280
            i32.add
            local.set 5
            local.get 4
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 4
          i32.eqz
          br_if 0 (;@3;)
          local.get 5
          local.get 7
          local.get 4
          memory.copy
        end
        local.get 4
        local.get 5
        i32.add
        i32.const 0
        i32.store8
        local.get 3
        i32.const 240
        i32.add
        call $fn_209
        drop
        local.get 3
        local.get 3
        i32.load offset=440
        i32.const 8
        i32.add
        i32.store offset=164
        local.get 3
        local.get 3
        i32.load offset=280
        local.get 3
        i32.const 280
        i32.add
        local.get 3
        i32.load8_s offset=291
        i32.const 0
        i32.lt_s
        select
        i32.store offset=160
        local.get 8
        i32.const 94142
        local.get 3
        i32.const 160
        i32.add
        call $fn_213
        local.get 3
        i32.load8_s offset=291
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 3
          i32.load offset=288
          drop
          local.get 3
          i32.load offset=280
          call $free
        end
        local.get 11
        local.get 13
        i32.sub
        i32.const 3
        i32.shr_s
        local.set 14
        block  ;; label = @3
          local.get 16
          local.get 6
          local.get 15
          select
          local.tee 16
          i32.const 0
          i32.lt_s
          br_if 0 (;@3;)
          local.get 10
          i32.load offset=44
          i32.load offset=72
          local.get 16
          i32.shr_u
          i32.const 1
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 14
          local.get 16
          i32.le_u
          br_if 2 (;@1;)
          local.get 3
          local.get 13
          local.get 16
          i32.const 3
          i32.shl
          i32.add
          i32.load offset=4
          i32.const 8
          i32.add
          i32.store offset=144
          local.get 8
          i32.const 104740
          local.get 3
          i32.const 144
          i32.add
          call $fn_213
          local.get 3
          i32.const 240
          i32.add
          i32.const 52575
          call $fn_236
          local.set 5
          local.get 3
          i64.const 0
          i64.store offset=284 align=4
          local.get 3
          i32.const 14
          i32.store8 offset=280
          local.get 3
          i32.const 292
          i32.add
          local.get 5
          call $fn_234
          local.set 4
          local.get 3
          i32.const 296
          i32.add
          local.tee 6
          i32.const 1853300
          i32.store
          local.get 3
          i32.const 300
          i32.add
          local.tee 7
          i32.const 1853300
          i32.store
          local.get 5
          call $fn_209
          drop
          local.get 2
          local.get 3
          i32.load offset=288
          i32.store offset=32
          local.get 2
          local.get 3
          i64.load offset=280 align=4
          i64.store offset=24 align=4
          local.get 2
          i32.load offset=36
          local.tee 5
          local.get 4
          i32.load
          local.tee 15
          i32.ne
          if  ;; label = @4
            local.get 2
            local.get 15
            i32.store offset=36
            local.get 4
            local.get 5
            i32.store
          end
          local.get 2
          i32.load offset=40
          local.tee 5
          local.get 6
          i32.load
          local.tee 15
          i32.ne
          if  ;; label = @4
            local.get 2
            local.get 15
            i32.store offset=40
            local.get 6
            local.get 5
            i32.store
          end
          local.get 2
          i32.load offset=44
          local.tee 5
          local.get 7
          i32.load
          local.tee 15
          i32.ne
          if  ;; label = @4
            local.get 2
            local.get 15
            i32.store offset=44
            local.get 7
            local.get 5
            i32.store
          end
          local.get 7
          call $fn_209
          drop
          local.get 6
          call $fn_209
          drop
          local.get 4
          call $fn_209
          drop
          local.get 2
          i32.const 0
          i32.store offset=48
        end
        local.get 3
        i64.const 51539607552
        i64.store offset=404 align=4
        local.get 3
        local.get 3
        i32.const 280
        i32.add
        i32.store offset=400
        local.get 12
        i32.const 1
        i32.xor
        local.get 18
        i32.const 0
        i32.ne
        i32.or
        local.tee 15
        local.get 11
        local.get 13
        i32.ne
        i32.and
        if  ;; label = @3
          i32.const 1
          local.get 14
          local.get 14
          i32.const 1
          i32.le_u
          select
          local.set 21
          local.get 3
          i32.const 260
          i32.add
          local.set 4
          local.get 3
          i32.const 256
          i32.add
          local.set 6
          local.get 3
          i32.const 252
          i32.add
          local.set 22
          i32.const 0
          local.set 7
          loop  ;; label = @4
            block  ;; label = @5
              local.get 10
              i32.load offset=44
              i32.load offset=72
              local.get 7
              i32.shr_u
              i32.const 1
              i32.and
              br_if 0 (;@5;)
              local.get 13
              local.get 7
              i32.const 3
              i32.shl
              i32.add
              local.tee 11
              i32.load
              local.tee 5
              i32.const 8
              i32.ge_u
              br_if 4 (;@1;)
              i64.const 1663540288272928269
              local.get 5
              i32.const 3
              i32.shl
              i64.extend_i32_u
              i64.shr_u
              i32.wrap_i64
              local.set 12
              block  ;; label = @6
                local.get 3
                i32.load offset=404
                local.tee 5
                local.get 3
                i32.load offset=408
                i32.const 1
                i32.shr_u
                i32.lt_s
                if  ;; label = @7
                  local.get 3
                  i32.load offset=400
                  local.get 5
                  i32.const 20
                  i32.mul
                  i32.add
                  local.tee 5
                  i32.const 0
                  i32.store offset=16
                  local.get 5
                  i64.const 0
                  i64.store offset=8 align=4
                  local.get 5
                  local.get 12
                  i32.store8 offset=4
                  local.get 5
                  local.get 7
                  i32.store
                  br 1 (;@6;)
                end
                local.get 5
                i32.const 214748364
                i32.ge_u
                if  ;; label = @7
                  call $fn_230
                  local.get 3
                  i32.load offset=404
                  local.set 5
                end
                local.get 3
                i64.const 214748364
                i64.store offset=248
                local.get 3
                i32.const 20
                i32.store offset=240
                local.get 3
                i32.const 208
                i32.add
                local.get 3
                i32.const 240
                i32.add
                local.get 5
                i32.const 1
                i32.add
                f64.const 0x1.8p+0 (;=1.5;)
                call $fn_220
                local.get 3
                i32.load offset=208
                local.get 3
                i32.load offset=404
                i32.const 20
                i32.mul
                i32.add
                local.tee 5
                i32.const 0
                i32.store offset=16
                local.get 5
                i64.const 0
                i64.store offset=8 align=4
                local.get 5
                local.get 12
                i32.store8 offset=4
                local.get 5
                local.get 7
                i32.store
                local.get 3
                i64.load offset=208
                local.tee 23
                i64.const 32
                i64.shr_u
                local.set 24
                local.get 23
                i32.wrap_i64
                local.set 5
                block  ;; label = @7
                  local.get 3
                  i32.load offset=404
                  i32.const 20
                  i32.mul
                  local.tee 12
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 12
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 5
                  local.get 3
                  i32.load offset=400
                  local.get 12
                  memory.copy
                end
                local.get 3
                i32.load8_u offset=408
                i32.const 1
                i32.and
                if  ;; label = @7
                  local.get 3
                  i32.load offset=400
                  call $free_if_nonzero_208
                end
                local.get 3
                local.get 5
                i32.store offset=400
                local.get 3
                local.get 24
                i32.wrap_i64
                i32.const 20
                i32.div_u
                i32.const 1
                i32.shl
                i32.const 1
                i32.or
                i32.store offset=408
              end
              local.get 3
              local.get 3
              i32.load offset=404
              i32.const 1
              i32.add
              local.tee 5
              i32.store offset=404
              local.get 5
              i32.eqz
              br_if 4 (;@1;)
              local.get 20
              local.get 11
              i32.load offset=4
              i32.const 8
              i32.add
              local.get 3
              i32.load offset=400
              local.get 5
              i32.const 20
              i32.mul
              i32.add
              i32.const 16
              i32.sub
              i32.const 0
              call $fn_431
              local.get 3
              i32.load offset=404
              local.tee 5
              i32.eqz
              br_if 4 (;@1;)
              local.get 11
              i32.load offset=4
              local.set 11
              local.get 3
              local.get 3
              i32.load offset=400
              local.get 5
              i32.const 20
              i32.mul
              i32.add
              i32.const 8
              i32.sub
              i32.load
              i32.store offset=128
              local.get 3
              local.get 11
              i32.const 8
              i32.add
              i32.store offset=132
              local.get 8
              i32.const 83235
              local.get 3
              i32.const 128
              i32.add
              call $fn_213
              local.get 7
              local.get 16
              i32.ne
              br_if 0 (;@5;)
              local.get 3
              i32.load offset=404
              local.tee 5
              i32.eqz
              br_if 4 (;@1;)
              local.get 3
              i32.load offset=400
              local.get 5
              i32.const 20
              i32.mul
              i32.add
              local.tee 5
              i32.const 16
              i32.sub
              i32.load8_u
              local.set 12
              local.get 3
              i32.const 208
              i32.add
              local.get 5
              i32.const 8
              i32.sub
              i32.load
              call $fn_236
              local.set 11
              local.get 3
              i64.const 1
              i64.store offset=244 align=4
              local.get 3
              local.get 12
              i32.store8 offset=240
              local.get 22
              local.get 11
              call $fn_234
              local.set 5
              local.get 6
              i32.const 1853300
              i32.store
              local.get 4
              i32.const 1853300
              i32.store
              local.get 11
              call $fn_209
              drop
              local.get 2
              local.get 3
              i32.load offset=248
              i32.store offset=32
              local.get 2
              local.get 3
              i64.load offset=240 align=4
              i64.store offset=24 align=4
              local.get 2
              i32.load offset=36
              local.tee 11
              local.get 5
              i32.load
              local.tee 12
              i32.ne
              if  ;; label = @6
                local.get 2
                local.get 12
                i32.store offset=36
                local.get 5
                local.get 11
                i32.store
              end
              local.get 2
              i32.load offset=40
              local.tee 11
              local.get 6
              i32.load
              local.tee 12
              i32.ne
              if  ;; label = @6
                local.get 2
                local.get 12
                i32.store offset=40
                local.get 6
                local.get 11
                i32.store
              end
              local.get 2
              i32.load offset=44
              local.tee 11
              local.get 4
              i32.load
              local.tee 12
              i32.ne
              if  ;; label = @6
                local.get 2
                local.get 12
                i32.store offset=44
                local.get 4
                local.get 11
                i32.store
              end
              local.get 4
              call $fn_209
              drop
              local.get 6
              call $fn_209
              drop
              local.get 5
              call $fn_209
              drop
              local.get 2
              i32.const 0
              i32.store offset=48
            end
            local.get 7
            i32.const 1
            i32.add
            local.tee 7
            local.get 21
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 8
        i32.load offset=300
        local.tee 4
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 4
        local.get 8
        i32.load offset=88
        i32.ge_s
        br_if 1 (;@1;)
        local.get 8
        i32.load offset=84
        local.get 4
        i32.const 2
        i32.shl
        i32.add
        i32.const 85011
        call $fn_224
        local.get 8
        local.get 17
        local.get 1
        i32.load offset=16
        local.get 2
        i32.const 34174
        local.get 10
        i32.const 84
        i32.add
        local.get 0
        i32.const 88
        i32.add
        call $fn_1865
        local.get 3
        i32.const 0
        i32.store offset=276
        local.get 10
        i32.load offset=56
        local.tee 5
        if  ;; label = @3
          i32.const 0
          local.set 7
          loop  ;; label = @4
            local.get 7
            i32.const 2
            i32.shl
            local.tee 4
            local.get 10
            i32.load offset=52
            i32.add
            i32.load
            local.tee 6
            if  ;; label = @5
              local.get 7
              i32.const 0
              i32.lt_s
              br_if 4 (;@1;)
              local.get 7
              local.get 0
              i32.load offset=80
              i32.ge_s
              br_if 4 (;@1;)
              local.get 19
              i32.load
              local.get 4
              i32.add
              i32.load
              local.set 5
              local.get 3
              local.get 1
              i32.store offset=244
              local.get 3
              i32.const 1841484
              i32.store offset=240
              local.get 3
              local.get 3
              i32.const 240
              i32.add
              local.tee 8
              i32.store offset=256
              local.get 3
              local.get 3
              i32.const 276
              i32.add
              i32.store offset=248
              local.get 6
              local.get 8
              local.get 5
              call $fn_1858
              block  ;; label = @6
                local.get 8
                local.get 3
                i32.load offset=256
                local.tee 4
                i32.eq
                if (result i32)  ;; label = @7
                  i32.const 16
                else
                  local.get 4
                  i32.eqz
                  br_if 1 (;@6;)
                  i32.const 20
                end
                local.set 8
                local.get 4
                local.get 4
                i32.load
                local.get 8
                i32.add
                i32.load
                call_indirect (type 0)
              end
              local.get 1
              i32.load offset=4
              local.tee 4
              local.get 4
              i32.load
              i32.const 12
              i32.sub
              i32.load
              i32.add
              i32.load offset=4
              local.tee 4
              local.get 4
              i32.load offset=752
              i32.const 1
              i32.add
              i32.store offset=752
              local.get 4
              i32.load offset=320
              i32.const 12
              i32.sub
              i32.load
              local.get 4
              i32.const 320
              i32.add
              i32.add
              local.tee 4
              i32.const 84
              i32.add
              i32.const 1
              call $fn_408
              i32.const 1853300
              i32.store
              local.get 4
              local.get 4
              i32.load offset=300
              i32.const 1
              i32.add
              i32.store offset=300
              local.get 1
              i32.load offset=4
              local.tee 4
              local.get 4
              i32.load
              i32.const 12
              i32.sub
              i32.load
              i32.add
              i32.load offset=4
              local.get 6
              local.get 5
              call $fn_2828
              local.get 10
              i32.load offset=56
              local.set 5
            end
            local.get 7
            i32.const 1
            i32.add
            local.tee 7
            local.get 5
            i32.lt_u
            br_if 0 (;@4;)
          end
        end
        local.get 9
        i32.load
        i32.const 12
        i32.sub
        i32.load
        local.get 3
        local.get 1
        i32.load offset=24
        i32.store offset=112
        local.get 9
        i32.add
        i32.const 84103
        local.get 3
        i32.const 112
        i32.add
        call $fn_213
        local.get 9
        i32.load
        i32.const 12
        i32.sub
        i32.load
        local.get 3
        local.get 1
        i32.load offset=28
        i32.store offset=96
        local.get 9
        i32.add
        i32.const 100028
        local.get 3
        i32.const 96
        i32.add
        call $fn_213
        local.get 3
        i32.const 272
        i32.add
        local.get 9
        local.get 9
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        i32.const 35670
        call $fn_994
        local.get 9
        i32.load
        i32.const 12
        i32.sub
        i32.load
        local.set 4
        local.get 3
        local.get 10
        i32.load offset=44
        i32.load offset=56
        local.tee 6
        i32.load offset=8
        i32.store offset=264
        local.get 3
        local.get 3
        i32.load offset=272
        i32.const 8
        i32.add
        i32.store offset=260
        local.get 3
        local.get 17
        i32.store offset=256
        local.get 3
        local.get 10
        i32.store offset=248
        local.get 3
        local.get 0
        i32.store offset=244
        local.get 3
        i32.const 1841420
        i32.store offset=240
        local.get 3
        local.get 4
        local.get 9
        i32.add
        i32.store offset=252
        local.get 6
        i32.const 126303
        i32.const 126303
        i32.const 126303
        local.get 3
        i32.const 240
        i32.add
        call $fn_2824
        local.get 3
        i32.const 0
        i32.store offset=236
        block  ;; label = @3
          block  ;; label = @4
            local.get 10
            f32.load offset=136
            f32.const -inf (;=-inf;)
            f32.ne
            br_if 0 (;@4;)
            local.get 10
            f32.load offset=124
            f32.const -inf (;=-inf;)
            f32.ne
            br_if 0 (;@4;)
            local.get 10
            f32.load offset=128
            f32.const -inf (;=-inf;)
            f32.ne
            br_if 0 (;@4;)
            local.get 10
            f32.load offset=132
            f32.const -inf (;=-inf;)
            f32.eq
            br_if 1 (;@3;)
          end
          local.get 0
          local.get 17
          i32.const 0
          i32.const 2
          i32.const 23
          i32.const 39168
          i32.const 1
          i32.const 0
          local.get 3
          i32.const 236
          i32.add
          local.get 17
          i32.load
          i32.load offset=52
          call_indirect (type 15)
          i32.store offset=92
        end
        local.get 18
        i32.eqz
        if  ;; label = @3
          local.get 9
          i32.load
          i32.const 12
          i32.sub
          i32.load
          local.get 3
          local.get 1
          i32.load offset=24
          i32.store offset=80
          local.get 3
          local.get 3
          i32.load offset=236
          i32.store offset=84
          local.get 9
          i32.add
          i32.const 83820
          local.get 3
          i32.const 80
          i32.add
          call $fn_213
        end
        local.get 15
        i32.const 1
        i32.and
        if  ;; label = @3
          local.get 9
          i32.load
          i32.const 12
          i32.sub
          i32.load
          local.get 3
          i32.const 444
          i32.add
          local.get 3
          i32.load offset=252
          i32.const 35611
          call $fn_994
          local.get 3
          i32.load offset=444
          i32.const 8
          i32.add
          local.tee 7
          call $fn_218
          local.tee 4
          i32.const 2147483640
          i32.ge_u
          br_if 1 (;@2;)
          local.get 9
          i32.add
          block  ;; label = @4
            block  ;; label = @5
              local.get 4
              i32.const 11
              i32.ge_u
              if  ;; label = @6
                local.get 4
                i32.const 7
                i32.or
                local.tee 8
                i32.const 1
                i32.add
                call $allocate_or_abort_207
                local.set 5
                local.get 3
                local.get 8
                i32.const 2147483647
                i32.sub
                i32.store offset=216
                local.get 3
                local.get 5
                i32.store offset=208
                local.get 3
                local.get 4
                i32.store offset=212
                br 1 (;@5;)
              end
              local.get 3
              local.get 4
              i32.store8 offset=219
              local.get 3
              i32.const 208
              i32.add
              local.set 5
              local.get 4
              i32.eqz
              br_if 1 (;@4;)
            end
            local.get 4
            i32.eqz
            br_if 0 (;@4;)
            local.get 5
            local.get 7
            local.get 4
            memory.copy
          end
          local.get 4
          local.get 5
          i32.add
          i32.const 0
          i32.store8
          local.get 3
          i32.const 444
          i32.add
          call $fn_209
          drop
          local.get 3
          local.get 3
          i32.load offset=208
          local.get 3
          i32.const 208
          i32.add
          local.get 3
          i32.load8_s offset=219
          i32.const 0
          i32.lt_s
          select
          i32.store offset=64
          i32.const 83132
          local.get 3
          i32.const -64
          i32.sub
          call $fn_213
          local.get 3
          i32.load8_s offset=219
          i32.const 0
          i32.lt_s
          if  ;; label = @4
            local.get 3
            i32.load offset=216
            drop
            local.get 3
            i32.load offset=208
            call $free
          end
          local.get 3
          i32.load offset=404
          local.tee 4
          if  ;; label = @4
            local.get 3
            i32.load offset=400
            local.tee 7
            local.get 4
            i32.const 20
            i32.mul
            i32.add
            local.set 4
            loop  ;; label = @5
              local.get 7
              i32.load
              local.tee 6
              local.get 14
              i32.ge_u
              br_if 4 (;@1;)
              local.get 9
              i32.load
              i32.const 12
              i32.sub
              i32.load
              local.get 13
              local.get 6
              i32.const 3
              i32.shl
              i32.add
              i32.load offset=4
              local.set 6
              local.get 3
              local.get 7
              i32.load offset=12
              i32.store offset=52
              local.get 3
              local.get 6
              i32.const 8
              i32.add
              i32.store offset=48
              local.get 9
              i32.add
              i32.const 83759
              local.get 3
              i32.const 48
              i32.add
              call $fn_213
              local.get 7
              i32.const 20
              i32.add
              local.tee 7
              local.get 4
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 3
          i32.const 232
          i32.add
          local.tee 4
          i32.const 1853300
          i32.store
          block  ;; label = @4
            local.get 2
            i32.load8_u offset=24
            br_if 0 (;@4;)
            local.get 10
            i32.load8_u offset=144
            i32.const 1
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            i32.const 444
            i32.add
            i32.const 52575
            call $fn_236
            local.set 8
            local.get 3
            i64.const 0
            i64.store offset=212 align=4
            local.get 3
            i32.const 14
            i32.store8 offset=208
            local.get 3
            i32.const 220
            i32.add
            local.get 8
            call $fn_234
            local.set 6
            local.get 3
            i32.const 224
            i32.add
            local.tee 7
            i32.const 1853300
            i32.store
            local.get 3
            i32.const 228
            i32.add
            local.tee 5
            i32.const 1853300
            i32.store
            local.get 8
            call $fn_209
            drop
            local.get 2
            local.get 3
            i32.load offset=216
            i32.store offset=32
            local.get 2
            local.get 3
            i64.load offset=208 align=4
            i64.store offset=24 align=4
            local.get 2
            i32.load offset=36
            local.tee 8
            local.get 6
            i32.load
            local.tee 13
            i32.ne
            if  ;; label = @5
              local.get 2
              local.get 13
              i32.store offset=36
              local.get 6
              local.get 8
              i32.store
            end
            local.get 2
            i32.load offset=40
            local.tee 8
            local.get 7
            i32.load
            local.tee 13
            i32.ne
            if  ;; label = @5
              local.get 2
              local.get 13
              i32.store offset=40
              local.get 7
              local.get 8
              i32.store
            end
            local.get 2
            i32.load offset=44
            local.tee 8
            local.get 5
            i32.load
            local.tee 13
            i32.ne
            if  ;; label = @5
              local.get 2
              local.get 13
              i32.store offset=44
              local.get 5
              local.get 8
              i32.store
            end
            local.get 5
            call $fn_209
            drop
            local.get 7
            call $fn_209
            drop
            local.get 6
            call $fn_209
            drop
            local.get 2
            i32.const 1
            i32.store offset=48
            local.get 4
            i32.const 115252
            call $fn_382
          end
          block  ;; label = @4
            local.get 18
            i32.eqz
            if  ;; label = @5
              local.get 9
              i32.load
              i32.const 12
              i32.sub
              i32.load
              local.get 3
              local.get 4
              i32.load
              i32.const 8
              i32.add
              i32.store
              local.get 3
              local.get 3
              i32.load offset=272
              i32.const 8
              i32.add
              i32.store offset=4
              local.get 9
              i32.add
              i32.const 94126
              local.get 3
              call $fn_213
              br 1 (;@4;)
            end
            local.get 0
            i32.const 140
            i32.add
            local.tee 6
            local.get 17
            local.get 10
            i32.load offset=140
            call $fn_1855
            local.get 9
            local.get 9
            i32.load
            i32.const 12
            i32.sub
            i32.load
            i32.add
            i32.const 84647
            i32.const 84661
            local.get 18
            i32.const 2
            i32.eq
            select
            i32.const 0
            call $fn_213
            local.get 9
            i32.load
            i32.const 12
            i32.sub
            i32.load
            local.get 3
            local.get 4
            i32.load
            i32.const 8
            i32.add
            i32.store offset=32
            local.get 3
            local.get 3
            i32.load offset=272
            i32.const 8
            i32.add
            i32.store offset=36
            local.get 9
            i32.add
            i32.const 95074
            local.get 3
            i32.const 32
            i32.add
            call $fn_213
            local.get 3
            i32.load offset=236
            local.set 2
            local.get 3
            i32.const 208
            i32.add
            local.tee 0
            i32.const 1853300
            i32.store
            local.get 9
            local.get 9
            i32.load
            i32.const 12
            i32.sub
            i32.load
            i32.add
            local.get 0
            local.get 2
            i32.const 109206
            local.get 2
            select
            local.get 6
            call $fn_1859
            local.get 9
            i32.load
            i32.const 12
            i32.sub
            i32.load
            local.get 1
            i32.load offset=24
            local.set 1
            local.get 3
            local.get 0
            i32.load
            i32.const 8
            i32.add
            i32.store offset=20
            local.get 3
            local.get 1
            i32.store offset=16
            local.get 9
            i32.add
            i32.const 83820
            local.get 3
            i32.const 16
            i32.add
            call $fn_213
            local.get 0
            call $fn_209
            drop
          end
          local.get 4
          call $fn_209
          drop
        end
        local.get 3
        i32.const 272
        i32.add
        call $fn_209
        drop
        local.get 3
        i32.load8_u offset=408
        i32.const 1
        i32.and
        if  ;; label = @3
          local.get 3
          i32.load offset=400
          call $free_if_nonzero_208
        end
        local.get 3
        i32.const 440
        i32.add
        call $fn_209
        drop
        local.get 3
        i32.const 448
        i32.add
        global.set 0
        return
      end
      call $fn_225
    end
    unreachable)
  ;; Function 12812
  ;; Public source: (anonymous namespace)::MeshGP::Impl::setData(GrGLSLProgramDataManager const&, GrShaderCaps const&, GrGeometryProcessor const&) | src/gpu/ganesh/ops/DrawMeshOp.cpp | match: exact
  ;; Initial table slot: 7630
  (func $fn_12812 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i64)
    global.get 0
    i32.const -64
    i32.add
    local.tee 4
    global.set 0
    local.get 1
    local.get 2
    local.get 0
    i32.const 88
    i32.add
    local.get 3
    i32.const 84
    i32.add
    local.get 0
    i32.const 24
    i32.add
    call $fn_767
    local.get 3
    i32.load offset=140
    local.set 2
    local.get 0
    i32.load8_u offset=161
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 1
      local.get 0
      i32.load offset=140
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
    i32.load8_u offset=162
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 1
      local.get 0
      i32.load offset=144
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
    i32.load8_u offset=163
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 1
      local.get 0
      i32.load offset=148
      local.get 2
      i32.const 72
      i32.add
      local.get 1
      i32.load
      i32.load offset=76
      call_indirect (type 4)
    end
    local.get 0
    i32.load8_u offset=164
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 1
      local.get 0
      i32.load offset=152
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
    i32.load8_u offset=165
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 1
      local.get 0
      i32.load offset=156
      i32.const 7
      local.get 2
      i32.const 44
      i32.add
      local.get 1
      i32.load
      i32.load offset=20
      call_indirect (type 6)
    end
    local.get 0
    i32.load offset=92
    local.tee 2
    i32.const -1
    i32.ne
    if  ;; label = @1
      local.get 1
      local.get 2
      i32.const 1
      local.get 3
      i32.const 124
      i32.add
      local.get 1
      i32.load
      i32.load offset=68
      call_indirect (type 6)
    end
    local.get 3
    i32.load offset=48
    local.tee 2
    if  ;; label = @1
      local.get 2
      i32.load offset=12
      local.set 2
      local.get 0
      i64.load offset=128 align=4
      local.set 8
      local.get 3
      i32.load offset=44
      local.tee 5
      i32.load offset=32
      local.set 6
      local.get 4
      local.get 5
      i32.load offset=28
      local.tee 5
      i32.store offset=24
      local.get 4
      local.get 6
      local.get 5
      i32.sub
      i32.const 24
      i32.div_s
      i32.store offset=28
      local.get 4
      local.get 8
      i64.store offset=8
      local.get 4
      i64.const 0
      i64.store
      local.get 4
      local.get 8
      i64.store offset=56 align=4
      local.get 4
      i64.const 0
      i64.store offset=48 align=4
      local.get 4
      local.get 4
      i64.load offset=24 align=4
      i64.store offset=16
      local.get 1
      local.get 4
      i32.const 16
      i32.add
      local.get 4
      i32.const 8
      i32.add
      local.get 4
      local.get 2
      call $fn_3916
    end
    block  ;; label = @1
      local.get 3
      i32.load offset=56
      local.tee 5
      if  ;; label = @2
        i32.const 0
        local.set 2
        loop  ;; label = @3
          local.get 2
          i32.const 2
          i32.shl
          local.tee 6
          local.get 3
          i32.load offset=52
          i32.add
          i32.load
          local.tee 7
          if  ;; label = @4
            local.get 2
            i32.const 0
            i32.lt_s
            br_if 3 (;@1;)
            local.get 2
            local.get 0
            i32.load offset=80
            i32.ge_s
            br_if 3 (;@1;)
            local.get 0
            i32.load offset=76
            local.get 6
            i32.add
            i32.load
            local.set 5
            local.get 4
            local.get 1
            i32.store offset=28
            local.get 4
            i32.const 1841384
            i32.store offset=24
            local.get 4
            local.get 4
            i32.const 24
            i32.add
            local.tee 6
            i32.store offset=40
            local.get 7
            local.get 6
            local.get 5
            call $fn_1858
            block  ;; label = @5
              local.get 6
              local.get 4
              i32.load offset=40
              local.tee 5
              i32.eq
              if (result i32)  ;; label = @6
                i32.const 16
              else
                local.get 5
                i32.eqz
                br_if 1 (;@5;)
                i32.const 20
              end
              local.set 6
              local.get 5
              local.get 5
              i32.load
              local.get 6
              i32.add
              i32.load
              call_indirect (type 0)
            end
            local.get 3
            i32.load offset=56
            local.set 5
          end
          local.get 2
          i32.const 1
          i32.add
          local.tee 2
          local.get 5
          i32.lt_u
          br_if 0 (;@3;)
        end
      end
      local.get 4
      i32.const -64
      i32.sub
      global.set 0
      return
    end
    unreachable)
  ;; Function 12813
  ;; Public source: (anonymous namespace)::MeshGP::Impl::~Impl() | match: likely
  ;; Initial table slot: 7629
  (func $fn_12813 (type 0) (param i32)
    local.get 0
    call $fn_6331
    call $free)
  ;; Function 12814
  ;; Public source: std::__2::__function::__func<(anonymous namespace)::MeshGP::MeshGP(sk_sp<SkMeshSpecification>, sk_sp<GrColorSpaceXform>, SkMatrix const&, std::__2::optional<SkRGBA4f<(SkAlphaType)2>> const&, bool, sk_sp<SkData const>, SkSpan<std::__2::unique_ptr<GrFragmentProcessor, std::__2::default_delete<GrFragmentProcessor>>, 4294967295ul>)::'lambda'(GrTextureEffect const&), std::__2::allocator<(anonymous namespace)::MeshGP::MeshGP(sk_sp<SkMeshSpecification>, sk_sp<GrColorSpaceXform>, SkMatrix const&, std::__2::optional<SkRGBA4f<(SkAlphaType)2>> const&, bool, sk_sp<SkData const>, SkSpan<std::__2::unique_ptr<GrFragmentProcessor, std::__2::default_delete<GrFragmentProcessor>>, 4294967295ul>)::'lambda'(GrTextureEffect const&)>, void (GrTextureEffect const&)>::operator()(GrTextureEffect const&) | src/gpu/ganesh/ops/DrawMeshOp.cpp | match: exact
  ;; Initial table slot: 7627
  (func $fn_12814 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 160
    i32.sub
    local.tee 4
    global.set 0
    local.get 0
    i32.load offset=4
    local.set 0
    local.get 1
    i32.load offset=44
    local.set 3
    local.get 4
    local.get 1
    i32.load16_u offset=52
    i32.store16 offset=30
    local.get 4
    local.get 1
    v128.load offset=56 align=4
    v128.store offset=8 align=8
    local.get 4
    i32.const 32
    i32.add
    local.get 4
    i32.const 8
    i32.add
    local.get 3
    i32.const 16
    i32.add
    local.get 4
    i32.const 30
    i32.add
    call $fn_2832
    local.tee 8
    local.set 1
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=64
      local.tee 2
      local.get 0
      i32.load offset=68
      i32.const 1
      i32.shr_u
      i32.lt_s
      if  ;; label = @2
        local.get 0
        i32.load offset=60
        local.get 2
        i32.const 7
        i32.shl
        i32.add
        local.tee 2
        local.get 1
        v128.load align=8
        v128.store align=8
        local.get 2
        i32.const 16
        i32.add
        local.get 1
        i32.const 16
        i32.add
        call $fn_841
        drop
        local.get 2
        local.get 1
        i32.load8_u offset=122
        i32.store8 offset=122
        local.get 2
        local.get 1
        i32.load16_u offset=120
        i32.store16 offset=120
        br 1 (;@1;)
      end
      local.get 2
      i32.const 33554431
      i32.ge_u
      if  ;; label = @2
        call $fn_230
        local.get 0
        i32.load offset=64
        local.set 2
      end
      local.get 3
      i64.const 33554431
      i64.store offset=24
      local.get 3
      i32.const 128
      i32.store offset=16
      local.get 3
      i32.const 8
      i32.add
      local.get 3
      i32.const 16
      i32.add
      local.get 2
      i32.const 1
      i32.add
      f64.const 0x1.8p+0 (;=1.5;)
      call $fn_220
      local.get 3
      i32.load offset=8
      local.get 0
      i32.load offset=64
      i32.const 7
      i32.shl
      i32.add
      local.tee 2
      local.get 1
      v128.load align=8
      v128.store align=8
      local.get 2
      i32.const 16
      i32.add
      local.get 1
      i32.const 16
      i32.add
      call $fn_841
      drop
      local.get 2
      local.get 1
      i32.load8_u offset=122
      i32.store8 offset=122
      local.get 2
      local.get 1
      i32.load16_u offset=120
      i32.store16 offset=120
      local.get 3
      i64.load offset=8
      local.tee 9
      i32.wrap_i64
      local.set 6
      local.get 0
      i32.load offset=64
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        i32.const 0
        local.set 1
        loop  ;; label = @3
          local.get 6
          local.get 1
          i32.const 7
          i32.shl
          local.tee 7
          i32.add
          local.tee 2
          local.get 0
          i32.load offset=60
          local.get 7
          i32.add
          local.tee 5
          v128.load align=8
          v128.store align=8
          local.get 2
          i32.const 16
          i32.add
          local.get 5
          i32.const 16
          i32.add
          call $fn_841
          drop
          local.get 2
          local.get 5
          i32.load8_u offset=122
          i32.store8 offset=122
          local.get 2
          local.get 5
          i32.load16_u offset=120
          i32.store16 offset=120
          local.get 0
          i32.load offset=60
          local.get 7
          i32.add
          i32.const 16
          i32.add
          local.tee 2
          i32.load8_u offset=80
          i32.const 1
          i32.eq
          if  ;; label = @4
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
          local.get 1
          i32.const 1
          i32.add
          local.tee 1
          local.get 0
          i32.load offset=64
          i32.lt_s
          br_if 0 (;@3;)
        end
      end
      local.get 0
      i32.load8_u offset=68
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 0
        i32.load offset=60
        call $free_if_nonzero_208
      end
      local.get 0
      local.get 6
      i32.store offset=60
      local.get 0
      local.get 9
      i64.const 38
      i64.shr_u
      i32.wrap_i64
      i32.const 1
      i32.or
      i32.store offset=68
    end
    local.get 0
    local.get 0
    i32.load offset=64
    i32.const 1
    i32.add
    i32.store offset=64
    local.get 3
    i32.const 32
    i32.add
    global.set 0
    local.get 8
    i32.const 16
    i32.add
    local.tee 0
    i32.load8_u offset=80
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 0
      local.get 0
      i32.load
      i32.load
      call_indirect (type 1)
      drop
    end
    local.get 0
    i32.const 0
    i32.store8 offset=80
    local.get 4
    i32.const 160
    i32.add
    global.set 0)
  ;; Function 12815
  ;; Initial table slot: 7624
  (func $fn_12815 (type 2) (param i32 i32)
    local.get 1
    local.get 0
    i32.load offset=4
    i32.store offset=4
    local.get 1
    i32.const 1841324
    i32.store)
  ;; Function 12816
  ;; Initial table slot: 7623
  (func $fn_12816 (type 1) (param i32) (result i32)
    (local i32)
    i32.const 8
    call $allocate_or_abort_207
    local.tee 1
    local.get 0
    i32.load offset=4
    i32.store offset=4
    local.get 1
    i32.const 1841324
    i32.store
    local.get 1)
  ;; Function 12817
  ;; Public source: (anonymous namespace)::MeshGP::onTextureSampler(int) const | src/gpu/ganesh/ops/DrawMeshOp.cpp | match: exact
  ;; Initial table slot: 7621
  (func $fn_12817 (type 3) (param i32 i32) (result i32)
    block  ;; label = @1
      local.get 1
      i32.const 0
      i32.ge_s
      if  ;; label = @2
        local.get 1
        local.get 0
        i32.load offset=64
        i32.lt_s
        br_if 1 (;@1;)
      end
      unreachable
    end
    local.get 0
    i32.load offset=60
    local.get 1
    i32.const 7
    i32.shl
    i32.add)
  ;; Function 12818
  ;; Public source: portable::max_n_ints(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 623
  (func $fn_12818 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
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
      i32x4.max_s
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
  ;; Function 12819
  ;; Public source: (anonymous namespace)::MeshGP::makeProgramImpl(GrShaderCaps const&) const | src/gpu/ganesh/ops/DrawMeshOp.cpp | match: exact
  ;; Initial table slot: 7620
  (func $fn_12819 (type 3) (param i32 i32) (result i32)
    i32.const 176
    call $allocate_or_abort_207
    local.tee 0
    i32.const 0
    i32.const 176
    memory.fill
    local.get 0
    i64.const -1
    i64.store offset=140 align=4
    local.get 0
    i32.const 16
    i32.store offset=136
    local.get 0
    local.get 0
    i32.const 96
    i32.add
    i32.store offset=128
    local.get 0
    i32.const -1
    i32.store offset=92
    local.get 0
    i64.const -4294967292
    i64.store offset=84 align=4
    local.get 0
    local.get 0
    i32.const 68
    i32.add
    i32.store offset=76
    local.get 0
    i32.const 1841360
    i32.store
    local.get 0
    i32.const 1065353216
    i32.store offset=20
    local.get 0
    i64.const -1
    i64.store offset=148 align=4
    local.get 0
    i64.const 4294967295
    i64.store offset=156 align=4
    local.get 0
    i32.const 0
    i32.store offset=163 align=1
    local.get 0)
  ;; Function 12820
  ;; Public source: (anonymous namespace)::MeshGP::addToKey(GrShaderCaps const&, skgpu::KeyBuilder*) const | src/gpu/ganesh/ops/DrawMeshOp.cpp | match: exact
  ;; Initial table slot: 7619
  (func $fn_12820 (type 4) (param i32 i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    i32.load offset=44
    i32.load offset=64
    local.set 4
    local.get 3
    i32.const 21
    i32.store offset=44
    local.get 3
    i32.const 55391
    i32.store offset=40
    local.get 2
    i32.load
    i32.load offset=8
    local.set 5
    local.get 3
    local.get 3
    i64.load offset=40 align=4
    i64.store offset=32
    local.get 2
    i32.const 32
    local.get 4
    local.get 3
    i32.const 32
    i32.add
    local.get 5
    call_indirect (type 6)
    local.get 0
    i32.const 84
    i32.add
    local.set 5
    local.get 0
    i32.load offset=120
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
          i32.store offset=120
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
          i32.store offset=120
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
        i32.store offset=120
      end
      i32.const 3
      i32.const 2
      local.get 4
      i32.const 8
      i32.and
      select
    end
    local.set 4
    local.get 3
    i32.const 15
    i32.store offset=44
    local.get 3
    i32.const 25204
    i32.store offset=40
    local.get 2
    i32.load
    i32.load offset=8
    local.set 5
    local.get 3
    local.get 3
    i64.load offset=40 align=4
    i64.store offset=24
    local.get 2
    i32.const 32
    local.get 4
    local.get 3
    i32.const 24
    i32.add
    local.get 5
    call_indirect (type 6)
    local.get 0
    i32.load offset=44
    i32.load offset=76
    if  ;; label = @1
      local.get 0
      i32.load offset=140
      call $fn_2205
      local.set 4
      local.get 3
      i32.const 20
      i32.store offset=44
      local.get 3
      i32.const 25220
      i32.store offset=40
      local.get 2
      i32.load
      i32.load offset=8
      local.set 5
      local.get 3
      local.get 3
      i64.load offset=40 align=4
      i64.store offset=16
      local.get 2
      i32.const 32
      local.get 4
      local.get 3
      i32.const 16
      i32.add
      local.get 5
      call_indirect (type 6)
    end
    local.get 0
    i32.load offset=56
    local.tee 4
    if  ;; label = @1
      local.get 0
      i32.load offset=52
      local.tee 0
      local.get 4
      i32.const 2
      i32.shl
      i32.add
      local.set 4
      loop  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load
          local.tee 5
          if  ;; label = @4
            local.get 5
            local.get 1
            local.get 2
            call $fn_3779
            br 1 (;@3;)
          end
          local.get 3
          i32.const 11
          i32.store offset=44
          local.get 3
          i32.const 31386
          i32.store offset=40
          local.get 2
          i32.load
          i32.load offset=8
          local.set 5
          local.get 3
          local.get 3
          i64.load offset=40 align=4
          i64.store offset=8
          local.get 2
          i32.const 1
          i32.const 0
          local.get 3
          i32.const 8
          i32.add
          local.get 5
          call_indirect (type 6)
        end
        local.get 0
        i32.const 4
        i32.add
        local.tee 0
        local.get 4
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 3
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 12821
  ;; Initial table slot: 7618
  (func $fn_12821 (type 1) (param i32) (result i32)
    i32.const 74908)
  ;; Function 12822
  ;; Initial table slot: 7617
  (func $fn_12822 (type 0) (param i32)
    local.get 0
    call $fn_6332
    call $fn_676)
  ;; Function 12823
  ;; Public source: std::__2::__function::__func<(anonymous namespace)::MeshOp::onExecute(GrOpFlushState*, SkRect const&)::$_0, std::__2::allocator<(anonymous namespace)::MeshOp::onExecute(GrOpFlushState*, SkRect const&)::$_0>, void (GrTextureEffect const&)>::operator()(GrTextureEffect const&) | src/gpu/ganesh/ops/DrawMeshOp.cpp | match: likely
  ;; Initial table slot: 7615
  (func $fn_12823 (type 2) (param i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    i32.load offset=4
    local.get 2
    local.get 1
    i32.load offset=44
    i32.store offset=12
    local.get 2
    i32.const 12
    i32.add
    call $fn_403
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 12824
  ;; Public source: std::__2::__function::__func<(anonymous namespace)::MeshOp::onExecute(GrOpFlushState*, SkRect const&)::$_0, std::__2::allocator<(anonymous namespace)::MeshOp::onExecute(GrOpFlushState*, SkRect const&)::$_0>, void (GrTextureEffect const&)>::__clone(std::__2::__function::__base<void (GrTextureEffect const&)>*) const | src/gpu/ganesh/ops/DrawMeshOp.cpp | match: exact
  ;; Initial table slot: 7612
  (func $fn_12824 (type 2) (param i32 i32)
    local.get 1
    local.get 0
    i32.load offset=4
    i32.store offset=4
    local.get 1
    i32.const 1841256
    i32.store)
  ;; Function 12825
  ;; Public source: std::__2::__function::__func<(anonymous namespace)::MeshOp::onExecute(GrOpFlushState*, SkRect const&)::$_0, std::__2::allocator<(anonymous namespace)::MeshOp::onExecute(GrOpFlushState*, SkRect const&)::$_0>, void (GrTextureEffect const&)>::__clone() const | src/gpu/ganesh/ops/DrawMeshOp.cpp | match: exact
  ;; Initial table slot: 7611
  (func $fn_12825 (type 1) (param i32) (result i32)
    (local i32)
    i32.const 8
    call $allocate_or_abort_207
    local.tee 1
    local.get 0
    i32.load offset=4
    i32.store offset=4
    local.get 1
    i32.const 1841256
    i32.store
    local.get 1)
  ;; Function 12826
  ;; Public source: std::__2::__function::__func<(anonymous namespace)::MeshOp::visitProxies(std::__2::function<void (GrSurfaceProxy*, skgpu::Mipmapped)> const&) const::'lambda'(GrTextureEffect const&), std::__2::allocator<(anonymous namespace)::MeshOp::visitProxies(std::__2::function<void (GrSurfaceProxy*, skgpu::Mipmapped)> const&) const::'lambda'(GrTextureEffect const&)>, void (GrTextureEffect const&)>::operator()(GrTextureEffect const&) | src/gpu/ganesh/ops/DrawMeshOp.cpp | match: likely
  ;; Initial table slot: 7609
  (func $fn_12826 (type 2) (param i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    i32.load offset=4
    local.get 1
    i32.load offset=44
    local.set 3
    local.get 1
    i32.const 44
    i32.add
    call $fn_1425
    local.set 1
    local.get 2
    local.get 3
    i32.store offset=12
    local.get 2
    local.get 1
    i32.store8 offset=11
    i32.load offset=16
    local.tee 0
    i32.eqz
    if  ;; label = @1
      call $fn_237
      unreachable
    end
    local.get 0
    local.get 2
    i32.const 12
    i32.add
    local.get 2
    i32.const 11
    i32.add
    local.get 0
    i32.load
    i32.load offset=24
    call_indirect (type 4)
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 12827
  ;; Public source: portable::max_4_floats(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 622
  (func $fn_12827 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load offset=64
    local.get 12
    v128.load
    f32x4.pmax
    v128.store
    local.get 12
    local.get 12
    v128.load offset=80
    local.get 12
    v128.load offset=16
    f32x4.pmax
    v128.store offset=16
    local.get 12
    local.get 12
    v128.load offset=96
    local.get 12
    v128.load offset=32
    f32x4.pmax
    v128.store offset=32
    local.get 12
    local.get 12
    v128.load offset=112
    local.get 12
    v128.load offset=48
    f32x4.pmax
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
  ;; Function 12828
  ;; Public source: std::__2::__function::__func<(anonymous namespace)::MeshOp::visitProxies(std::__2::function<void (GrSurfaceProxy*, skgpu::Mipmapped)> const&) const::'lambda'(GrTextureEffect const&), std::__2::allocator<(anonymous namespace)::MeshOp::visitProxies(std::__2::function<void (GrSurfaceProxy*, skgpu::Mipmapped)> const&) const::'lambda'(GrTextureEffect const&)>, void (GrTextureEffect const&)>::__clone(std::__2::__function::__base<void (GrTextureEffect const&)>*) const | src/gpu/ganesh/ops/DrawMeshOp.cpp | match: likely
  ;; Initial table slot: 7606
  (func $fn_12828 (type 2) (param i32 i32)
    local.get 1
    local.get 0
    i32.load offset=4
    i32.store offset=4
    local.get 1
    i32.const 1841220
    i32.store)
  ;; Function 12829
  ;; Public source: std::__2::__function::__func<(anonymous namespace)::MeshOp::visitProxies(std::__2::function<void (GrSurfaceProxy*, skgpu::Mipmapped)> const&) const::'lambda'(GrTextureEffect const&), std::__2::allocator<(anonymous namespace)::MeshOp::visitProxies(std::__2::function<void (GrSurfaceProxy*, skgpu::Mipmapped)> const&) const::'lambda'(GrTextureEffect const&)>, void (GrTextureEffect const&)>::__clone() const | src/gpu/ganesh/ops/DrawMeshOp.cpp | match: likely
  ;; Initial table slot: 7605
  (func $fn_12829 (type 1) (param i32) (result i32)
    (local i32)
    i32.const 8
    call $allocate_or_abort_207
    local.tee 1
    local.get 0
    i32.load offset=4
    i32.store offset=4
    local.get 1
    i32.const 1841220
    i32.store
    local.get 1)
  ;; Function 12830
  ;; Initial table slot: 7603
  (func $fn_12830 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 f32 f32 v128)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=100
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=44
      i32.load offset=60
      local.set 7
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              i32.load offset=96
              local.tee 2
              i32.load
              br_if 0 (;@5;)
              local.get 2
              i32.load offset=4
              local.tee 3
              local.get 3
              i32.load
              i32.load offset=12
              call_indirect (type 1)
              i32.eqz
              br_if 0 (;@5;)
              local.get 2
              i32.load offset=4
              local.tee 3
              i32.eqz
              br_if 0 (;@5;)
              local.get 3
              i32.load offset=12
              local.tee 3
              br_if 1 (;@4;)
              local.get 2
              i32.load offset=20
              local.set 4
            end
            local.get 5
            local.get 4
            i32.store offset=24
            i32.const 0
            local.set 4
            local.get 5
            i32.const 0
            i32.store offset=28
            local.get 5
            local.get 1
            local.get 7
            local.get 0
            i32.load offset=172
            local.get 5
            i32.const 28
            i32.add
            local.get 5
            i32.const 24
            i32.add
            local.get 1
            i32.load
            i32.load offset=12
            call_indirect (type 10)
            i32.store offset=20
            local.get 5
            i32.load offset=20
            i32.eqz
            if  ;; label = @5
              i32.const 116476
              i32.const 0
              call $fn_231
              br 3 (;@2;)
            end
            local.get 0
            i32.const 128
            i32.add
            i32.const 908676
            call $fn_590
            local.get 0
            i32.load offset=100
            local.tee 3
            i32.eqz
            br_if 1 (;@3;)
            local.get 0
            i32.load offset=96
            local.tee 4
            local.get 3
            i32.const 44
            i32.mul
            i32.add
            local.set 9
            if  ;; label = @5
              loop  ;; label = @6
                local.get 0
                i32.load offset=44
                local.set 8
                block  ;; label = @7
                  local.get 4
                  i32.load
                  local.tee 2
                  if  ;; label = @8
                    local.get 2
                    i32.load offset=40
                    local.tee 11
                    i32.const 0
                    i32.le_s
                    br_if 1 (;@7;)
                    local.get 4
                    i32.const 4
                    i32.add
                    local.set 7
                    i32.const 0
                    local.set 2
                    loop  ;; label = @9
                      local.get 2
                      i32.const 3
                      i32.shl
                      local.tee 10
                      local.get 4
                      i32.load
                      i32.load offset=8
                      i32.add
                      i64.load align=4
                      local.set 21
                      local.get 4
                      i32.load offset=40
                      local.tee 6
                      i32.const 192
                      i32.and
                      i32.const 128
                      i32.eq
                      if  ;; label = @10
                        local.get 4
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
                        i32.store offset=40
                      end
                      block  ;; label = @10
                        local.get 6
                        i32.const 8
                        i32.and
                        if  ;; label = @11
                          local.get 5
                          local.get 21
                          i64.store offset=8
                          local.get 5
                          local.get 21
                          i64.store offset=40
                          local.get 5
                          i32.const 32
                          i32.add
                          local.get 7
                          local.get 5
                          i32.const 8
                          i32.add
                          call $fn_377
                          br 1 (;@10;)
                        end
                        local.get 5
                        local.get 4
                        f32.load offset=12
                        local.get 4
                        f32.load offset=4
                        local.get 21
                        i32.wrap_i64
                        f32.reinterpret_i32
                        local.tee 22
                        f32.mul
                        local.get 4
                        f32.load offset=8
                        local.get 21
                        i64.const 32
                        i64.shr_u
                        i32.wrap_i64
                        f32.reinterpret_i32
                        local.tee 23
                        f32.mul
                        f32.add
                        f32.add
                        f32.store offset=32
                        local.get 5
                        local.get 4
                        f32.load offset=24
                        local.get 4
                        f32.load offset=16
                        local.get 22
                        f32.mul
                        local.get 4
                        f32.load offset=20
                        local.get 23
                        f32.mul
                        f32.add
                        f32.add
                        f32.store offset=36
                      end
                      local.get 5
                      local.get 5
                      i32.load offset=20
                      local.tee 6
                      i32.const 8
                      i32.add
                      local.tee 3
                      i32.store offset=20
                      local.get 6
                      local.get 5
                      i64.load offset=32
                      i64.store align=1
                      local.get 8
                      i32.load offset=76
                      if  ;; label = @10
                        local.get 4
                        i32.load
                        i32.load offset=20
                        local.set 12
                        local.get 5
                        local.get 6
                        i32.const 12
                        i32.add
                        local.tee 3
                        i32.store offset=20
                        local.get 6
                        local.get 12
                        local.get 2
                        i32.const 2
                        i32.shl
                        i32.add
                        i32.load
                        i32.store offset=8 align=1
                      end
                      local.get 4
                      i32.load
                      i32.load offset=16
                      local.tee 6
                      if  ;; label = @10
                        local.get 5
                        local.get 3
                        i32.const 8
                        i32.add
                        i32.store offset=20
                        local.get 3
                        local.get 6
                        local.get 10
                        i32.add
                        i64.load align=4
                        i64.store align=1
                      end
                      local.get 2
                      i32.const 1
                      i32.add
                      local.tee 2
                      local.get 11
                      i32.ne
                      br_if 0 (;@9;)
                    end
                    br 1 (;@7;)
                  end
                  local.get 4
                  i32.load offset=4
                  local.tee 2
                  local.get 2
                  i32.load
                  i32.load offset=8
                  call_indirect (type 1)
                  local.tee 3
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 4
                  i32.load offset=20
                  local.set 7
                  local.get 5
                  local.get 5
                  i32.load offset=20
                  local.tee 6
                  local.get 4
                  i32.load offset=12
                  local.get 8
                  i32.load offset=60
                  i32.mul
                  local.tee 2
                  i32.add
                  i32.store offset=20
                  local.get 2
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 6
                  local.get 3
                  local.get 7
                  i32.add
                  local.get 2
                  memory.copy
                end
                local.get 4
                i32.const 44
                i32.add
                local.tee 4
                local.get 9
                i32.ne
                br_if 0 (;@6;)
                br 3 (;@3;)
              end
              unreachable
            end
            loop  ;; label = @5
              local.get 0
              i32.load offset=44
              local.set 7
              block  ;; label = @6
                local.get 4
                i32.load
                local.tee 2
                if  ;; label = @7
                  local.get 2
                  i32.load offset=40
                  local.tee 8
                  i32.const 0
                  i32.le_s
                  br_if 1 (;@6;)
                  i32.const 0
                  local.set 6
                  local.get 5
                  i32.load offset=20
                  local.set 2
                  loop  ;; label = @8
                    local.get 6
                    i32.const 3
                    i32.shl
                    local.tee 11
                    local.get 4
                    i32.load
                    i32.load offset=8
                    i32.add
                    i64.load align=4
                    local.set 21
                    local.get 5
                    local.get 2
                    i32.const 8
                    i32.add
                    local.tee 3
                    i32.store offset=20
                    local.get 2
                    local.get 21
                    i64.store align=1
                    local.get 7
                    i32.load offset=76
                    if  ;; label = @9
                      local.get 4
                      i32.load
                      i32.load offset=20
                      local.set 10
                      local.get 5
                      local.get 2
                      i32.const 12
                      i32.add
                      local.tee 3
                      i32.store offset=20
                      local.get 2
                      local.get 10
                      local.get 6
                      i32.const 2
                      i32.shl
                      i32.add
                      i32.load
                      i32.store offset=8 align=1
                    end
                    block  ;; label = @9
                      local.get 4
                      i32.load
                      i32.load offset=16
                      local.tee 10
                      i32.eqz
                      if  ;; label = @10
                        local.get 3
                        local.set 2
                        br 1 (;@9;)
                      end
                      local.get 5
                      local.get 3
                      i32.const 8
                      i32.add
                      local.tee 2
                      i32.store offset=20
                      local.get 3
                      local.get 10
                      local.get 11
                      i32.add
                      i64.load align=4
                      i64.store align=1
                    end
                    local.get 6
                    i32.const 1
                    i32.add
                    local.tee 6
                    local.get 8
                    i32.ne
                    br_if 0 (;@8;)
                  end
                  br 1 (;@6;)
                end
                local.get 4
                i32.load offset=4
                local.tee 2
                local.get 2
                i32.load
                i32.load offset=8
                call_indirect (type 1)
                local.tee 3
                i32.eqz
                br_if 0 (;@6;)
                local.get 4
                i32.load offset=20
                local.set 6
                local.get 5
                local.get 5
                i32.load offset=20
                local.tee 8
                local.get 4
                i32.load offset=12
                local.get 7
                i32.load offset=60
                i32.mul
                local.tee 2
                i32.add
                i32.store offset=20
                local.get 2
                i32.eqz
                br_if 0 (;@6;)
                local.get 8
                local.get 3
                local.get 6
                i32.add
                local.get 2
                memory.copy
              end
              local.get 4
              i32.const 44
              i32.add
              local.tee 4
              local.get 9
              i32.ne
              br_if 0 (;@5;)
            end
            br 1 (;@3;)
          end
          local.get 3
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
          local.get 2
          i32.load offset=20
          local.set 2
          local.get 5
          local.get 3
          i32.const 140
          i32.add
          i32.store offset=28
          local.get 5
          local.get 2
          local.get 0
          i32.load offset=44
          i32.load offset=60
          i32.div_u
          i32.store offset=24
        end
        i32.const 0
        local.set 6
        local.get 5
        i32.const 0
        i32.store offset=40
        local.get 5
        i32.const 0
        i32.store offset=32
        local.get 0
        i32.load offset=100
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        i32.const 0
        local.set 4
        block  ;; label = @3
          local.get 0
          i32.load offset=96
          local.tee 2
          i32.load
          br_if 0 (;@3;)
          block  ;; label = @4
            local.get 2
            i32.load offset=8
            local.tee 3
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            local.get 3
            i32.load
            i32.load offset=12
            call_indirect (type 1)
            i32.eqz
            br_if 1 (;@3;)
            local.get 2
            i32.load offset=8
            local.tee 3
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            i32.load offset=12
            local.tee 4
            if  ;; label = @5
              local.get 4
              i32.const 1
              i32.atomic.rmw.add offset=4
              drop
            end
            local.get 2
            i32.load offset=24
            local.set 6
          end
        end
        local.get 5
        i32.load offset=40
        local.set 2
        local.get 5
        local.get 4
        i32.const 140
        i32.add
        i32.const 0
        local.get 4
        select
        i32.store offset=40
        local.get 2
        if  ;; label = @3
          local.get 2
          local.get 2
          i32.load
          i32.load offset=12
          call_indirect (type 0)
        end
        local.get 5
        local.get 6
        i32.store offset=32
        local.get 5
        i32.load offset=40
        local.set 2
        block (result i32)  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              i32.load offset=176
              local.tee 3
              if  ;; label = @6
                local.get 2
                br_if 1 (;@5;)
                local.get 1
                local.get 3
                local.get 5
                i32.const 40
                i32.add
                local.get 5
                i32.const 32
                i32.add
                local.get 1
                i32.load
                i32.load offset=16
                call_indirect (type 8)
                local.tee 9
                i32.eqz
                if  ;; label = @7
                  i32.const 116524
                  i32.const 0
                  call $fn_231
                  i32.const 0
                  br 4 (;@3;)
                end
                local.get 0
                i32.load offset=100
                i32.const 0
                i32.le_s
                br_if 5 (;@1;)
                block  ;; label = @7
                  local.get 0
                  i32.load offset=96
                  local.tee 2
                  i32.load
                  local.tee 3
                  if  ;; label = @8
                    local.get 3
                    i32.load offset=12
                    local.set 6
                    br 1 (;@7;)
                  end
                  i32.const 0
                  local.set 6
                  local.get 2
                  i32.load offset=8
                  local.tee 3
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 3
                  local.get 3
                  i32.load
                  i32.load offset=8
                  call_indirect (type 1)
                  local.tee 3
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 3
                  local.get 2
                  i32.load offset=24
                  i32.add
                  local.set 6
                end
                local.get 0
                i32.load offset=100
                local.tee 11
                i32.const 0
                i32.le_s
                br_if 5 (;@1;)
                local.get 0
                i32.load offset=96
                local.tee 2
                i32.load
                local.tee 3
                i32.const 44
                i32.add
                local.get 2
                i32.const 16
                i32.add
                local.get 3
                select
                i32.load
                local.tee 2
                if  ;; label = @7
                  local.get 2
                  i32.const 1
                  i32.shl
                  local.tee 2
                  if  ;; label = @8
                    local.get 9
                    local.get 6
                    local.get 2
                    memory.copy
                  end
                  local.get 0
                  i32.load offset=100
                  local.tee 11
                  i32.const 0
                  i32.le_s
                  br_if 6 (;@1;)
                end
                local.get 11
                i32.const 1
                i32.eq
                br_if 2 (;@4;)
                local.get 0
                i32.load offset=96
                local.tee 15
                i32.load
                local.tee 2
                i32.const 44
                i32.add
                local.get 15
                i32.const 16
                i32.add
                local.get 2
                select
                i32.load
                local.set 4
                local.get 2
                i32.const 40
                i32.add
                local.get 15
                i32.const 12
                i32.add
                local.get 2
                select
                i32.load
                local.set 6
                local.get 9
                i32.const 6
                i32.add
                local.set 17
                local.get 9
                i32.const 4
                i32.add
                local.set 18
                local.get 9
                i32.const 2
                i32.add
                local.set 19
                i32.const 1
                local.set 12
                loop  ;; label = @7
                  local.get 11
                  local.get 12
                  i32.le_s
                  br_if 6 (;@1;)
                  block (result i32)  ;; label = @8
                    block  ;; label = @9
                      local.get 15
                      local.get 12
                      i32.const 44
                      i32.mul
                      local.tee 8
                      i32.add
                      i32.load
                      local.tee 3
                      i32.eqz
                      if  ;; label = @10
                        i32.const 0
                        local.set 2
                        loop  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 0
                              i32.load offset=96
                              local.tee 15
                              local.get 8
                              i32.add
                              local.tee 7
                              i32.load
                              local.tee 3
                              i32.eqz
                              if  ;; label = @14
                                local.get 2
                                local.get 7
                                i32.load offset=16
                                i32.lt_s
                                br_if 1 (;@13;)
                                local.get 7
                                i32.const 12
                                i32.add
                                br 6 (;@8;)
                              end
                              local.get 2
                              local.get 3
                              i32.load offset=44
                              i32.ge_s
                              br_if 4 (;@9;)
                              local.get 3
                              i32.load offset=12
                              local.set 3
                              br 1 (;@12;)
                            end
                            local.get 7
                            i32.load offset=8
                            local.tee 3
                            local.get 3
                            i32.load
                            i32.load offset=8
                            call_indirect (type 1)
                            local.get 7
                            i32.load offset=24
                            i32.add
                            local.set 3
                            local.get 0
                            i32.load offset=100
                            local.set 11
                          end
                          local.get 9
                          local.get 4
                          i32.const 1
                          i32.shl
                          i32.add
                          local.get 3
                          local.get 2
                          i32.const 1
                          i32.shl
                          i32.add
                          i32.load16_u
                          local.get 6
                          i32.add
                          i32.store16
                          local.get 2
                          i32.const 1
                          i32.add
                          local.set 2
                          local.get 4
                          i32.const 1
                          i32.add
                          local.set 4
                          local.get 11
                          local.get 12
                          i32.gt_s
                          br_if 0 (;@11;)
                        end
                        br 9 (;@1;)
                      end
                      local.get 3
                      i32.load offset=44
                      local.tee 10
                      i32.const 0
                      i32.le_s
                      br_if 0 (;@9;)
                      local.get 3
                      i32.load offset=12
                      local.set 8
                      i32.const 0
                      local.set 13
                      block  ;; label = @10
                        local.get 10
                        i32.const 8
                        i32.lt_u
                        if  ;; label = @11
                          i32.const 0
                          local.set 7
                          br 1 (;@10;)
                        end
                        local.get 4
                        i32.const 1
                        i32.shl
                        local.get 9
                        i32.add
                        local.tee 14
                        local.get 8
                        i32.sub
                        i32.const 16
                        i32.lt_u
                        if  ;; label = @11
                          i32.const 0
                          local.set 7
                          br 1 (;@10;)
                        end
                        local.get 4
                        local.get 10
                        i32.const 2147483640
                        i32.and
                        local.tee 7
                        i32.add
                        local.set 4
                        local.get 6
                        i16x8.splat
                        local.set 24
                        i32.const 0
                        local.set 2
                        loop  ;; label = @11
                          local.get 14
                          local.get 2
                          i32.const 1
                          i32.shl
                          local.tee 16
                          i32.add
                          local.get 8
                          local.get 16
                          i32.add
                          v128.load align=2
                          local.get 24
                          i16x8.add
                          v128.store align=2
                          local.get 2
                          i32.const 8
                          i32.add
                          local.tee 2
                          local.get 7
                          i32.ne
                          br_if 0 (;@11;)
                        end
                        local.get 7
                        local.get 10
                        i32.eq
                        br_if 1 (;@9;)
                      end
                      local.get 7
                      local.set 2
                      local.get 10
                      i32.const 3
                      i32.and
                      local.tee 14
                      if  ;; label = @10
                        loop  ;; label = @11
                          local.get 9
                          local.get 4
                          i32.const 1
                          i32.shl
                          i32.add
                          local.get 8
                          local.get 2
                          i32.const 1
                          i32.shl
                          i32.add
                          i32.load16_u
                          local.get 6
                          i32.add
                          i32.store16
                          local.get 2
                          i32.const 1
                          i32.add
                          local.set 2
                          local.get 4
                          i32.const 1
                          i32.add
                          local.set 4
                          local.get 13
                          i32.const 1
                          i32.add
                          local.tee 13
                          local.get 14
                          i32.ne
                          br_if 0 (;@11;)
                        end
                      end
                      local.get 7
                      local.get 10
                      i32.sub
                      i32.const -4
                      i32.gt_u
                      br_if 0 (;@9;)
                      local.get 8
                      i32.const 6
                      i32.add
                      local.set 14
                      local.get 8
                      i32.const 4
                      i32.add
                      local.set 16
                      local.get 8
                      i32.const 2
                      i32.add
                      local.set 20
                      loop  ;; label = @10
                        local.get 9
                        local.get 4
                        i32.const 1
                        i32.shl
                        local.tee 7
                        i32.add
                        local.get 8
                        local.get 2
                        i32.const 1
                        i32.shl
                        local.tee 13
                        i32.add
                        i32.load16_u
                        local.get 6
                        i32.add
                        i32.store16
                        local.get 7
                        local.get 19
                        i32.add
                        local.get 13
                        local.get 20
                        i32.add
                        i32.load16_u
                        local.get 6
                        i32.add
                        i32.store16
                        local.get 7
                        local.get 18
                        i32.add
                        local.get 13
                        local.get 16
                        i32.add
                        i32.load16_u
                        local.get 6
                        i32.add
                        i32.store16
                        local.get 7
                        local.get 17
                        i32.add
                        local.get 13
                        local.get 14
                        i32.add
                        i32.load16_u
                        local.get 6
                        i32.add
                        i32.store16
                        local.get 4
                        i32.const 4
                        i32.add
                        local.set 4
                        local.get 2
                        i32.const 4
                        i32.add
                        local.tee 2
                        local.get 10
                        i32.ne
                        br_if 0 (;@10;)
                      end
                    end
                    local.get 3
                    i32.const 40
                    i32.add
                  end
                  i32.load
                  local.get 6
                  i32.add
                  local.set 6
                  local.get 12
                  i32.const 1
                  i32.add
                  local.tee 12
                  local.get 11
                  i32.lt_s
                  br_if 0 (;@7;)
                end
                br 2 (;@4;)
              end
              local.get 2
              i32.eqz
              br_if 1 (;@4;)
            end
            local.get 5
            local.get 6
            i32.const 1
            i32.shr_u
            i32.store offset=32
          end
          local.get 1
          local.get 1
          i32.load
          i32.load offset=116
          call_indirect (type 1)
          local.tee 2
          i32.const 45
          i32.const 4
          call $fn_261
          local.set 1
          local.get 2
          i32.load offset=4
          local.set 3
          local.get 2
          local.get 1
          i32.const 40
          i32.add
          i32.store offset=4
          local.get 2
          i32.const 7383
          local.get 1
          local.get 3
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
          i32.store offset=180
          block  ;; label = @4
            local.get 5
            i32.load offset=40
            local.tee 2
            if  ;; label = @5
              local.get 5
              i32.const 0
              i32.store offset=40
              local.get 0
              i32.load offset=176
              local.set 3
              local.get 0
              i32.load16_u offset=172
              local.set 7
              local.get 5
              i32.load offset=28
              local.set 4
              local.get 5
              i32.const 0
              i32.store offset=28
              local.get 1
              i32.load
              local.set 0
              local.get 5
              i32.load offset=32
              local.set 6
              local.get 5
              i32.load offset=24
              local.set 9
              local.get 1
              local.get 2
              i32.store
              i32.const 0
              local.set 2
              local.get 0
              if  ;; label = @6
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
              local.get 4
              i32.store offset=28
              local.get 1
              i32.const 0
              i32.store8 offset=24
              local.get 1
              local.get 7
              i32.const 1
              i32.sub
              i32.store16 offset=22
              local.get 1
              i32.const 0
              i32.store16 offset=20
              local.get 1
              local.get 6
              i32.store offset=16
              local.get 1
              i32.const 0
              i32.store offset=8
              local.get 1
              local.get 3
              i32.store offset=4
              local.get 2
              if  ;; label = @6
                local.get 2
                local.get 2
                i32.load
                i32.load offset=12
                call_indirect (type 0)
              end
              local.get 1
              local.get 9
              i32.store offset=36
              br 1 (;@4;)
            end
            local.get 5
            i32.load offset=28
            local.set 3
            local.get 5
            i32.const 0
            i32.store offset=28
            local.get 1
            i32.load
            local.set 2
            local.get 0
            i32.load offset=172
            local.set 7
            local.get 5
            i32.load offset=24
            local.set 4
            local.get 1
            i32.const 0
            i32.store
            block  ;; label = @5
              local.get 2
              i32.eqz
              if  ;; label = @6
                local.get 1
                local.get 3
                i32.store offset=28
                br 1 (;@5;)
              end
              local.get 2
              local.get 2
              i32.load
              i32.load offset=12
              call_indirect (type 0)
              local.get 1
              i32.load offset=28
              local.set 0
              local.get 1
              local.get 3
              i32.store offset=28
              local.get 0
              i32.eqz
              br_if 0 (;@5;)
              local.get 0
              local.get 0
              i32.load
              i32.load offset=12
              call_indirect (type 0)
            end
            local.get 1
            local.get 4
            i32.store offset=36
            local.get 1
            local.get 7
            i32.store offset=32
          end
          i32.const 1
        end
        local.set 4
        local.get 5
        i32.load offset=40
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        local.get 0
        i32.load
        i32.load offset=12
        call_indirect (type 0)
      end
      local.get 5
      i32.load offset=28
      local.tee 0
      if  ;; label = @2
        local.get 0
        local.get 0
        i32.load
        i32.load offset=12
        call_indirect (type 0)
      end
      local.get 5
      i32.const 48
      i32.add
      global.set 0
      local.get 4
      return
    end
    unreachable)
  ;; Function 12831
  ;; Initial table slot: 7602
  (func $fn_12831 (type 21) (param i32 i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 v128 v128)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 13
    global.set 0
    local.get 13
    i32.const 0
    i32.store8
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load8_u offset=48
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=44
        i32.load offset=76
        i32.eqz
        br_if 0 (;@2;)
        i32.const 863940
        br 1 (;@1;)
      end
      local.get 13
      local.get 0
      v128.load offset=112 align=4
      v128.store align=8
      local.get 13
    end
    local.set 17
    local.get 0
    i32.const 128
    i32.add
    local.tee 10
    i32.const 908676
    call $fn_590
    if  ;; label = @1
      i32.const 908636
      local.set 10
    end
    local.get 0
    i32.load offset=44
    local.tee 14
    if  ;; label = @1
      local.get 14
      i32.const 1
      i32.atomic.rmw.add
      drop
    end
    local.get 0
    i32.load offset=108
    local.tee 15
    if  ;; label = @1
      local.get 15
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 0
    i32.load8_u offset=41
    local.set 12
    local.get 0
    i32.load offset=168
    local.tee 16
    if  ;; label = @1
      local.get 16
      i32.const 1
      i32.atomic.rmw.add
      drop
    end
    local.get 0
    i64.load offset=188 align=4
    local.set 23
    local.get 2
    i32.const 153
    i32.const 4
    call $fn_261
    local.set 9
    local.get 2
    i32.load offset=4
    local.set 11
    local.get 2
    local.get 9
    i32.const 148
    i32.add
    i32.store offset=4
    local.get 2
    i32.const 7592
    local.get 9
    local.get 11
    i32.sub
    call $fn_262
    local.get 9
    i32.const 69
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
    i64.store offset=76 align=4
    local.get 9
    i64.const 1
    i64.store offset=68 align=4
    local.get 9
    i64.const 0
    i64.store offset=60 align=4
    local.get 9
    local.get 23
    i64.store offset=52 align=4
    local.get 9
    local.get 16
    i32.store offset=48
    local.get 9
    local.get 14
    i32.store offset=44
    local.get 9
    i32.const 1841292
    i32.store
    local.get 9
    local.get 10
    i64.load align=4
    i64.store offset=84 align=4
    local.get 10
    v128.load offset=24 align=4
    local.set 24
    local.get 10
    v128.load offset=8 align=4
    local.set 25
    local.get 9
    local.get 12
    i32.const 2
    i32.shr_u
    i32.const 1
    i32.and
    i32.store8 offset=144
    local.get 9
    local.get 15
    i32.store offset=140
    local.get 9
    local.get 25
    v128.store offset=92 align=4
    local.get 9
    local.get 24
    v128.store offset=108 align=4
    local.get 9
    local.get 17
    v128.load align=4
    v128.store offset=124 align=4
    i32.const 0
    local.set 10
    local.get 14
    i32.load offset=4
    local.tee 18
    local.get 14
    i32.load offset=8
    local.tee 16
    i32.eq
    if (result i32)  ;; label = @1
      i32.const 0
    else
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            loop  ;; label = @5
              local.get 18
              i32.load
              local.tee 11
              i32.const 5
              i32.lt_u
              if  ;; label = @6
                local.get 18
                i32.load offset=8
                i32.const 8
                i32.add
                local.set 21
                local.get 11
                i32.const 2
                i32.shl
                i32.const 863956
                i32.add
                i32.load
                local.set 22
                i64.const 99053669901
                local.get 11
                i32.const 3
                i32.shl
                i64.extend_i32_u
                i64.shr_u
                i32.wrap_i64
                local.set 14
                block  ;; label = @7
                  local.get 9
                  i32.load offset=80
                  local.tee 11
                  local.get 10
                  i32.gt_u
                  if  ;; label = @8
                    local.get 10
                    local.get 18
                    i32.load offset=4
                    i32.store offset=12
                    local.get 10
                    local.get 14
                    i32.store8 offset=8
                    local.get 10
                    local.get 22
                    i32.store offset=4
                    local.get 10
                    local.get 21
                    i32.store
                    local.get 10
                    i32.const 16
                    i32.add
                    local.set 10
                    br 1 (;@7;)
                  end
                  local.get 10
                  local.get 9
                  i32.load offset=72
                  local.tee 20
                  i32.sub
                  local.tee 10
                  i32.const 4
                  i32.shr_s
                  local.tee 17
                  i32.const 1
                  i32.add
                  local.tee 15
                  i32.const 268435456
                  i32.ge_u
                  br_if 3 (;@4;)
                  i32.const 268435455
                  local.get 11
                  local.get 20
                  i32.sub
                  local.tee 12
                  i32.const 3
                  i32.shr_s
                  local.tee 11
                  local.get 15
                  local.get 11
                  local.get 15
                  i32.gt_u
                  select
                  local.get 12
                  i32.const 2147483632
                  i32.ge_u
                  select
                  local.tee 15
                  if (result i32)  ;; label = @8
                    local.get 15
                    i32.const 268435456
                    i32.ge_u
                    br_if 5 (;@3;)
                    local.get 15
                    i32.const 4
                    i32.shl
                    call $allocate_or_abort_207
                  else
                    i32.const 0
                  end
                  local.tee 11
                  local.get 10
                  i32.add
                  local.tee 19
                  local.get 18
                  i32.load offset=4
                  i32.store offset=12
                  local.get 19
                  local.get 14
                  i32.store8 offset=8
                  local.get 19
                  local.get 22
                  i32.store offset=4
                  local.get 19
                  local.get 21
                  i32.store
                  local.get 19
                  local.get 17
                  i32.const 4
                  i32.shl
                  i32.sub
                  local.set 12
                  local.get 10
                  if  ;; label = @8
                    local.get 12
                    local.get 20
                    local.get 10
                    memory.copy
                  end
                  local.get 9
                  local.get 11
                  local.get 15
                  i32.const 4
                  i32.shl
                  i32.add
                  i32.store offset=80
                  local.get 9
                  local.get 19
                  i32.const 16
                  i32.add
                  local.tee 10
                  i32.store offset=76
                  local.get 9
                  local.get 12
                  i32.store offset=72
                  local.get 20
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 20
                  call $free
                end
                local.get 9
                local.get 10
                i32.store offset=76
                local.get 16
                local.get 18
                i32.const 12
                i32.add
                local.tee 18
                i32.ne
                br_if 1 (;@5;)
                br 4 (;@2;)
              end
            end
            unreachable
          end
          call $fn_225
          unreachable
        end
        call $fn_237
        unreachable
      end
      local.get 9
      i32.load offset=44
      local.set 14
      local.get 9
      i32.load offset=72
    end
    local.set 12
    local.get 9
    local.get 14
    i32.load offset=60
    i32.store offset=20
    local.get 9
    local.get 10
    local.get 12
    i32.sub
    i32.const 4
    i32.shr_s
    local.tee 11
    i32.store offset=16
    local.get 9
    local.get 11
    i32.store offset=12
    local.get 9
    local.get 12
    i32.store offset=8
    local.get 9
    i32.load offset=56
    local.tee 11
    if  ;; label = @1
      local.get 9
      i32.load offset=52
      local.tee 10
      local.get 11
      i32.const 2
      i32.shl
      i32.add
      local.set 12
      loop  ;; label = @2
        block  ;; label = @3
          local.get 10
          i32.load
          local.tee 11
          i32.eqz
          br_if 0 (;@3;)
          local.get 13
          local.get 9
          i32.store offset=28
          local.get 13
          i32.const 1841324
          i32.store offset=24
          local.get 13
          local.get 13
          i32.const 24
          i32.add
          local.tee 17
          i32.store offset=40
          local.get 11
          local.get 17
          call $fn_1614
          local.get 17
          local.get 13
          i32.load offset=40
          local.tee 16
          i32.eq
          if (result i32)  ;; label = @4
            i32.const 16
          else
            local.get 16
            i32.eqz
            br_if 1 (;@3;)
            i32.const 20
          end
          local.set 11
          local.get 16
          local.get 16
          i32.load
          local.get 11
          i32.add
          i32.load
          call_indirect (type 0)
        end
        local.get 10
        i32.const 4
        i32.add
        local.tee 10
        local.get 12
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 9
    local.get 9
    i32.load offset=64
    i32.store offset=40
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
    local.get 0
    i32.load8_u offset=49
    local.get 7
    local.get 8
    call $fn_1162
    i32.store offset=184
    local.get 13
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 12832
  ;; Initial table slot: 7601
  (func $fn_12832 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=184)
  ;; Function 12833
  ;; Public source: (anonymous namespace)::MeshOp::finalize(GrCaps const&, GrAppliedClip const*, GrClampType) | src/gpu/ganesh/ops/DrawMeshOp.cpp | match: exact
  ;; Initial table slot: 7599
  (func $fn_12833 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    i32.const 0
    i32.store offset=24
    local.get 5
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=8 align=8
    i32.const 1838316
    i32.load
    local.set 6
    local.get 0
    local.get 1
    i32.const 36
    i32.add
    local.get 2
    local.get 3
    local.get 4
    i32.const 0
    local.get 5
    i32.const 8
    i32.add
    call $fn_2189
    local.get 5
    i32.load8_u offset=8
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 1
      local.get 5
      v128.load offset=12 align=4
      v128.store offset=112 align=4
      local.get 1
      i32.const 1
      i32.store8 offset=48
    end
    local.get 5
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 12834
  ;; Public source: (anonymous namespace)::MeshOp::onExecute(GrOpFlushState*, SkRect const&) | src/gpu/ganesh/ops/DrawMeshOp.cpp | match: exact
  ;; Initial table slot: 7598
  (func $fn_12834 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=180
      i32.eqz
      if  ;; label = @2
        i32.const 1
        local.set 5
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=184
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
        local.get 0
        i32.load offset=184
        local.tee 3
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 4
      i32.const 1
      i32.store offset=44
      local.get 4
      i64.const 0
      i64.store offset=36 align=4
      local.get 0
      i32.load offset=192
      local.tee 5
      if  ;; label = @2
        local.get 0
        i32.load offset=188
        local.tee 3
        local.get 5
        i32.const 2
        i32.shl
        i32.add
        local.set 7
        loop  ;; label = @3
          block  ;; label = @4
            local.get 3
            i32.load
            local.tee 5
            i32.eqz
            br_if 0 (;@4;)
            local.get 4
            i32.const 1841256
            i32.store offset=8
            local.get 4
            local.get 4
            i32.const 8
            i32.add
            local.tee 6
            i32.store offset=24
            local.get 4
            local.get 4
            i32.const 36
            i32.add
            i32.store offset=12
            local.get 5
            local.get 6
            call $fn_1614
            local.get 6
            local.get 4
            i32.load offset=24
            local.tee 5
            i32.eq
            if (result i32)  ;; label = @5
              i32.const 16
            else
              local.get 5
              i32.eqz
              br_if 1 (;@4;)
              i32.const 20
            end
            local.set 6
            local.get 5
            local.get 5
            i32.load
            local.get 6
            i32.add
            i32.load
            call_indirect (type 0)
          end
          local.get 3
          i32.const 4
          i32.add
          local.tee 3
          local.get 7
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 0
        i32.load offset=184
        local.set 3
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
      i32.load offset=184
      local.tee 2
      i32.load offset=132
      local.set 3
      local.get 4
      i32.load offset=36
      local.set 5
      local.get 2
      i32.load offset=124
      local.set 6
      block  ;; label = @2
        local.get 1
        i32.load offset=216
        local.tee 2
        i32.load offset=24
        br_if 0 (;@2;)
        local.get 2
        local.get 3
        local.get 5
        local.get 6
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
      i32.load offset=180
      call $fn_704
      local.set 5
      local.get 4
      i32.load8_u offset=44
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      i32.load offset=36
      call $free_if_nonzero_208
    end
    local.get 4
    i32.const 48
    i32.add
    global.set 0
    local.get 5)
  ;; Function 12835
  ;; Initial table slot: 7597
  (func $fn_12835 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=100
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      i32.const 2
      local.set 2
      block  ;; label = @2
        local.get 0
        i32.load offset=96
        i32.load
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=100
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 1
        i32.load offset=96
        i32.load
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load8_u offset=49
        local.tee 3
        i32.const 3
        i32.gt_u
        br_if 0 (;@2;)
        local.get 3
        i32.const 1
        i32.eq
        br_if 0 (;@2;)
        local.get 3
        local.get 1
        i32.load8_u offset=49
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=172
        local.tee 4
        local.get 1
        i32.load offset=172
        local.tee 6
        i32.const 2147483647
        i32.xor
        i32.gt_s
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=176
        local.tee 3
        i32.const 0
        i32.ne
        local.get 1
        i32.load offset=176
        local.tee 5
        i32.const 0
        i32.ne
        i32.xor
        br_if 0 (;@2;)
        local.get 3
        if  ;; label = @3
          local.get 3
          local.get 5
          i32.const 2147483647
          i32.xor
          i32.gt_s
          br_if 1 (;@2;)
          local.get 4
          i32.const 65535
          local.get 6
          i32.sub
          i32.gt_s
          br_if 1 (;@2;)
        end
        local.get 0
        i32.load offset=44
        local.tee 3
        i32.load offset=64
        local.get 1
        i32.load offset=44
        i32.load offset=64
        i32.ne
        br_if 0 (;@2;)
        local.get 3
        i32.load offset=76
        i32.eqz
        if  ;; label = @3
          local.get 0
          f32.load offset=124
          local.get 1
          f32.load offset=124
          f32.ne
          br_if 1 (;@2;)
          local.get 0
          f32.load offset=112
          local.get 1
          f32.load offset=112
          f32.ne
          br_if 1 (;@2;)
          local.get 0
          f32.load offset=116
          local.get 1
          f32.load offset=116
          f32.ne
          br_if 1 (;@2;)
          local.get 0
          f32.load offset=120
          local.get 1
          f32.load offset=120
          f32.ne
          br_if 1 (;@2;)
        end
        local.get 0
        i32.const 36
        i32.add
        local.get 1
        i32.const 36
        i32.add
        i32.const 0
        call $fn_991
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.const 128
        i32.add
        local.tee 4
        local.get 1
        i32.const 128
        i32.add
        local.tee 6
        call $fn_590
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.load8_u offset=41
          i32.const 4
          i32.and
          if  ;; label = @4
            local.get 0
            i32.load offset=100
            i32.const 0
            i32.le_s
            br_if 3 (;@1;)
            local.get 0
            i32.load offset=96
            i32.load
            i32.load offset=16
            i32.eqz
            br_if 2 (;@2;)
          end
          local.get 4
          call $fn_6333
          if  ;; label = @4
            local.get 0
            i32.load offset=164
            local.tee 3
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
              local.tee 3
              i32.store offset=164
            end
            local.get 3
            i32.const 8
            i32.and
            br_if 2 (;@2;)
          end
          local.get 6
          call $fn_6333
          if  ;; label = @4
            local.get 1
            i32.load offset=164
            local.tee 3
            i32.const 192
            i32.and
            i32.const 128
            i32.eq
            if  ;; label = @5
              local.get 1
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
              local.tee 3
              i32.store offset=164
            end
            local.get 3
            i32.const 8
            i32.and
            br_if 2 (;@2;)
          end
          local.get 4
          i32.const 908676
          v128.load align=4
          v128.store align=4
          local.get 4
          i32.const 908708
          i64.load align=4
          i64.store offset=32 align=4
          local.get 4
          i32.const 908692
          v128.load align=4
          v128.store offset=16 align=4
        end
        local.get 1
        i32.load offset=100
        local.set 6
        local.get 1
        i32.load offset=96
        local.set 9
        global.get 0
        i32.const 32
        i32.sub
        local.tee 4
        global.set 0
        block  ;; label = @3
          local.get 6
          local.get 0
          i32.load offset=104
          i32.const 1
          i32.shr_u
          local.get 0
          i32.load offset=100
          local.tee 3
          i32.sub
          i32.le_s
          if  ;; label = @4
            local.get 0
            i32.load offset=96
            local.set 2
            br 1 (;@3;)
          end
          i32.const 97612893
          local.get 3
          i32.sub
          local.get 6
          i32.lt_s
          if  ;; label = @4
            call $fn_230
            local.get 0
            i32.load offset=100
            local.set 3
          end
          local.get 4
          i64.const 97612893
          i64.store offset=24
          local.get 4
          i32.const 44
          i32.store offset=16
          local.get 4
          i32.const 8
          i32.add
          local.get 4
          i32.const 16
          i32.add
          local.get 3
          local.get 6
          i32.add
          f64.const 0x1.8p+0 (;=1.5;)
          call $fn_220
          local.get 4
          i32.load offset=12
          local.set 5
          local.get 4
          i32.load offset=8
          local.set 2
          block  ;; label = @4
            local.get 0
            i32.load offset=100
            i32.const 44
            i32.mul
            local.tee 3
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            local.get 0
            i32.load offset=96
            local.get 3
            memory.copy
          end
          local.get 0
          i32.load8_u offset=104
          i32.const 1
          i32.and
          if  ;; label = @4
            local.get 0
            i32.load offset=96
            call $free_if_nonzero_208
          end
          local.get 0
          local.get 2
          i32.store offset=96
          local.get 0
          local.get 5
          i32.const 44
          i32.div_u
          i32.const 1
          i32.shl
          i32.const 1
          i32.or
          i32.store offset=104
          local.get 0
          i32.load offset=100
          local.set 3
        end
        local.get 0
        local.get 3
        local.get 6
        i32.add
        i32.store offset=100
        local.get 6
        i32.const 0
        i32.gt_s
        if  ;; label = @3
          local.get 2
          local.get 3
          i32.const 44
          i32.mul
          i32.add
          local.set 10
          loop  ;; label = @4
            local.get 10
            local.get 8
            i32.const 44
            i32.mul
            local.tee 2
            i32.add
            local.tee 3
            i32.const 0
            i32.store
            local.get 2
            local.get 9
            i32.add
            local.tee 2
            i32.load
            local.set 7
            local.get 2
            i32.const 0
            i32.store
            local.get 3
            i32.load
            local.set 5
            local.get 3
            local.get 7
            i32.store
            block  ;; label = @5
              local.get 5
              if (result i32)  ;; label = @6
                local.get 5
                i32.const -1
                i32.atomic.rmw.add
                i32.const 1
                i32.eq
                if  ;; label = @7
                  local.get 5
                  call $free
                end
                local.get 3
                i32.load
              else
                local.get 7
              end
              if  ;; label = @6
                local.get 3
                local.get 2
                v128.load offset=4 align=4
                v128.store offset=4 align=4
                local.get 3
                local.get 2
                i64.load offset=36 align=4
                i64.store offset=36 align=4
                local.get 3
                local.get 2
                v128.load offset=20 align=4
                v128.store offset=20 align=4
                local.get 2
                i64.const 0
                i64.store offset=4 align=4
                local.get 2
                i64.const 0
                i64.store offset=12 align=4
                local.get 2
                i64.const 0
                i64.store offset=20 align=4
                br 1 (;@5;)
              end
              local.get 2
              i32.load offset=4
              local.set 7
              local.get 2
              i32.const 0
              i32.store offset=4
              local.get 3
              i32.load offset=4
              local.set 5
              local.get 3
              local.get 7
              i32.store offset=4
              block  ;; label = @6
                local.get 5
                i32.eqz
                br_if 0 (;@6;)
                local.get 5
                i32.const -1
                i32.atomic.rmw.add offset=8
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 5
                i32.const 4
                i32.add
                local.get 5
                i32.load offset=4
                i32.load offset=8
                call_indirect (type 0)
              end
              local.get 2
              i32.load offset=8
              local.set 7
              local.get 2
              i32.const 0
              i32.store offset=8
              local.get 3
              i32.load offset=8
              local.set 5
              local.get 3
              local.get 7
              i32.store offset=8
              block  ;; label = @6
                local.get 5
                i32.eqz
                br_if 0 (;@6;)
                local.get 5
                i32.const -1
                i32.atomic.rmw.add offset=8
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 5
                i32.const 4
                i32.add
                local.get 5
                i32.load offset=4
                i32.load offset=8
                call_indirect (type 0)
              end
              local.get 3
              local.get 2
              v128.load offset=12 align=4
              v128.store offset=12 align=4
            end
            local.get 8
            i32.const 1
            i32.add
            local.tee 8
            local.get 6
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 4
        i32.const 32
        i32.add
        global.set 0
        local.get 0
        local.get 0
        i32.load offset=172
        local.get 1
        i32.load offset=172
        i32.add
        i32.store offset=172
        local.get 0
        local.get 0
        i32.load offset=176
        local.get 1
        i32.load offset=176
        i32.add
        i32.store offset=176
        i32.const 0
        local.set 2
      end
      local.get 2
      return
    end
    unreachable)
  ;; Function 12836
  ;; Public source: (anonymous namespace)::MeshOp::visitProxies(std::__2::function<void (GrSurfaceProxy*, skgpu::Mipmapped)> const&) const | src/gpu/ganesh/ops/DrawMeshOp.cpp | match: exact
  ;; Initial table slot: 7596
  (func $fn_12836 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    i32.load offset=192
    local.tee 2
    if  ;; label = @1
      local.get 0
      i32.load offset=188
      local.tee 4
      local.get 2
      i32.const 2
      i32.shl
      i32.add
      local.set 6
      loop  ;; label = @2
        block  ;; label = @3
          local.get 4
          i32.load
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          local.get 1
          i32.store offset=12
          local.get 3
          i32.const 1841220
          i32.store offset=8
          local.get 3
          local.get 3
          i32.const 8
          i32.add
          local.tee 5
          i32.store offset=24
          local.get 2
          local.get 5
          call $fn_1614
          local.get 5
          local.get 3
          i32.load offset=24
          local.tee 2
          i32.eq
          if (result i32)  ;; label = @4
            i32.const 16
          else
            local.get 2
            i32.eqz
            br_if 1 (;@3;)
            i32.const 20
          end
          local.set 5
          local.get 2
          local.get 2
          i32.load
          local.get 5
          i32.add
          i32.load
          call_indirect (type 0)
        end
        local.get 4
        i32.const 4
        i32.add
        local.tee 4
        local.get 6
        i32.ne
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=184
      local.tee 4
      if  ;; label = @2
        local.get 4
        i32.load offset=124
        local.get 1
        call $fn_546
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=36
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      call $fn_596
    end
    local.get 3
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 12837
  ;; Public source: portable::max_3_floats(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 621
  (func $fn_12837 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load offset=48
    local.get 12
    v128.load
    f32x4.pmax
    v128.store
    local.get 12
    local.get 12
    v128.load offset=64
    local.get 12
    v128.load offset=16
    f32x4.pmax
    v128.store offset=16
    local.get 12
    local.get 12
    v128.load offset=80
    local.get 12
    v128.load offset=32
    f32x4.pmax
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
  ;; Function 12838
  ;; Initial table slot: 7595
  (func $fn_12838 (type 1) (param i32) (result i32)
    i32.const 46066)
  ;; Function 12839
  ;; Initial table slot: 7594
  (func $fn_12839 (type 0) (param i32)
    local.get 0
    call $fn_6334
    call $free)
  ;; Function 12840
  ;; Initial table slot: 7587
  (func $fn_12840 (type 1) (param i32) (result i32)
    local.get 0
    local.get 0
    i32.load
    i32.const 32
    i32.sub
    i32.load
    i32.add)
  ;; Function 12841
  ;; Initial table slot: 7586
  (func $fn_12841 (type 1) (param i32) (result i32)
    local.get 0
    local.get 0
    i32.load
    i32.const 28
    i32.sub
    i32.load
    i32.add)
  ;; Function 12842
  ;; Initial table slot: 7582
  (func $fn_12842 (type 0) (param i32)
    (local i32 i32)
    local.get 0
    local.get 0
    i32.load
    i32.const 12
    i32.sub
    i32.load
    i32.add
    local.tee 0
    i32.const 1841092
    i32.store offset=32
    local.get 0
    i32.const 1841012
    i32.store
    local.get 0
    i32.const 32
    i32.add
    block  ;; label = @1
      local.get 0
      i32.load offset=24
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
      i32.const 20
      i32.add
      call $fn_438
      drop
      local.get 1
      i32.const 4
      i32.add
      call $fn_280
      drop
      local.get 1
      call $free
    end
    call $fn_837
    drop
    local.get 0
    call $free)
  ;; Function 12843
  ;; Initial table slot: 7581
  (func $fn_12843 (type 1) (param i32) (result i32)
    (local i32 i32)
    local.get 0
    local.get 0
    i32.load
    i32.const 12
    i32.sub
    i32.load
    i32.add
    local.tee 0
    i32.const 1841092
    i32.store offset=32
    local.get 0
    i32.const 1841012
    i32.store
    local.get 0
    i32.const 32
    i32.add
    block  ;; label = @1
      local.get 0
      i32.load offset=24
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
      i32.const 20
      i32.add
      call $fn_438
      drop
      local.get 1
      i32.const 4
      i32.add
      call $fn_280
      drop
      local.get 1
      call $free
    end
    call $fn_837
    drop
    local.get 0)
  ;; Function 12844
  ;; Public source: portable::max_2_floats(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 620
  (func $fn_12844 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load offset=32
    local.get 12
    v128.load
    f32x4.pmax
    v128.store
    local.get 12
    local.get 12
    v128.load offset=48
    local.get 12
    v128.load offset=16
    f32x4.pmax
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
  ;; Function 12845
  ;; Initial table slot: 7580
  (func $fn_12845 (type 0) (param i32)
    (local i32 i32)
    local.get 0
    i32.const 1841092
    i32.store offset=32
    local.get 0
    i32.const 1841012
    i32.store
    local.get 0
    i32.const 32
    i32.add
    block  ;; label = @1
      local.get 0
      i32.load offset=24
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
      i32.const 20
      i32.add
      call $fn_438
      drop
      local.get 1
      i32.const 4
      i32.add
      call $fn_280
      drop
      local.get 1
      call $free
    end
    call $fn_837
    drop
    local.get 0
    call $free)
  ;; Function 12846
  ;; Initial table slot: 7579
  (func $fn_12846 (type 1) (param i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.const 1841092
    i32.store offset=32
    local.get 0
    i32.const 1841012
    i32.store
    local.get 0
    i32.const 32
    i32.add
    block  ;; label = @1
      local.get 0
      i32.load offset=24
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
      i32.const 20
      i32.add
      call $fn_438
      drop
      local.get 1
      i32.const 4
      i32.add
      call $fn_280
      drop
      local.get 1
      call $free
    end
    call $fn_837
    drop
    local.get 0)
  ;; Function 12847
  ;; Public source: virtual thunk to GrRenderTargetProxy::callbackDesc() const | src/gpu/ganesh/GrRenderTargetProxy.cpp | match: exact
  ;; Initial table slot: 7591
  (func $fn_12847 (type 2) (param i32 i32)
    (local i32 i32 i64)
    local.get 1
    local.get 1
    i32.load
    i32.const 48
    i32.sub
    i32.load
    i32.add
    local.tee 2
    local.get 2
    i32.load
    i32.const 12
    i32.sub
    i32.load
    i32.add
    local.tee 1
    i64.load offset=120
    local.set 4
    local.get 0
    i32.const 1
    i32.store16 offset=12
    local.get 0
    i32.const 1
    i32.store offset=8
    local.get 0
    local.get 4
    i64.store align=4
    local.get 2
    i32.load8_s offset=4
    local.set 2
    local.get 0
    i32.const 0
    i32.store offset=24
    local.get 0
    local.get 1
    i32.const 16
    i32.add
    i32.store offset=20
    local.get 0
    local.get 2
    i32.store offset=16
    local.get 0
    local.get 1
    i32.load8_u offset=171
    i32.store8 offset=28
    local.get 0
    local.get 1
    i32.load8_u offset=132
    i32.store8 offset=29
    local.get 1
    i32.load offset=176
    local.set 2
    local.get 0
    local.get 1
    i32.load offset=180
    local.get 1
    i32.load8_s offset=187
    local.tee 3
    local.get 3
    i32.const 0
    i32.lt_s
    local.tee 3
    select
    i32.store offset=36
    local.get 0
    local.get 2
    local.get 1
    i32.const 176
    i32.add
    local.get 3
    select
    i32.store offset=32)
  ;; Function 12848
  ;; Public source: GrRenderTargetProxy::callbackDesc() const | src/gpu/ganesh/GrRenderTargetProxy.cpp | match: exact
  ;; Initial table slot: 7578
  (func $fn_12848 (type 2) (param i32 i32)
    (local i32 i32 i64)
    local.get 1
    local.get 1
    i32.load
    i32.const 12
    i32.sub
    i32.load
    i32.add
    local.tee 2
    i64.load offset=120
    local.set 4
    local.get 0
    i32.const 1
    i32.store16 offset=12
    local.get 0
    i32.const 1
    i32.store offset=8
    local.get 0
    local.get 4
    i64.store align=4
    local.get 1
    i32.load8_s offset=4
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=24
    local.get 0
    local.get 2
    i32.const 16
    i32.add
    i32.store offset=20
    local.get 0
    local.get 1
    i32.store offset=16
    local.get 0
    local.get 2
    i32.load8_u offset=171
    i32.store8 offset=28
    local.get 0
    local.get 2
    i32.load8_u offset=132
    i32.store8 offset=29
    local.get 2
    i32.load offset=176
    local.set 1
    local.get 0
    local.get 2
    i32.load offset=180
    local.get 2
    i32.load8_s offset=187
    local.tee 3
    local.get 3
    i32.const 0
    i32.lt_s
    local.tee 3
    select
    i32.store offset=36
    local.get 0
    local.get 1
    local.get 2
    i32.const 176
    i32.add
    local.get 3
    select
    i32.store offset=32)
  ;; Function 12849
  ;; Public source: virtual thunk to GrRenderTargetProxy::onUninstantiatedGpuMemorySize() const | src/gpu/ganesh/GrRenderTargetProxy.cpp | match: exact
  ;; Initial table slot: 7590
  (func $fn_12849 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    global.set 0
    local.get 0
    local.get 0
    i32.load
    i32.const 44
    i32.sub
    i32.load
    i32.add
    local.tee 0
    i32.load8_s offset=4
    local.set 2
    local.get 1
    local.get 0
    local.get 0
    i32.load
    i32.const 12
    i32.sub
    i32.load
    i32.add
    local.tee 0
    i64.load offset=120
    local.tee 4
    i64.store offset=8
    local.get 0
    i32.load offset=128
    local.set 3
    local.get 1
    local.get 4
    i64.store
    local.get 0
    i32.const 16
    i32.add
    local.get 1
    local.get 2
    local.get 2
    i32.const 1
    i32.gt_s
    i32.add
    i32.const 0
    local.get 3
    i32.const 1
    i32.ne
    call $fn_769
    local.get 1
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 12850
  ;; Public source: GrRenderTargetProxy::onUninstantiatedGpuMemorySize() const | src/gpu/ganesh/GrRenderTargetProxy.cpp | match: exact
  ;; Initial table slot: 7577
  (func $fn_12850 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    global.set 0
    local.get 0
    i32.load8_s offset=4
    local.set 2
    local.get 1
    local.get 0
    local.get 0
    i32.load
    i32.const 12
    i32.sub
    i32.load
    i32.add
    local.tee 0
    i64.load offset=120
    local.tee 4
    i64.store offset=8
    local.get 0
    i32.load offset=128
    local.set 3
    local.get 1
    local.get 4
    i64.store
    local.get 0
    i32.const 16
    i32.add
    local.get 1
    local.get 2
    local.get 2
    i32.const 1
    i32.gt_s
    i32.add
    i32.const 0
    local.get 3
    i32.const 1
    i32.ne
    call $fn_769
    local.get 1
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 12851
  ;; Initial table slot: 7589
  (func $fn_12851 (type 4) (param i32 i32 i32)
    local.get 0
    local.get 1
    local.get 1
    i32.load
    i32.const 40
    i32.sub
    i32.load
    i32.add
    local.tee 0
    local.get 0
    i32.load
    i32.const 12
    i32.sub
    i32.load
    i32.add
    local.get 2
    local.get 0
    i32.load8_s offset=4
    i32.const 1
    i32.const 0
    call $fn_1408)
  ;; Function 12852
  ;; Initial table slot: 7576
  (func $fn_12852 (type 4) (param i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i32.const 12
    i32.add
    local.get 1
    local.get 1
    i32.load
    i32.const 12
    i32.sub
    i32.load
    i32.add
    local.get 2
    local.get 1
    i32.load8_s offset=4
    i32.const 1
    i32.const 0
    call $fn_1408
    local.get 0
    local.get 3
    i32.load offset=12
    i32.store
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 12853
  ;; Public source: virtual thunk to GrRenderTargetProxy::instantiate(GrResourceProvider*) | src/gpu/ganesh/GrRenderTargetProxy.cpp | match: exact
  ;; Initial table slot: 7583
  (func $fn_12853 (type 3) (param i32 i32) (result i32)
    (local i32)
    block (result i32)  ;; label = @1
      local.get 0
      local.get 0
      i32.load
      i32.const 16
      i32.sub
      i32.load
      i32.add
      local.tee 0
      local.get 0
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      local.tee 2
      i32.load offset=8
      i32.eqz
      if  ;; label = @2
        i32.const 0
        local.get 2
        i32.load offset=160
        br_if 1 (;@1;)
        drop
      end
      local.get 2
      local.get 1
      local.get 0
      i32.load8_s offset=4
      i32.const 1
      i32.const 0
      i32.const 0
      call $fn_1589
    end)
  ;; Function 12854
  ;; Public source: portable::max_float(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 619
  (func $fn_12854 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load offset=16
    local.get 12
    v128.load
    f32x4.pmax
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
  ;; Function 12855
  ;; Public source: GrRenderTargetProxy::instantiate(GrResourceProvider*) | src/gpu/ganesh/GrRenderTargetProxy.cpp | match: exact
  ;; Initial table slot: 7575
  (func $fn_12855 (type 3) (param i32 i32) (result i32)
    (local i32)
    block (result i32)  ;; label = @1
      local.get 0
      local.get 0
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      local.tee 2
      i32.load offset=8
      i32.eqz
      if  ;; label = @2
        i32.const 0
        local.get 2
        i32.load offset=160
        br_if 1 (;@1;)
        drop
      end
      local.get 2
      local.get 1
      local.get 0
      i32.load8_s offset=4
      i32.const 1
      i32.const 0
      i32.const 0
      call $fn_1589
    end)
  ;; Function 12856
  ;; Initial table slot: 8347
  (func $fn_12856 (type 3) (param i32 i32) (result i32)
    i32.const 2)
  ;; Function 12857
  ;; Public source: skgpu::ganesh::PathRenderer::onStencilPath(skgpu::ganesh::PathRenderer::StencilPathArgs const&) | src/gpu/ganesh/PathRenderer.cpp | match: exact
  ;; Initial table slot: 7963
  (func $fn_12857 (type 2) (param i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i32.const 0
    i32.store offset=56
    local.get 2
    i64.const 0
    i64.store offset=48 align=4
    local.get 2
    i32.const 863924
    v128.load align=4
    v128.store offset=64 align=4
    local.get 2
    i32.const 1
    i32.store8 offset=60
    local.get 1
    i32.load
    local.set 3
    local.get 2
    i32.const 863896
    i32.store offset=16
    local.get 2
    local.get 3
    i32.store offset=8
    local.get 2
    local.get 2
    i32.const 48
    i32.add
    i32.store offset=12
    local.get 1
    i32.load offset=4
    local.set 3
    local.get 2
    i32.const 0
    i32.store offset=24
    local.get 2
    local.get 3
    i32.store offset=20
    local.get 2
    local.get 1
    i32.load offset=12
    i32.store offset=28
    local.get 2
    local.get 1
    i32.load offset=16
    i32.store offset=32
    local.get 2
    local.get 1
    i32.load offset=20
    i32.store offset=36
    local.get 1
    i32.load8_u offset=24
    local.set 1
    local.get 2
    i32.const 0
    i32.store8 offset=44
    local.get 2
    local.get 1
    i32.const 1
    i32.shl
    i32.const 2
    i32.and
    i32.store offset=40
    local.get 0
    local.get 2
    i32.const 8
    i32.add
    local.get 0
    i32.load
    i32.load offset=20
    call_indirect (type 3)
    drop
    local.get 2
    i32.load offset=56
    local.set 0
    local.get 2
    i32.const 0
    i32.store offset=56
    local.get 0
    if  ;; label = @1
      local.get 0
      local.get 0
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 2
    i32.load offset=52
    local.set 0
    local.get 2
    i32.const 0
    i32.store offset=52
    local.get 0
    if  ;; label = @1
      local.get 0
      local.get 0
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 2
    i32.const 80
    i32.add
    global.set 0)
  ;; Function 12858
  ;; Public source: skgpu::ganesh::StrokeRectOp::(anonymous namespace)::NonAAStrokeRectOp::onPrepareDraws(GrMeshDrawTarget*) | src/gpu/ganesh/ops/StrokeRectOp.cpp | match: close
  ;; Initial table slot: 7572
  (func $fn_12858 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 f32 f32 f32 f32 f32 f32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=124
        local.tee 2
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        call $fn_632
        local.get 0
        i32.load offset=124
        local.tee 2
        br_if 0 (;@2;)
        i32.const 0
        br 1 (;@1;)
      end
      local.get 0
      f32.load offset=116
      local.set 7
      local.get 2
      i32.load offset=132
      i32.load offset=20
      local.set 2
      local.get 3
      i32.const 0
      i32.store offset=12
      block  ;; label = @2
        local.get 1
        local.get 2
        i32.const 10
        i32.const 5
        local.get 7
        f32.const 0x0p+0 (;=0;)
        f32.gt
        select
        local.tee 6
        local.get 3
        i32.const 12
        i32.add
        local.get 3
        i32.const 8
        i32.add
        local.get 1
        i32.load
        i32.load offset=12
        call_indirect (type 10)
        local.tee 2
        i32.eqz
        if  ;; label = @3
          i32.const 116476
          i32.const 0
          call $fn_231
          br 1 (;@2;)
        end
        block  ;; label = @3
          local.get 0
          f32.load offset=116
          local.tee 7
          f32.const 0x0p+0 (;=0;)
          f32.gt
          if  ;; label = @4
            local.get 0
            f32.load offset=100
            local.set 8
            local.get 2
            local.get 0
            f32.load offset=104
            local.tee 9
            local.get 7
            f32.const 0x1p-1 (;=0.5;)
            f32.mul
            local.tee 7
            f32.sub
            local.tee 10
            f32.store offset=12
            local.get 2
            local.get 8
            local.get 7
            f32.sub
            local.tee 11
            f32.store offset=8
            local.get 2
            local.get 7
            local.get 9
            f32.add
            local.tee 9
            f32.store offset=4
            local.get 2
            local.get 7
            local.get 8
            f32.add
            local.tee 12
            f32.store
            local.get 0
            f32.load offset=108
            local.set 8
            local.get 2
            local.get 10
            f32.store offset=28
            local.get 2
            local.get 9
            f32.store offset=20
            local.get 2
            local.get 7
            local.get 8
            f32.add
            local.tee 9
            f32.store offset=24
            local.get 2
            local.get 8
            local.get 7
            f32.sub
            local.tee 10
            f32.store offset=16
            local.get 0
            f32.load offset=112
            local.set 8
            local.get 2
            local.get 11
            f32.store offset=56
            local.get 2
            local.get 12
            f32.store offset=48
            local.get 2
            local.get 9
            f32.store offset=40
            local.get 2
            local.get 10
            f32.store offset=32
            local.get 2
            local.get 2
            v128.load align=4
            v128.store offset=64 align=4
            local.get 2
            local.get 7
            local.get 8
            f32.add
            local.tee 9
            f32.store offset=60
            local.get 2
            local.get 8
            local.get 7
            f32.sub
            local.tee 8
            f32.store offset=52
            local.get 2
            local.get 9
            f32.store offset=44
            local.get 2
            local.get 8
            f32.store offset=36
            local.get 7
            local.get 7
            f32.add
            local.tee 8
            local.get 0
            f32.load offset=108
            local.tee 7
            local.get 0
            f32.load offset=100
            local.tee 9
            f32.sub
            f32.ge
            if  ;; label = @5
              local.get 2
              local.get 7
              f64.promote_f32
              local.get 9
              f64.promote_f32
              f64.add
              f64.const 0x1p-1 (;=0.5;)
              f64.mul
              f32.demote_f64
              local.tee 7
              f32.store offset=48
              local.get 2
              local.get 7
              f32.store offset=64
              local.get 2
              local.get 7
              f32.store offset=32
              local.get 2
              local.get 7
              f32.store offset=16
              local.get 2
              local.get 7
              f32.store
            end
            local.get 8
            local.get 0
            f32.load offset=112
            local.tee 7
            local.get 0
            f32.load offset=104
            local.tee 9
            f32.sub
            f32.ge
            i32.eqz
            br_if 1 (;@3;)
            local.get 2
            local.get 7
            f64.promote_f32
            local.get 9
            f64.promote_f32
            f64.add
            f64.const 0x1p-1 (;=0.5;)
            f64.mul
            f32.demote_f64
            local.tee 7
            f32.store offset=52
            local.get 2
            local.get 7
            f32.store offset=68
            local.get 2
            local.get 7
            f32.store offset=36
            local.get 2
            local.get 7
            f32.store offset=20
            local.get 2
            local.get 7
            f32.store offset=4
            br 1 (;@3;)
          end
          local.get 0
          f32.load offset=100
          local.set 7
          local.get 2
          local.get 0
          f32.load offset=104
          local.tee 8
          f32.store offset=4
          local.get 2
          local.get 7
          f32.store
          local.get 0
          f32.load offset=108
          local.set 9
          local.get 2
          local.get 8
          f32.store offset=12
          local.get 2
          local.get 9
          f32.store offset=8
          local.get 0
          f32.load offset=112
          local.set 10
          local.get 2
          local.get 8
          f32.store offset=36
          local.get 2
          local.get 7
          f32.store offset=32
          local.get 2
          local.get 10
          f32.store offset=28
          local.get 2
          local.get 7
          f32.store offset=24
          local.get 2
          local.get 10
          f32.store offset=20
          local.get 2
          local.get 9
          f32.store offset=16
        end
        local.get 1
        local.get 1
        i32.load
        i32.load offset=116
        call_indirect (type 1)
        local.tee 4
        i32.const 45
        i32.const 4
        call $fn_261
        local.set 1
        local.get 4
        i32.load offset=4
        local.set 5
        local.get 4
        local.get 1
        i32.const 40
        i32.add
        i32.store offset=4
        local.get 4
        i32.const 7383
        local.get 1
        local.get 5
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
        i32.store offset=120
        local.get 3
        i32.load offset=12
        local.set 4
        local.get 3
        i32.const 0
        i32.store offset=12
        local.get 1
        i32.load
        local.set 0
        local.get 3
        i32.load offset=8
        local.set 5
        local.get 1
        i32.const 0
        i32.store
        block  ;; label = @3
          local.get 0
          i32.eqz
          if  ;; label = @4
            local.get 1
            local.get 4
            i32.store offset=28
            br 1 (;@3;)
          end
          local.get 0
          local.get 0
          i32.load
          i32.load offset=12
          call_indirect (type 0)
          local.get 1
          i32.load offset=28
          local.set 0
          local.get 1
          local.get 4
          i32.store offset=28
          local.get 0
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          local.get 0
          i32.load
          i32.load offset=12
          call_indirect (type 0)
        end
        local.get 1
        local.get 5
        i32.store offset=36
        local.get 1
        local.get 6
        i32.store offset=32
      end
      local.get 3
      i32.load offset=12
      local.tee 0
      if  ;; label = @2
        local.get 0
        local.get 0
        i32.load
        i32.load offset=12
        call_indirect (type 0)
      end
      local.get 2
      i32.const 0
      i32.ne
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 12859
  ;; Public source: skgpu::ganesh::StrokeRectOp::(anonymous namespace)::NonAAStrokeRectOp::onCreateProgramInfo(GrCaps const*, SkArenaAlloc*, GrSurfaceProxyView const&, bool, GrAppliedClip&&, GrDstProxyView const&, GrXferBarrierFlags, GrLoadOp) | src/gpu/ganesh/ops/StrokeRectOp.cpp | match: exact
  ;; Initial table slot: 7571
  (func $fn_12859 (type 21) (param i32 i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 9
    global.set 0
    local.get 9
    i32.const 0
    i32.store offset=28
    local.get 9
    local.get 0
    v128.load offset=44 align=4
    v128.store offset=32 align=4
    local.get 0
    i32.load8_u offset=41
    local.set 10
    local.get 9
    i32.const 255
    i32.store8 offset=24
    local.get 9
    i32.const 0
    i32.store offset=20
    local.get 9
    i32.const 0
    i32.store offset=16
    local.get 9
    local.get 10
    i32.const 2
    i32.shr_u
    i32.const 1
    i32.and
    i32.store offset=12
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
    i32.const 60
    i32.add
    call $fn_1600
    i32.const 1
    i32.const 4
    local.get 0
    f32.load offset=116
    f32.const 0x0p+0 (;=0;)
    f32.gt
    select
    local.get 7
    local.get 8
    call $fn_1162
    i32.store offset=124
    local.get 9
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 12860
  ;; Public source: skgpu::ganesh::StrokeRectOp::(anonymous namespace)::NonAAStrokeRectOp::programInfo() | src/gpu/ganesh/ops/StrokeRectOp.cpp | match: exact
  ;; Initial table slot: 7570
  (func $fn_12860 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=124)
  ;; Function 12861
  ;; Public source: skgpu::ganesh::StrokeRectOp::(anonymous namespace)::NonAAStrokeRectOp::finalize(GrCaps const&, GrAppliedClip const*, GrClampType) | src/gpu/ganesh/ops/StrokeRectOp.cpp | match: exact
  ;; Initial table slot: 7568
  (func $fn_12861 (type 9) (param i32 i32 i32 i32 i32)
    local.get 0
    local.get 1
    i32.const 36
    i32.add
    local.get 2
    local.get 3
    local.get 4
    i32.const 0
    local.get 1
    i32.const 44
    i32.add
    i32.const 0
    call $fn_1268)
  ;; Function 12862
  ;; Public source: skgpu::ganesh::StrokeRectOp::(anonymous namespace)::NonAAStrokeRectOp::onExecute(GrOpFlushState*, SkRect const&) | src/gpu/ganesh/ops/StrokeRectOp.cpp | match: exact
  ;; Initial table slot: 7567
  (func $fn_12862 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.load offset=120
    i32.eqz
    if  ;; label = @1
      i32.const 1
      return
    end
    local.get 0
    i32.load offset=124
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
    i32.load offset=124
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
    i32.load offset=120
    call $fn_704)
  ;; Function 12863
  ;; Public source: skgpu::ganesh::StrokeRectOp::(anonymous namespace)::NonAAStrokeRectOp::visitProxies(std::__2::function<void (GrSurfaceProxy*, skgpu::Mipmapped)> const&) const | src/gpu/ganesh/ops/StrokeRectOp.cpp | match: exact
  ;; Initial table slot: 7566
  (func $fn_12863 (type 2) (param i32 i32)
    (local i32)
    local.get 0
    i32.load offset=124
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
  ;; Function 12864
  ;; Public source: skgpu::ganesh::StrokeRectOp::(anonymous namespace)::NonAAStrokeRectOp::name() const | src/gpu/ganesh/ops/StrokeRectOp.cpp | match: exact
  ;; Initial table slot: 7565
  (func $fn_12864 (type 1) (param i32) (result i32)
    i32.const 45852)
  ;; Function 12865
  ;; Public source: portable::max_n_floats(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 618
  (func $fn_12865 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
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
      f32x4.pmax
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
  ;; Function 12866
  ;; Public source: skgpu::ganesh::StrokeRectOp::(anonymous namespace)::NonAAStrokeRectOp::~NonAAStrokeRectOp() | match: likely
  ;; Initial table slot: 7564
  (func $fn_12866 (type 0) (param i32)
    (local i32)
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
  ;; Function 12867
  ;; Public source: skgpu::ganesh::StrokeRectOp::(anonymous namespace)::NonAAStrokeRectOp::~NonAAStrokeRectOp() | src/gpu/ganesh/ops/StrokeRectOp.cpp | match: exact
  ;; Initial table slot: 7563
  (func $fn_12867 (type 1) (param i32) (result i32)
    (local i32)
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
  ;; Function 12868
  ;; Public source: skgpu::ganesh::StrokeRectOp::(anonymous namespace)::AAStrokeRectOp::onPrepareDraws(GrMeshDrawTarget*) | src/gpu/ganesh/ops/StrokeRectOp.cpp | match: likely
  ;; Initial table slot: 7562
  (func $fn_12868 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 8
    global.set 0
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
        i32.load offset=124
        local.set 20
        local.get 0
        i32.load8_u offset=180
        local.set 9
        local.get 1
        local.get 1
        i32.load
        i32.load offset=88
        call_indirect (type 1)
        local.set 13
        block (result i32)  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              i32.load8_u offset=180
              i32.const 1
              i32.eq
              if  ;; label = @6
                block  ;; label = @7
                  i32.const 1868944
                  i32.atomic.load8_u
                  i32.const 1
                  i32.and
                  br_if 0 (;@7;)
                  i32.const 1868944
                  call $fn_215
                  i32.eqz
                  br_if 0 (;@7;)
                  i32.const 1868944
                  i32.const 257
                  i32.store16 align=1
                end
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      i32.const 1869012
                      i32.atomic.load8_u
                      br_table 0 (;@9;) 1 (;@8;) 2 (;@7;) 1 (;@8;)
                    end
                    i32.const 1869012
                    i32.const 0
                    i32.const 1
                    i32.atomic.rmw8.cmpxchg_u
                    br_if 0 (;@8;)
                    i32.const 1868936
                    i64.const 0
                    i64.store align=4
                    i32.const 1868904
                    i64.const 0
                    i64.store align=4
                    i32.const 1868900
                    i32.const 1868904
                    i32.store
                    call $fn_514
                    local.set 2
                    i32.const 1868900
                    i32.load
                    local.tee 14
                    i32.const 1868904
                    i32.ne
                    if  ;; label = @9
                      local.get 14
                      call $free_if_nonzero_208
                    end
                    i32.const 1868940
                    i32.const 0
                    i32.store
                    i32.const 1868908
                    local.get 2
                    i32.store
                    i32.const 1868900
                    i32.const 1868904
                    i32.store
                    i32.const 1868904
                    i32.const 1868908
                    i32.const 4
                    i32.const 0
                    call $fn_250
                    i32.store
                    i32.const 1869012
                    i32.const 2
                    i32.atomic.store8
                    br 1 (;@7;)
                  end
                  loop  ;; label = @8
                    i32.const 1869012
                    i32.atomic.load8_u
                    i32.const 2
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                block  ;; label = @7
                  i32.const 1868952
                  i32.atomic.load8_u
                  i32.const 1
                  i32.and
                  br_if 0 (;@7;)
                  i32.const 1868952
                  call $fn_215
                  i32.eqz
                  br_if 0 (;@7;)
                  i32.const 1868948
                  i32.const 1868900
                  i32.store
                  i32.const 1868952
                  i32.const 257
                  i32.store16 align=1
                end
                local.get 8
                i32.const 32
                i32.add
                local.get 13
                i32.const 1868948
                i32.load
                local.tee 14
                call $fn_883
                local.get 8
                local.get 8
                i32.load offset=32
                local.tee 3
                i32.store offset=28
                local.get 3
                br_if 2 (;@4;)
                local.get 8
                i32.const 28
                i32.add
                local.get 13
                i32.const 863520
                i32.const 72
                i32.const 256
                i32.const 16
                local.get 14
                call $fn_992
                br 1 (;@5;)
              end
              block  ;; label = @6
                i32.const 1869000
                i32.atomic.load8_u
                i32.const 1
                i32.and
                br_if 0 (;@6;)
                i32.const 1869000
                call $fn_215
                i32.eqz
                br_if 0 (;@6;)
                i32.const 1869000
                i32.const 257
                i32.store16 align=1
              end
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    i32.const 1869013
                    i32.atomic.load8_u
                    br_table 0 (;@8;) 1 (;@7;) 2 (;@6;) 1 (;@7;)
                  end
                  i32.const 1869013
                  i32.const 0
                  i32.const 1
                  i32.atomic.rmw8.cmpxchg_u
                  br_if 0 (;@7;)
                  i32.const 1868992
                  i64.const 0
                  i64.store align=4
                  i32.const 1868960
                  i64.const 0
                  i64.store align=4
                  i32.const 1868956
                  i32.const 1868960
                  i32.store
                  call $fn_514
                  local.set 2
                  i32.const 1868956
                  i32.load
                  local.tee 14
                  i32.const 1868960
                  i32.ne
                  if  ;; label = @8
                    local.get 14
                    call $free_if_nonzero_208
                  end
                  i32.const 1868996
                  i32.const 0
                  i32.store
                  i32.const 1868964
                  local.get 2
                  i32.store
                  i32.const 1868956
                  i32.const 1868960
                  i32.store
                  i32.const 1868960
                  i32.const 1868964
                  i32.const 4
                  i32.const 0
                  call $fn_250
                  i32.store
                  i32.const 1869013
                  i32.const 2
                  i32.atomic.store8
                  br 1 (;@6;)
                end
                loop  ;; label = @7
                  i32.const 1869013
                  i32.atomic.load8_u
                  i32.const 2
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              block  ;; label = @6
                i32.const 1869008
                i32.atomic.load8_u
                i32.const 1
                i32.and
                br_if 0 (;@6;)
                i32.const 1869008
                call $fn_215
                i32.eqz
                br_if 0 (;@6;)
                i32.const 1869004
                i32.const 1868956
                i32.store
                i32.const 1869008
                i32.const 257
                i32.store16 align=1
              end
              local.get 8
              i32.const 32
              i32.add
              local.get 13
              i32.const 1869004
              i32.load
              local.tee 14
              call $fn_883
              local.get 8
              local.get 8
              i32.load offset=32
              local.tee 3
              i32.store offset=28
              local.get 3
              br_if 1 (;@4;)
              local.get 8
              i32.const 28
              i32.add
              local.get 13
              i32.const 863664
              i32.const 108
              i32.const 256
              i32.const 24
              local.get 14
              call $fn_992
            end
            local.get 8
            i32.load offset=28
            local.tee 3
            br_if 0 (;@4;)
            i32.const 116524
            i32.const 0
            call $fn_231
            i32.const 0
            br 1 (;@3;)
          end
          local.get 0
          i32.load offset=176
          i32.load offset=132
          i32.load offset=20
          local.set 14
          local.get 8
          local.get 3
          i32.const 140
          i32.add
          i32.store offset=12
          local.get 8
          i32.const 0
          i32.store offset=28
          local.get 8
          i32.const 16
          i32.add
          local.get 1
          local.get 14
          local.get 8
          i32.const 12
          i32.add
          i32.const 16
          i32.const 24
          local.get 9
          i32.const 1
          i32.and
          local.tee 14
          select
          i32.const 72
          i32.const 108
          local.get 14
          select
          local.get 20
          call $fn_3792
          local.set 25
          local.get 8
          i32.load offset=12
          local.tee 14
          if  ;; label = @4
            local.get 14
            local.get 14
            i32.load
            i32.load offset=12
            call_indirect (type 0)
          end
          block  ;; label = @4
            local.get 25
            i32.load
            local.tee 14
            if  ;; label = @5
              local.get 20
              i32.const 0
              i32.gt_s
              if  ;; label = @6
                local.get 14
                local.set 2
                loop  ;; label = @7
                  local.get 21
                  local.get 0
                  i32.load offset=124
                  i32.ge_s
                  br_if 6 (;@1;)
                  local.get 0
                  i32.load offset=120
                  local.get 21
                  i32.const 76
                  i32.mul
                  i32.add
                  local.tee 4
                  i32.load8_u offset=72
                  local.set 3
                  local.get 0
                  i32.load8_u offset=180
                  local.set 18
                  local.get 0
                  i32.load8_u offset=181
                  local.set 19
                  local.get 1
                  local.get 1
                  i32.load
                  i32.load offset=72
                  call_indirect (type 1)
                  local.set 5
                  local.get 4
                  f32.load offset=68
                  local.tee 26
                  local.get 4
                  f32.load offset=64
                  local.tee 32
                  local.get 26
                  local.get 32
                  f32.lt
                  select
                  local.tee 28
                  f32.const 0x1p-1 (;=0.5;)
                  local.get 28
                  f32.const 0x1p-1 (;=0.5;)
                  f32.lt
                  local.tee 13
                  select
                  local.set 29
                  local.get 0
                  i32.load8_u offset=41
                  i32.const 8
                  i32.and
                  i32.eqz
                  local.set 9
                  f32.const 0x1p+0 (;=1;)
                  local.set 30
                  local.get 13
                  if  ;; label = @8
                    local.get 28
                    local.get 28
                    f32.add
                    local.get 28
                    f32.const 0x1p-1 (;=0.5;)
                    f32.add
                    f32.div
                    local.set 30
                  end
                  local.get 5
                  local.get 9
                  i32.or
                  local.set 6
                  f32.const 0x1p+0 (;=1;)
                  local.get 29
                  f32.sub
                  local.set 32
                  block (result i32)  ;; label = @8
                    local.get 5
                    i32.eqz
                    if  ;; label = @9
                      f32.const 0x0p+0 (;=0;)
                      local.set 34
                      local.get 32
                      local.set 26
                      i32.const 0
                      br 1 (;@8;)
                    end
                    f32.const 0x0p+0 (;=0;)
                    local.get 4
                    f32.load offset=60
                    local.get 4
                    f32.load offset=52
                    f32.sub
                    local.tee 27
                    local.get 4
                    f32.load offset=56
                    local.get 4
                    f32.load offset=48
                    f32.sub
                    local.tee 26
                    local.get 26
                    local.get 27
                    f32.gt
                    select
                    f32.const 0x1p-1 (;=0.5;)
                    f32.mul
                    local.tee 27
                    local.get 32
                    f32.const 0x1.d413ccp-1 (;=0.914214;)
                    f32.add
                    local.tee 26
                    local.get 26
                    local.get 27
                    f32.gt
                    select
                    local.get 32
                    f32.sub
                    local.tee 27
                    f32.sub
                    local.set 34
                    local.get 32
                    local.get 27
                    f32.add
                    local.set 32
                    local.get 28
                    local.get 29
                    f32.const 0x1.d413ccp-1 (;=0.914214;)
                    f32.add
                    local.tee 27
                    local.get 27
                    local.get 28
                    f32.gt
                    select
                    local.get 29
                    f32.sub
                    local.tee 27
                    local.get 30
                    f32.add
                    local.set 30
                    local.get 29
                    local.get 27
                    f32.add
                    local.set 29
                    i32.const -1083569690
                  end
                  local.set 13
                  block (result i32)  ;; label = @8
                    local.get 6
                    i32.eqz
                    if  ;; label = @9
                      local.get 8
                      local.get 30
                      f32x4.splat
                      local.get 4
                      v128.load align=4
                      f32x4.mul
                      v128.store offset=32
                      i32.const 863880
                      br 1 (;@8;)
                    end
                    local.get 8
                    local.get 4
                    v128.load align=4
                    v128.store offset=32
                    local.get 4
                  end
                  local.set 9
                  block (result i32)  ;; label = @8
                    local.get 19
                    i32.const 1
                    i32.and
                    local.tee 5
                    if  ;; label = @9
                      local.get 8
                      i32.load offset=44
                      local.set 10
                      local.get 8
                      i32.load offset=40
                      local.set 11
                      local.get 8
                      i32.load offset=36
                      local.set 12
                      local.get 8
                      i32.load offset=32
                      local.set 7
                      local.get 9
                      i32.load offset=12
                      local.set 15
                      local.get 9
                      i32.load offset=8
                      local.set 16
                      local.get 9
                      i32.load offset=4
                      local.set 17
                      local.get 9
                      i32.load
                      br 1 (;@8;)
                    end
                    local.get 8
                    i32.const 32
                    i32.add
                    call $fn_449
                    local.set 7
                    local.get 9
                    call $fn_449
                  end
                  local.set 9
                  local.get 4
                  f32.load offset=24
                  local.set 35
                  local.get 4
                  f32.load offset=28
                  local.set 33
                  local.get 4
                  f32.load offset=16
                  local.set 28
                  local.get 4
                  f32.load offset=20
                  local.set 27
                  local.get 2
                  local.get 9
                  i32.store offset=8 align=1
                  local.get 2
                  local.get 27
                  local.get 26
                  f32.sub
                  local.tee 31
                  f32.store offset=4 align=1
                  local.get 2
                  local.get 28
                  local.get 26
                  f32.sub
                  local.tee 28
                  f32.store align=1
                  local.get 5
                  if (result i32)  ;; label = @8
                    local.get 2
                    local.get 15
                    i32.store offset=20 align=1
                    local.get 2
                    local.get 16
                    i32.store offset=16 align=1
                    local.get 2
                    local.get 17
                    i32.store offset=12 align=1
                    local.get 2
                    i32.const 24
                    i32.add
                  else
                    local.get 2
                    i32.const 12
                    i32.add
                  end
                  local.set 2
                  local.get 6
                  if  ;; label = @8
                    local.get 2
                    local.get 13
                    i32.store align=1
                    local.get 2
                    i32.const 4
                    i32.add
                    local.set 2
                  end
                  local.get 2
                  local.get 9
                  i32.store offset=8 align=1
                  local.get 2
                  local.get 26
                  local.get 33
                  f32.add
                  local.tee 27
                  f32.store offset=4 align=1
                  local.get 2
                  local.get 28
                  f32.store align=1
                  local.get 5
                  if (result i32)  ;; label = @8
                    local.get 2
                    local.get 15
                    i32.store offset=20 align=1
                    local.get 2
                    local.get 16
                    i32.store offset=16 align=1
                    local.get 2
                    local.get 17
                    i32.store offset=12 align=1
                    local.get 2
                    i32.const 24
                    i32.add
                  else
                    local.get 2
                    i32.const 12
                    i32.add
                  end
                  local.set 2
                  local.get 6
                  if  ;; label = @8
                    local.get 2
                    local.get 13
                    i32.store align=1
                    local.get 2
                    i32.const 4
                    i32.add
                    local.set 2
                  end
                  local.get 2
                  local.get 9
                  i32.store offset=8 align=1
                  local.get 2
                  local.get 27
                  f32.store offset=4 align=1
                  local.get 2
                  local.get 26
                  local.get 35
                  f32.add
                  local.tee 27
                  f32.store align=1
                  local.get 5
                  if (result i32)  ;; label = @8
                    local.get 2
                    local.get 15
                    i32.store offset=20 align=1
                    local.get 2
                    local.get 16
                    i32.store offset=16 align=1
                    local.get 2
                    local.get 17
                    i32.store offset=12 align=1
                    local.get 2
                    i32.const 24
                    i32.add
                  else
                    local.get 2
                    i32.const 12
                    i32.add
                  end
                  local.set 2
                  local.get 6
                  if  ;; label = @8
                    local.get 2
                    local.get 13
                    i32.store align=1
                    local.get 2
                    i32.const 4
                    i32.add
                    local.set 2
                  end
                  local.get 2
                  local.get 9
                  i32.store offset=8 align=1
                  local.get 2
                  local.get 31
                  f32.store offset=4 align=1
                  local.get 2
                  local.get 27
                  f32.store align=1
                  local.get 5
                  if (result i32)  ;; label = @8
                    local.get 2
                    local.get 15
                    i32.store offset=20 align=1
                    local.get 2
                    local.get 16
                    i32.store offset=16 align=1
                    local.get 2
                    local.get 17
                    i32.store offset=12 align=1
                    local.get 2
                    i32.const 24
                    i32.add
                  else
                    local.get 2
                    i32.const 12
                    i32.add
                  end
                  local.set 2
                  local.get 6
                  if  ;; label = @8
                    local.get 2
                    local.get 13
                    i32.store align=1
                    local.get 2
                    i32.const 4
                    i32.add
                    local.set 2
                  end
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 18
                      i32.const 1
                      i32.and
                      i32.eqz
                      if  ;; label = @10
                        local.get 4
                        f32.load offset=40
                        local.set 35
                        local.get 4
                        f32.load offset=44
                        local.set 33
                        local.get 4
                        f32.load offset=32
                        local.set 28
                        local.get 4
                        f32.load offset=36
                        local.set 27
                        local.get 2
                        local.get 9
                        i32.store offset=8 align=1
                        local.get 2
                        local.get 27
                        local.get 26
                        f32.sub
                        local.tee 31
                        f32.store offset=4 align=1
                        local.get 2
                        local.get 28
                        local.get 26
                        f32.sub
                        local.tee 28
                        f32.store align=1
                        local.get 5
                        if (result i32)  ;; label = @11
                          local.get 2
                          local.get 15
                          i32.store offset=20 align=1
                          local.get 2
                          local.get 16
                          i32.store offset=16 align=1
                          local.get 2
                          local.get 17
                          i32.store offset=12 align=1
                          local.get 2
                          i32.const 24
                          i32.add
                        else
                          local.get 2
                          i32.const 12
                          i32.add
                        end
                        local.set 2
                        local.get 6
                        if  ;; label = @11
                          local.get 2
                          local.get 13
                          i32.store align=1
                          local.get 2
                          i32.const 4
                          i32.add
                          local.set 2
                        end
                        local.get 2
                        local.get 9
                        i32.store offset=8 align=1
                        local.get 2
                        local.get 26
                        local.get 33
                        f32.add
                        local.tee 27
                        f32.store offset=4 align=1
                        local.get 2
                        local.get 28
                        f32.store align=1
                        local.get 5
                        if (result i32)  ;; label = @11
                          local.get 2
                          local.get 15
                          i32.store offset=20 align=1
                          local.get 2
                          local.get 16
                          i32.store offset=16 align=1
                          local.get 2
                          local.get 17
                          i32.store offset=12 align=1
                          local.get 2
                          i32.const 24
                          i32.add
                        else
                          local.get 2
                          i32.const 12
                          i32.add
                        end
                        local.set 2
                        local.get 6
                        if  ;; label = @11
                          local.get 2
                          local.get 13
                          i32.store align=1
                          local.get 2
                          i32.const 4
                          i32.add
                          local.set 2
                        end
                        local.get 2
                        local.get 9
                        i32.store offset=8 align=1
                        local.get 2
                        local.get 27
                        f32.store offset=4 align=1
                        local.get 2
                        local.get 26
                        local.get 35
                        f32.add
                        local.tee 26
                        f32.store align=1
                        local.get 5
                        if (result i32)  ;; label = @11
                          local.get 2
                          local.get 15
                          i32.store offset=20 align=1
                          local.get 2
                          local.get 16
                          i32.store offset=16 align=1
                          local.get 2
                          local.get 17
                          i32.store offset=12 align=1
                          local.get 2
                          i32.const 24
                          i32.add
                        else
                          local.get 2
                          i32.const 12
                          i32.add
                        end
                        local.set 2
                        local.get 6
                        if  ;; label = @11
                          local.get 2
                          local.get 13
                          i32.store align=1
                          local.get 2
                          i32.const 4
                          i32.add
                          local.set 2
                        end
                        local.get 2
                        local.get 9
                        i32.store offset=8 align=1
                        local.get 2
                        local.get 31
                        f32.store offset=4 align=1
                        local.get 2
                        local.get 26
                        f32.store align=1
                        local.get 5
                        if (result i32)  ;; label = @11
                          local.get 2
                          local.get 15
                          i32.store offset=20 align=1
                          local.get 2
                          local.get 16
                          i32.store offset=16 align=1
                          local.get 2
                          local.get 17
                          i32.store offset=12 align=1
                          local.get 2
                          i32.const 24
                          i32.add
                        else
                          local.get 2
                          i32.const 12
                          i32.add
                        end
                        local.set 2
                        local.get 6
                        if  ;; label = @11
                          local.get 2
                          local.get 13
                          i32.store align=1
                          local.get 2
                          i32.const 4
                          i32.add
                          local.set 2
                        end
                        local.get 4
                        f32.load offset=24
                        local.set 33
                        local.get 4
                        f32.load offset=28
                        local.set 31
                        local.get 4
                        f32.load offset=16
                        local.set 27
                        local.get 4
                        f32.load offset=20
                        local.set 26
                        local.get 2
                        local.get 7
                        i32.store offset=8 align=1
                        local.get 2
                        local.get 29
                        local.get 26
                        f32.add
                        local.tee 28
                        f32.store offset=4 align=1
                        local.get 2
                        local.get 29
                        local.get 27
                        f32.add
                        local.tee 27
                        f32.store align=1
                        local.get 5
                        if (result i32)  ;; label = @11
                          local.get 2
                          local.get 10
                          i32.store offset=20 align=1
                          local.get 2
                          local.get 11
                          i32.store offset=16 align=1
                          local.get 2
                          local.get 12
                          i32.store offset=12 align=1
                          local.get 2
                          i32.const 24
                          i32.add
                        else
                          local.get 2
                          i32.const 12
                          i32.add
                        end
                        local.set 2
                        local.get 6
                        if  ;; label = @11
                          local.get 2
                          local.get 30
                          f32.store align=1
                          local.get 2
                          i32.const 4
                          i32.add
                          local.set 2
                        end
                        local.get 2
                        local.get 7
                        i32.store offset=8 align=1
                        local.get 2
                        local.get 31
                        local.get 29
                        f32.sub
                        local.tee 26
                        f32.store offset=4 align=1
                        local.get 2
                        local.get 27
                        f32.store align=1
                        local.get 5
                        if (result i32)  ;; label = @11
                          local.get 2
                          local.get 10
                          i32.store offset=20 align=1
                          local.get 2
                          local.get 11
                          i32.store offset=16 align=1
                          local.get 2
                          local.get 12
                          i32.store offset=12 align=1
                          local.get 2
                          i32.const 24
                          i32.add
                        else
                          local.get 2
                          i32.const 12
                          i32.add
                        end
                        local.set 2
                        local.get 6
                        if  ;; label = @11
                          local.get 2
                          local.get 30
                          f32.store align=1
                          local.get 2
                          i32.const 4
                          i32.add
                          local.set 2
                        end
                        local.get 2
                        local.get 7
                        i32.store offset=8 align=1
                        local.get 2
                        local.get 26
                        f32.store offset=4 align=1
                        local.get 2
                        local.get 33
                        local.get 29
                        f32.sub
                        local.tee 26
                        f32.store align=1
                        local.get 5
                        if (result i32)  ;; label = @11
                          local.get 2
                          local.get 10
                          i32.store offset=20 align=1
                          local.get 2
                          local.get 11
                          i32.store offset=16 align=1
                          local.get 2
                          local.get 12
                          i32.store offset=12 align=1
                          local.get 2
                          i32.const 24
                          i32.add
                        else
                          local.get 2
                          i32.const 12
                          i32.add
                        end
                        local.set 2
                        local.get 6
                        if  ;; label = @11
                          local.get 2
                          local.get 30
                          f32.store align=1
                          local.get 2
                          i32.const 4
                          i32.add
                          local.set 2
                        end
                        local.get 2
                        local.get 7
                        i32.store offset=8 align=1
                        local.get 2
                        local.get 28
                        f32.store offset=4 align=1
                        local.get 2
                        local.get 26
                        f32.store align=1
                        local.get 5
                        if (result i32)  ;; label = @11
                          local.get 2
                          local.get 10
                          i32.store offset=20 align=1
                          local.get 2
                          local.get 11
                          i32.store offset=16 align=1
                          local.get 2
                          local.get 12
                          i32.store offset=12 align=1
                          local.get 2
                          i32.const 24
                          i32.add
                        else
                          local.get 2
                          i32.const 12
                          i32.add
                        end
                        local.set 2
                        local.get 6
                        if  ;; label = @11
                          local.get 2
                          local.get 30
                          f32.store align=1
                          local.get 2
                          i32.const 4
                          i32.add
                          local.set 2
                        end
                        local.get 4
                        f32.load offset=40
                        local.set 33
                        local.get 4
                        f32.load offset=44
                        local.set 31
                        local.get 4
                        f32.load offset=32
                        local.set 27
                        local.get 4
                        f32.load offset=36
                        local.set 26
                        local.get 2
                        local.get 7
                        i32.store offset=8 align=1
                        local.get 2
                        local.get 29
                        local.get 26
                        f32.add
                        local.tee 28
                        f32.store offset=4 align=1
                        local.get 2
                        local.get 29
                        local.get 27
                        f32.add
                        local.tee 27
                        f32.store align=1
                        local.get 5
                        if (result i32)  ;; label = @11
                          local.get 2
                          local.get 10
                          i32.store offset=20 align=1
                          local.get 2
                          local.get 11
                          i32.store offset=16 align=1
                          local.get 2
                          local.get 12
                          i32.store offset=12 align=1
                          local.get 2
                          i32.const 24
                          i32.add
                        else
                          local.get 2
                          i32.const 12
                          i32.add
                        end
                        local.set 2
                        local.get 6
                        if  ;; label = @11
                          local.get 2
                          local.get 30
                          f32.store align=1
                          local.get 2
                          i32.const 4
                          i32.add
                          local.set 2
                        end
                        local.get 2
                        local.get 7
                        i32.store offset=8 align=1
                        local.get 2
                        local.get 31
                        local.get 29
                        f32.sub
                        local.tee 26
                        f32.store offset=4 align=1
                        local.get 2
                        local.get 27
                        f32.store align=1
                        local.get 5
                        if (result i32)  ;; label = @11
                          local.get 2
                          local.get 10
                          i32.store offset=20 align=1
                          local.get 2
                          local.get 11
                          i32.store offset=16 align=1
                          local.get 2
                          local.get 12
                          i32.store offset=12 align=1
                          local.get 2
                          i32.const 24
                          i32.add
                        else
                          local.get 2
                          i32.const 12
                          i32.add
                        end
                        local.set 2
                        local.get 6
                        if  ;; label = @11
                          local.get 2
                          local.get 30
                          f32.store align=1
                          local.get 2
                          i32.const 4
                          i32.add
                          local.set 2
                        end
                        local.get 2
                        local.get 7
                        i32.store offset=8 align=1
                        local.get 2
                        local.get 26
                        f32.store offset=4 align=1
                        local.get 2
                        local.get 33
                        local.get 29
                        f32.sub
                        local.tee 26
                        f32.store align=1
                        local.get 5
                        if (result i32)  ;; label = @11
                          local.get 2
                          local.get 10
                          i32.store offset=20 align=1
                          local.get 2
                          local.get 11
                          i32.store offset=16 align=1
                          local.get 2
                          local.get 12
                          i32.store offset=12 align=1
                          local.get 2
                          i32.const 24
                          i32.add
                        else
                          local.get 2
                          i32.const 12
                          i32.add
                        end
                        local.set 2
                        local.get 6
                        if  ;; label = @11
                          local.get 2
                          local.get 30
                          f32.store align=1
                          local.get 2
                          i32.const 4
                          i32.add
                          local.set 2
                        end
                        local.get 2
                        local.get 7
                        i32.store offset=8 align=1
                        local.get 2
                        local.get 28
                        f32.store offset=4 align=1
                        local.get 2
                        local.get 26
                        f32.store align=1
                        local.get 5
                        i32.eqz
                        if  ;; label = @11
                          local.get 2
                          i32.const 12
                          i32.add
                          local.set 2
                          local.get 6
                          br_if 2 (;@9;)
                          br 3 (;@8;)
                        end
                        local.get 2
                        local.get 10
                        i32.store offset=20 align=1
                        local.get 2
                        local.get 11
                        i32.store offset=16 align=1
                        local.get 2
                        local.get 12
                        i32.store offset=12 align=1
                        local.get 2
                        i32.const 24
                        i32.add
                        local.set 2
                        local.get 6
                        br_if 1 (;@9;)
                        br 2 (;@8;)
                      end
                      local.get 4
                      f32.load offset=24
                      local.set 33
                      local.get 4
                      f32.load offset=28
                      local.set 31
                      local.get 4
                      f32.load offset=16
                      local.set 27
                      local.get 4
                      f32.load offset=20
                      local.set 26
                      local.get 2
                      local.get 7
                      i32.store offset=8 align=1
                      local.get 2
                      local.get 29
                      local.get 26
                      f32.add
                      local.tee 28
                      f32.store offset=4 align=1
                      local.get 2
                      local.get 29
                      local.get 27
                      f32.add
                      local.tee 27
                      f32.store align=1
                      local.get 5
                      if (result i32)  ;; label = @10
                        local.get 2
                        local.get 10
                        i32.store offset=20 align=1
                        local.get 2
                        local.get 11
                        i32.store offset=16 align=1
                        local.get 2
                        local.get 12
                        i32.store offset=12 align=1
                        local.get 2
                        i32.const 24
                        i32.add
                      else
                        local.get 2
                        i32.const 12
                        i32.add
                      end
                      local.set 2
                      local.get 6
                      if  ;; label = @10
                        local.get 2
                        local.get 30
                        f32.store align=1
                        local.get 2
                        i32.const 4
                        i32.add
                        local.set 2
                      end
                      local.get 2
                      local.get 7
                      i32.store offset=8 align=1
                      local.get 2
                      local.get 31
                      local.get 29
                      f32.sub
                      local.tee 26
                      f32.store offset=4 align=1
                      local.get 2
                      local.get 27
                      f32.store align=1
                      local.get 5
                      if (result i32)  ;; label = @10
                        local.get 2
                        local.get 10
                        i32.store offset=20 align=1
                        local.get 2
                        local.get 11
                        i32.store offset=16 align=1
                        local.get 2
                        local.get 12
                        i32.store offset=12 align=1
                        local.get 2
                        i32.const 24
                        i32.add
                      else
                        local.get 2
                        i32.const 12
                        i32.add
                      end
                      local.set 2
                      local.get 6
                      if  ;; label = @10
                        local.get 2
                        local.get 30
                        f32.store align=1
                        local.get 2
                        i32.const 4
                        i32.add
                        local.set 2
                      end
                      local.get 2
                      local.get 7
                      i32.store offset=8 align=1
                      local.get 2
                      local.get 26
                      f32.store offset=4 align=1
                      local.get 2
                      local.get 33
                      local.get 29
                      f32.sub
                      local.tee 26
                      f32.store align=1
                      local.get 5
                      if (result i32)  ;; label = @10
                        local.get 2
                        local.get 10
                        i32.store offset=20 align=1
                        local.get 2
                        local.get 11
                        i32.store offset=16 align=1
                        local.get 2
                        local.get 12
                        i32.store offset=12 align=1
                        local.get 2
                        i32.const 24
                        i32.add
                      else
                        local.get 2
                        i32.const 12
                        i32.add
                      end
                      local.set 2
                      local.get 6
                      if  ;; label = @10
                        local.get 2
                        local.get 30
                        f32.store align=1
                        local.get 2
                        i32.const 4
                        i32.add
                        local.set 2
                      end
                      local.get 2
                      local.get 7
                      i32.store offset=8 align=1
                      local.get 2
                      local.get 28
                      f32.store offset=4 align=1
                      local.get 2
                      local.get 26
                      f32.store align=1
                      local.get 5
                      if (result i32)  ;; label = @10
                        local.get 2
                        local.get 10
                        i32.store offset=20 align=1
                        local.get 2
                        local.get 11
                        i32.store offset=16 align=1
                        local.get 2
                        local.get 12
                        i32.store offset=12 align=1
                        local.get 2
                        i32.const 24
                        i32.add
                      else
                        local.get 2
                        i32.const 12
                        i32.add
                      end
                      local.set 2
                      local.get 6
                      i32.eqz
                      br_if 1 (;@8;)
                    end
                    local.get 2
                    local.get 30
                    f32.store align=1
                    local.get 2
                    i32.const 4
                    i32.add
                    local.set 2
                  end
                  block (result i32)  ;; label = @8
                    block  ;; label = @9
                      local.get 3
                      i32.const 1
                      i32.and
                      i32.eqz
                      if  ;; label = @10
                        local.get 4
                        f32.load offset=56
                        local.set 33
                        local.get 4
                        f32.load offset=60
                        local.set 31
                        local.get 4
                        f32.load offset=48
                        local.set 27
                        local.get 4
                        f32.load offset=52
                        local.set 26
                        local.get 2
                        local.get 7
                        i32.store offset=8 align=1
                        local.get 2
                        local.get 26
                        local.get 29
                        f32.sub
                        local.tee 28
                        f32.store offset=4 align=1
                        local.get 2
                        local.get 27
                        local.get 29
                        f32.sub
                        local.tee 27
                        f32.store align=1
                        local.get 5
                        if (result i32)  ;; label = @11
                          local.get 2
                          local.get 10
                          i32.store offset=20 align=1
                          local.get 2
                          local.get 11
                          i32.store offset=16 align=1
                          local.get 2
                          local.get 12
                          i32.store offset=12 align=1
                          local.get 2
                          i32.const 24
                          i32.add
                        else
                          local.get 2
                          i32.const 12
                          i32.add
                        end
                        local.set 2
                        local.get 6
                        if  ;; label = @11
                          local.get 2
                          local.get 30
                          f32.store align=1
                          local.get 2
                          i32.const 4
                          i32.add
                          local.set 2
                        end
                        local.get 2
                        local.get 7
                        i32.store offset=8 align=1
                        local.get 2
                        local.get 29
                        local.get 31
                        f32.add
                        local.tee 26
                        f32.store offset=4 align=1
                        local.get 2
                        local.get 27
                        f32.store align=1
                        local.get 5
                        if (result i32)  ;; label = @11
                          local.get 2
                          local.get 10
                          i32.store offset=20 align=1
                          local.get 2
                          local.get 11
                          i32.store offset=16 align=1
                          local.get 2
                          local.get 12
                          i32.store offset=12 align=1
                          local.get 2
                          i32.const 24
                          i32.add
                        else
                          local.get 2
                          i32.const 12
                          i32.add
                        end
                        local.set 2
                        local.get 6
                        if  ;; label = @11
                          local.get 2
                          local.get 30
                          f32.store align=1
                          local.get 2
                          i32.const 4
                          i32.add
                          local.set 2
                        end
                        local.get 2
                        local.get 7
                        i32.store offset=8 align=1
                        local.get 2
                        local.get 26
                        f32.store offset=4 align=1
                        local.get 2
                        local.get 29
                        local.get 33
                        f32.add
                        local.tee 26
                        f32.store align=1
                        local.get 5
                        if (result i32)  ;; label = @11
                          local.get 2
                          local.get 10
                          i32.store offset=20 align=1
                          local.get 2
                          local.get 11
                          i32.store offset=16 align=1
                          local.get 2
                          local.get 12
                          i32.store offset=12 align=1
                          local.get 2
                          i32.const 24
                          i32.add
                        else
                          local.get 2
                          i32.const 12
                          i32.add
                        end
                        local.set 2
                        local.get 6
                        if  ;; label = @11
                          local.get 2
                          local.get 30
                          f32.store align=1
                          local.get 2
                          i32.const 4
                          i32.add
                          local.set 2
                        end
                        local.get 2
                        local.get 7
                        i32.store offset=8 align=1
                        local.get 2
                        local.get 28
                        f32.store offset=4 align=1
                        local.get 2
                        local.get 26
                        f32.store align=1
                        local.get 5
                        if (result i32)  ;; label = @11
                          local.get 2
                          local.get 10
                          i32.store offset=20 align=1
                          local.get 2
                          local.get 11
                          i32.store offset=16 align=1
                          local.get 2
                          local.get 12
                          i32.store offset=12 align=1
                          local.get 2
                          i32.const 24
                          i32.add
                        else
                          local.get 2
                          i32.const 12
                          i32.add
                        end
                        local.set 7
                        local.get 6
                        if  ;; label = @11
                          local.get 7
                          local.get 30
                          f32.store align=1
                          local.get 7
                          i32.const 4
                          i32.add
                          local.set 7
                        end
                        local.get 4
                        f32.load offset=60
                        local.get 32
                        f32.sub
                        local.set 29
                        local.get 32
                        local.get 4
                        f32.load offset=52
                        f32.add
                        local.set 26
                        f32.const 0x0p+0 (;=0;)
                        local.set 31
                        local.get 32
                        local.get 4
                        f32.load offset=48
                        f32.add
                        local.tee 28
                        local.get 4
                        f32.load offset=56
                        local.get 32
                        f32.sub
                        local.tee 27
                        f32.gt
                        if  ;; label = @11
                          local.get 28
                          local.get 27
                          f32.sub
                          local.get 32
                          local.get 32
                          f32.add
                          f32.div
                          local.set 31
                          local.get 28
                          f64.promote_f32
                          local.get 27
                          f64.promote_f32
                          f64.add
                          f64.const 0x1p-1 (;=0.5;)
                          f64.mul
                          f32.demote_f64
                          local.tee 27
                          local.set 28
                        end
                        local.get 26
                        local.get 29
                        f32.gt
                        if  ;; label = @11
                          local.get 31
                          local.get 26
                          local.get 29
                          f32.sub
                          local.get 32
                          local.get 32
                          f32.add
                          f32.div
                          local.tee 32
                          local.get 31
                          local.get 32
                          f32.gt
                          select
                          local.set 31
                          local.get 26
                          f64.promote_f32
                          local.get 29
                          f64.promote_f32
                          f64.add
                          f64.const 0x1p-1 (;=0.5;)
                          f64.mul
                          f32.demote_f64
                          local.tee 26
                          local.set 29
                        end
                        local.get 31
                        f32.const 0x0p+0 (;=0;)
                        f32.gt
                        if  ;; label = @11
                          local.get 34
                          local.get 30
                          local.get 31
                          f32.mul
                          local.get 34
                          f32.const 0x1p+0 (;=1;)
                          local.get 31
                          f32.sub
                          f32.mul
                          f32.add
                          f32.add
                          local.set 34
                        end
                        block  ;; label = @11
                          local.get 6
                          i32.eqz
                          if  ;; label = @12
                            local.get 8
                            local.get 34
                            f32x4.splat
                            local.get 4
                            v128.load align=4
                            f32x4.mul
                            v128.store offset=32
                            br 1 (;@11;)
                          end
                          local.get 8
                          local.get 4
                          v128.load align=4
                          v128.store offset=32
                        end
                        block (result i32)  ;; label = @11
                          local.get 5
                          i32.eqz
                          if  ;; label = @12
                            local.get 7
                            local.get 8
                            i32.const 32
                            i32.add
                            call $fn_449
                            local.tee 2
                            i32.store offset=8 align=1
                            local.get 7
                            local.get 26
                            f32.store offset=4 align=1
                            local.get 7
                            local.get 28
                            f32.store align=1
                            local.get 7
                            i32.const 12
                            i32.add
                            br 1 (;@11;)
                          end
                          local.get 8
                          i32.load offset=32
                          local.set 2
                          local.get 8
                          i32.load offset=36
                          local.set 22
                          local.get 8
                          i32.load offset=40
                          local.set 23
                          local.get 8
                          i32.load offset=44
                          local.set 24
                          local.get 7
                          local.get 8
                          v128.load offset=32
                          v128.store offset=8 align=1
                          local.get 7
                          local.get 26
                          f32.store offset=4 align=1
                          local.get 7
                          local.get 28
                          f32.store align=1
                          local.get 7
                          i32.const 24
                          i32.add
                        end
                        local.set 3
                        local.get 6
                        if  ;; label = @11
                          local.get 3
                          local.get 34
                          f32.store align=1
                          local.get 3
                          i32.const 4
                          i32.add
                          local.set 3
                        end
                        local.get 3
                        local.get 2
                        i32.store offset=8 align=1
                        local.get 3
                        local.get 29
                        f32.store offset=4 align=1
                        local.get 3
                        local.get 28
                        f32.store align=1
                        local.get 5
                        if (result i32)  ;; label = @11
                          local.get 3
                          local.get 24
                          i32.store offset=20 align=1
                          local.get 3
                          local.get 23
                          i32.store offset=16 align=1
                          local.get 3
                          local.get 22
                          i32.store offset=12 align=1
                          local.get 3
                          i32.const 24
                          i32.add
                        else
                          local.get 3
                          i32.const 12
                          i32.add
                        end
                        local.set 3
                        local.get 6
                        if  ;; label = @11
                          local.get 3
                          local.get 34
                          f32.store align=1
                          local.get 3
                          i32.const 4
                          i32.add
                          local.set 3
                        end
                        local.get 3
                        local.get 2
                        i32.store offset=8 align=1
                        local.get 3
                        local.get 29
                        f32.store offset=4 align=1
                        local.get 3
                        local.get 27
                        f32.store align=1
                        local.get 5
                        if (result i32)  ;; label = @11
                          local.get 3
                          local.get 24
                          i32.store offset=20 align=1
                          local.get 3
                          local.get 23
                          i32.store offset=16 align=1
                          local.get 3
                          local.get 22
                          i32.store offset=12 align=1
                          local.get 3
                          i32.const 24
                          i32.add
                        else
                          local.get 3
                          i32.const 12
                          i32.add
                        end
                        local.set 3
                        local.get 6
                        if  ;; label = @11
                          local.get 3
                          local.get 34
                          f32.store align=1
                          local.get 3
                          i32.const 4
                          i32.add
                          local.set 3
                        end
                        local.get 3
                        local.get 2
                        i32.store offset=8 align=1
                        local.get 3
                        local.get 26
                        f32.store offset=4 align=1
                        local.get 3
                        local.get 27
                        f32.store align=1
                        local.get 5
                        if (result i32)  ;; label = @11
                          local.get 3
                          local.get 24
                          i32.store offset=20 align=1
                          local.get 3
                          local.get 23
                          i32.store offset=16 align=1
                          local.get 3
                          local.get 22
                          i32.store offset=12 align=1
                          local.get 3
                          i32.const 24
                          i32.add
                        else
                          local.get 3
                          i32.const 12
                          i32.add
                        end
                        local.tee 2
                        local.get 6
                        i32.eqz
                        br_if 2 (;@8;)
                        drop
                        local.get 2
                        local.get 34
                        f32.store align=1
                        br 1 (;@9;)
                      end
                      local.get 4
                      i32.load offset=60
                      local.set 18
                      local.get 4
                      i32.load offset=56
                      local.set 19
                      local.get 4
                      i32.load offset=48
                      local.set 13
                      local.get 4
                      i32.load offset=52
                      local.set 9
                      local.get 2
                      local.get 7
                      i32.store offset=8 align=1
                      local.get 2
                      local.get 9
                      i32.store offset=4 align=1
                      local.get 2
                      local.get 13
                      i32.store align=1
                      local.get 5
                      if (result i32)  ;; label = @10
                        local.get 2
                        local.get 10
                        i32.store offset=20 align=1
                        local.get 2
                        local.get 11
                        i32.store offset=16 align=1
                        local.get 2
                        local.get 12
                        i32.store offset=12 align=1
                        local.get 2
                        i32.const 24
                        i32.add
                      else
                        local.get 2
                        i32.const 12
                        i32.add
                      end
                      local.set 2
                      local.get 6
                      if  ;; label = @10
                        local.get 2
                        local.get 30
                        f32.store align=1
                        local.get 2
                        i32.const 4
                        i32.add
                        local.set 2
                      end
                      local.get 2
                      local.get 7
                      i32.store offset=8 align=1
                      local.get 2
                      local.get 18
                      i32.store offset=4 align=1
                      local.get 2
                      local.get 13
                      i32.store align=1
                      local.get 5
                      if (result i32)  ;; label = @10
                        local.get 2
                        local.get 10
                        i32.store offset=20 align=1
                        local.get 2
                        local.get 11
                        i32.store offset=16 align=1
                        local.get 2
                        local.get 12
                        i32.store offset=12 align=1
                        local.get 2
                        i32.const 24
                        i32.add
                      else
                        local.get 2
                        i32.const 12
                        i32.add
                      end
                      local.set 2
                      local.get 6
                      if  ;; label = @10
                        local.get 2
                        local.get 30
                        f32.store align=1
                        local.get 2
                        i32.const 4
                        i32.add
                        local.set 2
                      end
                      local.get 2
                      local.get 7
                      i32.store offset=8 align=1
                      local.get 2
                      local.get 18
                      i32.store offset=4 align=1
                      local.get 2
                      local.get 19
                      i32.store align=1
                      local.get 5
                      if (result i32)  ;; label = @10
                        local.get 2
                        local.get 10
                        i32.store offset=20 align=1
                        local.get 2
                        local.get 11
                        i32.store offset=16 align=1
                        local.get 2
                        local.get 12
                        i32.store offset=12 align=1
                        local.get 2
                        i32.const 24
                        i32.add
                      else
                        local.get 2
                        i32.const 12
                        i32.add
                      end
                      local.set 2
                      local.get 6
                      if  ;; label = @10
                        local.get 2
                        local.get 30
                        f32.store align=1
                        local.get 2
                        i32.const 4
                        i32.add
                        local.set 2
                      end
                      local.get 2
                      local.get 7
                      i32.store offset=8 align=1
                      local.get 2
                      local.get 9
                      i32.store offset=4 align=1
                      local.get 2
                      local.get 19
                      i32.store align=1
                      local.get 5
                      if (result i32)  ;; label = @10
                        local.get 2
                        local.get 10
                        i32.store offset=20 align=1
                        local.get 2
                        local.get 11
                        i32.store offset=16 align=1
                        local.get 2
                        local.get 12
                        i32.store offset=12 align=1
                        local.get 2
                        i32.const 24
                        i32.add
                      else
                        local.get 2
                        i32.const 12
                        i32.add
                      end
                      local.set 2
                      local.get 6
                      if  ;; label = @10
                        local.get 2
                        local.get 30
                        f32.store align=1
                        local.get 2
                        i32.const 4
                        i32.add
                        local.set 2
                      end
                      local.get 4
                      i32.load offset=60
                      local.set 18
                      local.get 4
                      i32.load offset=56
                      local.set 19
                      local.get 4
                      i32.load offset=48
                      local.set 13
                      local.get 4
                      i32.load offset=52
                      local.set 9
                      local.get 2
                      local.get 7
                      i32.store offset=8 align=1
                      local.get 2
                      local.get 9
                      i32.store offset=4 align=1
                      local.get 2
                      local.get 13
                      i32.store align=1
                      local.get 5
                      if (result i32)  ;; label = @10
                        local.get 2
                        local.get 10
                        i32.store offset=20 align=1
                        local.get 2
                        local.get 11
                        i32.store offset=16 align=1
                        local.get 2
                        local.get 12
                        i32.store offset=12 align=1
                        local.get 2
                        i32.const 24
                        i32.add
                      else
                        local.get 2
                        i32.const 12
                        i32.add
                      end
                      local.set 3
                      local.get 6
                      if  ;; label = @10
                        local.get 3
                        local.get 30
                        f32.store align=1
                        local.get 3
                        i32.const 4
                        i32.add
                        local.set 3
                      end
                      local.get 3
                      local.get 7
                      i32.store offset=8 align=1
                      local.get 3
                      local.get 18
                      i32.store offset=4 align=1
                      local.get 3
                      local.get 13
                      i32.store align=1
                      local.get 5
                      if (result i32)  ;; label = @10
                        local.get 3
                        local.get 10
                        i32.store offset=20 align=1
                        local.get 3
                        local.get 11
                        i32.store offset=16 align=1
                        local.get 3
                        local.get 12
                        i32.store offset=12 align=1
                        local.get 3
                        i32.const 24
                        i32.add
                      else
                        local.get 3
                        i32.const 12
                        i32.add
                      end
                      local.set 3
                      local.get 6
                      if  ;; label = @10
                        local.get 3
                        local.get 30
                        f32.store align=1
                        local.get 3
                        i32.const 4
                        i32.add
                        local.set 3
                      end
                      local.get 3
                      local.get 7
                      i32.store offset=8 align=1
                      local.get 3
                      local.get 18
                      i32.store offset=4 align=1
                      local.get 3
                      local.get 19
                      i32.store align=1
                      local.get 5
                      if (result i32)  ;; label = @10
                        local.get 3
                        local.get 10
                        i32.store offset=20 align=1
                        local.get 3
                        local.get 11
                        i32.store offset=16 align=1
                        local.get 3
                        local.get 12
                        i32.store offset=12 align=1
                        local.get 3
                        i32.const 24
                        i32.add
                      else
                        local.get 3
                        i32.const 12
                        i32.add
                      end
                      local.set 3
                      local.get 6
                      if  ;; label = @10
                        local.get 3
                        local.get 30
                        f32.store align=1
                        local.get 3
                        i32.const 4
                        i32.add
                        local.set 3
                      end
                      local.get 3
                      local.get 7
                      i32.store offset=8 align=1
                      local.get 3
                      local.get 9
                      i32.store offset=4 align=1
                      local.get 3
                      local.get 19
                      i32.store align=1
                      local.get 5
                      if (result i32)  ;; label = @10
                        local.get 3
                        local.get 10
                        i32.store offset=20 align=1
                        local.get 3
                        local.get 11
                        i32.store offset=16 align=1
                        local.get 3
                        local.get 12
                        i32.store offset=12 align=1
                        local.get 3
                        i32.const 24
                        i32.add
                      else
                        local.get 3
                        i32.const 12
                        i32.add
                      end
                      local.tee 2
                      local.get 6
                      i32.eqz
                      br_if 1 (;@8;)
                      drop
                      local.get 2
                      local.get 30
                      f32.store align=1
                    end
                    local.get 2
                    i32.const 4
                    i32.add
                  end
                  local.set 2
                  local.get 21
                  i32.const 1
                  i32.add
                  local.tee 21
                  local.get 20
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              local.get 0
              local.get 25
              i32.load offset=4
              i32.store offset=172
              br 1 (;@4;)
            end
            i32.const 116476
            i32.const 0
            call $fn_231
          end
          local.get 14
          i32.const 0
          i32.ne
        end
        local.set 3
        local.get 8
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
        call $fn_241
      end
      local.get 8
      i32.const 48
      i32.add
      global.set 0
      local.get 3
      return
    end
    unreachable)
  ;; Function 12869
  ;; Public source: skgpu::ganesh::StrokeRectOp::(anonymous namespace)::AAStrokeRectOp::onCreateProgramInfo(GrCaps const*, SkArenaAlloc*, GrSurfaceProxyView const&, bool, GrAppliedClip&&, GrDstProxyView const&, GrXferBarrierFlags, GrLoadOp) | src/gpu/ganesh/ops/StrokeRectOp.cpp | match: exact
  ;; Initial table slot: 7561
  (func $fn_12869 (type 21) (param i32 i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 9
    global.set 0
    local.get 0
    i32.load8_u offset=41
    local.set 10
    local.get 9
    i32.const 2
    i32.const 1
    local.get 0
    i32.load8_u offset=181
    select
    i32.store offset=28
    local.get 9
    i32.const 863500
    v128.load align=4
    v128.store offset=32 align=4
    local.get 9
    i32.const 255
    i32.store8 offset=24
    local.get 9
    i32.const 4
    i32.const 0
    i32.const 2
    local.get 10
    i32.const 8
    i32.and
    select
    local.get 4
    select
    i32.store offset=20
    local.get 9
    i32.const 0
    i32.store offset=16
    local.get 9
    local.get 10
    i32.const 2
    i32.shr_u
    i32.const 1
    i32.and
    i32.store offset=12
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
      i32.const 132
      i32.add
      call $fn_3782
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
      call $fn_1162
      i32.store offset=176
    end
    local.get 9
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 12870
  ;; Public source: skgpu::ganesh::StrokeRectOp::(anonymous namespace)::AAStrokeRectOp::finalize(GrCaps const&, GrAppliedClip const*, GrClampType) | src/gpu/ganesh/ops/StrokeRectOp.cpp | match: exact
  ;; Initial table slot: 7558
  (func $fn_12870 (type 9) (param i32 i32 i32 i32 i32)
    (local i32)
    local.get 1
    i32.load offset=124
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
    i32.load offset=120
    local.get 5
    i32.const 76
    i32.mul
    i32.add
    i32.const 76
    i32.sub
    local.get 1
    i32.const 181
    i32.add
    call $fn_1268)
  ;; Function 12871
  ;; Public source: skgpu::ganesh::StrokeRectOp::(anonymous namespace)::AAStrokeRectOp::onCombineIfPossible(GrOp*, SkArenaAlloc*, GrCaps const&) | src/gpu/ganesh/ops/StrokeRectOp.cpp | match: exact
  ;; Initial table slot: 7556
  (func $fn_12871 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 5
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
      call $fn_991
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load8_u offset=180
      local.get 1
      i32.load8_u offset=180
      i32.ne
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 0
        local.get 1
        i32.eq
        br_if 0 (;@2;)
        local.get 0
        i32.load8_u offset=41
        i32.const 4
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.const 132
        i32.add
        local.get 1
        i32.const 132
        i32.add
        i32.const 36
        call $fn_219
        br_if 1 (;@1;)
      end
      local.get 1
      i32.load offset=120
      local.set 7
      block  ;; label = @2
        local.get 1
        i32.load offset=124
        local.tee 3
        local.get 0
        i32.load offset=128
        i32.const 1
        i32.shr_u
        local.get 0
        i32.load offset=124
        local.tee 2
        i32.sub
        i32.le_s
        if  ;; label = @3
          local.get 0
          i32.load offset=120
          local.set 4
          br 1 (;@2;)
        end
        i32.const 56512727
        local.get 2
        i32.sub
        local.get 3
        i32.lt_s
        if  ;; label = @3
          call $fn_230
          local.get 0
          i32.load offset=124
          local.set 2
        end
        local.get 5
        i64.const 56512727
        i64.store offset=24
        local.get 5
        i32.const 76
        i32.store offset=16
        local.get 5
        i32.const 8
        i32.add
        local.get 5
        i32.const 16
        i32.add
        local.get 2
        local.get 3
        i32.add
        f64.const 0x1.8p+0 (;=1.5;)
        call $fn_220
        local.get 5
        i32.load offset=12
        local.set 8
        local.get 5
        i32.load offset=8
        local.set 4
        block  ;; label = @3
          local.get 0
          i32.load offset=124
          i32.const 76
          i32.mul
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 4
          local.get 0
          i32.load offset=120
          local.get 2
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
        local.get 4
        i32.store offset=120
        local.get 0
        local.get 8
        i32.const 76
        i32.div_u
        i32.const 1
        i32.shl
        i32.const 1
        i32.or
        i32.store offset=128
        local.get 0
        i32.load offset=124
        local.set 2
      end
      local.get 0
      local.get 2
      local.get 3
      i32.add
      i32.store offset=124
      block  ;; label = @2
        local.get 3
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 4
        local.get 2
        i32.const 76
        i32.mul
        i32.add
        local.set 4
        i32.const 0
        local.set 8
        i32.const 0
        local.set 2
        local.get 3
        i32.const 4
        i32.ge_u
        if  ;; label = @3
          local.get 3
          i32.const 2147483644
          i32.and
          local.set 10
          loop  ;; label = @4
            local.get 4
            local.get 2
            i32.const 76
            i32.mul
            local.tee 6
            i32.add
            local.get 6
            local.get 7
            i32.add
            i32.const 76
            memory.copy
            local.get 4
            local.get 2
            i32.const 1
            i32.or
            i32.const 76
            i32.mul
            local.tee 6
            i32.add
            local.get 6
            local.get 7
            i32.add
            i32.const 76
            memory.copy
            local.get 4
            local.get 2
            i32.const 2
            i32.or
            i32.const 76
            i32.mul
            local.tee 6
            i32.add
            local.get 6
            local.get 7
            i32.add
            i32.const 76
            memory.copy
            local.get 4
            local.get 2
            i32.const 3
            i32.or
            i32.const 76
            i32.mul
            local.tee 6
            i32.add
            local.get 6
            local.get 7
            i32.add
            i32.const 76
            memory.copy
            local.get 2
            i32.const 4
            i32.add
            local.set 2
            local.get 9
            i32.const 4
            i32.add
            local.tee 9
            local.get 10
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 3
        i32.const 3
        i32.and
        local.tee 3
        i32.eqz
        br_if 0 (;@2;)
        loop  ;; label = @3
          local.get 4
          local.get 2
          i32.const 76
          i32.mul
          local.tee 9
          i32.add
          local.get 7
          local.get 9
          i32.add
          i32.const 76
          memory.copy
          local.get 2
          i32.const 1
          i32.add
          local.set 2
          local.get 8
          i32.const 1
          i32.add
          local.tee 8
          local.get 3
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 0
      local.get 0
      i32.load8_u offset=181
      local.get 1
      i32.load8_u offset=181
      i32.or
      i32.store8 offset=181
      i32.const 0
      local.set 2
    end
    local.get 5
    i32.const 32
    i32.add
    global.set 0
    local.get 2)
  ;; Function 12872
  ;; Public source: skgpu::ganesh::StrokeRectOp::(anonymous namespace)::AAStrokeRectOp::visitProxies(std::__2::function<void (GrSurfaceProxy*, skgpu::Mipmapped)> const&) const | src/gpu/ganesh/ops/StrokeRectOp.cpp | match: exact
  ;; Initial table slot: 7555
  (func $fn_12872 (type 2) (param i32 i32)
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
    i32.load offset=36
    local.tee 0
    if  ;; label = @1
      local.get 0
      local.get 1
      call $fn_596
    end)
  ;; Function 12873
  ;; Public source: skgpu::ganesh::StrokeRectOp::(anonymous namespace)::AAStrokeRectOp::name() const | src/gpu/ganesh/ops/StrokeRectOp.cpp | match: exact
  ;; Initial table slot: 7554
  (func $fn_12873 (type 1) (param i32) (result i32)
    i32.const 31747)
  ;; Function 12874
  ;; Public source: portable::max_imm_float(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 617
  (func $fn_12874 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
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
    f32x4.pmax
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
  ;; Function 12875
  ;; Public source: skgpu::ganesh::StrokeRectOp::(anonymous namespace)::AAStrokeRectOp::~AAStrokeRectOp() | match: likely
  ;; Initial table slot: 7553
  (func $fn_12875 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.load8_u offset=128
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=120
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
  ;; Function 12876
  ;; Public source: skgpu::ganesh::StrokeRectOp::(anonymous namespace)::AAStrokeRectOp::~AAStrokeRectOp() | src/gpu/ganesh/ops/StrokeRectOp.cpp | match: exact
  ;; Initial table slot: 7552
  (func $fn_12876 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.load8_u offset=128
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=120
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
  ;; Function 12877
  ;; Public source: DefaultGeoProc::Impl::onEmitCode(GrGeometryProcessor::ProgramImpl::EmitArgs&, GrGeometryProcessor::ProgramImpl::GrGPArgs*) | src/gpu/ganesh/GrDefaultGeoProcFactory.cpp | match: close
  ;; Initial table slot: 7551
  (func $fn_12877 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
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
    local.set 8
    local.get 1
    i32.load offset=4
    local.set 5
    local.get 1
    i32.load offset=8
    local.tee 12
    local.get 1
    i32.load offset=20
    local.tee 4
    call $fn_597
    local.get 5
    i32.load
    i32.const 12
    i32.sub
    i32.load
    local.set 6
    local.get 4
    i32.load offset=208
    local.set 13
    local.get 3
    local.get 1
    i32.load offset=24
    i32.store offset=144
    local.get 5
    local.get 6
    i32.add
    i32.const 84103
    local.get 3
    i32.const 144
    i32.add
    call $fn_213
    block  ;; label = @1
      block  ;; label = @2
        local.get 13
        i32.const 16
        i32.and
        local.tee 14
        i32.eqz
        if  ;; label = @3
          local.get 4
          i32.load8_u offset=68
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 3
        i32.const 0
        i32.store offset=192
        local.get 3
        i64.const 0
        i64.store offset=184 align=4
        local.get 3
        i32.const 23
        i32.store8 offset=180
        local.get 12
        i32.const 39168
        local.get 3
        i32.const 180
        i32.add
        i32.const 0
        call $fn_431
        block  ;; label = @3
          local.get 4
          i32.load8_u offset=68
          if  ;; label = @4
            local.get 3
            local.get 4
            i32.load offset=60
            i32.store offset=128
            local.get 8
            i32.const 83829
            local.get 3
            i32.const 128
            i32.add
            call $fn_213
            br 1 (;@3;)
          end
          local.get 0
          local.get 9
          i32.const 0
          i32.const 1
          i32.const 23
          i32.const 39434
          i32.const 1
          i32.const 0
          local.get 3
          i32.const 204
          i32.add
          local.get 9
          i32.load
          i32.load offset=52
          call_indirect (type 15)
          i32.store offset=140
          local.get 3
          local.get 3
          i32.load offset=204
          i32.store offset=112
          local.get 8
          i32.const 83829
          local.get 3
          i32.const 112
          i32.add
          call $fn_213
        end
        local.get 14
        if  ;; label = @3
          local.get 3
          local.get 4
          i32.load offset=92
          i32.store offset=96
          local.get 8
          i32.const 84221
          local.get 3
          i32.const 96
          i32.add
          call $fn_213
        end
        local.get 3
        local.get 3
        i32.load offset=188
        i32.store offset=80
        local.get 8
        i32.const 119404
        local.get 3
        i32.const 80
        i32.add
        call $fn_213
        local.get 5
        i32.load
        i32.const 12
        i32.sub
        i32.load
        local.set 6
        local.get 3
        local.get 1
        i32.load offset=24
        i32.store offset=64
        local.get 3
        local.get 3
        i32.load offset=192
        i32.store offset=68
        local.get 5
        local.get 6
        i32.add
        i32.const 83820
        local.get 3
        i32.const -64
        i32.sub
        call $fn_213
        br 1 (;@1;)
      end
      local.get 5
      local.get 9
      local.get 1
      i32.load offset=24
      local.get 0
      i32.const 140
      i32.add
      call $fn_1617
    end
    local.get 8
    local.get 9
    local.get 1
    i32.load offset=16
    local.get 2
    local.get 4
    i32.load offset=44
    local.get 4
    i32.const 124
    i32.add
    local.get 0
    i32.const 132
    i32.add
    call $fn_1865
    block  ;; label = @1
      local.get 4
      i32.load8_u offset=84
      local.tee 6
      if  ;; label = @2
        local.get 3
        i32.const 204
        i32.add
        local.get 4
        i32.load offset=76
        call $fn_236
        local.set 7
        local.get 3
        i64.const 2
        i64.store offset=184 align=4
        local.get 3
        local.get 6
        i32.store8 offset=180
        local.get 3
        i32.const 192
        i32.add
        local.get 7
        call $fn_234
        local.set 8
        local.get 3
        i32.const 196
        i32.add
        local.tee 6
        i32.const 1853300
        i32.store
        local.get 3
        i32.const 200
        i32.add
        local.tee 11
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
        local.get 8
        i32.load
        local.tee 10
        i32.ne
        if  ;; label = @3
          local.get 2
          local.get 10
          i32.store offset=36
          local.get 8
          local.get 7
          i32.store
        end
        local.get 2
        i32.load offset=40
        local.tee 7
        local.get 6
        i32.load
        local.tee 10
        i32.ne
        if  ;; label = @3
          local.get 2
          local.get 10
          i32.store offset=40
          local.get 6
          local.get 7
          i32.store
        end
        local.get 2
        i32.load offset=44
        local.tee 7
        local.get 11
        i32.load
        local.tee 10
        i32.ne
        if  ;; label = @3
          local.get 2
          local.get 10
          i32.store offset=44
          local.get 11
          local.get 7
          i32.store
        end
        local.get 11
        call $fn_209
        drop
        local.get 6
        call $fn_209
        drop
        local.get 8
        call $fn_209
        drop
        br 1 (;@1;)
      end
      local.get 4
      i32.load8_u offset=212
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=16
      local.set 11
      local.get 4
      i32.load8_u offset=52
      local.set 7
      local.get 3
      i32.const 180
      i32.add
      local.get 4
      i32.load offset=44
      call $fn_236
      local.set 6
      local.get 3
      i64.const 2
      i64.store offset=160 align=4
      local.get 3
      local.get 7
      i32.store8 offset=156
      local.get 3
      i32.const 168
      i32.add
      local.get 6
      call $fn_234
      local.get 3
      i32.const 172
      i32.add
      local.tee 10
      i32.const 1853300
      i32.store
      local.get 3
      i32.const 176
      i32.add
      local.tee 15
      i32.const 1853300
      i32.store
      local.get 6
      call $fn_209
      drop
      local.get 8
      local.get 9
      local.get 11
      local.get 2
      local.get 3
      i32.const 156
      i32.add
      local.get 4
      i32.const 164
      i32.add
      local.get 0
      i32.const 136
      i32.add
      call $fn_884
      local.get 15
      call $fn_209
      drop
      local.get 10
      call $fn_209
      drop
      call $fn_209
      drop
    end
    block  ;; label = @1
      block  ;; label = @2
        local.get 14
        br_if 0 (;@2;)
        local.get 4
        i32.load8_u offset=100
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        local.get 5
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        i32.const 90239
        i32.const 0
        call $fn_213
        local.get 4
        i32.load8_u offset=100
        local.set 2
        local.get 3
        i32.const 204
        i32.add
        local.get 4
        i32.load offset=92
        call $fn_236
        local.set 0
        local.get 3
        i64.const 2
        i64.store offset=184 align=4
        local.get 3
        local.get 2
        i32.store8 offset=180
        local.get 3
        i32.const 192
        i32.add
        local.get 0
        call $fn_234
        local.get 3
        i32.const 196
        i32.add
        local.tee 4
        i32.const 1853300
        i32.store
        local.get 3
        i32.const 200
        i32.add
        local.tee 9
        i32.const 1853300
        i32.store
        local.get 0
        call $fn_209
        drop
        local.get 12
        local.get 3
        i32.const 180
        i32.add
        i32.const 70012
        i32.const 0
        call $fn_525
        local.get 9
        call $fn_209
        drop
        local.get 4
        call $fn_209
        drop
        call $fn_209
        drop
        local.get 5
        local.get 5
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        local.set 0
        local.get 1
        i32.load offset=28
        local.set 1
        local.get 13
        i32.const 32
        i32.and
        if  ;; label = @3
          local.get 3
          local.get 1
          i32.store offset=48
          local.get 0
          i32.const 103192
          local.get 3
          i32.const 48
          i32.add
          call $fn_213
          br 2 (;@1;)
        end
        local.get 3
        local.get 1
        i32.store offset=32
        local.get 0
        i32.const 97834
        local.get 3
        i32.const 32
        i32.add
        call $fn_213
        br 1 (;@1;)
      end
      local.get 4
      i32.load8_u offset=204
      i32.const 255
      i32.eq
      if  ;; label = @2
        local.get 5
        i32.load
        i32.const 12
        i32.sub
        i32.load
        local.get 3
        local.get 1
        i32.load offset=28
        i32.store
        local.get 5
        i32.add
        i32.const 100028
        local.get 3
        call $fn_213
        br 1 (;@1;)
      end
      local.get 0
      local.get 9
      i32.const 0
      i32.const 2
      i32.const 20
      i32.const 62010
      i32.const 1
      i32.const 0
      local.get 3
      i32.const 180
      i32.add
      local.get 9
      i32.load
      i32.load offset=52
      call_indirect (type 15)
      i32.store offset=144
      local.get 5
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
      i32.load offset=180
      i32.store offset=20
      local.get 5
      i32.add
      i32.const 94717
      local.get 3
      i32.const 16
      i32.add
      call $fn_213
    end
    local.get 3
    i32.const 208
    i32.add
    global.set 0)
  ;; Function 12878
  ;; Public source: DefaultGeoProc::Impl::setData(GrGLSLProgramDataManager const&, GrShaderCaps const&, GrGeometryProcessor const&) | src/gpu/ganesh/GrDefaultGeoProcFactory.cpp | match: exact
  ;; Initial table slot: 7550
  (func $fn_12878 (type 6) (param i32 i32 i32 i32)
    local.get 1
    local.get 2
    local.get 0
    i32.const 132
    i32.add
    local.get 3
    i32.const 124
    i32.add
    local.get 0
    i32.const 24
    i32.add
    call $fn_767
    local.get 1
    local.get 2
    local.get 0
    i32.const 136
    i32.add
    local.get 3
    i32.const 164
    i32.add
    local.get 0
    i32.const 68
    i32.add
    call $fn_767
    block  ;; label = @1
      local.get 3
      i32.load8_u offset=68
      br_if 0 (;@1;)
      local.get 3
      i32.const 108
      i32.add
      local.set 2
      block  ;; label = @2
        local.get 3
        f32.load offset=120
        local.get 0
        f32.load offset=124
        f32.ne
        br_if 0 (;@2;)
        local.get 2
        f32.load
        local.get 0
        f32.load offset=112
        f32.ne
        br_if 0 (;@2;)
        local.get 3
        f32.load offset=112
        local.get 0
        f32.load offset=116
        f32.ne
        br_if 0 (;@2;)
        local.get 3
        f32.load offset=116
        local.get 0
        f32.load offset=120
        f32.eq
        br_if 1 (;@1;)
      end
      local.get 1
      local.get 0
      i32.load offset=140
      i32.const 1
      local.get 2
      local.get 1
      i32.load
      i32.load offset=68
      call_indirect (type 6)
      local.get 0
      local.get 2
      v128.load align=4
      v128.store offset=112 align=4
    end
    block  ;; label = @1
      local.get 3
      i32.load8_u offset=204
      local.tee 2
      local.get 0
      i32.load8_u offset=128
      i32.eq
      br_if 0 (;@1;)
      local.get 3
      i32.load8_u offset=100
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      i32.load offset=144
      local.get 2
      f32.convert_i32_u
      f32.const 0x1.010102p-8 (;=0.00392157;)
      f32.mul
      local.get 1
      i32.load
      i32.load offset=16
      call_indirect (type 34)
      local.get 0
      local.get 3
      i32.load8_u offset=204
      i32.store8 offset=128
    end)
  ;; Function 12879
  ;; Initial table slot: 7548
  (func $fn_12879 (type 3) (param i32 i32) (result i32)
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
    i32.const 1840832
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
    i32.const 863484
    v128.load align=4
    v128.store offset=112 align=4
    local.get 0)
  ;; Function 12880
  ;; Public source: DefaultGeoProc::addToKey(GrShaderCaps const&, skgpu::KeyBuilder*) const | src/gpu/ganesh/GrDefaultGeoProcFactory.cpp | match: exact
  ;; Initial table slot: 7547
  (func $fn_12880 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    i32.load8_u offset=204
    local.set 4
    local.get 0
    i32.load offset=208
    local.set 5
    local.get 1
    local.get 0
    i32.const 124
    i32.add
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load8_u offset=212
        local.tee 1
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        i32.load8_u offset=84
        br_if 0 (;@2;)
        local.get 0
        i32.const 164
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
    local.set 6
    local.get 3
    local.get 3
    i64.load offset=8 align=4
    i64.store
    local.get 2
    i32.const 32
    local.get 0
    i32.const 128
    i32.const 0
    local.get 4
    i32.const 255
    i32.eq
    select
    local.get 5
    i32.or
    i32.const 256
    i32.const 0
    local.get 1
    select
    i32.or
    i32.const 4
    i32.shl
    i32.or
    local.get 3
    local.get 6
    call_indirect (type 6)
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 12881
  ;; Public source: portable::div_4_uints(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 616
  (func $fn_12881 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local v128 v128 i32)
    local.get 0
    i32.load offset=4
    local.tee 14
    local.get 14
    v128.load
    local.tee 13
    i32x4.extract_lane 0
    v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
    local.get 14
    v128.load offset=64
    local.tee 12
    local.get 12
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    i32x4.eq
    v128.bitselect
    local.tee 12
    i32x4.extract_lane 0
    i32.div_u
    i32x4.splat
    local.get 13
    i32x4.extract_lane 1
    local.get 12
    i32x4.extract_lane 1
    i32.div_u
    i32x4.replace_lane 1
    local.get 13
    i32x4.extract_lane 2
    local.get 12
    i32x4.extract_lane 2
    i32.div_u
    i32x4.replace_lane 2
    local.get 13
    i32x4.extract_lane 3
    local.get 12
    i32x4.extract_lane 3
    i32.div_u
    i32x4.replace_lane 3
    v128.store
    local.get 14
    local.get 14
    v128.load offset=16
    local.tee 13
    i32x4.extract_lane 0
    v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
    local.get 14
    v128.load offset=80
    local.tee 12
    local.get 12
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    i32x4.eq
    v128.bitselect
    local.tee 12
    i32x4.extract_lane 0
    i32.div_u
    i32x4.splat
    local.get 13
    i32x4.extract_lane 1
    local.get 12
    i32x4.extract_lane 1
    i32.div_u
    i32x4.replace_lane 1
    local.get 13
    i32x4.extract_lane 2
    local.get 12
    i32x4.extract_lane 2
    i32.div_u
    i32x4.replace_lane 2
    local.get 13
    i32x4.extract_lane 3
    local.get 12
    i32x4.extract_lane 3
    i32.div_u
    i32x4.replace_lane 3
    v128.store offset=16
    local.get 14
    local.get 14
    v128.load offset=32
    local.tee 13
    i32x4.extract_lane 0
    v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
    local.get 14
    v128.load offset=96
    local.tee 12
    local.get 12
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    i32x4.eq
    v128.bitselect
    local.tee 12
    i32x4.extract_lane 0
    i32.div_u
    i32x4.splat
    local.get 13
    i32x4.extract_lane 1
    local.get 12
    i32x4.extract_lane 1
    i32.div_u
    i32x4.replace_lane 1
    local.get 13
    i32x4.extract_lane 2
    local.get 12
    i32x4.extract_lane 2
    i32.div_u
    i32x4.replace_lane 2
    local.get 13
    i32x4.extract_lane 3
    local.get 12
    i32x4.extract_lane 3
    i32.div_u
    i32x4.replace_lane 3
    v128.store offset=32
    local.get 14
    local.get 14
    v128.load offset=48
    local.tee 13
    i32x4.extract_lane 0
    v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
    local.get 14
    v128.load offset=112
    local.tee 12
    local.get 12
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    i32x4.eq
    v128.bitselect
    local.tee 12
    i32x4.extract_lane 0
    i32.div_u
    i32x4.splat
    local.get 13
    i32x4.extract_lane 1
    local.get 12
    i32x4.extract_lane 1
    i32.div_u
    i32x4.replace_lane 1
    local.get 13
    i32x4.extract_lane 2
    local.get 12
    i32x4.extract_lane 2
    i32.div_u
    i32x4.replace_lane 2
    local.get 13
    i32x4.extract_lane 3
    local.get 12
    i32x4.extract_lane 3
    i32.div_u
    i32x4.replace_lane 3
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
  ;; Function 12882
  ;; Public source: DefaultGeoProc::name() const | src/gpu/ganesh/GrDefaultGeoProcFactory.cpp | match: exact
  ;; Initial table slot: 7546
  (func $fn_12882 (type 1) (param i32) (result i32)
    i32.const 38644)
  ;; Function 12883
  ;; Initial table slot: 7544
  (func $fn_12883 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 221
    i32.sub
    local.tee 0
    local.get 0
    i32.load
    i32.load
    call_indirect (type 1)
    drop
    local.get 0)
  ;; Function 12884
  ;; Initial table slot: 7543
  (func $fn_12884 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    block (result i32)  ;; label = @1
      local.get 1
      local.get 0
      i32.load offset=68
      local.tee 2
      if (result i32)  ;; label = @2
        local.get 2
      else
        local.get 1
        local.get 1
        i32.load
        i32.load offset=116
        call_indirect (type 1)
        local.tee 4
        i32.const 37
        i32.const 4
        call $fn_261
        local.set 2
        local.get 4
        i32.load offset=4
        local.set 3
        local.get 4
        local.get 2
        i32.const 32
        i32.add
        i32.store offset=4
        local.get 4
        i32.const 7531
        local.get 2
        local.get 3
        i32.sub
        call $fn_262
        local.get 2
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=16 align=4
        local.get 2
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store align=4
        local.get 0
        local.get 2
        i32.store offset=68
        local.get 0
        local.get 2
        call $fn_6346
        local.get 0
        i32.load offset=68
      end
      call $fn_1848
      local.get 0
      i32.load offset=68
      local.tee 2
      i32.load offset=8
      i32.const 3
      i32.const 2
      local.get 2
      i32.load16_u
      i32.const 1024
      i32.and
      select
      i32.shl
      local.get 2
      i32.const 24
      i32.add
      local.get 2
      i32.const 28
      i32.add
      local.get 1
      i32.load
      i32.load offset=12
      call_indirect (type 10)
      local.tee 4
      i32.eqz
      if  ;; label = @2
        i32.const 116476
        i32.const 0
        call $fn_231
        i32.const 0
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 0
        i32.load offset=68
        local.tee 2
        i32.load16_u
        local.tee 3
        i32.const 48
        i32.and
        i32.const 32
        i32.eq
        br_if 0 (;@2;)
        local.get 5
        i32.const 12
        i32.add
        local.get 1
        local.get 3
        i32.const 4
        i32.shr_u
        i32.const 3
        i32.and
        call $fn_6389
        local.get 0
        i32.load offset=68
        local.set 3
        local.get 5
        i32.load offset=12
        local.set 6
        local.get 5
        i32.const 0
        i32.store offset=12
        local.get 3
        i32.load offset=20
        local.set 2
        local.get 3
        local.get 6
        i32.store offset=20
        block  ;; label = @3
          local.get 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          local.get 2
          i32.load
          i32.load offset=12
          call_indirect (type 0)
          local.get 5
          i32.load offset=12
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          local.get 2
          i32.load
          i32.load offset=12
          call_indirect (type 0)
        end
        local.get 0
        i32.load offset=68
        local.tee 2
        i32.load offset=20
        br_if 0 (;@2;)
        i32.const 116524
        i32.const 0
        call $fn_231
        i32.const 0
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 2
        i32.load offset=12
        local.tee 3
        if  ;; label = @3
          local.get 2
          i32.load offset=8
          i32.const 3
          i32.const 2
          local.get 2
          i32.load16_u
          i32.const 1024
          i32.and
          select
          i32.shl
          local.get 2
          call $fn_1848
          i32.mul
          local.tee 0
          i32.eqz
          br_if 1 (;@2;)
          local.get 4
          local.get 3
          local.get 0
          memory.copy
          br 1 (;@2;)
        end
        local.get 1
        local.get 1
        i32.load
        i32.load offset=108
        call_indirect (type 1)
        drop
        local.get 0
        local.get 0
        i32.load offset=68
        local.get 4
        call $fn_6345
      end
      i32.const 1
    end
    local.get 5
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 12885
  ;; Initial table slot: 7542
  (func $fn_12885 (type 21) (param i32 i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 10
    global.set 0
    local.get 1
    i32.load offset=12
    drop
    local.get 0
    i32.load offset=68
    local.set 14
    local.get 0
    i32.load offset=80
    local.set 15
    local.get 0
    i32.load16_u offset=78
    local.set 13
    local.get 10
    i64.const 4294967296
    i64.store offset=56 align=4
    local.get 10
    i32.const 0
    i32.store16 offset=48
    local.get 10
    local.get 13
    i32.const 3
    i32.and
    i32.store offset=52
    local.get 0
    i32.load offset=64
    local.set 9
    local.get 0
    i32.const 0
    i32.store offset=64
    local.get 10
    local.get 9
    i32.store offset=44
    local.get 10
    local.get 10
    v128.load offset=48 align=4
    v128.store offset=8 align=8
    global.get 0
    i32.const 16
    i32.sub
    local.tee 12
    global.set 0
    local.get 10
    i32.load offset=44
    local.set 16
    local.get 10
    i32.const 0
    i32.store offset=44
    local.get 2
    i32.const 285
    i32.const 8
    call $fn_261
    local.set 9
    local.get 2
    i32.load offset=4
    local.set 11
    local.get 2
    local.get 9
    i32.const 280
    i32.add
    i32.store offset=4
    local.get 2
    i32.const 7371
    local.get 9
    local.get 11
    i32.sub
    call $fn_262
    local.get 9
    i32.const 54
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
    i32.const 1839572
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
    i64.const 0
    i64.store offset=108 align=4
    local.get 9
    i32.const 1
    i32.store offset=104
    local.get 9
    i32.const 1
    i32.store offset=120
    local.get 9
    i64.const 0
    i64.store offset=124 align=4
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
    i32.const 0
    i32.store8 offset=116
    local.get 9
    i32.const 0
    i32.store8 offset=132
    local.get 9
    local.get 16
    i32.store offset=148
    local.get 9
    local.get 13
    i32.const 512
    i32.and
    i32.const 9
    i32.shr_u
    i32.store8 offset=141
    local.get 9
    i32.const 1
    i32.store offset=136
    local.get 12
    local.get 10
    v128.load offset=8 align=4
    v128.store align=8
    local.get 9
    i32.const 152
    i32.add
    local.get 12
    local.get 15
    i32.const 16
    i32.add
    local.get 0
    i32.const 72
    i32.add
    call $fn_2832
    drop
    local.get 9
    local.get 14
    call $fn_6386
    local.get 9
    i32.const 1
    i32.store offset=40
    local.get 12
    i32.const 16
    i32.add
    global.set 0
    block  ;; label = @1
      local.get 10
      i32.load offset=44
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
    i32.const 1
    i32.store8 offset=40
    local.get 10
    i32.const 0
    i32.store offset=36
    local.get 10
    i64.const 0
    i64.store offset=28 align=4
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 6
    local.get 9
    local.get 10
    i32.const 28
    i32.add
    local.tee 2
    local.get 0
    i32.load offset=68
    i32.load16_u
    i32.const 4
    i32.shr_u
    i32.const 3
    i32.and
    local.tee 1
    i32.const 2
    i32.ge_u
    if (result i32)  ;; label = @1
      local.get 1
      i32.const 3
      i32.eq
      if  ;; label = @2
        unreachable
      end
      i32.const 1
    else
      i32.const 0
    end
    local.get 7
    local.get 8
    i32.const 0
    i32.const 1838316
    i32.load
    call $fn_1846
    local.set 1
    local.get 0
    i32.load offset=68
    local.get 1
    i32.store offset=16
    local.get 2
    call $fn_633
    local.get 10
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 12886
  ;; Public source: (anonymous namespace)::TextureOpImpl::programInfo() | src/gpu/ganesh/ops/TextureOp.cpp | match: exact
  ;; Initial table slot: 7541
  (func $fn_12886 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=68
    local.tee 0
    i32.eqz
    if  ;; label = @1
      i32.const 0
      return
    end
    local.get 0
    i32.load offset=16)
  ;; Function 12887
  ;; Public source: portable::div_3_uints(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 615
  (func $fn_12887 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local v128 v128 i32)
    local.get 0
    i32.load offset=4
    local.tee 14
    local.get 14
    v128.load
    local.tee 13
    i32x4.extract_lane 0
    v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
    local.get 14
    v128.load offset=48
    local.tee 12
    local.get 12
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    i32x4.eq
    v128.bitselect
    local.tee 12
    i32x4.extract_lane 0
    i32.div_u
    i32x4.splat
    local.get 13
    i32x4.extract_lane 1
    local.get 12
    i32x4.extract_lane 1
    i32.div_u
    i32x4.replace_lane 1
    local.get 13
    i32x4.extract_lane 2
    local.get 12
    i32x4.extract_lane 2
    i32.div_u
    i32x4.replace_lane 2
    local.get 13
    i32x4.extract_lane 3
    local.get 12
    i32x4.extract_lane 3
    i32.div_u
    i32x4.replace_lane 3
    v128.store
    local.get 14
    local.get 14
    v128.load offset=16
    local.tee 13
    i32x4.extract_lane 0
    v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
    local.get 14
    v128.load offset=64
    local.tee 12
    local.get 12
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    i32x4.eq
    v128.bitselect
    local.tee 12
    i32x4.extract_lane 0
    i32.div_u
    i32x4.splat
    local.get 13
    i32x4.extract_lane 1
    local.get 12
    i32x4.extract_lane 1
    i32.div_u
    i32x4.replace_lane 1
    local.get 13
    i32x4.extract_lane 2
    local.get 12
    i32x4.extract_lane 2
    i32.div_u
    i32x4.replace_lane 2
    local.get 13
    i32x4.extract_lane 3
    local.get 12
    i32x4.extract_lane 3
    i32.div_u
    i32x4.replace_lane 3
    v128.store offset=16
    local.get 14
    local.get 14
    v128.load offset=32
    local.tee 13
    i32x4.extract_lane 0
    v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
    local.get 14
    v128.load offset=80
    local.tee 12
    local.get 12
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    i32x4.eq
    v128.bitselect
    local.tee 12
    i32x4.extract_lane 0
    i32.div_u
    i32x4.splat
    local.get 13
    i32x4.extract_lane 1
    local.get 12
    i32x4.extract_lane 1
    i32.div_u
    i32x4.replace_lane 1
    local.get 13
    i32x4.extract_lane 2
    local.get 12
    i32x4.extract_lane 2
    i32.div_u
    i32x4.replace_lane 2
    local.get 13
    i32x4.extract_lane 3
    local.get 12
    i32x4.extract_lane 3
    i32.div_u
    i32x4.replace_lane 3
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
  ;; Function 12888
  ;; Public source: decltype(fp(nullptr)) SkArenaAlloc::make<(anonymous namespace)::TextureOpImpl::Desc* SkArenaAlloc::make<(anonymous namespace)::TextureOpImpl::Desc>()::'lambda'(void*)>((anonymous namespace)::TextureOpImpl::Desc&&)::'lambda'(char*)::__invoke(char*) | src/gpu/ganesh/ops/TextureOp.cpp | match: exact
  ;; Initial table slot: 7531
  (func $fn_12888 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 13
    i32.sub
    i32.load
    local.tee 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=12
      call_indirect (type 0)
    end
    local.get 0
    i32.const 17
    i32.sub
    i32.load
    local.tee 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=12
      call_indirect (type 0)
    end
    local.get 0
    i32.const 37
    i32.sub)
  ;; Function 12889
  ;; Initial table slot: 7540
  (func $fn_12889 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 10
    global.set 0
    local.get 10
    i32.const 8
    i32.add
    local.get 1
    i32.const 20
    i32.add
    call $fn_1263
    local.get 10
    i32.load offset=8
    local.tee 7
    i32.const 37
    i32.const 4
    call $fn_261
    local.set 8
    local.get 7
    i32.load offset=4
    local.set 9
    local.get 7
    local.get 8
    i32.const 32
    i32.add
    i32.store offset=4
    local.get 7
    i32.const 7531
    local.get 8
    local.get 9
    i32.sub
    call $fn_262
    local.get 8
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=16 align=4
    local.get 8
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=4
    local.get 0
    local.get 8
    i32.store offset=68
    local.get 0
    local.get 8
    call $fn_6346
    local.get 0
    i32.load offset=68
    local.tee 8
    i32.load offset=8
    i32.const 3
    i32.const 2
    local.get 8
    i32.load16_u
    i32.const 1024
    i32.and
    select
    i32.shl
    local.get 8
    call $fn_1848
    i32.mul
    local.tee 11
    local.get 7
    i32.load offset=8
    local.get 7
    i32.load offset=4
    local.tee 9
    i32.sub
    i32.gt_u
    if  ;; label = @1
      local.get 7
      local.get 11
      i32.const 1
      call $fn_232
      local.get 7
      i32.load offset=4
      local.set 9
    end
    local.get 7
    local.get 9
    local.get 11
    i32.add
    i32.store offset=4
    local.get 8
    local.get 9
    i32.store offset=12
    local.get 1
    i32.load offset=8
    i32.load offset=120
    drop
    local.get 0
    local.get 0
    i32.load offset=68
    local.tee 7
    local.get 7
    i32.load offset=12
    call $fn_6345
    local.get 0
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 6
    call $fn_2785
    local.get 10
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 12890
  ;; Initial table slot: 7539
  (func $fn_12890 (type 1) (param i32) (result i32)
    local.get 0
    i32.load16_u offset=78
    i32.const 48
    i32.and
    i32.const 32
    i32.eq)
  ;; Function 12891
  ;; Initial table slot: 7538
  (func $fn_12891 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 7
    global.set 0
    i32.const 0
    local.set 3
    loop  ;; label = @1
      local.get 1
      i32.load offset=48
      local.set 5
      block (result i32)  ;; label = @2
        local.get 1
        i32.load offset=40
        local.tee 6
        local.get 3
        i32.eqz
        br_if 0 (;@2;)
        drop
        local.get 3
        local.get 5
        local.get 6
        i32.add
        local.get 3
        i32.le_u
        br_if 0 (;@2;)
        drop
        local.get 3
        i32.const 88
        i32.const 72
        local.get 3
        i32.load8_u
        local.tee 4
        i32.const 3
        i32.and
        i32.const 3
        i32.eq
        select
        i32.add
        local.get 4
        i32.const 27
        i32.shl
        i32.const 31
        i32.shr_s
        i32.const 48
        i32.const 32
        local.get 4
        i32.const 12
        i32.and
        i32.const 12
        i32.eq
        select
        i32.and
        i32.add
      end
      local.tee 4
      local.get 5
      local.get 6
      i32.add
      i32.lt_u
      if  ;; label = @2
        local.get 7
        local.get 4
        v128.load offset=4 align=4
        v128.store align=8
        local.get 1
        i32.const 1
        local.get 7
        call $fn_3793
        local.tee 3
        local.get 1
        i32.load16_u offset=78
        local.tee 5
        i32.const 6
        i32.shr_u
        i32.const 3
        i32.and
        local.tee 6
        local.get 3
        local.get 6
        i32.gt_s
        select
        local.tee 3
        local.get 3
        i32.const 1
        i32.le_u
        select
        local.get 3
        local.get 2
        i32.load offset=12
        i32.load8_u offset=79
        select
        i32.const 6
        i32.shl
        i32.const 192
        i32.and
        local.get 5
        i32.const 65343
        i32.and
        i32.or
        i32.store16 offset=78
        local.get 4
        local.set 3
        br 1 (;@1;)
      end
    end
    local.get 0
    local.get 0
    i32.load16_u
    i32.const 64512
    i32.and
    i32.const 34
    i32.or
    i32.store16
    local.get 7
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 12892
  ;; Initial table slot: 7537
  (func $fn_12892 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=68
      local.tee 3
      i32.load offset=24
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.load16_u
      i32.const 48
      i32.and
      i32.const 32
      i32.ne
      if  ;; label = @2
        local.get 3
        i32.load offset=20
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 3
      i32.load offset=16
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
        local.get 0
        i32.load offset=68
        i32.load offset=16
        local.tee 3
        i32.eqz
        br_if 1 (;@1;)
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
      i32.load offset=68
      local.tee 2
      i32.load offset=20
      local.set 3
      local.get 2
      i32.const 0
      i32.store offset=20
      local.get 2
      i32.load offset=24
      local.set 5
      local.get 2
      i32.const 0
      i32.store offset=24
      local.get 1
      i32.load offset=216
      local.get 4
      i32.const 0
      i32.store offset=8
      local.get 4
      local.get 3
      i32.store offset=12
      local.get 4
      local.get 5
      i32.store offset=4
      local.get 4
      i32.const 12
      i32.add
      local.get 4
      i32.const 8
      i32.add
      local.get 4
      i32.const 4
      i32.add
      i32.const 0
      call $fn_937
      local.get 4
      i32.load offset=4
      local.tee 2
      if  ;; label = @2
        local.get 2
        local.get 2
        i32.load
        i32.load offset=12
        call_indirect (type 0)
      end
      local.get 4
      i32.load offset=8
      local.tee 2
      if  ;; label = @2
        local.get 2
        local.get 2
        i32.load
        i32.load offset=12
        call_indirect (type 0)
      end
      local.get 4
      i32.load offset=12
      local.tee 2
      if  ;; label = @2
        local.get 2
        local.get 2
        i32.load
        i32.load offset=12
        call_indirect (type 0)
      end
      local.get 0
      local.set 3
      loop  ;; label = @2
        local.get 3
        i32.load16_u offset=74
        if  ;; label = @3
          local.get 3
          i32.const 80
          i32.add
          local.set 10
          i32.const 0
          local.set 2
          loop  ;; label = @4
            local.get 10
            local.get 2
            i32.const 3
            i32.shl
            i32.add
            local.tee 5
            i32.load offset=4
            local.set 8
            local.get 0
            i32.load offset=68
            i32.load offset=16
            local.tee 6
            i32.load offset=124
            local.set 11
            local.get 6
            i32.load offset=132
            local.set 6
            local.get 4
            local.get 5
            i32.load
            i32.store offset=12
            local.get 4
            i32.const 12
            i32.add
            local.set 12
            block  ;; label = @5
              local.get 1
              i32.load offset=216
              local.tee 5
              i32.load offset=24
              br_if 0 (;@5;)
              local.get 5
              local.get 6
              local.get 12
              local.get 11
              local.get 5
              i32.load
              i32.load offset=32
              call_indirect (type 8)
              br_if 0 (;@5;)
              local.get 5
              i32.const 2
              i32.store offset=24
            end
            local.get 0
            i32.load offset=68
            local.tee 5
            i32.load offset=8
            drop
            local.get 5
            i32.load16_u
            drop
            local.get 1
            i32.load offset=204
            i32.load offset=8
            local.get 1
            i32.load offset=216
            local.get 5
            local.get 9
            local.get 8
            local.get 5
            i32.load offset=28
            call $fn_6388
            i32.eqz
            br_if 3 (;@1;)
            local.get 8
            local.get 9
            i32.add
            local.set 9
            local.get 2
            i32.const 1
            i32.add
            local.tee 2
            local.get 3
            i32.load16_u offset=74
            i32.lt_u
            br_if 0 (;@4;)
          end
        end
        local.get 3
        i32.load offset=4
        local.tee 3
        br_if 0 (;@2;)
      end
      i32.const 1
      local.set 7
    end
    local.get 4
    i32.const 16
    i32.add
    global.set 0
    local.get 7)
  ;; Function 12893
  ;; Initial table slot: 7536
  (func $fn_12893 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    i32.const 2
    local.set 8
    block  ;; label = @1
      local.get 0
      i32.load offset=68
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=68
      br_if 0 (;@1;)
      local.get 1
      i32.load16_u offset=78
      local.get 0
      i32.load16_u offset=78
      i32.xor
      i32.const 256
      i32.and
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=64
      local.get 1
      i32.load offset=64
      call $fn_2815
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 0
        i32.load16_u offset=78
        i32.const 4
        i32.shr_u
        i32.const 3
        i32.and
        local.tee 6
        local.get 1
        i32.load16_u offset=78
        i32.const 4
        i32.shr_u
        i32.const 3
        i32.and
        local.tee 7
        i32.eq
        local.tee 9
        br_if 0 (;@2;)
        local.get 6
        i32.eqz
        local.get 7
        i32.const 1
        i32.eq
        i32.and
        br_if 0 (;@2;)
        local.get 6
        i32.const 1
        i32.ne
        br_if 1 (;@1;)
        local.get 7
        br_if 1 (;@1;)
      end
      local.get 0
      i32.load16_u offset=76
      local.set 5
      local.get 0
      i32.load offset=8
      local.tee 2
      if  ;; label = @2
        loop  ;; label = @3
          local.get 5
          local.get 2
          i32.load16_u offset=76
          i32.add
          local.set 5
          local.get 2
          i32.load offset=8
          local.tee 2
          br_if 0 (;@3;)
        end
      end
      local.get 0
      i32.load offset=4
      local.tee 2
      if  ;; label = @2
        loop  ;; label = @3
          local.get 5
          local.get 2
          i32.load16_u offset=76
          i32.add
          local.set 5
          local.get 2
          i32.load offset=4
          local.tee 2
          br_if 0 (;@3;)
        end
      end
      local.get 1
      i32.load16_u offset=76
      local.set 2
      local.get 1
      i32.load offset=8
      local.tee 4
      if  ;; label = @2
        loop  ;; label = @3
          local.get 2
          local.get 4
          i32.load16_u offset=76
          i32.add
          local.set 2
          local.get 4
          i32.load offset=8
          local.tee 4
          br_if 0 (;@3;)
        end
      end
      local.get 1
      i32.load offset=4
      local.tee 4
      if  ;; label = @2
        loop  ;; label = @3
          local.get 2
          local.get 4
          i32.load16_u offset=76
          i32.add
          local.set 2
          local.get 4
          i32.load offset=4
          local.tee 4
          br_if 0 (;@3;)
        end
      end
      local.get 2
      local.get 5
      i32.add
      local.tee 2
      i32.const 512
      i32.gt_s
      local.get 2
      i32.const 4096
      i32.gt_s
      local.get 6
      local.get 7
      i32.eq
      local.get 6
      i32.const 1
      i32.ne
      i32.and
      i32.eqz
      select
      br_if 0 (;@1;)
      local.get 1
      i32.load16_u offset=78
      local.tee 6
      local.get 0
      i32.load16_u offset=78
      local.tee 2
      i32.xor
      i32.const 527
      i32.and
      br_if 0 (;@1;)
      local.get 0
      i32.load16_u offset=72
      local.get 1
      i32.load16_u offset=72
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=80
      local.set 4
      local.get 0
      i32.load offset=80
      local.set 5
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load16_u offset=74
          i32.const 1
          i32.gt_u
          br_if 0 (;@3;)
          local.get 4
          local.get 5
          i32.ne
          br_if 0 (;@3;)
          local.get 1
          i32.load16_u offset=74
          i32.const 2
          i32.lt_u
          br_if 1 (;@2;)
        end
        local.get 5
        local.get 4
        call $fn_6125
        i32.eqz
        br_if 1 (;@1;)
        local.get 3
        i32.load8_u offset=22
        i32.const 64
        i32.and
        i32.eqz
        br_if 1 (;@1;)
        local.get 1
        i32.load16_u offset=78
        local.get 0
        i32.load16_u offset=78
        i32.xor
        i32.const 48
        i32.and
        br_if 1 (;@1;)
        i32.const 1
        return
      end
      local.get 0
      local.get 6
      i32.const 256
      i32.and
      local.get 2
      i32.or
      local.tee 3
      i32.store16 offset=78
      local.get 0
      local.get 3
      i32.const 65343
      i32.and
      local.get 2
      i32.const 6
      i32.shr_u
      i32.const 3
      i32.and
      local.tee 2
      local.get 1
      i32.load16_u offset=78
      i32.const 6
      i32.shr_u
      i32.const 3
      i32.and
      local.tee 3
      local.get 2
      local.get 3
      i32.gt_u
      select
      i32.const 6
      i32.shl
      i32.or
      i32.store16 offset=78
      local.get 0
      i32.const 36
      i32.add
      local.get 1
      i32.load offset=40
      local.get 1
      i32.load offset=48
      call $fn_1257
      local.get 0
      local.get 0
      i32.load offset=52
      local.get 1
      i32.load offset=52
      i32.add
      i32.store offset=52
      local.get 1
      i32.load offset=56
      local.tee 2
      local.get 0
      i32.load offset=56
      i32.gt_s
      if  ;; label = @2
        local.get 0
        local.get 2
        i32.store offset=56
      end
      local.get 1
      i32.load offset=60
      local.tee 2
      local.get 0
      i32.load offset=60
      i32.gt_s
      if  ;; label = @2
        local.get 0
        local.get 2
        i32.store offset=60
      end
      local.get 0
      local.get 1
      i32.load offset=52
      local.tee 2
      local.get 0
      i32.load offset=84
      i32.add
      i32.store offset=84
      local.get 0
      local.get 2
      local.get 0
      i32.load16_u offset=76
      i32.add
      i32.store16 offset=76
      i32.const 0
      local.set 8
      local.get 9
      br_if 0 (;@1;)
      local.get 0
      call $fn_6347
      local.get 1
      call $fn_6347
    end
    local.get 8)
  ;; Function 12894
  ;; Public source: (anonymous namespace)::TextureOpImpl::visitProxies(std::__2::function<void (GrSurfaceProxy*, skgpu::Mipmapped)> const&) const | src/gpu/ganesh/ops/TextureOp.cpp | match: exact
  ;; Initial table slot: 7535
  (func $fn_12894 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load16_u offset=74
      if  ;; label = @2
        local.get 0
        i32.const 80
        i32.add
        local.set 5
        local.get 0
        i32.load8_u offset=78
        i32.const 12
        i32.and
        i32.const 0
        i32.ne
        local.set 6
        loop  ;; label = @3
          local.get 2
          local.get 5
          local.get 3
          i32.const 3
          i32.shl
          i32.add
          i32.load
          i32.store offset=12
          local.get 2
          local.get 6
          i32.store8 offset=11
          local.get 1
          i32.load offset=16
          local.tee 4
          i32.eqz
          br_if 2 (;@1;)
          local.get 4
          local.get 2
          i32.const 12
          i32.add
          local.get 2
          i32.const 11
          i32.add
          local.get 4
          i32.load
          i32.load offset=24
          call_indirect (type 4)
          local.get 3
          i32.const 1
          i32.add
          local.tee 3
          local.get 0
          i32.load16_u offset=74
          i32.lt_u
          br_if 0 (;@3;)
        end
      end
      block  ;; label = @2
        local.get 0
        i32.load offset=68
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=16
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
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
  ;; Function 12895
  ;; Initial table slot: 7534
  (func $fn_12895 (type 1) (param i32) (result i32)
    i32.const 46151)
  ;; Function 12896
  ;; Initial table slot: 7533
  (func $fn_12896 (type 0) (param i32)
    (local i32 i32 i32)
    local.get 0
    i32.load16_u offset=74
    i32.const 2
    i32.ge_u
    if  ;; label = @1
      local.get 0
      i32.const 80
      i32.add
      local.set 3
      i32.const 1
      local.set 1
      loop  ;; label = @2
        block  ;; label = @3
          local.get 3
          local.get 1
          i32.const 3
          i32.shl
          i32.add
          i32.load
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 2
          local.get 2
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        local.get 1
        i32.const 1
        i32.add
        local.tee 1
        local.get 0
        i32.load16_u offset=74
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      local.get 0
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
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=64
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
    i32.const 36
    i32.add
    call $fn_264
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
  ;; Function 12897
  ;; Public source: portable::div_2_uints(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 614
  (func $fn_12897 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local v128 v128 i32)
    local.get 0
    i32.load offset=4
    local.tee 14
    local.get 14
    v128.load
    local.tee 13
    i32x4.extract_lane 0
    v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
    local.get 14
    v128.load offset=32
    local.tee 12
    local.get 12
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    i32x4.eq
    v128.bitselect
    local.tee 12
    i32x4.extract_lane 0
    i32.div_u
    i32x4.splat
    local.get 13
    i32x4.extract_lane 1
    local.get 12
    i32x4.extract_lane 1
    i32.div_u
    i32x4.replace_lane 1
    local.get 13
    i32x4.extract_lane 2
    local.get 12
    i32x4.extract_lane 2
    i32.div_u
    i32x4.replace_lane 2
    local.get 13
    i32x4.extract_lane 3
    local.get 12
    i32x4.extract_lane 3
    i32.div_u
    i32x4.replace_lane 3
    v128.store
    local.get 14
    local.get 14
    v128.load offset=16
    local.tee 13
    i32x4.extract_lane 0
    v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
    local.get 14
    v128.load offset=48
    local.tee 12
    local.get 12
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    i32x4.eq
    v128.bitselect
    local.tee 12
    i32x4.extract_lane 0
    i32.div_u
    i32x4.splat
    local.get 13
    i32x4.extract_lane 1
    local.get 12
    i32x4.extract_lane 1
    i32.div_u
    i32x4.replace_lane 1
    local.get 13
    i32x4.extract_lane 2
    local.get 12
    i32x4.extract_lane 2
    i32.div_u
    i32x4.replace_lane 2
    local.get 13
    i32x4.extract_lane 3
    local.get 12
    i32x4.extract_lane 3
    i32.div_u
    i32x4.replace_lane 3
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
  ;; Function 12898
  ;; Initial table slot: 7532
  (func $fn_12898 (type 1) (param i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    i32.load16_u offset=74
    i32.const 2
    i32.ge_u
    if  ;; label = @1
      local.get 0
      i32.const 80
      i32.add
      local.set 3
      i32.const 1
      local.set 1
      loop  ;; label = @2
        block  ;; label = @3
          local.get 3
          local.get 1
          i32.const 3
          i32.shl
          i32.add
          i32.load
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 2
          local.get 2
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        local.get 1
        i32.const 1
        i32.add
        local.tee 1
        local.get 0
        i32.load16_u offset=74
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      local.get 0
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
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=64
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
    i32.const 36
    i32.add
    call $fn_264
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
  ;; Function 12899
  ;; Public source: DIEllipseGeometryProcessor::Impl::onEmitCode(GrGeometryProcessor::ProgramImpl::EmitArgs&, GrGeometryProcessor::ProgramImpl::GrGPArgs*) | src/gpu/ganesh/ops/GrOvalOpFactory.cpp | match: close
  ;; Initial table slot: 7530
  (func $fn_12899 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 320
    i32.sub
    local.tee 3
    global.set 0
    local.get 1
    i32.load offset=12
    local.set 11
    local.get 1
    i32.load
    local.set 5
    local.get 1
    i32.load offset=8
    local.tee 9
    local.get 1
    i32.load offset=20
    local.tee 6
    call $fn_597
    local.get 6
    i32.load8_u offset=148
    local.set 4
    local.get 3
    i32.const 0
    i32.store offset=312
    local.get 3
    i64.const 0
    i64.store offset=304 align=4
    local.get 3
    local.get 4
    i32.const 14
    i32.or
    i32.store8 offset=300
    local.get 9
    i32.const 106465
    local.get 3
    i32.const 300
    i32.add
    i32.const 0
    call $fn_431
    local.get 6
    i32.load offset=76
    local.set 4
    local.get 3
    local.get 3
    i32.load offset=308
    i32.store offset=240
    local.get 3
    local.get 4
    i32.store offset=244
    local.get 5
    i32.const 83820
    local.get 3
    i32.const 240
    i32.add
    call $fn_213
    local.get 3
    i32.const 0
    i32.store offset=296
    local.get 3
    i64.const 0
    i64.store offset=288 align=4
    local.get 3
    i32.const 14
    i32.store8 offset=284
    local.get 9
    i32.const 106264
    local.get 3
    i32.const 284
    i32.add
    i32.const 0
    call $fn_431
    local.get 6
    i32.load offset=92
    local.set 4
    local.get 3
    local.get 3
    i32.load offset=292
    i32.store offset=224
    local.get 3
    local.get 4
    i32.store offset=228
    local.get 5
    i32.const 83820
    local.get 3
    i32.const 224
    i32.add
    call $fn_213
    local.get 1
    i32.load offset=4
    local.tee 4
    i32.load
    i32.const 12
    i32.sub
    i32.load
    local.set 7
    local.get 3
    local.get 1
    i32.load offset=24
    i32.store offset=208
    local.get 4
    local.get 7
    i32.add
    i32.const 84103
    local.get 3
    i32.const 208
    i32.add
    call $fn_213
    local.get 6
    i32.load8_u offset=68
    local.set 8
    local.get 3
    i32.const 316
    i32.add
    local.tee 12
    local.get 6
    i32.load offset=60
    call $fn_236
    local.set 7
    local.get 3
    i64.const 2
    i64.store offset=264 align=4
    local.get 3
    local.get 8
    i32.store8 offset=260
    local.get 3
    i32.const 272
    i32.add
    local.tee 13
    local.get 7
    call $fn_234
    local.get 3
    i32.const 276
    i32.add
    local.tee 8
    i32.const 1853300
    i32.store
    local.get 3
    i32.const 280
    i32.add
    local.tee 10
    i32.const 1853300
    i32.store
    local.get 7
    call $fn_209
    drop
    local.get 9
    local.get 3
    i32.const 260
    i32.add
    local.get 1
    i32.load offset=24
    i32.const 0
    call $fn_525
    local.get 10
    call $fn_209
    drop
    local.get 8
    call $fn_209
    drop
    call $fn_209
    drop
    local.get 5
    local.get 11
    local.get 1
    i32.load offset=16
    local.get 2
    local.get 6
    i32.load offset=44
    local.get 6
    i32.const 108
    i32.add
    local.get 0
    i32.const 68
    i32.add
    call $fn_1865
    local.get 6
    i32.load8_u offset=52
    local.set 0
    local.get 12
    local.get 6
    i32.load offset=44
    call $fn_236
    local.set 7
    local.get 3
    i64.const 2
    i64.store offset=264 align=4
    local.get 3
    local.get 0
    i32.store8 offset=260
    local.get 13
    local.get 7
    call $fn_234
    local.set 0
    local.get 8
    i32.const 1853300
    i32.store
    local.get 8
    local.set 5
    local.get 10
    i32.const 1853300
    i32.store
    local.get 10
    local.set 9
    local.get 7
    call $fn_209
    drop
    local.get 2
    local.get 3
    i32.load offset=268
    i32.store offset=32
    local.get 2
    local.get 3
    i64.load offset=260 align=4
    i64.store offset=24 align=4
    local.get 2
    i32.load offset=36
    local.tee 7
    local.get 0
    i32.load
    local.tee 8
    i32.ne
    if  ;; label = @1
      local.get 2
      local.get 8
      i32.store offset=36
      local.get 0
      local.get 7
      i32.store
    end
    local.get 2
    i32.load offset=40
    local.tee 7
    local.get 5
    i32.load
    local.tee 8
    i32.ne
    if  ;; label = @1
      local.get 2
      local.get 8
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
    local.tee 8
    i32.ne
    if  ;; label = @1
      local.get 2
      local.get 8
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
    local.get 0
    call $fn_209
    drop
    local.get 4
    i32.load
    i32.const 12
    i32.sub
    i32.load
    local.get 3
    local.get 3
    i32.load offset=312
    i32.store offset=192
    local.get 4
    i32.add
    i32.const 81497
    local.get 3
    i32.const 192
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
      i32.const 90312
      call $fn_224
      local.get 4
      i32.load
      i32.const 12
      i32.sub
      i32.load
      local.get 3
      local.get 3
      i32.load offset=312
      i32.store offset=176
      local.get 4
      i32.add
      i32.const 91904
      local.get 3
      i32.const 176
      i32.add
      call $fn_213
      local.get 4
      i32.load
      i32.const 12
      i32.sub
      i32.load
      local.get 3
      local.get 3
      i32.load offset=312
      i32.store offset=160
      local.get 4
      i32.add
      i32.const 91876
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
      i32.load offset=312
      local.tee 0
      i32.store offset=144
      local.get 3
      local.get 0
      i32.store offset=148
      local.get 3
      local.get 0
      i32.store offset=152
      local.get 3
      local.get 0
      i32.store offset=156
      local.get 4
      i32.add
      i32.const 92086
      local.get 3
      i32.const 144
      i32.add
      call $fn_213
      local.get 6
      i32.load8_u offset=148
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 4
        i32.load
        i32.const 12
        i32.sub
        i32.load
        local.get 3
        local.get 3
        i32.load offset=312
        i32.store offset=128
        local.get 4
        i32.add
        i32.const 80805
        local.get 3
        i32.const 128
        i32.add
        call $fn_213
      end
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
      i32.const 97572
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
      i32.ge_s
      local.get 2
      local.get 0
      i32.load offset=88
      i32.lt_s
      i32.and
      local.set 5
      block (result i32)  ;; label = @2
        local.get 1
        i32.load offset=16
        i32.load8_u
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 5
          i32.eqz
          br_if 2 (;@1;)
          i32.const 98690
          br 1 (;@2;)
        end
        local.get 5
        i32.eqz
        br_if 1 (;@1;)
        i32.const 99304
      end
      local.set 5
      local.get 0
      i32.load offset=84
      local.get 2
      i32.const 2
      i32.shl
      i32.add
      local.get 5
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
      i32.const 93988
      call $fn_224
      local.get 6
      i32.load8_u offset=148
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 4
        i32.load
        i32.const 12
        i32.sub
        i32.load
        local.get 3
        local.get 3
        i32.load offset=312
        i32.store offset=112
        local.get 4
        i32.add
        i32.const 80789
        local.get 3
        i32.const 112
        i32.add
        call $fn_213
      end
      local.get 4
      local.get 4
      i32.load
      i32.const 12
      i32.sub
      i32.load
      local.tee 0
      i32.add
      local.tee 5
      i32.load offset=300
      local.tee 2
      i32.const 0
      i32.ge_s
      local.get 2
      local.get 5
      i32.load offset=88
      i32.lt_s
      i32.and
      local.set 9
      block (result i32)  ;; label = @2
        local.get 6
        i32.load offset=152
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 9
          i32.eqz
          br_if 2 (;@1;)
          local.get 5
          i32.load offset=84
          local.get 2
          i32.const 2
          i32.shl
          i32.add
          i32.const 95568
          call $fn_224
          local.get 4
          local.get 4
          i32.load
          i32.const 12
          i32.sub
          i32.load
          local.tee 0
          i32.add
          local.tee 5
          i32.load offset=300
          local.tee 2
          i32.const 0
          i32.lt_s
          br_if 2 (;@1;)
          local.get 2
          local.get 5
          i32.load offset=88
          i32.ge_s
          br_if 2 (;@1;)
          i32.const 95653
          br 1 (;@2;)
        end
        local.get 9
        i32.eqz
        br_if 1 (;@1;)
        i32.const 95523
      end
      local.set 5
      local.get 0
      local.get 4
      i32.add
      i32.load offset=84
      local.get 2
      i32.const 2
      i32.shl
      i32.add
      local.get 5
      call $fn_224
      local.get 6
      i32.load offset=152
      i32.eqz
      if  ;; label = @2
        local.get 4
        i32.load
        i32.const 12
        i32.sub
        i32.load
        local.get 3
        local.get 3
        i32.load offset=296
        i32.store offset=96
        local.get 4
        i32.add
        i32.const 81504
        local.get 3
        i32.const 96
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
        br_if 1 (;@1;)
        local.get 2
        local.get 0
        i32.load offset=88
        i32.ge_s
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=84
        local.get 2
        i32.const 2
        i32.shl
        i32.add
        i32.const 90318
        call $fn_224
        local.get 4
        i32.load
        i32.const 12
        i32.sub
        i32.load
        local.get 3
        local.get 3
        i32.load offset=296
        i32.store offset=80
        local.get 4
        i32.add
        i32.const 102806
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
        i32.load offset=296
        i32.store offset=64
        local.get 4
        i32.add
        i32.const 102730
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
        i32.load offset=296
        local.tee 0
        i32.store offset=48
        local.get 3
        local.get 0
        i32.store offset=52
        local.get 3
        local.get 0
        i32.store offset=56
        local.get 3
        local.get 0
        i32.store offset=60
        local.get 4
        i32.add
        i32.const 92000
        local.get 3
        i32.const 48
        i32.add
        call $fn_213
        local.get 6
        i32.load8_u offset=148
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 4
          i32.load
          i32.const 12
          i32.sub
          i32.load
          local.get 3
          local.get 3
          i32.load offset=312
          i32.store offset=32
          local.get 4
          i32.add
          i32.const 80805
          local.get 3
          i32.const 32
          i32.add
          call $fn_213
        end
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
        br_if 1 (;@1;)
        local.get 2
        local.get 0
        i32.load offset=88
        i32.ge_s
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=84
        local.get 2
        i32.const 2
        i32.shl
        i32.add
        i32.const 97578
        call $fn_224
        local.get 1
        i32.load offset=16
        i32.load8_u
        i32.eqz
        if  ;; label = @3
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
          i32.const 99304
          call $fn_224
        end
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
        br_if 1 (;@1;)
        local.get 2
        local.get 0
        i32.load offset=88
        i32.ge_s
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=84
        local.get 2
        i32.const 2
        i32.shl
        i32.add
        i32.const 93994
        call $fn_224
        local.get 6
        i32.load8_u offset=148
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 4
          i32.load
          i32.const 12
          i32.sub
          i32.load
          local.get 3
          local.get 3
          i32.load offset=312
          i32.store offset=16
          local.get 4
          i32.add
          i32.const 80789
          local.get 3
          i32.const 16
          i32.add
          call $fn_213
        end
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
        br_if 1 (;@1;)
        local.get 2
        local.get 0
        i32.load offset=88
        i32.ge_s
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=84
        local.get 2
        i32.const 2
        i32.shl
        i32.add
        i32.const 95613
        call $fn_224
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
      i32.const 103227
      local.get 3
      call $fn_213
      local.get 3
      i32.const 320
      i32.add
      global.set 0
      return
    end
    unreachable)
