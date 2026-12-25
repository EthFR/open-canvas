  ;; Function 12000
  ;; Initial table slot: 8597
  (func $fn_12000 (type 0) (param i32)
    (local i32)
    block  ;; label = @1
      i32.const 1870660
      i32.load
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
      i32.load offset=4
      local.tee 1
      if  ;; label = @2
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
    i32.const 1870624
    i32.load
    local.tee 0
    i32.const 1870628
    i32.ne
    if  ;; label = @1
      local.get 0
      call $free_if_nonzero_208
    end)
  ;; Function 12001
  ;; Public source: GrSurfaceProxy::getUniqueKey() const | src/gpu/ganesh/GrRenderTargetProxy.cpp (shared by several files) | match: likely
  ;; Initial table slot: 7588
  (func $fn_12001 (type 1) (param i32) (result i32)
    block  ;; label = @1
      i32.const 1870668
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1870668
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1870660
      i64.const 0
      i64.store align=4
      i32.const 1870628
      i64.const 0
      i64.store align=4
      i32.const 1870624
      i32.const 1870628
      i32.store
      i32.const 1870668
      i32.const 257
      i32.store16 align=1
    end
    i32.const 1870624)
  ;; Function 12002
  ;; Public source: portable::lowp::move_src_dst(SkRasterPipelineStage*, unsigned long, unsigned long, unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 731
  (func $fn_12002 (type 14) (param i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 6
    local.get 3
    local.get 4
    local.get 5
    local.get 6
    local.get 0
    i32.load offset=8
    call_indirect (type 14))
  ;; Function 12003
  ;; Public source: portable::start_pipeline(unsigned long, unsigned long, unsigned long, unsigned long, SkRasterPipelineStage*, SkSpan<SkRasterPipelineContexts::MemoryCtxPatch, 4294967295ul>, unsigned char*) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 730
  (func $fn_12003 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 1
      local.get 3
      i32.ge_u
      br_if 0 (;@1;)
      local.get 4
      i32.load
      local.set 8
      local.get 0
      i32.const 4
      i32.add
      local.set 11
      local.get 5
      i32.load offset=4
      local.tee 7
      if  ;; label = @2
        local.get 5
        i32.load
        local.tee 14
        local.get 7
        i32.const 272
        i32.mul
        i32.add
        local.set 15
        loop  ;; label = @3
          local.get 0
          local.set 7
          local.get 11
          local.tee 5
          local.get 2
          i32.le_u
          if  ;; label = @4
            loop  ;; label = @5
              local.get 4
              local.get 7
              local.get 1
              i32.const 0
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              local.get 8
              call_indirect (type 7)
              local.get 5
              local.tee 7
              i32.const 4
              i32.add
              local.tee 5
              local.get 2
              i32.le_u
              br_if 0 (;@5;)
            end
          end
          block  ;; label = @4
            local.get 2
            local.get 7
            i32.eq
            br_if 0 (;@4;)
            local.get 2
            local.get 7
            i32.sub
            local.set 13
            local.get 6
            if  ;; label = @5
              local.get 6
              local.get 13
              i32.store8
            end
            local.get 14
            local.set 5
            loop  ;; label = @5
              local.get 5
              i32.load offset=260
              local.tee 9
              local.get 5
              i32.load offset=256
              local.tee 10
              i32.load offset=4
              local.get 1
              i32.mul
              local.get 7
              i32.add
              i32.mul
              local.set 12
              block  ;; label = @6
                local.get 5
                i32.load8_u offset=264
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 9
                local.get 13
                i32.mul
                local.tee 9
                i32.eqz
                br_if 0 (;@6;)
                local.get 5
                local.get 10
                i32.load
                local.get 12
                i32.add
                local.get 9
                memory.copy
              end
              local.get 5
              local.get 10
              i32.load
              i32.store offset=268
              local.get 10
              local.get 5
              local.get 12
              i32.sub
              i32.store
              local.get 5
              i32.const 272
              i32.add
              local.tee 5
              local.get 15
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 4
            local.get 7
            local.get 1
            i32.const 0
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 8
            call_indirect (type 7)
            local.get 14
            local.set 5
            loop  ;; label = @5
              local.get 5
              i32.load offset=256
              local.tee 10
              local.get 5
              i32.load offset=268
              local.tee 12
              i32.store
              local.get 5
              i32.const 0
              i32.store offset=268
              block  ;; label = @6
                local.get 5
                i32.load8_u offset=265
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 5
                i32.load offset=260
                local.tee 9
                local.get 13
                i32.mul
                local.tee 16
                i32.eqz
                br_if 0 (;@6;)
                local.get 12
                local.get 10
                i32.load offset=4
                local.get 1
                i32.mul
                local.get 7
                i32.add
                local.get 9
                i32.mul
                i32.add
                local.get 5
                local.get 16
                memory.copy
              end
              local.get 5
              i32.const 272
              i32.add
              local.tee 5
              local.get 15
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 6
            i32.eqz
            br_if 0 (;@4;)
            local.get 6
            i32.const 255
            i32.store8
          end
          local.get 1
          i32.const 1
          i32.add
          local.tee 1
          local.get 3
          i32.ne
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 2
      local.get 11
      i32.lt_u
      if  ;; label = @2
        local.get 0
        local.get 2
        i32.eq
        br_if 1 (;@1;)
        local.get 6
        if  ;; label = @3
          local.get 2
          local.get 0
          i32.sub
          local.set 2
          loop  ;; label = @4
            local.get 6
            local.get 2
            i32.store8
            local.get 4
            local.get 0
            local.get 1
            i32.const 0
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 8
            call_indirect (type 7)
            local.get 6
            i32.const 255
            i32.store8
            local.get 1
            i32.const 1
            i32.add
            local.tee 1
            local.get 3
            i32.ne
            br_if 0 (;@4;)
          end
          br 2 (;@1;)
        end
        local.get 1
        i32.const 1
        i32.add
        local.set 2
        local.get 3
        local.get 1
        i32.sub
        i32.const 1
        i32.and
        if  ;; label = @3
          local.get 4
          local.get 0
          local.get 1
          i32.const 0
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 8
          call_indirect (type 7)
          local.get 2
          local.set 1
        end
        local.get 2
        local.get 3
        i32.eq
        br_if 1 (;@1;)
        loop  ;; label = @3
          local.get 4
          local.get 0
          local.get 1
          i32.const 0
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 8
          call_indirect (type 7)
          local.get 4
          local.get 0
          local.get 1
          i32.const 1
          i32.add
          i32.const 0
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 8
          call_indirect (type 7)
          local.get 1
          i32.const 2
          i32.add
          local.tee 1
          local.get 3
          i32.ne
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 6
      i32.eqz
      if  ;; label = @2
        loop  ;; label = @3
          local.get 11
          local.set 7
          local.get 0
          local.set 5
          loop  ;; label = @4
            local.get 4
            local.get 5
            local.get 1
            i32.const 0
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 8
            call_indirect (type 7)
            local.get 7
            local.tee 5
            i32.const 4
            i32.add
            local.tee 7
            local.get 2
            i32.le_u
            br_if 0 (;@4;)
          end
          local.get 2
          local.get 5
          i32.ne
          if  ;; label = @4
            local.get 4
            local.get 5
            local.get 1
            i32.const 0
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 8
            call_indirect (type 7)
          end
          local.get 1
          i32.const 1
          i32.add
          local.tee 1
          local.get 3
          i32.ne
          br_if 0 (;@3;)
          br 2 (;@1;)
        end
        unreachable
      end
      loop  ;; label = @2
        local.get 11
        local.set 7
        local.get 0
        local.set 5
        loop  ;; label = @3
          local.get 4
          local.get 5
          local.get 1
          i32.const 0
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 8
          call_indirect (type 7)
          local.get 7
          local.tee 5
          i32.const 4
          i32.add
          local.tee 7
          local.get 2
          i32.le_u
          br_if 0 (;@3;)
        end
        local.get 2
        local.get 5
        i32.ne
        if  ;; label = @3
          local.get 6
          local.get 2
          local.get 5
          i32.sub
          i32.store8
          local.get 4
          local.get 5
          local.get 1
          i32.const 0
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 8
          call_indirect (type 7)
          local.get 6
          i32.const 255
          i32.store8
        end
        local.get 1
        i32.const 1
        i32.add
        local.tee 1
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 12004
  ;; Initial table slot: 8593
  (func $fn_12004 (type 0) (param i32)
    local.get 0
    call $fn_3716
    call $free)
  ;; Function 12005
  ;; Public source: GrDrawOp::usesStencil() const | src/gpu/ganesh/ops/AAConvexPathRenderer.cpp (shared by several files) | match: exact
  ;; Initial table slot: 7389
  (func $fn_12005 (type 1) (param i32) (result i32)
    local.get 0
    local.get 0
    i32.load
    i32.load offset=48
    call_indirect (type 1)
    i32.const 2
    i32.and
    i32.const 1
    i32.shr_u)
  ;; Function 12006
  ;; Public source: GrDrawOp::usesMSAA() const | src/gpu/ganesh/ops/AAConvexPathRenderer.cpp (shared by several files) | match: exact
  ;; Initial table slot: 7387
  (func $fn_12006 (type 1) (param i32) (result i32)
    local.get 0
    local.get 0
    i32.load
    i32.load offset=48
    call_indirect (type 1)
    i32.const 1
    i32.and)
  ;; Function 12007
  ;; Public source: GrMeshDrawOp::onPrePrepare(GrRecordingContext*, GrSurfaceProxyView const&, GrAppliedClip*, GrDstProxyView const&, GrXferBarrierFlags, GrLoadOp) | src/gpu/ganesh/ops/AAConvexPathRenderer.cpp (shared by several files) | match: exact
  ;; Initial table slot: 7385
  (func $fn_12007 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 6
    local.get 0
    i32.load
    i32.load offset=52
    call_indirect (type 13))
  ;; Function 12008
  ;; Public source: portable::just_return(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 729
  (func $fn_12008 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128))
  ;; Function 12009
  ;; Initial table slot: 8582
  (func $fn_12009 (type 1) (param i32) (result i32)
    i32.const 45829)
  ;; Function 12010
  ;; Initial table slot: 8581
  (func $fn_12010 (type 0) (param i32)
    (local i32 i32)
    local.get 0
    i32.load offset=68
    local.tee 1
    if  ;; label = @1
      loop  ;; label = @2
        local.get 1
        i32.load offset=4
        local.set 2
        local.get 1
        i32.load offset=88
        local.set 1
        block  ;; label = @3
          local.get 2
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
          i32.load offset=8
          call_indirect (type 0)
        end
        local.get 1
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=60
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
    i32.const 1028
    i32.load
    i32.eqz
    if  ;; label = @1
      i32.const 1028
      local.get 0
      i32.store
      return
    end
    local.get 0
    call $free_if_nonzero_208)
  ;; Function 12011
  ;; Initial table slot: 8580
  (func $fn_12011 (type 1) (param i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.load offset=68
    local.tee 1
    if  ;; label = @1
      loop  ;; label = @2
        local.get 1
        i32.load offset=4
        local.set 2
        local.get 1
        i32.load offset=88
        local.set 1
        block  ;; label = @3
          local.get 2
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
          i32.load offset=8
          call_indirect (type 0)
        end
        local.get 1
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=60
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
  ;; Function 12012
  ;; Initial table slot: 8584
  (func $fn_12012 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32)
    i32.const 2
    local.set 2
    block  ;; label = @1
      local.get 1
      i32.load offset=56
      local.get 0
      i32.load offset=56
      i32.xor
      i32.const 131071
      i32.and
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=68
      i32.load
      local.tee 3
      local.get 3
      i32.load
      i32.load offset=36
      call_indirect (type 1)
      local.get 1
      i32.load offset=68
      i32.load
      local.tee 3
      local.get 3
      i32.load
      i32.load offset=36
      call_indirect (type 1)
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.const 36
      i32.add
      local.get 1
      i32.const 36
      i32.add
      call $fn_1849
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 0
        i32.load offset=56
        local.tee 3
        i32.const 8192
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=68
        local.tee 4
        local.get 1
        i32.load offset=68
        local.tee 5
        i32.eq
        br_if 0 (;@2;)
        local.get 4
        i32.const 8
        i32.add
        local.get 5
        i32.const 8
        i32.add
        i32.const 36
        call $fn_219
        br_if 1 (;@1;)
      end
      block  ;; label = @2
        local.get 3
        i32.const 10
        i32.shr_u
        i32.const 7
        i32.and
        local.tee 3
        i32.const 3
        i32.sub
        i32.const 2
        i32.le_u
        if  ;; label = @3
          local.get 0
          i32.load offset=64
          local.get 1
          i32.load offset=64
          i32.eq
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 3
        i32.const 2
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=68
        local.tee 3
        f32.load offset=84
        local.get 1
        i32.load offset=68
        local.tee 4
        f32.load offset=84
        f32.ne
        br_if 1 (;@1;)
        local.get 3
        f32.load offset=72
        local.get 4
        f32.load offset=72
        f32.ne
        br_if 1 (;@1;)
        local.get 3
        f32.load offset=76
        local.get 4
        f32.load offset=76
        f32.ne
        br_if 1 (;@1;)
        local.get 3
        f32.load offset=80
        local.get 4
        f32.load offset=80
        f32.ne
        br_if 1 (;@1;)
      end
      local.get 1
      i32.load offset=52
      local.tee 3
      local.get 0
      i32.load offset=52
      local.tee 4
      i32.const 2147483647
      i32.xor
      i32.gt_s
      br_if 0 (;@1;)
      local.get 0
      local.get 3
      local.get 4
      i32.add
      i32.store offset=52
      local.get 0
      i32.load offset=72
      local.get 1
      i32.load offset=68
      local.tee 2
      i32.store
      loop  ;; label = @2
        local.get 2
        local.tee 3
        i32.load offset=88
        local.tee 2
        br_if 0 (;@2;)
      end
      local.get 0
      local.get 3
      i32.const 88
      i32.add
      i32.store offset=72
      i32.const 0
      local.set 2
      local.get 1
      i32.const 0
      i32.store offset=68
    end
    local.get 2)
  ;; Function 12013
  ;; Initial table slot: 8585
  (func $fn_12013 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32)
    local.get 1
    local.get 0
    local.get 2
    local.get 0
    i32.const 36
    i32.add
    local.set 5
    global.get 0
    i32.const 112
    i32.sub
    local.tee 0
    global.set 0
    local.get 1
    i32.load offset=204
    i32.load offset=8
    local.set 3
    local.get 1
    i32.load offset=196
    i32.load offset=4
    i32.load16_u offset=8
    local.set 4
    local.get 0
    i32.const 4
    i32.add
    local.get 1
    call $fn_1412
    local.get 1
    i32.load offset=196
    local.set 2
    local.get 0
    local.get 3
    i32.store offset=64
    local.get 0
    i32.const 0
    i32.store8 offset=60
    local.get 0
    i32.const 0
    i32.store offset=68
    local.get 0
    i32.const 48
    i32.add
    local.get 2
    i32.ne
    if  ;; label = @1
      local.get 2
      i32.load offset=20
      local.tee 3
      if  ;; label = @2
        local.get 3
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
      end
      local.get 0
      local.get 3
      i32.store offset=68
    end
    local.get 0
    local.get 2
    i32.load offset=24
    i32.store offset=72
    local.get 0
    local.get 2
    i32.load16_u offset=28
    i32.store16 offset=76
    local.get 0
    local.get 2
    i64.load offset=32 align=4
    i64.store offset=80 align=4
    local.get 0
    local.get 2
    v128.load offset=40 align=4
    v128.store offset=88 align=4
    local.get 2
    i32.load offset=56
    local.set 2
    local.get 0
    local.get 4
    i32.store16 offset=108
    local.get 0
    local.get 2
    i32.store offset=104
    local.get 1
    i32.const 8
    i32.add
    local.tee 3
    i32.const 109
    i32.const 4
    call $fn_261
    local.set 2
    local.get 1
    i32.load offset=12
    local.set 4
    local.get 1
    local.get 2
    i32.const 104
    i32.add
    i32.store offset=12
    local.get 3
    i32.const 7392
    local.get 2
    local.get 4
    i32.sub
    call $fn_262
    local.get 2
    local.get 0
    i32.const 60
    i32.add
    local.get 5
    local.get 0
    i32.const 4
    i32.add
    call $fn_1608
    block  ;; label = @1
      local.get 0
      i32.load offset=68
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
    i32.load offset=56
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=56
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
      i32.load offset=32
      i32.const 2
      i32.lt_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=36
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load
      i32.const 1
      i32.sub
      local.tee 3
      i32.store
      local.get 3
      br_if 0 (;@1;)
      local.get 1
      call $free
    end
    local.get 0
    i32.const 112
    i32.add
    global.set 0
    i32.const 1838316
    i32.load
    call $fn_6204)
  ;; Function 12014
  ;; Public source: decltype(fp(nullptr)) SkArenaAlloc::make<GrSimpleMesh* SkArenaAlloc::make<GrSimpleMesh>()::'lambda'(void*)>(GrSimpleMesh&&)::'lambda'(char*)::__invoke(char*) | src/gpu/ganesh/ops/AAHairLinePathRenderer.cpp (shared by several files) | match: exact
  ;; Initial table slot: 7383
  (func $fn_12014 (type 1) (param i32) (result i32)
    (local i32)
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
    i32.const 45
    i32.sub
    local.tee 1
    i32.load
    local.tee 0
    if  ;; label = @1
      local.get 0
      local.get 0
      i32.load
      i32.load offset=12
      call_indirect (type 0)
    end
    local.get 1)
  ;; Function 12015
  ;; Initial table slot: 8579
  (func $fn_12015 (type 0) (param i32)
    local.get 0
    i32.load8_u offset=56
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=48
      call $free_if_nonzero_208
    end
    block  ;; label = @1
      local.get 0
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
    end)
  ;; Function 12016
  ;; Initial table slot: 8578
  (func $fn_12016 (type 1) (param i32) (result i32)
    local.get 0
    i32.load
    i32.load
    i32.const 1048575
    i32.and)
  ;; Function 12017
  ;; Initial table slot: 8576
  (func $fn_12017 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 677
    i32.sub
    local.tee 0
    local.get 0
    i32.load
    i32.load
    call_indirect (type 1)
    drop
    local.get 0)
  ;; Function 12018
  ;; Initial table slot: 8454
  (func $fn_12018 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 693
    i32.sub
    local.tee 0
    local.get 0
    i32.load
    i32.load
    call_indirect (type 1)
    drop
    local.get 0)
  ;; Function 12019
  ;; Public source: portable::trace_scope(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 728
  (func $fn_12019 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32 i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    i32.load
    v128.load
    v128.any_true
    if  ;; label = @1
      local.get 12
      i32.load offset=4
      local.tee 13
      local.get 12
      i32.load offset=8
      local.get 13
      i32.load
      i32.load offset=24
      call_indirect (type 2)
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
  ;; Function 12020
  ;; Initial table slot: 8591
  (func $fn_12020 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 f32 f32 f32 f32 i64 i64 i64 i64 v128 v128)
    global.get 0
    i32.const 240
    i32.sub
    local.tee 10
    global.set 0
    local.get 1
    local.get 1
    i32.load
    i32.load offset=88
    call_indirect (type 1)
    local.set 5
    local.get 10
    i32.const 908668
    i64.load align=4
    i64.store offset=120
    local.get 10
    i32.const 908652
    v128.load align=4
    v128.store offset=104 align=8
    local.get 10
    i32.const 908636
    v128.load align=4
    v128.store offset=88 align=8
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load8_u offset=57
          i32.const 32
          i32.and
          if  ;; label = @4
            local.get 10
            i32.const 128
            i32.add
            local.get 0
            i32.load offset=68
            i32.const 8
            i32.add
            call $fn_303
            i32.const 1
            local.set 9
            local.get 10
            i32.load8_u offset=168
            i32.const 1
            i32.ne
            br_if 1 (;@3;)
            local.get 10
            local.get 10
            i64.load offset=160 align=4
            i64.store offset=120
            local.get 10
            local.get 10
            v128.load offset=144 align=4
            v128.store offset=104 align=8
            local.get 10
            local.get 10
            v128.load offset=128 align=4
            v128.store offset=88 align=8
          end
          local.get 10
          local.get 1
          local.get 1
          i32.load
          i32.load offset=96
          call_indirect (type 1)
          local.tee 2
          i32.store offset=84
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 0
                  i32.load offset=56
                  i32.const 10
                  i32.shr_u
                  i32.const 7
                  i32.and
                  local.tee 9
                  i32.const 1
                  i32.sub
                  br_table 2 (;@5;) 1 (;@6;) 0 (;@7;)
                end
                i32.const 0
                local.set 9
              end
              local.get 10
              local.get 9
              i32.store offset=80
              br 1 (;@4;)
            end
            local.get 10
            i32.const 1
            i32.store offset=80
            local.get 10
            i32.const 128
            i32.add
            local.tee 4
            local.get 2
            i32.load offset=36
            i32.load
            i32.load offset=8
            i32.load offset=120
            i32.const 2
            i32.const 0
            call $fn_553
            i32.const 1
            i32.const 2
            local.get 10
            i32.load8_u offset=224
            select
            local.set 9
            local.get 4
            i32.load8_u offset=80
            i32.const 1
            i32.eq
            if  ;; label = @5
              local.get 4
              local.get 4
              i32.load
              i32.load
              call_indirect (type 1)
              drop
            end
            local.get 4
            i32.const 0
            i32.store8 offset=80
          end
          local.get 2
          local.get 9
          call $fn_6413
          i32.eqz
          if  ;; label = @4
            i32.const 0
            local.set 9
            i32.const 116622
            i32.const 0
            call $fn_231
            br 1 (;@3;)
          end
          local.get 2
          local.get 9
          i32.const 2
          i32.shl
          i32.add
          i32.load offset=20
          local.tee 4
          i32.load offset=284
          local.set 18
          i32.const 0
          local.set 9
          i32.const 0
          local.get 1
          local.get 1
          i32.load
          i32.load offset=116
          call_indirect (type 1)
          local.tee 6
          i32.load offset=4
          local.tee 2
          i32.sub
          i32.const 3
          i32.and
          local.tee 15
          i32.const 16
          i32.or
          local.get 6
          i32.load offset=8
          local.get 2
          i32.sub
          i32.gt_u
          if  ;; label = @4
            local.get 6
            i32.const 16
            i32.const 4
            call $fn_232
            i32.const 0
            local.get 6
            i32.load offset=4
            local.tee 2
            i32.sub
            i32.const 3
            i32.and
            local.set 15
          end
          local.get 4
          i32.const 184
          i32.add
          local.set 16
          local.get 6
          local.get 2
          local.get 15
          i32.add
          local.tee 6
          i32.const 16
          i32.add
          i32.store offset=4
          local.get 6
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store align=4
          local.get 18
          if  ;; label = @4
            loop  ;; label = @5
              local.get 6
              local.get 9
              i32.const 2
              i32.shl
              i32.add
              local.get 16
              local.get 9
              i32.const 12
              i32.mul
              i32.add
              local.tee 4
              i32.load
              i32.store
              local.get 1
              local.get 1
              i32.load
              i32.load offset=104
              call_indirect (type 1)
              local.get 10
              local.get 4
              i32.load
              i32.store offset=128
              local.get 10
              i32.const 128
              i32.add
              call $fn_403
              local.get 9
              i32.const 1
              i32.add
              local.tee 9
              local.get 18
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 10
          i32.const 0
          i32.store offset=76
          local.get 10
          i64.const 0
          i64.store offset=68 align=4
          local.get 10
          i64.const 0
          i64.store offset=52 align=4
          local.get 10
          local.get 6
          i32.store offset=64
          block  ;; label = @4
            block  ;; label = @5
              local.get 5
              i32.load offset=12
              local.tee 9
              br_if 0 (;@5;)
              local.get 10
              i32.const 128
              i32.add
              local.get 5
              i32.const 859868
              i32.const 6
              i32.const 4096
              i32.const 4
              i32.const 0
              call $fn_992
              local.get 10
              i32.load offset=128
              local.set 9
              local.get 10
              i32.const 0
              i32.store offset=128
              local.get 5
              i32.load offset=12
              local.set 2
              local.get 5
              local.get 9
              i32.store offset=12
              local.get 2
              if  ;; label = @6
                local.get 2
                i32.const -1
                i32.atomic.rmw.add offset=4
                i32.const 1
                i32.eq
                if  ;; label = @7
                  local.get 2
                  call $fn_241
                end
                block  ;; label = @7
                  local.get 10
                  i32.load offset=128
                  local.tee 2
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 2
                  i32.const -1
                  i32.atomic.rmw.add offset=4
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 2
                  call $fn_241
                end
                local.get 5
                i32.load offset=12
                local.set 9
              end
              local.get 9
              br_if 0 (;@5;)
              i32.const 0
              local.set 9
              br 1 (;@4;)
            end
            local.get 9
            i32.const 1
            i32.atomic.rmw.add offset=4
            drop
          end
          local.get 10
          i32.load offset=56
          local.set 2
          local.get 10
          local.get 9
          i32.const 140
          i32.add
          i32.const 0
          local.get 9
          select
          i32.store offset=56
          local.get 2
          if  ;; label = @4
            local.get 2
            local.get 2
            i32.load
            i32.load offset=12
            call_indirect (type 0)
          end
          block  ;; label = @4
            local.get 9
            i32.eqz
            if  ;; label = @5
              i32.const 0
              local.set 9
              i32.const 117166
              i32.const 0
              call $fn_231
              br 1 (;@4;)
            end
            local.get 10
            i32.const 72
            i32.add
            local.set 46
            block  ;; label = @5
              local.get 0
              i32.load offset=56
              local.tee 9
              i32.const 10
              i32.shr_u
              i32.const 7
              i32.and
              i32.const 3
              i32.sub
              i32.const 2
              i32.le_u
              if  ;; label = @6
                local.get 1
                local.get 1
                i32.load
                i32.load offset=116
                call_indirect (type 1)
                local.set 5
                local.get 1
                local.get 1
                i32.load
                i32.load offset=108
                call_indirect (type 1)
                i32.load offset=12
                local.set 6
                global.get 0
                i32.const 80
                i32.sub
                local.tee 7
                global.set 0
                block  ;; label = @7
                  i32.const 1870612
                  i32.atomic.load8_u
                  i32.const 1
                  i32.and
                  br_if 0 (;@7;)
                  i32.const 1870612
                  call $fn_215
                  i32.eqz
                  br_if 0 (;@7;)
                  i32.const 1870604
                  i64.const 0
                  i64.store align=4
                  i32.const 1870604
                  f32.const 0x0p+0 (;=0;)
                  call $fn_6131
                  i32.store
                  i32.const 1870608
                  f32.const 0x1p+0 (;=1;)
                  call $fn_6131
                  i32.store
                  i32.const 1870612
                  i32.const 257
                  i32.store16 align=1
                end
                block  ;; label = @7
                  local.get 0
                  i32.load offset=56
                  local.tee 15
                  i32.const 3072
                  i32.and
                  i32.const 1024
                  i32.eq
                  if  ;; label = @8
                    i32.const 1870608
                    i32.const 1870604
                    local.get 15
                    i32.const 65536
                    i32.and
                    select
                    i32.load
                    local.tee 4
                    local.get 0
                    i32.load offset=64
                    local.tee 2
                    i32.const 19
                    i32.shr_u
                    i32.const 28
                    i32.and
                    i32.add
                    f32.load
                    local.set 53
                    local.get 4
                    local.get 2
                    i32.const 11
                    i32.shr_u
                    i32.const 28
                    i32.and
                    i32.add
                    f32.load
                    local.set 52
                    local.get 7
                    local.get 4
                    local.get 2
                    i32.const 3
                    i32.shr_u
                    i32.const 28
                    i32.and
                    i32.add
                    f32.load
                    f32.store offset=56
                    local.get 7
                    i32.const 1
                    i32.store offset=76
                    local.get 7
                    i64.const 1
                    i64.store offset=68 align=4
                    local.get 7
                    i32.const 0
                    i32.store16 offset=64
                    local.get 7
                    local.get 52
                    f32.store offset=52
                    local.get 7
                    local.get 53
                    f32.store offset=48
                    local.get 5
                    i32.const 677
                    i32.const 8
                    call $fn_261
                    local.set 2
                    local.get 5
                    i32.load offset=4
                    local.set 4
                    local.get 5
                    local.get 2
                    i32.const 672
                    i32.add
                    i32.store offset=4
                    local.get 5
                    i32.const 8576
                    local.get 2
                    local.get 4
                    i32.sub
                    call $fn_262
                    local.get 7
                    local.get 7
                    i32.load offset=56
                    i32.store offset=8
                    local.get 7
                    local.get 7
                    v128.load offset=64 align=8
                    v128.store offset=16 align=8
                    local.get 7
                    local.get 7
                    i64.load offset=48
                    i64.store
                    global.get 0
                    i32.const 32
                    i32.sub
                    local.tee 12
                    global.set 0
                    local.get 2
                    i32.const 31
                    i32.store offset=4
                    local.get 2
                    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                    v128.store offset=8 align=4
                    local.get 2
                    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                    v128.store offset=24 align=4
                    local.get 2
                    i32.const 0
                    i32.store offset=40
                    local.get 2
                    i32.const 1835588
                    i32.store
                    local.get 2
                    i32.const 1
                    i32.store offset=60
                    local.get 2
                    i64.const 0
                    i64.store offset=52 align=4
                    i32.const 0
                    local.set 5
                    local.get 2
                    i32.const 0
                    i32.store16 offset=48
                    local.get 2
                    i32.const 1847440
                    i32.store
                    local.get 2
                    i32.const -64
                    i32.sub
                    local.tee 4
                    i32.const 0
                    i32.store8 offset=96
                    local.get 4
                    i64.const 5
                    i64.store offset=88
                    local.get 4
                    i32.const 0
                    i32.store8 offset=80
                    local.get 2
                    i32.const 1
                    i32.store offset=188
                    local.get 2
                    i64.const 0
                    i64.store offset=180 align=4
                    local.get 2
                    i32.const 0
                    i32.store16 offset=176
                    local.get 2
                    i32.const 0
                    i32.store8 offset=170
                    local.get 2
                    i32.const 12816
                    i32.store16 offset=168
                    local.get 2
                    i32.const 0
                    i32.store8 offset=288
                    local.get 2
                    i64.const 5
                    i64.store offset=280
                    local.get 2
                    i32.const 0
                    i32.store8 offset=272
                    local.get 2
                    i32.const 1
                    i32.store offset=316
                    local.get 2
                    i64.const 0
                    i64.store offset=308 align=4
                    local.get 2
                    i32.const 0
                    i32.store16 offset=304
                    local.get 2
                    i32.const 0
                    i32.store8 offset=298
                    local.get 2
                    i32.const 12816
                    i32.store16 offset=296
                    local.get 2
                    i32.const 0
                    i32.store8 offset=416
                    local.get 2
                    i64.const 5
                    i64.store offset=408
                    local.get 2
                    i32.const 0
                    i32.store8 offset=400
                    local.get 2
                    i32.const 1
                    i32.store offset=444
                    local.get 2
                    i64.const 0
                    i64.store offset=436 align=4
                    local.get 2
                    i32.const 0
                    i32.store16 offset=432
                    local.get 2
                    i32.const 0
                    i32.store8 offset=426
                    local.get 2
                    i32.const 12816
                    i32.store16 offset=424
                    local.get 2
                    i32.const 0
                    i32.store8 offset=544
                    local.get 2
                    i64.const 5
                    i64.store offset=536
                    local.get 2
                    i32.const 0
                    i32.store8 offset=528
                    local.get 2
                    i32.const 0
                    i32.store8 offset=554
                    local.get 2
                    i32.const 12816
                    i32.store16 offset=552
                    local.get 2
                    local.get 10
                    i64.load offset=88 align=4
                    i64.store offset=568 align=4
                    local.get 2
                    local.get 10
                    v128.load offset=96 align=4
                    v128.store offset=576 align=4
                    local.get 2
                    local.get 10
                    v128.load offset=112 align=4
                    v128.store offset=592 align=4
                    local.get 2
                    local.get 7
                    i64.load align=4
                    i64.store offset=608 align=4
                    local.get 2
                    local.get 7
                    i32.load offset=8
                    i32.store offset=616
                    local.get 2
                    i64.const 0
                    i64.store offset=652 align=4
                    local.get 2
                    i32.const 0
                    i32.store8 offset=660
                    local.get 2
                    local.get 15
                    i32.const 1023
                    i32.and
                    local.tee 4
                    i32.const 127
                    i32.and
                    i32.store offset=668
                    local.get 2
                    i32.const 1
                    i32.store offset=648
                    local.get 2
                    i32.const 23
                    i32.store8 offset=644
                    local.get 2
                    i32.const 17
                    i32.store offset=640
                    local.get 2
                    i32.const 39275
                    i32.store offset=636
                    local.get 2
                    i32.const 1
                    i32.store offset=632
                    local.get 2
                    i32.const 15
                    i32.const 14
                    local.get 4
                    i32.const 4
                    i32.and
                    local.tee 4
                    select
                    i32.store8 offset=628
                    local.get 2
                    i32.const 2
                    i32.const 1
                    local.get 4
                    select
                    i32.store offset=624
                    local.get 2
                    i32.const 47239
                    i32.store offset=620
                    local.get 6
                    i32.load8_u offset=13
                    local.set 4
                    local.get 2
                    i32.const 1
                    i32.store offset=664
                    local.get 2
                    i32.const 20
                    i32.store offset=656
                    local.get 2
                    i32.const 36994
                    i32.store offset=652
                    local.get 2
                    i32.const 10
                    i32.const 14
                    local.get 4
                    select
                    i32.store8 offset=660
                    local.get 2
                    i32.const 8
                    i32.add
                    local.get 2
                    i32.const 620
                    i32.add
                    i32.const 3
                    call $fn_501
                    block  ;; label = @9
                      local.get 18
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 2
                      local.get 16
                      i32.load
                      i64.load offset=120
                      i64.store offset=560
                      local.get 18
                      i32.const 0
                      i32.le_s
                      br_if 0 (;@9;)
                      local.get 2
                      i32.const 48
                      i32.add
                      local.set 11
                      loop  ;; label = @10
                        local.get 16
                        local.get 5
                        i32.const 12
                        i32.mul
                        i32.add
                        local.tee 6
                        i32.load
                        local.set 4
                        local.get 12
                        local.get 6
                        i32.load16_u offset=8
                        i32.store16 offset=30
                        local.get 12
                        local.get 7
                        v128.load offset=16 align=4
                        v128.store offset=8 align=8
                        local.get 11
                        local.get 5
                        i32.const 7
                        i32.shl
                        i32.add
                        local.get 12
                        i32.const 8
                        i32.add
                        local.get 4
                        i32.const 16
                        i32.add
                        local.get 12
                        i32.const 30
                        i32.add
                        call $fn_1167
                        local.get 5
                        i32.const 1
                        i32.add
                        local.tee 5
                        local.get 18
                        i32.ne
                        br_if 0 (;@10;)
                      end
                    end
                    br 1 (;@7;)
                  end
                  local.get 15
                  i32.const 7168
                  i32.and
                  i32.const 3072
                  i32.ne
                  if  ;; label = @8
                    local.get 0
                    i32.load offset=64
                    local.set 2
                    f32.const 0x0p+0 (;=0;)
                    call $fn_5818
                    local.tee 4
                    f32.const 0x0p+0 (;=0;)
                    local.get 4
                    f32.const 0x0p+0 (;=0;)
                    local.get 2
                    i32.const 16
                    i32.shr_u
                    i32.const 255
                    i32.and
                    f32.convert_i32_u
                    f32.const 0x1.fep+7 (;=255;)
                    f32.div
                    local.get 4
                    i32.load
                    i32.load offset=8
                    call_indirect (type 54)
                    f32.const 0x1.b367ap-3 (;=0.2126;)
                    f32.mul
                    local.get 4
                    f32.const 0x0p+0 (;=0;)
                    local.get 2
                    i32.const 8
                    i32.shr_u
                    i32.const 255
                    i32.and
                    f32.convert_i32_u
                    f32.const 0x1.fep+7 (;=255;)
                    f32.div
                    local.get 4
                    i32.load
                    i32.load offset=8
                    call_indirect (type 54)
                    f32.const 0x1.6e2eb2p-1 (;=0.7152;)
                    f32.mul
                    f32.add
                    local.get 4
                    f32.const 0x0p+0 (;=0;)
                    local.get 2
                    i32.const 255
                    i32.and
                    f32.convert_i32_u
                    f32.const 0x1.fep+7 (;=255;)
                    f32.div
                    local.get 4
                    i32.load
                    i32.load offset=8
                    call_indirect (type 54)
                    f32.const 0x1.27bb3p-4 (;=0.0722;)
                    f32.mul
                    f32.add
                    local.get 4
                    i32.load
                    i32.load offset=12
                    call_indirect (type 54)
                    local.set 52
                    i32.const 1870608
                    i32.const 1870604
                    local.get 0
                    i32.load offset=56
                    local.tee 15
                    i32.const 65536
                    i32.and
                    select
                    i32.load
                    local.get 52
                    f32.const 0x1.fep+7 (;=255;)
                    f32.mul
                    f64.promote_f32
                    f64.const 0x1p-1 (;=0.5;)
                    f64.add
                    f64.floor
                    f32.demote_f64
                    local.tee 52
                    f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                    local.get 52
                    f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                    f32.lt
                    select
                    local.tee 52
                    f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                    local.get 52
                    f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                    f32.gt
                    select
                    i32.trunc_sat_f32_s
                    i32.const 5
                    i32.shr_s
                    i32.const 2
                    i32.shl
                    i32.add
                    f32.load
                    local.set 55
                  end
                  local.get 7
                  i32.const 1
                  i32.store offset=76
                  local.get 7
                  i64.const 1
                  i64.store offset=68 align=4
                  local.get 7
                  i32.const 0
                  i32.store16 offset=64
                  local.get 5
                  i32.const 669
                  i32.const 8
                  call $fn_261
                  local.set 2
                  local.get 5
                  i32.load offset=4
                  local.set 4
                  local.get 5
                  local.get 2
                  i32.const 664
                  i32.add
                  i32.store offset=4
                  local.get 5
                  i32.const 8577
                  local.get 2
                  local.get 4
                  i32.sub
                  call $fn_262
                  local.get 7
                  local.get 7
                  v128.load offset=64 align=8
                  v128.store offset=32 align=8
                  global.get 0
                  i32.const 32
                  i32.sub
                  local.tee 12
                  global.set 0
                  local.get 2
                  i32.const 30
                  i32.store offset=4
                  local.get 2
                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                  v128.store offset=8 align=4
                  local.get 2
                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                  v128.store offset=24 align=4
                  local.get 2
                  i32.const 0
                  i32.store offset=40
                  local.get 2
                  i32.const 1835588
                  i32.store
                  local.get 2
                  i32.const 1
                  i32.store offset=60
                  local.get 2
                  i64.const 0
                  i64.store offset=52 align=4
                  i32.const 0
                  local.set 5
                  local.get 2
                  i32.const 0
                  i32.store16 offset=48
                  local.get 2
                  i32.const 1847376
                  i32.store
                  local.get 2
                  i32.const -64
                  i32.sub
                  local.tee 4
                  i32.const 0
                  i32.store8 offset=96
                  local.get 4
                  i64.const 5
                  i64.store offset=88
                  local.get 4
                  i32.const 0
                  i32.store8 offset=80
                  local.get 2
                  i32.const 1
                  i32.store offset=188
                  local.get 2
                  i64.const 0
                  i64.store offset=180 align=4
                  local.get 2
                  i32.const 0
                  i32.store16 offset=176
                  local.get 2
                  i32.const 0
                  i32.store8 offset=170
                  local.get 2
                  i32.const 12816
                  i32.store16 offset=168
                  local.get 2
                  i32.const 0
                  i32.store8 offset=288
                  local.get 2
                  i64.const 5
                  i64.store offset=280
                  local.get 2
                  i32.const 0
                  i32.store8 offset=272
                  local.get 2
                  i32.const 1
                  i32.store offset=316
                  local.get 2
                  i64.const 0
                  i64.store offset=308 align=4
                  local.get 2
                  i32.const 0
                  i32.store16 offset=304
                  local.get 2
                  i32.const 0
                  i32.store8 offset=298
                  local.get 2
                  i32.const 12816
                  i32.store16 offset=296
                  local.get 2
                  i32.const 0
                  i32.store8 offset=416
                  local.get 2
                  i64.const 5
                  i64.store offset=408
                  local.get 2
                  i32.const 0
                  i32.store8 offset=400
                  local.get 2
                  i32.const 1
                  i32.store offset=444
                  local.get 2
                  i64.const 0
                  i64.store offset=436 align=4
                  local.get 2
                  i32.const 0
                  i32.store16 offset=432
                  local.get 2
                  i32.const 0
                  i32.store8 offset=426
                  local.get 2
                  i32.const 12816
                  i32.store16 offset=424
                  local.get 2
                  i32.const 0
                  i32.store8 offset=544
                  local.get 2
                  i64.const 5
                  i64.store offset=536
                  local.get 2
                  i32.const 0
                  i32.store8 offset=528
                  local.get 2
                  i32.const 0
                  i32.store8 offset=554
                  local.get 2
                  i32.const 12816
                  i32.store16 offset=552
                  local.get 2
                  local.get 10
                  i64.load offset=88 align=4
                  i64.store offset=568 align=4
                  local.get 10
                  v128.load offset=112 align=4
                  local.set 63
                  local.get 10
                  v128.load offset=96 align=4
                  local.set 62
                  local.get 2
                  i64.const 0
                  i64.store offset=640
                  local.get 2
                  i32.const 0
                  i32.store8 offset=648
                  local.get 2
                  local.get 55
                  f32.store offset=660
                  local.get 2
                  local.get 15
                  i32.const 1023
                  i32.and
                  local.tee 4
                  i32.const 199
                  i32.and
                  i32.store offset=656
                  local.get 2
                  i32.const 1
                  i32.store offset=636
                  local.get 2
                  i32.const 23
                  i32.store8 offset=632
                  local.get 2
                  i32.const 17
                  i32.store offset=628
                  local.get 2
                  i32.const 39275
                  i32.store offset=624
                  local.get 2
                  i32.const 1
                  i32.store offset=620
                  local.get 2
                  i32.const 15
                  i32.const 14
                  local.get 4
                  i32.const 4
                  i32.and
                  local.tee 4
                  select
                  i32.store8 offset=616
                  local.get 2
                  i32.const 2
                  i32.const 1
                  local.get 4
                  select
                  i32.store offset=612
                  local.get 2
                  i32.const 47239
                  i32.store offset=608
                  local.get 2
                  local.get 62
                  v128.store offset=576 align=4
                  local.get 2
                  local.get 63
                  v128.store offset=592 align=4
                  local.get 6
                  i32.load8_u offset=13
                  local.set 4
                  local.get 2
                  i32.const 1
                  i32.store offset=652
                  local.get 2
                  i32.const 20
                  i32.store offset=644
                  local.get 2
                  i32.const 36994
                  i32.store offset=640
                  local.get 2
                  i32.const 10
                  i32.const 14
                  local.get 4
                  select
                  i32.store8 offset=648
                  local.get 2
                  i32.const 8
                  i32.add
                  local.get 2
                  i32.const 608
                  i32.add
                  i32.const 3
                  call $fn_501
                  block  ;; label = @8
                    local.get 18
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 2
                    local.get 16
                    i32.load
                    i64.load offset=120
                    i64.store offset=560
                    local.get 18
                    i32.const 0
                    i32.le_s
                    br_if 0 (;@8;)
                    local.get 2
                    i32.const 48
                    i32.add
                    local.set 11
                    loop  ;; label = @9
                      local.get 16
                      local.get 5
                      i32.const 12
                      i32.mul
                      i32.add
                      local.tee 6
                      i32.load
                      local.set 4
                      local.get 12
                      local.get 6
                      i32.load16_u offset=8
                      i32.store16 offset=30
                      local.get 12
                      local.get 7
                      v128.load offset=32 align=4
                      v128.store offset=8 align=8
                      local.get 11
                      local.get 5
                      i32.const 7
                      i32.shl
                      i32.add
                      local.get 12
                      i32.const 8
                      i32.add
                      local.get 4
                      i32.const 16
                      i32.add
                      local.get 12
                      i32.const 30
                      i32.add
                      call $fn_1167
                      local.get 5
                      i32.const 1
                      i32.add
                      local.tee 5
                      local.get 18
                      i32.ne
                      br_if 0 (;@9;)
                    end
                  end
                end
                local.get 2
                local.get 18
                i32.store offset=40
                local.get 12
                i32.const 32
                i32.add
                global.set 0
                local.get 2
                local.set 9
                local.get 7
                i32.const 80
                i32.add
                global.set 0
                br 1 (;@5;)
              end
              i32.const 1
              local.set 31
              local.get 10
              i32.load offset=84
              i32.load8_u offset=32
              i32.eqz
              if  ;; label = @6
                local.get 0
                i32.load offset=68
                i32.load
                local.tee 2
                local.get 2
                i32.load
                i32.load offset=36
                call_indirect (type 1)
                i32.const 0
                i32.gt_s
                local.set 31
                local.get 0
                i32.load offset=56
                local.set 9
              end
              local.get 1
              local.get 1
              i32.load
              i32.load offset=116
              call_indirect (type 1)
              local.set 13
              local.get 1
              local.get 1
              i32.load
              i32.load offset=108
              call_indirect (type 1)
              local.get 0
              i32.load offset=68
              i32.const 72
              i32.add
              local.set 11
              i32.load offset=12
              local.set 5
              local.get 0
              i32.load offset=60
              local.tee 7
              if  ;; label = @6
                local.get 7
                i32.const 1
                i32.atomic.rmw.add offset=4
                drop
              end
              local.get 0
              i32.load offset=56
              local.set 6
              local.get 10
              i32.load offset=80
              local.set 4
              local.get 10
              i64.const 4294967296
              i64.store offset=136
              local.get 10
              local.get 31
              local.get 9
              i32.const 16384
              i32.and
              i32.const 14
              i32.shr_u
              i32.and
              i32.store offset=132
              local.get 10
              i32.const 0
              i32.store16 offset=128
              local.get 13
              i32.const 693
              i32.const 8
              call $fn_261
              local.set 8
              local.get 13
              i32.load offset=4
              local.set 2
              local.get 13
              local.get 8
              i32.const 688
              i32.add
              i32.store offset=4
              local.get 13
              i32.const 8454
              local.get 8
              local.get 2
              i32.sub
              call $fn_262
              local.get 10
              local.get 7
              i32.store offset=232
              local.get 10
              local.get 10
              v128.load offset=128 align=8
              v128.store offset=24 align=8
              local.get 8
              local.get 5
              local.get 11
              i32.const 0
              local.get 10
              i32.const 232
              i32.add
              local.get 16
              local.get 18
              local.get 10
              i32.const 24
              i32.add
              local.get 4
              local.get 10
              i32.const 88
              i32.add
              local.get 6
              i32.const 32768
              i32.and
              i32.const 15
              i32.shr_u
              call $fn_6182
              local.set 9
              local.get 10
              i32.load offset=232
              local.tee 2
              i32.eqz
              br_if 0 (;@5;)
              local.get 2
              i32.const -1
              i32.atomic.rmw.add offset=4
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 2
              local.get 2
              i32.load
              i32.load offset=8
              call_indirect (type 0)
            end
            local.get 10
            local.get 9
            i32.store offset=60
            block  ;; label = @5
              local.get 1
              local.get 9
              i32.load offset=20
              local.tee 40
              local.get 0
              i32.load offset=52
              local.tee 41
              i32.const 32768
              local.get 40
              i32.const 2
              i32.shl
              local.tee 51
              i32.div_s
              local.tee 42
              local.get 41
              local.get 42
              i32.lt_s
              select
              local.tee 37
              i32.const 2
              i32.shl
              local.get 10
              i32.const 52
              i32.add
              local.get 46
              local.get 1
              i32.load
              i32.load offset=12
              call_indirect (type 10)
              local.tee 47
              if  ;; label = @6
                local.get 10
                i32.load offset=52
                br_if 1 (;@5;)
              end
              i32.const 0
              local.set 9
              i32.const 116476
              i32.const 0
              call $fn_231
              br 1 (;@4;)
            end
            local.get 0
            i32.load offset=68
            local.tee 2
            i32.eqz
            if  ;; label = @5
              i32.const 1
              local.set 9
              br 1 (;@4;)
            end
            i32.const 0
            local.set 31
            loop  ;; label = @5
              local.get 2
              i32.load
              local.tee 3
              i32.const 80
              i32.add
              local.set 19
              local.get 3
              i32.load offset=184
              i32.eqz
              if  ;; label = @6
                local.get 1
                local.get 1
                i32.load
                i32.load offset=92
                call_indirect (type 1)
                local.set 16
                local.get 10
                local.get 3
                local.get 3
                i32.load
                i32.load offset=36
                call_indirect (type 1)
                i32.store offset=128
                local.get 10
                local.get 0
                i32.load offset=56
                i32.const 10
                i32.shr_u
                i32.const 7
                i32.and
                i32.const 3
                i32.sub
                i32.const 3
                i32.lt_u
                i32.store8 offset=232
                global.get 0
                i32.const 16
                i32.sub
                local.tee 25
                global.set 0
                local.get 19
                i32.const 112
                i32.add
                local.tee 22
                call $fn_2633
                local.tee 24
                i32.const 96
                i32.add
                local.set 12
                i32.const 0
                local.set 5
                global.get 0
                i32.const 16
                i32.sub
                local.tee 9
                global.set 0
                local.get 12
                i32.load
                local.tee 7
                i32.load
                local.set 6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 16
                      i32.load offset=12
                      local.tee 4
                      i32.const 0
                      i32.le_s
                      br_if 0 (;@9;)
                      i32.const 1
                      local.get 6
                      local.get 6
                      i32.const 1
                      i32.le_u
                      select
                      local.tee 11
                      local.get 4
                      i32.const 1
                      i32.sub
                      i32.and
                      local.set 13
                      loop  ;; label = @10
                        local.get 16
                        i32.load offset=16
                        local.get 13
                        i32.const 3
                        i32.shl
                        i32.add
                        local.tee 8
                        i32.load
                        local.tee 6
                        i32.eqz
                        br_if 1 (;@9;)
                        block  ;; label = @11
                          local.get 6
                          local.get 11
                          i32.eq
                          if  ;; label = @12
                            local.get 7
                            local.get 8
                            i32.load offset=4
                            i32.load offset=12
                            call $fn_981
                            br_if 1 (;@11;)
                            local.get 16
                            i32.load offset=12
                            local.set 4
                          end
                          local.get 13
                          local.get 4
                          i32.const 0
                          local.get 13
                          i32.const 0
                          i32.le_s
                          select
                          i32.add
                          i32.const 1
                          i32.sub
                          local.set 13
                          local.get 5
                          i32.const 1
                          i32.add
                          local.tee 5
                          local.get 4
                          i32.lt_s
                          br_if 1 (;@10;)
                          br 2 (;@9;)
                        end
                      end
                      local.get 8
                      i32.load offset=4
                      local.tee 4
                      br_if 1 (;@8;)
                    end
                    i32.const 192
                    call $allocate_or_abort_207
                    local.tee 4
                    local.get 16
                    i32.store offset=8
                    local.get 4
                    i32.const 1
                    i32.store offset=4
                    local.get 4
                    i32.const 1848368
                    i32.store
                    local.get 4
                    i32.const 12
                    i32.add
                    local.get 12
                    call $fn_1797
                    drop
                    local.get 4
                    i32.const 148
                    i32.add
                    i32.const 0
                    i32.const 0
                    i32.const 512
                    call $fn_375
                    drop
                    local.get 4
                    i32.const 0
                    i32.store8 offset=176
                    local.get 4
                    i32.const 180
                    i32.store offset=172
                    local.get 4
                    i64.const 0
                    i64.store offset=164 align=4
                    local.get 4
                    i32.const 0
                    i32.store offset=188
                    local.get 4
                    i64.const 0
                    i64.store offset=180 align=4
                    local.get 4
                    i32.const 1848348
                    i32.store
                    local.get 25
                    local.get 4
                    i32.store offset=12
                    local.get 4
                    i32.const 1
                    i32.atomic.rmw.add offset=4
                    drop
                    local.get 9
                    local.get 4
                    i32.store offset=12
                    i32.const 0
                    local.set 21
                    local.get 9
                    i32.load offset=12
                    local.set 8
                    local.get 9
                    i32.const 0
                    i32.store offset=12
                    local.get 16
                    i32.const 8
                    i32.add
                    local.set 11
                    local.get 16
                    i32.load offset=12
                    local.tee 15
                    i32.const 3
                    i32.mul
                    local.get 16
                    i32.load offset=8
                    i32.const 2
                    i32.shl
                    i32.le_s
                    if  ;; label = @9
                      local.get 11
                      i32.const 4
                      local.get 15
                      i32.const 1
                      i32.shl
                      local.get 15
                      i32.const 0
                      i32.le_s
                      select
                      call $via_gr_context_free_gpu_resources_6417
                      local.get 16
                      i32.load offset=12
                      local.set 15
                    end
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 15
                        i32.const 0
                        i32.gt_s
                        if  ;; label = @11
                          i32.const 1
                          local.get 8
                          i32.load offset=12
                          local.tee 6
                          i32.load
                          local.tee 4
                          local.get 4
                          i32.const 1
                          i32.le_u
                          select
                          local.tee 5
                          local.get 15
                          i32.const 1
                          i32.sub
                          i32.and
                          local.set 13
                          loop  ;; label = @12
                            local.get 16
                            i32.load offset=16
                            local.get 13
                            i32.const 3
                            i32.shl
                            i32.add
                            local.tee 7
                            i32.load
                            local.tee 4
                            i32.eqz
                            if  ;; label = @13
                              local.get 7
                              local.get 5
                              i32.store
                              local.get 7
                              local.get 8
                              i32.store offset=4
                              local.get 11
                              local.get 11
                              i32.load
                              i32.const 1
                              i32.add
                              i32.store
                              br 4 (;@9;)
                            end
                            local.get 4
                            local.get 5
                            i32.eq
                            if  ;; label = @13
                              local.get 6
                              local.get 7
                              i32.load offset=4
                              i32.load offset=12
                              call $fn_981
                              br_if 3 (;@10;)
                              local.get 16
                              i32.load offset=12
                              local.set 15
                            end
                            local.get 13
                            local.get 15
                            i32.const 0
                            local.get 13
                            i32.const 0
                            i32.le_s
                            select
                            i32.add
                            i32.const 1
                            i32.sub
                            local.set 13
                            local.get 21
                            i32.const 1
                            i32.add
                            local.tee 21
                            local.get 15
                            i32.lt_s
                            br_if 0 (;@12;)
                          end
                          local.get 8
                          i32.eqz
                          br_if 2 (;@9;)
                        end
                        local.get 8
                        i32.const -1
                        i32.atomic.rmw.add offset=4
                        i32.const 1
                        i32.ne
                        br_if 1 (;@9;)
                        local.get 8
                        local.get 8
                        i32.load
                        i32.load offset=8
                        call_indirect (type 0)
                        br 1 (;@9;)
                      end
                      block  ;; label = @10
                        local.get 7
                        i32.load
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 7
                        i32.load offset=4
                        local.tee 4
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 4
                        i32.const -1
                        i32.atomic.rmw.add offset=4
                        i32.const 1
                        i32.ne
                        br_if 0 (;@10;)
                        local.get 4
                        local.get 4
                        i32.load
                        i32.load offset=8
                        call_indirect (type 0)
                      end
                      local.get 7
                      local.get 5
                      i32.store
                      local.get 7
                      local.get 8
                      i32.store offset=4
                    end
                    local.get 16
                    local.get 16
                    i32.load offset=32
                    i32.const 1
                    i32.add
                    i32.store offset=32
                    local.get 16
                    local.get 16
                    i32.load offset=24
                    local.get 8
                    i32.load offset=172
                    i32.add
                    i32.store offset=24
                    local.get 16
                    i32.load
                    local.tee 4
                    if  ;; label = @9
                      local.get 4
                      local.get 8
                      i32.store offset=168
                      local.get 8
                      local.get 16
                      i32.load
                      i32.store offset=164
                    end
                    local.get 16
                    i32.load offset=4
                    i32.eqz
                    if  ;; label = @9
                      local.get 16
                      local.get 8
                      i32.store offset=4
                    end
                    local.get 16
                    local.get 8
                    i32.store
                    block  ;; label = @9
                      local.get 9
                      i32.load offset=12
                      local.tee 4
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 4
                      i32.const -1
                      i32.atomic.rmw.add offset=4
                      i32.const 1
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 4
                      local.get 4
                      i32.load
                      i32.load offset=8
                      call_indirect (type 0)
                    end
                    local.get 16
                    i32.const 0
                    call $via_gr_context_free_gpu_resources_3799
                    br 1 (;@7;)
                  end
                  local.get 4
                  i32.const 1
                  i32.atomic.rmw.add offset=4
                  drop
                  local.get 4
                  i32.const 1
                  i32.atomic.rmw.add offset=4
                  drop
                  local.get 25
                  local.get 4
                  i32.store offset=12
                  local.get 4
                  i32.const -1
                  i32.atomic.rmw.add offset=4
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 4
                  local.get 4
                  i32.load
                  i32.load offset=8
                  call_indirect (type 0)
                end
                local.get 9
                i32.const 16
                i32.add
                global.set 0
                local.get 25
                local.get 25
                i32.load offset=12
                i32.store offset=8
                local.get 25
                i32.const 0
                i32.store offset=12
                local.get 10
                i32.load offset=84
                local.set 11
                local.get 10
                i32.load offset=80
                local.set 5
                local.get 10
                i32.load offset=128
                local.set 8
                local.get 10
                i32.load8_u offset=232
                local.set 6
                global.get 0
                i32.const 112
                i32.sub
                local.tee 7
                global.set 0
                local.get 25
                i32.load offset=8
                local.set 4
                local.get 25
                i32.const 0
                i32.store offset=8
                local.get 19
                local.get 19
                i32.const 16
                i32.add
                i32.store offset=48
                local.get 19
                i64.const 0
                i64.store offset=8
                local.get 19
                local.get 4
                i32.store
                local.get 19
                i64.const 34359738368
                i64.store offset=52 align=4
                local.get 19
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store offset=60 align=4
                local.get 19
                local.get 6
                i32.store8 offset=84
                local.get 11
                i32.load8_u offset=32
                local.set 4
                local.get 5
                i32.const 1
                i32.eq
                if  ;; label = @7
                  local.get 7
                  i32.const 8
                  i32.add
                  local.tee 6
                  local.get 11
                  i32.load offset=36
                  i32.load
                  i32.load offset=8
                  i32.load offset=120
                  i32.const 2
                  i32.const 0
                  call $fn_553
                  i32.const 1
                  i32.const 2
                  local.get 7
                  i32.load8_u offset=104
                  select
                  local.set 5
                  local.get 6
                  i32.load8_u offset=80
                  i32.const 1
                  i32.eq
                  if  ;; label = @8
                    local.get 6
                    local.get 6
                    i32.load
                    i32.load
                    call_indirect (type 1)
                    drop
                  end
                  local.get 6
                  i32.const 0
                  i32.store8 offset=80
                end
                local.get 19
                local.get 5
                i32.store offset=76
                local.get 19
                local.get 8
                i32.const 1
                local.get 8
                local.get 4
                i32.const 1
                i32.and
                select
                local.get 8
                select
                i32.store offset=80
                local.get 7
                i32.const 112
                i32.add
                global.set 0
                block  ;; label = @7
                  local.get 25
                  i32.load offset=8
                  local.tee 4
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 4
                  i32.const -1
                  i32.atomic.rmw.add offset=4
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 4
                  local.get 4
                  i32.load
                  i32.load offset=8
                  call_indirect (type 0)
                end
                local.get 19
                i32.load offset=124
                local.tee 4
                if  ;; label = @7
                  local.get 19
                  i32.load offset=120
                  local.tee 15
                  local.get 4
                  i32.const 2
                  i32.shl
                  i32.add
                  local.set 14
                  loop  ;; label = @8
                    i32.const 0
                    local.set 8
                    i32.const 0
                    local.set 16
                    i32.const 0
                    local.set 12
                    i32.const 1
                    local.get 15
                    i32.load
                    local.get 19
                    i32.load offset=76
                    i32.const 20
                    i32.shl
                    i32.or
                    local.get 19
                    i32.load offset=80
                    i32.const 22
                    i32.shl
                    i32.or
                    local.get 19
                    i32.load8_u offset=84
                    i32.const 24
                    i32.shl
                    i32.or
                    local.tee 6
                    local.get 6
                    i32.const 16
                    i32.shr_u
                    i32.xor
                    i32.const -2048144789
                    i32.mul
                    local.tee 4
                    i32.const 16
                    i32.shr_u
                    local.get 4
                    i32.xor
                    local.tee 4
                    local.get 4
                    i32.const 1
                    i32.le_u
                    select
                    local.set 23
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 19
                        i32.load
                        local.tee 20
                        i32.load offset=184
                        local.tee 7
                        i32.const 0
                        i32.le_s
                        br_if 0 (;@10;)
                        local.get 7
                        i32.const 1
                        i32.sub
                        local.get 23
                        i32.and
                        local.set 13
                        local.get 20
                        i32.load offset=188
                        local.set 11
                        loop  ;; label = @11
                          local.get 11
                          local.get 13
                          i32.const 3
                          i32.shl
                          i32.add
                          local.tee 5
                          i32.load
                          local.tee 4
                          i32.eqz
                          br_if 1 (;@10;)
                          local.get 4
                          local.get 23
                          i32.eq
                          if  ;; label = @12
                            local.get 6
                            local.get 5
                            i32.load offset=4
                            local.tee 32
                            i32.load
                            i32.eq
                            br_if 3 (;@9;)
                          end
                          local.get 13
                          local.get 7
                          i32.const 0
                          local.get 13
                          i32.const 0
                          i32.le_s
                          select
                          i32.add
                          i32.const 1
                          i32.sub
                          local.set 13
                          local.get 8
                          i32.const 1
                          i32.add
                          local.tee 8
                          local.get 7
                          i32.ne
                          br_if 0 (;@11;)
                        end
                      end
                      i32.const 0
                      local.get 20
                      i32.load offset=152
                      local.tee 13
                      i32.sub
                      i32.const 7
                      i32.and
                      local.tee 7
                      i32.const 24
                      i32.or
                      local.get 20
                      i32.load offset=156
                      local.get 13
                      i32.sub
                      i32.gt_u
                      if  ;; label = @10
                        local.get 20
                        i32.const 148
                        i32.add
                        i32.const 24
                        i32.const 8
                        call $fn_232
                        i32.const 0
                        local.get 20
                        i32.load offset=152
                        local.tee 13
                        i32.sub
                        i32.const 7
                        i32.and
                        local.set 7
                      end
                      local.get 20
                      local.get 7
                      local.get 13
                      i32.add
                      local.tee 32
                      i32.const 24
                      i32.add
                      i32.store offset=152
                      local.get 32
                      local.get 6
                      i32.store
                      local.get 32
                      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                      v128.store offset=8 align=8
                      local.get 20
                      i32.load offset=184
                      local.tee 7
                      i32.const 3
                      i32.mul
                      local.get 20
                      i32.load offset=180
                      i32.const 2
                      i32.shl
                      i32.le_s
                      if  ;; label = @10
                        i32.const 0
                        local.set 23
                        local.get 20
                        i32.const 0
                        i32.store offset=180
                        local.get 20
                        i32.load offset=184
                        local.set 13
                        local.get 20
                        i32.const 4
                        local.get 7
                        i32.const 1
                        i32.shl
                        local.get 7
                        i32.const 0
                        i32.le_s
                        select
                        local.tee 21
                        i32.store offset=184
                        local.get 20
                        i32.load offset=188
                        local.set 17
                        i32.const -1
                        local.get 21
                        i32.const 3
                        i32.shl
                        local.tee 11
                        i32.const 4
                        i32.or
                        local.get 21
                        i32.const 536870911
                        i32.gt_u
                        select
                        call $allocate_or_abort_207
                        local.tee 4
                        local.get 21
                        i32.store
                        local.get 4
                        i32.const 4
                        i32.add
                        local.set 4
                        block  ;; label = @11
                          local.get 21
                          if  ;; label = @12
                            local.get 4
                            local.set 6
                            local.get 21
                            i32.const 7
                            i32.and
                            local.tee 5
                            if  ;; label = @13
                              loop  ;; label = @14
                                local.get 6
                                i32.const 0
                                i32.store
                                local.get 6
                                i32.const 8
                                i32.add
                                local.set 6
                                local.get 23
                                i32.const 1
                                i32.add
                                local.tee 23
                                local.get 5
                                i32.ne
                                br_if 0 (;@14;)
                              end
                            end
                            local.get 21
                            i32.const 1
                            i32.sub
                            i32.const 536870911
                            i32.and
                            i32.const 7
                            i32.ge_u
                            if  ;; label = @13
                              local.get 4
                              local.get 11
                              i32.add
                              local.set 5
                              loop  ;; label = @14
                                local.get 6
                                i32.const 0
                                i32.store offset=56
                                local.get 6
                                i32.const 0
                                i32.store offset=48
                                local.get 6
                                i32.const 0
                                i32.store offset=40
                                local.get 6
                                i32.const 0
                                i32.store offset=32
                                local.get 6
                                i32.const 0
                                i32.store offset=24
                                local.get 6
                                i32.const 0
                                i32.store offset=16
                                local.get 6
                                i32.const 0
                                i32.store offset=8
                                local.get 6
                                i32.const 0
                                i32.store
                                local.get 6
                                i32.const -64
                                i32.sub
                                local.tee 6
                                local.get 5
                                i32.ne
                                br_if 0 (;@14;)
                              end
                            end
                            local.get 20
                            local.get 4
                            i32.store offset=188
                            local.get 13
                            i32.const 0
                            i32.le_s
                            br_if 1 (;@11;)
                            local.get 21
                            i32.const 0
                            i32.le_s
                            br_if 1 (;@11;)
                            local.get 21
                            i32.const 1
                            i32.sub
                            local.set 11
                            loop  ;; label = @13
                              block  ;; label = @14
                                local.get 17
                                local.get 16
                                i32.const 3
                                i32.shl
                                i32.add
                                local.tee 6
                                i32.load
                                i32.eqz
                                br_if 0 (;@14;)
                                i32.const 1
                                local.get 6
                                i32.load offset=4
                                local.tee 8
                                i32.load
                                local.tee 7
                                i32.const 16
                                i32.shr_u
                                local.get 7
                                i32.xor
                                i32.const -2048144789
                                i32.mul
                                local.tee 6
                                i32.const 16
                                i32.shr_u
                                local.get 6
                                i32.xor
                                local.tee 6
                                local.get 6
                                i32.const 1
                                i32.le_u
                                select
                                local.tee 9
                                local.get 11
                                i32.and
                                local.set 6
                                i32.const 0
                                local.set 23
                                block  ;; label = @15
                                  loop  ;; label = @16
                                    local.get 4
                                    local.get 6
                                    i32.const 3
                                    i32.shl
                                    i32.add
                                    local.tee 18
                                    i32.load
                                    local.tee 5
                                    i32.eqz
                                    br_if 1 (;@15;)
                                    block  ;; label = @17
                                      local.get 5
                                      local.get 9
                                      i32.eq
                                      if  ;; label = @18
                                        local.get 7
                                        local.get 18
                                        i32.load offset=4
                                        i32.load
                                        i32.eq
                                        br_if 1 (;@17;)
                                      end
                                      local.get 6
                                      local.get 21
                                      i32.const 0
                                      local.get 6
                                      i32.const 0
                                      i32.le_s
                                      select
                                      i32.add
                                      i32.const 1
                                      i32.sub
                                      local.set 6
                                      local.get 23
                                      i32.const 1
                                      i32.add
                                      local.tee 23
                                      local.get 21
                                      i32.ne
                                      br_if 1 (;@16;)
                                      br 3 (;@14;)
                                    end
                                  end
                                  local.get 18
                                  local.get 9
                                  i32.store
                                  local.get 18
                                  local.get 8
                                  i32.store offset=4
                                  br 1 (;@14;)
                                end
                                local.get 18
                                local.get 9
                                i32.store
                                local.get 18
                                local.get 8
                                i32.store offset=4
                                local.get 20
                                local.get 12
                                i32.const 1
                                i32.add
                                local.tee 12
                                i32.store offset=180
                              end
                              local.get 16
                              i32.const 1
                              i32.add
                              local.tee 16
                              local.get 13
                              i32.ne
                              br_if 0 (;@13;)
                            end
                            br 1 (;@11;)
                          end
                          local.get 20
                          local.get 4
                          i32.store offset=188
                        end
                        local.get 17
                        if  ;; label = @11
                          block  ;; label = @12
                            local.get 17
                            i32.const 4
                            i32.sub
                            local.tee 18
                            i32.load
                            local.tee 4
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 17
                            local.get 4
                            i32.const 3
                            i32.shl
                            i32.add
                            local.set 6
                            local.get 4
                            i32.const 1
                            i32.sub
                            i32.const 536870911
                            i32.and
                            local.tee 4
                            i32.const 3
                            i32.ge_u
                            if  ;; label = @13
                              local.get 6
                              i32.const 32
                              i32.sub
                              local.set 16
                              local.get 6
                              i32.const 24
                              i32.sub
                              local.set 9
                              local.get 6
                              i32.const 16
                              i32.sub
                              local.set 12
                              local.get 6
                              i32.const 8
                              i32.sub
                              local.set 13
                              local.get 6
                              local.get 4
                              i32.const 1
                              i32.add
                              local.tee 8
                              i32.const 1073741820
                              i32.and
                              local.tee 21
                              i32.const 3
                              i32.shl
                              i32.sub
                              local.set 6
                              i32.const 0
                              local.set 23
                              loop  ;; label = @14
                                local.get 16
                                local.get 23
                                i32.const 3
                                i32.shl
                                local.tee 4
                                i32.sub
                                local.tee 7
                                local.get 9
                                local.get 4
                                i32.sub
                                local.tee 11
                                local.get 12
                                local.get 4
                                i32.sub
                                local.tee 5
                                local.get 13
                                local.get 4
                                i32.sub
                                local.tee 4
                                v128.load32_zero
                                v128.load32_lane 1
                                v128.load32_lane 2
                                v128.load32_lane 3
                                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                                i32x4.ne
                                local.tee 62
                                i32x4.extract_lane 0
                                i32.const 1
                                i32.and
                                if  ;; label = @15
                                  local.get 4
                                  i32.const 0
                                  i32.store
                                end
                                local.get 62
                                i32x4.extract_lane 1
                                i32.const 1
                                i32.and
                                if  ;; label = @15
                                  local.get 5
                                  i32.const 0
                                  i32.store
                                end
                                local.get 62
                                i32x4.extract_lane 2
                                i32.const 1
                                i32.and
                                if  ;; label = @15
                                  local.get 11
                                  i32.const 0
                                  i32.store
                                end
                                local.get 62
                                i32x4.extract_lane 3
                                i32.const 1
                                i32.and
                                if  ;; label = @15
                                  local.get 7
                                  i32.const 0
                                  i32.store
                                end
                                local.get 23
                                i32.const 4
                                i32.add
                                local.tee 23
                                local.get 21
                                i32.ne
                                br_if 0 (;@14;)
                              end
                              local.get 8
                              local.get 21
                              i32.eq
                              br_if 1 (;@12;)
                            end
                            loop  ;; label = @13
                              local.get 6
                              i32.const 8
                              i32.sub
                              local.tee 6
                              i32.load
                              if  ;; label = @14
                                local.get 6
                                i32.const 0
                                i32.store
                              end
                              local.get 6
                              local.get 17
                              i32.ne
                              br_if 0 (;@13;)
                            end
                          end
                          local.get 18
                          call $free
                        end
                        i32.const 1
                        local.get 32
                        i32.load
                        local.tee 6
                        i32.const 16
                        i32.shr_u
                        local.get 6
                        i32.xor
                        i32.const -2048144789
                        i32.mul
                        local.tee 4
                        i32.const 16
                        i32.shr_u
                        local.get 4
                        i32.xor
                        local.tee 4
                        local.get 4
                        i32.const 1
                        i32.le_u
                        select
                        local.set 23
                        local.get 20
                        i32.load offset=184
                        local.set 7
                      end
                      block  ;; label = @10
                        local.get 7
                        i32.const 0
                        i32.le_s
                        br_if 0 (;@10;)
                        local.get 23
                        local.get 7
                        i32.const 1
                        i32.sub
                        i32.and
                        local.set 13
                        local.get 20
                        i32.load offset=188
                        local.set 5
                        i32.const 0
                        local.set 8
                        loop  ;; label = @11
                          local.get 5
                          local.get 13
                          i32.const 3
                          i32.shl
                          i32.add
                          local.tee 11
                          i32.load
                          local.tee 4
                          i32.eqz
                          if  ;; label = @12
                            local.get 11
                            local.get 23
                            i32.store
                            local.get 11
                            local.get 32
                            i32.store offset=4
                            local.get 20
                            local.get 20
                            i32.load offset=180
                            i32.const 1
                            i32.add
                            i32.store offset=180
                            br 2 (;@10;)
                          end
                          block  ;; label = @12
                            local.get 4
                            local.get 23
                            i32.ne
                            br_if 0 (;@12;)
                            local.get 6
                            local.get 11
                            i32.load offset=4
                            i32.load
                            i32.ne
                            br_if 0 (;@12;)
                            local.get 11
                            local.get 23
                            i32.store
                            local.get 11
                            local.get 32
                            i32.store offset=4
                            br 2 (;@10;)
                          end
                          local.get 13
                          local.get 7
                          i32.const 0
                          local.get 13
                          i32.const 0
                          i32.le_s
                          select
                          i32.add
                          i32.const 1
                          i32.sub
                          local.set 13
                          local.get 8
                          i32.const 1
                          i32.add
                          local.tee 8
                          local.get 7
                          i32.ne
                          br_if 0 (;@11;)
                        end
                      end
                      local.get 20
                      local.get 20
                      i32.load offset=172
                      i32.const 24
                      i32.add
                      i32.store offset=172
                      local.get 20
                      i32.load8_u offset=176
                      i32.eqz
                      if  ;; label = @10
                        local.get 20
                        i32.load offset=8
                        local.tee 4
                        local.get 4
                        i32.load offset=24
                        i32.const 24
                        i32.add
                        i32.store offset=24
                      end
                    end
                    local.get 15
                    local.get 32
                    i32.store
                    local.get 15
                    i32.const 4
                    i32.add
                    local.tee 15
                    local.get 14
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                local.get 19
                i32.const 8578
                i32.store offset=108
                local.get 19
                i32.const 8579
                i32.store offset=104
                local.get 24
                i32.load offset=304
                local.tee 4
                if  ;; label = @7
                  local.get 4
                  local.get 4
                  i32.load
                  i32.load offset=12
                  call_indirect (type 0)
                end
                local.get 22
                call $fn_5735
                block  ;; label = @7
                  local.get 25
                  i32.load offset=12
                  local.tee 4
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 4
                  i32.const -1
                  i32.atomic.rmw.add offset=4
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 4
                  local.get 4
                  i32.load
                  i32.load offset=8
                  call_indirect (type 0)
                end
                local.get 25
                i32.const 16
                i32.add
                global.set 0
              end
              block (result i32)  ;; label = @6
                local.get 2
                local.tee 18
                i32.load offset=44
                local.tee 9
                i32.const 192
                i32.and
                local.set 2
                local.get 3
                i32.load offset=8
                i32.const 2
                i32.ne
                if  ;; label = @7
                  local.get 2
                  i32.const 128
                  i32.eq
                  if  ;; label = @8
                    local.get 18
                    i32.const 15
                    i32.const 15
                    i32.const 15
                    i32.const 192
                    local.get 18
                    f32.load offset=40
                    f32.const 0x1p+0 (;=1;)
                    f32.ne
                    select
                    local.get 18
                    f32.load offset=36
                    f32.const 0x0p+0 (;=0;)
                    f32.ne
                    select
                    local.get 18
                    f32.load offset=32
                    f32.const 0x0p+0 (;=0;)
                    f32.ne
                    select
                    local.tee 9
                    i32.store offset=44
                  end
                  i32.const 20
                  i32.const 16
                  local.get 9
                  i32.const 8
                  i32.and
                  select
                  br 1 (;@6;)
                end
                local.get 2
                i32.const 128
                i32.eq
                if  ;; label = @7
                  local.get 18
                  i32.const 15
                  i32.const 15
                  i32.const 15
                  i32.const 192
                  local.get 18
                  f32.load offset=40
                  f32.const 0x1p+0 (;=1;)
                  f32.ne
                  select
                  local.get 18
                  f32.load offset=36
                  f32.const 0x0p+0 (;=0;)
                  f32.ne
                  select
                  local.get 18
                  f32.load offset=32
                  f32.const 0x0p+0 (;=0;)
                  f32.ne
                  select
                  local.tee 9
                  i32.store offset=44
                end
                i32.const 16
                i32.const 12
                local.get 9
                i32.const 8
                i32.and
                select
              end
              local.get 40
              i32.ne
              br_if 3 (;@2;)
              local.get 3
              i32.load offset=204
              local.tee 43
              i32.const 0
              i32.gt_s
              if  ;; label = @6
                local.get 18
                i32.const 72
                i32.add
                local.set 32
                i32.const 0
                local.set 9
                loop  ;; label = @7
                  local.get 37
                  local.get 31
                  i32.sub
                  local.tee 4
                  local.get 43
                  local.get 9
                  i32.sub
                  local.tee 2
                  local.get 2
                  local.get 4
                  i32.gt_s
                  select
                  local.get 9
                  i32.add
                  local.set 12
                  i32.const 0
                  local.set 14
                  global.get 0
                  i32.const 272
                  i32.sub
                  local.tee 48
                  global.set 0
                  local.get 1
                  local.get 1
                  i32.load
                  i32.load offset=96
                  call_indirect (type 1)
                  local.set 38
                  local.get 1
                  local.get 1
                  i32.load
                  i32.load offset=112
                  call_indirect (type 1)
                  local.set 34
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 19
                        i64.load offset=8
                        local.get 38
                        i32.const 20
                        i32.add
                        local.tee 49
                        local.get 19
                        i32.load offset=76
                        i32.const 2
                        i32.shl
                        i32.add
                        i32.load
                        i64.load offset=152
                        i64.ne
                        if  ;; label = @11
                          local.get 19
                          i32.load offset=124
                          local.tee 4
                          i32.eqz
                          br_if 2 (;@9;)
                          local.get 19
                          i32.load offset=120
                          local.set 3
                          local.get 19
                          i32.const 0
                          i32.store offset=52
                          local.get 19
                          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                          v128.store offset=60 align=4
                          local.get 48
                          local.get 19
                          i32.load
                          i32.const 12
                          i32.add
                          call $fn_5757
                          local.set 50
                          i32.const 1
                          local.set 2
                          local.get 34
                          local.get 34
                          i32.load
                          i32.load offset=8
                          call_indirect (type 1)
                          local.set 17
                          block  ;; label = @12
                            local.get 9
                            local.get 12
                            i32.ge_s
                            br_if 0 (;@12;)
                            local.get 19
                            i32.const 16
                            i32.add
                            local.set 20
                            local.get 4
                            local.get 9
                            i32.sub
                            local.tee 2
                            i32.const 0
                            local.get 2
                            local.get 4
                            i32.le_u
                            select
                            local.set 21
                            local.get 12
                            local.get 9
                            i32.sub
                            local.set 16
                            local.get 9
                            local.set 15
                            loop  ;; label = @13
                              local.get 14
                              local.get 21
                              i32.eq
                              br_if 4 (;@9;)
                              block  ;; label = @14
                                local.get 3
                                local.get 15
                                i32.const 2
                                i32.shl
                                i32.add
                                local.tee 44
                                i32.load
                                local.tee 2
                                i64.load offset=8
                                local.tee 58
                                i64.eqz
                                if (result i32)  ;; label = @15
                                  i32.const 0
                                else
                                  local.get 58
                                  i64.const 48
                                  i64.shr_u
                                  i32.wrap_i64
                                  i32.const 255
                                  i32.and
                                  local.tee 4
                                  local.get 38
                                  local.get 2
                                  i32.load
                                  i32.const 18
                                  i32.shr_u
                                  i32.const 12
                                  i32.and
                                  i32.add
                                  i32.load offset=20
                                  local.tee 6
                                  i32.load offset=128
                                  i32.lt_u
                                  local.get 58
                                  i64.const 56
                                  i64.shr_u
                                  i32.wrap_i64
                                  local.tee 2
                                  local.get 6
                                  i32.load offset=284
                                  i32.lt_u
                                  i32.and
                                  local.get 6
                                  local.get 2
                                  i32.const 12
                                  i32.mul
                                  i32.add
                                  i32.load offset=232
                                  local.get 4
                                  i32.const 2
                                  i32.shl
                                  i32.add
                                  i32.load
                                  i64.load offset=40
                                  local.get 58
                                  i64.const 281474976710655
                                  i64.and
                                  i64.eq
                                  i32.and
                                end
                                br_if 0 (;@14;)
                                local.get 50
                                local.get 44
                                i32.load
                                i32.load
                                i32.const 1048575
                                i32.and
                                call $fn_3545
                                local.set 5
                                local.get 44
                                i32.load
                                local.set 30
                                local.get 1
                                local.get 1
                                i32.load
                                i32.load offset=88
                                call_indirect (type 1)
                                local.set 22
                                i32.const 0
                                local.set 2
                                i32.const 0
                                local.set 12
                                i32.const 0
                                local.set 39
                                global.get 0
                                i32.const 1040
                                i32.sub
                                local.tee 26
                                global.set 0
                                block  ;; label = @15
                                  local.get 5
                                  i32.load offset=8
                                  i32.eqz
                                  br_if 0 (;@15;)
                                  i32.const 1
                                  local.set 13
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      block  ;; label = @18
                                        block  ;; label = @19
                                          block  ;; label = @20
                                            local.get 30
                                            i32.load
                                            local.tee 4
                                            i32.const 20
                                            i32.shr_u
                                            i32.const 3
                                            i32.and
                                            local.tee 35
                                            i32.const 1
                                            i32.sub
                                            br_table 1 (;@19;) 0 (;@20;) 3 (;@17;) 2 (;@18;)
                                          end
                                          i32.const 4
                                          local.set 13
                                          br 1 (;@18;)
                                        end
                                        i32.const 2
                                        local.set 13
                                      end
                                      block  ;; label = @18
                                        block  ;; label = @19
                                          local.get 4
                                          i32.const 22
                                          i32.shr_u
                                          i32.const 3
                                          i32.and
                                          local.tee 36
                                          i32.const 1
                                          i32.sub
                                          br_table 0 (;@19;) 1 (;@18;) 4 (;@15;) 1 (;@18;)
                                        end
                                        i32.const 2
                                        local.set 2
                                        i32.const 1
                                        local.set 12
                                      end
                                      local.get 2
                                      local.get 5
                                      i32.load16_u
                                      i32.add
                                      local.tee 23
                                      local.get 36
                                      i32.const 1
                                      i32.shl
                                      local.tee 4
                                      i32.le_u
                                      br_if 1 (;@16;)
                                      local.get 2
                                      local.get 5
                                      i32.load16_u offset=2
                                      i32.add
                                      local.tee 25
                                      local.get 4
                                      i32.le_u
                                      br_if 1 (;@16;)
                                      local.get 26
                                      i64.const 4398046511104
                                      i64.store offset=8
                                      i32.const 0
                                      local.set 2
                                      local.get 25
                                      local.get 13
                                      local.get 23
                                      i32.mul
                                      local.tee 27
                                      i32.mul
                                      local.tee 4
                                      i32.const 1025
                                      i32.ge_u
                                      if  ;; label = @18
                                        local.get 4
                                        i32.const 2
                                        call $fn_313
                                        local.set 2
                                        local.get 26
                                        local.get 4
                                        i32.store offset=12
                                        local.get 26
                                        local.get 2
                                        i32.store offset=8
                                      end
                                      local.get 2
                                      local.get 26
                                      i32.const 16
                                      i32.add
                                      local.tee 24
                                      local.get 2
                                      select
                                      local.set 6
                                      local.get 12
                                      if  ;; label = @18
                                        local.get 4
                                        if  ;; label = @19
                                          local.get 6
                                          i32.const 0
                                          local.get 4
                                          memory.fill
                                        end
                                        local.get 6
                                        local.get 27
                                        i32.add
                                        local.get 13
                                        i32.add
                                        local.set 6
                                      end
                                      local.get 5
                                      i32.load offset=8
                                      local.set 12
                                      local.get 5
                                      i32.load16_u offset=2
                                      local.set 28
                                      local.get 5
                                      i32.load16_u
                                      local.set 8
                                      i32.const 0
                                      local.set 13
                                      i32.const 0
                                      local.set 2
                                      block  ;; label = @18
                                        block  ;; label = @19
                                          block  ;; label = @20
                                            local.get 5
                                            i32.load8_u offset=28
                                            br_table 2 (;@18;) 2 (;@18;) 2 (;@18;) 0 (;@20;) 1 (;@19;) 2 (;@18;) 3 (;@17;)
                                          end
                                          i32.const 2
                                          local.set 2
                                          br 1 (;@18;)
                                        end
                                        i32.const 1
                                        local.set 13
                                        i32.const 1
                                        local.set 2
                                      end
                                      block  ;; label = @18
                                        local.get 2
                                        local.get 35
                                        i32.eq
                                        if  ;; label = @19
                                          local.get 5
                                          call $fn_732
                                          local.set 33
                                          local.get 5
                                          i32.load8_u offset=28
                                          if  ;; label = @20
                                            local.get 27
                                            local.get 33
                                            i32.ne
                                            if  ;; label = @21
                                              local.get 28
                                              i32.eqz
                                              br_if 3 (;@18;)
                                              local.get 35
                                              i32.const 2
                                              i32.shl
                                              i32.const 860608
                                              i32.add
                                              i32.load
                                              local.get 8
                                              i32.mul
                                              local.set 7
                                              local.get 28
                                              i32.const 4
                                              i32.ge_u
                                              if  ;; label = @22
                                                local.get 28
                                                i32.const 65532
                                                i32.and
                                                local.set 2
                                                i32.const 0
                                                local.set 4
                                                loop  ;; label = @23
                                                  local.get 7
                                                  i32.eqz
                                                  local.tee 11
                                                  i32.eqz
                                                  if  ;; label = @24
                                                    local.get 6
                                                    local.get 12
                                                    local.get 7
                                                    memory.copy
                                                  end
                                                  local.get 12
                                                  local.get 33
                                                  i32.add
                                                  local.set 5
                                                  local.get 6
                                                  local.get 27
                                                  i32.add
                                                  local.set 6
                                                  local.get 11
                                                  i32.eqz
                                                  if  ;; label = @24
                                                    local.get 6
                                                    local.get 5
                                                    local.get 7
                                                    memory.copy
                                                  end
                                                  local.get 5
                                                  local.get 33
                                                  i32.add
                                                  local.set 5
                                                  local.get 6
                                                  local.get 27
                                                  i32.add
                                                  local.set 6
                                                  local.get 11
                                                  i32.eqz
                                                  if  ;; label = @24
                                                    local.get 6
                                                    local.get 5
                                                    local.get 7
                                                    memory.copy
                                                  end
                                                  local.get 5
                                                  local.get 33
                                                  i32.add
                                                  local.set 5
                                                  local.get 6
                                                  local.get 27
                                                  i32.add
                                                  local.set 6
                                                  local.get 11
                                                  i32.eqz
                                                  if  ;; label = @24
                                                    local.get 6
                                                    local.get 5
                                                    local.get 7
                                                    memory.copy
                                                  end
                                                  local.get 6
                                                  local.get 27
                                                  i32.add
                                                  local.set 6
                                                  local.get 5
                                                  local.get 33
                                                  i32.add
                                                  local.set 12
                                                  local.get 4
                                                  i32.const 4
                                                  i32.add
                                                  local.tee 4
                                                  local.get 2
                                                  i32.ne
                                                  br_if 0 (;@23;)
                                                end
                                              end
                                              local.get 28
                                              i32.const 3
                                              i32.and
                                              local.tee 4
                                              i32.eqz
                                              br_if 3 (;@18;)
                                              i32.const 0
                                              local.set 2
                                              loop  ;; label = @22
                                                local.get 7
                                                if  ;; label = @23
                                                  local.get 6
                                                  local.get 12
                                                  local.get 7
                                                  memory.copy
                                                end
                                                local.get 6
                                                local.get 27
                                                i32.add
                                                local.set 6
                                                local.get 12
                                                local.get 33
                                                i32.add
                                                local.set 12
                                                local.get 2
                                                i32.const 1
                                                i32.add
                                                local.tee 2
                                                local.get 4
                                                i32.ne
                                                br_if 0 (;@22;)
                                              end
                                              br 3 (;@18;)
                                            end
                                            local.get 27
                                            local.get 28
                                            i32.mul
                                            local.tee 2
                                            i32.eqz
                                            br_if 2 (;@18;)
                                            local.get 6
                                            local.get 12
                                            local.get 2
                                            memory.copy
                                            br 2 (;@18;)
                                          end
                                          block  ;; label = @20
                                            block  ;; label = @21
                                              block  ;; label = @22
                                                local.get 35
                                                br_table 0 (;@22;) 1 (;@21;) 2 (;@20;)
                                              end
                                              local.get 8
                                              i32.eqz
                                              br_if 3 (;@18;)
                                              local.get 28
                                              i32.eqz
                                              br_if 3 (;@18;)
                                              loop  ;; label = @22
                                                local.get 6
                                                local.set 5
                                                local.get 12
                                                local.set 13
                                                local.get 8
                                                local.set 2
                                                loop  ;; label = @23
                                                  local.get 5
                                                  local.get 13
                                                  i32.load8_s
                                                  local.tee 4
                                                  i32.const 7
                                                  i32.shr_u
                                                  i32.store8
                                                  block (result i32)  ;; label = @24
                                                    local.get 2
                                                    i32.const 1
                                                    i32.sub
                                                    local.tee 11
                                                    i32.eqz
                                                    if  ;; label = @25
                                                      local.get 2
                                                      local.set 4
                                                      local.get 11
                                                      local.set 2
                                                      local.get 5
                                                      i32.const 1
                                                      i32.add
                                                      br 1 (;@24;)
                                                    end
                                                    local.get 5
                                                    local.get 4
                                                    i32.const 255
                                                    i32.and
                                                    local.tee 29
                                                    i32.const 25
                                                    i32.shl
                                                    i32.const 31
                                                    i32.shr_s
                                                    i32.store8 offset=1
                                                    local.get 2
                                                    i32.const 2
                                                    i32.sub
                                                    local.tee 7
                                                    i32.eqz
                                                    if  ;; label = @25
                                                      local.get 11
                                                      local.set 4
                                                      local.get 7
                                                      local.set 2
                                                      local.get 5
                                                      i32.const 2
                                                      i32.add
                                                      br 1 (;@24;)
                                                    end
                                                    local.get 5
                                                    local.get 29
                                                    i32.const 26
                                                    i32.shl
                                                    i32.const 31
                                                    i32.shr_s
                                                    i32.store8 offset=2
                                                    local.get 2
                                                    i32.const 3
                                                    i32.sub
                                                    local.tee 11
                                                    i32.eqz
                                                    if  ;; label = @25
                                                      local.get 7
                                                      local.set 4
                                                      local.get 11
                                                      local.set 2
                                                      local.get 5
                                                      i32.const 3
                                                      i32.add
                                                      br 1 (;@24;)
                                                    end
                                                    local.get 5
                                                    local.get 29
                                                    i32.const 27
                                                    i32.shl
                                                    i32.const 31
                                                    i32.shr_s
                                                    i32.store8 offset=3
                                                    local.get 2
                                                    i32.const 4
                                                    i32.sub
                                                    local.tee 7
                                                    i32.eqz
                                                    if  ;; label = @25
                                                      local.get 11
                                                      local.set 4
                                                      local.get 7
                                                      local.set 2
                                                      local.get 5
                                                      i32.const 4
                                                      i32.add
                                                      br 1 (;@24;)
                                                    end
                                                    local.get 5
                                                    local.get 29
                                                    i32.const 28
                                                    i32.shl
                                                    i32.const 31
                                                    i32.shr_s
                                                    i32.store8 offset=4
                                                    local.get 2
                                                    i32.const 5
                                                    i32.sub
                                                    local.tee 11
                                                    i32.eqz
                                                    if  ;; label = @25
                                                      local.get 7
                                                      local.set 4
                                                      local.get 11
                                                      local.set 2
                                                      local.get 5
                                                      i32.const 5
                                                      i32.add
                                                      br 1 (;@24;)
                                                    end
                                                    local.get 5
                                                    local.get 29
                                                    i32.const 29
                                                    i32.shl
                                                    i32.const 31
                                                    i32.shr_s
                                                    i32.store8 offset=5
                                                    local.get 2
                                                    i32.const 6
                                                    i32.sub
                                                    local.tee 7
                                                    i32.eqz
                                                    if  ;; label = @25
                                                      local.get 11
                                                      local.set 4
                                                      local.get 7
                                                      local.set 2
                                                      local.get 5
                                                      i32.const 6
                                                      i32.add
                                                      br 1 (;@24;)
                                                    end
                                                    local.get 5
                                                    local.get 29
                                                    i32.const 30
                                                    i32.shl
                                                    i32.const 31
                                                    i32.shr_s
                                                    i32.store8 offset=6
                                                    local.get 2
                                                    i32.const 7
                                                    i32.sub
                                                    local.tee 11
                                                    i32.eqz
                                                    if  ;; label = @25
                                                      local.get 7
                                                      local.set 4
                                                      local.get 11
                                                      local.set 2
                                                      local.get 5
                                                      i32.const 7
                                                      i32.add
                                                      br 1 (;@24;)
                                                    end
                                                    local.get 5
                                                    i32.const 0
                                                    local.get 4
                                                    i32.const 1
                                                    i32.and
                                                    i32.sub
                                                    i32.store8 offset=7
                                                    local.get 2
                                                    i32.const 8
                                                    i32.sub
                                                    local.set 2
                                                    local.get 11
                                                    local.set 4
                                                    local.get 5
                                                    i32.const 8
                                                    i32.add
                                                  end
                                                  local.set 5
                                                  local.get 13
                                                  i32.const 1
                                                  i32.add
                                                  local.set 13
                                                  local.get 4
                                                  i32.const 1
                                                  i32.gt_s
                                                  br_if 0 (;@23;)
                                                end
                                                local.get 12
                                                local.get 33
                                                i32.add
                                                local.set 12
                                                local.get 6
                                                local.get 27
                                                i32.add
                                                local.set 6
                                                local.get 39
                                                i32.const 1
                                                i32.add
                                                local.tee 39
                                                local.get 28
                                                i32.ne
                                                br_if 0 (;@22;)
                                              end
                                              br 3 (;@18;)
                                            end
                                            local.get 8
                                            i32.eqz
                                            br_if 2 (;@18;)
                                            local.get 28
                                            i32.eqz
                                            br_if 2 (;@18;)
                                            loop  ;; label = @21
                                              local.get 6
                                              local.set 5
                                              local.get 12
                                              local.set 13
                                              local.get 8
                                              local.set 2
                                              loop  ;; label = @22
                                                local.get 5
                                                local.get 13
                                                i32.load8_s
                                                local.tee 4
                                                i32.const 7
                                                i32.shr_u
                                                i32.store16
                                                block (result i32)  ;; label = @23
                                                  local.get 2
                                                  i32.const 1
                                                  i32.sub
                                                  local.tee 11
                                                  i32.eqz
                                                  if  ;; label = @24
                                                    local.get 2
                                                    local.set 4
                                                    local.get 11
                                                    local.set 2
                                                    local.get 5
                                                    i32.const 2
                                                    i32.add
                                                    br 1 (;@23;)
                                                  end
                                                  local.get 5
                                                  local.get 4
                                                  i32.const 255
                                                  i32.and
                                                  local.tee 29
                                                  i32.const 25
                                                  i32.shl
                                                  i32.const 31
                                                  i32.shr_s
                                                  i32.store16 offset=2
                                                  local.get 2
                                                  i32.const 2
                                                  i32.sub
                                                  local.tee 7
                                                  i32.eqz
                                                  if  ;; label = @24
                                                    local.get 11
                                                    local.set 4
                                                    local.get 7
                                                    local.set 2
                                                    local.get 5
                                                    i32.const 4
                                                    i32.add
                                                    br 1 (;@23;)
                                                  end
                                                  local.get 5
                                                  local.get 29
                                                  i32.const 26
                                                  i32.shl
                                                  i32.const 31
                                                  i32.shr_s
                                                  i32.store16 offset=4
                                                  local.get 2
                                                  i32.const 3
                                                  i32.sub
                                                  local.tee 11
                                                  i32.eqz
                                                  if  ;; label = @24
                                                    local.get 7
                                                    local.set 4
                                                    local.get 11
                                                    local.set 2
                                                    local.get 5
                                                    i32.const 6
                                                    i32.add
                                                    br 1 (;@23;)
                                                  end
                                                  local.get 5
                                                  local.get 29
                                                  i32.const 27
                                                  i32.shl
                                                  i32.const 31
                                                  i32.shr_s
                                                  i32.store16 offset=6
                                                  local.get 2
                                                  i32.const 4
                                                  i32.sub
                                                  local.tee 7
                                                  i32.eqz
                                                  if  ;; label = @24
                                                    local.get 11
                                                    local.set 4
                                                    local.get 7
                                                    local.set 2
                                                    local.get 5
                                                    i32.const 8
                                                    i32.add
                                                    br 1 (;@23;)
                                                  end
                                                  local.get 5
                                                  local.get 29
                                                  i32.const 28
                                                  i32.shl
                                                  i32.const 31
                                                  i32.shr_s
                                                  i32.store16 offset=8
                                                  local.get 2
                                                  i32.const 5
                                                  i32.sub
                                                  local.tee 11
                                                  i32.eqz
                                                  if  ;; label = @24
                                                    local.get 7
                                                    local.set 4
                                                    local.get 11
                                                    local.set 2
                                                    local.get 5
                                                    i32.const 10
                                                    i32.add
                                                    br 1 (;@23;)
                                                  end
                                                  local.get 5
                                                  local.get 29
                                                  i32.const 29
                                                  i32.shl
                                                  i32.const 31
                                                  i32.shr_s
                                                  i32.store16 offset=10
                                                  local.get 2
                                                  i32.const 6
                                                  i32.sub
                                                  local.tee 7
                                                  i32.eqz
                                                  if  ;; label = @24
                                                    local.get 11
                                                    local.set 4
                                                    local.get 7
                                                    local.set 2
                                                    local.get 5
                                                    i32.const 12
                                                    i32.add
                                                    br 1 (;@23;)
                                                  end
                                                  local.get 5
                                                  local.get 29
                                                  i32.const 30
                                                  i32.shl
                                                  i32.const 31
                                                  i32.shr_s
                                                  i32.store16 offset=12
                                                  local.get 2
                                                  i32.const 7
                                                  i32.sub
                                                  local.tee 11
                                                  i32.eqz
                                                  if  ;; label = @24
                                                    local.get 7
                                                    local.set 4
                                                    local.get 11
                                                    local.set 2
                                                    local.get 5
                                                    i32.const 14
                                                    i32.add
                                                    br 1 (;@23;)
                                                  end
                                                  local.get 5
                                                  i32.const 0
                                                  local.get 4
                                                  i32.const 1
                                                  i32.and
                                                  i32.sub
                                                  i32.store16 offset=14
                                                  local.get 2
                                                  i32.const 8
                                                  i32.sub
                                                  local.set 2
                                                  local.get 11
                                                  local.set 4
                                                  local.get 5
                                                  i32.const 16
                                                  i32.add
                                                end
                                                local.set 5
                                                local.get 13
                                                i32.const 1
                                                i32.add
                                                local.set 13
                                                local.get 4
                                                i32.const 1
                                                i32.gt_s
                                                br_if 0 (;@22;)
                                              end
                                              local.get 12
                                              local.get 33
                                              i32.add
                                              local.set 12
                                              local.get 6
                                              local.get 27
                                              i32.add
                                              local.set 6
                                              local.get 39
                                              i32.const 1
                                              i32.add
                                              local.tee 39
                                              local.get 28
                                              i32.ne
                                              br_if 0 (;@21;)
                                            end
                                            br 2 (;@18;)
                                          end
                                          local.get 26
                                          i32.const 115
                                          i32.store offset=4
                                          local.get 26
                                          i32.const 43743
                                          i32.store
                                          i32.const 121323
                                          local.get 26
                                          call $fn_231
                                          unreachable
                                        end
                                        local.get 13
                                        i32.const 1
                                        i32.xor
                                        local.get 35
                                        i32.const 2
                                        i32.ne
                                        i32.or
                                        br_if 1 (;@17;)
                                        local.get 28
                                        i32.eqz
                                        br_if 0 (;@18;)
                                        local.get 8
                                        i32.eqz
                                        br_if 0 (;@18;)
                                        i32.const 0
                                        local.set 2
                                        loop  ;; label = @19
                                          i32.const 0
                                          local.set 4
                                          local.get 6
                                          local.set 5
                                          loop  ;; label = @20
                                            local.get 5
                                            i32.const 860560
                                            local.get 12
                                            i32.load16_u align=1
                                            local.tee 11
                                            call $fn_618
                                            i32.const 860560
                                            local.get 11
                                            call $fn_617
                                            i32.const 8
                                            i32.shl
                                            i32.or
                                            i32.const 860560
                                            local.get 11
                                            call $fn_616
                                            i32.const 16
                                            i32.shl
                                            i32.or
                                            i32.const -16777216
                                            i32.or
                                            i32.store align=1
                                            local.get 5
                                            i32.const 4
                                            i32.add
                                            local.set 5
                                            local.get 12
                                            i32.const 2
                                            i32.add
                                            local.set 12
                                            local.get 4
                                            i32.const 1
                                            i32.add
                                            local.tee 4
                                            local.get 8
                                            i32.ne
                                            br_if 0 (;@20;)
                                          end
                                          local.get 6
                                          local.get 27
                                          i32.add
                                          local.set 6
                                          local.get 2
                                          i32.const 1
                                          i32.add
                                          local.tee 2
                                          local.get 28
                                          i32.ne
                                          br_if 0 (;@19;)
                                        end
                                      end
                                      local.get 38
                                      local.get 35
                                      i32.const 2
                                      i32.shl
                                      i32.add
                                      i32.load offset=20
                                      local.get 22
                                      local.get 34
                                      local.get 23
                                      local.get 25
                                      local.get 26
                                      i32.load offset=8
                                      local.tee 2
                                      local.get 24
                                      local.get 2
                                      select
                                      local.get 30
                                      i32.const 8
                                      i32.add
                                      call $fn_3818
                                      local.tee 12
                                      i32.const 1
                                      i32.eq
                                      if  ;; label = @18
                                        local.get 30
                                        local.get 30
                                        i32.load16_u offset=16
                                        local.get 36
                                        i32.add
                                        i32.store16 offset=16
                                        local.get 30
                                        local.get 30
                                        i32.load16_u offset=18
                                        local.get 36
                                        i32.add
                                        i32.store16 offset=18
                                        local.get 30
                                        local.get 30
                                        i32.load16_u offset=20
                                        local.get 36
                                        i32.sub
                                        i32.store16 offset=20
                                        local.get 30
                                        local.get 30
                                        i32.load16_u offset=22
                                        local.get 36
                                        i32.sub
                                        i32.store16 offset=22
                                      end
                                      local.get 26
                                      i32.load offset=8
                                      local.set 2
                                      local.get 26
                                      i32.const 0
                                      i32.store offset=8
                                      local.get 2
                                      i32.eqz
                                      br_if 2 (;@15;)
                                      local.get 2
                                      call $free_if_nonzero_208
                                      br 2 (;@15;)
                                    end
                                    unreachable
                                  end
                                  global.get 0
                                  i32.const 16
                                  i32.sub
                                  local.tee 0
                                  global.set 0
                                  local.get 0
                                  i32.const 224
                                  i32.store offset=4
                                  local.get 0
                                  i32.const 57424
                                  i32.store offset=8
                                  local.get 0
                                  i32.const 43743
                                  i32.store
                                  i32.const 125774
                                  local.get 0
                                  call $fn_231
                                  unreachable
                                end
                                local.get 26
                                i32.const 1040
                                i32.add
                                global.set 0
                                local.get 12
                                i32.const 1
                                i32.eq
                                br_if 0 (;@14;)
                                local.get 12
                                i32.const 0
                                i32.ne
                                local.set 2
                                br 2 (;@12;)
                              end
                              local.get 44
                              i32.load
                              local.set 7
                              local.get 17
                              i64.load
                              i64.const 1
                              i64.add
                              local.set 58
                              global.get 0
                              i32.const 16
                              i32.sub
                              local.tee 8
                              global.set 0
                              i32.const 1
                              local.get 7
                              i32.load16_u offset=14
                              local.tee 2
                              i32.const 255
                              i32.and
                              local.tee 11
                              i32.shl
                              local.tee 5
                              local.get 20
                              local.get 2
                              i32.const 8
                              i32.shr_u
                              local.tee 6
                              i32.const 2
                              i32.shl
                              i32.add
                              local.tee 4
                              i32.load offset=44
                              local.tee 2
                              i32.and
                              i32.eqz
                              if  ;; label = @14
                                local.get 4
                                local.get 2
                                local.get 5
                                i32.or
                                i32.store offset=44
                                local.get 8
                                local.get 11
                                i32.store offset=12
                                local.get 8
                                local.get 6
                                i32.store offset=8
                                local.get 20
                                i32.const 32
                                i32.add
                                local.get 8
                                i32.const 8
                                i32.add
                                call $fn_281
                                block  ;; label = @15
                                  local.get 38
                                  local.get 7
                                  i32.load
                                  i32.const 18
                                  i32.shr_u
                                  i32.const 12
                                  i32.and
                                  i32.add
                                  i32.load offset=20
                                  local.get 7
                                  i32.load16_u offset=14
                                  local.tee 6
                                  i32.const 8
                                  i32.shr_u
                                  i32.const 12
                                  i32.mul
                                  i32.add
                                  local.tee 2
                                  local.tee 11
                                  i32.load offset=236
                                  local.tee 4
                                  local.get 2
                                  i32.load offset=232
                                  local.get 6
                                  i32.const 255
                                  i32.and
                                  i32.const 2
                                  i32.shl
                                  i32.add
                                  i32.load
                                  local.tee 7
                                  i32.eq
                                  br_if 0 (;@15;)
                                  local.get 7
                                  i32.load offset=12
                                  local.tee 5
                                  local.set 2
                                  local.get 7
                                  i32.load offset=8
                                  local.tee 6
                                  if  ;; label = @16
                                    local.get 6
                                    local.get 5
                                    i32.store offset=12
                                    local.get 4
                                    local.set 2
                                  end
                                  block  ;; label = @16
                                    local.get 5
                                    if  ;; label = @17
                                      local.get 5
                                      local.get 6
                                      i32.store offset=8
                                      br 1 (;@16;)
                                    end
                                    local.get 11
                                    local.get 6
                                    i32.store offset=240
                                  end
                                  local.get 7
                                  i64.const 0
                                  i64.store offset=8
                                  local.get 7
                                  local.get 2
                                  i32.store offset=12
                                  local.get 2
                                  if  ;; label = @16
                                    local.get 2
                                    local.get 7
                                    i32.store offset=8
                                  end
                                  local.get 11
                                  local.get 7
                                  i32.store offset=236
                                  local.get 11
                                  i32.load offset=240
                                  br_if 0 (;@15;)
                                  local.get 11
                                  local.get 7
                                  i32.store offset=240
                                end
                                local.get 7
                                local.get 58
                                i64.store offset=24
                              end
                              local.get 8
                              i32.const 16
                              i32.add
                              global.set 0
                              i32.const 1
                              local.set 2
                              local.get 15
                              i32.const 1
                              i32.add
                              local.set 15
                              local.get 14
                              i32.const 1
                              i32.add
                              local.tee 14
                              local.get 16
                              i32.ne
                              br_if 0 (;@13;)
                            end
                            local.get 16
                            local.set 14
                          end
                          block  ;; label = @12
                            local.get 9
                            br_if 0 (;@12;)
                            local.get 2
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 14
                            local.get 19
                            i32.load offset=124
                            i32.ne
                            br_if 0 (;@12;)
                            local.get 19
                            local.get 49
                            local.get 19
                            i32.load offset=76
                            i32.const 2
                            i32.shl
                            i32.add
                            i32.load
                            i64.load offset=152
                            i64.store offset=8
                          end
                          local.get 10
                          local.get 14
                          i32.store offset=48
                          local.get 10
                          local.get 2
                          i32.store8 offset=44
                          local.get 50
                          call $fn_5756
                          br 1 (;@10;)
                        end
                        local.get 34
                        local.get 34
                        i32.load
                        i32.load offset=8
                        call_indirect (type 1)
                        local.set 2
                        local.get 19
                        i32.load offset=52
                        local.tee 7
                        i32.const 0
                        i32.gt_s
                        if  ;; label = @11
                          local.get 2
                          i64.load
                          i64.const 1
                          i64.add
                          local.set 58
                          local.get 49
                          local.get 19
                          i32.load offset=76
                          i32.const 2
                          i32.shl
                          i32.add
                          i32.load
                          local.tee 8
                          i32.const 236
                          i32.add
                          local.set 11
                          local.get 8
                          i32.const 232
                          i32.add
                          local.set 5
                          loop  ;; label = @12
                            local.get 14
                            local.get 19
                            i32.load offset=52
                            i32.ge_s
                            br_if 3 (;@9;)
                            local.get 19
                            i32.load offset=48
                            local.get 14
                            i32.const 3
                            i32.shl
                            i32.add
                            local.tee 6
                            i32.load
                            local.tee 2
                            local.get 8
                            i32.load offset=284
                            i32.lt_u
                            if  ;; label = @13
                              block  ;; label = @14
                                local.get 11
                                local.get 2
                                i32.const 12
                                i32.mul
                                local.tee 4
                                i32.add
                                local.tee 16
                                i32.load
                                local.tee 2
                                local.get 4
                                local.get 5
                                i32.add
                                i32.load
                                local.get 6
                                i32.load offset=4
                                i32.const 2
                                i32.shl
                                i32.add
                                i32.load
                                local.tee 15
                                i32.eq
                                br_if 0 (;@14;)
                                local.get 15
                                i32.load offset=12
                                local.tee 13
                                local.set 4
                                local.get 15
                                i32.load offset=8
                                local.tee 6
                                if  ;; label = @15
                                  local.get 6
                                  local.get 13
                                  i32.store offset=12
                                  local.get 2
                                  local.set 4
                                end
                                block  ;; label = @15
                                  local.get 13
                                  if  ;; label = @16
                                    local.get 13
                                    local.get 6
                                    i32.store offset=8
                                    br 1 (;@15;)
                                  end
                                  local.get 16
                                  local.get 6
                                  i32.store offset=4
                                end
                                local.get 15
                                i64.const 0
                                i64.store offset=8
                                local.get 15
                                local.get 4
                                i32.store offset=12
                                local.get 4
                                if  ;; label = @15
                                  local.get 4
                                  local.get 15
                                  i32.store offset=8
                                end
                                local.get 16
                                local.get 15
                                i32.store
                                local.get 16
                                i32.load offset=4
                                br_if 0 (;@14;)
                                local.get 16
                                local.get 15
                                i32.store offset=4
                              end
                              local.get 15
                              local.get 58
                              i64.store offset=24
                            end
                            local.get 14
                            i32.const 1
                            i32.add
                            local.tee 14
                            local.get 7
                            i32.ne
                            br_if 0 (;@12;)
                          end
                        end
                        local.get 10
                        i32.const 1
                        i32.store8 offset=44
                        local.get 10
                        local.get 12
                        local.get 9
                        i32.sub
                        i32.store offset=48
                      end
                      local.get 48
                      i32.const 272
                      i32.add
                      global.set 0
                      br 1 (;@8;)
                    end
                    unreachable
                  end
                  block  ;; label = @8
                    local.get 10
                    i32.load8_u offset=44
                    i32.const 1
                    i32.eq
                    if  ;; label = @9
                      local.get 18
                      i32.load
                      local.tee 2
                      i32.load offset=204
                      local.tee 6
                      i32.eqz
                      br_if 8 (;@1;)
                      local.get 10
                      i32.load offset=48
                      local.set 17
                      local.get 2
                      i32.load offset=200
                      local.set 4
                      local.get 10
                      local.get 18
                      i64.load offset=40 align=4
                      i64.store offset=160
                      local.get 10
                      local.get 18
                      v128.load offset=24 align=4
                      v128.store offset=144 align=8
                      local.get 10
                      local.get 18
                      v128.load offset=8 align=4
                      v128.store offset=128 align=8
                      local.get 10
                      i32.const 128
                      i32.add
                      local.tee 5
                      local.get 18
                      f32.load offset=48
                      local.get 18
                      f32.load offset=52
                      call $fn_867
                      drop
                      local.get 18
                      i32.load
                      local.set 2
                      local.get 10
                      local.get 6
                      i32.store offset=236
                      local.get 10
                      local.get 4
                      i32.store offset=232
                      local.get 10
                      local.get 10
                      i64.load offset=232 align=4
                      i64.store offset=16
                      local.get 10
                      local.get 18
                      v128.load offset=56 align=4
                      v128.store align=8
                      local.get 47
                      local.get 31
                      local.get 51
                      i32.mul
                      i32.add
                      local.set 16
                      global.get 0
                      i32.const 320
                      i32.sub
                      local.tee 3
                      global.set 0
                      local.get 32
                      call $fn_449
                      local.set 22
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                block  ;; label = @15
                                  local.get 2
                                  i32.const 8
                                  i32.add
                                  local.tee 6
                                  i32.load8_u offset=4
                                  i32.const 1
                                  i32.ne
                                  br_if 0 (;@15;)
                                  local.get 3
                                  i32.const 280
                                  i32.add
                                  local.get 6
                                  i32.const 8
                                  i32.add
                                  local.get 5
                                  call $fn_2799
                                  local.get 3
                                  i32.load8_u offset=280
                                  i32.const 1
                                  i32.ne
                                  br_if 0 (;@15;)
                                  local.get 10
                                  i32.load offset=20
                                  local.set 4
                                  local.get 6
                                  i32.load
                                  local.set 2
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      local.get 10
                                      i64.load32_s offset=8
                                      local.get 10
                                      i32.load
                                      local.tee 21
                                      i64.extend_i32_s
                                      i64.sub
                                      local.tee 59
                                      i64.const 0
                                      i64.le_s
                                      br_if 0 (;@17;)
                                      local.get 10
                                      i64.load32_s offset=12
                                      local.get 10
                                      i64.load32_s offset=4
                                      i64.sub
                                      local.tee 58
                                      i64.const 0
                                      i64.le_s
                                      br_if 0 (;@17;)
                                      local.get 58
                                      local.get 59
                                      i64.or
                                      i64.const 2147483648
                                      i64.lt_u
                                      br_if 1 (;@16;)
                                    end
                                    local.get 2
                                    i32.const 2
                                    i32.ne
                                    if  ;; label = @17
                                      local.get 4
                                      local.get 9
                                      i32.lt_u
                                      br_if 4 (;@13;)
                                      local.get 17
                                      local.get 4
                                      local.get 9
                                      i32.sub
                                      i32.gt_u
                                      br_if 5 (;@12;)
                                      local.get 6
                                      i32.load offset=68
                                      local.tee 2
                                      local.get 9
                                      i32.lt_u
                                      br_if 4 (;@13;)
                                      local.get 17
                                      local.get 2
                                      local.get 9
                                      i32.sub
                                      i32.gt_u
                                      br_if 5 (;@12;)
                                      local.get 17
                                      i32.eqz
                                      br_if 3 (;@14;)
                                      local.get 6
                                      i32.load offset=64
                                      local.get 9
                                      i32.const 3
                                      i32.shl
                                      i32.add
                                      local.set 6
                                      local.get 10
                                      i32.load offset=16
                                      local.get 9
                                      i32.const 2
                                      i32.shl
                                      i32.add
                                      local.set 4
                                      i32.const 0
                                      local.set 14
                                      local.get 3
                                      f32.load offset=288
                                      local.set 57
                                      local.get 3
                                      f32.load offset=284
                                      local.set 54
                                      loop  ;; label = @18
                                        local.get 4
                                        local.get 14
                                        i32.const 2
                                        i32.shl
                                        i32.add
                                        i32.load
                                        i64.load offset=16
                                        local.set 58
                                        local.get 6
                                        local.get 14
                                        i32.const 3
                                        i32.shl
                                        i32.add
                                        local.tee 2
                                        f32.load
                                        local.set 53
                                        local.get 2
                                        f32.load offset=4
                                        local.set 52
                                        local.get 16
                                        local.get 14
                                        i32.const 6
                                        i32.shl
                                        i32.add
                                        local.tee 8
                                        local.get 22
                                        i32.store offset=56
                                        local.get 8
                                        local.get 22
                                        i32.store offset=40
                                        local.get 8
                                        local.get 57
                                        local.get 52
                                        f32.add
                                        local.tee 56
                                        f32.store offset=36
                                        local.get 8
                                        local.get 22
                                        i32.store offset=24
                                        local.get 8
                                        local.get 54
                                        local.get 53
                                        f32.add
                                        local.tee 52
                                        f32.store offset=16
                                        local.get 8
                                        local.get 22
                                        i32.store offset=8
                                        local.get 8
                                        local.get 56
                                        f32.store offset=4
                                        local.get 8
                                        local.get 52
                                        f32.store
                                        local.get 8
                                        local.get 58
                                        i32.wrap_i64
                                        local.tee 7
                                        i32.store16 offset=28
                                        local.get 8
                                        local.get 7
                                        i32.store16 offset=12
                                        local.get 8
                                        local.get 58
                                        i64.const 48
                                        i64.shr_u
                                        i32.wrap_i64
                                        local.tee 11
                                        i32.store16 offset=62
                                        local.get 8
                                        local.get 58
                                        i64.const 32
                                        i64.shr_u
                                        i32.wrap_i64
                                        local.tee 5
                                        i32.store16 offset=60
                                        local.get 8
                                        local.get 58
                                        i64.const 16
                                        i64.shr_u
                                        i32.wrap_i64
                                        local.tee 2
                                        i32.store16 offset=46
                                        local.get 8
                                        local.get 5
                                        i32.store16 offset=44
                                        local.get 8
                                        local.get 11
                                        i32.store16 offset=30
                                        local.get 8
                                        local.get 2
                                        i32.store16 offset=14
                                        local.get 8
                                        local.get 56
                                        local.get 11
                                        local.get 2
                                        i32.const 65535
                                        i32.and
                                        i32.sub
                                        f32.convert_i32_s
                                        f32.add
                                        local.tee 53
                                        f32.store offset=52
                                        local.get 8
                                        local.get 52
                                        local.get 5
                                        i32.const 65535
                                        i32.and
                                        local.get 7
                                        i32.const 65535
                                        i32.and
                                        i32.sub
                                        f32.convert_i32_s
                                        f32.add
                                        local.tee 52
                                        f32.store offset=48
                                        local.get 8
                                        local.get 52
                                        f32.store offset=32
                                        local.get 8
                                        local.get 53
                                        f32.store offset=20
                                        local.get 14
                                        i32.const 1
                                        i32.add
                                        local.tee 14
                                        local.get 17
                                        i32.ne
                                        br_if 0 (;@18;)
                                      end
                                      br 3 (;@14;)
                                    end
                                    local.get 4
                                    local.get 9
                                    i32.lt_u
                                    br_if 3 (;@13;)
                                    local.get 17
                                    local.get 4
                                    local.get 9
                                    i32.sub
                                    i32.gt_u
                                    br_if 4 (;@12;)
                                    local.get 6
                                    i32.load offset=68
                                    local.tee 2
                                    local.get 9
                                    i32.lt_u
                                    br_if 3 (;@13;)
                                    local.get 17
                                    local.get 2
                                    local.get 9
                                    i32.sub
                                    i32.gt_u
                                    br_if 4 (;@12;)
                                    local.get 17
                                    i32.eqz
                                    br_if 2 (;@14;)
                                    local.get 6
                                    i32.load offset=64
                                    local.get 9
                                    i32.const 3
                                    i32.shl
                                    i32.add
                                    local.set 12
                                    local.get 10
                                    i32.load offset=16
                                    local.get 9
                                    i32.const 2
                                    i32.shl
                                    i32.add
                                    local.set 13
                                    i32.const 0
                                    local.set 14
                                    local.get 3
                                    f32.load offset=288
                                    local.set 57
                                    local.get 3
                                    f32.load offset=284
                                    local.set 54
                                    loop  ;; label = @17
                                      local.get 13
                                      local.get 14
                                      i32.const 2
                                      i32.shl
                                      i32.add
                                      i32.load
                                      i64.load offset=16
                                      local.set 58
                                      local.get 12
                                      local.get 14
                                      i32.const 3
                                      i32.shl
                                      i32.add
                                      local.tee 2
                                      f32.load
                                      local.set 52
                                      local.get 16
                                      local.get 14
                                      i32.const 48
                                      i32.mul
                                      i32.add
                                      local.tee 15
                                      local.get 57
                                      local.get 2
                                      f32.load offset=4
                                      f32.add
                                      local.tee 53
                                      f32.store offset=28
                                      local.get 15
                                      local.get 54
                                      local.get 52
                                      f32.add
                                      local.tee 52
                                      f32.store offset=12
                                      local.get 15
                                      local.get 53
                                      f32.store offset=4
                                      local.get 15
                                      local.get 52
                                      f32.store
                                      local.get 15
                                      local.get 58
                                      i64.const 48
                                      i64.shr_u
                                      i32.wrap_i64
                                      local.tee 8
                                      i32.const 16
                                      i32.shl
                                      local.tee 7
                                      local.get 58
                                      i64.const 32
                                      i64.shr_u
                                      i32.wrap_i64
                                      local.tee 11
                                      i32.const 65535
                                      i32.and
                                      local.tee 2
                                      i32.or
                                      i32.store offset=44
                                      local.get 15
                                      local.get 2
                                      local.get 58
                                      i64.const 16
                                      i64.shr_u
                                      i32.wrap_i64
                                      local.tee 5
                                      i32.const 16
                                      i32.shl
                                      local.tee 6
                                      i32.or
                                      i32.store offset=32
                                      local.get 15
                                      local.get 7
                                      local.get 58
                                      i32.wrap_i64
                                      local.tee 4
                                      i32.const 65535
                                      i32.and
                                      local.tee 2
                                      i32.or
                                      i32.store offset=20
                                      local.get 15
                                      local.get 2
                                      local.get 6
                                      i32.or
                                      i32.store offset=8
                                      local.get 15
                                      local.get 53
                                      local.get 8
                                      local.get 5
                                      i32.sub
                                      i32.const 65535
                                      i32.and
                                      f32.convert_i32_u
                                      f32.add
                                      local.tee 53
                                      f32.store offset=40
                                      local.get 15
                                      local.get 52
                                      local.get 11
                                      local.get 4
                                      i32.sub
                                      i32.const 65535
                                      i32.and
                                      f32.convert_i32_u
                                      f32.add
                                      local.tee 52
                                      f32.store offset=36
                                      local.get 15
                                      local.get 52
                                      f32.store offset=24
                                      local.get 15
                                      local.get 53
                                      f32.store offset=16
                                      local.get 14
                                      i32.const 1
                                      i32.add
                                      local.tee 14
                                      local.get 17
                                      i32.ne
                                      br_if 0 (;@17;)
                                    end
                                    br 2 (;@14;)
                                  end
                                  local.get 2
                                  i32.const 2
                                  i32.ne
                                  if  ;; label = @16
                                    local.get 4
                                    local.get 9
                                    i32.lt_u
                                    br_if 3 (;@13;)
                                    local.get 17
                                    local.get 4
                                    local.get 9
                                    i32.sub
                                    i32.gt_u
                                    br_if 4 (;@12;)
                                    local.get 6
                                    i32.load offset=68
                                    local.tee 2
                                    local.get 9
                                    i32.lt_u
                                    br_if 3 (;@13;)
                                    local.get 17
                                    local.get 2
                                    local.get 9
                                    i32.sub
                                    i32.gt_u
                                    br_if 4 (;@12;)
                                    local.get 17
                                    i32.eqz
                                    br_if 2 (;@14;)
                                    local.get 6
                                    i32.load offset=64
                                    local.get 9
                                    i32.const 3
                                    i32.shl
                                    i32.add
                                    local.set 7
                                    local.get 10
                                    i32.load offset=16
                                    local.get 9
                                    i32.const 2
                                    i32.shl
                                    i32.add
                                    local.set 11
                                    local.get 3
                                    f32.load offset=288
                                    local.set 57
                                    local.get 3
                                    f32.load offset=284
                                    local.set 54
                                    i32.const 0
                                    local.set 15
                                    loop  ;; label = @17
                                      local.get 11
                                      local.get 15
                                      i32.const 2
                                      i32.shl
                                      i32.add
                                      i32.load
                                      i64.load offset=16
                                      local.set 58
                                      local.get 7
                                      local.get 15
                                      i32.const 3
                                      i32.shl
                                      i32.add
                                      local.tee 2
                                      f32.load
                                      local.set 52
                                      local.get 3
                                      local.get 57
                                      local.get 2
                                      f32.load offset=4
                                      f32.add
                                      local.tee 53
                                      i32.trunc_sat_f32_s
                                      local.tee 5
                                      i32.store offset=196
                                      local.get 3
                                      local.get 54
                                      local.get 52
                                      f32.add
                                      local.tee 52
                                      i32.trunc_sat_f32_s
                                      local.tee 6
                                      i32.store offset=192
                                      local.get 3
                                      local.get 53
                                      local.get 58
                                      i64.const 48
                                      i64.shr_u
                                      i32.wrap_i64
                                      local.tee 13
                                      local.get 58
                                      i64.const 16
                                      i64.shr_u
                                      i32.wrap_i64
                                      local.tee 24
                                      i32.sub
                                      i32.const 65535
                                      i32.and
                                      f32.convert_i32_u
                                      f32.add
                                      i32.trunc_sat_f32_s
                                      local.tee 4
                                      i32.store offset=204
                                      local.get 3
                                      local.get 52
                                      local.get 58
                                      i64.const 32
                                      i64.shr_u
                                      i32.wrap_i64
                                      local.tee 12
                                      local.get 58
                                      i32.wrap_i64
                                      local.tee 14
                                      i32.sub
                                      i32.const 65535
                                      i32.and
                                      f32.convert_i32_u
                                      f32.add
                                      i32.trunc_sat_f32_s
                                      local.tee 2
                                      i32.store offset=200
                                      local.get 16
                                      local.get 15
                                      i32.const 6
                                      i32.shl
                                      i32.add
                                      local.set 8
                                      block (result f32)  ;; label = @18
                                        block  ;; label = @19
                                          block  ;; label = @20
                                            local.get 6
                                            local.get 21
                                            i32.lt_s
                                            br_if 0 (;@20;)
                                            local.get 10
                                            i32.load offset=4
                                            local.get 5
                                            i32.gt_s
                                            br_if 0 (;@20;)
                                            local.get 10
                                            i32.load offset=8
                                            local.get 2
                                            i32.lt_s
                                            br_if 0 (;@20;)
                                            local.get 10
                                            i32.load offset=12
                                            local.get 4
                                            i32.ge_s
                                            br_if 1 (;@19;)
                                          end
                                          local.get 3
                                          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                                          v128.store offset=232 align=8
                                          local.get 3
                                          i32.const 232
                                          i32.add
                                          local.get 3
                                          i32.const 192
                                          i32.add
                                          local.get 10
                                          call $fn_248
                                          i32.eqz
                                          if  ;; label = @20
                                            i32.const 0
                                            local.set 13
                                            f32.const 0x0p+0 (;=0;)
                                            local.set 55
                                            f32.const 0x0p+0 (;=0;)
                                            local.set 56
                                            f32.const 0x0p+0 (;=0;)
                                            local.set 53
                                            i32.const 0
                                            local.set 12
                                            i32.const 0
                                            local.set 24
                                            i32.const 0
                                            local.set 14
                                            local.get 10
                                            i32.load
                                            local.set 21
                                            f32.const 0x0p+0 (;=0;)
                                            br 2 (;@18;)
                                          end
                                          local.get 3
                                          i32.load offset=244
                                          local.tee 5
                                          local.get 3
                                          i32.load offset=204
                                          i32.sub
                                          local.get 13
                                          i32.add
                                          local.set 13
                                          local.get 3
                                          i32.load offset=240
                                          local.tee 6
                                          local.get 3
                                          i32.load offset=200
                                          i32.sub
                                          local.get 12
                                          i32.add
                                          local.set 12
                                          local.get 3
                                          i32.load offset=236
                                          local.tee 4
                                          local.get 3
                                          i32.load offset=196
                                          i32.sub
                                          local.get 24
                                          i32.add
                                          local.set 24
                                          local.get 3
                                          i32.load offset=232
                                          local.tee 2
                                          local.get 3
                                          i32.load offset=192
                                          i32.sub
                                          local.get 14
                                          i32.add
                                          local.set 14
                                          local.get 5
                                          f32.convert_i32_s
                                          local.set 53
                                          local.get 6
                                          f32.convert_i32_s
                                          local.set 56
                                          local.get 4
                                          f32.convert_i32_s
                                          local.set 55
                                          local.get 10
                                          i32.load
                                          local.set 21
                                          local.get 2
                                          f32.convert_i32_s
                                          br 1 (;@18;)
                                        end
                                        local.get 4
                                        f32.convert_i32_s
                                        local.set 53
                                        local.get 2
                                        f32.convert_i32_s
                                        local.set 56
                                        local.get 5
                                        f32.convert_i32_s
                                        local.set 55
                                        local.get 6
                                        f32.convert_i32_s
                                      end
                                      local.set 52
                                      local.get 8
                                      local.get 13
                                      i32.store16 offset=62
                                      local.get 8
                                      local.get 12
                                      i32.store16 offset=60
                                      local.get 8
                                      local.get 22
                                      i32.store offset=56
                                      local.get 8
                                      local.get 53
                                      f32.store offset=52
                                      local.get 8
                                      local.get 56
                                      f32.store offset=48
                                      local.get 8
                                      local.get 24
                                      i32.store16 offset=46
                                      local.get 8
                                      local.get 12
                                      i32.store16 offset=44
                                      local.get 8
                                      local.get 22
                                      i32.store offset=40
                                      local.get 8
                                      local.get 55
                                      f32.store offset=36
                                      local.get 8
                                      local.get 56
                                      f32.store offset=32
                                      local.get 8
                                      local.get 13
                                      i32.store16 offset=30
                                      local.get 8
                                      local.get 14
                                      i32.store16 offset=28
                                      local.get 8
                                      local.get 22
                                      i32.store offset=24
                                      local.get 8
                                      local.get 53
                                      f32.store offset=20
                                      local.get 8
                                      local.get 52
                                      f32.store offset=16
                                      local.get 8
                                      local.get 24
                                      i32.store16 offset=14
                                      local.get 8
                                      local.get 14
                                      i32.store16 offset=12
                                      local.get 8
                                      local.get 22
                                      i32.store offset=8
                                      local.get 8
                                      local.get 55
                                      f32.store offset=4
                                      local.get 8
                                      local.get 52
                                      f32.store
                                      local.get 15
                                      i32.const 1
                                      i32.add
                                      local.tee 15
                                      local.get 17
                                      i32.ne
                                      br_if 0 (;@17;)
                                    end
                                    br 2 (;@14;)
                                  end
                                  local.get 4
                                  local.get 9
                                  i32.lt_u
                                  br_if 2 (;@13;)
                                  local.get 17
                                  local.get 4
                                  local.get 9
                                  i32.sub
                                  i32.gt_u
                                  br_if 3 (;@12;)
                                  local.get 6
                                  i32.load offset=68
                                  local.tee 2
                                  local.get 9
                                  i32.lt_u
                                  br_if 2 (;@13;)
                                  local.get 17
                                  local.get 2
                                  local.get 9
                                  i32.sub
                                  i32.gt_u
                                  br_if 3 (;@12;)
                                  local.get 17
                                  i32.eqz
                                  br_if 1 (;@14;)
                                  local.get 6
                                  i32.load offset=64
                                  local.get 9
                                  i32.const 3
                                  i32.shl
                                  i32.add
                                  local.set 8
                                  local.get 10
                                  i32.load offset=16
                                  local.get 9
                                  i32.const 2
                                  i32.shl
                                  i32.add
                                  local.set 7
                                  local.get 3
                                  f32.load offset=288
                                  local.set 57
                                  local.get 3
                                  f32.load offset=284
                                  local.set 54
                                  i32.const 0
                                  local.set 5
                                  loop  ;; label = @16
                                    local.get 7
                                    local.get 5
                                    i32.const 2
                                    i32.shl
                                    i32.add
                                    i32.load
                                    i64.load offset=16
                                    local.set 58
                                    local.get 8
                                    local.get 5
                                    i32.const 3
                                    i32.shl
                                    i32.add
                                    local.tee 2
                                    f32.load
                                    local.set 52
                                    local.get 3
                                    local.get 57
                                    local.get 2
                                    f32.load offset=4
                                    f32.add
                                    local.tee 53
                                    i32.trunc_sat_f32_s
                                    local.tee 11
                                    i32.store offset=196
                                    local.get 3
                                    local.get 54
                                    local.get 52
                                    f32.add
                                    local.tee 52
                                    i32.trunc_sat_f32_s
                                    local.tee 6
                                    i32.store offset=192
                                    local.get 3
                                    local.get 53
                                    local.get 58
                                    i64.const 48
                                    i64.shr_u
                                    i32.wrap_i64
                                    local.tee 15
                                    local.get 58
                                    i64.const 16
                                    i64.shr_u
                                    i32.wrap_i64
                                    local.tee 13
                                    i32.sub
                                    i32.const 65535
                                    i32.and
                                    f32.convert_i32_u
                                    f32.add
                                    i32.trunc_sat_f32_s
                                    local.tee 4
                                    i32.store offset=204
                                    local.get 3
                                    local.get 52
                                    local.get 58
                                    i64.const 32
                                    i64.shr_u
                                    i32.wrap_i64
                                    local.tee 24
                                    local.get 58
                                    i32.wrap_i64
                                    local.tee 12
                                    i32.sub
                                    i32.const 65535
                                    i32.and
                                    f32.convert_i32_u
                                    f32.add
                                    i32.trunc_sat_f32_s
                                    local.tee 2
                                    i32.store offset=200
                                    local.get 16
                                    local.get 5
                                    i32.const 48
                                    i32.mul
                                    i32.add
                                    local.set 14
                                    block (result f32)  ;; label = @17
                                      block  ;; label = @18
                                        block  ;; label = @19
                                          local.get 6
                                          local.get 21
                                          i32.lt_s
                                          br_if 0 (;@19;)
                                          local.get 10
                                          i32.load offset=4
                                          local.get 11
                                          i32.gt_s
                                          br_if 0 (;@19;)
                                          local.get 10
                                          i32.load offset=8
                                          local.get 2
                                          i32.lt_s
                                          br_if 0 (;@19;)
                                          local.get 10
                                          i32.load offset=12
                                          local.get 4
                                          i32.ge_s
                                          br_if 1 (;@18;)
                                        end
                                        local.get 3
                                        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                                        v128.store offset=232 align=8
                                        local.get 3
                                        i32.const 232
                                        i32.add
                                        local.get 3
                                        i32.const 192
                                        i32.add
                                        local.get 10
                                        call $fn_248
                                        i32.eqz
                                        if  ;; label = @19
                                          i32.const 0
                                          local.set 15
                                          f32.const 0x0p+0 (;=0;)
                                          local.set 55
                                          f32.const 0x0p+0 (;=0;)
                                          local.set 56
                                          f32.const 0x0p+0 (;=0;)
                                          local.set 53
                                          i32.const 0
                                          local.set 24
                                          i32.const 0
                                          local.set 13
                                          i32.const 0
                                          local.set 12
                                          local.get 10
                                          i32.load
                                          local.set 21
                                          f32.const 0x0p+0 (;=0;)
                                          br 2 (;@17;)
                                        end
                                        local.get 3
                                        i32.load offset=244
                                        local.tee 11
                                        local.get 3
                                        i32.load offset=204
                                        i32.sub
                                        local.get 15
                                        i32.add
                                        local.set 15
                                        local.get 3
                                        i32.load offset=240
                                        local.tee 6
                                        local.get 3
                                        i32.load offset=200
                                        i32.sub
                                        local.get 24
                                        i32.add
                                        local.set 24
                                        local.get 3
                                        i32.load offset=236
                                        local.tee 4
                                        local.get 3
                                        i32.load offset=196
                                        i32.sub
                                        local.get 13
                                        i32.add
                                        local.set 13
                                        local.get 3
                                        i32.load offset=232
                                        local.tee 2
                                        local.get 3
                                        i32.load offset=192
                                        i32.sub
                                        local.get 12
                                        i32.add
                                        local.set 12
                                        local.get 11
                                        f32.convert_i32_s
                                        local.set 53
                                        local.get 6
                                        f32.convert_i32_s
                                        local.set 56
                                        local.get 4
                                        f32.convert_i32_s
                                        local.set 55
                                        local.get 10
                                        i32.load
                                        local.set 21
                                        local.get 2
                                        f32.convert_i32_s
                                        br 1 (;@17;)
                                      end
                                      local.get 4
                                      f32.convert_i32_s
                                      local.set 53
                                      local.get 2
                                      f32.convert_i32_s
                                      local.set 56
                                      local.get 11
                                      f32.convert_i32_s
                                      local.set 55
                                      local.get 6
                                      f32.convert_i32_s
                                    end
                                    local.set 52
                                    local.get 14
                                    local.get 53
                                    f32.store offset=40
                                    local.get 14
                                    local.get 56
                                    f32.store offset=36
                                    local.get 14
                                    local.get 55
                                    f32.store offset=28
                                    local.get 14
                                    local.get 56
                                    f32.store offset=24
                                    local.get 14
                                    local.get 53
                                    f32.store offset=16
                                    local.get 14
                                    local.get 52
                                    f32.store offset=12
                                    local.get 14
                                    local.get 55
                                    f32.store offset=4
                                    local.get 14
                                    local.get 52
                                    f32.store
                                    local.get 14
                                    local.get 15
                                    i32.const 16
                                    i32.shl
                                    local.tee 6
                                    local.get 24
                                    i32.const 65535
                                    i32.and
                                    local.tee 2
                                    i32.or
                                    i32.store offset=44
                                    local.get 14
                                    local.get 2
                                    local.get 13
                                    i32.const 16
                                    i32.shl
                                    local.tee 4
                                    i32.or
                                    i32.store offset=32
                                    local.get 14
                                    local.get 6
                                    local.get 12
                                    i32.const 65535
                                    i32.and
                                    local.tee 2
                                    i32.or
                                    i32.store offset=20
                                    local.get 14
                                    local.get 2
                                    local.get 4
                                    i32.or
                                    i32.store offset=8
                                    local.get 5
                                    i32.const 1
                                    i32.add
                                    local.tee 5
                                    local.get 17
                                    i32.ne
                                    br_if 0 (;@16;)
                                  end
                                  br 1 (;@14;)
                                end
                                local.get 3
                                i32.const 192
                                i32.add
                                local.get 6
                                local.get 5
                                call $fn_3804
                                local.get 5
                                i32.load offset=36
                                local.tee 12
                                i32.const 192
                                i32.and
                                i32.const 128
                                i32.eq
                                if  ;; label = @15
                                  local.get 5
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
                                  local.tee 12
                                  i32.store offset=36
                                end
                                local.get 10
                                i32.load offset=20
                                local.set 4
                                local.get 6
                                i32.load
                                local.set 2
                                local.get 12
                                i32.const 8
                                i32.and
                                i32.eqz
                                if  ;; label = @15
                                  local.get 2
                                  i32.const 2
                                  i32.eq
                                  if  ;; label = @16
                                    local.get 4
                                    local.get 9
                                    i32.lt_u
                                    br_if 3 (;@13;)
                                    local.get 17
                                    local.get 4
                                    local.get 9
                                    i32.sub
                                    i32.gt_u
                                    br_if 5 (;@11;)
                                    local.get 6
                                    i32.load offset=68
                                    local.tee 2
                                    local.get 9
                                    i32.lt_u
                                    br_if 3 (;@13;)
                                    local.get 17
                                    local.get 2
                                    local.get 9
                                    i32.sub
                                    i32.gt_u
                                    br_if 5 (;@11;)
                                    local.get 17
                                    i32.eqz
                                    br_if 2 (;@14;)
                                    local.get 6
                                    i32.load offset=64
                                    local.get 9
                                    i32.const 3
                                    i32.shl
                                    i32.add
                                    local.set 13
                                    local.get 10
                                    i32.load offset=16
                                    local.get 9
                                    i32.const 2
                                    i32.shl
                                    i32.add
                                    local.set 8
                                    i32.const 0
                                    local.set 5
                                    loop  ;; label = @17
                                      local.get 8
                                      local.get 5
                                      i32.const 2
                                      i32.shl
                                      i32.add
                                      local.tee 7
                                      i32.load
                                      local.tee 2
                                      i32.load16_u offset=22
                                      local.get 2
                                      i32.load16_u offset=18
                                      i32.sub
                                      local.set 11
                                      local.get 13
                                      local.get 5
                                      i32.const 3
                                      i32.shl
                                      i32.add
                                      local.tee 6
                                      f32.load offset=4
                                      local.set 54
                                      local.get 2
                                      i32.load16_u offset=16
                                      local.set 4
                                      local.get 2
                                      i32.load16_u offset=20
                                      local.set 2
                                      local.get 6
                                      f32.load
                                      local.set 52
                                      local.get 3
                                      i32.load offset=228
                                      local.tee 14
                                      i32.const 192
                                      i32.and
                                      i32.const 128
                                      i32.eq
                                      if  ;; label = @18
                                        local.get 3
                                        i32.const 15
                                        i32.const 15
                                        i32.const 15
                                        i32.const 192
                                        local.get 3
                                        f32.load offset=224
                                        f32.const 0x1p+0 (;=1;)
                                        f32.ne
                                        select
                                        local.get 3
                                        f32.load offset=220
                                        f32.const 0x0p+0 (;=0;)
                                        f32.ne
                                        select
                                        local.get 3
                                        f32.load offset=216
                                        f32.const 0x0p+0 (;=0;)
                                        f32.ne
                                        select
                                        local.tee 14
                                        i32.store offset=228
                                      end
                                      local.get 54
                                      i32.reinterpret_f32
                                      i64.extend_i32_u
                                      i64.const 32
                                      i64.shl
                                      local.set 60
                                      local.get 52
                                      i32.reinterpret_f32
                                      i64.extend_i32_u
                                      local.set 59
                                      block  ;; label = @18
                                        local.get 14
                                        i32.const 8
                                        i32.and
                                        if  ;; label = @19
                                          local.get 3
                                          local.get 59
                                          local.get 60
                                          i64.or
                                          local.tee 58
                                          i64.store offset=24
                                          local.get 3
                                          local.get 58
                                          i64.store offset=232
                                          local.get 3
                                          i32.const 280
                                          i32.add
                                          local.get 3
                                          i32.const 192
                                          i32.add
                                          local.get 3
                                          i32.const 24
                                          i32.add
                                          call $fn_377
                                          local.get 3
                                          i32.load offset=228
                                          local.set 14
                                          br 1 (;@18;)
                                        end
                                        local.get 3
                                        local.get 3
                                        f32.load offset=200
                                        local.get 52
                                        local.get 3
                                        f32.load offset=192
                                        f32.mul
                                        local.get 54
                                        local.get 3
                                        f32.load offset=196
                                        f32.mul
                                        f32.add
                                        f32.add
                                        f32.store offset=280
                                        local.get 3
                                        local.get 3
                                        f32.load offset=212
                                        local.get 52
                                        local.get 3
                                        f32.load offset=204
                                        f32.mul
                                        local.get 54
                                        local.get 3
                                        f32.load offset=208
                                        f32.mul
                                        f32.add
                                        f32.add
                                        f32.store offset=284
                                      end
                                      local.get 14
                                      i32.const 192
                                      i32.and
                                      i32.const 128
                                      i32.eq
                                      if  ;; label = @18
                                        local.get 3
                                        i32.const 15
                                        i32.const 15
                                        i32.const 15
                                        i32.const 192
                                        local.get 3
                                        f32.load offset=224
                                        f32.const 0x1p+0 (;=1;)
                                        f32.ne
                                        select
                                        local.get 3
                                        f32.load offset=220
                                        f32.const 0x0p+0 (;=0;)
                                        f32.ne
                                        select
                                        local.get 3
                                        f32.load offset=216
                                        f32.const 0x0p+0 (;=0;)
                                        f32.ne
                                        select
                                        local.tee 14
                                        i32.store offset=228
                                      end
                                      local.get 54
                                      local.get 11
                                      f32.convert_i32_s
                                      f32.add
                                      local.tee 53
                                      i32.reinterpret_f32
                                      i64.extend_i32_u
                                      i64.const 32
                                      i64.shl
                                      local.set 61
                                      block  ;; label = @18
                                        local.get 14
                                        i32.const 8
                                        i32.and
                                        if  ;; label = @19
                                          local.get 3
                                          local.get 59
                                          local.get 61
                                          i64.or
                                          local.tee 58
                                          i64.store offset=16
                                          local.get 3
                                          local.get 58
                                          i64.store offset=232
                                          local.get 3
                                          i32.const 264
                                          i32.add
                                          local.get 3
                                          i32.const 192
                                          i32.add
                                          local.get 3
                                          i32.const 16
                                          i32.add
                                          call $fn_377
                                          local.get 3
                                          i32.load offset=228
                                          local.set 14
                                          br 1 (;@18;)
                                        end
                                        local.get 3
                                        local.get 3
                                        f32.load offset=200
                                        local.get 52
                                        local.get 3
                                        f32.load offset=192
                                        f32.mul
                                        local.get 53
                                        local.get 3
                                        f32.load offset=196
                                        f32.mul
                                        f32.add
                                        f32.add
                                        f32.store offset=264
                                        local.get 3
                                        local.get 3
                                        f32.load offset=212
                                        local.get 52
                                        local.get 3
                                        f32.load offset=204
                                        f32.mul
                                        local.get 53
                                        local.get 3
                                        f32.load offset=208
                                        f32.mul
                                        f32.add
                                        f32.add
                                        f32.store offset=268
                                      end
                                      local.get 14
                                      i32.const 192
                                      i32.and
                                      i32.const 128
                                      i32.eq
                                      if  ;; label = @18
                                        local.get 3
                                        i32.const 15
                                        i32.const 15
                                        i32.const 15
                                        i32.const 192
                                        local.get 3
                                        f32.load offset=224
                                        f32.const 0x1p+0 (;=1;)
                                        f32.ne
                                        select
                                        local.get 3
                                        f32.load offset=220
                                        f32.const 0x0p+0 (;=0;)
                                        f32.ne
                                        select
                                        local.get 3
                                        f32.load offset=216
                                        f32.const 0x0p+0 (;=0;)
                                        f32.ne
                                        select
                                        local.tee 14
                                        i32.store offset=228
                                      end
                                      local.get 52
                                      local.get 2
                                      local.get 4
                                      i32.sub
                                      f32.convert_i32_s
                                      f32.add
                                      local.tee 52
                                      i32.reinterpret_f32
                                      i64.extend_i32_u
                                      local.set 59
                                      block  ;; label = @18
                                        local.get 14
                                        i32.const 8
                                        i32.and
                                        if  ;; label = @19
                                          local.get 3
                                          local.get 59
                                          local.get 60
                                          i64.or
                                          local.tee 58
                                          i64.store offset=8
                                          local.get 3
                                          local.get 58
                                          i64.store offset=232
                                          local.get 3
                                          i32.const 248
                                          i32.add
                                          local.get 3
                                          i32.const 192
                                          i32.add
                                          local.get 3
                                          i32.const 8
                                          i32.add
                                          call $fn_377
                                          local.get 3
                                          i32.load offset=228
                                          local.set 14
                                          br 1 (;@18;)
                                        end
                                        local.get 3
                                        local.get 3
                                        f32.load offset=200
                                        local.get 52
                                        local.get 3
                                        f32.load offset=192
                                        f32.mul
                                        local.get 54
                                        local.get 3
                                        f32.load offset=196
                                        f32.mul
                                        f32.add
                                        f32.add
                                        f32.store offset=248
                                        local.get 3
                                        local.get 3
                                        f32.load offset=212
                                        local.get 52
                                        local.get 3
                                        f32.load offset=204
                                        f32.mul
                                        local.get 54
                                        local.get 3
                                        f32.load offset=208
                                        f32.mul
                                        f32.add
                                        f32.add
                                        f32.store offset=252
                                      end
                                      local.get 14
                                      i32.const 192
                                      i32.and
                                      i32.const 128
                                      i32.eq
                                      if  ;; label = @18
                                        local.get 3
                                        i32.const 15
                                        i32.const 15
                                        i32.const 15
                                        i32.const 192
                                        local.get 3
                                        f32.load offset=224
                                        f32.const 0x1p+0 (;=1;)
                                        f32.ne
                                        select
                                        local.get 3
                                        f32.load offset=220
                                        f32.const 0x0p+0 (;=0;)
                                        f32.ne
                                        select
                                        local.get 3
                                        f32.load offset=216
                                        f32.const 0x0p+0 (;=0;)
                                        f32.ne
                                        select
                                        local.tee 14
                                        i32.store offset=228
                                      end
                                      local.get 16
                                      local.get 5
                                      i32.const 48
                                      i32.mul
                                      i32.add
                                      local.set 6
                                      block  ;; label = @18
                                        local.get 14
                                        i32.const 8
                                        i32.and
                                        if  ;; label = @19
                                          local.get 3
                                          local.get 59
                                          local.get 61
                                          i64.or
                                          local.tee 58
                                          i64.store
                                          local.get 3
                                          local.get 58
                                          i64.store offset=232
                                          local.get 3
                                          i32.const 312
                                          i32.add
                                          local.get 3
                                          i32.const 192
                                          i32.add
                                          local.get 3
                                          call $fn_377
                                          br 1 (;@18;)
                                        end
                                        local.get 3
                                        local.get 3
                                        f32.load offset=200
                                        local.get 52
                                        local.get 3
                                        f32.load offset=192
                                        f32.mul
                                        local.get 53
                                        local.get 3
                                        f32.load offset=196
                                        f32.mul
                                        f32.add
                                        f32.add
                                        f32.store offset=312
                                        local.get 3
                                        local.get 3
                                        f32.load offset=212
                                        local.get 52
                                        local.get 3
                                        f32.load offset=204
                                        f32.mul
                                        local.get 53
                                        local.get 3
                                        f32.load offset=208
                                        f32.mul
                                        f32.add
                                        f32.add
                                        f32.store offset=316
                                      end
                                      local.get 7
                                      i32.load
                                      i64.load offset=16
                                      local.set 58
                                      local.get 6
                                      local.get 3
                                      i64.load offset=280
                                      i64.store align=4
                                      local.get 6
                                      local.get 58
                                      i32.wrap_i64
                                      local.tee 4
                                      i32.store offset=8
                                      local.get 6
                                      local.get 3
                                      i64.load offset=264
                                      i64.store offset=12 align=4
                                      local.get 6
                                      local.get 58
                                      i64.const 32
                                      i64.shr_u
                                      i32.wrap_i64
                                      local.tee 2
                                      i32.const -65536
                                      i32.and
                                      local.get 4
                                      i32.const 65535
                                      i32.and
                                      i32.or
                                      i32.store offset=20
                                      local.get 3
                                      i64.load offset=248
                                      local.set 58
                                      local.get 6
                                      local.get 2
                                      i32.const 65535
                                      i32.and
                                      local.get 4
                                      i32.const -65536
                                      i32.and
                                      i32.or
                                      i32.store offset=32
                                      local.get 6
                                      local.get 58
                                      i64.store offset=24 align=4
                                      local.get 3
                                      i64.load offset=312
                                      local.set 58
                                      local.get 6
                                      local.get 2
                                      i32.store offset=44
                                      local.get 6
                                      local.get 58
                                      i64.store offset=36 align=4
                                      local.get 5
                                      i32.const 1
                                      i32.add
                                      local.tee 5
                                      local.get 17
                                      i32.ne
                                      br_if 0 (;@17;)
                                    end
                                    br 2 (;@14;)
                                  end
                                  local.get 4
                                  local.get 9
                                  i32.lt_u
                                  br_if 2 (;@13;)
                                  local.get 17
                                  local.get 4
                                  local.get 9
                                  i32.sub
                                  i32.gt_u
                                  br_if 4 (;@11;)
                                  local.get 6
                                  i32.load offset=68
                                  local.tee 2
                                  local.get 9
                                  i32.lt_u
                                  br_if 2 (;@13;)
                                  local.get 17
                                  local.get 2
                                  local.get 9
                                  i32.sub
                                  i32.gt_u
                                  br_if 4 (;@11;)
                                  local.get 17
                                  i32.eqz
                                  br_if 1 (;@14;)
                                  local.get 6
                                  i32.load offset=64
                                  local.get 9
                                  i32.const 3
                                  i32.shl
                                  i32.add
                                  local.set 8
                                  local.get 10
                                  i32.load offset=16
                                  local.get 9
                                  i32.const 2
                                  i32.shl
                                  i32.add
                                  local.set 7
                                  i32.const 0
                                  local.set 15
                                  loop  ;; label = @16
                                    local.get 7
                                    local.get 15
                                    i32.const 2
                                    i32.shl
                                    i32.add
                                    local.tee 11
                                    i32.load
                                    local.tee 2
                                    i32.load16_u offset=22
                                    local.get 2
                                    i32.load16_u offset=18
                                    i32.sub
                                    local.set 5
                                    local.get 8
                                    local.get 15
                                    i32.const 3
                                    i32.shl
                                    i32.add
                                    local.tee 6
                                    f32.load offset=4
                                    local.set 54
                                    local.get 2
                                    i32.load16_u offset=16
                                    local.set 4
                                    local.get 2
                                    i32.load16_u offset=20
                                    local.set 2
                                    local.get 6
                                    f32.load
                                    local.set 52
                                    local.get 3
                                    i32.load offset=228
                                    local.tee 14
                                    i32.const 192
                                    i32.and
                                    i32.const 128
                                    i32.eq
                                    if  ;; label = @17
                                      local.get 3
                                      i32.const 15
                                      i32.const 15
                                      i32.const 15
                                      i32.const 192
                                      local.get 3
                                      f32.load offset=224
                                      f32.const 0x1p+0 (;=1;)
                                      f32.ne
                                      select
                                      local.get 3
                                      f32.load offset=220
                                      f32.const 0x0p+0 (;=0;)
                                      f32.ne
                                      select
                                      local.get 3
                                      f32.load offset=216
                                      f32.const 0x0p+0 (;=0;)
                                      f32.ne
                                      select
                                      local.tee 14
                                      i32.store offset=228
                                    end
                                    local.get 54
                                    i32.reinterpret_f32
                                    i64.extend_i32_u
                                    i64.const 32
                                    i64.shl
                                    local.set 60
                                    local.get 52
                                    i32.reinterpret_f32
                                    i64.extend_i32_u
                                    local.set 59
                                    block  ;; label = @17
                                      local.get 14
                                      i32.const 8
                                      i32.and
                                      if  ;; label = @18
                                        local.get 3
                                        local.get 59
                                        local.get 60
                                        i64.or
                                        local.tee 58
                                        i64.store offset=56
                                        local.get 3
                                        local.get 58
                                        i64.store offset=232
                                        local.get 3
                                        i32.const 280
                                        i32.add
                                        local.get 3
                                        i32.const 192
                                        i32.add
                                        local.get 3
                                        i32.const 56
                                        i32.add
                                        call $fn_377
                                        local.get 3
                                        i32.load offset=228
                                        local.set 14
                                        br 1 (;@17;)
                                      end
                                      local.get 3
                                      local.get 3
                                      f32.load offset=200
                                      local.get 52
                                      local.get 3
                                      f32.load offset=192
                                      f32.mul
                                      local.get 54
                                      local.get 3
                                      f32.load offset=196
                                      f32.mul
                                      f32.add
                                      f32.add
                                      f32.store offset=280
                                      local.get 3
                                      local.get 3
                                      f32.load offset=212
                                      local.get 52
                                      local.get 3
                                      f32.load offset=204
                                      f32.mul
                                      local.get 54
                                      local.get 3
                                      f32.load offset=208
                                      f32.mul
                                      f32.add
                                      f32.add
                                      f32.store offset=284
                                    end
                                    local.get 14
                                    i32.const 192
                                    i32.and
                                    i32.const 128
                                    i32.eq
                                    if  ;; label = @17
                                      local.get 3
                                      i32.const 15
                                      i32.const 15
                                      i32.const 15
                                      i32.const 192
                                      local.get 3
                                      f32.load offset=224
                                      f32.const 0x1p+0 (;=1;)
                                      f32.ne
                                      select
                                      local.get 3
                                      f32.load offset=220
                                      f32.const 0x0p+0 (;=0;)
                                      f32.ne
                                      select
                                      local.get 3
                                      f32.load offset=216
                                      f32.const 0x0p+0 (;=0;)
                                      f32.ne
                                      select
                                      local.tee 14
                                      i32.store offset=228
                                    end
                                    local.get 54
                                    local.get 5
                                    f32.convert_i32_s
                                    f32.add
                                    local.tee 53
                                    i32.reinterpret_f32
                                    i64.extend_i32_u
                                    i64.const 32
                                    i64.shl
                                    local.set 61
                                    block  ;; label = @17
                                      local.get 14
                                      i32.const 8
                                      i32.and
                                      if  ;; label = @18
                                        local.get 3
                                        local.get 59
                                        local.get 61
                                        i64.or
                                        local.tee 58
                                        i64.store offset=48
                                        local.get 3
                                        local.get 58
                                        i64.store offset=232
                                        local.get 3
                                        i32.const 264
                                        i32.add
                                        local.get 3
                                        i32.const 192
                                        i32.add
                                        local.get 3
                                        i32.const 48
                                        i32.add
                                        call $fn_377
                                        local.get 3
                                        i32.load offset=228
                                        local.set 14
                                        br 1 (;@17;)
                                      end
                                      local.get 3
                                      local.get 3
                                      f32.load offset=200
                                      local.get 52
                                      local.get 3
                                      f32.load offset=192
                                      f32.mul
                                      local.get 53
                                      local.get 3
                                      f32.load offset=196
                                      f32.mul
                                      f32.add
                                      f32.add
                                      f32.store offset=264
                                      local.get 3
                                      local.get 3
                                      f32.load offset=212
                                      local.get 52
                                      local.get 3
                                      f32.load offset=204
                                      f32.mul
                                      local.get 53
                                      local.get 3
                                      f32.load offset=208
                                      f32.mul
                                      f32.add
                                      f32.add
                                      f32.store offset=268
                                    end
                                    local.get 14
                                    i32.const 192
                                    i32.and
                                    i32.const 128
                                    i32.eq
                                    if  ;; label = @17
                                      local.get 3
                                      i32.const 15
                                      i32.const 15
                                      i32.const 15
                                      i32.const 192
                                      local.get 3
                                      f32.load offset=224
                                      f32.const 0x1p+0 (;=1;)
                                      f32.ne
                                      select
                                      local.get 3
                                      f32.load offset=220
                                      f32.const 0x0p+0 (;=0;)
                                      f32.ne
                                      select
                                      local.get 3
                                      f32.load offset=216
                                      f32.const 0x0p+0 (;=0;)
                                      f32.ne
                                      select
                                      local.tee 14
                                      i32.store offset=228
                                    end
                                    local.get 52
                                    local.get 2
                                    local.get 4
                                    i32.sub
                                    f32.convert_i32_s
                                    f32.add
                                    local.tee 52
                                    i32.reinterpret_f32
                                    i64.extend_i32_u
                                    local.set 59
                                    block  ;; label = @17
                                      local.get 14
                                      i32.const 8
                                      i32.and
                                      if  ;; label = @18
                                        local.get 3
                                        local.get 59
                                        local.get 60
                                        i64.or
                                        local.tee 58
                                        i64.store offset=40
                                        local.get 3
                                        local.get 58
                                        i64.store offset=232
                                        local.get 3
                                        i32.const 248
                                        i32.add
                                        local.get 3
                                        i32.const 192
                                        i32.add
                                        local.get 3
                                        i32.const 40
                                        i32.add
                                        call $fn_377
                                        local.get 3
                                        i32.load offset=228
                                        local.set 14
                                        br 1 (;@17;)
                                      end
                                      local.get 3
                                      local.get 3
                                      f32.load offset=200
                                      local.get 52
                                      local.get 3
                                      f32.load offset=192
                                      f32.mul
                                      local.get 54
                                      local.get 3
                                      f32.load offset=196
                                      f32.mul
                                      f32.add
                                      f32.add
                                      f32.store offset=248
                                      local.get 3
                                      local.get 3
                                      f32.load offset=212
                                      local.get 52
                                      local.get 3
                                      f32.load offset=204
                                      f32.mul
                                      local.get 54
                                      local.get 3
                                      f32.load offset=208
                                      f32.mul
                                      f32.add
                                      f32.add
                                      f32.store offset=252
                                    end
                                    local.get 14
                                    i32.const 192
                                    i32.and
                                    i32.const 128
                                    i32.eq
                                    if  ;; label = @17
                                      local.get 3
                                      i32.const 15
                                      i32.const 15
                                      i32.const 15
                                      i32.const 192
                                      local.get 3
                                      f32.load offset=224
                                      f32.const 0x1p+0 (;=1;)
                                      f32.ne
                                      select
                                      local.get 3
                                      f32.load offset=220
                                      f32.const 0x0p+0 (;=0;)
                                      f32.ne
                                      select
                                      local.get 3
                                      f32.load offset=216
                                      f32.const 0x0p+0 (;=0;)
                                      f32.ne
                                      select
                                      local.tee 14
                                      i32.store offset=228
                                    end
                                    local.get 16
                                    local.get 15
                                    i32.const 6
                                    i32.shl
                                    i32.add
                                    local.set 5
                                    block  ;; label = @17
                                      local.get 14
                                      i32.const 8
                                      i32.and
                                      if  ;; label = @18
                                        local.get 3
                                        local.get 59
                                        local.get 61
                                        i64.or
                                        local.tee 58
                                        i64.store offset=32
                                        local.get 3
                                        local.get 58
                                        i64.store offset=232
                                        local.get 3
                                        i32.const 312
                                        i32.add
                                        local.get 3
                                        i32.const 192
                                        i32.add
                                        local.get 3
                                        i32.const 32
                                        i32.add
                                        call $fn_377
                                        br 1 (;@17;)
                                      end
                                      local.get 3
                                      local.get 3
                                      f32.load offset=200
                                      local.get 52
                                      local.get 3
                                      f32.load offset=192
                                      f32.mul
                                      local.get 53
                                      local.get 3
                                      f32.load offset=196
                                      f32.mul
                                      f32.add
                                      f32.add
                                      f32.store offset=312
                                      local.get 3
                                      local.get 3
                                      f32.load offset=212
                                      local.get 52
                                      local.get 3
                                      f32.load offset=204
                                      f32.mul
                                      local.get 53
                                      local.get 3
                                      f32.load offset=208
                                      f32.mul
                                      f32.add
                                      f32.add
                                      f32.store offset=316
                                    end
                                    local.get 11
                                    i32.load
                                    i64.load offset=16
                                    local.set 59
                                    local.get 3
                                    i64.load offset=280
                                    local.set 58
                                    local.get 5
                                    local.get 22
                                    i32.store offset=8
                                    local.get 5
                                    local.get 58
                                    i64.store align=4
                                    local.get 5
                                    local.get 59
                                    i32.wrap_i64
                                    local.tee 6
                                    i32.store16 offset=12
                                    local.get 5
                                    local.get 59
                                    i64.const 16
                                    i64.shr_u
                                    i32.wrap_i64
                                    local.tee 2
                                    i32.store16 offset=14
                                    local.get 3
                                    i64.load offset=264
                                    local.set 58
                                    local.get 5
                                    local.get 59
                                    i64.const 48
                                    i64.shr_u
                                    i32.wrap_i64
                                    local.tee 4
                                    i32.store16 offset=30
                                    local.get 5
                                    local.get 6
                                    i32.store16 offset=28
                                    local.get 5
                                    local.get 22
                                    i32.store offset=24
                                    local.get 5
                                    local.get 58
                                    i64.store offset=16 align=4
                                    local.get 3
                                    i64.load offset=248
                                    local.set 58
                                    local.get 5
                                    local.get 2
                                    i32.store16 offset=46
                                    local.get 5
                                    local.get 59
                                    i64.const 32
                                    i64.shr_u
                                    i32.wrap_i64
                                    local.tee 2
                                    i32.store16 offset=44
                                    local.get 5
                                    local.get 22
                                    i32.store offset=40
                                    local.get 5
                                    local.get 58
                                    i64.store offset=32 align=4
                                    local.get 3
                                    i64.load offset=312
                                    local.set 58
                                    local.get 5
                                    local.get 4
                                    i32.store16 offset=62
                                    local.get 5
                                    local.get 2
                                    i32.store16 offset=60
                                    local.get 5
                                    local.get 22
                                    i32.store offset=56
                                    local.get 5
                                    local.get 58
                                    i64.store offset=48 align=4
                                    local.get 15
                                    i32.const 1
                                    i32.add
                                    local.tee 15
                                    local.get 17
                                    i32.ne
                                    br_if 0 (;@16;)
                                  end
                                  br 1 (;@14;)
                                end
                                local.get 2
                                i32.const 2
                                i32.eq
                                if  ;; label = @15
                                  local.get 4
                                  local.get 9
                                  i32.lt_u
                                  br_if 2 (;@13;)
                                  local.get 17
                                  local.get 4
                                  local.get 9
                                  i32.sub
                                  i32.gt_u
                                  br_if 4 (;@11;)
                                  local.get 6
                                  i32.load offset=68
                                  local.tee 2
                                  local.get 9
                                  i32.lt_u
                                  br_if 2 (;@13;)
                                  local.get 17
                                  local.get 2
                                  local.get 9
                                  i32.sub
                                  i32.gt_u
                                  br_if 4 (;@11;)
                                  local.get 17
                                  i32.eqz
                                  br_if 1 (;@14;)
                                  local.get 6
                                  i32.load offset=64
                                  local.get 9
                                  i32.const 3
                                  i32.shl
                                  i32.add
                                  local.set 13
                                  local.get 10
                                  i32.load offset=16
                                  local.get 9
                                  i32.const 2
                                  i32.shl
                                  i32.add
                                  local.set 8
                                  i32.const 0
                                  local.set 14
                                  loop  ;; label = @16
                                    local.get 8
                                    local.get 14
                                    i32.const 2
                                    i32.shl
                                    i32.add
                                    local.tee 7
                                    i32.load
                                    local.tee 2
                                    i32.load16_u offset=16
                                    local.set 11
                                    local.get 2
                                    i32.load16_u offset=20
                                    local.set 5
                                    local.get 2
                                    i32.load16_u offset=18
                                    local.set 6
                                    local.get 2
                                    i32.load16_u offset=22
                                    local.set 4
                                    local.get 13
                                    local.get 14
                                    i32.const 3
                                    i32.shl
                                    i32.add
                                    local.tee 2
                                    f32.load
                                    local.set 54
                                    local.get 2
                                    f32.load offset=4
                                    local.set 52
                                    local.get 3
                                    i32.const 1
                                    i32.store offset=284
                                    local.get 3
                                    i32.const 1
                                    i32.store offset=268
                                    local.get 3
                                    local.get 52
                                    f32.store offset=252
                                    local.get 3
                                    local.get 54
                                    f32.store offset=248
                                    local.get 3
                                    local.get 3
                                    i32.const 232
                                    i32.add
                                    i32.store offset=280
                                    local.get 3
                                    local.get 3
                                    i64.load offset=280 align=4
                                    i64.store offset=120
                                    local.get 3
                                    local.get 3
                                    i32.const 248
                                    i32.add
                                    local.tee 2
                                    i32.store offset=264
                                    local.get 3
                                    local.get 3
                                    i64.load offset=264 align=4
                                    i64.store offset=112
                                    local.get 3
                                    i32.const 192
                                    i32.add
                                    local.tee 12
                                    local.get 3
                                    i32.const 120
                                    i32.add
                                    local.get 3
                                    i32.const 112
                                    i32.add
                                    call $fn_1042
                                    local.get 3
                                    i32.const 1
                                    i32.store offset=268
                                    local.get 3
                                    i32.const 1
                                    i32.store offset=252
                                    local.get 3
                                    local.get 52
                                    local.get 4
                                    local.get 6
                                    i32.sub
                                    f32.convert_i32_s
                                    f32.add
                                    local.tee 53
                                    f32.store offset=316
                                    local.get 3
                                    local.get 54
                                    f32.store offset=312
                                    local.get 3
                                    local.get 3
                                    i32.const 280
                                    i32.add
                                    i32.store offset=264
                                    local.get 3
                                    local.get 3
                                    i64.load offset=264 align=4
                                    i64.store offset=104
                                    local.get 3
                                    local.get 3
                                    i32.const 312
                                    i32.add
                                    i32.store offset=248
                                    local.get 3
                                    local.get 3
                                    i64.load offset=248 align=4
                                    i64.store offset=96
                                    local.get 12
                                    local.get 3
                                    i32.const 104
                                    i32.add
                                    local.get 3
                                    i32.const 96
                                    i32.add
                                    call $fn_1042
                                    local.get 3
                                    i32.const 1
                                    i32.store offset=252
                                    local.get 3
                                    i32.const 1
                                    i32.store offset=316
                                    local.get 3
                                    local.get 52
                                    f32.store offset=308
                                    local.get 3
                                    local.get 54
                                    local.get 5
                                    local.get 11
                                    i32.sub
                                    f32.convert_i32_s
                                    f32.add
                                    local.tee 52
                                    f32.store offset=304
                                    local.get 3
                                    local.get 3
                                    i32.const 264
                                    i32.add
                                    i32.store offset=248
                                    local.get 3
                                    local.get 3
                                    i64.load offset=248 align=4
                                    i64.store offset=88
                                    local.get 3
                                    local.get 3
                                    i32.const 304
                                    i32.add
                                    i32.store offset=312
                                    local.get 3
                                    local.get 3
                                    i64.load offset=312 align=4
                                    i64.store offset=80
                                    local.get 12
                                    local.get 3
                                    i32.const 88
                                    i32.add
                                    local.get 3
                                    i32.const 80
                                    i32.add
                                    call $fn_1042
                                    local.get 3
                                    i32.const 1
                                    i32.store offset=316
                                    local.get 3
                                    i32.const 1
                                    i32.store offset=308
                                    local.get 3
                                    local.get 53
                                    f32.store offset=300
                                    local.get 3
                                    local.get 52
                                    f32.store offset=296
                                    local.get 3
                                    local.get 2
                                    i32.store offset=312
                                    local.get 3
                                    local.get 3
                                    i64.load offset=312 align=4
                                    i64.store offset=72
                                    local.get 3
                                    local.get 3
                                    i32.const 296
                                    i32.add
                                    i32.store offset=304
                                    local.get 3
                                    local.get 3
                                    i64.load offset=304 align=4
                                    i64.store offset=64
                                    local.get 12
                                    local.get 3
                                    i32.const 72
                                    i32.add
                                    local.get 3
                                    i32.const -64
                                    i32.sub
                                    call $fn_1042
                                    local.get 7
                                    i32.load
                                    i64.load offset=16
                                    local.set 58
                                    local.get 16
                                    local.get 14
                                    i32.const 6
                                    i32.shl
                                    i32.add
                                    local.tee 6
                                    local.get 3
                                    i32.load offset=240
                                    i32.store offset=8
                                    local.get 6
                                    local.get 3
                                    i64.load offset=232 align=4
                                    i64.store align=4
                                    local.get 6
                                    local.get 58
                                    i32.wrap_i64
                                    local.tee 4
                                    i32.store offset=12
                                    local.get 6
                                    local.get 3
                                    i64.load offset=280 align=4
                                    i64.store offset=16 align=4
                                    local.get 6
                                    local.get 3
                                    i32.load offset=288
                                    i32.store offset=24
                                    local.get 6
                                    local.get 58
                                    i64.const 32
                                    i64.shr_u
                                    i32.wrap_i64
                                    local.tee 2
                                    i32.const -65536
                                    i32.and
                                    local.get 4
                                    i32.const 65535
                                    i32.and
                                    i32.or
                                    i32.store offset=28
                                    local.get 6
                                    local.get 3
                                    i64.load offset=264 align=4
                                    i64.store offset=32 align=4
                                    local.get 6
                                    local.get 3
                                    i32.load offset=272
                                    i32.store offset=40
                                    local.get 6
                                    local.get 2
                                    i32.const 65535
                                    i32.and
                                    local.get 4
                                    i32.const -65536
                                    i32.and
                                    i32.or
                                    i32.store offset=44
                                    local.get 6
                                    local.get 3
                                    i64.load offset=248 align=4
                                    i64.store offset=48 align=4
                                    local.get 6
                                    local.get 3
                                    i32.load offset=256
                                    i32.store offset=56
                                    local.get 6
                                    local.get 2
                                    i32.store offset=60
                                    local.get 14
                                    i32.const 1
                                    i32.add
                                    local.tee 14
                                    local.get 17
                                    i32.ne
                                    br_if 0 (;@16;)
                                  end
                                  br 1 (;@14;)
                                end
                                local.get 4
                                local.get 9
                                i32.lt_u
                                br_if 1 (;@13;)
                                local.get 17
                                local.get 4
                                local.get 9
                                i32.sub
                                i32.gt_u
                                br_if 3 (;@11;)
                                local.get 6
                                i32.load offset=68
                                local.tee 2
                                local.get 9
                                i32.lt_u
                                br_if 1 (;@13;)
                                local.get 17
                                local.get 2
                                local.get 9
                                i32.sub
                                i32.gt_u
                                br_if 3 (;@11;)
                                local.get 17
                                i32.eqz
                                br_if 0 (;@14;)
                                local.get 6
                                i32.load offset=64
                                local.get 9
                                i32.const 3
                                i32.shl
                                i32.add
                                local.set 13
                                local.get 10
                                i32.load offset=16
                                local.get 9
                                i32.const 2
                                i32.shl
                                i32.add
                                local.set 8
                                i32.const 0
                                local.set 14
                                loop  ;; label = @15
                                  local.get 8
                                  local.get 14
                                  i32.const 2
                                  i32.shl
                                  i32.add
                                  local.tee 7
                                  i32.load
                                  local.tee 2
                                  i32.load16_u offset=16
                                  local.set 11
                                  local.get 2
                                  i32.load16_u offset=20
                                  local.set 5
                                  local.get 2
                                  i32.load16_u offset=18
                                  local.set 6
                                  local.get 2
                                  i32.load16_u offset=22
                                  local.set 4
                                  local.get 13
                                  local.get 14
                                  i32.const 3
                                  i32.shl
                                  i32.add
                                  local.tee 2
                                  f32.load
                                  local.set 54
                                  local.get 2
                                  f32.load offset=4
                                  local.set 52
                                  local.get 3
                                  i32.const 1
                                  i32.store offset=284
                                  local.get 3
                                  i32.const 1
                                  i32.store offset=268
                                  local.get 3
                                  local.get 52
                                  f32.store offset=252
                                  local.get 3
                                  local.get 54
                                  f32.store offset=248
                                  local.get 3
                                  local.get 3
                                  i32.const 232
                                  i32.add
                                  i32.store offset=280
                                  local.get 3
                                  local.get 3
                                  i64.load offset=280 align=4
                                  i64.store offset=184
                                  local.get 3
                                  local.get 3
                                  i32.const 248
                                  i32.add
                                  local.tee 2
                                  i32.store offset=264
                                  local.get 3
                                  local.get 3
                                  i64.load offset=264 align=4
                                  i64.store offset=176
                                  local.get 3
                                  i32.const 192
                                  i32.add
                                  local.tee 12
                                  local.get 3
                                  i32.const 184
                                  i32.add
                                  local.get 3
                                  i32.const 176
                                  i32.add
                                  call $fn_1042
                                  local.get 3
                                  i32.const 1
                                  i32.store offset=268
                                  local.get 3
                                  i32.const 1
                                  i32.store offset=252
                                  local.get 3
                                  local.get 52
                                  local.get 4
                                  local.get 6
                                  i32.sub
                                  f32.convert_i32_s
                                  f32.add
                                  local.tee 53
                                  f32.store offset=316
                                  local.get 3
                                  local.get 54
                                  f32.store offset=312
                                  local.get 3
                                  local.get 3
                                  i32.const 280
                                  i32.add
                                  i32.store offset=264
                                  local.get 3
                                  local.get 3
                                  i64.load offset=264 align=4
                                  i64.store offset=168
                                  local.get 3
                                  local.get 3
                                  i32.const 312
                                  i32.add
                                  i32.store offset=248
                                  local.get 3
                                  local.get 3
                                  i64.load offset=248 align=4
                                  i64.store offset=160
                                  local.get 12
                                  local.get 3
                                  i32.const 168
                                  i32.add
                                  local.get 3
                                  i32.const 160
                                  i32.add
                                  call $fn_1042
                                  local.get 3
                                  i32.const 1
                                  i32.store offset=252
                                  local.get 3
                                  i32.const 1
                                  i32.store offset=316
                                  local.get 3
                                  local.get 52
                                  f32.store offset=308
                                  local.get 3
                                  local.get 54
                                  local.get 5
                                  local.get 11
                                  i32.sub
                                  f32.convert_i32_s
                                  f32.add
                                  local.tee 52
                                  f32.store offset=304
                                  local.get 3
                                  local.get 3
                                  i32.const 264
                                  i32.add
                                  i32.store offset=248
                                  local.get 3
                                  local.get 3
                                  i64.load offset=248 align=4
                                  i64.store offset=152
                                  local.get 3
                                  local.get 3
                                  i32.const 304
                                  i32.add
                                  i32.store offset=312
                                  local.get 3
                                  local.get 3
                                  i64.load offset=312 align=4
                                  i64.store offset=144
                                  local.get 12
                                  local.get 3
                                  i32.const 152
                                  i32.add
                                  local.get 3
                                  i32.const 144
                                  i32.add
                                  call $fn_1042
                                  local.get 3
                                  i32.const 1
                                  i32.store offset=316
                                  local.get 3
                                  i32.const 1
                                  i32.store offset=308
                                  local.get 3
                                  local.get 53
                                  f32.store offset=300
                                  local.get 3
                                  local.get 52
                                  f32.store offset=296
                                  local.get 3
                                  local.get 2
                                  i32.store offset=312
                                  local.get 3
                                  local.get 3
                                  i64.load offset=312 align=4
                                  i64.store offset=136
                                  local.get 3
                                  local.get 3
                                  i32.const 296
                                  i32.add
                                  i32.store offset=304
                                  local.get 3
                                  local.get 3
                                  i64.load offset=304 align=4
                                  i64.store offset=128
                                  local.get 12
                                  local.get 3
                                  i32.const 136
                                  i32.add
                                  local.get 3
                                  i32.const 128
                                  i32.add
                                  call $fn_1042
                                  local.get 7
                                  i32.load
                                  i64.load offset=16
                                  local.set 59
                                  local.get 3
                                  i32.load offset=240
                                  local.set 2
                                  local.get 3
                                  i64.load offset=232 align=4
                                  local.set 58
                                  local.get 16
                                  local.get 14
                                  i32.const 80
                                  i32.mul
                                  i32.add
                                  local.tee 5
                                  local.get 22
                                  i32.store offset=12
                                  local.get 5
                                  local.get 2
                                  i32.store offset=8
                                  local.get 5
                                  local.get 58
                                  i64.store align=4
                                  local.get 5
                                  local.get 59
                                  i32.wrap_i64
                                  local.tee 6
                                  i32.store16 offset=16
                                  local.get 5
                                  local.get 59
                                  i64.const 16
                                  i64.shr_u
                                  i32.wrap_i64
                                  local.tee 2
                                  i32.store16 offset=18
                                  local.get 5
                                  local.get 3
                                  i64.load offset=280 align=4
                                  i64.store offset=20 align=4
                                  local.get 5
                                  local.get 3
                                  i32.load offset=288
                                  i32.store offset=28
                                  local.get 5
                                  local.get 59
                                  i64.const 48
                                  i64.shr_u
                                  i32.wrap_i64
                                  local.tee 4
                                  i32.store16 offset=38
                                  local.get 5
                                  local.get 6
                                  i32.store16 offset=36
                                  local.get 5
                                  local.get 22
                                  i32.store offset=32
                                  local.get 5
                                  local.get 3
                                  i64.load offset=264 align=4
                                  i64.store offset=40 align=4
                                  local.get 5
                                  local.get 3
                                  i32.load offset=272
                                  i32.store offset=48
                                  local.get 5
                                  local.get 2
                                  i32.store16 offset=58
                                  local.get 5
                                  local.get 59
                                  i64.const 32
                                  i64.shr_u
                                  i32.wrap_i64
                                  local.tee 2
                                  i32.store16 offset=56
                                  local.get 5
                                  local.get 22
                                  i32.store offset=52
                                  local.get 5
                                  local.get 3
                                  i64.load offset=248 align=4
                                  i64.store offset=60 align=4
                                  local.get 5
                                  local.get 3
                                  i32.load offset=256
                                  i32.store offset=68
                                  local.get 5
                                  local.get 4
                                  i32.store16 offset=78
                                  local.get 5
                                  local.get 2
                                  i32.store16 offset=76
                                  local.get 5
                                  local.get 22
                                  i32.store offset=72
                                  local.get 14
                                  i32.const 1
                                  i32.add
                                  local.tee 14
                                  local.get 17
                                  i32.ne
                                  br_if 0 (;@15;)
                                end
                              end
                              local.get 3
                              i32.const 320
                              i32.add
                              global.set 0
                              br 3 (;@10;)
                            end
                            unreachable
                          end
                          call $fn_5054
                          unreachable
                        end
                        call $fn_5054
                        unreachable
                      end
                      local.get 10
                      local.get 10
                      i32.load offset=48
                      local.tee 2
                      local.get 10
                      i32.load offset=68
                      i32.add
                      i32.store offset=68
                      local.get 2
                      local.get 45
                      i32.add
                      local.set 45
                      local.get 37
                      local.get 2
                      local.get 31
                      i32.add
                      local.tee 31
                      i32.ne
                      local.get 43
                      local.get 2
                      local.get 9
                      i32.add
                      local.tee 9
                      i32.le_s
                      i32.and
                      br_if 1 (;@8;)
                      global.get 0
                      i32.const 208
                      i32.sub
                      local.tee 12
                      global.set 0
                      block  ;; label = @10
                        local.get 10
                        i32.const 52
                        i32.add
                        local.tee 13
                        i32.load offset=16
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 1
                        local.get 1
                        i32.load
                        i32.load offset=96
                        call_indirect (type 1)
                        local.set 2
                        local.get 13
                        i32.load offset=8
                        local.set 7
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 0
                              i32.load offset=56
                              i32.const 10
                              i32.shr_u
                              i32.const 7
                              i32.and
                              local.tee 15
                              i32.const 1
                              i32.sub
                              br_table 1 (;@12;) 2 (;@11;) 0 (;@13;)
                            end
                            i32.const 0
                            local.set 15
                            br 1 (;@11;)
                          end
                          local.get 12
                          i32.const 104
                          i32.add
                          local.tee 4
                          local.get 2
                          i32.load offset=36
                          i32.load
                          i32.load offset=8
                          i32.load offset=120
                          i32.const 2
                          i32.const 0
                          call $fn_553
                          i32.const 1
                          i32.const 2
                          local.get 12
                          i32.load8_u offset=200
                          select
                          local.set 15
                          local.get 4
                          i32.load8_u offset=80
                          i32.const 1
                          i32.eq
                          if  ;; label = @12
                            local.get 4
                            local.get 4
                            i32.load
                            i32.load
                            call_indirect (type 1)
                            drop
                          end
                          local.get 4
                          i32.const 0
                          i32.store8 offset=80
                        end
                        local.get 2
                        local.get 15
                        call $fn_6413
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 2
                        local.get 15
                        i32.const 2
                        i32.shl
                        i32.add
                        i32.load offset=20
                        local.tee 2
                        i32.load offset=284
                        local.tee 8
                        i32.eqz
                        br_if 0 (;@10;)
                        block  ;; label = @11
                          local.get 7
                          i32.load offset=40
                          local.tee 5
                          local.get 8
                          i32.eq
                          br_if 0 (;@11;)
                          local.get 2
                          i32.const 184
                          i32.add
                          local.set 11
                          local.get 5
                          local.get 8
                          i32.lt_u
                          if  ;; label = @12
                            loop  ;; label = @13
                              local.get 5
                              i32.const 2
                              i32.shl
                              local.tee 6
                              local.get 13
                              i32.load offset=12
                              i32.add
                              local.get 11
                              local.get 5
                              i32.const 12
                              i32.mul
                              i32.add
                              local.tee 4
                              i32.load
                              i32.store
                              local.get 1
                              local.get 1
                              i32.load
                              i32.load offset=104
                              call_indirect (type 1)
                              local.get 12
                              local.get 4
                              i32.load
                              i32.store offset=104
                              local.get 12
                              i32.const 104
                              i32.add
                              call $fn_403
                              i32.const 0
                              local.set 15
                              local.get 13
                              i32.load offset=24
                              i32.const 0
                              i32.gt_s
                              if  ;; label = @14
                                loop  ;; label = @15
                                  local.get 13
                                  i32.load offset=12
                                  local.get 6
                                  i32.add
                                  i32.load
                                  i32.const 1
                                  i32.atomic.rmw.add offset=4
                                  drop
                                  local.get 15
                                  i32.const 1
                                  i32.add
                                  local.tee 15
                                  local.get 13
                                  i32.load offset=24
                                  i32.lt_s
                                  br_if 0 (;@15;)
                                end
                              end
                              local.get 5
                              i32.const 1
                              i32.add
                              local.tee 5
                              local.get 8
                              i32.ne
                              br_if 0 (;@13;)
                            end
                          end
                          local.get 0
                          i32.load offset=56
                          local.tee 2
                          i32.const 10
                          i32.shr_u
                          i32.const 7
                          i32.and
                          i32.const 3
                          i32.sub
                          i32.const 3
                          i32.lt_u
                          if  ;; label = @12
                            local.get 2
                            i32.const 3072
                            i32.and
                            i32.const 1024
                            i32.eq
                            if  ;; label = @13
                              local.get 12
                              i32.const 1
                              i32.store offset=100
                              local.get 12
                              i64.const 1
                              i64.store offset=92 align=4
                              local.get 12
                              i32.const 0
                              i32.store16 offset=88
                              local.get 12
                              local.get 12
                              v128.load offset=88 align=4
                              v128.store offset=8 align=8
                              local.get 7
                              local.get 11
                              local.get 8
                              local.get 12
                              i32.const 8
                              i32.add
                              call $fn_6185
                              br 2 (;@11;)
                            end
                            local.get 12
                            i32.const 1
                            i32.store offset=84
                            local.get 12
                            i64.const 1
                            i64.store offset=76 align=4
                            local.get 12
                            i32.const 0
                            i32.store16 offset=72
                            local.get 12
                            local.get 12
                            v128.load offset=72 align=4
                            v128.store offset=24 align=8
                            local.get 7
                            local.get 11
                            local.get 8
                            local.get 12
                            i32.const 24
                            i32.add
                            call $fn_6185
                            br 1 (;@11;)
                          end
                          local.get 0
                          i32.load offset=68
                          i32.load
                          local.tee 2
                          local.get 2
                          i32.load
                          i32.load offset=36
                          call_indirect (type 1)
                          local.set 4
                          local.get 0
                          i32.load offset=56
                          local.set 2
                          local.get 12
                          i32.const -64
                          i32.sub
                          i64.const 4294967296
                          i64.store align=4
                          local.get 12
                          i32.const 0
                          i32.store16 offset=56
                          local.get 12
                          local.get 2
                          i32.const 16384
                          i32.and
                          i32.const 14
                          i32.shr_u
                          local.get 4
                          i32.const 0
                          i32.gt_s
                          i32.and
                          i32.store offset=60
                          local.get 12
                          local.get 12
                          v128.load offset=56 align=4
                          v128.store offset=40 align=8
                          local.get 7
                          local.get 11
                          local.get 8
                          local.get 12
                          i32.const 40
                          i32.add
                          call $fn_6181
                        end
                        local.get 13
                        i32.load offset=4
                        local.tee 2
                        local.get 2
                        i32.load
                        i32.load offset=16
                        call_indirect (type 1)
                        local.set 6
                        local.get 1
                        local.get 1
                        i32.load
                        i32.load offset=116
                        call_indirect (type 1)
                        local.tee 4
                        i32.const 45
                        i32.const 4
                        call $fn_261
                        local.set 8
                        local.get 4
                        i32.load offset=4
                        local.set 2
                        local.get 4
                        local.get 8
                        i32.const 40
                        i32.add
                        i32.store offset=4
                        local.get 4
                        i32.const 7383
                        local.get 8
                        local.get 2
                        i32.sub
                        call $fn_262
                        local.get 8
                        i64.const 0
                        i64.store offset=32 align=4
                        local.get 8
                        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                        v128.store offset=16 align=4
                        local.get 8
                        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                        v128.store align=4
                        local.get 13
                        i32.load offset=4
                        local.tee 7
                        if  ;; label = @11
                          local.get 7
                          local.get 7
                          i32.load
                          i32.load offset=8
                          call_indirect (type 0)
                        end
                        local.get 13
                        i32.load offset=16
                        local.set 4
                        local.get 13
                        i32.load
                        local.tee 11
                        if  ;; label = @11
                          local.get 11
                          local.get 11
                          i32.load
                          i32.load offset=8
                          call_indirect (type 0)
                        end
                        local.get 8
                        i32.load
                        local.set 5
                        local.get 13
                        i32.load offset=20
                        local.set 2
                        local.get 8
                        local.get 7
                        i32.store
                        local.get 5
                        if  ;; label = @11
                          local.get 5
                          local.get 5
                          i32.load
                          i32.load offset=12
                          call_indirect (type 0)
                        end
                        local.get 8
                        i32.const 4
                        i32.store offset=32
                        local.get 8
                        local.get 4
                        i32.store offset=8
                        local.get 8
                        i32.const 6
                        i32.store offset=4
                        local.get 8
                        i32.const 0
                        i32.store8 offset=24
                        local.get 8
                        local.get 6
                        i32.const 12
                        i32.div_u
                        i32.store offset=12
                        local.get 8
                        i32.load offset=28
                        local.set 4
                        local.get 8
                        local.get 11
                        i32.store offset=28
                        local.get 4
                        if  ;; label = @11
                          local.get 4
                          local.get 4
                          i32.load
                          i32.load offset=12
                          call_indirect (type 0)
                        end
                        local.get 8
                        local.get 2
                        i32.store offset=36
                        local.get 1
                        local.get 13
                        i32.load offset=8
                        local.get 8
                        i32.const 1
                        local.get 13
                        i32.load offset=12
                        i32.const 0
                        local.get 1
                        i32.load
                        i32.load offset=8
                        call_indirect (type 11)
                        local.get 13
                        i32.load offset=16
                        local.set 2
                        local.get 13
                        i32.const 0
                        i32.store offset=16
                        local.get 13
                        local.get 13
                        i32.load offset=24
                        i32.const 1
                        i32.add
                        i32.store offset=24
                        local.get 13
                        local.get 13
                        i32.load offset=20
                        local.get 2
                        i32.const 2
                        i32.shl
                        i32.add
                        i32.store offset=20
                      end
                      local.get 12
                      i32.const 208
                      i32.add
                      global.set 0
                      local.get 31
                      local.get 37
                      i32.ne
                      br_if 1 (;@8;)
                      local.get 41
                      local.get 45
                      i32.le_s
                      br_if 1 (;@8;)
                      local.get 1
                      local.get 40
                      local.get 41
                      local.get 45
                      i32.sub
                      local.tee 2
                      local.get 42
                      local.get 2
                      local.get 42
                      i32.lt_s
                      select
                      local.tee 37
                      i32.const 2
                      i32.shl
                      local.get 13
                      local.get 46
                      local.get 1
                      i32.load
                      i32.load offset=12
                      call_indirect (type 10)
                      local.tee 47
                      if  ;; label = @10
                        i32.const 0
                        local.set 31
                        local.get 10
                        i32.load offset=52
                        br_if 2 (;@8;)
                      end
                      i32.const 116476
                      i32.const 0
                      call $fn_231
                    end
                    i32.const 0
                    local.set 9
                    br 4 (;@4;)
                  end
                  local.get 9
                  local.get 43
                  i32.lt_s
                  br_if 0 (;@7;)
                end
              end
              i32.const 1
              local.set 9
              local.get 18
              i32.load offset=88
              local.tee 2
              br_if 0 (;@5;)
            end
          end
          local.get 10
          i32.load offset=56
          local.tee 0
          if  ;; label = @4
            local.get 0
            local.get 0
            i32.load
            i32.load offset=12
            call_indirect (type 0)
          end
          local.get 10
          i32.load offset=52
          local.tee 0
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          local.get 0
          i32.load
          i32.load offset=12
          call_indirect (type 0)
        end
        local.get 10
        i32.const 240
        i32.add
        global.set 0
        local.get 9
        return
      end
      global.get 0
      i32.const 16
      i32.sub
      local.tee 0
      global.set 0
      local.get 0
      i32.const 580
      i32.store offset=4
      local.get 0
      i32.const 62779
      i32.store offset=8
      local.get 0
      i32.const 43998
      i32.store
      i32.const 122288
      local.get 0
      call $fn_231
      unreachable
    end
    unreachable)
  ;; Function 12021
  ;; Initial table slot: 8586
  (func $fn_12021 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=16 align=4
    local.get 1
    i32.load offset=68
    local.set 7
    local.get 5
    local.get 1
    i32.load offset=56
    i32.const 10
    i32.shr_u
    i32.const 7
    i32.and
    local.tee 8
    i32.const 2
    i32.ne
    if (result i32)  ;; label = @1
      local.get 5
      local.get 7
      v128.load offset=72 align=4
      v128.store offset=16 align=4
      i32.const 1
      i32.const 2
      local.get 8
      i32.const 1
      i32.sub
      i32.const -5
      i32.and
      select
      local.set 6
      i32.const 3
      i32.const 1
      local.get 7
      f32.load offset=84
      f32.const 0x1p+0 (;=1;)
      f32.eq
      select
    else
      i32.const 0
    end
    i32.store offset=12
    i32.const 1838316
    i32.load
    local.set 9
    local.get 0
    local.get 1
    i32.const 36
    i32.add
    local.get 5
    i32.const 12
    i32.add
    local.get 6
    local.get 3
    local.get 2
    local.get 4
    local.get 7
    i32.const 72
    i32.add
    call $fn_1269
    local.get 1
    local.get 1
    i32.load offset=56
    i32.const -8193
    i32.and
    local.get 0
    i32.load16_u
    i32.const 13
    i32.shl
    i32.const 8192
    i32.and
    i32.or
    i32.store offset=56
    local.get 5
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 12022
  ;; Initial table slot: 8583
  (func $fn_12022 (type 2) (param i32 i32)
    local.get 0
    i32.const 36
    i32.add
    local.get 1
    call $fn_596)
  ;; Function 12023
  ;; Public source: sktext::gpu::TextStrikeBase::~TextStrikeBase() | match: likely
  ;; Initial table slot: 8575
  (func $fn_12023 (type 0) (param i32)
    local.get 0
    i32.const 1848368
    i32.store
    local.get 0
    i32.const 148
    i32.add
    call $fn_280
    drop
    local.get 0
    i32.const 12
    i32.add
    call $fn_422
    drop
    local.get 0
    call $free)
  ;; Function 12024
  ;; Public source: sktext::gpu::TextStrikeBase::~TextStrikeBase() | src/gpu/ganesh/text/TextStrike.cpp | match: exact
  ;; Initial table slot: 8574
  (func $fn_12024 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 1848368
    i32.store
    local.get 0
    i32.const 148
    i32.add
    call $fn_280
    drop
    local.get 0
    i32.const 12
    i32.add
    call $fn_422
    drop
    local.get 0)
  ;; Function 12025
  ;; Public source: skgpu::ganesh::TextStrike::~TextStrike() | match: likely
  ;; Initial table slot: 8573
  (func $fn_12025 (type 0) (param i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    local.get 0
    i32.load offset=188
    local.set 4
    local.get 0
    i32.const 0
    i32.store offset=188
    local.get 4
    if  ;; label = @1
      block  ;; label = @2
        local.get 4
        i32.const 4
        i32.sub
        local.tee 6
        i32.load
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        local.get 2
        i32.const 3
        i32.shl
        i32.add
        local.set 1
        local.get 2
        i32.const 1
        i32.sub
        i32.const 536870911
        i32.and
        local.tee 2
        i32.const 3
        i32.ge_u
        if  ;; label = @3
          local.get 1
          i32.const 32
          i32.sub
          local.set 7
          local.get 1
          i32.const 24
          i32.sub
          local.set 8
          local.get 1
          i32.const 16
          i32.sub
          local.set 9
          local.get 1
          i32.const 8
          i32.sub
          local.set 10
          local.get 1
          local.get 2
          i32.const 1
          i32.add
          local.tee 11
          i32.const 1073741820
          i32.and
          local.tee 5
          i32.const 3
          i32.shl
          i32.sub
          local.set 1
          i32.const 0
          local.set 2
          loop  ;; label = @4
            local.get 7
            local.get 2
            i32.const 3
            i32.shl
            local.tee 3
            i32.sub
            local.tee 12
            local.get 8
            local.get 3
            i32.sub
            local.tee 13
            local.get 9
            local.get 3
            i32.sub
            local.tee 14
            local.get 10
            local.get 3
            i32.sub
            local.tee 3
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
              local.get 3
              i32.const 0
              i32.store
            end
            local.get 15
            i32x4.extract_lane 1
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 14
              i32.const 0
              i32.store
            end
            local.get 15
            i32x4.extract_lane 2
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 13
              i32.const 0
              i32.store
            end
            local.get 15
            i32x4.extract_lane 3
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 12
              i32.const 0
              i32.store
            end
            local.get 2
            i32.const 4
            i32.add
            local.tee 2
            local.get 5
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 5
          local.get 11
          i32.eq
          br_if 1 (;@2;)
        end
        loop  ;; label = @3
          local.get 1
          i32.const 8
          i32.sub
          local.tee 1
          i32.load
          if  ;; label = @4
            local.get 1
            i32.const 0
            i32.store
          end
          local.get 1
          local.get 4
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 6
      call $free
    end
    local.get 0
    i32.const 1848368
    i32.store
    local.get 0
    i32.const 148
    i32.add
    call $fn_280
    drop
    local.get 0
    i32.const 12
    i32.add
    call $fn_422
    drop
    local.get 0
    call $free)
  ;; Function 12026
  ;; Public source: portable::trace_exit(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 727
  (func $fn_12026 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32 i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    i32.load
    v128.load
    local.get 7
    v128.and
    v128.any_true
    if  ;; label = @1
      local.get 12
      i32.load offset=4
      local.tee 13
      local.get 12
      i32.load offset=8
      local.get 13
      i32.load
      i32.load offset=20
      call_indirect (type 2)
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
  ;; Function 12027
  ;; Public source: skgpu::ganesh::TextStrike::~TextStrike() | src/gpu/ganesh/text/TextStrike.cpp | match: exact
  ;; Initial table slot: 8572
  (func $fn_12027 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    local.get 0
    i32.load offset=188
    local.set 4
    local.get 0
    i32.const 0
    i32.store offset=188
    local.get 4
    if  ;; label = @1
      block  ;; label = @2
        local.get 4
        i32.const 4
        i32.sub
        local.tee 6
        i32.load
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        local.get 2
        i32.const 3
        i32.shl
        i32.add
        local.set 1
        local.get 2
        i32.const 1
        i32.sub
        i32.const 536870911
        i32.and
        local.tee 2
        i32.const 3
        i32.ge_u
        if  ;; label = @3
          local.get 1
          i32.const 32
          i32.sub
          local.set 7
          local.get 1
          i32.const 24
          i32.sub
          local.set 8
          local.get 1
          i32.const 16
          i32.sub
          local.set 9
          local.get 1
          i32.const 8
          i32.sub
          local.set 10
          local.get 1
          local.get 2
          i32.const 1
          i32.add
          local.tee 11
          i32.const 1073741820
          i32.and
          local.tee 5
          i32.const 3
          i32.shl
          i32.sub
          local.set 1
          i32.const 0
          local.set 2
          loop  ;; label = @4
            local.get 7
            local.get 2
            i32.const 3
            i32.shl
            local.tee 3
            i32.sub
            local.tee 12
            local.get 8
            local.get 3
            i32.sub
            local.tee 13
            local.get 9
            local.get 3
            i32.sub
            local.tee 14
            local.get 10
            local.get 3
            i32.sub
            local.tee 3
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
              local.get 3
              i32.const 0
              i32.store
            end
            local.get 15
            i32x4.extract_lane 1
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 14
              i32.const 0
              i32.store
            end
            local.get 15
            i32x4.extract_lane 2
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 13
              i32.const 0
              i32.store
            end
            local.get 15
            i32x4.extract_lane 3
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 12
              i32.const 0
              i32.store
            end
            local.get 2
            i32.const 4
            i32.add
            local.tee 2
            local.get 5
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 5
          local.get 11
          i32.eq
          br_if 1 (;@2;)
        end
        loop  ;; label = @3
          local.get 1
          i32.const 8
          i32.sub
          local.tee 1
          i32.load
          if  ;; label = @4
            local.get 1
            i32.const 0
            i32.store
          end
          local.get 1
          local.get 4
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 6
      call $free
    end
    local.get 0
    i32.const 1848368
    i32.store
    local.get 0
    i32.const 148
    i32.add
    call $fn_280
    drop
    local.get 0
    i32.const 12
    i32.add
    call $fn_422
    drop
    local.get 0)
  ;; Function 12028
  ;; Initial table slot: 8570
  (func $fn_12028 (type 0) (param i32)
    (local i32 i32)
    local.get 0
    i32.const 1848324
    i32.store
    block  ;; label = @1
      local.get 0
      i32.load offset=48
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
    i32.load offset=12
    local.tee 1
    local.get 0
    i32.const 16
    i32.add
    i32.ne
    if  ;; label = @1
      local.get 1
      call $free_if_nonzero_208
    end
    local.get 0
    call $free)
  ;; Function 12029
  ;; Initial table slot: 8569
  (func $fn_12029 (type 1) (param i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.const 1848324
    i32.store
    block  ;; label = @1
      local.get 0
      i32.load offset=48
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
    i32.load offset=12
    local.tee 1
    local.get 0
    i32.const 16
    i32.add
    i32.ne
    if  ;; label = @1
      local.get 1
      call $free_if_nonzero_208
    end
    local.get 0)
  ;; Function 12030
  ;; Initial table slot: 8568
  (func $fn_12030 (type 0) (param i32)
    i32.const 1870588
    i32.load
    local.tee 0
    if  ;; label = @1
      local.get 0
      i32.const 0
      call $via_image_make_copy_with_default_mipmaps_287
    end
    i32.const 1870556
    call $fn_246)
  ;; Function 12031
  ;; Public source: portable::trace_enter(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 726
  (func $fn_12031 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32 i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    i32.load
    v128.load
    local.get 7
    v128.and
    v128.any_true
    if  ;; label = @1
      local.get 12
      i32.load offset=4
      local.tee 13
      local.get 12
      i32.load offset=8
      local.get 13
      i32.load
      i32.load offset=16
      call_indirect (type 2)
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
  ;; Function 12032
  ;; Initial table slot: 8567
  (func $fn_12032 (type 2) (param i32 i32)
    local.get 0
    i32.load
    i32.const 1
    i32.atomic.store8 offset=8
    block  ;; label = @1
      local.get 0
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
      local.get 1
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 0
    call $free)
  ;; Function 12033
  ;; Public source: portable::trace_var(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 725
  (func $fn_12033 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32 i32 i32 i32 i32 i32 v128)
    block  ;; label = @1
      local.get 0
      i32.load offset=4
      local.tee 14
      i32.load
      v128.load
      local.get 7
      v128.and
      local.tee 18
      v128.any_true
      i32.eqz
      br_if 0 (;@1;)
      block (result i32)  ;; label = @2
        i32.const 0
        local.get 18
        i32x4.extract_lane 0
        br_if 0 (;@2;)
        drop
        i32.const 1
        local.get 18
        i32x4.extract_lane 1
        br_if 0 (;@2;)
        drop
        i32.const 2
        local.get 18
        i32x4.extract_lane 2
        br_if 0 (;@2;)
        drop
        local.get 18
        i32x4.extract_lane 3
        i32.eqz
        br_if 1 (;@1;)
        i32.const 3
      end
      local.set 16
      local.get 14
      i32.load offset=12
      local.set 17
      local.get 14
      i32.load offset=8
      local.set 12
      local.get 14
      i32.load offset=16
      local.set 15
      local.get 14
      i32.load offset=20
      local.tee 13
      if  ;; label = @2
        local.get 12
        local.get 14
        i32.load offset=24
        local.tee 12
        local.get 13
        local.get 16
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.tee 13
        local.get 12
        local.get 13
        i32.lt_u
        select
        local.tee 13
        i32.add
        local.set 12
        local.get 15
        local.get 13
        i32.const 4
        i32.shl
        i32.add
        local.set 15
      end
      local.get 17
      i32.eqz
      br_if 0 (;@1;)
      local.get 16
      i32.const 2
      i32.shl
      local.set 16
      loop  ;; label = @2
        local.get 14
        i32.load offset=4
        local.tee 13
        local.get 12
        local.get 15
        local.get 16
        i32.add
        i32.load
        local.get 13
        i32.load
        i32.load offset=12
        call_indirect (type 4)
        local.get 15
        i32.const 16
        i32.add
        local.set 15
        local.get 12
        i32.const 1
        i32.add
        local.set 12
        local.get 17
        i32.const 1
        i32.sub
        local.tee 17
        br_if 0 (;@2;)
      end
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
  ;; Function 12034
  ;; Public source: GrPerlinNoise2Effect::onIsEqual(GrFragmentProcessor const&) const | src/gpu/ganesh/effects/GrPerlinNoise2Effect.cpp | match: exact
  ;; Initial table slot: 8563
  (func $fn_12034 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=44
      local.get 1
      i32.load offset=44
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=56
      local.tee 2
      f32.load offset=4364
      local.get 1
      i32.load offset=56
      local.tee 3
      f32.load offset=4364
      f32.ne
      br_if 0 (;@1;)
      local.get 2
      f32.load offset=4368
      local.get 3
      f32.load offset=4368
      f32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=48
      local.get 1
      i32.load offset=48
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load8_u offset=52
      local.get 1
      i32.load8_u offset=52
      i32.ne
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=4372
      local.get 3
      i32.load offset=4372
      i32.ne
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=4376
      local.get 3
      i32.load offset=4376
      i32.ne
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=4380
      local.get 3
      i32.load offset=4380
      i32.ne
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=4384
      local.get 3
      i32.load offset=4384
      i32.eq
      local.set 4
    end
    local.get 4)
  ;; Function 12035
  ;; Public source: GrPerlinNoise2Effect::onMakeProgramImpl() const | src/gpu/ganesh/effects/GrPerlinNoise2Effect.cpp | match: exact
  ;; Initial table slot: 8561
  (func $fn_12035 (type 1) (param i32) (result i32)
    i32.const 28
    call $allocate_or_abort_207
    local.tee 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=8
    local.get 0
    i32.const 0
    i32.store offset=24
    local.get 0
    i64.const 0
    i64.store offset=16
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
    i32.const 1848300
    i32.store
    local.get 0
    i32.const 0
    i32.store offset=8
    local.get 0)
  ;; Function 12036
  ;; Initial table slot: 8560
  (func $fn_12036 (type 1) (param i32) (result i32)
    (local i32 i32)
    i32.const 60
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
    i32.const 1848260
    i32.store
    local.get 1
    local.get 0
    i32.load offset=44
    i32.store offset=44
    local.get 1
    local.get 0
    i32.load offset=48
    i32.store offset=48
    local.get 1
    local.get 0
    i32.load8_u offset=52
    i32.store8 offset=52
    i32.const 4452
    call $allocate_or_abort_207
    local.tee 2
    local.get 0
    i32.load offset=56
    local.tee 0
    i32.load
    i32.store
    local.get 2
    local.get 0
    i64.load offset=4356 align=4
    i64.store offset=4356 align=4
    local.get 2
    local.get 0
    i64.load offset=4364 align=4
    i64.store offset=4364 align=4
    local.get 2
    local.get 0
    i64.load offset=4372 align=4
    i64.store offset=4372 align=4
    local.get 2
    i32.const 4380
    i32.add
    local.get 0
    i32.const 4380
    i32.add
    i64.load align=4
    i64.store align=4
    local.get 2
    i32.const 4388
    i32.add
    local.get 0
    i32.const 4388
    i32.add
    call $fn_320
    drop
    local.get 2
    i32.const 4420
    i32.add
    local.get 0
    i32.const 4420
    i32.add
    call $fn_320
    drop
    local.get 2
    i32.const 4
    i32.add
    local.get 0
    i32.const 4
    i32.add
    i32.const 256
    memory.copy
    local.get 2
    i32.const 260
    i32.add
    local.get 0
    i32.const 260
    i32.add
    i32.const 4096
    memory.copy
    local.get 1
    local.get 2
    i32.store offset=56
    local.get 1)
  ;; Function 12037
  ;; Initial table slot: 8559
  (func $fn_12037 (type 1) (param i32) (result i32)
    i32.const 59146)
  ;; Function 12038
  ;; Initial table slot: 8558
  (func $fn_12038 (type 0) (param i32)
    (local i32 i32 i32)
    local.get 0
    i32.load offset=56
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=56
    local.get 0
    i32.const 1848260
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
    i32.const 1837784
    i32.store
    local.get 0
    i32.load offset=20
    local.tee 2
    if  ;; label = @1
      local.get 0
      i32.load offset=16
      local.tee 1
      local.get 2
      i32.const 2
      i32.shl
      i32.add
      local.set 3
      loop  ;; label = @2
        local.get 1
        i32.load
        local.set 2
        local.get 1
        i32.const 0
        i32.store
        local.get 2
        if  ;; label = @3
          local.get 2
          local.get 2
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        local.get 1
        i32.const 4
        i32.add
        local.tee 1
        local.get 3
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load8_u offset=24
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=16
      call $free_if_nonzero_208
    end
    local.get 0
    call $fn_676)
  ;; Function 12039
  ;; Initial table slot: 8557
  (func $fn_12039 (type 1) (param i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    i32.load offset=56
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=56
    local.get 0
    i32.const 1848260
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
    i32.const 1837784
    i32.store
    local.get 0
    i32.load offset=20
    local.tee 2
    if  ;; label = @1
      local.get 0
      i32.load offset=16
      local.tee 1
      local.get 2
      i32.const 2
      i32.shl
      i32.add
      local.set 3
      loop  ;; label = @2
        local.get 1
        i32.load
        local.set 2
        local.get 1
        i32.const 0
        i32.store
        local.get 2
        if  ;; label = @3
          local.get 2
          local.get 2
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        local.get 1
        i32.const 4
        i32.add
        local.tee 1
        local.get 3
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load8_u offset=24
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=16
      call $free_if_nonzero_208
    end
    local.get 0)
  ;; Function 12040
  ;; Public source: portable::trace_line(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 724
  (func $fn_12040 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32 i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    i32.load
    v128.load
    local.get 7
    v128.and
    v128.any_true
    if  ;; label = @1
      local.get 12
      i32.load offset=4
      local.tee 13
      local.get 12
      i32.load offset=8
      local.get 13
      i32.load
      i32.load offset=8
      call_indirect (type 2)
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
  ;; Function 12041
  ;; Public source: GrPerlinNoise2Effect::onAddToKey(GrShaderCaps const&, skgpu::KeyBuilder*) const | src/gpu/ganesh/effects/GrPerlinNoise2Effect.cpp | match: exact
  ;; Initial table slot: 8562
  (func $fn_12041 (type 4) (param i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    global.set 0
    local.get 0
    i32.load offset=48
    i32.const 3
    i32.shl
    local.set 3
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=44
          br_table 0 (;@3;) 1 (;@2;) 2 (;@1;)
        end
        local.get 3
        i32.const 1
        i32.or
        local.set 3
        br 1 (;@1;)
      end
      local.get 3
      i32.const 2
      i32.or
      local.set 3
    end
    local.get 0
    i32.load8_u offset=52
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
    i32.const 2
    i32.shl
    i32.const 4
    i32.and
    i32.or
    local.get 1
    local.get 4
    call_indirect (type 6)
    local.get 1
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 12042
  ;; Public source: GrPerlinNoise2Effect::Impl::onSetData(GrGLSLProgramDataManager const&, GrFragmentProcessor const&) | src/gpu/ganesh/effects/GrPerlinNoise2Effect.cpp | match: exact
  ;; Initial table slot: 8566
  (func $fn_12042 (type 4) (param i32 i32 i32)
    (local i32)
    local.get 1
    local.get 0
    i32.load offset=24
    local.get 2
    i32.load offset=56
    local.tee 3
    f32.load offset=4364
    local.get 3
    f32.load offset=4368
    local.get 1
    i32.load
    i32.load offset=32
    call_indirect (type 30)
    local.get 2
    i32.load8_u offset=52
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 1
      local.get 0
      i32.load offset=20
      local.get 2
      i32.load offset=56
      local.tee 0
      i32.load offset=4372
      f32.convert_i32_s
      local.get 0
      i32.load offset=4380
      f32.convert_i32_s
      local.get 1
      i32.load
      i32.load offset=32
      call_indirect (type 30)
    end)
  ;; Function 12043
  ;; Public source: GrPerlinNoise2Effect::Impl::emitCode(GrFragmentProcessor::ProgramImpl::EmitArgs&) | src/gpu/ganesh/effects/GrPerlinNoise2Effect.cpp | match: close
  ;; Initial table slot: 8565
  (func $fn_12043 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    i32.const 76
    i32.add
    local.set 6
    global.get 0
    i32.const 416
    i32.sub
    local.tee 2
    global.set 0
    local.get 1
    i32.load
    local.set 5
    local.get 1
    i32.load offset=12
    local.set 8
    local.get 2
    i32.const 272
    i32.add
    local.tee 3
    i32.const 63847
    call $fn_236
    local.set 7
    local.get 2
    i64.const 0
    i64.store offset=356 align=4
    local.get 2
    i32.const 20
    i32.store8 offset=352
    local.get 2
    i32.const 352
    i32.add
    i32.const 12
    i32.or
    local.get 7
    call $fn_234
    drop
    local.get 2
    i32.const 1853300
    i32.store offset=368
    local.get 2
    i32.const 1853300
    i32.store offset=372
    local.get 7
    call $fn_209
    drop
    local.get 3
    i32.const 114921
    call $fn_236
    local.set 7
    local.get 2
    i64.const 0
    i64.store offset=380 align=4
    local.get 2
    i32.const 21
    i32.store8 offset=376
    local.get 2
    i32.const 388
    i32.add
    local.get 7
    call $fn_234
    drop
    local.get 2
    i32.const 1853300
    i32.store offset=392
    local.get 2
    i32.const 1853300
    i32.store offset=396
    local.get 7
    call $fn_209
    drop
    local.get 2
    i32.const 408
    i32.add
    local.tee 7
    i32.const 63847
    call $fn_236
    local.set 9
    local.get 2
    i64.const 0
    i64.store offset=276 align=4
    local.get 2
    i32.const 20
    i32.store8 offset=272
    local.get 3
    i32.const 12
    i32.or
    local.get 9
    call $fn_234
    drop
    local.get 2
    i32.const 1853300
    i32.store offset=288
    local.get 2
    i32.const 1853300
    i32.store offset=292
    local.get 9
    call $fn_209
    drop
    local.get 7
    i32.const 68974
    call $fn_236
    local.set 3
    local.get 2
    i64.const 0
    i64.store offset=300 align=4
    local.get 2
    i32.const 21
    i32.store8 offset=296
    local.get 2
    i32.const 308
    i32.add
    local.get 3
    call $fn_234
    drop
    local.get 2
    i32.const 1853300
    i32.store offset=312
    local.get 2
    i32.const 1853300
    i32.store offset=316
    local.get 3
    call $fn_209
    drop
    local.get 7
    i32.const 69863
    call $fn_236
    local.set 3
    local.get 2
    i64.const 0
    i64.store offset=324 align=4
    local.get 2
    i32.const 21
    i32.store8 offset=320
    local.get 2
    i32.const 332
    i32.add
    local.get 3
    call $fn_234
    drop
    local.get 2
    i32.const 1853300
    i32.store offset=336
    local.get 2
    i32.const 1853300
    i32.store offset=340
    local.get 3
    call $fn_209
    drop
    local.get 2
    i32.const 268
    i32.add
    local.tee 3
    i32.const 1853300
    i32.store
    local.get 3
    i32.const 95783
    call $fn_224
    local.get 8
    i32.load8_u offset=52
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 3
      i32.const 81250
      call $fn_224
    end
    local.get 2
    i32.const 28
    i32.store offset=412
    local.get 2
    i32.const 110267
    i32.store offset=408
    local.get 2
    local.get 2
    i64.load offset=408 align=4
    i64.store offset=216
    local.get 2
    i32.const 264
    i32.add
    local.get 0
    i32.const 0
    i32.const 110494
    i32.const 0
    local.get 1
    local.get 2
    i32.const 216
    i32.add
    call $fn_430
    local.get 2
    i32.const 28
    i32.store offset=412
    local.get 2
    i32.const 110238
    i32.store offset=408
    local.get 2
    local.get 2
    i64.load offset=408 align=4
    i64.store offset=208
    local.get 2
    i32.const 260
    i32.add
    local.get 0
    i32.const 0
    i32.const 110494
    i32.const 0
    local.get 1
    local.get 2
    i32.const 208
    i32.add
    call $fn_430
    local.get 2
    local.get 2
    i32.load offset=264
    i32.const 8
    i32.add
    i32.store offset=192
    local.get 2
    local.get 2
    i32.load offset=260
    i32.const 8
    i32.add
    i32.store offset=196
    local.get 3
    i32.const 97922
    local.get 2
    i32.const 192
    i32.add
    call $fn_291
    local.get 1
    i32.load offset=8
    i32.load8_u offset=40
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 3
      i32.const 98609
      call $fn_224
    end
    local.get 3
    i32.const 82474
    call $fn_224
    local.get 2
    i32.const 105455
    i32.store offset=176
    local.get 2
    i32.const 256
    i32.add
    i32.const 109327
    local.get 2
    i32.const 176
    i32.add
    call $fn_373
    local.get 2
    i32.const 27
    i32.store offset=412
    local.get 2
    i32.const 109547
    i32.store offset=408
    local.get 2
    local.get 2
    i64.load offset=408 align=4
    i64.store offset=168
    local.get 2
    i32.const 252
    i32.add
    local.get 0
    i32.const 1
    i32.const 110494
    i32.const 0
    local.get 1
    local.get 2
    i32.const 168
    i32.add
    call $fn_430
    local.get 2
    i32.const 27
    i32.store offset=412
    local.get 2
    i32.const 109519
    i32.store offset=408
    local.get 2
    local.get 2
    i64.load offset=408 align=4
    i64.store offset=160
    local.get 2
    i32.const 248
    i32.add
    local.get 0
    i32.const 1
    i32.const 110494
    i32.const 0
    local.get 1
    local.get 2
    i32.const 160
    i32.add
    call $fn_430
    local.get 2
    i32.const 27
    i32.store offset=412
    local.get 2
    i32.const 109575
    i32.store offset=408
    local.get 2
    local.get 2
    i64.load offset=408 align=4
    i64.store offset=152
    local.get 2
    i32.const 244
    i32.add
    local.get 0
    i32.const 1
    i32.const 110494
    i32.const 0
    local.get 1
    local.get 2
    i32.const 152
    i32.add
    call $fn_430
    local.get 2
    i32.const 27
    i32.store offset=412
    local.get 2
    i32.const 109491
    i32.store offset=408
    local.get 2
    local.get 2
    i64.load offset=408 align=4
    i64.store offset=144
    local.get 2
    i32.const 240
    i32.add
    local.get 0
    i32.const 1
    i32.const 110494
    i32.const 0
    local.get 1
    local.get 2
    i32.const 144
    i32.add
    call $fn_430
    local.get 2
    local.get 2
    i32.load offset=252
    i32.const 8
    i32.add
    i32.store offset=128
    local.get 3
    i32.const 83945
    local.get 2
    i32.const 128
    i32.add
    call $fn_291
    local.get 2
    local.get 2
    i32.load offset=256
    i32.const 8
    i32.add
    i32.store offset=112
    local.get 3
    i32.const 83672
    local.get 2
    i32.const 112
    i32.add
    call $fn_291
    local.get 3
    i32.const 90163
    call $fn_224
    local.get 2
    local.get 2
    i32.load offset=248
    i32.const 8
    i32.add
    i32.store offset=96
    local.get 3
    i32.const 83951
    local.get 2
    i32.const 96
    i32.add
    call $fn_291
    local.get 2
    local.get 2
    i32.load offset=256
    i32.const 8
    i32.add
    i32.store offset=80
    local.get 3
    i32.const 83659
    local.get 2
    i32.const 80
    i32.add
    call $fn_291
    local.get 3
    i32.const 93383
    call $fn_224
    local.get 3
    i32.const 90144
    call $fn_224
    local.get 2
    local.get 2
    i32.load offset=244
    i32.const 8
    i32.add
    i32.store offset=64
    local.get 3
    i32.const 83951
    local.get 2
    i32.const -64
    i32.sub
    call $fn_291
    local.get 2
    local.get 2
    i32.load offset=256
    i32.const 8
    i32.add
    i32.store offset=48
    local.get 3
    i32.const 83664
    local.get 2
    i32.const 48
    i32.add
    call $fn_291
    local.get 3
    i32.const 90182
    call $fn_224
    local.get 2
    local.get 2
    i32.load offset=240
    i32.const 8
    i32.add
    i32.store offset=32
    local.get 3
    i32.const 83951
    local.get 2
    i32.const 32
    i32.add
    call $fn_291
    local.get 2
    local.get 2
    i32.load offset=256
    i32.const 8
    i32.add
    i32.store offset=16
    local.get 3
    i32.const 83677
    local.get 2
    i32.const 16
    i32.add
    call $fn_291
    local.get 3
    i32.const 93348
    call $fn_224
    local.get 3
    i32.const 92630
    call $fn_224
    local.get 6
    local.get 5
    local.get 5
    i32.load
    i32.const 12
    i32.sub
    i32.load
    i32.add
    i32.const 60675
    call $fn_994
    local.get 5
    i32.load
    i32.const 12
    i32.sub
    i32.load
    local.set 7
    local.get 6
    i32.load
    local.set 9
    block (result i32)  ;; label = @1
      local.get 8
      i32.load8_u offset=52
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 2
        local.get 2
        i32.const 272
        i32.add
        i32.store offset=232
        i32.const 3
        local.set 6
        local.get 2
        i32.const 232
        i32.add
        br 1 (;@1;)
      end
      local.get 2
      local.get 2
      i32.const 352
      i32.add
      i32.store offset=224
      i32.const 2
      local.set 6
      local.get 2
      i32.const 224
      i32.add
    end
    local.tee 8
    local.get 6
    i32.store offset=4
    local.get 3
    i32.load
    local.set 6
    local.get 2
    local.get 8
    i64.load align=4
    i64.store offset=8
    local.get 5
    local.get 7
    i32.add
    i32.const 20
    local.get 9
    i32.const 8
    i32.add
    local.get 2
    i32.const 8
    i32.add
    local.get 6
    i32.const 8
    i32.add
    call $fn_2826
    local.get 2
    i32.const 240
    i32.add
    call $fn_209
    drop
    local.get 2
    i32.const 244
    i32.add
    call $fn_209
    drop
    local.get 2
    i32.const 248
    i32.add
    call $fn_209
    drop
    local.get 2
    i32.const 252
    i32.add
    call $fn_209
    drop
    local.get 2
    i32.const 256
    i32.add
    call $fn_209
    drop
    local.get 2
    i32.const 260
    i32.add
    call $fn_209
    drop
    local.get 2
    i32.const 264
    i32.add
    call $fn_209
    drop
    local.get 3
    call $fn_209
    drop
    local.get 2
    i32.const 340
    i32.add
    call $fn_209
    drop
    local.get 2
    i32.const 336
    i32.add
    call $fn_209
    drop
    local.get 2
    i32.const 332
    i32.add
    call $fn_209
    drop
    local.get 2
    i32.const 316
    i32.add
    call $fn_209
    drop
    local.get 2
    i32.const 312
    i32.add
    call $fn_209
    drop
    local.get 2
    i32.const 308
    i32.add
    call $fn_209
    drop
    local.get 2
    i32.const 292
    i32.add
    call $fn_209
    drop
    local.get 2
    i32.const 288
    i32.add
    call $fn_209
    drop
    local.get 2
    i32.const 272
    i32.add
    i32.const 12
    i32.or
    call $fn_209
    drop
    local.get 2
    i32.const 396
    i32.add
    call $fn_209
    drop
    local.get 2
    i32.const 392
    i32.add
    call $fn_209
    drop
    local.get 2
    i32.const 388
    i32.add
    call $fn_209
    drop
    local.get 2
    i32.const 372
    i32.add
    call $fn_209
    drop
    local.get 2
    i32.const 368
    i32.add
    call $fn_209
    drop
    local.get 2
    i32.const 352
    i32.add
    i32.const 12
    i32.or
    call $fn_209
    drop
    local.get 2
    i32.const 416
    i32.add
    global.set 0
    local.get 1
    i32.load
    local.set 2
    local.get 0
    local.get 1
    i32.load offset=4
    local.tee 5
    local.get 1
    i32.load offset=12
    local.tee 3
    i32.const 2
    i32.const 21
    i32.const 25297
    i32.const 1
    i32.const 0
    i32.const 0
    local.get 5
    i32.load
    i32.load offset=52
    call_indirect (type 15)
    local.tee 6
    i32.store offset=24
    local.get 5
    local.get 6
    local.get 5
    i32.load
    i32.load offset=12
    call_indirect (type 3)
    local.set 8
    i32.const 0
    local.set 6
    local.get 3
    i32.load8_u offset=52
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 0
      local.get 5
      local.get 3
      i32.const 2
      i32.const 21
      i32.const 69863
      i32.const 1
      i32.const 0
      i32.const 0
      local.get 5
      i32.load
      i32.load offset=52
      call_indirect (type 15)
      local.tee 0
      i32.store offset=20
      local.get 5
      local.get 0
      local.get 5
      i32.load
      i32.load offset=12
      call_indirect (type 3)
      local.set 6
    end
    local.get 2
    i32.load
    i32.const 12
    i32.sub
    i32.load
    local.get 1
    i32.load offset=24
    local.set 1
    local.get 4
    local.get 8
    i32.store offset=68
    local.get 4
    local.get 1
    i32.store offset=64
    local.get 2
    i32.add
    i32.const 94917
    local.get 4
    i32.const -64
    i32.sub
    call $fn_213
    local.get 2
    local.get 2
    i32.load
    i32.const 12
    i32.sub
    i32.load
    i32.add
    i32.const 101651
    i32.const 0
    call $fn_213
    local.get 3
    i32.load8_u offset=52
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 2
      i32.load
      i32.const 12
      i32.sub
      i32.load
      local.get 4
      local.get 6
      i32.store offset=48
      local.get 2
      i32.add
      i32.const 84010
      local.get 4
      i32.const 48
      i32.add
      call $fn_213
    end
    local.get 2
    local.get 2
    i32.load
    i32.const 12
    i32.sub
    i32.load
    i32.add
    i32.const 90201
    i32.const 0
    call $fn_213
    local.get 2
    i32.load
    i32.const 12
    i32.sub
    i32.load
    local.get 4
    local.get 3
    i32.load offset=48
    i32.store offset=32
    local.get 2
    i32.add
    i32.const 23812
    local.get 4
    i32.const 32
    i32.add
    call $fn_213
    local.get 2
    local.get 2
    i32.load
    i32.const 12
    i32.sub
    i32.load
    i32.add
    i32.const 115020
    i32.const 0
    call $fn_213
    block  ;; label = @1
      local.get 3
      i32.load offset=44
      if  ;; label = @2
        local.get 2
        local.get 2
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        local.tee 0
        i32.load offset=300
        local.tee 1
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 1
        local.get 0
        i32.load offset=88
        i32.ge_s
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=84
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        i32.const 111363
        call $fn_224
      end
      local.get 2
      i32.load
      i32.const 12
      i32.sub
      i32.load
      local.get 3
      i32.load8_u offset=52
      local.set 5
      local.get 4
      local.get 4
      i32.load offset=76
      i32.const 8
      i32.add
      local.tee 0
      i32.store offset=16
      local.get 4
      i32.const 105470
      i32.store offset=20
      local.get 4
      local.get 0
      i32.store offset=24
      local.get 4
      i32.const 105466
      i32.store offset=28
      local.get 4
      local.get 0
      i32.store
      local.get 4
      i32.const 105478
      i32.store offset=4
      local.get 4
      local.get 0
      i32.store offset=8
      local.get 4
      i32.const 105474
      i32.store offset=12
      local.get 2
      i32.add
      i32.const 110698
      i32.const 110621
      local.get 5
      select
      local.get 4
      call $fn_213
      local.get 3
      i32.load offset=44
      if  ;; label = @2
        local.get 2
        local.get 2
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        local.tee 0
        i32.load offset=300
        local.tee 1
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 1
        local.get 0
        i32.load offset=88
        i32.ge_s
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=84
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        i32.const 111313
        call $fn_224
      end
      local.get 2
      local.get 2
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      local.tee 0
      i32.load offset=300
      local.tee 1
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=84
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      i32.const 84993
      call $fn_224
      local.get 2
      local.get 2
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      local.tee 0
      i32.load offset=300
      local.tee 1
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=84
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      i32.const 89211
      call $fn_224
      local.get 3
      i32.load8_u offset=52
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 2
        local.get 2
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        local.tee 0
        i32.load offset=300
        local.tee 1
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 1
        local.get 0
        i32.load offset=88
        i32.ge_s
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=84
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        i32.const 100304
        call $fn_224
      end
      local.get 2
      local.get 2
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      local.tee 0
      i32.load offset=300
      local.tee 1
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=84
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      i32.const 23794
      call $fn_224
      local.get 3
      i32.load offset=44
      i32.eqz
      if  ;; label = @2
        local.get 2
        local.get 2
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        i32.const 98874
        i32.const 0
        call $fn_213
      end
      local.get 2
      local.get 2
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      i32.const 95028
      i32.const 0
      call $fn_213
      local.get 2
      local.get 2
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      i32.const 98004
      i32.const 0
      call $fn_213
      local.get 4
      i32.const 76
      i32.add
      call $fn_209
      drop
      local.get 4
      i32.const 80
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 12044
  ;; Public source: ColorTableEffect::onMakeProgramImpl() const::Impl::emitCode(GrFragmentProcessor::ProgramImpl::EmitArgs&) | src/gpu/ganesh/effects/GrColorTableEffect.cpp | match: exact
  ;; Initial table slot: 8556
  (func $fn_12044 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 96
    i32.sub
    local.tee 2
    global.set 0
    local.get 1
    i32.load
    local.set 3
    local.get 2
    i64.const 0
    i64.store offset=56
    local.get 2
    i64.const 0
    i64.store offset=88 align=4
    local.get 2
    i32.const 84
    i32.add
    local.tee 4
    local.get 0
    i32.const 1
    i32.const 0
    i32.const 0
    local.get 1
    local.get 2
    i32.const 56
    i32.add
    call $fn_430
    local.get 2
    i32.const 19
    i32.store offset=92
    local.get 2
    i32.const 110218
    i32.store offset=88
    local.get 2
    local.get 2
    i64.load offset=88 align=4
    i64.store offset=48
    local.get 2
    i32.const 80
    i32.add
    local.tee 5
    local.get 0
    i32.const 0
    i32.const 0
    i32.const 0
    local.get 1
    local.get 2
    i32.const 48
    i32.add
    call $fn_430
    local.get 2
    i32.const 19
    i32.store offset=92
    local.get 2
    i32.const 110198
    i32.store offset=88
    local.get 2
    local.get 2
    i64.load offset=88 align=4
    i64.store offset=40
    local.get 2
    i32.const 76
    i32.add
    local.tee 6
    local.get 0
    i32.const 0
    i32.const 0
    i32.const 0
    local.get 1
    local.get 2
    i32.const 40
    i32.add
    call $fn_430
    local.get 2
    i32.const 19
    i32.store offset=92
    local.get 2
    i32.const 110178
    i32.store offset=88
    local.get 2
    local.get 2
    i64.load offset=88 align=4
    i64.store offset=32
    local.get 2
    i32.const 72
    i32.add
    local.tee 7
    local.get 0
    i32.const 0
    i32.const 0
    i32.const 0
    local.get 1
    local.get 2
    i32.const 32
    i32.add
    call $fn_430
    local.get 2
    i32.const 19
    i32.store offset=92
    local.get 2
    i32.const 110158
    i32.store offset=88
    local.get 2
    local.get 2
    i64.load offset=88 align=4
    i64.store offset=24
    local.get 2
    i32.const 68
    i32.add
    local.tee 8
    local.get 0
    i32.const 0
    i32.const 0
    i32.const 0
    local.get 1
    local.get 2
    i32.const 24
    i32.add
    call $fn_430
    local.get 3
    i32.load
    i32.const 12
    i32.sub
    i32.load
    local.get 2
    local.get 2
    i32.load offset=80
    i32.const 8
    i32.add
    i32.store offset=16
    local.get 2
    local.get 2
    i32.load offset=84
    i32.const 8
    i32.add
    i32.store
    local.get 2
    local.get 2
    i32.load offset=76
    i32.const 8
    i32.add
    i32.store offset=4
    local.get 2
    local.get 2
    i32.load offset=72
    i32.const 8
    i32.add
    i32.store offset=8
    local.get 2
    local.get 2
    i32.load offset=68
    i32.const 8
    i32.add
    i32.store offset=12
    local.get 3
    i32.add
    i32.const 119603
    local.get 2
    call $fn_213
    local.get 8
    call $fn_209
    drop
    local.get 7
    call $fn_209
    drop
    local.get 6
    call $fn_209
    drop
    local.get 5
    call $fn_209
    drop
    local.get 4
    call $fn_209
    drop
    local.get 2
    i32.const 96
    i32.add
    global.set 0)
  ;; Function 12045
  ;; Public source: ColorTableEffect::clone() const | src/gpu/ganesh/effects/GrColorTableEffect.cpp | match: exact
  ;; Initial table slot: 8551
  (func $fn_12045 (type 1) (param i32) (result i32)
    (local i32 i32)
    i32.const 44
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
    i32.const 1848196
    i32.store
    local.get 1)
  ;; Function 12046
  ;; Public source: ColorTableEffect::name() const | src/gpu/ganesh/effects/GrColorTableEffect.cpp | match: exact
  ;; Initial table slot: 8550
  (func $fn_12046 (type 1) (param i32) (result i32)
    i32.const 31637)
  ;; Function 12047
  ;; Public source: ColorTableEffect::onMakeProgramImpl() const | src/gpu/ganesh/effects/GrColorTableEffect.cpp | match: exact
  ;; Initial table slot: 8552
  (func $fn_12047 (type 1) (param i32) (result i32)
    i32.const 20
    call $allocate_or_abort_207
    local.tee 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=8
    local.get 0
    i32.const 0
    i32.store offset=16
    local.get 0
    i32.const 1837868
    i32.store
    local.get 0
    i32.const 4
    i32.add
    i32.const 1853300
    i32.store
    local.get 0
    i32.const 1
    i32.store offset=16
    local.get 0
    i64.const 0
    i64.store offset=8 align=4
    local.get 0
    i32.const 1848236
    i32.store
    local.get 0)
  ;; Function 12048
  ;; Initial table slot: 8548
  (func $fn_12048 (type 0) (param i32)
    (local i32 i32)
    i32.const 1870440
    i32.load
    local.tee 0
    if  ;; label = @1
      loop  ;; label = @2
        local.get 0
        i32.load offset=4
        local.get 0
        i32.const 16
        i32.add
        call $fn_246
        local.get 0
        i32.load offset=8
        local.set 1
        local.get 0
        i32.const 0
        i32.store offset=8
        local.get 1
        if  ;; label = @3
          local.get 1
          call $free_if_nonzero_208
        end
        local.get 0
        call $free
        local.tee 0
        br_if 0 (;@2;)
      end
    end
    i32.const 1870416
    call $fn_339
    drop)
  ;; Function 12049
  ;; Public source: portable::cmpne_4_ints(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 723
  (func $fn_12049 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.get 12
    v128.load offset=64
    i32x4.ne
    v128.store
    local.get 12
    local.get 12
    v128.load offset=16
    local.get 12
    v128.load offset=80
    i32x4.ne
    v128.store offset=16
    local.get 12
    local.get 12
    v128.load offset=32
    local.get 12
    v128.load offset=96
    i32x4.ne
    v128.store offset=32
    local.get 12
    local.get 12
    v128.load offset=48
    local.get 12
    v128.load offset=112
    i32x4.ne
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
  ;; Function 12050
  ;; Public source: std::__2::__function::__func<skgpu::ganesh::SurfaceContext::transferPixels(GrColorType, SkIRect const&)::$_0, std::__2::allocator<skgpu::ganesh::SurfaceContext::transferPixels(GrColorType, SkIRect const&)::$_0>, void (void*, void const*)>::operator()(void*&&, void const*&&) | src/gpu/ganesh/SurfaceContext.cpp | match: likely
  ;; Initial table slot: 8547
  (func $fn_12050 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 144
    i32.sub
    local.tee 3
    global.set 0
    local.get 2
    i32.load
    local.set 2
    local.get 1
    i32.load
    local.set 1
    local.get 3
    i32.const 60
    i32.add
    local.get 0
    i32.const 4
    i32.add
    call $fn_347
    local.set 6
    local.get 0
    i32.load offset=12
    local.tee 4
    i32.const 37
    i32.lt_u
    if  ;; label = @1
      local.get 4
      i32.const 2
      i32.shl
      i32.const 873876
      i32.add
      i32.load
      local.set 4
      local.get 0
      i32.load offset=20
      local.set 5
      local.get 3
      i32.const 84
      i32.add
      local.get 3
      i32.const 24
      i32.add
      local.tee 7
      local.get 6
      call $fn_347
      local.tee 8
      local.get 1
      local.get 4
      local.get 5
      i32.mul
      call $fn_742
      local.set 1
      local.get 8
      call $fn_251
      local.get 3
      local.get 0
      i32.const 28
      i32.add
      call $fn_347
      local.set 4
      local.get 0
      i32.load offset=52
      local.set 0
      local.get 7
      local.get 3
      i32.const 120
      i32.add
      local.get 4
      call $fn_347
      local.tee 5
      local.get 2
      local.get 0
      call $fn_742
      local.set 2
      local.get 5
      call $fn_251
      local.get 1
      local.get 2
      i32.const 0
      call $fn_1421
      drop
      block  ;; label = @2
        local.get 2
        i32.load offset=32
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
        local.tee 5
        if  ;; label = @3
          local.get 0
          i32.load offset=12
          local.get 0
          i32.load offset=8
          local.get 5
          call_indirect (type 2)
        end
        local.get 0
        call $free
      end
      local.get 2
      i32.const 8
      i32.add
      call $fn_251
      local.get 4
      call $fn_251
      block  ;; label = @2
        local.get 1
        i32.load offset=32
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
        local.tee 2
        if  ;; label = @3
          local.get 0
          i32.load offset=12
          local.get 0
          i32.load offset=8
          local.get 2
          call_indirect (type 2)
        end
        local.get 0
        call $free
      end
      local.get 1
      i32.const 8
      i32.add
      call $fn_251
      local.get 6
      call $fn_251
      local.get 3
      i32.const 144
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 12051
  ;; Public source: std::__2::__function::__func<skgpu::ganesh::SurfaceContext::transferPixels(GrColorType, SkIRect const&)::$_0, std::__2::allocator<skgpu::ganesh::SurfaceContext::transferPixels(GrColorType, SkIRect const&)::$_0>, void (void*, void const*)>::destroy_deallocate() | src/gpu/ganesh/SurfaceContext.cpp | match: exact
  ;; Initial table slot: 8546
  (func $fn_12051 (type 0) (param i32)
    local.get 0
    i32.const 28
    i32.add
    call $fn_251
    local.get 0
    i32.const 4
    i32.add
    call $fn_251
    local.get 0
    call $free)
  ;; Function 12052
  ;; Public source: std::__2::__function::__func<skgpu::ganesh::SurfaceContext::transferPixels(GrColorType, SkIRect const&)::$_0, std::__2::allocator<skgpu::ganesh::SurfaceContext::transferPixels(GrColorType, SkIRect const&)::$_0>, void (void*, void const*)>::destroy() | src/gpu/ganesh/SurfaceContext.cpp | match: likely
  ;; Initial table slot: 8545
  (func $fn_12052 (type 0) (param i32)
    local.get 0
    i32.const 28
    i32.add
    call $fn_251
    local.get 0
    i32.const 4
    i32.add
    call $fn_251)
  ;; Function 12053
  ;; Public source: std::__2::__function::__func<skgpu::ganesh::SurfaceContext::transferPixels(GrColorType, SkIRect const&)::$_0, std::__2::allocator<skgpu::ganesh::SurfaceContext::transferPixels(GrColorType, SkIRect const&)::$_0>, void (void*, void const*)>::__clone(std::__2::__function::__base<void (void*, void const*)>*) const | src/gpu/ganesh/SurfaceContext.cpp | match: likely
  ;; Initial table slot: 8544
  (func $fn_12053 (type 2) (param i32 i32)
    local.get 1
    i32.const 1848160
    i32.store
    local.get 1
    i32.const 4
    i32.add
    local.get 0
    i32.const 4
    i32.add
    call $fn_347
    drop
    local.get 1
    i32.const 28
    i32.add
    local.get 0
    i32.const 28
    i32.add
    call $fn_347
    drop
    local.get 1
    local.get 0
    i32.load offset=52
    i32.store offset=52)
  ;; Function 12054
  ;; Public source: std::__2::__function::__func<skgpu::ganesh::SurfaceContext::transferPixels(GrColorType, SkIRect const&)::$_0, std::__2::allocator<skgpu::ganesh::SurfaceContext::transferPixels(GrColorType, SkIRect const&)::$_0>, void (void*, void const*)>::__clone() const | src/gpu/ganesh/SurfaceContext.cpp | match: likely
  ;; Initial table slot: 8543
  (func $fn_12054 (type 1) (param i32) (result i32)
    (local i32)
    i32.const 56
    call $allocate_or_abort_207
    local.tee 1
    i32.const 1848160
    i32.store
    local.get 1
    i32.const 4
    i32.add
    local.get 0
    i32.const 4
    i32.add
    call $fn_347
    drop
    local.get 1
    i32.const 28
    i32.add
    local.get 0
    i32.const 28
    i32.add
    call $fn_347
    drop
    local.get 1
    local.get 0
    i32.load offset=52
    i32.store offset=52
    local.get 1)
  ;; Function 12055
  ;; Public source: std::__2::__function::__func<skgpu::ganesh::SurfaceContext::transferPixels(GrColorType, SkIRect const&)::$_0, std::__2::allocator<skgpu::ganesh::SurfaceContext::transferPixels(GrColorType, SkIRect const&)::$_0>, void (void*, void const*)>::~__func() | match: likely
  ;; Initial table slot: 8542
  (func $fn_12055 (type 0) (param i32)
    local.get 0
    i32.const 1848160
    i32.store
    local.get 0
    i32.const 28
    i32.add
    call $fn_251
    local.get 0
    i32.const 4
    i32.add
    call $fn_251
    local.get 0
    call $free)
  ;; Function 12056
  ;; Public source: std::__2::__function::__func<skgpu::ganesh::SurfaceContext::transferPixels(GrColorType, SkIRect const&)::$_0, std::__2::allocator<skgpu::ganesh::SurfaceContext::transferPixels(GrColorType, SkIRect const&)::$_0>, void (void*, void const*)>::~__func() | src/gpu/ganesh/SurfaceContext.cpp | match: likely
  ;; Initial table slot: 8541
  (func $fn_12056 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 1848160
    i32.store
    local.get 0
    i32.const 28
    i32.add
    call $fn_251
    local.get 0
    i32.const 4
    i32.add
    call $fn_251
    local.get 0)
  ;; Function 12057
  ;; Public source: portable::cmpne_3_ints(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 722
  (func $fn_12057 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.get 12
    v128.load offset=48
    i32x4.ne
    v128.store
    local.get 12
    local.get 12
    v128.load offset=16
    local.get 12
    v128.load offset=64
    i32x4.ne
    v128.store offset=16
    local.get 12
    local.get 12
    v128.load offset=32
    local.get 12
    v128.load offset=80
    i32x4.ne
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
  ;; Function 12058
  ;; Public source: skgpu::TAsyncReadResult<GrGpuBuffer, GrDirectContext::DirectContextID, skgpu::ganesh::SurfaceContext::PixelTransferResult>::rowBytes(int) const | src/gpu/ganesh/SurfaceContext.cpp | match: exact
  ;; Initial table slot: 8540
  (func $fn_12058 (type 3) (param i32 i32) (result i32)
    block  ;; label = @1
      local.get 1
      i32.const 0
      i32.ge_s
      if  ;; label = @2
        local.get 1
        local.get 0
        i32.load offset=56
        i32.lt_s
        br_if 1 (;@1;)
      end
      unreachable
    end
    local.get 0
    i32.load offset=52
    local.get 1
    i32.const 12
    i32.mul
    i32.add
    i32.load offset=8)
  ;; Function 12059
  ;; Public source: skgpu::TAsyncReadResult<GrGpuBuffer, GrDirectContext::DirectContextID, skgpu::ganesh::SurfaceContext::PixelTransferResult>::data(int) const | src/gpu/ganesh/SurfaceContext.cpp | match: exact
  ;; Initial table slot: 8539
  (func $fn_12059 (type 3) (param i32 i32) (result i32)
    block  ;; label = @1
      local.get 1
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      i32.load offset=56
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=52
      local.get 1
      i32.const 12
      i32.mul
      i32.add
      local.tee 0
      i32.load offset=4
      local.tee 1
      if  ;; label = @2
        local.get 1
        call $fn_1279
        return
      end
      local.get 0
      i32.load
      i32.load offset=12
      return
    end
    unreachable)
  ;; Function 12060
  ;; Public source: skgpu::TAsyncReadResult<GrGpuBuffer, GrDirectContext::DirectContextID, skgpu::ganesh::SurfaceContext::PixelTransferResult>::~TAsyncReadResult() | match: likely
  ;; Initial table slot: 8537
  (func $fn_12060 (type 0) (param i32)
    local.get 0
    call $fn_6139
    call $free)
  ;; Function 12061
  ;; Initial table slot: 8534
  (func $fn_12061 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.const 1848112
    i32.store
    local.get 0
    i32.const 20
    i32.add
    call $fn_251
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
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0
    call $free)
  ;; Function 12062
  ;; Public source: portable::cmpne_2_ints(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 721
  (func $fn_12062 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.get 12
    v128.load offset=32
    i32x4.ne
    v128.store
    local.get 12
    local.get 12
    v128.load offset=16
    local.get 12
    v128.load offset=48
    i32x4.ne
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
  ;; Function 12063
  ;; Public source: portable::cmpne_int(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 720
  (func $fn_12063 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.get 12
    v128.load offset=16
    i32x4.ne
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
  ;; Function 12064
  ;; Public source: portable::cmpne_n_ints(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 719
  (func $fn_12064 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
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
      i32x4.ne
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
  ;; Function 12065
  ;; Public source: portable::cmpne_imm_int(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 718
  (func $fn_12065 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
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
    i32x4.ne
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
  ;; Function 12066
  ;; Initial table slot: 8528
  (func $fn_12066 (type 0) (param i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 144
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    i32.load offset=4
    local.set 3
    local.get 2
    i32.const 12
    i32.add
    local.tee 1
    i64.const 0
    i64.store align=4
    local.get 1
    i64.const 0
    i64.store offset=12 align=4
    local.get 1
    i32.const 0
    i32.store offset=8
    local.get 1
    i64.const 0
    i64.store offset=20 align=4
    local.get 1
    i32.const 0
    i32.store offset=28
    local.get 1
    local.get 2
    local.get 3
    i32.const 4
    i32.add
    i32.store offset=44
    local.get 2
    i32.const 48
    i32.add
    call $fn_728
    local.get 2
    i32.const 96
    i32.add
    call $fn_1390
    local.get 2
    i32.const 4
    i32.add
    local.tee 1
    local.get 0
    i32.load offset=4
    i32.load offset=52
    call $fn_2767
    if  ;; label = @1
      local.get 1
      local.get 0
      i32.load offset=4
      i32.load offset=52
      local.tee 1
      i32.const 56
      i32.add
      local.get 1
      i32.const 16
      i32.add
      local.get 1
      i32.load8_u offset=240
      call $fn_6255
    end
    local.get 0
    i32.load offset=4
    local.tee 0
    local.get 0
    i32.load
    i32.load offset=8
    call_indirect (type 0)
    local.get 0
    i32.const 1
    i32.atomic.rmw.add offset=36
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 0
      i32.const 36
      i32.add
      i32.const 1
      call $fn_255
    end
    call $fn_567
    i32.const 916276
    i32.store
    local.get 2
    i32.const 60
    i32.add
    call $fn_211
    drop
    call $fn_790
    local.get 2
    i32.const 144
    i32.add
    global.set 0)
  ;; Function 12067
  ;; Initial table slot: 8525
  (func $fn_12067 (type 2) (param i32 i32)
    local.get 1
    local.get 0
    i32.load offset=4
    i32.store offset=4
    local.get 1
    i32.const 1848076
    i32.store)
  ;; Function 12068
  ;; Initial table slot: 8524
  (func $fn_12068 (type 1) (param i32) (result i32)
    (local i32)
    i32.const 8
    call $allocate_or_abort_207
    local.tee 1
    local.get 0
    i32.load offset=4
    i32.store offset=4
    local.get 1
    i32.const 1848076
    i32.store
    local.get 1)
  ;; Function 12069
  ;; Public source: portable::cmpne_4_floats(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 717
  (func $fn_12069 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.get 12
    v128.load offset=64
    f32x4.ne
    v128.store
    local.get 12
    local.get 12
    v128.load offset=16
    local.get 12
    v128.load offset=80
    f32x4.ne
    v128.store offset=16
    local.get 12
    local.get 12
    v128.load offset=32
    local.get 12
    v128.load offset=96
    f32x4.ne
    v128.store offset=32
    local.get 12
    local.get 12
    v128.load offset=48
    local.get 12
    v128.load offset=112
    f32x4.ne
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
  ;; Function 12070
  ;; Initial table slot: 8522
  (func $fn_12070 (type 0) (param i32)
    local.get 0
    i32.const 52
    i32.add
    call $fn_3732)
  ;; Function 12071
  ;; Initial table slot: 8521
  (func $fn_12071 (type 0) (param i32)
    local.get 0
    i32.const 1848056
    i32.store
    local.get 0
    i32.load8_u offset=49
    i32.eqz
    if  ;; label = @1
      local.get 0
      i32.const 1
      i32.atomic.rmw.sub offset=36
      i32.const 0
      i32.le_s
      if  ;; label = @2
        local.get 0
        i32.const 36
        i32.add
        call $fn_253
      end
      local.get 0
      i32.const 1
      i32.store8 offset=49
    end
    local.get 0
    i32.const 52
    i32.add
    call $fn_3732
    local.get 0
    i32.const 1844140
    i32.store
    local.get 0
    i32.load8_u offset=49
    i32.eqz
    if  ;; label = @1
      local.get 0
      i32.const 1
      i32.atomic.rmw.sub offset=36
      i32.const 0
      i32.le_s
      if  ;; label = @2
        local.get 0
        i32.const 36
        i32.add
        call $fn_253
      end
      local.get 0
      i32.const 1
      i32.store8 offset=49
    end
    local.get 0
    i32.const 36
    i32.add
    call $fn_339
    drop
    local.get 0
    i32.const 4
    i32.add
    call $fn_790
    local.get 0
    call $free)
  ;; Function 12072
  ;; Initial table slot: 8520
  (func $fn_12072 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 1848056
    i32.store
    local.get 0
    i32.load8_u offset=49
    i32.eqz
    if  ;; label = @1
      local.get 0
      i32.const 1
      i32.atomic.rmw.sub offset=36
      i32.const 0
      i32.le_s
      if  ;; label = @2
        local.get 0
        i32.const 36
        i32.add
        call $fn_253
      end
      local.get 0
      i32.const 1
      i32.store8 offset=49
    end
    local.get 0
    i32.const 52
    i32.add
    call $fn_3732
    local.get 0
    i32.const 1844140
    i32.store
    local.get 0
    i32.load8_u offset=49
    i32.eqz
    if  ;; label = @1
      local.get 0
      i32.const 1
      i32.atomic.rmw.sub offset=36
      i32.const 0
      i32.le_s
      if  ;; label = @2
        local.get 0
        i32.const 36
        i32.add
        call $fn_253
      end
      local.get 0
      i32.const 1
      i32.store8 offset=49
    end
    local.get 0
    i32.const 36
    i32.add
    call $fn_339
    drop
    local.get 0
    i32.const 4
    i32.add
    call $fn_790
    local.get 0)
  ;; Function 12073
  ;; Initial table slot: 8516
  (func $fn_12073 (type 1) (param i32) (result i32)
    i32.const 70948)
  ;; Function 12074
  ;; Initial table slot: 8518
  (func $fn_12074 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 f32 f32 f32 i64 v128)
    global.get 0
    i32.const 336
    i32.sub
    local.tee 3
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
      local.get 3
      i32.const 48
      i32.add
      i32.const 55093
      call $fn_236
      local.tee 2
      call $fn_352
      local.get 2
      call $fn_209
      drop
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=8
      i32.eqz
      if  ;; label = @2
        i32.const 0
        local.set 2
        br 1 (;@1;)
      end
      i32.const 1
      local.set 12
      local.get 1
      i32.load offset=28
      local.tee 2
      i32.load8_u offset=4
      i32.const 1
      i32.shr_u
      local.get 2
      i32.load8_u offset=55
      local.get 2
      i32.load8_u offset=52
      i32.const 4
      i32.eq
      select
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 2
        i32.const 56
        i32.add
        local.get 1
        i32.load offset=24
        i32.const 0
        call $fn_1837
        local.set 12
      end
      local.get 3
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=304 align=8
      local.get 3
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=288 align=8
      local.get 3
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=272 align=8
      i32.const 0
      local.set 2
      block  ;; label = @2
        local.get 12
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load8_u offset=12
        i32.const 1
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=24
        local.tee 7
        i32.load offset=36
        local.tee 5
        i32.const 128
        i32.and
        if  ;; label = @3
          local.get 7
          local.get 7
          call $fn_252
          local.tee 5
          i32.store offset=36
        end
        local.get 5
        i32.const 16
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=28
        call $fn_861
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=32
        i32.const 1
        i32.eq
        local.set 2
      end
      local.get 1
      i32.load offset=12
      local.set 8
      local.get 1
      i32.load offset=16
      local.set 4
      local.get 1
      i32.load offset=28
      local.set 10
      local.get 1
      i32.load offset=24
      local.set 11
      local.get 3
      i32.const 304
      i32.add
      local.set 5
      local.get 3
      i32.const 288
      i32.add
      local.set 6
      local.get 3
      i32.const 272
      i32.add
      local.set 9
      global.get 0
      i32.const 48
      i32.sub
      local.tee 7
      global.set 0
      block  ;; label = @2
        local.get 4
        if  ;; label = @3
          local.get 7
          i32.const 32
          i32.add
          local.get 4
          local.get 4
          i32.load
          i32.load offset=8
          call_indirect (type 2)
          br 1 (;@2;)
        end
        local.get 7
        local.get 8
        i32.load offset=8
        i64.load offset=120
        local.tee 22
        i64.store32 offset=40
        local.get 7
        i64.const 0
        i64.store offset=32 align=4
        local.get 7
        local.get 22
        i64.const 32
        i64.shr_u
        i64.store32 offset=44
      end
      local.get 9
      local.get 7
      v128.load offset=32 align=4
      v128.store align=4
      local.get 7
      i32.const 32
      i32.add
      local.tee 4
      local.get 10
      call $fn_3348
      block (result i32)  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 7
              f32.load offset=32
              local.get 7
              f32.load offset=40
              f32.lt
              i32.eqz
              br_if 0 (;@5;)
              local.get 7
              f32.load offset=36
              local.get 7
              f32.load offset=44
              f32.lt
              i32.eqz
              br_if 0 (;@5;)
              local.get 7
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=16 align=8
              local.get 11
              local.get 7
              i32.const 16
              i32.add
              local.tee 8
              local.get 4
              call $fn_259
              drop
              local.get 7
              v128.const i32x4 0xcf000000 0xcf000000 0x4effffff 0x4effffff
              v128.store
              local.get 8
              local.get 7
              call $fn_329
              i32.eqz
              br_if 0 (;@5;)
              local.get 7
              f32.load offset=24
              local.tee 17
              local.get 7
              f32.load offset=16
              local.tee 19
              f32.sub
              f64.promote_f32
              f64.const 0x1p-1 (;=0.5;)
              f64.add
              f64.floor
              f32.demote_f64
              local.tee 18
              f32.const 0x1.fffffep+30 (;=2.14748e+09;)
              local.get 18
              f32.const 0x1.fffffep+30 (;=2.14748e+09;)
              f32.lt
              select
              local.tee 18
              f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
              local.get 18
              f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
              f32.gt
              select
              i32.trunc_sat_f32_s
              i32.const 2147483520
              i32.gt_s
              br_if 0 (;@5;)
              local.get 7
              f32.load offset=28
              local.tee 18
              local.get 7
              f32.load offset=20
              local.tee 21
              f32.sub
              f64.promote_f32
              f64.const 0x1p-1 (;=0.5;)
              f64.add
              f64.floor
              f32.demote_f64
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
              i32.const 2147483521
              i32.lt_s
              br_if 1 (;@4;)
            end
            local.get 5
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store align=4
            br 1 (;@3;)
          end
          local.get 5
          local.get 18
          f32.ceil
          local.tee 18
          f32.const 0x1.fffffep+30 (;=2.14748e+09;)
          local.get 18
          f32.const 0x1.fffffep+30 (;=2.14748e+09;)
          f32.lt
          select
          local.tee 18
          f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
          local.get 18
          f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
          f32.gt
          select
          i32.trunc_sat_f32_s
          i32.store offset=12
          local.get 5
          local.get 17
          f32.ceil
          local.tee 17
          f32.const 0x1.fffffep+30 (;=2.14748e+09;)
          local.get 17
          f32.const 0x1.fffffep+30 (;=2.14748e+09;)
          f32.lt
          select
          local.tee 17
          f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
          local.get 17
          f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
          f32.gt
          select
          i32.trunc_sat_f32_s
          i32.store offset=8
          local.get 5
          local.get 21
          f32.floor
          local.tee 17
          f32.const 0x1.fffffep+30 (;=2.14748e+09;)
          local.get 17
          f32.const 0x1.fffffep+30 (;=2.14748e+09;)
          f32.lt
          select
          local.tee 17
          f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
          local.get 17
          f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
          f32.gt
          select
          i32.trunc_sat_f32_s
          i32.store offset=4
          local.get 5
          local.get 19
          f32.floor
          local.tee 17
          f32.const 0x1.fffffep+30 (;=2.14748e+09;)
          local.get 17
          f32.const 0x1.fffffep+30 (;=2.14748e+09;)
          f32.lt
          select
          local.tee 17
          f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
          local.get 17
          f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
          f32.gt
          select
          i32.trunc_sat_f32_s
          i32.store
          i32.const 1
          local.get 6
          local.get 9
          local.get 5
          call $fn_248
          br_if 1 (;@2;)
          drop
        end
        local.get 6
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store align=4
        i32.const 0
      end
      local.get 7
      i32.const 48
      i32.add
      global.set 0
      i32.eqz
      if  ;; label = @2
        i32.const 1
        local.set 2
        local.get 12
        br_if 1 (;@1;)
        local.get 1
        i32.load offset=12
        local.get 1
        i32.load offset=4
        local.get 1
        i32.load offset=8
        local.get 1
        i32.load offset=16
        local.get 1
        i32.load offset=24
        local.get 9
        local.get 5
        call $fn_6161
        br 1 (;@1;)
      end
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 2
                  i32.eqz
                  if  ;; label = @8
                    local.get 3
                    i64.const 0
                    i64.store offset=264 align=4
                    local.get 3
                    i64.const 0
                    i64.store offset=232 align=4
                    local.get 3
                    local.get 3
                    i32.const 232
                    i32.add
                    local.tee 7
                    i32.store offset=228
                    br 1 (;@7;)
                  end
                  local.get 3
                  i32.load offset=288
                  local.set 5
                  local.get 3
                  i32.load offset=296
                  local.set 4
                  local.get 3
                  i32.load offset=292
                  local.set 9
                  local.get 3
                  i32.load offset=300
                  local.set 6
                  local.get 3
                  i32.load offset=308
                  local.set 8
                  local.get 3
                  i32.load offset=316
                  local.get 3
                  i32.load offset=304
                  local.set 11
                  local.get 3
                  i32.load offset=312
                  local.set 13
                  local.get 1
                  i32.load offset=12
                  i32.load offset=4
                  i32.load offset=8
                  i32.load offset=120
                  i32.load offset=52
                  local.set 2
                  local.get 3
                  i64.const 0
                  i64.store offset=264 align=4
                  local.get 3
                  i64.const 0
                  i64.store offset=232 align=4
                  local.get 3
                  local.get 3
                  i32.const 232
                  i32.add
                  local.tee 7
                  i32.store offset=228
                  local.get 8
                  i32.sub
                  local.tee 8
                  local.get 2
                  i32.gt_s
                  br_if 0 (;@7;)
                  local.get 8
                  i64.extend_i32_s
                  local.get 13
                  local.get 11
                  i32.sub
                  local.tee 8
                  i64.extend_i32_s
                  i64.mul
                  local.get 4
                  local.get 5
                  i32.sub
                  i64.extend_i32_s
                  local.get 6
                  local.get 9
                  i32.sub
                  i64.extend_i32_s
                  i64.mul
                  i64.const 1
                  i64.shl
                  i64.gt_s
                  br_if 0 (;@7;)
                  local.get 2
                  local.get 8
                  i32.lt_s
                  br_if 0 (;@7;)
                  local.get 1
                  i32.load offset=24
                  local.tee 2
                  i32.load offset=12
                  local.set 4
                  local.get 2
                  i32.load offset=4
                  local.set 9
                  local.get 2
                  i32.load offset=16
                  local.set 6
                  local.get 2
                  i32.load
                  local.set 8
                  block  ;; label = @8
                    i32.const 1869984
                    i32.atomic.load8_u
                    i32.const 1
                    i32.and
                    br_if 0 (;@8;)
                    i32.const 1869984
                    call $fn_215
                    i32.eqz
                    br_if 0 (;@8;)
                    i32.const 1869980
                    call $fn_514
                    i32.store16
                    i32.const 1869984
                    i32.const 257
                    i32.store16 align=1
                  end
                  i32.const 1869980
                  i32.load16_u
                  local.set 10
                  local.get 1
                  i32.load offset=28
                  call $fn_861
                  local.tee 11
                  i32.const 7
                  i32.add
                  local.get 7
                  local.get 3
                  i32.load offset=228
                  local.tee 5
                  i32.ne
                  if  ;; label = @8
                    local.get 5
                    call $free_if_nonzero_208
                  end
                  i32.const 65535
                  i32.and
                  local.set 5
                  local.get 7
                  local.set 2
                  local.get 11
                  i32.const 65528
                  i32.le_u
                  if  ;; label = @8
                    local.get 5
                    i32.const 2
                    i32.add
                    i32.const 4
                    call $fn_277
                    local.set 2
                  end
                  local.get 3
                  local.get 2
                  i32.store offset=228
                  local.get 2
                  local.get 5
                  i32.const 16
                  i32.shl
                  local.get 10
                  i32.or
                  i32.store offset=4
                  local.get 3
                  i32.const 52729
                  i32.store offset=268
                  local.get 2
                  local.get 3
                  i32.load offset=312
                  local.get 3
                  i32.load offset=304
                  i32.sub
                  i32.store offset=8
                  local.get 2
                  local.get 3
                  i32.load offset=316
                  local.get 3
                  i32.load offset=308
                  i32.sub
                  i32.store offset=12
                  local.get 1
                  i32.load offset=24
                  local.tee 5
                  f32.load offset=20
                  local.set 17
                  local.get 5
                  f32.load offset=8
                  local.set 19
                  local.get 2
                  local.get 4
                  i32.store offset=28
                  local.get 2
                  local.get 9
                  i32.store offset=24
                  local.get 2
                  local.get 6
                  i32.store offset=20
                  local.get 2
                  local.get 8
                  i32.store offset=16
                  local.get 19
                  local.get 19
                  f32.trunc
                  f32.sub
                  f32.const 0x1p+16 (;=65536;)
                  f32.mul
                  local.tee 19
                  f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                  local.get 19
                  f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                  f32.lt
                  select
                  local.tee 19
                  f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                  local.get 19
                  f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                  f32.gt
                  select
                  i32.trunc_sat_f32_s
                  i32.const 65280
                  i32.and
                  local.set 4
                  local.get 17
                  local.get 17
                  f32.trunc
                  f32.sub
                  f32.const 0x1p+16 (;=65536;)
                  f32.mul
                  local.tee 17
                  f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                  local.get 17
                  f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                  f32.lt
                  select
                  local.tee 17
                  f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                  local.get 17
                  f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                  f32.gt
                  select
                  i32.trunc_sat_f32_s
                  local.set 9
                  local.get 1
                  i32.load offset=28
                  local.tee 6
                  i32.const 56
                  i32.add
                  call $fn_263
                  local.set 8
                  local.get 1
                  i32.load offset=28
                  local.set 2
                  i32.const 0
                  local.set 5
                  block  ;; label = @8
                    local.get 8
                    br_if 0 (;@8;)
                    local.get 6
                    i32.load offset=72
                    br_if 0 (;@8;)
                    local.get 2
                    i32.load offset=68
                    i32.const 17
                    i32.shl
                    i32.const 65536
                    i32.or
                    local.set 5
                  end
                  local.get 3
                  i32.load offset=228
                  local.tee 6
                  local.get 9
                  i32.const 8
                  i32.shr_u
                  i32.const 255
                  i32.and
                  local.get 4
                  i32.or
                  local.get 5
                  i32.or
                  i32.store offset=32
                  local.get 2
                  local.get 6
                  i32.const 36
                  i32.add
                  call $fn_1351
                  local.get 3
                  i32.load offset=228
                  local.tee 2
                  local.get 2
                  i32.const 4
                  i32.add
                  local.get 2
                  i32.load16_u offset=6
                  i32.const 2
                  i32.shl
                  i32.const 4
                  i32.add
                  i32.const 0
                  call $fn_250
                  i32.store
                  local.get 3
                  i32.const 12816
                  i32.store16 offset=224
                  local.get 3
                  i64.const 0
                  i64.store offset=216 align=4
                  i32.const 1
                  local.set 9
                  local.get 3
                  i32.const 48
                  i32.add
                  local.get 0
                  i32.load offset=8
                  local.get 3
                  i32.const 228
                  i32.add
                  call $fn_1831
                  block  ;; label = @8
                    local.get 3
                    i32.load offset=48
                    local.tee 2
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 1
                    i32.load offset=12
                    i32.load offset=4
                    i32.load offset=8
                    i32.load offset=120
                    local.set 5
                    local.get 2
                    i32.load
                    i32.const 12
                    i32.sub
                    i32.load
                    local.get 2
                    i32.add
                    i32.const 16
                    i32.add
                    local.tee 2
                    i32.load8_u offset=96
                    i32.const 1
                    i32.eq
                    if (result i32)  ;; label = @9
                      local.get 2
                      local.get 2
                      i32.load
                      i32.load offset=8
                      call_indirect (type 1)
                    else
                      i32.const 0
                    end
                    if (result i32)  ;; label = @9
                      i32.const 12816
                    else
                      local.get 5
                      local.get 2
                      i32.const 1
                      local.get 5
                      i32.load
                      i32.load offset=120
                      call_indirect (type 5)
                    end
                    local.set 4
                    local.get 3
                    i32.load offset=48
                    local.set 2
                    i32.const 0
                    local.set 5
                    local.get 3
                    i32.const 0
                    i32.store offset=48
                    local.get 2
                    if  ;; label = @9
                      local.get 2
                      local.get 2
                      i32.load
                      i32.const 12
                      i32.sub
                      i32.load
                      i32.add
                      local.set 5
                    end
                    local.get 3
                    i32.load offset=216
                    local.set 2
                    local.get 3
                    local.get 5
                    i32.store offset=216
                    block  ;; label = @9
                      local.get 2
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 2
                      i32.const -1
                      i32.atomic.rmw.add offset=4
                      i32.const 1
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 2
                      local.get 2
                      i32.load
                      i32.load offset=4
                      call_indirect (type 0)
                    end
                    local.get 3
                    local.get 4
                    i32.store16 offset=224
                    local.get 3
                    i32.const 0
                    i32.store offset=220
                    local.get 3
                    i32.load offset=48
                    local.tee 2
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 2
                    local.get 2
                    i32.load
                    i32.const 12
                    i32.sub
                    i32.load
                    i32.add
                    local.tee 2
                    i32.const 4
                    i32.add
                    i32.const -1
                    i32.atomic.rmw.add
                    i32.const 1
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 2
                    local.get 2
                    i32.load
                    i32.load offset=4
                    call_indirect (type 0)
                  end
                  local.get 3
                  i32.const 304
                  i32.add
                  local.set 5
                  local.get 3
                  i32.load offset=216
                  br_if 2 (;@5;)
                  br 1 (;@6;)
                end
                local.get 3
                i32.const 12816
                i32.store16 offset=224
                local.get 3
                i64.const 0
                i64.store offset=216 align=4
                i32.const 0
                local.set 9
                local.get 3
                i32.const 288
                i32.add
                local.set 5
              end
              local.get 1
              i32.load offset=32
              local.set 8
              block  ;; label = @6
                block  ;; label = @7
                  local.get 1
                  i32.load
                  local.tee 2
                  local.get 2
                  i32.load
                  i32.load offset=12
                  call_indirect (type 1)
                  local.tee 2
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 2
                  i32.load offset=52
                  local.tee 10
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 5
                  i32.load
                  local.set 11
                  local.get 5
                  i32.load offset=8
                  local.set 13
                  local.get 5
                  i32.load offset=4
                  local.set 14
                  local.get 5
                  i32.load offset=12
                  local.set 15
                  local.get 1
                  i32.load
                  local.tee 6
                  i32.load offset=32
                  local.set 16
                  i32.const 0
                  local.set 4
                  local.get 3
                  i32.const 48
                  i32.add
                  local.tee 2
                  local.get 6
                  i32.load offset=8
                  i32.load offset=120
                  local.tee 6
                  i32.const 1
                  i32.const 0
                  call $fn_553
                  local.get 2
                  i32.load8_u offset=96
                  i32.const 1
                  i32.eq
                  if (result i32)  ;; label = @8
                    local.get 2
                    local.get 2
                    i32.load
                    i32.load offset=8
                    call_indirect (type 1)
                  else
                    i32.const 0
                  end
                  if (result i32)  ;; label = @8
                    i32.const 12816
                  else
                    local.get 6
                    local.get 2
                    i32.const 1
                    local.get 6
                    i32.load
                    i32.load offset=120
                    call_indirect (type 5)
                  end
                  local.set 6
                  local.get 3
                  i32.const 27
                  i32.store offset=328
                  local.get 3
                  i32.const 27022
                  i32.store offset=324
                  local.get 3
                  local.get 13
                  local.get 11
                  i32.sub
                  i64.extend_i32_u
                  local.get 15
                  local.get 14
                  i32.sub
                  i64.extend_i32_u
                  i64.const 32
                  i64.shl
                  i64.or
                  local.tee 22
                  i64.store offset=32
                  local.get 3
                  local.get 22
                  i64.store offset=8
                  local.get 3
                  local.get 3
                  i64.load offset=324 align=4
                  i64.store
                  local.get 3
                  i32.const 332
                  i32.add
                  local.get 16
                  local.get 2
                  local.get 3
                  i32.const 8
                  i32.add
                  i32.const 0
                  i32.const 1
                  i32.const 0
                  local.get 9
                  i32.const 1
                  i32.const 0
                  local.get 3
                  i32.const 1
                  call $fn_1261
                  local.get 3
                  i32.load offset=332
                  local.set 2
                  local.get 3
                  i32.const 0
                  i32.store offset=332
                  local.get 2
                  if  ;; label = @8
                    local.get 2
                    local.get 2
                    i32.load
                    i32.const 12
                    i32.sub
                    i32.load
                    i32.add
                    local.set 4
                  end
                  local.get 3
                  i32.const 48
                  i32.add
                  local.tee 2
                  i32.load8_u offset=80
                  i32.const 1
                  i32.eq
                  if  ;; label = @8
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
                  local.get 3
                  i32.load offset=216
                  local.set 2
                  local.get 3
                  local.get 4
                  i32.store offset=216
                  local.get 2
                  if  ;; label = @8
                    local.get 2
                    i32.const -1
                    i32.atomic.rmw.add offset=4
                    i32.const 1
                    i32.eq
                    if  ;; label = @9
                      local.get 2
                      local.get 2
                      i32.load
                      i32.load offset=4
                      call_indirect (type 0)
                    end
                    local.get 3
                    i32.load offset=216
                    local.set 4
                  end
                  local.get 3
                  local.get 6
                  i32.store16 offset=224
                  i32.const 0
                  local.set 2
                  local.get 3
                  i32.const 0
                  i32.store offset=220
                  local.get 4
                  i32.eqz
                  br_if 4 (;@3;)
                  local.get 1
                  i32.load offset=28
                  local.set 11
                  local.get 1
                  i32.load offset=24
                  local.set 6
                  i32.const 56
                  call $allocate_or_abort_207
                  local.tee 2
                  i32.const 1844140
                  i32.store
                  local.get 2
                  i64.const 0
                  i64.store offset=4 align=4
                  local.get 2
                  i64.const 0
                  i64.store offset=16 align=4
                  local.get 2
                  i32.const 0
                  i32.store offset=12
                  local.get 2
                  i64.const 0
                  i64.store offset=24 align=4
                  local.get 2
                  i32.const 0
                  i32.store offset=32
                  local.get 2
                  i32.const 0
                  i32.store16 offset=48
                  local.get 2
                  i32.const 0
                  i32.store offset=44
                  local.get 2
                  i32.const 0
                  i32.store8 offset=40
                  local.get 2
                  i32.const 0
                  i32.store offset=36
                  local.get 2
                  i32.const 1848056
                  i32.store
                  i32.const 248
                  call $allocate_or_abort_207
                  local.tee 4
                  local.get 5
                  v128.load align=4
                  v128.store align=4
                  local.get 4
                  local.get 6
                  v128.load offset=8 align=4
                  v128.store offset=24 align=4
                  local.get 4
                  local.get 6
                  i64.load align=4
                  i64.store offset=16 align=4
                  local.get 4
                  local.get 6
                  v128.load offset=24 align=4
                  v128.store offset=40 align=4
                  local.get 4
                  i32.const 56
                  i32.add
                  local.get 11
                  call $fn_915
                  drop
                  local.get 4
                  local.get 8
                  i32.const 1
                  i32.eq
                  i32.store8 offset=240
                  local.get 2
                  local.get 4
                  i32.store offset=52
                  local.get 3
                  local.get 2
                  i32.store offset=196
                  local.get 3
                  i32.const 1848076
                  i32.store offset=192
                  local.get 3
                  local.get 3
                  i32.const 192
                  i32.add
                  local.tee 6
                  i32.store offset=208
                  local.get 10
                  local.get 6
                  call $fn_6416
                  block  ;; label = @8
                    local.get 6
                    local.get 3
                    i32.load offset=208
                    local.tee 4
                    i32.eq
                    if (result i32)  ;; label = @9
                      i32.const 16
                    else
                      local.get 4
                      i32.eqz
                      br_if 1 (;@8;)
                      i32.const 20
                    end
                    local.set 6
                    local.get 4
                    local.get 4
                    i32.load
                    local.get 6
                    i32.add
                    i32.load
                    call_indirect (type 0)
                  end
                  local.get 3
                  local.get 3
                  i32.load offset=216
                  local.tee 4
                  if (result i32)  ;; label = @8
                    local.get 4
                    local.get 4
                    i32.load
                    i32.load offset=12
                    call_indirect (type 1)
                  else
                    i32.const 0
                  end
                  i32.store offset=48
                  local.get 3
                  i32.load offset=48
                  local.tee 6
                  i32.load offset=64
                  local.set 4
                  local.get 6
                  local.get 2
                  i32.store offset=64
                  local.get 4
                  if  ;; label = @8
                    local.get 4
                    local.get 4
                    i32.load
                    i32.load offset=4
                    call_indirect (type 0)
                  end
                  br 1 (;@6;)
                end
                local.get 3
                i32.const 56
                i32.add
                local.tee 2
                i64.const 0
                i64.store align=4
                local.get 2
                i64.const 0
                i64.store offset=12 align=4
                local.get 2
                i32.const 0
                i32.store offset=8
                local.get 2
                i64.const 0
                i64.store offset=20 align=4
                local.get 2
                i32.const 0
                i32.store offset=28
                local.get 3
                local.get 2
                i32.store offset=88
                local.get 3
                i32.const 92
                i32.add
                call $fn_728
                local.set 6
                local.get 3
                i32.const 140
                i32.add
                call $fn_1390
                local.set 10
                local.get 3
                i32.const 48
                i32.add
                local.tee 4
                local.get 5
                call $fn_2767
                i32.eqz
                br_if 2 (;@4;)
                local.get 4
                local.get 1
                i32.load offset=28
                local.get 1
                i32.load offset=24
                local.get 8
                i32.const 1
                i32.eq
                call $fn_6255
                local.get 3
                i32.const 32
                i32.add
                local.get 4
                local.get 1
                i32.load
                local.get 9
                call $fn_6253
                local.get 3
                i32.load offset=32
                local.set 8
                local.get 3
                i32.const 0
                i32.store offset=32
                local.get 3
                i32.load offset=216
                local.set 4
                local.get 3
                local.get 8
                i32.store offset=216
                block  ;; label = @7
                  local.get 4
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 4
                  i32.const -1
                  i32.atomic.rmw.add offset=4
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 4
                  local.get 4
                  i32.load
                  i32.load offset=4
                  call_indirect (type 0)
                end
                local.get 3
                local.get 3
                i32.load offset=36
                i32.store offset=220
                local.get 3
                local.get 3
                i32.load16_u offset=40
                i32.store16 offset=224
                block  ;; label = @7
                  local.get 3
                  i32.load offset=32
                  local.tee 4
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 4
                  i32.const -1
                  i32.atomic.rmw.add offset=4
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 4
                  local.get 4
                  i32.load
                  i32.load offset=4
                  call_indirect (type 0)
                end
                local.get 10
                call $fn_567
                local.get 6
                i32.const 916276
                i32.store
                local.get 3
                i32.const 104
                i32.add
                call $fn_211
                drop
                local.get 2
                call $fn_790
              end
              local.get 3
              i32.load offset=216
              i32.eqz
              if  ;; label = @6
                i32.const 0
                local.set 2
                br 4 (;@2;)
              end
              local.get 9
              i32.eqz
              br_if 0 (;@5;)
              local.get 3
              i32.const 48
              i32.add
              local.get 3
              i32.const 228
              i32.add
              local.tee 2
              local.get 1
              i32.load
              i32.load offset=8
              i32.load offset=116
              call $fn_2741
              local.get 0
              i32.load offset=8
              local.get 2
              local.get 3
              i32.load offset=216
              local.tee 0
              if (result i32)  ;; label = @6
                local.get 0
                local.get 0
                i32.load
                i32.load offset=12
                call_indirect (type 1)
              else
                i32.const 0
              end
              call $fn_1262
              local.get 1
              i32.load offset=28
              local.get 3
              local.get 3
              i32.load offset=48
              i32.store offset=28
              local.get 3
              i32.const 0
              i32.store offset=48
              local.get 3
              i32.const 28
              i32.add
              call $fn_2510
              block  ;; label = @6
                local.get 3
                i32.load offset=28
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
              local.get 3
              i32.load offset=48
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
              local.get 12
              br_if 0 (;@5;)
              local.get 1
              i32.load offset=12
              local.get 3
              i32.const 48
              i32.add
              local.get 1
              i32.load offset=4
              call $fn_2790
              local.tee 0
              local.get 1
              i32.load offset=8
              local.get 1
              i32.load offset=16
              local.get 1
              i32.load offset=24
              local.get 3
              i32.const 272
              i32.add
              local.get 3
              i32.const 304
              i32.add
              call $fn_6161
              local.get 0
              i32.load offset=8
              local.set 2
              local.get 0
              i32.const 0
              i32.store offset=8
              local.get 2
              if  ;; label = @6
                local.get 2
                local.get 2
                i32.load
                i32.load offset=4
                call_indirect (type 0)
              end
              local.get 0
              i32.load offset=4
              local.set 2
              local.get 0
              i32.const 0
              i32.store offset=4
              local.get 2
              i32.eqz
              br_if 0 (;@5;)
              local.get 2
              local.get 2
              i32.load
              i32.load offset=4
              call_indirect (type 0)
            end
            local.get 3
            local.get 3
            i32.load16_u offset=224
            i32.store16 offset=24
            local.get 3
            i64.load offset=216 align=4
            local.set 22
            local.get 3
            i32.const 0
            i32.store offset=216
            local.get 3
            local.get 22
            i64.store offset=16 align=4
            local.get 3
            i32.const 16
            i32.add
            local.set 2
            local.get 1
            i32.load offset=12
            local.set 12
            local.get 1
            i32.load offset=4
            local.set 4
            local.get 1
            i32.load offset=8
            local.set 6
            local.get 1
            i32.load offset=16
            local.set 8
            local.get 1
            i32.load offset=24
            local.set 1
            global.get 0
            i32.const 288
            i32.sub
            local.tee 0
            global.set 0
            local.get 0
            i32.const 180
            i32.add
            local.get 1
            call $fn_303
            local.get 0
            i32.load8_u offset=220
            if  ;; label = @5
              local.get 0
              local.get 0
              i64.load offset=212 align=4
              i64.store offset=168
              local.get 0
              local.get 0
              v128.load offset=196 align=4
              v128.store offset=152 align=8
              local.get 0
              local.get 0
              v128.load offset=180 align=4
              v128.store offset=136 align=8
              local.get 2
              call $fn_2218
              local.get 0
              local.get 5
              v128.load align=4
              local.tee 23
              f32x4.convert_i32x4_s
              v128.store offset=112
              local.get 0
              i64.const 69784829952
              i64.store offset=96
              local.get 0
              v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
              v128.store offset=80
              local.get 0
              v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
              v128.store offset=64
              local.get 0
              i32.const -64
              i32.sub
              local.tee 9
              i32.const 0
              local.get 23
              i32x4.extract_lane 0
              i32.sub
              f32.convert_i32_s
              i32.const 0
              local.get 23
              i32x4.extract_lane 1
              i32.sub
              f32.convert_i32_s
              call $fn_292
              local.get 9
              local.get 1
              call $via_picture_recorder_finish_589
              local.get 5
              i32.load
              local.set 1
              local.get 5
              i32.load offset=8
              local.set 10
              local.get 5
              i32.load offset=4
              local.set 11
              local.get 5
              i32.load offset=12
              local.set 5
              local.get 0
              i64.const 0
              i64.store offset=48 align=4
              local.get 0
              local.get 5
              local.get 11
              i32.sub
              f32.convert_i32_s
              f32.store offset=60
              local.get 0
              local.get 10
              local.get 1
              i32.sub
              f32.convert_i32_s
              f32.store offset=56
              local.get 2
              i32.load
              local.set 1
              local.get 2
              i32.const 0
              i32.store
              local.get 0
              local.get 1
              i32.store offset=36
              local.get 0
              local.get 2
              i32.load16_u offset=8
              i32.store16 offset=44
              local.get 0
              local.get 2
              i32.load offset=4
              i32.store offset=40
              local.get 0
              i32.const 1
              i32.store offset=32
              local.get 0
              i64.const 0
              i64.store offset=24 align=4
              local.get 0
              i32.const 0
              i32.store16 offset=20
              local.get 12
              i32.load offset=4
              i32.load offset=8
              i32.load offset=120
              local.set 1
              local.get 0
              local.get 0
              v128.load offset=20 align=4
              v128.store align=8
              local.get 0
              i32.const 36
              i32.add
              i32.const 2
              local.get 9
              local.get 0
              local.get 0
              i32.const 48
              i32.add
              local.get 1
              i32.const 874240
              i32.const 0
              call $fn_1271
              local.set 2
              local.get 4
              i32.load offset=8
              local.set 1
              local.get 4
              local.get 2
              i32.store offset=8
              local.get 1
              if  ;; label = @6
                local.get 1
                local.get 1
                i32.load
                i32.load offset=4
                call_indirect (type 0)
              end
              local.get 4
              i32.const 0
              i32.store8 offset=12
              block  ;; label = @6
                local.get 0
                i32.load offset=36
                local.tee 1
                i32.eqz
                br_if 0 (;@6;)
                local.get 1
                i32.const -1
                i32.atomic.rmw.add offset=4
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 1
                local.get 1
                i32.load
                i32.load offset=4
                call_indirect (type 0)
              end
              local.get 0
              i32.const 180
              i32.add
              local.tee 1
              local.get 0
              i32.const 112
              i32.add
              local.tee 2
              i32.const 908636
              call $fn_446
              local.get 0
              i32.const 232
              i32.add
              local.get 2
              local.get 0
              i32.const 136
              i32.add
              call $fn_446
              local.get 0
              i32.const 0
              i32.store offset=284
              local.get 12
              local.get 8
              local.get 4
              local.get 1
              local.get 6
              call $fn_705
            end
            local.get 0
            i32.const 288
            i32.add
            global.set 0
            local.get 3
            i32.load offset=16
            local.tee 0
            i32.eqz
            if  ;; label = @5
              i32.const 1
              local.set 2
              br 2 (;@3;)
            end
            i32.const 1
            local.set 2
            local.get 0
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.ne
            br_if 1 (;@3;)
            local.get 0
            local.get 0
            i32.load
            i32.load offset=4
            call_indirect (type 0)
            br 1 (;@3;)
          end
          local.get 10
          call $fn_567
          local.get 6
          i32.const 916276
          i32.store
          local.get 3
          i32.const 104
          i32.add
          call $fn_211
          drop
          local.get 2
          call $fn_790
          i32.const 0
          local.set 2
        end
        local.get 3
        i32.load offset=216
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
        i32.load offset=4
        call_indirect (type 0)
      end
      block  ;; label = @2
        local.get 3
        i32.load offset=264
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
      local.get 3
      i32.load offset=228
      local.tee 0
      local.get 7
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      call $free_if_nonzero_208
    end
    local.get 3
    i32.const 336
    i32.add
    global.set 0
    local.get 2)
  ;; Function 12075
  ;; Public source: skgpu::ganesh::SoftwarePathRenderer::onCanDrawPath(skgpu::ganesh::PathRenderer::CanDrawPathArgs const&) const | src/gpu/ganesh/ops/SoftwarePathRenderer.cpp | match: exact
  ;; Initial table slot: 8519
  (func $fn_12075 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load offset=16
        local.tee 2
        i32.load offset=72
        br_if 0 (;@2;)
        i32.const 1
        local.set 3
        local.get 2
        i32.const 56
        i32.add
        local.tee 2
        call $fn_263
        i32.const 1
        i32.ne
        if  ;; label = @3
          local.get 2
          call $fn_263
          br_if 1 (;@2;)
        end
        local.get 0
        i32.load offset=8
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=28
        i32.const 2
        i32.lt_u
        br_if 1 (;@1;)
      end
      i32.const 0
      local.set 3
    end
    local.get 3)
  ;; Function 12076
  ;; Public source: portable::cmpne_3_floats(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 716
  (func $fn_12076 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.get 12
    v128.load offset=48
    f32x4.ne
    v128.store
    local.get 12
    local.get 12
    v128.load offset=16
    local.get 12
    v128.load offset=64
    f32x4.ne
    v128.store offset=16
    local.get 12
    local.get 12
    v128.load offset=32
    local.get 12
    v128.load offset=80
    f32x4.ne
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
  ;; Function 12077
  ;; Public source: (anonymous namespace)::DefaultPathOp::onPrepareDraws(GrMeshDrawTarget*) | src/gpu/ganesh/ops/DefaultPathRenderer.cpp | match: close
  ;; Initial table slot: 8514
  (func $fn_12077 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128 v128 v128 v128 v128 f32 f32 f32 f32)
    global.get 0
    i32.const 336
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block (result i32)  ;; label = @3
          i32.const 0
          local.get 0
          i32.load8_u offset=132
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          drop
          i32.const 3
          local.get 0
          i32.load offset=52
          local.tee 3
          i32.const 1
          i32.gt_s
          br_if 0 (;@3;)
          drop
          local.get 3
          i32.const 1
          i32.ne
          br_if 1 (;@2;)
          local.get 2
          local.get 2
          i32.const 160
          i32.add
          local.get 0
          i32.load offset=48
          i32.const 0
          call $fn_651
          local.tee 3
          call $fn_392
          block  ;; label = @4
            local.get 2
            i32.load8_u offset=16
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 2
            local.get 3
            call $fn_392
            local.get 2
            i32.load8_u offset=16
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            loop  ;; label = @5
              i32.const 3
              local.get 2
              i32.load8_u
              i32.eqz
              br_if 2 (;@3;)
              drop
              local.get 2
              local.get 3
              call $fn_392
              local.get 2
              i32.load8_u offset=16
              br_if 0 (;@5;)
            end
          end
          i32.const 4
        end
        local.set 3
        local.get 2
        i64.const 8
        i64.store offset=8 align=4
        local.get 2
        local.get 1
        i32.store offset=4
        local.get 2
        local.get 3
        i32.store8
        local.get 2
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=32 align=4
        local.get 2
        local.get 0
        i32.const 136
        i32.add
        i32.store offset=68
        local.get 2
        i32.const 1
        i32.store8 offset=64
        local.get 2
        call $fn_2174
        local.get 0
        i32.load offset=52
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 2
        i32.const 32
        i32.add
        local.set 20
        local.get 2
        i32.const 12
        i32.add
        local.set 21
        local.get 2
        i32.const 54
        i32.add
        local.set 16
        local.get 2
        i32.const 36
        i32.add
        local.set 22
        local.get 2
        i32.const 16
        i32.add
        local.set 23
        local.get 2
        i32.const 164
        i32.add
        local.set 15
        local.get 2
        i32.const 52
        i32.add
        local.set 17
        local.get 2
        i32.const 40
        i32.add
        local.set 24
        local.get 2
        i32.const 20
        i32.add
        local.set 25
        local.get 2
        i32.const 28
        i32.add
        local.set 18
        loop  ;; label = @3
          local.get 0
          i32.load offset=48
          local.get 19
          i32.const 12
          i32.mul
          i32.add
          local.tee 1
          f32.load offset=8
          local.set 34
          local.get 2
          i32.const 72
          i32.add
          local.get 2
          i32.const 92
          i32.add
          local.get 1
          i32.const 0
          call $fn_651
          local.tee 26
          call $fn_392
          local.get 2
          i32.load8_u offset=88
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 34
            local.get 34
            f32.mul
            local.set 35
            loop  ;; label = @5
              local.get 2
              i32.load offset=76
              local.set 1
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            local.get 2
                            i32.load8_u offset=72
                            br_table 0 (;@12;) 1 (;@11;) 4 (;@8;) 2 (;@10;) 3 (;@9;) 6 (;@6;)
                          end
                          local.get 2
                          i32.load8_u offset=64
                          i32.const 1
                          i32.ne
                          br_if 5 (;@6;)
                          block  ;; label = @12
                            local.get 2
                            i32.load offset=28
                            local.tee 3
                            i32.const 8
                            i32.add
                            local.get 2
                            i32.load offset=24
                            local.get 2
                            i32.load offset=20
                            i32.const 3
                            i32.shl
                            i32.add
                            i32.le_u
                            if  ;; label = @13
                              local.get 2
                              i32.load offset=48
                              local.get 2
                              i32.load offset=44
                              local.get 2
                              i32.load offset=40
                              i32.const 1
                              i32.shl
                              i32.add
                              i32.le_u
                              br_if 1 (;@12;)
                            end
                            local.get 2
                            call $fn_1834
                            local.get 2
                            call $fn_2174
                            local.get 2
                            i32.load8_u offset=64
                            i32.const 1
                            i32.ne
                            br_if 6 (;@6;)
                            local.get 2
                            i32.load offset=28
                            local.set 3
                          end
                          local.get 2
                          i32.load8_u
                          i32.const 3
                          i32.sub
                          i32.const 255
                          i32.and
                          i32.const 2
                          i32.ge_u
                          if  ;; label = @12
                            local.get 2
                            local.get 3
                            local.get 2
                            i32.load offset=24
                            i32.sub
                            i32.const 3
                            i32.shr_u
                            i32.store16 offset=52
                            local.get 2
                            local.get 1
                            i64.load align=4
                            i64.store offset=56 align=4
                          end
                          local.get 2
                          local.get 3
                          i32.const 8
                          i32.add
                          i32.store offset=28
                          local.get 3
                          local.get 1
                          i64.load align=4
                          i64.store align=4
                          br 5 (;@6;)
                        end
                        local.get 2
                        i32.load8_u offset=64
                        i32.const 1
                        i32.ne
                        br_if 4 (;@6;)
                        block  ;; label = @11
                          local.get 2
                          i32.load offset=28
                          i32.const 8
                          i32.add
                          local.get 2
                          i32.load offset=24
                          local.get 2
                          i32.load offset=20
                          i32.const 3
                          i32.shl
                          i32.add
                          i32.le_u
                          if  ;; label = @12
                            local.get 2
                            i32.load offset=48
                            i32.const 2
                            i32.const 0
                            i32.const 3
                            local.get 2
                            i32.load8_u
                            local.tee 3
                            select
                            local.get 3
                            i32.const 3
                            i32.eq
                            select
                            i32.const 1
                            i32.shl
                            i32.add
                            local.get 2
                            i32.load offset=44
                            local.get 2
                            i32.load offset=40
                            i32.const 1
                            i32.shl
                            i32.add
                            i32.le_u
                            br_if 1 (;@11;)
                          end
                          local.get 2
                          call $fn_1834
                          local.get 2
                          call $fn_2174
                          local.get 2
                          i32.load8_u offset=64
                          i32.const 1
                          i32.ne
                          br_if 5 (;@6;)
                          local.get 2
                          i32.load8_u
                          local.set 3
                          local.get 1
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 3
                          i32.const 3
                          i32.sub
                          i32.const 255
                          i32.and
                          i32.const 2
                          i32.ge_u
                          if  ;; label = @12
                            local.get 2
                            local.get 2
                            i32.load offset=28
                            local.tee 3
                            i32.const 8
                            i32.add
                            i32.store offset=28
                            local.get 3
                            local.get 2
                            i64.load offset=56 align=4
                            i64.store align=4
                          end
                          local.get 2
                          local.get 2
                          i32.load offset=28
                          local.tee 3
                          i32.const 8
                          i32.add
                          i32.store offset=28
                          local.get 3
                          local.get 1
                          i64.load align=4
                          i64.store align=4
                          local.get 2
                          i32.load8_u
                          local.set 3
                        end
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 3
                              i32.const 255
                              i32.and
                              br_table 1 (;@12;) 0 (;@13;) 0 (;@13;) 1 (;@12;) 0 (;@13;)
                            end
                            local.get 2
                            i32.load offset=28
                            local.set 4
                            br 1 (;@11;)
                          end
                          local.get 2
                          i32.load offset=28
                          local.tee 4
                          local.get 2
                          i32.load offset=24
                          i32.sub
                          i32.const 3
                          i32.shr_u
                          local.tee 5
                          i32.const 1
                          i32.sub
                          local.set 9
                          block (result i32)  ;; label = @12
                            local.get 3
                            i32.const 3
                            i32.sub
                            i32.const 255
                            i32.and
                            i32.const 1
                            i32.le_u
                            if  ;; label = @13
                              local.get 2
                              i32.load offset=48
                              br 1 (;@12;)
                            end
                            local.get 2
                            i32.load offset=48
                            local.tee 3
                            local.get 2
                            i32.load16_u offset=52
                            i32.store16
                            local.get 3
                            i32.const 2
                            i32.add
                          end
                          local.tee 3
                          local.get 9
                          i32.store16
                          local.get 2
                          local.get 3
                          i32.const 4
                          i32.add
                          i32.store offset=48
                          local.get 3
                          local.get 5
                          i32.store16 offset=2
                        end
                        local.get 2
                        local.get 4
                        i32.const 8
                        i32.add
                        i32.store offset=28
                        local.get 4
                        local.get 1
                        i64.load offset=8 align=4
                        i64.store align=4
                        br 4 (;@6;)
                      end
                      local.get 2
                      f32.load offset=84
                      local.set 33
                      local.get 2
                      i32.const 0
                      i32.store offset=300
                      local.get 2
                      local.get 15
                      i32.store offset=160
                      block  ;; label = @10
                        local.get 33
                        f32.const 0x0p+0 (;=0;)
                        f32.le
                        if  ;; label = @11
                          local.get 2
                          i32.const 1
                          i32.store offset=300
                          local.get 2
                          local.get 1
                          i64.load align=4
                          i64.store offset=164 align=4
                          local.get 1
                          f32.load offset=16
                          local.set 33
                          local.get 1
                          f32.load
                          local.set 36
                          local.get 2
                          local.get 1
                          f32.load offset=4
                          local.get 1
                          f32.load offset=20
                          f32.add
                          f32.const 0x1p-1 (;=0.5;)
                          f32.mul
                          f32.store offset=176
                          local.get 2
                          local.get 36
                          local.get 33
                          f32.add
                          f32.const 0x1p-1 (;=0.5;)
                          f32.mul
                          f32.store offset=172
                          local.get 2
                          local.get 1
                          i64.load offset=16 align=4
                          i64.store offset=180 align=4
                          local.get 15
                          local.set 9
                          br 1 (;@10;)
                        end
                        local.get 2
                        local.get 1
                        i64.load offset=16 align=4
                        i64.store offset=320
                        local.get 2
                        local.get 1
                        v128.load align=4
                        v128.store offset=304 align=8
                        local.get 2
                        local.get 33
                        f32.const 0x1p+0 (;=1;)
                        local.get 33
                        local.get 33
                        f32.sub
                        local.tee 36
                        local.get 36
                        f32.eq
                        select
                        f32.const 0x1p+0 (;=1;)
                        local.get 33
                        f32.const 0x0p+0 (;=0;)
                        f32.gt
                        select
                        f32.store offset=328
                        local.get 2
                        i32.const 1
                        local.get 2
                        i32.const 304
                        i32.add
                        local.get 34
                        call $fn_6338
                        local.tee 1
                        i32.shl
                        i32.store offset=300
                        local.get 15
                        local.get 2
                        i32.load offset=160
                        local.tee 3
                        i32.ne
                        if  ;; label = @11
                          local.get 3
                          call $free_if_nonzero_208
                        end
                        local.get 15
                        local.set 9
                        i32.const 2
                        local.get 1
                        i32.shl
                        local.tee 3
                        i32.const 18
                        i32.ge_u
                        if  ;; label = @11
                          local.get 3
                          i32.const 1
                          i32.or
                          i32.const 8
                          call $fn_277
                          local.set 9
                        end
                        local.get 2
                        local.get 9
                        i32.store offset=160
                        local.get 2
                        local.get 2
                        i32.const 304
                        i32.add
                        local.get 9
                        local.get 1
                        call $fn_2776
                        local.tee 1
                        i32.store offset=300
                        local.get 1
                        i32.const 0
                        i32.le_s
                        br_if 3 (;@7;)
                      end
                      i32.const 0
                      local.set 12
                      loop  ;; label = @10
                        block  ;; label = @11
                          local.get 2
                          i32.load8_u offset=64
                          i32.const 1
                          i32.ne
                          br_if 0 (;@11;)
                          local.get 9
                          local.get 12
                          i32.const 4
                          i32.shl
                          i32.add
                          local.set 3
                          block  ;; label = @12
                            local.get 2
                            i32.load offset=28
                            local.tee 1
                            i32.const -8192
                            i32.sub
                            local.get 2
                            i32.load offset=24
                            local.get 2
                            i32.load offset=20
                            i32.const 3
                            i32.shl
                            i32.add
                            i32.le_u
                            if  ;; label = @13
                              local.get 2
                              i32.load offset=48
                              i32.const 2048
                              i32.const 0
                              i32.const 3072
                              local.get 2
                              i32.load8_u
                              local.tee 4
                              select
                              local.get 4
                              i32.const 3
                              i32.eq
                              select
                              i32.const 1
                              i32.shl
                              i32.add
                              local.get 2
                              i32.load offset=44
                              local.get 2
                              i32.load offset=40
                              i32.const 1
                              i32.shl
                              i32.add
                              i32.le_u
                              br_if 1 (;@12;)
                            end
                            local.get 2
                            call $fn_1834
                            local.get 2
                            local.get 2
                            i32.load offset=4
                            local.tee 1
                            local.get 2
                            i32.load offset=8
                            i32.const 1026
                            i32.const 16384
                            local.get 21
                            local.get 23
                            local.get 25
                            local.get 1
                            i32.load
                            i32.load offset=20
                            call_indirect (type 17)
                            local.tee 1
                            i32.store offset=24
                            local.get 1
                            i32.eqz
                            if  ;; label = @13
                              i32.const 117004
                              i32.const 0
                              call $fn_231
                              local.get 2
                              i32.const 0
                              i32.store8 offset=64
                              local.get 2
                              i32.const 0
                              i32.store16 offset=52
                              local.get 2
                              i64.const 0
                              i64.store offset=44 align=4
                              local.get 2
                              i32.const 0
                              i32.store offset=28
                              br 2 (;@11;)
                            end
                            block  ;; label = @13
                              block  ;; label = @14
                                local.get 2
                                i32.load8_u
                                local.tee 4
                                br_table 0 (;@14;) 1 (;@13;) 1 (;@13;) 0 (;@14;) 1 (;@13;)
                              end
                              local.get 2
                              local.get 2
                              i32.load offset=4
                              local.tee 1
                              i32.const 2
                              i32.const 0
                              i32.const 3
                              local.get 4
                              select
                              local.get 4
                              i32.const 3
                              i32.eq
                              select
                              local.tee 4
                              i32.const 10
                              i32.shl
                              local.get 4
                              i32.const 14
                              i32.shl
                              local.get 20
                              local.get 22
                              local.get 24
                              local.get 1
                              i32.load
                              i32.load offset=24
                              call_indirect (type 12)
                              local.tee 1
                              i32.store offset=44
                              local.get 1
                              if  ;; label = @14
                                local.get 2
                                i32.load offset=24
                                local.set 1
                                br 1 (;@13;)
                              end
                              i32.const 0
                              local.set 1
                              i32.const 117081
                              i32.const 0
                              call $fn_231
                              local.get 2
                              i32.const 0
                              i32.store8 offset=64
                              local.get 2
                              i32.const 0
                              i32.store offset=24
                            end
                            local.get 2
                            local.get 1
                            i32.store offset=28
                            local.get 2
                            i32.const 0
                            i32.store16 offset=52
                            local.get 2
                            local.get 2
                            i32.load offset=44
                            i32.store offset=48
                            local.get 2
                            i32.load8_u offset=64
                            i32.const 1
                            i32.and
                            i32.eqz
                            br_if 1 (;@11;)
                            local.get 9
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 2
                            i32.load8_u
                            i32.const 3
                            i32.sub
                            i32.const 255
                            i32.and
                            i32.const 2
                            i32.ge_u
                            if  ;; label = @13
                              local.get 2
                              local.get 1
                              i32.const 8
                              i32.add
                              i32.store offset=28
                              local.get 1
                              local.get 2
                              i64.load offset=56 align=4
                              i64.store align=4
                              local.get 2
                              i32.load offset=28
                              local.set 1
                            end
                            local.get 2
                            local.get 1
                            i32.const 8
                            i32.add
                            i32.store offset=28
                            local.get 1
                            local.get 3
                            i64.load align=4
                            i64.store align=4
                            local.get 2
                            i32.load offset=28
                            local.set 1
                          end
                          local.get 2
                          i32.load offset=24
                          local.set 4
                          local.get 3
                          local.get 3
                          i32.const 8
                          i32.add
                          local.get 3
                          i32.const 16
                          i32.add
                          local.get 35
                          local.get 18
                          local.get 3
                          local.get 34
                          call $fn_2519
                          call $fn_1745
                          local.set 13
                          block  ;; label = @12
                            local.get 2
                            i32.load8_u
                            local.tee 3
                            br_table 0 (;@12;) 1 (;@11;) 1 (;@11;) 0 (;@12;) 1 (;@11;)
                          end
                          local.get 13
                          i32.const 65535
                          i32.and
                          local.tee 6
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 1
                          local.get 4
                          i32.sub
                          i32.const 3
                          i32.shr_u
                          local.tee 10
                          i32.const 1
                          i32.sub
                          local.set 7
                          local.get 2
                          i32.load offset=48
                          local.set 5
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                local.get 3
                                i32.const 3
                                i32.sub
                                i32.const 255
                                i32.and
                                i32.const 2
                                i32.ge_u
                                if  ;; label = @15
                                  i32.const 0
                                  local.set 14
                                  local.get 6
                                  i32.const 8
                                  i32.lt_u
                                  br_if 1 (;@14;)
                                  local.get 5
                                  local.get 16
                                  i32.lt_u
                                  if  ;; label = @16
                                    local.get 17
                                    local.get 5
                                    local.get 6
                                    i32.const 6
                                    i32.mul
                                    i32.add
                                    i32.lt_u
                                    br_if 2 (;@14;)
                                  end
                                  local.get 5
                                  local.get 13
                                  i32.const 65528
                                  i32.and
                                  local.tee 8
                                  i32.const 6
                                  i32.mul
                                  i32.add
                                  local.set 1
                                  local.get 10
                                  i16x8.splat
                                  local.set 31
                                  local.get 7
                                  i16x8.splat
                                  local.set 32
                                  v128.const i32x4 0x00010000 0x00030002 0x00050004 0x00070006
                                  local.set 28
                                  i32.const 0
                                  local.set 4
                                  local.get 2
                                  i32.load16_u offset=52
                                  local.set 11
                                  loop  ;; label = @16
                                    local.get 5
                                    local.get 4
                                    i32.const 6
                                    i32.mul
                                    i32.add
                                    local.tee 3
                                    local.get 11
                                    i32.store16
                                    local.get 3
                                    local.get 32
                                    local.get 28
                                    i16x8.add
                                    local.tee 29
                                    v128.store16_lane offset=2 0
                                    local.get 3
                                    local.get 28
                                    local.get 31
                                    i16x8.add
                                    local.tee 30
                                    v128.store16_lane offset=4 0
                                    local.get 3
                                    local.get 11
                                    i32.store16 offset=42
                                    local.get 3
                                    local.get 11
                                    i32.store16 offset=36
                                    local.get 3
                                    local.get 11
                                    i32.store16 offset=30
                                    local.get 3
                                    local.get 11
                                    i32.store16 offset=24
                                    local.get 3
                                    local.get 11
                                    i32.store16 offset=18
                                    local.get 3
                                    local.get 11
                                    i32.store16 offset=12
                                    local.get 3
                                    local.get 11
                                    i32.store16 offset=6
                                    local.get 3
                                    i32.const 44
                                    i32.add
                                    local.get 29
                                    v128.store16_lane 7
                                    local.get 3
                                    i32.const 38
                                    i32.add
                                    local.get 29
                                    v128.store16_lane 6
                                    local.get 3
                                    i32.const 32
                                    i32.add
                                    local.get 29
                                    v128.store16_lane 5
                                    local.get 3
                                    i32.const 26
                                    i32.add
                                    local.get 29
                                    v128.store16_lane 4
                                    local.get 3
                                    i32.const 20
                                    i32.add
                                    local.get 29
                                    v128.store16_lane 3
                                    local.get 3
                                    i32.const 14
                                    i32.add
                                    local.get 29
                                    v128.store16_lane 2
                                    local.get 3
                                    i32.const 8
                                    i32.add
                                    local.get 29
                                    v128.store16_lane 1
                                    local.get 3
                                    i32.const 46
                                    i32.add
                                    local.get 30
                                    v128.store16_lane 7
                                    local.get 3
                                    i32.const 40
                                    i32.add
                                    local.get 30
                                    v128.store16_lane 6
                                    local.get 3
                                    i32.const 34
                                    i32.add
                                    local.get 30
                                    v128.store16_lane 5
                                    local.get 3
                                    i32.const 28
                                    i32.add
                                    local.get 30
                                    v128.store16_lane 4
                                    local.get 3
                                    i32.const 22
                                    i32.add
                                    local.get 30
                                    v128.store16_lane 3
                                    local.get 3
                                    i32.const 16
                                    i32.add
                                    local.get 30
                                    v128.store16_lane 2
                                    local.get 3
                                    i32.const 10
                                    i32.add
                                    local.get 30
                                    v128.store16_lane 1
                                    local.get 28
                                    v128.const i32x4 0x00080008 0x00080008 0x00080008 0x00080008
                                    i16x8.add
                                    local.set 28
                                    local.get 4
                                    i32.const 8
                                    i32.add
                                    local.tee 4
                                    local.get 8
                                    i32.ne
                                    br_if 0 (;@16;)
                                  end
                                  local.get 6
                                  local.get 8
                                  i32.eq
                                  br_if 3 (;@12;)
                                  br 2 (;@13;)
                                end
                                i32.const 0
                                local.set 3
                                block  ;; label = @15
                                  local.get 6
                                  i32.const 8
                                  i32.lt_u
                                  if  ;; label = @16
                                    local.get 5
                                    local.set 1
                                    br 1 (;@15;)
                                  end
                                  local.get 7
                                  i16x8.splat
                                  local.get 10
                                  i16x8.splat
                                  i8x16.shuffle 0 1 16 17 0 1 16 17 0 1 16 17 0 1 16 17
                                  local.set 29
                                  local.get 5
                                  local.get 13
                                  i32.const 65528
                                  i32.and
                                  local.tee 3
                                  i32.const 2
                                  i32.shl
                                  i32.add
                                  local.set 1
                                  v128.const i32x4 0x00010000 0x00030002 0x00050004 0x00070006
                                  local.set 28
                                  i32.const 0
                                  local.set 4
                                  loop  ;; label = @16
                                    local.get 5
                                    local.get 4
                                    i32.const 2
                                    i32.shl
                                    i32.add
                                    local.tee 8
                                    local.get 28
                                    local.get 28
                                    i8x16.shuffle 8 9 8 9 10 11 10 11 12 13 12 13 14 15 14 15
                                    local.get 29
                                    i16x8.add
                                    v128.store offset=16 align=2
                                    local.get 8
                                    local.get 28
                                    local.get 28
                                    i8x16.shuffle 0 1 0 1 2 3 2 3 4 5 4 5 6 7 6 7
                                    local.get 29
                                    i16x8.add
                                    v128.store align=2
                                    local.get 28
                                    v128.const i32x4 0x00080008 0x00080008 0x00080008 0x00080008
                                    i16x8.add
                                    local.set 28
                                    local.get 4
                                    i32.const 8
                                    i32.add
                                    local.tee 4
                                    local.get 3
                                    i32.ne
                                    br_if 0 (;@16;)
                                  end
                                  local.get 3
                                  local.get 6
                                  i32.eq
                                  br_if 3 (;@12;)
                                end
                                loop  ;; label = @15
                                  local.get 1
                                  local.get 3
                                  local.get 10
                                  i32.add
                                  i32.store16 offset=2
                                  local.get 1
                                  local.get 3
                                  local.get 7
                                  i32.add
                                  i32.store16
                                  local.get 1
                                  i32.const 4
                                  i32.add
                                  local.set 1
                                  local.get 3
                                  i32.const 1
                                  i32.add
                                  local.tee 3
                                  local.get 6
                                  i32.ne
                                  br_if 0 (;@15;)
                                end
                                br 2 (;@12;)
                              end
                              i32.const 0
                              local.set 8
                              local.get 5
                              local.set 1
                            end
                            local.get 8
                            local.set 3
                            local.get 13
                            i32.const 3
                            i32.and
                            local.tee 4
                            if  ;; label = @13
                              loop  ;; label = @14
                                local.get 1
                                local.get 2
                                i32.load16_u offset=52
                                i32.store16
                                local.get 1
                                local.get 3
                                local.get 10
                                i32.add
                                i32.store16 offset=4
                                local.get 1
                                local.get 3
                                local.get 7
                                i32.add
                                i32.store16 offset=2
                                local.get 3
                                i32.const 1
                                i32.add
                                local.set 3
                                local.get 1
                                i32.const 6
                                i32.add
                                local.set 1
                                local.get 14
                                i32.const 1
                                i32.add
                                local.tee 14
                                local.get 4
                                i32.ne
                                br_if 0 (;@14;)
                              end
                            end
                            local.get 8
                            local.get 6
                            i32.sub
                            i32.const -4
                            i32.gt_u
                            br_if 0 (;@12;)
                            local.get 10
                            i32.const 3
                            i32.add
                            local.set 4
                            local.get 7
                            i32.const 3
                            i32.add
                            local.set 5
                            local.get 10
                            i32.const 2
                            i32.add
                            local.set 8
                            local.get 7
                            i32.const 2
                            i32.add
                            local.set 11
                            local.get 10
                            i32.const 1
                            i32.add
                            local.set 13
                            loop  ;; label = @13
                              local.get 1
                              local.get 2
                              i32.load16_u offset=52
                              i32.store16
                              local.get 1
                              local.get 3
                              local.get 10
                              i32.add
                              local.tee 14
                              i32.store16 offset=4
                              local.get 1
                              local.get 3
                              local.get 7
                              i32.add
                              i32.store16 offset=2
                              local.get 2
                              i32.load16_u offset=52
                              local.set 27
                              local.get 1
                              local.get 3
                              local.get 13
                              i32.add
                              i32.store16 offset=10
                              local.get 1
                              local.get 14
                              i32.store16 offset=8
                              local.get 1
                              local.get 27
                              i32.store16 offset=6
                              local.get 2
                              i32.load16_u offset=52
                              local.set 14
                              local.get 1
                              local.get 3
                              local.get 8
                              i32.add
                              i32.store16 offset=16
                              local.get 1
                              local.get 3
                              local.get 11
                              i32.add
                              i32.store16 offset=14
                              local.get 1
                              local.get 14
                              i32.store16 offset=12
                              local.get 2
                              i32.load16_u offset=52
                              local.set 14
                              local.get 1
                              local.get 3
                              local.get 4
                              i32.add
                              i32.store16 offset=22
                              local.get 1
                              local.get 3
                              local.get 5
                              i32.add
                              i32.store16 offset=20
                              local.get 1
                              local.get 14
                              i32.store16 offset=18
                              local.get 1
                              i32.const 24
                              i32.add
                              local.set 1
                              local.get 3
                              i32.const 4
                              i32.add
                              local.tee 3
                              local.get 6
                              i32.ne
                              br_if 0 (;@13;)
                            end
                          end
                          local.get 2
                          local.get 1
                          i32.store offset=48
                        end
                        local.get 12
                        i32.const 1
                        i32.add
                        local.tee 12
                        local.get 2
                        i32.load offset=300
                        i32.lt_s
                        br_if 0 (;@10;)
                      end
                      br 2 (;@7;)
                    end
                    local.get 2
                    i32.load8_u offset=64
                    i32.const 1
                    i32.ne
                    br_if 2 (;@6;)
                    block  ;; label = @9
                      local.get 2
                      i32.load offset=28
                      i32.const -8192
                      i32.sub
                      local.get 2
                      i32.load offset=24
                      local.get 2
                      i32.load offset=20
                      i32.const 3
                      i32.shl
                      i32.add
                      i32.le_u
                      if  ;; label = @10
                        local.get 2
                        i32.load offset=48
                        i32.const 2048
                        i32.const 0
                        i32.const 3072
                        local.get 2
                        i32.load8_u
                        local.tee 3
                        select
                        local.get 3
                        i32.const 3
                        i32.eq
                        select
                        i32.const 1
                        i32.shl
                        i32.add
                        local.get 2
                        i32.load offset=44
                        local.get 2
                        i32.load offset=40
                        i32.const 1
                        i32.shl
                        i32.add
                        i32.le_u
                        br_if 1 (;@9;)
                      end
                      local.get 2
                      call $fn_1834
                      local.get 2
                      call $fn_2174
                      local.get 2
                      i32.load8_u offset=64
                      i32.const 1
                      i32.ne
                      br_if 3 (;@6;)
                      local.get 1
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 2
                      i32.load8_u
                      i32.const 3
                      i32.sub
                      i32.const 255
                      i32.and
                      i32.const 2
                      i32.ge_u
                      if  ;; label = @10
                        local.get 2
                        local.get 2
                        i32.load offset=28
                        local.tee 3
                        i32.const 8
                        i32.add
                        i32.store offset=28
                        local.get 3
                        local.get 2
                        i64.load offset=56 align=4
                        i64.store align=4
                      end
                      local.get 2
                      local.get 2
                      i32.load offset=28
                      local.tee 3
                      i32.const 8
                      i32.add
                      i32.store offset=28
                      local.get 3
                      local.get 1
                      i64.load align=4
                      i64.store align=4
                    end
                    local.get 2
                    i32.load offset=28
                    local.get 2
                    i32.load offset=24
                    local.get 1
                    local.get 1
                    i32.const 8
                    i32.add
                    local.get 1
                    i32.const 16
                    i32.add
                    local.get 1
                    i32.const 24
                    i32.add
                    local.get 35
                    local.get 18
                    local.get 1
                    local.get 34
                    call $fn_2518
                    call $fn_2042
                    local.set 7
                    block  ;; label = @9
                      local.get 2
                      i32.load8_u
                      local.tee 1
                      br_table 0 (;@9;) 3 (;@6;) 3 (;@6;) 0 (;@9;) 3 (;@6;)
                    end
                    local.get 7
                    i32.const 65535
                    i32.and
                    local.tee 9
                    i32.eqz
                    br_if 2 (;@6;)
                    i32.sub
                    i32.const 3
                    i32.shr_u
                    local.tee 8
                    i32.const 1
                    i32.sub
                    local.set 10
                    local.get 2
                    i32.load offset=48
                    local.set 5
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 1
                          i32.const 3
                          i32.sub
                          i32.const 255
                          i32.and
                          i32.const 2
                          i32.ge_u
                          if  ;; label = @12
                            i32.const 0
                            local.set 12
                            local.get 9
                            i32.const 8
                            i32.lt_u
                            br_if 1 (;@11;)
                            local.get 5
                            local.get 16
                            i32.lt_u
                            if  ;; label = @13
                              local.get 17
                              local.get 5
                              local.get 9
                              i32.const 6
                              i32.mul
                              i32.add
                              i32.lt_u
                              br_if 2 (;@11;)
                            end
                            local.get 5
                            local.get 7
                            i32.const 65528
                            i32.and
                            local.tee 4
                            i32.const 6
                            i32.mul
                            i32.add
                            local.set 1
                            local.get 8
                            i16x8.splat
                            local.set 31
                            local.get 10
                            i16x8.splat
                            local.set 32
                            v128.const i32x4 0x00010000 0x00030002 0x00050004 0x00070006
                            local.set 28
                            i32.const 0
                            local.set 11
                            local.get 2
                            i32.load16_u offset=52
                            local.set 6
                            loop  ;; label = @13
                              local.get 5
                              local.get 11
                              i32.const 6
                              i32.mul
                              i32.add
                              local.tee 3
                              local.get 6
                              i32.store16
                              local.get 3
                              local.get 32
                              local.get 28
                              i16x8.add
                              local.tee 29
                              v128.store16_lane offset=2 0
                              local.get 3
                              local.get 28
                              local.get 31
                              i16x8.add
                              local.tee 30
                              v128.store16_lane offset=4 0
                              local.get 3
                              local.get 6
                              i32.store16 offset=42
                              local.get 3
                              local.get 6
                              i32.store16 offset=36
                              local.get 3
                              local.get 6
                              i32.store16 offset=30
                              local.get 3
                              local.get 6
                              i32.store16 offset=24
                              local.get 3
                              local.get 6
                              i32.store16 offset=18
                              local.get 3
                              local.get 6
                              i32.store16 offset=12
                              local.get 3
                              local.get 6
                              i32.store16 offset=6
                              local.get 3
                              i32.const 44
                              i32.add
                              local.get 29
                              v128.store16_lane 7
                              local.get 3
                              i32.const 38
                              i32.add
                              local.get 29
                              v128.store16_lane 6
                              local.get 3
                              i32.const 32
                              i32.add
                              local.get 29
                              v128.store16_lane 5
                              local.get 3
                              i32.const 26
                              i32.add
                              local.get 29
                              v128.store16_lane 4
                              local.get 3
                              i32.const 20
                              i32.add
                              local.get 29
                              v128.store16_lane 3
                              local.get 3
                              i32.const 14
                              i32.add
                              local.get 29
                              v128.store16_lane 2
                              local.get 3
                              i32.const 8
                              i32.add
                              local.get 29
                              v128.store16_lane 1
                              local.get 3
                              i32.const 46
                              i32.add
                              local.get 30
                              v128.store16_lane 7
                              local.get 3
                              i32.const 40
                              i32.add
                              local.get 30
                              v128.store16_lane 6
                              local.get 3
                              i32.const 34
                              i32.add
                              local.get 30
                              v128.store16_lane 5
                              local.get 3
                              i32.const 28
                              i32.add
                              local.get 30
                              v128.store16_lane 4
                              local.get 3
                              i32.const 22
                              i32.add
                              local.get 30
                              v128.store16_lane 3
                              local.get 3
                              i32.const 16
                              i32.add
                              local.get 30
                              v128.store16_lane 2
                              local.get 3
                              i32.const 10
                              i32.add
                              local.get 30
                              v128.store16_lane 1
                              local.get 28
                              v128.const i32x4 0x00080008 0x00080008 0x00080008 0x00080008
                              i16x8.add
                              local.set 28
                              local.get 11
                              i32.const 8
                              i32.add
                              local.tee 11
                              local.get 4
                              i32.ne
                              br_if 0 (;@13;)
                            end
                            local.get 4
                            local.get 9
                            i32.eq
                            br_if 3 (;@9;)
                            br 2 (;@10;)
                          end
                          i32.const 0
                          local.set 3
                          block  ;; label = @12
                            local.get 9
                            i32.const 8
                            i32.lt_u
                            if  ;; label = @13
                              local.get 5
                              local.set 1
                              br 1 (;@12;)
                            end
                            local.get 10
                            i16x8.splat
                            local.get 8
                            i16x8.splat
                            i8x16.shuffle 0 1 16 17 0 1 16 17 0 1 16 17 0 1 16 17
                            local.set 29
                            local.get 5
                            local.get 7
                            i32.const 65528
                            i32.and
                            local.tee 3
                            i32.const 2
                            i32.shl
                            i32.add
                            local.set 1
                            v128.const i32x4 0x00010000 0x00030002 0x00050004 0x00070006
                            local.set 28
                            i32.const 0
                            local.set 4
                            loop  ;; label = @13
                              local.get 5
                              local.get 4
                              i32.const 2
                              i32.shl
                              i32.add
                              local.tee 12
                              local.get 28
                              local.get 28
                              i8x16.shuffle 8 9 8 9 10 11 10 11 12 13 12 13 14 15 14 15
                              local.get 29
                              i16x8.add
                              v128.store offset=16 align=2
                              local.get 12
                              local.get 28
                              local.get 28
                              i8x16.shuffle 0 1 0 1 2 3 2 3 4 5 4 5 6 7 6 7
                              local.get 29
                              i16x8.add
                              v128.store align=2
                              local.get 28
                              v128.const i32x4 0x00080008 0x00080008 0x00080008 0x00080008
                              i16x8.add
                              local.set 28
                              local.get 4
                              i32.const 8
                              i32.add
                              local.tee 4
                              local.get 3
                              i32.ne
                              br_if 0 (;@13;)
                            end
                            local.get 3
                            local.get 9
                            i32.eq
                            br_if 3 (;@9;)
                          end
                          loop  ;; label = @12
                            local.get 1
                            local.get 3
                            local.get 8
                            i32.add
                            i32.store16 offset=2
                            local.get 1
                            local.get 3
                            local.get 10
                            i32.add
                            i32.store16
                            local.get 1
                            i32.const 4
                            i32.add
                            local.set 1
                            local.get 3
                            i32.const 1
                            i32.add
                            local.tee 3
                            local.get 9
                            i32.ne
                            br_if 0 (;@12;)
                          end
                          br 2 (;@9;)
                        end
                        i32.const 0
                        local.set 4
                        local.get 5
                        local.set 1
                      end
                      local.get 4
                      local.set 3
                      local.get 7
                      i32.const 3
                      i32.and
                      local.tee 5
                      if  ;; label = @10
                        loop  ;; label = @11
                          local.get 1
                          local.get 2
                          i32.load16_u offset=52
                          i32.store16
                          local.get 1
                          local.get 3
                          local.get 8
                          i32.add
                          i32.store16 offset=4
                          local.get 1
                          local.get 3
                          local.get 10
                          i32.add
                          i32.store16 offset=2
                          local.get 3
                          i32.const 1
                          i32.add
                          local.set 3
                          local.get 1
                          i32.const 6
                          i32.add
                          local.set 1
                          local.get 12
                          i32.const 1
                          i32.add
                          local.tee 12
                          local.get 5
                          i32.ne
                          br_if 0 (;@11;)
                        end
                      end
                      local.get 4
                      local.get 9
                      i32.sub
                      i32.const -4
                      i32.gt_u
                      br_if 0 (;@9;)
                      local.get 8
                      i32.const 3
                      i32.add
                      local.set 4
                      local.get 10
                      i32.const 3
                      i32.add
                      local.set 5
                      local.get 8
                      i32.const 2
                      i32.add
                      local.set 12
                      local.get 10
                      i32.const 2
                      i32.add
                      local.set 6
                      local.get 8
                      i32.const 1
                      i32.add
                      local.set 11
                      loop  ;; label = @10
                        local.get 1
                        local.get 2
                        i32.load16_u offset=52
                        i32.store16
                        local.get 1
                        local.get 3
                        local.get 8
                        i32.add
                        local.tee 7
                        i32.store16 offset=4
                        local.get 1
                        local.get 3
                        local.get 10
                        i32.add
                        i32.store16 offset=2
                        local.get 2
                        i32.load16_u offset=52
                        local.set 13
                        local.get 1
                        local.get 3
                        local.get 11
                        i32.add
                        i32.store16 offset=10
                        local.get 1
                        local.get 7
                        i32.store16 offset=8
                        local.get 1
                        local.get 13
                        i32.store16 offset=6
                        local.get 2
                        i32.load16_u offset=52
                        local.set 7
                        local.get 1
                        local.get 3
                        local.get 12
                        i32.add
                        i32.store16 offset=16
                        local.get 1
                        local.get 3
                        local.get 6
                        i32.add
                        i32.store16 offset=14
                        local.get 1
                        local.get 7
                        i32.store16 offset=12
                        local.get 2
                        i32.load16_u offset=52
                        local.set 7
                        local.get 1
                        local.get 3
                        local.get 4
                        i32.add
                        i32.store16 offset=22
                        local.get 1
                        local.get 3
                        local.get 5
                        i32.add
                        i32.store16 offset=20
                        local.get 1
                        local.get 7
                        i32.store16 offset=18
                        local.get 1
                        i32.const 24
                        i32.add
                        local.set 1
                        local.get 3
                        i32.const 4
                        i32.add
                        local.tee 3
                        local.get 9
                        i32.ne
                        br_if 0 (;@10;)
                      end
                    end
                    local.get 2
                    local.get 1
                    i32.store offset=48
                    br 2 (;@6;)
                  end
                  local.get 2
                  i32.load8_u offset=64
                  i32.const 1
                  i32.ne
                  br_if 1 (;@6;)
                  block  ;; label = @8
                    local.get 2
                    i32.load offset=28
                    i32.const -8192
                    i32.sub
                    local.get 2
                    i32.load offset=24
                    local.get 2
                    i32.load offset=20
                    i32.const 3
                    i32.shl
                    i32.add
                    i32.le_u
                    if  ;; label = @9
                      local.get 2
                      i32.load offset=48
                      i32.const 2048
                      i32.const 0
                      i32.const 3072
                      local.get 2
                      i32.load8_u
                      local.tee 3
                      select
                      local.get 3
                      i32.const 3
                      i32.eq
                      select
                      i32.const 1
                      i32.shl
                      i32.add
                      local.get 2
                      i32.load offset=44
                      local.get 2
                      i32.load offset=40
                      i32.const 1
                      i32.shl
                      i32.add
                      i32.le_u
                      br_if 1 (;@8;)
                    end
                    local.get 2
                    call $fn_1834
                    local.get 2
                    call $fn_2174
                    local.get 2
                    i32.load8_u offset=64
                    i32.const 1
                    i32.ne
                    br_if 2 (;@6;)
                    local.get 1
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 2
                    i32.load8_u
                    i32.const 3
                    i32.sub
                    i32.const 255
                    i32.and
                    i32.const 2
                    i32.ge_u
                    if  ;; label = @9
                      local.get 2
                      local.get 2
                      i32.load offset=28
                      local.tee 3
                      i32.const 8
                      i32.add
                      i32.store offset=28
                      local.get 3
                      local.get 2
                      i64.load offset=56 align=4
                      i64.store align=4
                    end
                    local.get 2
                    local.get 2
                    i32.load offset=28
                    local.tee 3
                    i32.const 8
                    i32.add
                    i32.store offset=28
                    local.get 3
                    local.get 1
                    i64.load align=4
                    i64.store align=4
                  end
                  local.get 2
                  i32.load offset=28
                  local.get 2
                  i32.load offset=24
                  local.get 1
                  local.get 1
                  i32.const 8
                  i32.add
                  local.get 1
                  i32.const 16
                  i32.add
                  local.get 35
                  local.get 18
                  local.get 1
                  local.get 34
                  call $fn_2519
                  call $fn_1745
                  local.set 7
                  block  ;; label = @8
                    local.get 2
                    i32.load8_u
                    local.tee 1
                    br_table 0 (;@8;) 2 (;@6;) 2 (;@6;) 0 (;@8;) 2 (;@6;)
                  end
                  local.get 7
                  i32.const 65535
                  i32.and
                  local.tee 9
                  i32.eqz
                  br_if 1 (;@6;)
                  i32.sub
                  i32.const 3
                  i32.shr_u
                  local.tee 8
                  i32.const 1
                  i32.sub
                  local.set 10
                  local.get 2
                  i32.load offset=48
                  local.set 5
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 1
                        i32.const 3
                        i32.sub
                        i32.const 255
                        i32.and
                        i32.const 2
                        i32.ge_u
                        if  ;; label = @11
                          i32.const 0
                          local.set 12
                          local.get 9
                          i32.const 8
                          i32.lt_u
                          br_if 1 (;@10;)
                          local.get 5
                          local.get 16
                          i32.lt_u
                          if  ;; label = @12
                            local.get 17
                            local.get 5
                            local.get 9
                            i32.const 6
                            i32.mul
                            i32.add
                            i32.lt_u
                            br_if 2 (;@10;)
                          end
                          local.get 5
                          local.get 7
                          i32.const 65528
                          i32.and
                          local.tee 4
                          i32.const 6
                          i32.mul
                          i32.add
                          local.set 1
                          local.get 8
                          i16x8.splat
                          local.set 31
                          local.get 10
                          i16x8.splat
                          local.set 32
                          v128.const i32x4 0x00010000 0x00030002 0x00050004 0x00070006
                          local.set 28
                          i32.const 0
                          local.set 11
                          local.get 2
                          i32.load16_u offset=52
                          local.set 6
                          loop  ;; label = @12
                            local.get 5
                            local.get 11
                            i32.const 6
                            i32.mul
                            i32.add
                            local.tee 3
                            local.get 6
                            i32.store16
                            local.get 3
                            local.get 32
                            local.get 28
                            i16x8.add
                            local.tee 29
                            v128.store16_lane offset=2 0
                            local.get 3
                            local.get 28
                            local.get 31
                            i16x8.add
                            local.tee 30
                            v128.store16_lane offset=4 0
                            local.get 3
                            local.get 6
                            i32.store16 offset=42
                            local.get 3
                            local.get 6
                            i32.store16 offset=36
                            local.get 3
                            local.get 6
                            i32.store16 offset=30
                            local.get 3
                            local.get 6
                            i32.store16 offset=24
                            local.get 3
                            local.get 6
                            i32.store16 offset=18
                            local.get 3
                            local.get 6
                            i32.store16 offset=12
                            local.get 3
                            local.get 6
                            i32.store16 offset=6
                            local.get 3
                            i32.const 44
                            i32.add
                            local.get 29
                            v128.store16_lane 7
                            local.get 3
                            i32.const 38
                            i32.add
                            local.get 29
                            v128.store16_lane 6
                            local.get 3
                            i32.const 32
                            i32.add
                            local.get 29
                            v128.store16_lane 5
                            local.get 3
                            i32.const 26
                            i32.add
                            local.get 29
                            v128.store16_lane 4
                            local.get 3
                            i32.const 20
                            i32.add
                            local.get 29
                            v128.store16_lane 3
                            local.get 3
                            i32.const 14
                            i32.add
                            local.get 29
                            v128.store16_lane 2
                            local.get 3
                            i32.const 8
                            i32.add
                            local.get 29
                            v128.store16_lane 1
                            local.get 3
                            i32.const 46
                            i32.add
                            local.get 30
                            v128.store16_lane 7
                            local.get 3
                            i32.const 40
                            i32.add
                            local.get 30
                            v128.store16_lane 6
                            local.get 3
                            i32.const 34
                            i32.add
                            local.get 30
                            v128.store16_lane 5
                            local.get 3
                            i32.const 28
                            i32.add
                            local.get 30
                            v128.store16_lane 4
                            local.get 3
                            i32.const 22
                            i32.add
                            local.get 30
                            v128.store16_lane 3
                            local.get 3
                            i32.const 16
                            i32.add
                            local.get 30
                            v128.store16_lane 2
                            local.get 3
                            i32.const 10
                            i32.add
                            local.get 30
                            v128.store16_lane 1
                            local.get 28
                            v128.const i32x4 0x00080008 0x00080008 0x00080008 0x00080008
                            i16x8.add
                            local.set 28
                            local.get 11
                            i32.const 8
                            i32.add
                            local.tee 11
                            local.get 4
                            i32.ne
                            br_if 0 (;@12;)
                          end
                          local.get 4
                          local.get 9
                          i32.eq
                          br_if 3 (;@8;)
                          br 2 (;@9;)
                        end
                        i32.const 0
                        local.set 3
                        block  ;; label = @11
                          local.get 9
                          i32.const 8
                          i32.lt_u
                          if  ;; label = @12
                            local.get 5
                            local.set 1
                            br 1 (;@11;)
                          end
                          local.get 10
                          i16x8.splat
                          local.get 8
                          i16x8.splat
                          i8x16.shuffle 0 1 16 17 0 1 16 17 0 1 16 17 0 1 16 17
                          local.set 29
                          local.get 5
                          local.get 7
                          i32.const 65528
                          i32.and
                          local.tee 3
                          i32.const 2
                          i32.shl
                          i32.add
                          local.set 1
                          v128.const i32x4 0x00010000 0x00030002 0x00050004 0x00070006
                          local.set 28
                          i32.const 0
                          local.set 4
                          loop  ;; label = @12
                            local.get 5
                            local.get 4
                            i32.const 2
                            i32.shl
                            i32.add
                            local.tee 12
                            local.get 28
                            local.get 28
                            i8x16.shuffle 8 9 8 9 10 11 10 11 12 13 12 13 14 15 14 15
                            local.get 29
                            i16x8.add
                            v128.store offset=16 align=2
                            local.get 12
                            local.get 28
                            local.get 28
                            i8x16.shuffle 0 1 0 1 2 3 2 3 4 5 4 5 6 7 6 7
                            local.get 29
                            i16x8.add
                            v128.store align=2
                            local.get 28
                            v128.const i32x4 0x00080008 0x00080008 0x00080008 0x00080008
                            i16x8.add
                            local.set 28
                            local.get 4
                            i32.const 8
                            i32.add
                            local.tee 4
                            local.get 3
                            i32.ne
                            br_if 0 (;@12;)
                          end
                          local.get 3
                          local.get 9
                          i32.eq
                          br_if 3 (;@8;)
                        end
                        loop  ;; label = @11
                          local.get 1
                          local.get 3
                          local.get 8
                          i32.add
                          i32.store16 offset=2
                          local.get 1
                          local.get 3
                          local.get 10
                          i32.add
                          i32.store16
                          local.get 1
                          i32.const 4
                          i32.add
                          local.set 1
                          local.get 3
                          i32.const 1
                          i32.add
                          local.tee 3
                          local.get 9
                          i32.ne
                          br_if 0 (;@11;)
                        end
                        br 2 (;@8;)
                      end
                      i32.const 0
                      local.set 4
                      local.get 5
                      local.set 1
                    end
                    local.get 4
                    local.set 3
                    local.get 7
                    i32.const 3
                    i32.and
                    local.tee 5
                    if  ;; label = @9
                      loop  ;; label = @10
                        local.get 1
                        local.get 2
                        i32.load16_u offset=52
                        i32.store16
                        local.get 1
                        local.get 3
                        local.get 8
                        i32.add
                        i32.store16 offset=4
                        local.get 1
                        local.get 3
                        local.get 10
                        i32.add
                        i32.store16 offset=2
                        local.get 3
                        i32.const 1
                        i32.add
                        local.set 3
                        local.get 1
                        i32.const 6
                        i32.add
                        local.set 1
                        local.get 12
                        i32.const 1
                        i32.add
                        local.tee 12
                        local.get 5
                        i32.ne
                        br_if 0 (;@10;)
                      end
                    end
                    local.get 4
                    local.get 9
                    i32.sub
                    i32.const -4
                    i32.gt_u
                    br_if 0 (;@8;)
                    local.get 8
                    i32.const 3
                    i32.add
                    local.set 4
                    local.get 10
                    i32.const 3
                    i32.add
                    local.set 5
                    local.get 8
                    i32.const 2
                    i32.add
                    local.set 12
                    local.get 10
                    i32.const 2
                    i32.add
                    local.set 6
                    local.get 8
                    i32.const 1
                    i32.add
                    local.set 11
                    loop  ;; label = @9
                      local.get 1
                      local.get 2
                      i32.load16_u offset=52
                      i32.store16
                      local.get 1
                      local.get 3
                      local.get 8
                      i32.add
                      local.tee 7
                      i32.store16 offset=4
                      local.get 1
                      local.get 3
                      local.get 10
                      i32.add
                      i32.store16 offset=2
                      local.get 2
                      i32.load16_u offset=52
                      local.set 13
                      local.get 1
                      local.get 3
                      local.get 11
                      i32.add
                      i32.store16 offset=10
                      local.get 1
                      local.get 7
                      i32.store16 offset=8
                      local.get 1
                      local.get 13
                      i32.store16 offset=6
                      local.get 2
                      i32.load16_u offset=52
                      local.set 7
                      local.get 1
                      local.get 3
                      local.get 12
                      i32.add
                      i32.store16 offset=16
                      local.get 1
                      local.get 3
                      local.get 6
                      i32.add
                      i32.store16 offset=14
                      local.get 1
                      local.get 7
                      i32.store16 offset=12
                      local.get 2
                      i32.load16_u offset=52
                      local.set 7
                      local.get 1
                      local.get 3
                      local.get 4
                      i32.add
                      i32.store16 offset=22
                      local.get 1
                      local.get 3
                      local.get 5
                      i32.add
                      i32.store16 offset=20
                      local.get 1
                      local.get 7
                      i32.store16 offset=18
                      local.get 1
                      i32.const 24
                      i32.add
                      local.set 1
                      local.get 3
                      i32.const 4
                      i32.add
                      local.tee 3
                      local.get 9
                      i32.ne
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 2
                  local.get 1
                  i32.store offset=48
                  br 1 (;@6;)
                end
                local.get 2
                i32.load offset=160
                local.tee 1
                local.get 15
                i32.eq
                br_if 0 (;@6;)
                local.get 1
                call $free_if_nonzero_208
              end
              local.get 2
              i32.const 72
              i32.add
              local.get 26
              call $fn_392
              local.get 2
              i32.load8_u offset=88
              br_if 0 (;@5;)
            end
          end
          local.get 19
          i32.const 1
          i32.add
          local.tee 19
          local.get 0
          i32.load offset=52
          i32.lt_s
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      unreachable
    end
    local.get 2
    i32.load8_u offset=64
    local.get 2
    call $fn_1834
    local.get 2
    i32.load offset=32
    local.tee 0
    if  ;; label = @1
      local.get 0
      local.get 0
      i32.load
      i32.load offset=12
      call_indirect (type 0)
    end
    local.get 2
    i32.load offset=12
    local.tee 0
    if  ;; label = @1
      local.get 0
      local.get 0
      i32.load
      i32.load offset=12
      call_indirect (type 0)
    end
    local.get 2
    i32.const 336
    i32.add
    global.set 0
    i32.const 1
    i32.and)
  ;; Function 12078
  ;; Public source: (anonymous namespace)::DefaultPathOp::onCreateProgramInfo(GrCaps const*, SkArenaAlloc*, GrSurfaceProxyView const&, bool, GrAppliedClip&&, GrDstProxyView const&, GrXferBarrierFlags, GrLoadOp) | src/gpu/ganesh/ops/DefaultPathRenderer.cpp | match: exact
  ;; Initial table slot: 8513
  (func $fn_12078 (type 21) (param i32 i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 96
    i32.sub
    local.tee 9
    global.set 0
    local.get 9
    i32.const 0
    i32.store offset=28
    local.get 9
    local.get 0
    v128.load offset=72 align=4
    v128.store offset=32 align=4
    local.get 9
    local.get 0
    i32.load8_u offset=88
    i32.store8 offset=12
    local.get 9
    i32.const 1
    i32.store offset=8
    local.get 0
    i32.load8_u offset=65
    local.set 10
    local.get 9
    i32.const 0
    i32.store offset=4
    local.get 9
    local.get 10
    i32.const 2
    i32.shr_u
    i32.const 1
    i32.and
    i32.store
    block  ;; label = @1
      local.get 0
      local.get 0
      i32.const 60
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
      local.tee 2
      local.get 9
      i32.const 8
      i32.add
      local.tee 1
      local.get 9
      local.get 0
      i32.const 92
      i32.add
      call $fn_1600
      block (result i32)  ;; label = @2
        i32.const 0
        local.get 0
        i32.load8_u offset=132
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        drop
        i32.const 3
        local.get 0
        i32.load offset=52
        local.tee 3
        i32.const 1
        i32.gt_s
        br_if 0 (;@2;)
        drop
        local.get 3
        i32.const 1
        i32.ne
        br_if 1 (;@1;)
        local.get 1
        local.get 2
        local.get 0
        i32.load offset=48
        i32.const 0
        call $fn_651
        local.tee 0
        call $fn_392
        block  ;; label = @3
          local.get 9
          i32.load8_u offset=24
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 1
          local.get 0
          call $fn_392
          local.get 9
          i32.load8_u offset=24
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          loop  ;; label = @4
            i32.const 3
            local.get 9
            i32.load8_u offset=8
            i32.eqz
            br_if 2 (;@2;)
            drop
            local.get 9
            i32.const 8
            i32.add
            local.get 0
            call $fn_392
            local.get 9
            i32.load8_u offset=24
            br_if 0 (;@4;)
          end
        end
        i32.const 4
      end
      local.get 7
      local.get 8
      call $fn_1845
      i32.store offset=152
      local.get 9
      i32.const 96
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 12079
  ;; Public source: (anonymous namespace)::DefaultPathOp::fixedFunctionFlags() const | src/gpu/ganesh/ops/DefaultPathRenderer.cpp | match: exact
  ;; Initial table slot: 8511
  (func $fn_12079 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 60
    i32.add
    call $fn_2188)
  ;; Function 12080
  ;; Public source: (anonymous namespace)::DefaultPathOp::finalize(GrCaps const&, GrAppliedClip const*, GrClampType) | src/gpu/ganesh/ops/DefaultPathRenderer.cpp | match: exact
  ;; Initial table slot: 8510
  (func $fn_12080 (type 9) (param i32 i32 i32 i32 i32)
    local.get 0
    local.get 1
    i32.const 60
    i32.add
    local.get 2
    local.get 3
    local.get 4
    local.get 1
    i32.load8_u offset=88
    i32.const 255
    i32.ne
    local.get 1
    i32.const 72
    i32.add
    i32.const 0
    call $fn_1604)
  ;; Function 12081
  ;; Public source: (anonymous namespace)::DefaultPathOp::onExecute(GrOpFlushState*, SkRect const&) | src/gpu/ganesh/ops/DefaultPathRenderer.cpp | match: exact
  ;; Initial table slot: 8509
  (func $fn_12081 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    i32.load offset=148
    i32.eqz
    if  ;; label = @1
      i32.const 1
      return
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=152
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
        i32.load offset=152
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
      i32.const 0
      local.set 3
      local.get 0
      i32.load offset=152
      local.tee 2
      i32.load offset=132
      local.set 4
      local.get 2
      i32.load offset=124
      local.set 5
      block  ;; label = @2
        local.get 1
        i32.load offset=216
        local.tee 2
        i32.load offset=24
        br_if 0 (;@2;)
        local.get 2
        local.get 4
        i32.const 0
        local.get 5
        local.get 2
        i32.load
        i32.load offset=32
        call_indirect (type 8)
        br_if 0 (;@2;)
        local.get 2
        i32.const 2
        i32.store offset=24
      end
      i32.const 1
      local.set 4
      local.get 0
      i32.load offset=148
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 1
        local.get 0
        i32.load offset=140
        local.get 3
        i32.const 2
        i32.shl
        i32.add
        i32.load
        call $fn_704
        local.tee 4
        i32.eqz
        br_if 1 (;@1;)
        local.get 3
        i32.const 1
        i32.add
        local.tee 3
        local.get 0
        i32.load offset=148
        i32.lt_s
        br_if 0 (;@2;)
      end
    end
    local.get 4)
  ;; Function 12082
  ;; Public source: (anonymous namespace)::DefaultPathOp::onCombineIfPossible(GrOp*, SkArenaAlloc*, GrCaps const&) | src/gpu/ganesh/ops/DefaultPathRenderer.cpp | match: likely
  ;; Initial table slot: 8508
  (func $fn_12082 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    i32.const 2
    local.set 5
    block  ;; label = @1
      local.get 0
      i32.const 60
      i32.add
      local.get 1
      i32.const 60
      i32.add
      i32.const 0
      call $fn_1603
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=84
      local.get 1
      f32.load offset=84
      f32.ne
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=72
      local.get 1
      f32.load offset=72
      f32.ne
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=76
      local.get 1
      f32.load offset=76
      f32.ne
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=80
      local.get 1
      f32.load offset=80
      f32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load8_u offset=88
      local.get 1
      i32.load8_u offset=88
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.ne
      if  ;; label = @2
        local.get 0
        i32.const 92
        i32.add
        local.get 1
        i32.const 92
        i32.add
        i32.const 36
        call $fn_219
        br_if 1 (;@1;)
      end
      local.get 0
      i32.load8_u offset=132
      local.get 1
      i32.load8_u offset=132
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=48
      local.set 7
      block  ;; label = @2
        local.get 1
        i32.load offset=52
        local.tee 4
        local.get 0
        i32.load offset=56
        i32.const 1
        i32.shr_u
        local.get 0
        i32.load offset=52
        local.tee 3
        i32.sub
        i32.le_s
        if  ;; label = @3
          local.get 0
          i32.load offset=48
          local.set 1
          br 1 (;@2;)
        end
        i32.const 357913941
        local.get 3
        i32.sub
        local.get 4
        i32.lt_s
        if  ;; label = @3
          call $fn_230
          local.get 0
          i32.load offset=52
          local.set 3
        end
        local.get 2
        i64.const 357913941
        i64.store offset=24
        local.get 2
        i32.const 12
        i32.store offset=16
        local.get 2
        i32.const 8
        i32.add
        local.get 2
        i32.const 16
        i32.add
        local.get 3
        local.get 4
        i32.add
        f64.const 0x1.8p+0 (;=1.5;)
        call $fn_220
        local.get 2
        i32.load offset=12
        local.set 5
        local.get 2
        i32.load offset=8
        local.set 1
        block  ;; label = @3
          local.get 0
          i32.load offset=52
          i32.const 12
          i32.mul
          local.tee 3
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          local.get 0
          i32.load offset=48
          local.get 3
          memory.copy
        end
        local.get 0
        i32.load8_u offset=56
        i32.const 1
        i32.and
        if  ;; label = @3
          local.get 0
          i32.load offset=48
          call $free_if_nonzero_208
        end
        local.get 0
        local.get 1
        i32.store offset=48
        local.get 0
        local.get 5
        i32.const 12
        i32.div_u
        i32.const 1
        i32.shl
        i32.const 1
        i32.or
        i32.store offset=56
        local.get 0
        i32.load offset=52
        local.set 3
      end
      local.get 0
      local.get 3
      local.get 4
      i32.add
      i32.store offset=52
      i32.const 0
      local.set 5
      local.get 4
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      local.get 3
      i32.const 12
      i32.mul
      i32.add
      local.set 8
      i32.const 0
      local.set 0
      loop  ;; label = @2
        local.get 8
        local.get 0
        i32.const 12
        i32.mul
        local.tee 3
        i32.add
        local.set 1
        local.get 3
        local.get 7
        i32.add
        local.tee 6
        i32.load
        local.tee 3
        if  ;; label = @3
          local.get 3
          i32.const 1
          i32.atomic.rmw.add
          drop
        end
        local.get 1
        local.get 3
        i32.store
        local.get 1
        local.get 6
        i32.load16_u offset=4
        i32.store16 offset=4
        local.get 1
        local.get 6
        f32.load offset=8
        f32.store offset=8
        local.get 0
        i32.const 1
        i32.add
        local.tee 0
        local.get 4
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 2
    i32.const 32
    i32.add
    global.set 0
    local.get 5)
  ;; Function 12083
  ;; Public source: (anonymous namespace)::DefaultPathOp::visitProxies(std::__2::function<void (GrSurfaceProxy*, skgpu::Mipmapped)> const&) const | src/gpu/ganesh/ops/DefaultPathRenderer.cpp | match: exact
  ;; Initial table slot: 8507
  (func $fn_12083 (type 2) (param i32 i32)
    (local i32)
    local.get 0
    i32.load offset=152
    local.tee 2
    if  ;; label = @1
      local.get 2
      i32.load offset=124
      local.get 1
      call $fn_546
      return
    end
    local.get 0
    i32.load offset=60
    local.tee 0
    if  ;; label = @1
      local.get 0
      local.get 1
      call $fn_596
    end)
  ;; Function 12084
  ;; Public source: (anonymous namespace)::DefaultPathOp::name() const | src/gpu/ganesh/ops/DefaultPathRenderer.cpp | match: exact
  ;; Initial table slot: 8506
  (func $fn_12084 (type 1) (param i32) (result i32)
    i32.const 46004)
  ;; Function 12085
  ;; Public source: (anonymous namespace)::DefaultPathOp::~DefaultPathOp() | match: likely
  ;; Initial table slot: 8505
  (func $fn_12085 (type 0) (param i32)
    (local i32 i32)
    local.get 0
    i32.const 136
    i32.add
    call $fn_264
    drop
    local.get 0
    i32.const 60
    i32.add
    call $fn_487
    local.get 0
    i32.load offset=52
    local.tee 2
    if  ;; label = @1
      local.get 0
      i32.load offset=48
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
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load8_u offset=56
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=48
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
  ;; Function 12086
  ;; Public source: portable::cmpne_2_floats(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 715
  (func $fn_12086 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.get 12
    v128.load offset=32
    f32x4.ne
    v128.store
    local.get 12
    local.get 12
    v128.load offset=16
    local.get 12
    v128.load offset=48
    f32x4.ne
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
  ;; Function 12087
  ;; Public source: (anonymous namespace)::DefaultPathOp::~DefaultPathOp() | src/gpu/ganesh/ops/DefaultPathRenderer.cpp | match: exact
  ;; Initial table slot: 8504
  (func $fn_12087 (type 1) (param i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.const 136
    i32.add
    call $fn_264
    drop
    local.get 0
    i32.const 60
    i32.add
    call $fn_487
    local.get 0
    i32.load offset=52
    local.tee 2
    if  ;; label = @1
      local.get 0
      i32.load offset=48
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
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load8_u offset=56
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=48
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
  ;; Function 12088
  ;; Initial table slot: 8499
  (func $fn_12088 (type 1) (param i32) (result i32)
    i32.const 30328)
  ;; Function 12089
  ;; Public source: skgpu::ganesh::DefaultPathRenderer::onStencilPath(skgpu::ganesh::PathRenderer::StencilPathArgs const&) | src/gpu/ganesh/ops/DefaultPathRenderer.cpp | match: exact
  ;; Initial table slot: 8503
  (func $fn_12089 (type 2) (param i32 i32)
    (local i32)
    global.get 0
    i32.const 32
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
      i32.const 55239
      call $fn_236
      local.tee 2
      call $fn_352
      local.get 2
      call $fn_209
      drop
    end
    local.get 0
    i64.const 0
    i64.store offset=4 align=4
    local.get 0
    i32.const 0
    i32.store8 offset=12
    local.get 0
    i32.const 1845624
    i32.store
    local.get 0
    i32.const 873016
    v128.load align=4
    v128.store offset=16 align=4
    local.get 1
    i32.load offset=4
    local.get 0
    local.get 1
    i32.load8_u offset=24
    i32.const 1
    i32.shl
    i32.const 2
    i32.and
    i32.const 1838316
    i32.load
    local.get 1
    i32.load offset=8
    local.get 1
    i32.load offset=16
    local.get 1
    i32.load offset=20
    i32.const 1
    call $fn_6164
    drop
    local.get 0
    i32.load offset=8
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=8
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
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 12090
  ;; Public source: skgpu::ganesh::DefaultPathRenderer::onDrawPath(skgpu::ganesh::PathRenderer::DrawPathArgs const&) | src/gpu/ganesh/ops/DefaultPathRenderer.cpp | match: exact
  ;; Initial table slot: 8501
  (func $fn_12090 (type 3) (param i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 16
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
      i32.const 12
      i32.add
      i32.const 54991
      call $fn_236
      local.tee 2
      call $fn_352
      local.get 2
      call $fn_209
      drop
    end
    local.get 1
    i32.load offset=12
    local.get 1
    i32.load offset=4
    i32.const 2
    i32.const 0
    local.get 1
    i32.load offset=32
    select
    local.get 1
    i32.load offset=8
    local.get 1
    i32.load offset=16
    local.get 1
    i32.load offset=24
    local.get 1
    i32.load offset=28
    i32.const 0
    call $fn_6164
    local.get 0
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 12091
  ;; Initial table slot: 8502
  (func $fn_12091 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 0
    global.set 0
    local.get 1
    i32.load offset=16
    i32.const 56
    i32.add
    local.get 1
    i32.load offset=12
    i32.const 0
    call $fn_1837
    local.set 3
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load offset=16
        local.tee 2
        i32.load8_u offset=4
        i32.const 1
        i32.shr_u
        local.get 2
        i32.load8_u offset=55
        local.get 2
        i32.load8_u offset=52
        i32.const 4
        i32.eq
        select
        i32.const 1
        i32.and
        if (result i32)  ;; label = @3
          i32.const 0
        else
          local.get 2
          i32.const 56
          i32.add
          local.tee 4
          call $fn_263
          i32.const 1
          i32.ne
          br_if 1 (;@2;)
          local.get 2
          i32.load offset=72
          br_if 1 (;@2;)
          local.get 2
          local.get 4
          call $fn_263
          i32.const 1
          i32.eq
          local.get 2
          i32.load offset=72
          i32.eqz
          i32.and
          call $fn_1033
        end
        local.get 3
        i32.or
        br_if 0 (;@2;)
        i32.const 0
        local.set 2
        local.get 1
        i32.load offset=4
        local.get 1
        i32.load
        call $fn_3780
        i32.eqz
        br_if 1 (;@1;)
      end
      i32.const 0
      local.set 2
      block  ;; label = @2
        local.get 1
        i32.load offset=28
        br_table 0 (;@2;) 1 (;@1;) 0 (;@2;) 1 (;@1;)
      end
      local.get 3
      local.get 1
      i32.load offset=16
      local.tee 4
      i32.const 56
      i32.add
      call $fn_263
      i32.const 1
      i32.eq
      local.get 4
      i32.load offset=72
      i32.eqz
      i32.and
      i32.or
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 3
      local.get 1
      i32.load
      i32.load8_u offset=21
      i32.const 7
      i32.shr_u
      i32.and
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.load offset=16
      local.tee 1
      local.get 1
      i32.const 56
      i32.add
      call $fn_263
      i32.const 1
      i32.eq
      local.get 1
      i32.load offset=72
      i32.eqz
      i32.and
      call $fn_584
      local.get 0
      local.get 0
      i32.load
      i64.load offset=52 align=4
      i64.store offset=8 align=4
      local.get 0
      i32.load offset=12
      i32.const 16385
      i32.lt_s
      local.set 2
      local.get 0
      call $fn_217
      drop
    end
    local.get 0
    i32.const 16
    i32.add
    global.set 0
    local.get 2)
  ;; Function 12092
  ;; Public source: skgpu::ganesh::DefaultPathRenderer::onGetStencilSupport(GrStyledShape const&) const | src/gpu/ganesh/ops/DefaultPathRenderer.cpp | match: exact
  ;; Initial table slot: 8500
  (func $fn_12092 (type 3) (param i32 i32) (result i32)
    block (result i32)  ;; label = @1
      i32.const 1
      local.get 1
      i32.load8_u offset=4
      i32.const 1
      i32.shr_u
      local.get 1
      i32.load8_u offset=55
      local.get 1
      i32.load8_u offset=52
      i32.const 4
      i32.eq
      select
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      drop
      block  ;; label = @2
        local.get 1
        i32.const 56
        i32.add
        local.tee 0
        call $fn_263
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=72
        br_if 0 (;@2;)
        i32.const 1
        local.get 1
        local.get 0
        call $fn_263
        i32.const 1
        i32.eq
        local.get 1
        i32.load offset=72
        i32.eqz
        i32.and
        call $fn_1033
        i32.eqz
        br_if 1 (;@1;)
        drop
      end
      i32.const 2
    end)
  ;; Function 12093
  ;; Initial table slot: 8497
  (func $fn_12093 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.const 1847876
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
      call $fn_241
    end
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
  ;; Function 12094
  ;; Public source: portable::cmpne_float(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 714
  (func $fn_12094 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.get 12
    v128.load offset=16
    f32x4.ne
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
  ;; Function 12095
  ;; Initial table slot: 8495
  (func $fn_12095 (type 2) (param i32 i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    i32.load offset=8
    local.set 2
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load8_u offset=16
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 2
            i32.load offset=112
            if  ;; label = @5
              local.get 2
              local.get 2
              i32.load offset=156
              i32.const 4
              i32.ne
              local.get 2
              i32.load
              i32.load offset=64
              call_indirect (type 2)
              local.get 2
              i32.const 0
              i32.store offset=144
            end
            br 1 (;@3;)
          end
          local.get 2
          local.get 0
          i32.load offset=20
          local.get 0
          i32.load offset=24
          local.get 1
          i32.mul
          call $fn_1076
          i32.eqz
          br_if 1 (;@2;)
          local.get 0
          i32.load offset=20
          call $free_if_nonzero_208
        end
        local.get 0
        i32.load offset=8
        local.set 2
        local.get 0
        i32.const 0
        i32.store offset=8
        local.get 3
        local.get 2
        i32.store offset=4
        local.get 0
        i32.load offset=24
        local.set 5
        i32.const 24
        call $allocate_or_abort_207
        local.set 2
        local.get 3
        i32.load offset=4
        local.set 4
        local.get 3
        i32.const 0
        i32.store offset=4
        local.get 2
        i32.const 0
        i32.store offset=20
        local.get 2
        local.get 4
        i32.store offset=16
        local.get 2
        local.get 5
        i32.store offset=12
        local.get 2
        local.get 1
        i32.store offset=8
        local.get 2
        i64.const 1
        i64.store align=4
        block  ;; label = @3
          local.get 4
          i32.eqz
          br_if 0 (;@3;)
          local.get 4
          i32.load offset=112
          local.tee 1
          if (result i32)  ;; label = @4
            local.get 1
            i32.load offset=16
          else
            i32.const 0
          end
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          local.get 1
          i32.load offset=48
          i32.store offset=20
        end
        local.get 3
        local.get 2
        i32.store offset=8
        local.get 3
        i32.load offset=8
        local.set 2
        local.get 3
        i32.const 0
        i32.store offset=8
        local.get 0
        i32.load offset=4
        local.set 1
        local.get 0
        local.get 2
        i32.store offset=4
        block  ;; label = @3
          local.get 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.const -1
          i32.atomic.rmw.add
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 1
            call $fn_569
            call $free
          end
          local.get 3
          i32.load offset=8
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.const -1
          i32.atomic.rmw.add
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 1
          call $fn_569
          call $free
        end
        block  ;; label = @3
          local.get 3
          i32.load offset=4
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
          call $fn_241
        end
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=8
      local.set 2
      local.get 0
      i32.const 0
      i32.store offset=8
      block  ;; label = @2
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
        call $fn_241
      end
      local.get 0
      local.get 0
      i32.load offset=20
      local.get 0
      i32.load offset=24
      local.get 1
      i32.mul
      call $fn_588
      local.tee 2
      i32.store offset=20
      local.get 3
      i32.const 12
      i32.add
      local.get 2
      local.get 1
      local.get 0
      i32.load offset=24
      call $fn_6098
      local.get 3
      i32.load offset=12
      local.set 2
      local.get 3
      i32.const 0
      i32.store offset=12
      local.get 0
      i32.load offset=4
      local.set 1
      local.get 0
      local.get 2
      i32.store offset=4
      block  ;; label = @2
        local.get 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const -1
        i32.atomic.rmw.add
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 1
          call $fn_569
          call $free
        end
        local.get 3
        i32.load offset=12
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const -1
        i32.atomic.rmw.add
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 1
        call $fn_569
        call $free
      end
    end
    local.get 0
    i64.const 0
    i64.store offset=20 align=4
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 12096
  ;; Initial table slot: 8494
  (func $fn_12096 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i32.const 12
    i32.add
    local.get 0
    i32.load offset=12
    i32.const -1
    local.get 2
    i64.extend_i32_u
    local.get 1
    i64.extend_i32_u
    i64.mul
    local.tee 7
    i32.wrap_i64
    local.get 7
    i64.const 32
    i64.shr_u
    i32.wrap_i64
    select
    local.tee 6
    i32.const 0
    i32.const 1
    call $fn_2203
    local.get 3
    i32.load offset=12
    local.set 2
    local.get 3
    i32.const 0
    i32.store offset=12
    local.get 0
    i32.load offset=8
    local.set 5
    local.get 0
    local.get 2
    i32.store offset=8
    local.get 5
    if  ;; label = @1
      local.get 5
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 5
        call $fn_241
      end
      block  ;; label = @2
        local.get 3
        i32.load offset=12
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
      local.get 0
      i32.load offset=8
      local.set 2
    end
    local.get 2
    if  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load8_u offset=16
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.load offset=20
          local.set 4
          br 1 (;@2;)
        end
        local.get 0
        local.get 2
        call $fn_1279
        local.tee 4
        i32.store offset=20
      end
      local.get 4
      i32.eqz
      if  ;; label = @2
        local.get 6
        i32.const 2
        call $fn_313
        local.set 4
        local.get 0
        i32.const 0
        i32.store8 offset=16
        local.get 0
        local.get 4
        i32.store offset=20
      end
      local.get 0
      local.get 1
      i32.store offset=24
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0
    local.get 4)
  ;; Function 12097
  ;; Initial table slot: 8496
  (func $fn_12097 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 1847876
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
      call $fn_241
    end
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
  ;; Function 12098
  ;; Initial table slot: 8492
  (func $fn_12098 (type 0) (param i32)
    (local i32 i32)
    local.get 0
    i32.const 1847852
    i32.store
    block  ;; label = @1
      local.get 0
      i32.load offset=48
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
    i32.load offset=12
    local.tee 1
    local.get 0
    i32.const 16
    i32.add
    i32.ne
    if  ;; label = @1
      local.get 1
      call $free_if_nonzero_208
    end
    local.get 0
    call $free)
  ;; Function 12099
  ;; Initial table slot: 8491
  (func $fn_12099 (type 1) (param i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.const 1847852
    i32.store
    block  ;; label = @1
      local.get 0
      i32.load offset=48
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
    i32.load offset=12
    local.tee 1
    local.get 0
    i32.const 16
    i32.add
    i32.ne
    if  ;; label = @1
      local.get 1
      call $free_if_nonzero_208
    end
    local.get 0)
