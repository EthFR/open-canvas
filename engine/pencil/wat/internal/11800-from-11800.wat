  ;; Function 11800
  ;; Initial table slot: 8846
  (func $fn_11800 (type 0) (param i32)
    local.get 0
    i32.const 0
    i32.store offset=196
    local.get 0
    call $fn_941)
  ;; Function 11801
  ;; Public source: GrGLAttachment::onRelease() | src/gpu/ganesh/gl/GrGLAttachment.cpp | match: exact
  ;; Initial table slot: 8845
  (func $fn_11801 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.load offset=196
    if  ;; label = @1
      local.get 0
      i32.load offset=112
      i32.load offset=72
      i32.load offset=4
      local.tee 1
      i32.const 812
      i32.add
      i32.const 1
      local.get 0
      i32.const 196
      i32.add
      local.get 1
      i32.load offset=808
      call_indirect (type 4)
      local.get 0
      i32.const 0
      i32.store offset=196
    end
    local.get 0
    call $fn_941)
  ;; Function 11802
  ;; Public source: portable::lowp::store_8888(SkRasterPipelineStage*, unsigned long, unsigned long, unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 763
  (func $fn_11802 (type 14) (param i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32 v128 v128)
    local.get 0
    i32.load offset=4
    local.tee 11
    i32.load
    local.get 11
    i32.load offset=4
    local.get 2
    i32.mul
    i32.const 2
    i32.shl
    i32.add
    local.get 1
    i32.const 2
    i32.shl
    i32.add
    local.tee 11
    local.get 6
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    i16x8.min_u
    i32.const 8
    i16x8.shl
    local.get 5
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    i16x8.min_u
    v128.or
    local.tee 13
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    i8x16.shuffle 8 9 0 1 10 11 0 1 12 13 0 1 14 15 0 1
    i32.const 16
    i32x4.shl
    local.get 4
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    i16x8.min_u
    i32.const 8
    i16x8.shl
    local.get 3
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    i16x8.min_u
    v128.or
    local.tee 12
    i32x4.extend_high_i16x8_u
    v128.or
    v128.store offset=16 align=4
    local.get 11
    local.get 13
    local.get 12
    i8x16.shuffle 0 1 0 1 2 3 0 1 4 5 0 1 6 7 0 1
    i32.const 16
    i32x4.shl
    local.get 12
    i32x4.extend_low_i16x8_u
    v128.or
    v128.store align=4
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
    local.get 0
    i32.load offset=8
    call_indirect (type 14))
  ;; Function 11803
  ;; Public source: GrGLGpu::ProgramCache::~ProgramCache() | match: likely
  ;; Initial table slot: 8842
  (func $fn_11803 (type 0) (param i32)
    local.get 0
    i32.const 1850696
    i32.store
    local.get 0
    i32.const 12
    i32.add
    call $fn_6063
    local.get 0
    call $free)
  ;; Function 11804
  ;; Public source: GrGLGpu::ProgramCache::~ProgramCache() | src/gpu/ganesh/gl/GrGLGpuProgramCache.cpp | match: exact
  ;; Initial table slot: 8841
  (func $fn_11804 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 1850696
    i32.store
    local.get 0
    i32.const 12
    i32.add
    call $fn_6063
    local.get 0)
  ;; Function 11805
  ;; Initial table slot: 8839
  (func $fn_11805 (type 0) (param i32)
    local.get 0
    call $fn_3688
    call $free)
  ;; Function 11806
  ;; Initial table slot: 8836
  (func $fn_11806 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 776
    i32.add)
  ;; Function 11807
  ;; Public source: portable::lowp::load_8888_dst(SkRasterPipelineStage*, unsigned long, unsigned long, unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 762
  (func $fn_11807 (type 14) (param i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 6
    local.get 0
    i32.load offset=4
    local.tee 11
    i32.load
    local.get 11
    i32.load offset=4
    local.get 2
    i32.mul
    i32.const 2
    i32.shl
    i32.add
    local.get 1
    i32.const 2
    i32.shl
    i32.add
    local.tee 1
    v128.load align=4
    local.tee 3
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    local.get 1
    v128.load offset=16 align=4
    local.tee 4
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    i16x8.narrow_i32x4_u
    local.tee 5
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    v128.and
    local.get 5
    i32.const 8
    i16x8.shr_u
    local.get 3
    i32.const 16
    i32x4.shr_u
    local.get 4
    i32.const 16
    i32x4.shr_u
    i16x8.narrow_i32x4_u
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    v128.and
    local.get 3
    i32.const 24
    i32x4.shr_u
    local.get 4
    i32.const 24
    i32x4.shr_u
    i16x8.narrow_i32x4_u
    local.get 0
    i32.load offset=8
    call_indirect (type 14))
  ;; Function 11808
  ;; Initial table slot: 8832
  (func $fn_11808 (type 0) (param i32)
    local.get 0
    call $fn_3690
    call $free)
  ;; Function 11809
  ;; Initial table slot: 8833
  (func $fn_11809 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=768
    i32.load offset=8)
  ;; Function 11810
  ;; Public source: portable::lowp::load_8888(SkRasterPipelineStage*, unsigned long, unsigned long, unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 761
  (func $fn_11810 (type 14) (param i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 0
    i32.load offset=4
    local.tee 11
    i32.load
    local.get 11
    i32.load offset=4
    local.get 2
    i32.mul
    i32.const 2
    i32.shl
    i32.add
    local.get 1
    i32.const 2
    i32.shl
    i32.add
    local.tee 1
    v128.load align=4
    local.tee 3
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    local.get 1
    v128.load offset=16 align=4
    local.tee 4
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    i16x8.narrow_i32x4_u
    local.tee 5
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    v128.and
    local.get 5
    i32.const 8
    i16x8.shr_u
    local.get 3
    i32.const 16
    i32x4.shr_u
    local.get 4
    i32.const 16
    i32x4.shr_u
    i16x8.narrow_i32x4_u
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    v128.and
    local.get 3
    i32.const 24
    i32x4.shr_u
    local.get 4
    i32.const 24
    i32x4.shr_u
    i16x8.narrow_i32x4_u
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 0
    i32.load offset=8
    call_indirect (type 14))
  ;; Function 11811
  ;; Public source: GrGLSLUniformHandler::inputSamplerSwizzle(GrResourceHandle<GrGLSLUniformHandler::SamplerHandleKind>) const | src/gpu/ganesh/GrSPIRVUniformHandler.cpp (shared by several files) | match: likely
  ;; Initial table slot: 8825
  (func $fn_11811 (type 3) (param i32 i32) (result i32)
    i32.const 12816)
  ;; Function 11812
  ;; Public source: GrGLUniformHandler::samplerSwizzle(GrResourceHandle<GrGLSLUniformHandler::SamplerHandleKind>) const | src/gpu/ganesh/gl/GrGLUniformHandler.cpp | match: likely
  ;; Initial table slot: 8823
  (func $fn_11812 (type 3) (param i32 i32) (result i32)
    block  ;; label = @1
      local.get 1
      i32.const 0
      i32.ge_s
      if  ;; label = @2
        local.get 1
        local.get 0
        i32.load offset=172
        i32.lt_s
        br_if 1 (;@1;)
      end
      unreachable
    end
    local.get 0
    i32.load offset=168
    local.get 1
    i32.const 1
    i32.shl
    i32.add
    i32.load16_u)
  ;; Function 11813
  ;; Public source: GrGLUniformHandler::samplerVariable(GrResourceHandle<GrGLSLUniformHandler::SamplerHandleKind>) const | src/gpu/ganesh/gl/GrGLUniformHandler.cpp | match: likely
  ;; Initial table slot: 8822
  (func $fn_11813 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    i32.const 104
    i32.add
    local.set 0
    block  ;; label = @1
      loop  ;; label = @2
        local.get 0
        i32.load
        local.get 0
        i32.load offset=16
        local.tee 2
        if  ;; label = @3
          local.get 1
          i32.const 40
          i32.mul
          i32.const 24
          i32.add
          local.tee 4
          local.get 2
          i32.const 40
          i32.add
          i32.lt_s
          br_if 2 (;@1;)
          local.get 1
          local.get 2
          i32.const 16
          i32.add
          i32.const 40
          i32.div_u
          i32.sub
          local.set 1
        end
        local.tee 0
        br_if 0 (;@2;)
      end
      unreachable
    end
    local.get 0
    local.get 4
    i32.add
    i32.load offset=12
    i32.const 8
    i32.add)
  ;; Function 11814
  ;; Public source: GrGLUniformHandler::getUniformCStr(GrResourceHandle<GrGLSLProgramDataManager::UniformHandleKind>) const | src/gpu/ganesh/gl/GrGLUniformHandler.cpp | match: exact
  ;; Initial table slot: 8818
  (func $fn_11814 (type 3) (param i32 i32) (result i32)
    local.get 0
    local.get 1
    local.get 0
    i32.load
    i32.load offset=8
    call_indirect (type 3)
    i32.load offset=12
    i32.const 8
    i32.add)
  ;; Function 11815
  ;; Public source: GrGLUniformHandler::~GrGLUniformHandler() | match: likely
  ;; Initial table slot: 8816
  (func $fn_11815 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.const 1850552
    i32.store
    local.get 0
    i32.load8_u offset=176
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=168
      call $free_if_nonzero_208
    end
    local.get 0
    i32.const 88
    i32.add
    local.tee 1
    call $fn_1827
    local.get 1
    call $fn_520
    local.get 0
    i32.const 8
    i32.add
    local.tee 1
    call $fn_1827
    local.get 1
    call $fn_520
    local.get 0
    call $free)
  ;; Function 11816
  ;; Public source: GrGLUniformHandler::~GrGLUniformHandler() | src/gpu/ganesh/gl/GrGLUniformHandler.cpp | match: exact
  ;; Initial table slot: 8815
  (func $fn_11816 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 1850552
    i32.store
    local.get 0
    i32.load8_u offset=176
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=168
      call $free_if_nonzero_208
    end
    local.get 0
    i32.const 88
    i32.add
    local.tee 1
    call $fn_1827
    local.get 1
    call $fn_520
    local.get 0
    i32.const 8
    i32.add
    local.tee 1
    call $fn_1827
    local.get 1
    call $fn_520
    local.get 0)
  ;; Function 11817
  ;; Public source: GrGLUniformHandler::appendUniformDecls(GrShaderFlags, SkString*) const | src/gpu/ganesh/gl/GrGLUniformHandler.cpp | match: close
  ;; Initial table slot: 8829
  (func $fn_11817 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=24
    local.set 4
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=40
        local.tee 5
        if  ;; label = @3
          local.get 0
          i32.const 24
          i32.add
          local.set 3
          br 1 (;@2;)
        end
        local.get 4
        i32.eqz
        br_if 1 (;@1;)
        loop  ;; label = @3
          block  ;; label = @4
            local.get 4
            i32.load
            local.set 6
            local.get 4
            i32.load offset=16
            local.tee 5
            br_if 0 (;@4;)
            local.get 6
            local.tee 4
            br_if 1 (;@3;)
            br 3 (;@1;)
          end
        end
        local.get 4
        local.set 3
        local.get 6
        local.set 4
      end
      loop  ;; label = @2
        i32.const 24
        local.set 6
        loop  ;; label = @3
          local.get 3
          local.get 6
          i32.add
          local.tee 7
          i32.load offset=24
          local.get 1
          i32.and
          if  ;; label = @4
            local.get 7
            local.get 0
            i32.load offset=4
            local.tee 7
            local.get 7
            i32.load
            i32.load offset=8
            call_indirect (type 1)
            i32.load offset=12
            local.set 9
            local.get 2
            call $fn_598
            local.get 2
            i32.const 104767
            call $fn_224
          end
          local.get 6
          i32.const 40
          i32.add
          local.tee 6
          local.get 5
          i32.le_s
          br_if 0 (;@3;)
        end
        loop  ;; label = @3
          local.get 4
          local.tee 3
          i32.eqz
          br_if 2 (;@1;)
          local.get 3
          i32.load
          local.set 4
          local.get 3
          i32.load offset=16
          local.tee 5
          i32.eqz
          br_if 0 (;@3;)
        end
        br 0 (;@2;)
      end
      unreachable
    end
    local.get 0
    i32.load offset=104
    local.set 3
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=120
        local.tee 7
        if  ;; label = @3
          local.get 0
          i32.const 104
          i32.add
          local.set 5
          br 1 (;@2;)
        end
        local.get 3
        i32.eqz
        br_if 1 (;@1;)
        local.get 3
        local.set 5
        loop  ;; label = @3
          local.get 5
          i32.load
          local.set 3
          local.get 5
          i32.load offset=16
          local.tee 7
          br_if 1 (;@2;)
          local.get 3
          local.tee 5
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      loop  ;; label = @2
        i32.const 24
        local.set 6
        loop  ;; label = @3
          local.get 5
          local.get 6
          i32.add
          local.tee 4
          i32.load offset=24
          local.get 1
          i32.and
          if  ;; label = @4
            local.get 4
            local.get 0
            i32.load offset=4
            local.tee 4
            local.get 4
            i32.load
            i32.load offset=8
            call_indirect (type 1)
            i32.load offset=12
            local.set 11
            local.get 2
            call $fn_598
            local.get 2
            i32.const 120322
            call $fn_224
          end
          local.get 6
          i32.const 40
          i32.add
          local.tee 6
          local.get 7
          i32.le_s
          br_if 0 (;@3;)
        end
        local.get 3
        i32.eqz
        br_if 1 (;@1;)
        loop  ;; label = @3
          local.get 3
          i32.load
          local.set 4
          local.get 3
          i32.load offset=16
          local.tee 7
          if  ;; label = @4
            local.get 3
            local.set 5
            local.get 4
            local.set 3
            br 2 (;@2;)
          end
          local.get 4
          local.tee 3
          br_if 0 (;@3;)
        end
      end
    end)
  ;; Function 11818
  ;; Public source: GrGLUniformHandler::addSampler(GrBackendFormat const&, GrSamplerState, skgpu::Swizzle const&, char const*, GrShaderCaps const*) | src/gpu/ganesh/gl/GrGLUniformHandler.cpp | match: close
  ;; Initial table slot: 8826
  (func $fn_11818 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 96
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i32.const 92
    i32.add
    local.tee 6
    local.get 0
    i32.load offset=4
    i32.const 117
    local.get 4
    i32.const 1
    call $fn_995
    local.get 1
    i32.load offset=92
    local.get 2
    i64.const 0
    i64.store offset=52 align=4
    local.get 2
    i32.const 0
    i32.store8 offset=48
    local.get 2
    i32.const 60
    i32.add
    local.tee 5
    i32.const 1853300
    i32.store
    local.get 5
    local.set 9
    local.get 2
    i32.const -64
    i32.sub
    local.tee 5
    i32.const 1853300
    i32.store
    local.get 2
    i32.const 68
    i32.add
    local.tee 10
    i32.const 1853300
    i32.store
    local.get 2
    i32.const 0
    i32.store offset=76
    local.get 2
    i32.const 80
    i32.add
    local.tee 11
    i32.const 1853300
    i32.store
    local.get 2
    i32.const 20
    i32.add
    local.get 6
    call $fn_234
    local.set 13
    i32.const 1
    i32.sub
    local.tee 1
    i32.const 3
    i32.ge_u
    if  ;; label = @1
      local.get 2
      i32.const 62
      i32.store offset=4
      local.get 2
      i32.const 56863
      i32.store
      i32.const 122730
      local.get 2
      call $fn_231
      unreachable
    end
    local.get 2
    i64.const 0
    i64.store offset=28 align=4
    local.get 2
    i32.const 2368803
    local.get 1
    i32.const 3
    i32.shl
    i32.const 16777208
    i32.and
    i32.shr_u
    i32.store8 offset=24
    local.get 2
    i32.const 36
    i32.add
    local.get 13
    call $fn_234
    local.set 1
    local.get 2
    i32.const 40
    i32.add
    local.tee 6
    i32.const 1853300
    i32.store
    local.get 2
    i32.const 44
    i32.add
    local.tee 12
    i32.const 1853300
    i32.store
    local.get 2
    local.get 2
    i32.load offset=32
    i32.store offset=56
    local.get 2
    local.get 2
    i64.load offset=24 align=4
    i64.store offset=48
    local.get 9
    i32.load
    local.tee 7
    local.get 1
    i32.load
    local.tee 8
    i32.ne
    if  ;; label = @1
      local.get 9
      local.get 8
      i32.store
      local.get 1
      local.get 7
      i32.store
    end
    local.get 5
    i32.load
    local.tee 7
    local.get 6
    i32.load
    local.tee 8
    i32.ne
    if  ;; label = @1
      local.get 5
      local.get 8
      i32.store
      local.get 6
      local.get 7
      i32.store
    end
    local.get 10
    i32.load
    local.tee 7
    local.get 12
    i32.load
    local.tee 8
    i32.ne
    if  ;; label = @1
      local.get 10
      local.get 8
      i32.store
      local.get 12
      local.get 7
      i32.store
    end
    local.get 12
    call $fn_209
    drop
    local.get 6
    call $fn_209
    drop
    local.get 1
    call $fn_209
    drop
    local.get 13
    call $fn_209
    drop
    local.get 2
    i64.const 2
    i64.store offset=72
    local.get 2
    i32.const 24
    i32.add
    local.get 4
    call $fn_236
    local.set 1
    local.get 11
    i32.load
    local.tee 4
    local.get 1
    i32.load
    local.tee 6
    i32.ne
    if  ;; label = @1
      local.get 11
      local.get 6
      i32.store
      local.get 1
      local.get 4
      i32.store
    end
    local.get 1
    call $fn_209
    drop
    local.get 2
    i32.const -1
    i32.store offset=84
    local.get 0
    i32.const 88
    i32.add
    local.get 2
    i32.const 48
    i32.add
    call $fn_6067
    global.get 0
    i32.const 32
    i32.sub
    local.tee 1
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=172
      local.tee 4
      local.get 0
      i32.load offset=176
      i32.const 1
      i32.shr_u
      i32.lt_s
      if  ;; label = @2
        local.get 0
        i32.load offset=168
        local.get 4
        i32.const 1
        i32.shl
        i32.add
        local.get 3
        i32.load16_u
        i32.store16
        br 1 (;@1;)
      end
      local.get 4
      i32.const 2147483647
      i32.eq
      if  ;; label = @2
        call $fn_230
        local.get 0
        i32.load offset=172
        local.set 4
      end
      local.get 1
      i64.const 2147483647
      i64.store offset=24
      local.get 1
      i32.const 2
      i32.store offset=16
      local.get 1
      i32.const 8
      i32.add
      local.get 1
      i32.const 16
      i32.add
      local.get 4
      i32.const 1
      i32.add
      f64.const 0x1.8p+0 (;=1.5;)
      call $fn_220
      local.get 0
      i32.load offset=172
      i32.const 1
      i32.shl
      local.tee 4
      local.get 1
      i32.load offset=8
      i32.add
      local.get 3
      i32.load16_u
      i32.store16
      local.get 1
      i64.load offset=8
      local.set 14
      block  ;; label = @2
        local.get 4
        i32.eqz
        local.tee 3
        br_if 0 (;@2;)
        local.get 3
        br_if 0 (;@2;)
        local.get 14
        i32.wrap_i64
        local.get 0
        i32.load offset=168
        local.get 4
        memory.copy
      end
      local.get 0
      i32.load8_u offset=176
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 0
        i32.load offset=168
        call $free_if_nonzero_208
      end
      local.get 0
      local.get 14
      i64.store32 offset=168
      local.get 0
      local.get 14
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      i32.const 1
      i32.or
      i32.store offset=176
      local.get 0
      i32.load offset=172
      local.set 4
    end
    local.get 0
    local.get 4
    i32.const 1
    i32.add
    i32.store offset=172
    local.get 1
    i32.const 32
    i32.add
    global.set 0
    local.get 0
    i32.load offset=124
    local.get 11
    call $fn_209
    drop
    local.get 10
    call $fn_209
    drop
    local.get 5
    call $fn_209
    drop
    local.get 9
    call $fn_209
    drop
    local.get 2
    i32.const 92
    i32.add
    call $fn_209
    drop
    local.get 2
    i32.const 96
    i32.add
    global.set 0
    i32.const 1
    i32.sub)
  ;; Function 11819
  ;; Public source: portable::lowp::gather_4444(SkRasterPipelineStage*, unsigned long, unsigned long, unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 760
  (func $fn_11819 (type 14) (param i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 0
    i32.load offset=4
    local.tee 2
    i32.load
    local.tee 1
    local.get 2
    v128.load32_splat offset=4
    local.tee 13
    local.get 6
    v128.const i32x4 0x00800000 0x00800000 0x00800000 0x00800000
    local.get 6
    v128.const i32x4 0x00800000 0x00800000 0x00800000 0x00800000
    f32x4.gt
    v128.bitselect
    local.tee 11
    local.get 2
    i32.load offset=12 align=1
    i32.const 1
    i32.sub
    i32x4.splat
    local.tee 6
    local.get 6
    local.get 11
    f32x4.gt
    v128.bitselect
    local.get 2
    i32.load8_u offset=80
    i32x4.splat
    local.tee 11
    i32x4.sub
    i32x4.trunc_sat_f32x4_s
    i32x4.mul
    local.get 4
    v128.const i32x4 0x00800000 0x00800000 0x00800000 0x00800000
    local.get 4
    v128.const i32x4 0x00800000 0x00800000 0x00800000 0x00800000
    f32x4.gt
    v128.bitselect
    local.tee 12
    local.get 2
    i32.load offset=8 align=1
    i32.const 1
    i32.sub
    i32x4.splat
    local.tee 4
    local.get 4
    local.get 12
    f32x4.gt
    v128.bitselect
    local.get 11
    i32x4.sub
    i32x4.trunc_sat_f32x4_s
    i32x4.add
    local.tee 12
    i32x4.extract_lane 3
    i32.const 1
    i32.shl
    i32.add
    local.get 1
    local.get 12
    i32x4.extract_lane 2
    i32.const 1
    i32.shl
    i32.add
    local.get 1
    local.get 12
    i32x4.extract_lane 1
    i32.const 1
    i32.shl
    i32.add
    local.get 1
    local.get 12
    i32x4.extract_lane 0
    i32.const 1
    i32.shl
    i32.add
    local.get 1
    local.get 13
    local.get 5
    v128.const i32x4 0x00800000 0x00800000 0x00800000 0x00800000
    local.get 5
    v128.const i32x4 0x00800000 0x00800000 0x00800000 0x00800000
    f32x4.gt
    v128.bitselect
    local.tee 5
    local.get 6
    local.get 6
    local.get 5
    f32x4.gt
    v128.bitselect
    local.get 11
    i32x4.sub
    i32x4.trunc_sat_f32x4_s
    i32x4.mul
    local.get 3
    v128.const i32x4 0x00800000 0x00800000 0x00800000 0x00800000
    local.get 3
    v128.const i32x4 0x00800000 0x00800000 0x00800000 0x00800000
    f32x4.gt
    v128.bitselect
    local.tee 3
    local.get 4
    local.get 4
    local.get 3
    f32x4.gt
    v128.bitselect
    local.get 11
    i32x4.sub
    i32x4.trunc_sat_f32x4_s
    i32x4.add
    local.tee 3
    i32x4.extract_lane 3
    i32.const 1
    i32.shl
    i32.add
    local.get 1
    local.get 3
    i32x4.extract_lane 2
    i32.const 1
    i32.shl
    i32.add
    local.get 1
    local.get 3
    i32x4.extract_lane 1
    i32.const 1
    i32.shl
    i32.add
    local.get 1
    local.get 3
    i32x4.extract_lane 0
    i32.const 1
    i32.shl
    i32.add
    v128.load16_splat
    v128.load16_lane 1
    v128.load16_lane 2
    v128.load16_lane 3
    v128.load16_lane 4
    v128.load16_lane 5
    v128.load16_lane 6
    v128.load16_lane 7
    local.tee 3
    i32.const 12
    i16x8.shr_u
    v128.const i32x4 0x00110011 0x00110011 0x00110011 0x00110011
    i16x8.mul
    local.get 3
    i32.const 8
    i16x8.shr_u
    v128.const i32x4 0x000f000f 0x000f000f 0x000f000f 0x000f000f
    v128.and
    v128.const i32x4 0x00110011 0x00110011 0x00110011 0x00110011
    i16x8.mul
    local.get 3
    i32.const 4
    i16x8.shr_u
    v128.const i32x4 0x000f000f 0x000f000f 0x000f000f 0x000f000f
    v128.and
    v128.const i32x4 0x00110011 0x00110011 0x00110011 0x00110011
    i16x8.mul
    local.get 3
    v128.const i32x4 0x000f000f 0x000f000f 0x000f000f 0x000f000f
    v128.and
    v128.const i32x4 0x00110011 0x00110011 0x00110011 0x00110011
    i16x8.mul
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 0
    i32.load offset=8
    call_indirect (type 14))
  ;; Function 11820
  ;; Public source: GrGLUniformHandler::internalAddUniformArray(GrProcessor const*, unsigned int, SkSLType, char const*, bool, int, char const**) | src/gpu/ganesh/gl/GrGLUniformHandler.cpp | match: exact
  ;; Initial table slot: 8828
  (func $fn_11820 (type 15) (param i32 i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 8
    global.set 0
    i32.const 117
    local.set 9
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 4
          i32.load8_u
          i32.const 115
          i32.sub
          br_table 0 (;@3;) 2 (;@1;) 1 (;@2;) 2 (;@1;)
        end
        local.get 4
        i32.load8_u offset=1
        i32.const 107
        i32.ne
        br_if 1 (;@1;)
        local.get 4
        i32.load8_u offset=2
        i32.const 95
        i32.ne
        br_if 1 (;@1;)
      end
      i32.const 0
      local.set 9
    end
    local.get 8
    i32.const 76
    i32.add
    local.tee 10
    local.get 0
    i32.load offset=4
    local.get 9
    local.get 4
    local.get 5
    call $fn_995
    local.get 8
    i64.const 0
    i64.store offset=36 align=4
    local.get 8
    i32.const 0
    i32.store8 offset=32
    local.get 8
    i32.const 44
    i32.add
    local.tee 5
    i32.const 1853300
    i32.store
    local.get 8
    i32.const 48
    i32.add
    local.tee 9
    i32.const 1853300
    i32.store
    local.get 8
    i32.const 52
    i32.add
    local.tee 13
    i32.const 1853300
    i32.store
    local.get 8
    i32.const 0
    i32.store offset=60
    local.get 8
    i32.const -64
    i32.sub
    local.tee 14
    i32.const 1853300
    i32.store
    local.get 8
    i32.const 4
    i32.add
    local.get 10
    call $fn_234
    local.set 15
    local.get 8
    local.get 6
    i32.store offset=16
    local.get 8
    i32.const 4
    i32.store offset=12
    local.get 8
    local.get 3
    i32.store8 offset=8
    local.get 8
    i32.const 20
    i32.add
    local.get 15
    call $fn_234
    local.set 3
    local.get 8
    i32.const 24
    i32.add
    local.tee 6
    i32.const 1853300
    i32.store
    local.get 8
    i32.const 28
    i32.add
    local.tee 10
    i32.const 1853300
    i32.store
    local.get 8
    local.get 8
    i32.load offset=16
    i32.store offset=40
    local.get 8
    local.get 8
    i64.load offset=8 align=4
    i64.store offset=32
    local.get 5
    i32.load
    local.tee 11
    local.get 3
    i32.load
    local.tee 12
    i32.ne
    if  ;; label = @1
      local.get 5
      local.get 12
      i32.store
      local.get 3
      local.get 11
      i32.store
    end
    local.get 9
    i32.load
    local.tee 11
    local.get 6
    i32.load
    local.tee 12
    i32.ne
    if  ;; label = @1
      local.get 9
      local.get 12
      i32.store
      local.get 6
      local.get 11
      i32.store
    end
    local.get 13
    i32.load
    local.tee 11
    local.get 10
    i32.load
    local.tee 12
    i32.ne
    if  ;; label = @1
      local.get 13
      local.get 12
      i32.store
      local.get 10
      local.get 11
      i32.store
    end
    local.get 10
    call $fn_209
    drop
    local.get 6
    call $fn_209
    drop
    local.get 3
    call $fn_209
    drop
    local.get 15
    call $fn_209
    drop
    local.get 8
    local.get 1
    i32.store offset=60
    local.get 8
    local.get 2
    i32.store offset=56
    local.get 8
    i32.const 8
    i32.add
    local.get 4
    call $fn_236
    local.set 1
    local.get 14
    i32.load
    local.tee 2
    local.get 1
    i32.load
    local.tee 3
    i32.ne
    if  ;; label = @1
      local.get 14
      local.get 3
      i32.store
      local.get 1
      local.get 2
      i32.store
    end
    local.get 1
    call $fn_209
    drop
    local.get 8
    i32.const -1
    i32.store offset=68
    local.get 0
    i32.const 8
    i32.add
    local.get 8
    i32.const 32
    i32.add
    call $fn_6067
    local.get 7
    if  ;; label = @1
      local.get 7
      local.get 0
      i32.load offset=8
      local.tee 1
      local.get 1
      i32.load offset=16
      i32.add
      i32.load offset=12
      i32.const 8
      i32.add
      i32.store
    end
    local.get 0
    i32.load offset=44
    local.get 14
    call $fn_209
    drop
    local.get 13
    call $fn_209
    drop
    local.get 9
    call $fn_209
    drop
    local.get 5
    call $fn_209
    drop
    local.get 8
    i32.const 76
    i32.add
    call $fn_209
    drop
    local.get 8
    i32.const 80
    i32.add
    global.set 0
    i32.const 1
    i32.sub)
  ;; Function 11821
  ;; Public source: SkSL::CodeGenerator::~CodeGenerator() | src/sksl/codegen/SkSLGLSLCodeGenerator.cpp (shared by several files) | match: exact
  ;; Initial table slot: 8813
  (func $fn_11821 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 1850532
    i32.store
    local.get 0)
  ;; Function 11822
  ;; Initial table slot: 8811
  (func $fn_11822 (type 0) (param i32)
    local.get 0
    call $fn_3692
    call $free)
  ;; Function 11823
  ;; Public source: portable::lowp::store_4444(SkRasterPipelineStage*, unsigned long, unsigned long, unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 759
  (func $fn_11823 (type 14) (param i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local v128 i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    i32.load
    local.get 12
    i32.load offset=4
    local.get 2
    i32.mul
    i32.const 1
    i32.shl
    i32.add
    local.get 1
    i32.const 1
    i32.shl
    i32.add
    local.get 4
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    i16x8.min_u
    v128.const i32x4 0x00080008 0x00080008 0x00080008 0x00080008
    i16x8.add
    local.tee 11
    i16x8.extract_lane_u 0
    i32.const 17
    i32.div_u
    i16x8.splat
    local.get 11
    i16x8.extract_lane_u 1
    i32.const 17
    i32.div_u
    i16x8.replace_lane 1
    local.get 11
    i16x8.extract_lane_u 2
    i32.const 17
    i32.div_u
    i16x8.replace_lane 2
    local.get 11
    i16x8.extract_lane_u 3
    i32.const 17
    i32.div_u
    i16x8.replace_lane 3
    local.get 11
    i16x8.extract_lane_u 4
    i32.const 17
    i32.div_u
    i16x8.replace_lane 4
    local.get 11
    i16x8.extract_lane_u 5
    i32.const 17
    i32.div_u
    i16x8.replace_lane 5
    local.get 11
    i16x8.extract_lane_u 6
    i32.const 17
    i32.div_u
    i16x8.replace_lane 6
    local.get 11
    i16x8.extract_lane_u 7
    i32.const 17
    i32.div_u
    i16x8.replace_lane 7
    i32.const 8
    i16x8.shl
    local.get 3
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    i16x8.min_u
    v128.const i32x4 0x00080008 0x00080008 0x00080008 0x00080008
    i16x8.add
    local.tee 11
    i16x8.extract_lane_u 0
    i32.const 17
    i32.div_u
    i16x8.splat
    local.get 11
    i16x8.extract_lane_u 1
    i32.const 17
    i32.div_u
    i16x8.replace_lane 1
    local.get 11
    i16x8.extract_lane_u 2
    i32.const 17
    i32.div_u
    i16x8.replace_lane 2
    local.get 11
    i16x8.extract_lane_u 3
    i32.const 17
    i32.div_u
    i16x8.replace_lane 3
    local.get 11
    i16x8.extract_lane_u 4
    i32.const 17
    i32.div_u
    i16x8.replace_lane 4
    local.get 11
    i16x8.extract_lane_u 5
    i32.const 17
    i32.div_u
    i16x8.replace_lane 5
    local.get 11
    i16x8.extract_lane_u 6
    i32.const 17
    i32.div_u
    i16x8.replace_lane 6
    local.get 11
    i16x8.extract_lane_u 7
    i32.const 17
    i32.div_u
    i16x8.replace_lane 7
    i32.const 12
    i16x8.shl
    v128.or
    local.get 5
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    i16x8.min_u
    v128.const i32x4 0x00080008 0x00080008 0x00080008 0x00080008
    i16x8.add
    local.tee 11
    i16x8.extract_lane_u 0
    i32.const 17
    i32.div_u
    i16x8.splat
    local.get 11
    i16x8.extract_lane_u 1
    i32.const 17
    i32.div_u
    i16x8.replace_lane 1
    local.get 11
    i16x8.extract_lane_u 2
    i32.const 17
    i32.div_u
    i16x8.replace_lane 2
    local.get 11
    i16x8.extract_lane_u 3
    i32.const 17
    i32.div_u
    i16x8.replace_lane 3
    local.get 11
    i16x8.extract_lane_u 4
    i32.const 17
    i32.div_u
    i16x8.replace_lane 4
    local.get 11
    i16x8.extract_lane_u 5
    i32.const 17
    i32.div_u
    i16x8.replace_lane 5
    local.get 11
    i16x8.extract_lane_u 6
    i32.const 17
    i32.div_u
    i16x8.replace_lane 6
    local.get 11
    i16x8.extract_lane_u 7
    i32.const 17
    i32.div_u
    i16x8.replace_lane 7
    i32.const 4
    i16x8.shl
    v128.or
    local.get 6
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    i16x8.min_u
    v128.const i32x4 0x00080008 0x00080008 0x00080008 0x00080008
    i16x8.add
    local.tee 11
    i16x8.extract_lane_u 0
    i32.const 17
    i32.div_u
    i16x8.splat
    local.get 11
    i16x8.extract_lane_u 1
    i32.const 17
    i32.div_u
    i16x8.replace_lane 1
    local.get 11
    i16x8.extract_lane_u 2
    i32.const 17
    i32.div_u
    i16x8.replace_lane 2
    local.get 11
    i16x8.extract_lane_u 3
    i32.const 17
    i32.div_u
    i16x8.replace_lane 3
    local.get 11
    i16x8.extract_lane_u 4
    i32.const 17
    i32.div_u
    i16x8.replace_lane 4
    local.get 11
    i16x8.extract_lane_u 5
    i32.const 17
    i32.div_u
    i16x8.replace_lane 5
    local.get 11
    i16x8.extract_lane_u 6
    i32.const 17
    i32.div_u
    i16x8.replace_lane 6
    local.get 11
    i16x8.extract_lane_u 7
    i32.const 17
    i32.div_u
    i16x8.replace_lane 7
    v128.or
    v128.store align=2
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
    local.get 0
    i32.load offset=8
    call_indirect (type 14))
  ;; Function 11824
  ;; Public source: portable::lowp::load_4444_dst(SkRasterPipelineStage*, unsigned long, unsigned long, unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 758
  (func $fn_11824 (type 14) (param i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 6
    local.get 0
    i32.load offset=4
    local.tee 11
    i32.load
    local.get 11
    i32.load offset=4
    local.get 2
    i32.mul
    i32.const 1
    i32.shl
    i32.add
    local.get 1
    i32.const 1
    i32.shl
    i32.add
    v128.load align=2
    local.tee 3
    i32.const 12
    i16x8.shr_u
    v128.const i32x4 0x00110011 0x00110011 0x00110011 0x00110011
    i16x8.mul
    local.get 3
    i32.const 8
    i16x8.shr_u
    v128.const i32x4 0x000f000f 0x000f000f 0x000f000f 0x000f000f
    v128.and
    v128.const i32x4 0x00110011 0x00110011 0x00110011 0x00110011
    i16x8.mul
    local.get 3
    i32.const 4
    i16x8.shr_u
    v128.const i32x4 0x000f000f 0x000f000f 0x000f000f 0x000f000f
    v128.and
    v128.const i32x4 0x00110011 0x00110011 0x00110011 0x00110011
    i16x8.mul
    local.get 3
    v128.const i32x4 0x000f000f 0x000f000f 0x000f000f 0x000f000f
    v128.and
    v128.const i32x4 0x00110011 0x00110011 0x00110011 0x00110011
    i16x8.mul
    local.get 0
    i32.load offset=8
    call_indirect (type 14))
  ;; Function 11825
  ;; Public source: std::__2::__function::__func<GrGLProgram::bindTextures(GrGeometryProcessor const&, GrSurfaceProxy const* const*, GrPipeline const&)::$_0, std::__2::allocator<GrGLProgram::bindTextures(GrGeometryProcessor const&, GrSurfaceProxy const* const*, GrPipeline const&)::$_0>, void (GrTextureEffect const&)>::operator()(GrTextureEffect const&) | src/gpu/ganesh/gl/GrGLProgram.cpp | match: exact
  ;; Initial table slot: 8809
  (func $fn_11825 (type 2) (param i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    i32.load offset=4
    local.get 2
    local.get 1
    v128.load offset=56 align=4
    v128.store offset=32 align=8
    local.get 2
    local.get 1
    i32.load16_u offset=52
    i32.store16 offset=30
    local.get 1
    i32.load offset=44
    local.tee 1
    if (result i32)  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=12
      call_indirect (type 1)
    else
      i32.const 0
    end
    local.tee 1
    local.get 1
    i32.load
    i32.const 12
    i32.sub
    i32.load
    i32.add
    i32.load offset=8
    local.tee 1
    if (result i32)  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=48
      call_indirect (type 1)
    else
      i32.const 0
    end
    local.set 1
    i32.load offset=76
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
    local.get 2
    v128.load offset=32 align=8
    v128.store offset=8 align=8
    local.get 0
    local.get 2
    i32.const 8
    i32.add
    local.get 1
    call $fn_2158
    local.get 2
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 11826
  ;; Public source: std::__2::__function::__func<GrGLProgram::bindTextures(GrGeometryProcessor const&, GrSurfaceProxy const* const*, GrPipeline const&)::$_0, std::__2::allocator<GrGLProgram::bindTextures(GrGeometryProcessor const&, GrSurfaceProxy const* const*, GrPipeline const&)::$_0>, void (GrTextureEffect const&)>::__clone(std::__2::__function::__base<void (GrTextureEffect const&)>*) const | src/gpu/ganesh/gl/GrGLProgram.cpp | match: exact
  ;; Initial table slot: 8806
  (func $fn_11826 (type 2) (param i32 i32)
    local.get 1
    i32.const 1850372
    i32.store
    local.get 1
    local.get 0
    i64.load offset=4 align=4
    i64.store offset=4 align=4)
  ;; Function 11827
  ;; Public source: std::__2::__function::__func<GrGLProgram::bindTextures(GrGeometryProcessor const&, GrSurfaceProxy const* const*, GrPipeline const&)::$_0, std::__2::allocator<GrGLProgram::bindTextures(GrGeometryProcessor const&, GrSurfaceProxy const* const*, GrPipeline const&)::$_0>, void (GrTextureEffect const&)>::__clone() const | src/gpu/ganesh/gl/GrGLProgram.cpp | match: exact
  ;; Initial table slot: 8805
  (func $fn_11827 (type 1) (param i32) (result i32)
    (local i32)
    i32.const 12
    call $allocate_or_abort_207
    local.tee 1
    i32.const 1850372
    i32.store
    local.get 1
    local.get 0
    i64.load offset=4 align=4
    i64.store offset=4 align=4
    local.get 1)
  ;; Function 11828
  ;; Initial table slot: 8803
  (func $fn_11828 (type 4) (param i32 i32 i32)
    local.get 2
    local.get 0
    i32.load offset=4
    i32.const 80
    i32.add
    local.get 1
    local.get 2
    i32.load
    i32.load offset=12
    call_indirect (type 4))
  ;; Function 11829
  ;; Initial table slot: 8800
  (func $fn_11829 (type 2) (param i32 i32)
    local.get 1
    local.get 0
    i32.load offset=4
    i32.store offset=4
    local.get 1
    i32.const 1850336
    i32.store)
  ;; Function 11830
  ;; Initial table slot: 8799
  (func $fn_11830 (type 1) (param i32) (result i32)
    (local i32)
    i32.const 8
    call $allocate_or_abort_207
    local.tee 1
    local.get 0
    i32.load offset=4
    i32.store offset=4
    local.get 1
    i32.const 1850336
    i32.store
    local.get 1)
  ;; Function 11831
  ;; Public source: GrGLProgram::~GrGLProgram() | match: likely
  ;; Initial table slot: 8797
  (func $fn_11831 (type 0) (param i32)
    local.get 0
    call $fn_6075
    call $free)
  ;; Function 11832
  ;; Public source: portable::lowp::load_4444(SkRasterPipelineStage*, unsigned long, unsigned long, unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 757
  (func $fn_11832 (type 14) (param i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 0
    i32.load offset=4
    local.tee 11
    i32.load
    local.get 11
    i32.load offset=4
    local.get 2
    i32.mul
    i32.const 1
    i32.shl
    i32.add
    local.get 1
    i32.const 1
    i32.shl
    i32.add
    v128.load align=2
    local.tee 3
    i32.const 12
    i16x8.shr_u
    v128.const i32x4 0x00110011 0x00110011 0x00110011 0x00110011
    i16x8.mul
    local.get 3
    i32.const 8
    i16x8.shr_u
    v128.const i32x4 0x000f000f 0x000f000f 0x000f000f 0x000f000f
    v128.and
    v128.const i32x4 0x00110011 0x00110011 0x00110011 0x00110011
    i16x8.mul
    local.get 3
    i32.const 4
    i16x8.shr_u
    v128.const i32x4 0x000f000f 0x000f000f 0x000f000f 0x000f000f
    v128.and
    v128.const i32x4 0x00110011 0x00110011 0x00110011 0x00110011
    i16x8.mul
    local.get 3
    v128.const i32x4 0x000f000f 0x000f000f 0x000f000f 0x000f000f
    v128.and
    v128.const i32x4 0x00110011 0x00110011 0x00110011 0x00110011
    i16x8.mul
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 0
    i32.load offset=8
    call_indirect (type 14))
  ;; Function 11833
  ;; Public source: GrGLProgramDataManager::~GrGLProgramDataManager() | match: likely
  ;; Initial table slot: 8773
  (func $fn_11833 (type 0) (param i32)
    local.get 0
    i32.const 1850212
    i32.store
    local.get 0
    i32.load8_u offset=12
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=4
      call $free_if_nonzero_208
    end
    local.get 0
    call $free)
  ;; Function 11834
  ;; Public source: GrGLProgramDataManager::~GrGLProgramDataManager() | src/gpu/ganesh/gl/GrGLProgramDataManager.cpp | match: exact
  ;; Initial table slot: 8772
  (func $fn_11834 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 1850212
    i32.store
    local.get 0
    i32.load8_u offset=12
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=4
      call $free_if_nonzero_208
    end
    local.get 0)
  ;; Function 11835
  ;; Public source: GrGLProgramDataManager::setMatrix4fv(GrResourceHandle<GrGLSLProgramDataManager::UniformHandleKind>, int, float const*) const | src/gpu/ganesh/gl/GrGLProgramDataManager.cpp | match: close
  ;; Initial table slot: 8795
  (func $fn_11835 (type 6) (param i32 i32 i32 i32)
    block  ;; label = @1
      local.get 1
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      i32.load offset=8
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=4
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      i32.load
      local.tee 1
      i32.const -1
      i32.ne
      if  ;; label = @2
        local.get 0
        i32.load offset=16
        i32.load offset=72
        i32.load offset=4
        local.tee 0
        i32.const 3552
        i32.add
        local.get 1
        local.get 2
        i32.const 0
        local.get 3
        local.get 0
        i32.load offset=3548
        call_indirect (type 9)
      end
      return
    end
    unreachable)
  ;; Function 11836
  ;; Public source: GrGLProgramDataManager::setMatrix3fv(GrResourceHandle<GrGLSLProgramDataManager::UniformHandleKind>, int, float const*) const | src/gpu/ganesh/gl/GrGLProgramDataManager.cpp | match: close
  ;; Initial table slot: 8794
  (func $fn_11836 (type 6) (param i32 i32 i32 i32)
    block  ;; label = @1
      local.get 1
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      i32.load offset=8
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=4
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      i32.load
      local.tee 1
      i32.const -1
      i32.ne
      if  ;; label = @2
        local.get 0
        i32.load offset=16
        i32.load offset=72
        i32.load offset=4
        local.tee 0
        i32.const 3532
        i32.add
        local.get 1
        local.get 2
        i32.const 0
        local.get 3
        local.get 0
        i32.load offset=3528
        call_indirect (type 9)
      end
      return
    end
    unreachable)
  ;; Function 11837
  ;; Public source: GrGLProgramDataManager::setMatrix2fv(GrResourceHandle<GrGLSLProgramDataManager::UniformHandleKind>, int, float const*) const | src/gpu/ganesh/gl/GrGLProgramDataManager.cpp | match: close
  ;; Initial table slot: 8793
  (func $fn_11837 (type 6) (param i32 i32 i32 i32)
    block  ;; label = @1
      local.get 1
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      i32.load offset=8
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=4
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      i32.load
      local.tee 1
      i32.const -1
      i32.ne
      if  ;; label = @2
        local.get 0
        i32.load offset=16
        i32.load offset=72
        i32.load offset=4
        local.tee 0
        i32.const 3512
        i32.add
        local.get 1
        local.get 2
        i32.const 0
        local.get 3
        local.get 0
        i32.load offset=3508
        call_indirect (type 9)
      end
      return
    end
    unreachable)
  ;; Function 11838
  ;; Public source: GrGLProgramDataManager::setMatrix4f(GrResourceHandle<GrGLSLProgramDataManager::UniformHandleKind>, float const*) const | src/gpu/ganesh/gl/GrGLProgramDataManager.cpp | match: close
  ;; Initial table slot: 8792
  (func $fn_11838 (type 4) (param i32 i32 i32)
    block  ;; label = @1
      local.get 1
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      i32.load offset=8
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=4
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      i32.load
      local.tee 1
      i32.const -1
      i32.ne
      if  ;; label = @2
        local.get 0
        i32.load offset=16
        i32.load offset=72
        i32.load offset=4
        local.tee 0
        i32.const 3552
        i32.add
        local.get 1
        i32.const 1
        i32.const 0
        local.get 2
        local.get 0
        i32.load offset=3548
        call_indirect (type 9)
      end
      return
    end
    unreachable)
  ;; Function 11839
  ;; Public source: GrGLProgramDataManager::setMatrix3f(GrResourceHandle<GrGLSLProgramDataManager::UniformHandleKind>, float const*) const | src/gpu/ganesh/gl/GrGLProgramDataManager.cpp | match: close
  ;; Initial table slot: 8791
  (func $fn_11839 (type 4) (param i32 i32 i32)
    block  ;; label = @1
      local.get 1
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      i32.load offset=8
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=4
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      i32.load
      local.tee 1
      i32.const -1
      i32.ne
      if  ;; label = @2
        local.get 0
        i32.load offset=16
        i32.load offset=72
        i32.load offset=4
        local.tee 0
        i32.const 3532
        i32.add
        local.get 1
        i32.const 1
        i32.const 0
        local.get 2
        local.get 0
        i32.load offset=3528
        call_indirect (type 9)
      end
      return
    end
    unreachable)
  ;; Function 11840
  ;; Public source: GrGLProgramDataManager::setMatrix2f(GrResourceHandle<GrGLSLProgramDataManager::UniformHandleKind>, float const*) const | src/gpu/ganesh/gl/GrGLProgramDataManager.cpp | match: close
  ;; Initial table slot: 8790
  (func $fn_11840 (type 4) (param i32 i32 i32)
    block  ;; label = @1
      local.get 1
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      i32.load offset=8
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=4
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      i32.load
      local.tee 1
      i32.const -1
      i32.ne
      if  ;; label = @2
        local.get 0
        i32.load offset=16
        i32.load offset=72
        i32.load offset=4
        local.tee 0
        i32.const 3512
        i32.add
        local.get 1
        i32.const 1
        i32.const 0
        local.get 2
        local.get 0
        i32.load offset=3508
        call_indirect (type 9)
      end
      return
    end
    unreachable)
  ;; Function 11841
  ;; Public source: portable::lowp::gather_565(SkRasterPipelineStage*, unsigned long, unsigned long, unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 756
  (func $fn_11841 (type 14) (param i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 0
    i32.load offset=4
    local.tee 2
    i32.load
    local.tee 1
    local.get 2
    v128.load32_splat offset=4
    local.tee 13
    local.get 6
    v128.const i32x4 0x00800000 0x00800000 0x00800000 0x00800000
    local.get 6
    v128.const i32x4 0x00800000 0x00800000 0x00800000 0x00800000
    f32x4.gt
    v128.bitselect
    local.tee 11
    local.get 2
    i32.load offset=12 align=1
    i32.const 1
    i32.sub
    i32x4.splat
    local.tee 6
    local.get 6
    local.get 11
    f32x4.gt
    v128.bitselect
    local.get 2
    i32.load8_u offset=80
    i32x4.splat
    local.tee 11
    i32x4.sub
    i32x4.trunc_sat_f32x4_s
    i32x4.mul
    local.get 4
    v128.const i32x4 0x00800000 0x00800000 0x00800000 0x00800000
    local.get 4
    v128.const i32x4 0x00800000 0x00800000 0x00800000 0x00800000
    f32x4.gt
    v128.bitselect
    local.tee 12
    local.get 2
    i32.load offset=8 align=1
    i32.const 1
    i32.sub
    i32x4.splat
    local.tee 4
    local.get 4
    local.get 12
    f32x4.gt
    v128.bitselect
    local.get 11
    i32x4.sub
    i32x4.trunc_sat_f32x4_s
    i32x4.add
    local.tee 12
    i32x4.extract_lane 3
    i32.const 1
    i32.shl
    i32.add
    local.get 1
    local.get 12
    i32x4.extract_lane 2
    i32.const 1
    i32.shl
    i32.add
    local.get 1
    local.get 12
    i32x4.extract_lane 1
    i32.const 1
    i32.shl
    i32.add
    local.get 1
    local.get 12
    i32x4.extract_lane 0
    i32.const 1
    i32.shl
    i32.add
    local.get 1
    local.get 13
    local.get 5
    v128.const i32x4 0x00800000 0x00800000 0x00800000 0x00800000
    local.get 5
    v128.const i32x4 0x00800000 0x00800000 0x00800000 0x00800000
    f32x4.gt
    v128.bitselect
    local.tee 5
    local.get 6
    local.get 6
    local.get 5
    f32x4.gt
    v128.bitselect
    local.get 11
    i32x4.sub
    i32x4.trunc_sat_f32x4_s
    i32x4.mul
    local.get 3
    v128.const i32x4 0x00800000 0x00800000 0x00800000 0x00800000
    local.get 3
    v128.const i32x4 0x00800000 0x00800000 0x00800000 0x00800000
    f32x4.gt
    v128.bitselect
    local.tee 3
    local.get 4
    local.get 4
    local.get 3
    f32x4.gt
    v128.bitselect
    local.get 11
    i32x4.sub
    i32x4.trunc_sat_f32x4_s
    i32x4.add
    local.tee 3
    i32x4.extract_lane 3
    i32.const 1
    i32.shl
    i32.add
    local.get 1
    local.get 3
    i32x4.extract_lane 2
    i32.const 1
    i32.shl
    i32.add
    local.get 1
    local.get 3
    i32x4.extract_lane 1
    i32.const 1
    i32.shl
    i32.add
    local.get 1
    local.get 3
    i32x4.extract_lane 0
    i32.const 1
    i32.shl
    i32.add
    v128.load16_splat
    v128.load16_lane 1
    v128.load16_lane 2
    v128.load16_lane 3
    v128.load16_lane 4
    v128.load16_lane 5
    v128.load16_lane 6
    v128.load16_lane 7
    local.tee 3
    i32.const 8
    i16x8.shr_u
    v128.const i32x4 0x00f800f8 0x00f800f8 0x00f800f8 0x00f800f8
    v128.and
    local.get 3
    i32.const 13
    i16x8.shr_u
    v128.or
    local.get 3
    i32.const 5
    i16x8.shr_u
    v128.const i32x4 0x003f003f 0x003f003f 0x003f003f 0x003f003f
    v128.and
    local.tee 4
    i32.const 2
    i16x8.shl
    local.get 4
    i32.const 4
    i16x8.shr_u
    v128.or
    local.get 3
    v128.const i32x4 0x001f001f 0x001f001f 0x001f001f 0x001f001f
    v128.and
    local.tee 3
    i32.const 3
    i16x8.shl
    local.get 3
    i32.const 2
    i16x8.shr_u
    v128.or
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 0
    i32.load offset=8
    call_indirect (type 14))
  ;; Function 11842
  ;; Public source: GrGLProgramDataManager::set4f(GrResourceHandle<GrGLSLProgramDataManager::UniformHandleKind>, float, float, float, float) const | src/gpu/ganesh/gl/GrGLProgramDataManager.cpp | match: close
  ;; Initial table slot: 8788
  (func $fn_11842 (type 43) (param i32 i32 f32 f32 f32 f32)
    block  ;; label = @1
      local.get 1
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      i32.load offset=8
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=4
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      i32.load
      local.tee 1
      i32.const -1
      i32.ne
      if  ;; label = @2
        local.get 0
        i32.load offset=16
        i32.load offset=72
        i32.load offset=4
        local.tee 0
        i32.const 3432
        i32.add
        local.get 1
        local.get 2
        local.get 3
        local.get 4
        local.get 5
        local.get 0
        i32.load offset=3428
        call_indirect (type 43)
      end
      return
    end
    unreachable)
  ;; Function 11843
  ;; Public source: GrGLProgramDataManager::set4iv(GrResourceHandle<GrGLSLProgramDataManager::UniformHandleKind>, int, int const*) const | src/gpu/ganesh/gl/GrGLProgramDataManager.cpp | match: close
  ;; Initial table slot: 8787
  (func $fn_11843 (type 6) (param i32 i32 i32 i32)
    block  ;; label = @1
      local.get 1
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      i32.load offset=8
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=4
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      i32.load
      local.tee 1
      i32.const -1
      i32.ne
      if  ;; label = @2
        local.get 0
        i32.load offset=16
        i32.load offset=72
        i32.load offset=4
        local.tee 0
        i32.const 3492
        i32.add
        local.get 1
        local.get 2
        local.get 3
        local.get 0
        i32.load offset=3488
        call_indirect (type 6)
      end
      return
    end
    unreachable)
  ;; Function 11844
  ;; Public source: GrGLProgramDataManager::set4i(GrResourceHandle<GrGLSLProgramDataManager::UniformHandleKind>, int, int, int, int) const | src/gpu/ganesh/gl/GrGLProgramDataManager.cpp | match: close
  ;; Initial table slot: 8786
  (func $fn_11844 (type 11) (param i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 1
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      i32.load offset=8
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=4
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      i32.load
      local.tee 1
      i32.const -1
      i32.ne
      if  ;; label = @2
        local.get 0
        i32.load offset=16
        i32.load offset=72
        i32.load offset=4
        local.tee 0
        i32.const 3452
        i32.add
        local.get 1
        local.get 2
        local.get 3
        local.get 4
        local.get 5
        local.get 0
        i32.load offset=3448
        call_indirect (type 11)
      end
      return
    end
    unreachable)
  ;; Function 11845
  ;; Public source: GrGLProgramDataManager::set3fv(GrResourceHandle<GrGLSLProgramDataManager::UniformHandleKind>, int, float const*) const | src/gpu/ganesh/gl/GrGLProgramDataManager.cpp | match: close
  ;; Initial table slot: 8785
  (func $fn_11845 (type 6) (param i32 i32 i32 i32)
    block  ;; label = @1
      local.get 1
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      i32.load offset=8
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=4
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      i32.load
      local.tee 1
      i32.const -1
      i32.ne
      if  ;; label = @2
        local.get 0
        i32.load offset=16
        i32.load offset=72
        i32.load offset=4
        local.tee 0
        i32.const 3392
        i32.add
        local.get 1
        local.get 2
        local.get 3
        local.get 0
        i32.load offset=3388
        call_indirect (type 6)
      end
      return
    end
    unreachable)
  ;; Function 11846
  ;; Public source: GrGLProgramDataManager::set3f(GrResourceHandle<GrGLSLProgramDataManager::UniformHandleKind>, float, float, float) const | src/gpu/ganesh/gl/GrGLProgramDataManager.cpp | match: close
  ;; Initial table slot: 8784
  (func $fn_11846 (type 80) (param i32 i32 f32 f32 f32)
    block  ;; label = @1
      local.get 1
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      i32.load offset=8
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=4
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      i32.load
      local.tee 1
      i32.const -1
      i32.ne
      if  ;; label = @2
        local.get 0
        i32.load offset=16
        i32.load offset=72
        i32.load offset=4
        local.tee 0
        i32.const 3352
        i32.add
        local.get 1
        local.get 2
        local.get 3
        local.get 4
        local.get 0
        i32.load offset=3348
        call_indirect (type 80)
      end
      return
    end
    unreachable)
  ;; Function 11847
  ;; Public source: GrGLProgramDataManager::set3iv(GrResourceHandle<GrGLSLProgramDataManager::UniformHandleKind>, int, int const*) const | src/gpu/ganesh/gl/GrGLProgramDataManager.cpp | match: exact
  ;; Initial table slot: 8783
  (func $fn_11847 (type 6) (param i32 i32 i32 i32)
    block  ;; label = @1
      local.get 1
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      i32.load offset=8
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=4
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      i32.load
      local.tee 1
      i32.const -1
      i32.ne
      if  ;; label = @2
        local.get 0
        i32.load offset=16
        i32.load offset=72
        i32.load offset=4
        local.tee 0
        i32.const 3412
        i32.add
        local.get 1
        local.get 2
        local.get 3
        local.get 0
        i32.load offset=3408
        call_indirect (type 6)
      end
      return
    end
    unreachable)
  ;; Function 11848
  ;; Public source: GrGLProgramDataManager::set3i(GrResourceHandle<GrGLSLProgramDataManager::UniformHandleKind>, int, int, int) const | src/gpu/ganesh/gl/GrGLProgramDataManager.cpp | match: close
  ;; Initial table slot: 8782
  (func $fn_11848 (type 9) (param i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 1
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      i32.load offset=8
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=4
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      i32.load
      local.tee 1
      i32.const -1
      i32.ne
      if  ;; label = @2
        local.get 0
        i32.load offset=16
        i32.load offset=72
        i32.load offset=4
        local.tee 0
        i32.const 3372
        i32.add
        local.get 1
        local.get 2
        local.get 3
        local.get 4
        local.get 0
        i32.load offset=3368
        call_indirect (type 9)
      end
      return
    end
    unreachable)
  ;; Function 11849
  ;; Public source: GrGLProgramDataManager::set2f(GrResourceHandle<GrGLSLProgramDataManager::UniformHandleKind>, float, float) const | src/gpu/ganesh/gl/GrGLProgramDataManager.cpp | match: close
  ;; Initial table slot: 8780
  (func $fn_11849 (type 30) (param i32 i32 f32 f32)
    block  ;; label = @1
      local.get 1
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      i32.load offset=8
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=4
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      i32.load
      local.tee 1
      i32.const -1
      i32.ne
      if  ;; label = @2
        local.get 0
        i32.load offset=16
        i32.load offset=72
        i32.load offset=4
        local.tee 0
        i32.const 3272
        i32.add
        local.get 1
        local.get 2
        local.get 3
        local.get 0
        i32.load offset=3268
        call_indirect (type 30)
      end
      return
    end
    unreachable)
  ;; Function 11850
  ;; Public source: GrGLProgramDataManager::set2iv(GrResourceHandle<GrGLSLProgramDataManager::UniformHandleKind>, int, int const*) const | src/gpu/ganesh/gl/GrGLProgramDataManager.cpp | match: close
  ;; Initial table slot: 8779
  (func $fn_11850 (type 6) (param i32 i32 i32 i32)
    block  ;; label = @1
      local.get 1
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      i32.load offset=8
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=4
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      i32.load
      local.tee 1
      i32.const -1
      i32.ne
      if  ;; label = @2
        local.get 0
        i32.load offset=16
        i32.load offset=72
        i32.load offset=4
        local.tee 0
        i32.const 3332
        i32.add
        local.get 1
        local.get 2
        local.get 3
        local.get 0
        i32.load offset=3328
        call_indirect (type 6)
      end
      return
    end
    unreachable)
  ;; Function 11851
  ;; Public source: portable::lowp::store_565(SkRasterPipelineStage*, unsigned long, unsigned long, unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 755
  (func $fn_11851 (type 14) (param i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local v128 i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    i32.load
    local.get 12
    i32.load offset=4
    local.get 2
    i32.mul
    i32.const 1
    i32.shl
    i32.add
    local.get 1
    i32.const 1
    i32.shl
    i32.add
    local.get 4
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    i16x8.min_u
    v128.const i32x4 0x00150015 0x00150015 0x00150015 0x00150015
    i16x8.mul
    v128.const i32x4 0x002a002a 0x002a002a 0x002a002a 0x002a002a
    i16x8.add
    local.tee 11
    i16x8.extract_lane_u 0
    i32.const 85
    i32.div_u
    i16x8.splat
    local.get 11
    i16x8.extract_lane_u 1
    i32.const 85
    i32.div_u
    i16x8.replace_lane 1
    local.get 11
    i16x8.extract_lane_u 2
    i32.const 85
    i32.div_u
    i16x8.replace_lane 2
    local.get 11
    i16x8.extract_lane_u 3
    i32.const 85
    i32.div_u
    i16x8.replace_lane 3
    local.get 11
    i16x8.extract_lane_u 4
    i32.const 85
    i32.div_u
    i16x8.replace_lane 4
    local.get 11
    i16x8.extract_lane_u 5
    i32.const 85
    i32.div_u
    i16x8.replace_lane 5
    local.get 11
    i16x8.extract_lane_u 6
    i32.const 85
    i32.div_u
    i16x8.replace_lane 6
    local.get 11
    i16x8.extract_lane_u 7
    i32.const 85
    i32.div_u
    i16x8.replace_lane 7
    i32.const 5
    i16x8.shl
    local.get 3
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    i16x8.min_u
    v128.const i32x4 0x00090009 0x00090009 0x00090009 0x00090009
    i16x8.mul
    v128.const i32x4 0x00240024 0x00240024 0x00240024 0x00240024
    i16x8.add
    local.tee 11
    i16x8.extract_lane_u 0
    i32.const 74
    i32.div_u
    i16x8.splat
    local.get 11
    i16x8.extract_lane_u 1
    i32.const 74
    i32.div_u
    i16x8.replace_lane 1
    local.get 11
    i16x8.extract_lane_u 2
    i32.const 74
    i32.div_u
    i16x8.replace_lane 2
    local.get 11
    i16x8.extract_lane_u 3
    i32.const 74
    i32.div_u
    i16x8.replace_lane 3
    local.get 11
    i16x8.extract_lane_u 4
    i32.const 74
    i32.div_u
    i16x8.replace_lane 4
    local.get 11
    i16x8.extract_lane_u 5
    i32.const 74
    i32.div_u
    i16x8.replace_lane 5
    local.get 11
    i16x8.extract_lane_u 6
    i32.const 74
    i32.div_u
    i16x8.replace_lane 6
    local.get 11
    i16x8.extract_lane_u 7
    i32.const 74
    i32.div_u
    i16x8.replace_lane 7
    i32.const 11
    i16x8.shl
    v128.or
    local.get 5
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    i16x8.min_u
    v128.const i32x4 0x00090009 0x00090009 0x00090009 0x00090009
    i16x8.mul
    v128.const i32x4 0x00240024 0x00240024 0x00240024 0x00240024
    i16x8.add
    local.tee 11
    i16x8.extract_lane_u 0
    i32.const 74
    i32.div_u
    i16x8.splat
    local.get 11
    i16x8.extract_lane_u 1
    i32.const 74
    i32.div_u
    i16x8.replace_lane 1
    local.get 11
    i16x8.extract_lane_u 2
    i32.const 74
    i32.div_u
    i16x8.replace_lane 2
    local.get 11
    i16x8.extract_lane_u 3
    i32.const 74
    i32.div_u
    i16x8.replace_lane 3
    local.get 11
    i16x8.extract_lane_u 4
    i32.const 74
    i32.div_u
    i16x8.replace_lane 4
    local.get 11
    i16x8.extract_lane_u 5
    i32.const 74
    i32.div_u
    i16x8.replace_lane 5
    local.get 11
    i16x8.extract_lane_u 6
    i32.const 74
    i32.div_u
    i16x8.replace_lane 6
    local.get 11
    i16x8.extract_lane_u 7
    i32.const 74
    i32.div_u
    i16x8.replace_lane 7
    v128.or
    v128.store align=2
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
    local.get 0
    i32.load offset=8
    call_indirect (type 14))
  ;; Function 11852
  ;; Public source: GrGLProgramDataManager::set2i(GrResourceHandle<GrGLSLProgramDataManager::UniformHandleKind>, int, int) const | src/gpu/ganesh/gl/GrGLProgramDataManager.cpp | match: close
  ;; Initial table slot: 8778
  (func $fn_11852 (type 6) (param i32 i32 i32 i32)
    block  ;; label = @1
      local.get 1
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      i32.load offset=8
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=4
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      i32.load
      local.tee 1
      i32.const -1
      i32.ne
      if  ;; label = @2
        local.get 0
        i32.load offset=16
        i32.load offset=72
        i32.load offset=4
        local.tee 0
        i32.const 3292
        i32.add
        local.get 1
        local.get 2
        local.get 3
        local.get 0
        i32.load offset=3288
        call_indirect (type 6)
      end
      return
    end
    unreachable)
  ;; Function 11853
  ;; Public source: GrGLProgramDataManager::set1fv(GrResourceHandle<GrGLSLProgramDataManager::UniformHandleKind>, int, float const*) const | src/gpu/ganesh/gl/GrGLProgramDataManager.cpp | match: close
  ;; Initial table slot: 8777
  (func $fn_11853 (type 6) (param i32 i32 i32 i32)
    block  ;; label = @1
      local.get 1
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      i32.load offset=8
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=4
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      i32.load
      local.tee 1
      i32.const -1
      i32.ne
      if  ;; label = @2
        local.get 0
        i32.load offset=16
        i32.load offset=72
        i32.load offset=4
        local.tee 0
        i32.const 3232
        i32.add
        local.get 1
        local.get 2
        local.get 3
        local.get 0
        i32.load offset=3228
        call_indirect (type 6)
      end
      return
    end
    unreachable)
  ;; Function 11854
  ;; Public source: GrGLProgramDataManager::set1f(GrResourceHandle<GrGLSLProgramDataManager::UniformHandleKind>, float) const | src/gpu/ganesh/gl/GrGLProgramDataManager.cpp | match: close
  ;; Initial table slot: 8776
  (func $fn_11854 (type 34) (param i32 i32 f32)
    block  ;; label = @1
      local.get 1
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      i32.load offset=8
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=4
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      i32.load
      local.tee 1
      i32.const -1
      i32.ne
      if  ;; label = @2
        local.get 0
        i32.load offset=16
        i32.load offset=72
        i32.load offset=4
        local.tee 0
        i32.const 3192
        i32.add
        local.get 1
        local.get 2
        local.get 0
        i32.load offset=3188
        call_indirect (type 34)
      end
      return
    end
    unreachable)
  ;; Function 11855
  ;; Public source: GrGLProgramDataManager::set1iv(GrResourceHandle<GrGLSLProgramDataManager::UniformHandleKind>, int, int const*) const | src/gpu/ganesh/gl/GrGLProgramDataManager.cpp | match: close
  ;; Initial table slot: 8775
  (func $fn_11855 (type 6) (param i32 i32 i32 i32)
    block  ;; label = @1
      local.get 1
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      i32.load offset=8
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=4
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      i32.load
      local.tee 1
      i32.const -1
      i32.ne
      if  ;; label = @2
        local.get 0
        i32.load offset=16
        i32.load offset=72
        i32.load offset=4
        local.tee 0
        i32.const 3252
        i32.add
        local.get 1
        local.get 2
        local.get 3
        local.get 0
        i32.load offset=3248
        call_indirect (type 6)
      end
      return
    end
    unreachable)
  ;; Function 11856
  ;; Public source: GrGLProgramDataManager::set1i(GrResourceHandle<GrGLSLProgramDataManager::UniformHandleKind>, int) const | src/gpu/ganesh/gl/GrGLProgramDataManager.cpp | match: close
  ;; Initial table slot: 8774
  (func $fn_11856 (type 4) (param i32 i32 i32)
    block  ;; label = @1
      local.get 1
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      i32.load offset=8
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=4
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      i32.load
      local.tee 1
      i32.const -1
      i32.ne
      if  ;; label = @2
        local.get 0
        i32.load offset=16
        i32.load offset=72
        i32.load offset=4
        local.tee 0
        i32.const 3212
        i32.add
        local.get 1
        local.get 2
        local.get 0
        i32.load offset=3208
        call_indirect (type 4)
      end
      return
    end
    unreachable)
  ;; Function 11857
  ;; Public source: GrGLCaps::getRenderTargetSampleCount(int, GrBackendFormat const&) const | src/gpu/ganesh/gl/GrGLCaps.cpp | match: exact
  ;; Initial table slot: 8748
  (func $fn_11857 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        local.get 2
        call $fn_485
        i32.const 6
        i32.shl
        i32.add
        local.tee 2
        i32.load offset=236
        local.tee 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const 1
        i32.gt_s
        local.tee 4
        i32.eqz
        if  ;; label = @3
          local.get 3
          i32.const 0
          i32.le_s
          br_if 2 (;@1;)
          local.get 2
          i32.load offset=228
          i32.load
          i32.const 1
          i32.eq
          return
        end
        local.get 1
        i32.const 1
        local.get 4
        select
        local.set 4
        local.get 2
        i32.load offset=228
        local.tee 2
        local.get 3
        i32.const 2
        i32.shl
        i32.add
        local.set 3
        loop  ;; label = @3
          local.get 4
          local.get 2
          i32.load
          local.tee 1
          i32.gt_s
          if  ;; label = @4
            local.get 2
            i32.const 4
            i32.add
            local.tee 2
            local.get 3
            i32.ne
            br_if 1 (;@3;)
            br 2 (;@2;)
          end
        end
        i32.const 4
        local.get 1
        local.get 1
        i32.const 4
        i32.ge_s
        select
        local.get 1
        local.get 0
        i32.load8_u offset=90
        select
        local.set 5
      end
      local.get 5
      return
    end
    unreachable)
  ;; Function 11858
  ;; Public source: GrGLCaps::maxRenderTargetSampleCount(GrBackendFormat const&) const | src/gpu/ganesh/gl/GrGLCaps.cpp | match: exact
  ;; Initial table slot: 8745
  (func $fn_11858 (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 0
    local.get 1
    call $fn_485
    i32.const 6
    i32.shl
    i32.add
    local.tee 2
    i32.load offset=236
    local.tee 1
    i32.eqz
    if  ;; label = @1
      i32.const 0
      return
    end
    local.get 1
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      i32.const 4
      local.get 2
      i32.load offset=228
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      i32.const 4
      i32.sub
      i32.load
      local.tee 1
      local.get 1
      i32.const 4
      i32.ge_s
      select
      local.get 1
      local.get 0
      i32.load8_u offset=90
      select
      return
    end
    unreachable)
  ;; Function 11859
  ;; Initial table slot: 8741
  (func $fn_11859 (type 0) (param i32)
    local.get 0
    call $fn_6080
    call $free)
  ;; Function 11860
  ;; Public source: portable::lowp::load_565_dst(SkRasterPipelineStage*, unsigned long, unsigned long, unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 754
  (func $fn_11860 (type 14) (param i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 6
    local.get 0
    i32.load offset=4
    local.tee 11
    i32.load
    local.get 11
    i32.load offset=4
    local.get 2
    i32.mul
    i32.const 1
    i32.shl
    i32.add
    local.get 1
    i32.const 1
    i32.shl
    i32.add
    v128.load align=2
    local.tee 3
    i32.const 8
    i16x8.shr_u
    v128.const i32x4 0x00f800f8 0x00f800f8 0x00f800f8 0x00f800f8
    v128.and
    local.get 3
    i32.const 13
    i16x8.shr_u
    v128.or
    local.get 3
    i32.const 5
    i16x8.shr_u
    v128.const i32x4 0x003f003f 0x003f003f 0x003f003f 0x003f003f
    v128.and
    local.tee 4
    i32.const 2
    i16x8.shl
    local.get 4
    i32.const 4
    i16x8.shr_u
    v128.or
    local.get 3
    v128.const i32x4 0x001f001f 0x001f001f 0x001f001f 0x001f001f
    v128.and
    local.tee 3
    i32.const 3
    i16x8.shl
    local.get 3
    i32.const 2
    i16x8.shr_u
    v128.or
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    local.get 0
    i32.load offset=8
    call_indirect (type 14))
  ;; Function 11861
  ;; Initial table slot: 8755
  (func $fn_11861 (type 9) (param i32 i32 i32 i32 i32)
    local.get 0
    i32.const 0
    i32.store offset=148
    local.get 0
    i64.const 292057776128
    i64.store offset=140 align=4
    local.get 0
    local.get 0
    i32.store offset=136
    global.get 0
    i32.const 160
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i32.const 0
    i32.store offset=156
    local.get 2
    i64.const 292057776128
    i64.store offset=148 align=4
    local.get 2
    local.get 2
    i32.const 8
    i32.add
    i32.store offset=144
    local.get 0
    i32.const 136
    i32.add
    local.tee 4
    local.get 2
    i32.const 144
    i32.add
    call $fn_1789
    local.get 0
    local.get 2
    i32.load offset=156
    i32.store offset=148
    local.get 2
    i32.load8_u offset=152
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 2
      i32.load offset=144
      call $free_if_nonzero_208
    end
    local.get 2
    i64.const 0
    i64.store offset=16 align=4
    local.get 2
    local.get 4
    i32.store offset=12
    local.get 2
    i32.const 1845792
    i32.store offset=8
    local.get 2
    i32.const 8
    i32.add
    local.get 3
    local.get 1
    call $fn_6211
    local.get 0
    local.get 0
    i32.load offset=140
    i32.const 2
    i32.shl
    i32.store offset=148
    local.get 2
    i32.const 160
    i32.add
    global.set 0)
  ;; Function 11862
  ;; Initial table slot: 8754
  (func $fn_11862 (type 58) (param i32 i32) (result i64)
    local.get 1
    call $fn_485
    i64.extend_i32_s)
  ;; Function 11863
  ;; Public source: GrGLCaps::maxStencilBytesPerBlock() const | src/gpu/ganesh/gl/GrGLCaps.cpp | match: exact
  ;; Initial table slot: 8757
  (func $fn_11863 (type 1) (param i32) (result i32)
    (local i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=104
      local.tee 2
      if  ;; label = @2
        local.get 0
        i32.load offset=100
        local.tee 0
        local.get 2
        i32.const 2
        i32.shl
        i32.add
        local.set 2
        loop  ;; label = @3
          local.get 0
          i32.load
          local.tee 3
          i32.const 28
          i32.ge_u
          br_if 2 (;@1;)
          local.get 1
          local.get 3
          i32.const 2
          i32.shl
          i32.const 875400
          i32.add
          i32.load
          local.tee 3
          local.get 1
          local.get 3
          i32.gt_u
          select
          local.set 1
          local.get 0
          i32.const 4
          i32.add
          local.tee 0
          local.get 2
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 1
      return
    end
    unreachable)
  ;; Function 11864
  ;; Initial table slot: 8756
  (func $fn_11864 (type 3) (param i32 i32) (result i32)
    local.get 0
    i32.load8_u offset=172
    i32.const 64
    i32.and
    i32.eqz)
  ;; Function 11865
  ;; Public source: GrGLCaps::onGetDstSampleFlagsForProxy(GrRenderTargetProxy const*) const | src/gpu/ganesh/gl/GrGLCaps.cpp | match: exact
  ;; Initial table slot: 8767
  (func $fn_11865 (type 3) (param i32 i32) (result i32)
    local.get 1
    local.get 1
    i32.load
    i32.const 12
    i32.sub
    i32.load
    i32.add
    local.tee 0
    local.get 0
    i32.load
    i32.load offset=16
    call_indirect (type 1)
    i32.const 0
    i32.ne)
  ;; Function 11866
  ;; Initial table slot: 8753
  (func $fn_11866 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32)
    i32.const 12816
    local.set 3
    block  ;; label = @1
      local.get 0
      local.get 1
      call $fn_485
      i32.const 6
      i32.shl
      i32.add
      local.tee 0
      i32.load offset=244
      local.tee 4
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=240
      local.set 0
      i32.const 0
      local.set 1
      loop  ;; label = @2
        local.get 2
        local.get 0
        local.get 1
        i32.const 20
        i32.mul
        i32.add
        local.tee 5
        i32.load
        i32.ne
        if  ;; label = @3
          local.get 4
          local.get 1
          i32.const 1
          i32.add
          local.tee 1
          i32.ne
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
      end
      local.get 5
      i32.load16_u offset=10
      local.set 3
    end
    local.get 3)
  ;; Function 11867
  ;; Initial table slot: 8766
  (func $fn_11867 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32)
    i32.const 12816
    local.set 3
    block  ;; label = @1
      local.get 0
      local.get 1
      call $fn_485
      i32.const 6
      i32.shl
      i32.add
      local.tee 0
      i32.load offset=244
      local.tee 4
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=240
      local.set 0
      i32.const 0
      local.set 1
      loop  ;; label = @2
        local.get 2
        local.get 0
        local.get 1
        i32.const 20
        i32.mul
        i32.add
        local.tee 5
        i32.load
        i32.ne
        if  ;; label = @3
          local.get 4
          local.get 1
          i32.const 1
          i32.add
          local.tee 1
          i32.ne
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
      end
      local.get 5
      i32.load16_u offset=8
      local.set 3
    end
    local.get 3)
  ;; Function 11868
  ;; Initial table slot: 8752
  (func $fn_11868 (type 4) (param i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 2
                br_table 4 (;@2;) 0 (;@6;) 1 (;@5;) 2 (;@4;) 3 (;@3;)
              end
              local.get 1
              i32.load8_u offset=1272
              i32.const 1
              i32.and
              if  ;; label = @6
                local.get 0
                i32.const 37492
                i32.const 3553
                call $fn_1154
                return
              end
              local.get 1
              i32.load8_u offset=1208
              i32.const 1
              i32.and
              if  ;; label = @6
                local.get 0
                i32.const 36196
                i32.const 3553
                call $fn_1154
                return
              end
              br 4 (;@1;)
            end
            local.get 1
            i32.load8_u offset=1336
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 0
              i32.const 33776
              i32.const 3553
              call $fn_1154
              return
            end
            br 3 (;@1;)
          end
          local.get 1
          i32.load8_u offset=1400
          i32.const 1
          i32.and
          if  ;; label = @4
            local.get 0
            i32.const 33777
            i32.const 3553
            call $fn_1154
            return
          end
          br 2 (;@1;)
        end
        unreachable
      end
      local.get 0
      i32.const 0
      i32.store8 offset=96
      local.get 0
      i64.const 5
      i64.store offset=88
      local.get 0
      i32.const 0
      i32.store8 offset=80
      return
    end
    local.get 0
    i32.const 0
    i32.store8 offset=96
    local.get 0
    i64.const 5
    i64.store offset=88
    local.get 0
    i32.const 0
    i32.store8 offset=80)
  ;; Function 11869
  ;; Initial table slot: 8762
  (func $fn_11869 (type 4) (param i32 i32 i32)
    (local i32)
    i32.const 32856
    local.set 3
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
                                              block  ;; label = @22
                                                block  ;; label = @23
                                                  block  ;; label = @24
                                                    block  ;; label = @25
                                                      block  ;; label = @26
                                                        block  ;; label = @27
                                                          block  ;; label = @28
                                                            block  ;; label = @29
                                                              local.get 1
                                                              local.get 2
                                                              i32.const 2
                                                              i32.shl
                                                              i32.add
                                                              i32.load offset=1784
                                                              br_table 0 (;@29;) 28 (;@1;) 27 (;@2;) 1 (;@28;) 2 (;@27;) 3 (;@26;) 4 (;@25;) 5 (;@24;) 6 (;@23;) 8 (;@21;) 9 (;@20;) 10 (;@19;) 11 (;@18;) 12 (;@17;) 13 (;@16;) 14 (;@15;) 15 (;@14;) 16 (;@13;) 17 (;@12;) 18 (;@11;) 19 (;@10;) 20 (;@9;) 21 (;@8;) 22 (;@7;) 7 (;@22;) 23 (;@6;) 24 (;@5;) 25 (;@4;) 26 (;@3;)
                                                            end
                                                            local.get 0
                                                            i32.const 0
                                                            i32.store8 offset=96
                                                            local.get 0
                                                            i64.const 5
                                                            i64.store offset=88
                                                            local.get 0
                                                            i32.const 0
                                                            i32.store8 offset=80
                                                            return
                                                          end
                                                          i32.const 32828
                                                          local.set 3
                                                          br 26 (;@1;)
                                                        end
                                                        i32.const 32832
                                                        local.set 3
                                                        br 25 (;@1;)
                                                      end
                                                      i32.const 32837
                                                      local.set 3
                                                      br 24 (;@1;)
                                                    end
                                                    i32.const 37793
                                                    local.set 3
                                                    br 23 (;@1;)
                                                  end
                                                  i32.const 36194
                                                  local.set 3
                                                  br 22 (;@1;)
                                                end
                                                i32.const 34842
                                                local.set 3
                                                br 21 (;@1;)
                                              end
                                              i32.const 34846
                                              local.set 3
                                              br 20 (;@1;)
                                            end
                                            i32.const 33325
                                            local.set 3
                                            br 19 (;@1;)
                                          end
                                          i32.const 32849
                                          local.set 3
                                          br 18 (;@1;)
                                        end
                                        i32.const 38586
                                        local.set 3
                                        br 17 (;@1;)
                                      end
                                      i32.const 33323
                                      local.set 3
                                      br 16 (;@1;)
                                    end
                                    i32.const 32857
                                    local.set 3
                                    br 15 (;@1;)
                                  end
                                  i32.const 32854
                                  local.set 3
                                  br 14 (;@1;)
                                end
                                i32.const 35907
                                local.set 3
                                br 13 (;@1;)
                              end
                              i32.const 36196
                              local.set 3
                              br 12 (;@1;)
                            end
                            i32.const 37492
                            local.set 3
                            br 11 (;@1;)
                          end
                          i32.const 33776
                          local.set 3
                          br 10 (;@1;)
                        end
                        i32.const 33777
                        local.set 3
                        br 9 (;@1;)
                      end
                      i32.const 33322
                      local.set 3
                      br 8 (;@1;)
                    end
                    i32.const 33324
                    local.set 3
                    br 7 (;@1;)
                  end
                  i32.const 32859
                  local.set 3
                  br 6 (;@1;)
                end
                i32.const 33327
                local.set 3
                br 5 (;@1;)
              end
              i32.const 36168
              local.set 3
              br 4 (;@1;)
            end
            i32.const 36169
            local.set 3
            br 3 (;@1;)
          end
          i32.const 35056
          local.set 3
          br 2 (;@1;)
        end
        unreachable
      end
      i32.const 33321
      local.set 3
    end
    local.get 0
    local.get 3
    i32.const 3553
    call $fn_1154)
  ;; Function 11870
  ;; Public source: portable::lowp::load_565(SkRasterPipelineStage*, unsigned long, unsigned long, unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 753
  (func $fn_11870 (type 14) (param i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 0
    i32.load offset=4
    local.tee 11
    i32.load
    local.get 11
    i32.load offset=4
    local.get 2
    i32.mul
    i32.const 1
    i32.shl
    i32.add
    local.get 1
    i32.const 1
    i32.shl
    i32.add
    v128.load align=2
    local.tee 3
    i32.const 8
    i16x8.shr_u
    v128.const i32x4 0x00f800f8 0x00f800f8 0x00f800f8 0x00f800f8
    v128.and
    local.get 3
    i32.const 13
    i16x8.shr_u
    v128.or
    local.get 3
    i32.const 5
    i16x8.shr_u
    v128.const i32x4 0x003f003f 0x003f003f 0x003f003f 0x003f003f
    v128.and
    local.tee 4
    i32.const 2
    i16x8.shl
    local.get 4
    i32.const 4
    i16x8.shr_u
    v128.or
    local.get 3
    v128.const i32x4 0x001f001f 0x001f001f 0x001f001f 0x001f001f
    v128.and
    local.tee 3
    i32.const 3
    i16x8.shl
    local.get 3
    i32.const 2
    i16x8.shr_u
    v128.or
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 0
    i32.load offset=8
    call_indirect (type 14))
  ;; Function 11871
  ;; Public source: GrGLCaps::onAreColorTypeAndFormatCompatible(GrColorType, GrBackendFormat const&) const | src/gpu/ganesh/gl/GrGLCaps.cpp | match: exact
  ;; Initial table slot: 8764
  (func $fn_11871 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32)
    local.get 2
    i32.load offset=92
    i32.const 3
    i32.eq
    if  ;; label = @1
      i32.const 1
      return
    end
    local.get 0
    local.get 2
    call $fn_485
    i32.const 6
    i32.shl
    i32.add
    local.tee 0
    i32.load offset=244
    local.tee 3
    i32.const 0
    i32.le_s
    if  ;; label = @1
      i32.const 0
      return
    end
    local.get 0
    i32.load offset=240
    local.set 0
    i32.const 0
    local.set 2
    loop  ;; label = @1
      local.get 0
      local.get 2
      i32.const 20
      i32.mul
      i32.add
      i32.load
      local.get 1
      i32.eq
      local.tee 4
      i32.eqz
      if  ;; label = @2
        local.get 2
        i32.const 1
        i32.add
        local.tee 2
        local.get 3
        i32.ne
        br_if 1 (;@1;)
      end
    end
    local.get 4)
  ;; Function 11872
  ;; Public source: GrGLCaps::isFormatCopyable(GrBackendFormat const&) const | src/gpu/ganesh/gl/GrGLCaps.cpp | match: exact
  ;; Initial table slot: 8744
  (func $fn_11872 (type 3) (param i32 i32) (result i32)
    local.get 0
    local.get 1
    call $fn_485
    i32.const 6
    i32.shl
    i32.add
    i32.load8_u offset=184
    i32.const 2
    i32.and
    i32.const 1
    i32.shr_u)
  ;; Function 11873
  ;; Public source: GrGLCaps::isFormatRenderable(GrBackendFormat const&, int) const | src/gpu/ganesh/gl/GrGLCaps.cpp | match: exact
  ;; Initial table slot: 8747
  (func $fn_11873 (type 5) (param i32 i32 i32) (result i32)
    (local i32)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.load offset=92
            i32.const 2
            i32.sub
            br_table 0 (;@4;) 2 (;@2;) 1 (;@3;)
          end
          local.get 0
          i32.load8_u offset=169
          i32.const 16
          i32.and
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 0
        local.get 1
        call $fn_485
        i32.const 6
        i32.shl
        i32.add
        local.tee 3
        i32.load offset=236
        local.tee 1
        if (result i32)  ;; label = @3
          local.get 1
          i32.const 0
          i32.le_s
          br_if 2 (;@1;)
          i32.const 4
          local.get 3
          i32.load offset=228
          local.get 1
          i32.const 2
          i32.shl
          i32.add
          i32.const 4
          i32.sub
          i32.load
          local.tee 1
          local.get 1
          i32.const 4
          i32.ge_s
          select
          local.get 1
          local.get 0
          i32.load8_u offset=90
          select
        else
          i32.const 0
        end
        local.get 2
        i32.ge_s
        local.set 3
      end
      local.get 3
      return
    end
    unreachable)
  ;; Function 11874
  ;; Public source: GrGLCaps::isFormatAsColorTypeRenderable(GrColorType, GrBackendFormat const&, int) const | src/gpu/ganesh/gl/GrGLCaps.cpp | match: exact
  ;; Initial table slot: 8746
  (func $fn_11874 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 2
            i32.load offset=92
            i32.const 2
            i32.sub
            br_table 0 (;@4;) 2 (;@2;) 1 (;@3;)
          end
          local.get 0
          i32.load8_u offset=169
          i32.const 16
          i32.and
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 0
        local.get 2
        call $fn_485
        local.tee 5
        i32.const 6
        i32.shl
        i32.add
        local.tee 2
        i32.load offset=244
        local.tee 6
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 2
        i32.load offset=240
        local.set 4
        i32.const 0
        local.set 2
        block  ;; label = @3
          loop  ;; label = @4
            local.get 4
            local.get 2
            i32.const 20
            i32.mul
            i32.add
            local.tee 7
            i32.load
            local.get 1
            i32.eq
            br_if 1 (;@3;)
            local.get 2
            i32.const 1
            i32.add
            local.tee 2
            local.get 6
            i32.ne
            br_if 0 (;@4;)
          end
          i32.const 0
          return
        end
        local.get 7
        i32.load8_u offset=4
        i32.const 2
        i32.and
        i32.eqz
        if  ;; label = @3
          i32.const 0
          return
        end
        local.get 0
        local.get 5
        i32.const 6
        i32.shl
        i32.add
        local.tee 2
        i32.load offset=236
        local.tee 1
        if (result i32)  ;; label = @3
          local.get 1
          i32.const 0
          i32.le_s
          br_if 2 (;@1;)
          i32.const 4
          local.get 2
          i32.load offset=228
          local.get 1
          i32.const 2
          i32.shl
          i32.add
          i32.const 4
          i32.sub
          i32.load
          local.tee 1
          local.get 1
          i32.const 4
          i32.ge_s
          select
          local.get 1
          local.get 0
          i32.load8_u offset=90
          select
        else
          i32.const 0
        end
        local.get 3
        i32.ge_s
        local.set 4
      end
      local.get 4
      return
    end
    unreachable)
  ;; Function 11875
  ;; Public source: GrGLCaps::isFormatTexturable(GrBackendFormat const&, GrTextureType) const | src/gpu/ganesh/gl/GrGLCaps.cpp | match: exact
  ;; Initial table slot: 8743
  (func $fn_11875 (type 5) (param i32 i32 i32) (result i32)
    block (result i32)  ;; label = @1
      local.get 2
      i32.const 2
      i32.eq
      if  ;; label = @2
        i32.const 0
        local.get 0
        i32.load8_u offset=169
        i32.const 16
        i32.and
        i32.eqz
        br_if 1 (;@1;)
        drop
      end
      local.get 0
      local.get 1
      call $fn_485
      i32.const 6
      i32.shl
      i32.add
      i32.load8_u offset=184
      i32.const 1
      i32.and
    end)
  ;; Function 11876
  ;; Initial table slot: 8742
  (func $fn_11876 (type 3) (param i32 i32) (result i32)
    local.get 1
    call $fn_485
    i32.const 15
    i32.eq)
  ;; Function 11877
  ;; Public source: GrGLCaps::onIsWindowRectanglesSupportedForRT(GrBackendRenderTarget const&) const | src/gpu/ganesh/gl/GrGLCaps.cpp | match: exact
  ;; Initial table slot: 8763
  (func $fn_11877 (type 3) (param i32 i32) (result i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    i32.const 0
    i32.store8 offset=12
    local.get 0
    i32.const 0
    i32.store offset=8
    local.get 1
    local.get 0
    i32.const 4
    i32.add
    call $fn_6090
    drop
    local.get 0
    i32.load offset=4
    local.get 0
    i32.const 16
    i32.add
    global.set 0
    i32.const 0
    i32.ne)
  ;; Function 11878
  ;; Public source: GrGLCaps::supportedWritePixelsColorType(GrColorType, GrBackendFormat const&, GrColorType) const | src/gpu/ganesh/gl/GrGLCaps.cpp | match: exact
  ;; Initial table slot: 8750
  (func $fn_11878 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 1
    local.get 3
    call $fn_485
    i32.const 6
    i32.shl
    i32.add
    local.tee 7
    i32.load offset=244
    local.tee 1
    i32.const 0
    local.get 1
    i32.const 0
    i32.gt_s
    select
    local.set 8
    local.get 7
    i32.load offset=184
    local.set 9
    i32.const 0
    local.set 1
    loop  ;; label = @1
      block  ;; label = @2
        local.get 1
        local.get 8
        i32.eq
        br_if 0 (;@2;)
        local.get 7
        i32.load offset=240
        local.get 1
        i32.const 20
        i32.mul
        i32.add
        local.tee 3
        i32.load
        local.get 2
        i32.ne
        local.tee 10
        i32.eqz
        if  ;; label = @3
          local.get 3
          i32.load offset=16
          local.tee 11
          i32.const 0
          i32.le_s
          br_if 1 (;@2;)
          local.get 3
          i32.load offset=12
          local.set 12
          i32.const 0
          local.set 3
          loop  ;; label = @4
            local.get 12
            local.get 3
            i32.const 20
            i32.mul
            i32.add
            local.tee 6
            i32.load offset=8
            if  ;; label = @5
              local.get 4
              local.get 6
              i32.load
              local.tee 6
              i32.eq
              if  ;; label = @6
                local.get 4
                local.set 5
                br 4 (;@2;)
              end
              local.get 5
              local.get 6
              local.get 5
              select
              local.set 5
            end
            local.get 3
            i32.const 1
            i32.add
            local.tee 3
            local.get 11
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 1
        i32.const 1
        i32.add
        local.set 1
        local.get 10
        br_if 1 (;@1;)
      end
    end
    local.get 0
    local.get 5
    i32.store
    local.get 0
    local.get 9
    i32.const 4
    i32.shr_u
    i32.const 1
    i32.and
    i32.store offset=4)
  ;; Function 11879
  ;; Public source: portable::lowp::gather_a8(SkRasterPipelineStage*, unsigned long, unsigned long, unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 752
  (func $fn_11879 (type 14) (param i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 0
    i32.load offset=4
    local.tee 2
    i32.load
    local.tee 1
    local.get 2
    v128.load32_splat offset=4
    local.tee 13
    local.get 6
    v128.const i32x4 0x00800000 0x00800000 0x00800000 0x00800000
    local.get 6
    v128.const i32x4 0x00800000 0x00800000 0x00800000 0x00800000
    f32x4.gt
    v128.bitselect
    local.tee 11
    local.get 2
    i32.load offset=12 align=1
    i32.const 1
    i32.sub
    i32x4.splat
    local.tee 6
    local.get 6
    local.get 11
    f32x4.gt
    v128.bitselect
    local.get 2
    i32.load8_u offset=80
    i32x4.splat
    local.tee 11
    i32x4.sub
    i32x4.trunc_sat_f32x4_s
    i32x4.mul
    local.get 4
    v128.const i32x4 0x00800000 0x00800000 0x00800000 0x00800000
    local.get 4
    v128.const i32x4 0x00800000 0x00800000 0x00800000 0x00800000
    f32x4.gt
    v128.bitselect
    local.tee 12
    local.get 2
    i32.load offset=8 align=1
    i32.const 1
    i32.sub
    i32x4.splat
    local.tee 4
    local.get 4
    local.get 12
    f32x4.gt
    v128.bitselect
    local.get 11
    i32x4.sub
    i32x4.trunc_sat_f32x4_s
    i32x4.add
    local.tee 12
    i32x4.extract_lane 3
    i32.add
    local.get 1
    local.get 12
    i32x4.extract_lane 2
    i32.add
    local.get 1
    local.get 12
    i32x4.extract_lane 1
    i32.add
    local.get 1
    local.get 12
    i32x4.extract_lane 0
    i32.add
    local.get 1
    local.get 13
    local.get 5
    v128.const i32x4 0x00800000 0x00800000 0x00800000 0x00800000
    local.get 5
    v128.const i32x4 0x00800000 0x00800000 0x00800000 0x00800000
    f32x4.gt
    v128.bitselect
    local.tee 5
    local.get 6
    local.get 6
    local.get 5
    f32x4.gt
    v128.bitselect
    local.get 11
    i32x4.sub
    i32x4.trunc_sat_f32x4_s
    i32x4.mul
    local.get 3
    v128.const i32x4 0x00800000 0x00800000 0x00800000 0x00800000
    local.get 3
    v128.const i32x4 0x00800000 0x00800000 0x00800000 0x00800000
    f32x4.gt
    v128.bitselect
    local.tee 3
    local.get 4
    local.get 4
    local.get 3
    f32x4.gt
    v128.bitselect
    local.get 11
    i32x4.sub
    i32x4.trunc_sat_f32x4_s
    i32x4.add
    local.tee 3
    i32x4.extract_lane 3
    i32.add
    local.get 1
    local.get 3
    i32x4.extract_lane 2
    i32.add
    local.get 1
    local.get 3
    i32x4.extract_lane 1
    i32.add
    local.get 1
    local.get 3
    i32x4.extract_lane 0
    i32.add
    v128.load8_splat
    v128.load8_lane 1
    v128.load8_lane 2
    v128.load8_lane 3
    v128.load8_lane 4
    v128.load8_lane 5
    v128.load8_lane 6
    v128.load8_lane 7
    i16x8.extend_low_i8x16_u
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 0
    i32.load offset=8
    call_indirect (type 14))
  ;; Function 11880
  ;; Initial table slot: 8765
  (func $fn_11880 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    i32.const 5
    local.set 5
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 3
            i32.load8_u offset=96
            i32.const 1
            i32.eq
            if (result i32)  ;; label = @5
              local.get 3
              local.get 3
              i32.load
              i32.load offset=8
              call_indirect (type 1)
            else
              i32.const 0
            end
            br_table 2 (;@2;) 1 (;@3;) 1 (;@3;) 3 (;@1;) 0 (;@4;)
          end
          unreachable
        end
        i32.const 7
        local.set 5
        br 1 (;@1;)
      end
      local.get 1
      local.get 3
      call $fn_485
      i32.const 6
      i32.shl
      i32.add
      local.tee 3
      local.set 8
      local.get 3
      i32.load offset=244
      local.set 3
      local.get 4
      i32.const 8
      i32.ne
      if  ;; label = @2
        i32.const 0
        local.set 5
        local.get 3
        i32.const 0
        local.get 3
        i32.const 0
        i32.gt_s
        select
        local.set 13
        loop  ;; label = @3
          local.get 7
          local.get 13
          i32.eq
          br_if 2 (;@1;)
          local.get 8
          i32.load offset=240
          local.get 7
          i32.const 20
          i32.mul
          i32.add
          local.tee 1
          i32.load
          local.get 2
          i32.ne
          local.tee 10
          i32.eqz
          if  ;; label = @4
            local.get 1
            i32.load offset=16
            local.tee 11
            i32.const 0
            i32.le_s
            br_if 3 (;@1;)
            local.get 1
            i32.load offset=12
            local.set 12
            i32.const 0
            local.set 3
            loop  ;; label = @5
              block  ;; label = @6
                local.get 12
                local.get 3
                i32.const 20
                i32.mul
                i32.add
                local.tee 6
                i32.load offset=12
                i32.eqz
                br_if 0 (;@6;)
                local.get 8
                i32.load8_u offset=216
                i32.eqz
                if  ;; label = @7
                  local.get 6
                  i32.load8_u offset=16
                  br_if 1 (;@6;)
                end
                block (result i32)  ;; label = @7
                  i32.const 0
                  local.get 8
                  i32.load8_u offset=184
                  i32.const 16
                  i32.and
                  i32.eqz
                  br_if 0 (;@7;)
                  drop
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 6
                        i32.load offset=4
                        local.tee 1
                        i32.const 32818
                        i32.le_s
                        if  ;; label = @11
                          local.get 1
                          i32.const 5120
                          i32.sub
                          local.tee 1
                          i32.const 11
                          i32.gt_u
                          br_if 3 (;@8;)
                          i32.const 1
                          local.get 1
                          i32.shl
                          local.tee 1
                          i32.const 112
                          i32.and
                          br_if 2 (;@9;)
                          local.get 1
                          i32.const 2060
                          i32.and
                          br_if 1 (;@10;)
                          i32.const 1
                          local.get 1
                          i32.const 3
                          i32.and
                          br_if 4 (;@7;)
                          drop
                          br 3 (;@8;)
                        end
                        local.get 1
                        i32.const 32819
                        i32.sub
                        i32.const 2
                        i32.lt_u
                        br_if 0 (;@10;)
                        block  ;; label = @11
                          local.get 1
                          i32.const 33635
                          i32.sub
                          br_table 1 (;@10;) 3 (;@8;) 3 (;@8;) 3 (;@8;) 3 (;@8;) 2 (;@9;) 0 (;@11;)
                        end
                        local.get 1
                        i32.const 36193
                        i32.ne
                        br_if 2 (;@8;)
                      end
                      i32.const 2
                      br 2 (;@7;)
                    end
                    i32.const 4
                    br 1 (;@7;)
                  end
                  i32.const 0
                end
                local.set 1
                local.get 4
                local.get 6
                i32.load
                local.tee 6
                i32.eq
                if  ;; label = @7
                  local.get 4
                  local.set 5
                  local.get 1
                  local.set 9
                  br 6 (;@1;)
                end
                local.get 9
                local.get 1
                local.get 5
                select
                local.set 9
                local.get 5
                local.get 6
                local.get 5
                select
                local.set 5
              end
              local.get 3
              i32.const 1
              i32.add
              local.tee 3
              local.get 11
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 7
          i32.const 1
          i32.add
          local.set 7
          local.get 10
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      i32.const 0
      local.set 5
      local.get 3
      i32.const 0
      local.get 3
      i32.const 0
      i32.gt_s
      select
      local.set 13
      local.get 1
      i32.load16_u offset=172
      i32.const 8192
      i32.and
      i32.eqz
      if  ;; label = @2
        loop  ;; label = @3
          local.get 7
          local.get 13
          i32.eq
          br_if 2 (;@1;)
          local.get 8
          i32.load offset=240
          local.get 7
          i32.const 20
          i32.mul
          i32.add
          local.tee 1
          i32.load
          local.get 2
          i32.eq
          local.tee 11
          if  ;; label = @4
            local.get 1
            i32.load offset=16
            local.tee 12
            i32.const 0
            i32.le_s
            br_if 3 (;@1;)
            local.get 1
            i32.load offset=12
            local.set 14
            i32.const 0
            local.set 3
            loop  ;; label = @5
              block  ;; label = @6
                local.get 14
                local.get 3
                i32.const 20
                i32.mul
                i32.add
                local.tee 6
                i32.load offset=12
                i32.eqz
                br_if 0 (;@6;)
                local.get 8
                i32.load8_u offset=216
                i32.eqz
                if  ;; label = @7
                  local.get 6
                  i32.load8_u offset=16
                  br_if 1 (;@6;)
                end
                i32.const 0
                local.set 1
                block  ;; label = @7
                  local.get 8
                  i32.load8_u offset=184
                  i32.const 16
                  i32.and
                  i32.eqz
                  br_if 0 (;@7;)
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 6
                          i32.load offset=4
                          local.tee 1
                          i32.const 32818
                          i32.le_s
                          if  ;; label = @12
                            local.get 1
                            i32.const 5120
                            i32.sub
                            local.tee 1
                            i32.const 11
                            i32.gt_u
                            br_if 3 (;@9;)
                            i32.const 1
                            local.get 1
                            i32.shl
                            local.tee 10
                            i32.const 112
                            i32.and
                            br_if 1 (;@11;)
                            local.get 10
                            i32.const 2060
                            i32.and
                            br_if 4 (;@8;)
                            i32.const 1
                            local.set 1
                            local.get 10
                            i32.const 3
                            i32.and
                            i32.eqz
                            br_if 3 (;@9;)
                            br 5 (;@7;)
                          end
                          local.get 1
                          i32.const 32819
                          i32.sub
                          i32.const 2
                          i32.lt_u
                          br_if 3 (;@8;)
                          local.get 1
                          i32.const 33635
                          i32.sub
                          br_table 3 (;@8;) 2 (;@9;) 2 (;@9;) 2 (;@9;) 2 (;@9;) 0 (;@11;) 1 (;@10;)
                        end
                        i32.const 4
                        local.set 1
                        br 3 (;@7;)
                      end
                      local.get 1
                      i32.const 36193
                      i32.eq
                      br_if 1 (;@8;)
                    end
                    i32.const 0
                    local.set 1
                    br 1 (;@7;)
                  end
                  i32.const 2
                  local.set 1
                end
                local.get 6
                i32.load
                local.tee 6
                i32.const 8
                i32.eq
                if  ;; label = @7
                  local.get 4
                  local.set 5
                  local.get 1
                  local.set 9
                  br 6 (;@1;)
                end
                local.get 9
                local.get 1
                local.get 5
                select
                local.set 9
                local.get 5
                local.get 6
                local.get 5
                select
                local.set 5
              end
              local.get 3
              i32.const 1
              i32.add
              local.tee 3
              local.get 12
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 7
          i32.const 1
          i32.add
          local.set 7
          local.get 11
          i32.eqz
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      loop  ;; label = @2
        local.get 7
        local.get 13
        i32.eq
        br_if 1 (;@1;)
        local.get 8
        i32.load offset=240
        local.get 7
        i32.const 20
        i32.mul
        i32.add
        local.tee 1
        i32.load
        local.get 2
        i32.eq
        local.tee 10
        if  ;; label = @3
          local.get 1
          i32.load offset=16
          local.tee 11
          i32.const 0
          i32.le_s
          br_if 2 (;@1;)
          local.get 1
          i32.load offset=12
          local.set 12
          i32.const 0
          local.set 3
          loop  ;; label = @4
            block  ;; label = @5
              local.get 12
              local.get 3
              i32.const 20
              i32.mul
              i32.add
              local.tee 6
              i32.load offset=12
              i32.eqz
              br_if 0 (;@5;)
              local.get 8
              i32.load8_u offset=216
              i32.eqz
              if  ;; label = @6
                local.get 6
                i32.load8_u offset=16
                br_if 1 (;@5;)
              end
              local.get 8
              i32.load offset=184
              i32.const 3
              i32.shr_u
              i32.const 2
              i32.and
              local.set 1
              local.get 6
              i32.load
              local.tee 6
              i32.const 8
              i32.eq
              if  ;; label = @6
                local.get 4
                local.set 5
                local.get 1
                local.set 9
                br 5 (;@1;)
              end
              local.get 9
              local.get 1
              local.get 5
              select
              local.set 9
              local.get 5
              local.get 6
              local.get 5
              select
              local.set 5
            end
            local.get 3
            i32.const 1
            i32.add
            local.tee 3
            local.get 11
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 7
        i32.const 1
        i32.add
        local.set 7
        local.get 10
        i32.eqz
        br_if 0 (;@2;)
      end
    end
    local.get 0
    local.get 9
    i32.store offset=4
    local.get 0
    local.get 5
    i32.store)
  ;; Function 11881
  ;; Public source: GrGLCaps::surfaceSupportsReadPixels(GrSurface const*) const | src/gpu/ganesh/gl/GrGLCaps.cpp | match: exact
  ;; Initial table slot: 8749
  (func $fn_11881 (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 1
    i32.load8_u offset=152
    if  ;; label = @1
      i32.const 2
      return
    end
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        local.get 1
        i32.load
        i32.load offset=52
        call_indirect (type 1)
        local.tee 0
        if  ;; label = @3
          local.get 0
          call $fn_568
          i32.const 36197
          i32.eq
          br_if 1 (;@2;)
          local.get 0
          i32.load offset=24
          local.tee 0
          i32.const 28
          i32.ge_u
          if  ;; label = @4
            unreachable
          end
          i32.const 983040
          local.get 0
          i32.shr_u
          i32.const 1
          i32.and
          br_if 1 (;@2;)
          i32.const 0
          return
        end
        local.get 1
        local.get 1
        i32.load
        i32.load offset=60
        call_indirect (type 1)
        local.tee 0
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=12
        i32.const 2
        i32.lt_s
        br_if 1 (;@1;)
        local.get 0
        local.get 0
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        local.tee 0
        local.get 0
        i32.load
        i32.load offset=52
        call_indirect (type 1)
        br_if 1 (;@1;)
      end
      i32.const 1
      local.set 2
    end
    local.get 2)
  ;; Function 11882
  ;; Public source: GrGLCaps::onSurfaceSupportsWritePixels(GrSurface const*) const | src/gpu/ganesh/gl/GrGLCaps.cpp | match: exact
  ;; Initial table slot: 8760
  (func $fn_11882 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load8_u offset=171
        i32.const 64
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        local.get 1
        i32.load
        i32.load offset=52
        call_indirect (type 1)
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        i32.const 0
        local.get 2
        i32.load8_u offset=29
        br_if 1 (;@1;)
        drop
      end
      block  ;; label = @2
        local.get 1
        local.get 1
        i32.load
        i32.load offset=60
        call_indirect (type 1)
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=168
        i32.const 0
        i32.lt_s
        br_if 0 (;@2;)
        local.get 2
        i32.load offset=12
        i32.const 2
        i32.ge_s
        if  ;; label = @3
          local.get 0
          i32.load offset=132
          local.tee 0
          i32.const 4
          i32.gt_u
          br_if 1 (;@2;)
          i32.const 1
          local.get 0
          i32.shl
          i32.const 25
          i32.and
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 1
        local.get 1
        i32.load
        i32.load offset=52
        call_indirect (type 1)
        i32.const 0
        i32.ne
        local.set 3
      end
      local.get 3
      local.get 2
      i32.eqz
      i32.or
    end)
  ;; Function 11883
  ;; Public source: GrGLCaps::onApplyOptionsOverrides(GrContextOptions const&) | src/gpu/ganesh/gl/GrGLCaps.cpp | match: exact
  ;; Initial table slot: 8758
  (func $fn_11883 (type 2) (param i32 i32)
    local.get 1
    i32.load offset=44
    i32.const 1
    i32.le_s
    if  ;; label = @1
      local.get 0
      local.get 0
      i32.load offset=168
      i32.const -65537
      i32.and
      i32.store offset=168
    end
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.load offset=28
          br_table 0 (;@3;) 1 (;@2;) 2 (;@1;)
        end
        local.get 0
        local.get 0
        i32.load offset=168
        i32.const -33554433
        i32.and
        i32.store offset=168
        return
      end
      local.get 0
      local.get 0
      i32.load offset=168
      i32.const 33554432
      i32.or
      i32.store offset=168
    end)
  ;; Function 11884
  ;; Public source: GrGLCaps::getDstCopyRestrictions(GrRenderTargetProxy const*, GrColorType) const | src/gpu/ganesh/gl/GrGLCaps.cpp | match: exact
  ;; Initial table slot: 8751
  (func $fn_11884 (type 6) (param i32 i32 i32 i32)
    (local i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        local.get 2
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        local.tee 4
        local.get 4
        i32.load
        i32.load offset=16
        call_indirect (type 1)
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        local.get 3
        local.get 2
        local.get 2
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        i32.const 16
        i32.add
        i32.const 1
        local.get 1
        i32.load
        i32.load offset=28
        call_indirect (type 8)
        br_if 0 (;@2;)
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 2
        local.get 2
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        local.tee 3
        local.get 3
        i32.load
        i32.load offset=16
        call_indirect (type 1)
        local.tee 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        local.get 3
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        i32.load offset=108
        i32.const 3
        i32.ne
        br_if 0 (;@2;)
        br 1 (;@1;)
      end
      i32.const 0
      local.set 3
      block (result i32)  ;; label = @2
        local.get 2
        i32.load8_s offset=4
        i32.const 2
        i32.ge_s
        if  ;; label = @3
          i32.const 1
          local.set 3
          i32.const 1
          local.get 1
          i32.load offset=180
          local.tee 4
          i32.const 4
          i32.and
          br_if 1 (;@2;)
          drop
          local.get 4
          i32.const 6
          i32.shr_u
          i32.const 1
          i32.and
          local.set 3
        end
        i32.const 0
      end
      local.set 4
      block  ;; label = @2
        local.get 2
        local.get 2
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        i32.const 16
        i32.add
        call $fn_485
        local.tee 5
        i32.const 6
        i32.eq
        if  ;; label = @3
          local.get 1
          i32.load8_u offset=568
          i32.const 2
          i32.and
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        block  ;; label = @3
          local.get 2
          i32.load8_s offset=4
          i32.const 2
          i32.lt_s
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=132
          local.tee 2
          i32.const 4
          i32.le_u
          i32.const 0
          i32.const 1
          local.get 2
          i32.shl
          i32.const 25
          i32.and
          select
          br_if 0 (;@3;)
          local.get 1
          local.get 5
          i32.const 6
          i32.shl
          i32.add
          i32.load8_u offset=184
          i32.const 2
          i32.and
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        br 1 (;@1;)
      end
      local.get 0
      local.get 4
      i32.store8 offset=1
      local.get 0
      local.get 3
      i32.store8
      return
    end
    local.get 0
    i32.const 0
    i32.store16 align=1)
  ;; Function 11885
  ;; Initial table slot: 8761
  (func $fn_11885 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 v128)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 6
    global.set 0
    block  ;; label = @1
      block (result i32)  ;; label = @2
        local.get 3
        i32.load8_u offset=171
        i32.const 1
        i32.eq
        if  ;; label = @3
          i32.const 0
          local.get 1
          i32.load8_u offset=171
          i32.const 1
          i32.ne
          br_if 1 (;@2;)
          drop
        end
        local.get 1
        local.get 1
        i32.load
        i32.load offset=24
        call_indirect (type 1)
        local.tee 5
        if  ;; label = @3
          local.get 5
          i32.load8_s offset=4
          local.set 14
        end
        local.get 3
        local.get 3
        i32.load
        i32.load offset=24
        call_indirect (type 1)
        local.tee 5
        if  ;; label = @3
          local.get 5
          i32.load8_s offset=4
          local.set 15
        end
        local.get 1
        local.get 1
        i32.load
        i32.load offset=16
        call_indirect (type 1)
        local.set 5
        local.get 3
        local.get 3
        i32.load
        i32.load offset=16
        call_indirect (type 1)
        local.set 7
        local.get 5
        if  ;; label = @3
          local.get 6
          local.get 5
          local.get 5
          i32.load
          i32.const 12
          i32.sub
          i32.load
          i32.add
          i32.load offset=108
          i32.store offset=28
          local.get 6
          i32.const 28
          i32.add
          local.set 8
        end
        local.get 7
        if  ;; label = @3
          local.get 6
          local.get 7
          local.get 7
          i32.load
          i32.const 12
          i32.sub
          i32.load
          i32.add
          i32.load offset=108
          i32.store offset=24
          local.get 6
          i32.const 24
          i32.add
          local.set 9
        end
        local.get 1
        i32.const 16
        i32.add
        call $fn_485
        local.set 5
        local.get 3
        i32.const 16
        i32.add
        call $fn_485
        local.set 10
        i32.const 1
        local.set 11
        block  ;; label = @3
          local.get 4
          v128.load64_zero offset=8 align=4
          local.get 4
          v128.load64_zero align=4
          i32x4.sub
          local.get 2
          v128.load64_zero offset=8 align=4
          local.get 2
          v128.load64_zero align=4
          i32x4.sub
          i32x4.eq
          local.tee 19
          i64x2.extract_lane 0
          local.get 19
          i64x2.extend_low_i32x4_s
          i64x2.extract_lane 1
          i64.and
          i32.wrap_i64
          local.tee 16
          i32.const 1
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          block (result i32)  ;; label = @4
            i32.const 0
            local.get 1
            local.get 1
            i32.load
            i32.load offset=24
            call_indirect (type 1)
            local.tee 1
            i32.eqz
            br_if 0 (;@4;)
            drop
            i32.const 0
            local.get 1
            i32.load8_s offset=4
            i32.const 2
            i32.lt_s
            br_if 0 (;@4;)
            drop
            local.get 0
            i32.load offset=132
            local.tee 12
            i32.const 4
            i32.le_u
            if  ;; label = @5
              i32.const 0
              i32.const 1
              local.get 12
              i32.shl
              i32.const 25
              i32.and
              br_if 1 (;@4;)
              drop
            end
            local.get 1
            local.get 1
            i32.load
            i32.const 12
            i32.sub
            i32.load
            i32.add
            i32.load8_u offset=12
            i32.const 2
            i32.and
            i32.eqz
          end
          block  ;; label = @4
            local.get 3
            local.get 3
            i32.load
            i32.load offset=24
            call_indirect (type 1)
            local.tee 1
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            i32.load8_s offset=4
            i32.const 2
            i32.lt_s
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=132
            local.tee 13
            i32.const 4
            i32.le_u
            i32.const 0
            i32.const 1
            local.get 13
            i32.shl
            i32.const 25
            i32.and
            select
            br_if 0 (;@4;)
            local.get 1
            local.get 1
            i32.load
            i32.const 12
            i32.sub
            i32.load
            i32.add
            i32.load8_u offset=12
            i32.const 2
            i32.and
            i32.eqz
            local.set 17
          end
          local.get 0
          i32.const 208
          i32.add
          local.tee 1
          local.get 5
          i32.const 6
          i32.shl
          i32.add
          i32.load
          local.get 1
          local.get 10
          i32.const 6
          i32.shl
          local.tee 13
          i32.add
          i32.load
          i32.ne
          br_if 0 (;@3;)
          local.get 5
          i32.const 28
          i32.ge_u
          br_if 2 (;@1;)
          local.get 10
          i32.const 28
          i32.ge_u
          br_if 2 (;@1;)
          local.get 8
          i32.eqz
          br_if 0 (;@3;)
          local.get 17
          i32.or
          br_if 0 (;@3;)
          i32.const 32768
          local.get 5
          i32.shr_u
          i32.const 32768
          local.get 10
          i32.shr_u
          i32.xor
          i32.const 1
          i32.and
          br_if 0 (;@3;)
          local.get 0
          local.get 13
          i32.add
          i32.load8_u offset=184
          i32.const 2
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 9
          if  ;; label = @4
            local.get 9
            i32.load
            i32.const 3
            i32.eq
            br_if 1 (;@3;)
          end
          i32.const 1
          local.get 8
          i32.load
          i32.const 3
          i32.ne
          br_if 1 (;@2;)
          drop
        end
        local.get 3
        i64.load offset=120
        local.set 18
        local.get 6
        i64.const 0
        i64.store offset=8 align=4
        local.get 6
        local.get 18
        i32.wrap_i64
        f32.convert_i32_s
        f32.store offset=16
        local.get 6
        local.get 18
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        f32.convert_i32_s
        f32.store offset=20
        block  ;; label = @3
          local.get 0
          local.get 5
          local.get 14
          local.get 8
          local.get 10
          local.get 15
          local.get 9
          local.get 6
          i32.const 8
          i32.add
          local.get 3
          i32.load offset=128
          i32.const 1
          i32.eq
          local.get 4
          local.get 2
          call $fn_6083
          br_if 0 (;@3;)
          local.get 0
          local.get 5
          i32.const 6
          i32.shl
          i32.add
          local.tee 2
          i32.load offset=236
          local.tee 1
          i32.eqz
          if  ;; label = @4
            i32.const 0
            local.set 11
            br 1 (;@3;)
          end
          i32.const 0
          local.set 11
          local.get 1
          i32.const 0
          i32.le_s
          br_if 2 (;@1;)
          local.get 7
          i32.eqz
          br_if 0 (;@3;)
          i32.const 4
          local.get 2
          i32.load offset=228
          local.get 1
          i32.const 2
          i32.shl
          i32.add
          i32.const 4
          i32.sub
          i32.load
          local.tee 1
          local.get 1
          i32.const 4
          i32.ge_s
          select
          local.get 1
          local.get 0
          i32.load8_u offset=90
          select
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          local.get 16
          local.get 0
          i32.load8_u offset=173
          i32.const 16
          i32.and
          i32.eqz
          i32.or
          local.set 11
        end
        local.get 11
      end
      local.get 6
      i32.const 32
      i32.add
      global.set 0
      i32.const 1
      i32.and
      return
    end
    unreachable)
  ;; Function 11886
  ;; Initial table slot: 8739
  (func $fn_11886 (type 2) (param i32 i32)
    global.get 0
    i32.const 224
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    i64.const 0
    i64.store offset=12 align=4
    local.get 0
    i32.const 0
    i32.store8
    local.get 0
    i32.const 0
    i32.store8 offset=216
    local.get 0
    i32.const 5
    i32.store offset=28
    local.get 0
    i32.const 0
    i32.store offset=20
    local.get 0
    local.get 1
    i32.ne
    if  ;; label = @1
      local.get 0
      local.get 1
      i32.load8_u
      i32.const 1
      i32.and
      if (result i32)  ;; label = @2
        local.get 0
        local.get 1
        i32.load offset=4
        i32.store offset=4
        local.get 0
        local.get 1
        i32.load offset=8
        i32.store offset=8
        local.get 0
        local.get 1
        i32.load8_u offset=24
        i32.store8 offset=24
        local.get 0
        local.get 1
        i32.load offset=28
        i32.store offset=28
        local.get 0
        local.get 1
        i32.load offset=32
        i32.store offset=32
        local.get 1
        i32.const 40
        i32.add
        local.get 0
        i32.const 40
        i32.add
        local.get 1
        i32.load offset=40
        i32.load offset=20
        call_indirect (type 2)
        i32.const 1
      else
        i32.const 0
      end
      i32.store8
    end
    local.get 0
    call $fn_1869
    local.get 0
    i32.const 224
    i32.add
    global.set 0)
  ;; Function 11887
  ;; Public source: portable::lowp::store_a8(SkRasterPipelineStage*, unsigned long, unsigned long, unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 751
  (func $fn_11887 (type 14) (param i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 11
    i32.load
    local.get 11
    i32.load offset=4
    local.get 2
    i32.mul
    i32.add
    local.get 1
    i32.add
    local.get 6
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    i16x8.min_u
    local.get 6
    i8x16.shuffle 0 2 4 6 8 10 12 14 0 0 0 0 0 0 0 0
    v128.store64_lane align=1 0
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
    local.get 0
    i32.load offset=8
    call_indirect (type 14))
  ;; Function 11888
  ;; Initial table slot: 8736
  (func $fn_11888 (type 2) (param i32 i32)
    local.get 1
    i32.const 1850008
    i32.store)
  ;; Function 11889
  ;; Initial table slot: 8735
  (func $fn_11889 (type 1) (param i32) (result i32)
    i32.const 8
    call $allocate_or_abort_207
    local.tee 0
    i32.const 1850008
    i32.store
    local.get 0)
  ;; Function 11890
  ;; Initial table slot: 8720
  (func $fn_11890 (type 0) (param i32)
    (local i32 i32)
    local.get 0
    local.get 0
    i32.load
    i32.const 24
    i32.sub
    i32.load
    i32.add
    local.tee 0
    i32.const 1849728
    i32.store offset=32
    local.get 0
    i32.const 1849600
    i32.store
    block  ;; label = @1
      local.get 0
      i32.load offset=16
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
    i32.const 32
    i32.add
    local.get 0
    i32.const 1835004
    i32.store offset=32
    block  ;; label = @1
      local.get 0
      i32.load offset=188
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
      call $fn_744
      call $free
    end
    call $fn_656
    drop
    local.get 0
    call $free)
  ;; Function 11891
  ;; Initial table slot: 8719
  (func $fn_11891 (type 1) (param i32) (result i32)
    (local i32 i32)
    local.get 0
    local.get 0
    i32.load
    i32.const 24
    i32.sub
    i32.load
    i32.add
    local.tee 0
    i32.const 1849728
    i32.store offset=32
    local.get 0
    i32.const 1849600
    i32.store
    block  ;; label = @1
      local.get 0
      i32.load offset=16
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
    i32.const 32
    i32.add
    local.get 0
    i32.const 1835004
    i32.store offset=32
    block  ;; label = @1
      local.get 0
      i32.load offset=188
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
      call $fn_744
      call $free
    end
    call $fn_656
    drop
    local.get 0)
  ;; Function 11892
  ;; Initial table slot: 8712
  (func $fn_11892 (type 0) (param i32)
    (local i32 i32)
    local.get 0
    i32.const 1849728
    i32.store offset=32
    local.get 0
    i32.const 1849600
    i32.store
    block  ;; label = @1
      local.get 0
      i32.load offset=16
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
    i32.const 32
    i32.add
    local.get 0
    i32.const 1835004
    i32.store offset=32
    block  ;; label = @1
      local.get 0
      i32.load offset=188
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
      call $fn_744
      call $free
    end
    call $fn_656
    drop
    local.get 0
    call $free)
  ;; Function 11893
  ;; Initial table slot: 8711
  (func $fn_11893 (type 1) (param i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.const 1849728
    i32.store offset=32
    local.get 0
    i32.const 1849600
    i32.store
    block  ;; label = @1
      local.get 0
      i32.load offset=16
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
    i32.const 32
    i32.add
    local.get 0
    i32.const 1835004
    i32.store offset=32
    block  ;; label = @1
      local.get 0
      i32.load offset=188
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
      call $fn_744
      call $free
    end
    call $fn_656
    drop
    local.get 0)
  ;; Function 11894
  ;; Initial table slot: 8707
  (func $fn_11894 (type 0) (param i32)
    local.get 0
    i32.load offset=16
    call $fn_6093)
  ;; Function 11895
  ;; Public source: virtual thunk to GrGLTexture::dumpMemoryStatistics(SkTraceMemoryDump*) const | src/gpu/ganesh/gl/GrGLTexture.cpp | match: exact
  ;; Initial table slot: 8718
  (func $fn_11895 (type 2) (param i32 i32)
    local.get 0
    local.get 0
    i32.load
    i32.const 12
    i32.sub
    i32.load
    i32.add
    local.get 1
    call $fn_2161)
  ;; Function 11896
  ;; Public source: portable::lowp::load_a8_dst(SkRasterPipelineStage*, unsigned long, unsigned long, unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 750
  (func $fn_11896 (type 14) (param i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 6
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 1
    local.get 0
    i32.load offset=4
    local.tee 1
    i32.load
    local.get 1
    i32.load offset=4
    local.get 2
    i32.mul
    i32.add
    i32.add
    v128.load8x8_u align=1
    local.get 0
    i32.load offset=8
    call_indirect (type 14))
  ;; Function 11897
  ;; Initial table slot: 8708
  (func $fn_11897 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 224
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    local.get 0
    local.get 0
    i32.load
    i32.load offset=8
    call_indirect (type 2)
    local.get 1
    local.get 3
    i32.ne
    if  ;; label = @1
      local.get 1
      i32.const 40
      i32.add
      local.set 4
      local.get 1
      i32.load8_u offset=216
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 4
        local.get 4
        i32.load
        i32.load
        call_indirect (type 1)
        drop
      end
      local.get 1
      i32.const 0
      i32.store8 offset=216
      local.get 1
      local.get 3
      i32.load8_u
      i32.const 1
      i32.eq
      if (result i32)  ;; label = @2
        local.get 1
        local.get 3
        i32.load offset=4
        i32.store offset=4
        local.get 1
        local.get 3
        i32.load offset=8
        i32.store offset=8
        local.get 1
        local.get 3
        i32.load8_u offset=24
        i32.store8 offset=24
        local.get 1
        local.get 3
        i32.load offset=28
        i32.store offset=28
        local.get 1
        local.get 3
        i32.load offset=32
        i32.store offset=32
        local.get 3
        i32.const 40
        i32.add
        local.get 4
        local.get 3
        i32.load offset=40
        i32.load offset=20
        call_indirect (type 2)
        i32.const 1
      else
        i32.const 0
      end
      i32.store8
    end
    local.get 3
    call $fn_1869
    local.get 3
    i32.const 1850008
    i32.store
    local.get 3
    local.get 3
    i32.store offset=16
    local.get 3
    local.get 2
    call $fn_6141
    block  ;; label = @1
      local.get 3
      local.get 3
      i32.load offset=16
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
    i32.const 0
    i32.store offset=20
    local.get 0
    local.get 0
    i32.load
    i32.const 12
    i32.sub
    i32.load
    i32.add
    call $fn_941
    local.get 3
    i32.const 224
    i32.add
    global.set 0
    i32.const 1)
  ;; Function 11898
  ;; Initial table slot: 8706
  (func $fn_11898 (type 2) (param i32 i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 2
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.load offset=4
      i32.const 1
      i32.sub
      local.tee 3
      i32.const 3
      i32.lt_u
      if  ;; label = @2
        local.get 2
        local.get 3
        i32.const 2
        i32.shl
        i32.const 875372
        i32.add
        i32.load
        i32.store offset=48
        local.get 2
        local.get 1
        i32.load offset=20
        i32.store offset=52
        local.get 1
        i32.load offset=24
        local.tee 3
        i32.const 28
        i32.ge_u
        br_if 1 (;@1;)
        local.get 2
        local.get 3
        i32.const 2
        i32.shl
        i32.const 875260
        i32.add
        i32.load
        i32.store offset=56
        local.get 2
        local.get 1
        local.get 1
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        local.tee 3
        i32.load8_u offset=152
        i32.store8 offset=60
        local.get 3
        i32.load offset=144
        local.set 4
        local.get 3
        i32.load offset=140
        local.set 3
        local.get 1
        i32.load offset=8
        local.set 5
        local.get 1
        i32.load offset=16
        local.tee 1
        if  ;; label = @3
          local.get 1
          i32.const 1
          i32.atomic.rmw.add
          drop
        end
        local.get 2
        i64.const 0
        i64.store offset=36 align=4
        local.get 2
        local.get 1
        i32.store offset=44
        local.get 2
        i64.const 0
        i64.store offset=8
        local.get 0
        local.get 3
        local.get 4
        local.get 5
        i32.const 0
        i32.ne
        local.get 2
        i32.const 48
        i32.add
        local.get 2
        i32.const 44
        i32.add
        local.get 2
        i32.const 8
        i32.add
        call $fn_3696
        block  ;; label = @3
          local.get 2
          i32.load offset=44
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
          call $free
        end
        local.get 2
        i32.const -64
        i32.sub
        global.set 0
        return
      end
      local.get 2
      i32.const 55
      i32.store offset=20
      local.get 2
      i32.const 44570
      i32.store offset=16
      i32.const 121184
      local.get 2
      i32.const 16
      i32.add
      call $fn_231
      unreachable
    end
    unreachable)
  ;; Function 11899
  ;; Public source: virtual thunk to GrGLTexture::onAbandon() | src/gpu/ganesh/gl/GrGLTexture.cpp | match: exact
  ;; Initial table slot: 8722
  (func $fn_11899 (type 0) (param i32)
    local.get 0
    local.get 0
    i32.load
    i32.const 32
    i32.sub
    i32.load
    i32.add
    local.tee 0
    i32.const 0
    i32.store offset=20
    local.get 0
    local.get 0
    i32.load
    i32.const 12
    i32.sub
    i32.load
    i32.add
    call $fn_941)
