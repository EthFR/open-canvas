  ;; Function 765
  (func $fn_765 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 3
    i32.load
    local.set 5
    local.get 3
    i32.const 0
    i32.store
    local.get 0
    local.get 2
    i32.store offset=12
    local.get 0
    local.get 1
    i32.store offset=8
    local.get 0
    i32.const 0
    i32.store offset=4
    local.get 0
    local.get 5
    i32.store
    local.get 4
    i32.const 12
    i32.add
    call $fn_508
    i32.const 3
    local.get 0
    i32.load
    i32.const 3
    call $fn_2206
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
  ;; Function 766
  ;; Public source: GrBlendFragmentProcessor::Make(std::__2::unique_ptr<GrFragmentProcessor, std::__2::default_delete<GrFragmentProcessor>>, std::__2::unique_ptr<GrFragmentProcessor, std::__2::default_delete<GrFragmentProcessor>>, SkBlendMode, bool) | src/gpu/ganesh/effects/GrBlendFragmentProcessor.cpp | match: exact
  (func $fn_766 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 6
    global.set 0
    i32.const 52
    call $fn_357
    local.set 5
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
                              local.get 2
                              i32.const 1
                              i32.sub
                              br_table 0 (;@13;) 7 (;@6;) 4 (;@9;) 4 (;@9;) 1 (;@12;) 1 (;@12;) 5 (;@8;) 5 (;@8;) 2 (;@11;) 3 (;@10;) 5 (;@8;) 4 (;@9;) 1 (;@12;) 3 (;@10;) 4 (;@9;) 4 (;@9;) 4 (;@9;) 4 (;@9;) 4 (;@9;) 4 (;@9;) 4 (;@9;) 4 (;@9;) 4 (;@9;) 4 (;@9;) 4 (;@9;) 4 (;@9;) 4 (;@9;) 4 (;@9;) 5 (;@8;)
                            end
                            local.get 0
                            i32.eqz
                            if  ;; label = @13
                              i32.const 3
                              local.set 4
                              br 11 (;@2;)
                            end
                            local.get 0
                            i32.load offset=32
                            i32.const 3
                            i32.and
                            local.set 4
                            br 9 (;@3;)
                          end
                          block  ;; label = @12
                            local.get 0
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 1
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 0
                            i32.load offset=32
                            local.get 1
                            i32.load offset=32
                            i32.and
                            i32.const 2
                            i32.and
                            local.set 4
                            br 5 (;@7;)
                          end
                          local.get 0
                          if  ;; label = @12
                            local.get 0
                            i32.load offset=32
                            i32.const 3
                            i32.and
                            local.set 4
                            br 5 (;@7;)
                          end
                          local.get 1
                          i32.eqz
                          br_if 4 (;@7;)
                          local.get 1
                          i32.load offset=32
                          i32.const 3
                          i32.and
                          local.set 4
                          br 4 (;@7;)
                        end
                        i32.const 2
                        local.set 4
                        local.get 1
                        br_if 5 (;@5;)
                        br 6 (;@4;)
                      end
                      local.get 0
                      i32.eqz
                      if  ;; label = @10
                        i32.const 2
                        local.set 4
                        br 3 (;@7;)
                      end
                      local.get 0
                      i32.load offset=32
                      i32.const 2
                      i32.and
                      local.set 4
                      br 2 (;@7;)
                    end
                    i32.const 7
                    local.set 4
                    local.get 0
                    if  ;; label = @9
                      local.get 0
                      i32.load offset=32
                      local.set 4
                    end
                    local.get 1
                    if (result i32)  ;; label = @9
                      local.get 1
                      i32.load offset=32
                    else
                      i32.const 7
                    end
                    local.get 4
                    i32.or
                    i32.const 2
                    i32.and
                    local.set 4
                  end
                  local.get 2
                  i32.const 24
                  i32.gt_s
                  br_if 6 (;@1;)
                end
                local.get 2
                i32.const 19
                i32.sub
                br_table 5 (;@1;) 2 (;@4;) 5 (;@1;) 2 (;@4;)
              end
              i32.const 3
              local.set 4
              local.get 1
              i32.eqz
              br_if 1 (;@4;)
            end
            local.get 1
            i32.load offset=32
            local.get 4
            i32.and
            local.set 4
          end
          local.get 0
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 0
        i32.load8_u offset=32
        i32.const 4
        i32.and
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 1
      if  ;; label = @2
        local.get 1
        i32.load8_u offset=32
        i32.const 4
        i32.and
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 4
      i32.const 4
      i32.or
      local.set 4
    end
    local.get 5
    local.get 5
    i32.const 8
    i32.add
    i32.store offset=16
    local.get 5
    i32.const 3
    i32.store offset=4
    local.get 5
    i32.const 0
    i32.store8 offset=40
    local.get 5
    i32.const 0
    i32.store offset=36
    local.get 5
    i32.const 0
    i32.store offset=28
    local.get 5
    i64.const 17179869184
    i64.store offset=20 align=4
    local.get 5
    local.get 2
    i32.const 2
    i32.gt_u
    local.get 3
    i32.and
    i32.store8 offset=48
    local.get 5
    local.get 2
    i32.store offset=44
    local.get 5
    i32.const 1837324
    i32.store
    local.get 5
    local.get 4
    i32.const 32
    i32.or
    i32.store offset=32
    local.get 6
    i32.const 0
    i32.store8 offset=28
    local.get 6
    i32.const 1
    i32.store offset=24
    local.get 6
    local.get 6
    i64.load offset=24 align=4
    i64.store offset=8
    local.get 5
    local.get 0
    local.get 6
    i32.const 8
    i32.add
    call $fn_465
    local.get 6
    i32.const 0
    i32.store8 offset=20
    local.get 6
    i32.const 1
    i32.store offset=16
    local.get 6
    local.get 6
    i64.load offset=16 align=4
    i64.store
    local.get 5
    local.get 1
    local.get 6
    call $fn_465
    local.get 6
    i32.const 32
    i32.add
    global.set 0
    local.get 5)
  ;; Function 767
  ;; Public source: GrGeometryProcessor::ProgramImpl::SetTransform(GrGLSLProgramDataManager const&, GrShaderCaps const&, GrResourceHandle<GrGLSLProgramDataManager::UniformHandleKind> const&, SkMatrix const&, std::__2::optional<SkMatrix>*) | src/gpu/ganesh/GrGeometryProcessor.cpp | match: exact
  (func $fn_767 (type 9) (param i32 i32 i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      local.get 2
      i32.load
      i32.const -1
      i32.eq
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        i32.load8_u offset=40
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 3
          local.get 4
          i32.eq
          br_if 2 (;@1;)
          local.get 4
          local.get 3
          i32.const 36
          call $fn_219
          i32.eqz
          br_if 2 (;@1;)
          local.get 4
          local.get 3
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
          br 1 (;@2;)
        end
        local.get 4
        local.get 3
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
        i32.const 1
        i32.store8 offset=40
      end
      local.get 3
      i32.load offset=36
      local.tee 4
      i32.const 128
      i32.and
      if  ;; label = @2
        local.get 3
        local.get 3
        call $fn_252
        local.tee 4
        i32.store offset=36
      end
      block  ;; label = @2
        local.get 4
        i32.const 12
        i32.and
        br_if 0 (;@2;)
        local.get 1
        i32.load8_u offset=79
        i32.const 1
        i32.and
        br_if 0 (;@2;)
        local.get 5
        local.get 3
        f32.load
        f32.store
        local.get 5
        local.get 3
        f32.load offset=8
        f32.store offset=4
        local.get 5
        local.get 3
        f32.load offset=16
        f32.store offset=8
        local.get 5
        local.get 3
        f32.load offset=20
        f32.store offset=12
        local.get 0
        local.get 2
        i32.load
        i32.const 1
        local.get 5
        local.get 0
        i32.load
        i32.load offset=68
        call_indirect (type 6)
        br 1 (;@1;)
      end
      local.get 0
      local.get 2
      i32.load
      local.get 3
      call $fn_2833
    end
    local.get 5
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 768
  (func $fn_768 (type 4) (param i32 i32 i32)
    (local i32)
    block  ;; label = @1
      local.get 1
      i32.load offset=8
      local.set 3
      global.get 0
      i32.const 112
      i32.sub
      local.tee 1
      global.set 0
      local.get 2
      i32.const 30
      i32.lt_u
      if  ;; label = @2
        local.get 1
        i32.const 8
        i32.add
        local.get 3
        i32.load offset=120
        local.get 2
        i32.const 2
        i32.shl
        i32.const 874788
        i32.add
        i32.load
        i32.const 0
        call $fn_553
        block  ;; label = @3
          local.get 1
          i32.load8_u offset=104
          i32.eqz
          if  ;; label = @4
            local.get 0
            i32.const 0
            i32.store8 offset=96
            local.get 0
            i64.const 5
            i64.store offset=88
            local.get 0
            i32.const 0
            i32.store8 offset=80
            br 1 (;@3;)
          end
          local.get 0
          local.get 1
          i32.const 8
          i32.add
          call $fn_841
          drop
        end
        local.get 1
        i32.const 8
        i32.add
        local.tee 0
        i32.load8_u offset=80
        i32.const 1
        i32.eq
        if  ;; label = @3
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
        local.get 1
        i32.const 112
        i32.add
        global.set 0
        br 1 (;@1;)
      end
      unreachable
    end)
  ;; Function 769
  ;; Public source: GrSurface::ComputeSize(GrBackendFormat const&, SkISize, int, skgpu::Mipmapped, bool) | src/gpu/ganesh/GrSurface.cpp | match: likely
  (func $fn_769 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 5
    global.set 0
    block (result i32)  ;; label = @1
      i32.const 0
      local.get 0
      i32.load offset=92
      i32.const 3
      i32.eq
      br_if 0 (;@1;)
      drop
      local.get 4
      if  ;; label = @2
        local.get 5
        local.get 1
        i64.load align=4
        local.tee 10
        i64.store offset=8
        local.get 5
        local.get 10
        i64.store offset=24
        local.get 1
        local.get 5
        i32.const 8
        i32.add
        call $fn_1427
      end
      local.get 2
      block (result i32)  ;; label = @2
        local.get 0
        i32.load8_u offset=96
        i32.const 1
        i32.eq
        if (result i32)  ;; label = @3
          local.get 0
          local.get 0
          i32.load
          i32.load offset=8
          call_indirect (type 1)
        else
          i32.const 0
        end
        local.tee 4
        if  ;; label = @3
          local.get 5
          local.get 1
          i64.load align=4
          local.tee 10
          i64.store
          local.get 5
          local.get 10
          i64.store offset=16
          local.get 5
          i64.load align=4
          local.tee 10
          i64.const 32
          i64.shr_u
          i32.wrap_i64
          local.set 6
          local.get 10
          i32.wrap_i64
          local.set 7
          block  ;; label = @4
            block  ;; label = @5
              local.get 3
              if  ;; label = @6
                local.get 7
                local.get 6
                call $fn_1024
                local.set 0
                local.get 4
                i32.const 1
                i32.sub
                i32.const 2
                i32.gt_u
                br_if 2 (;@4;)
                local.get 0
                i32.const 0
                i32.lt_s
                br_if 2 (;@4;)
                local.get 0
                i32.const 1
                i32.add
                local.set 9
                br 1 (;@5;)
              end
              i32.const 1
              local.set 9
              local.get 4
              i32.const 1
              i32.sub
              i32.const 2
              i32.gt_u
              br_if 1 (;@4;)
            end
            i32.const 0
            local.set 1
            loop  ;; label = @5
              local.get 7
              i32.const 1
              i32.shl
              i32.const 6
              i32.add
              i32.const -8
              i32.and
              local.get 6
              i32.const 3
              i32.add
              i32.const 2
              i32.shr_u
              i32.mul
              local.get 8
              i32.add
              local.set 8
              i32.const 1
              local.get 6
              i32.const 2
              i32.div_s
              local.tee 0
              local.get 0
              i32.const 1
              i32.le_s
              select
              local.set 6
              i32.const 1
              local.get 7
              i32.const 2
              i32.div_s
              local.tee 0
              local.get 0
              i32.const 1
              i32.le_s
              select
              local.set 7
              local.get 1
              i32.const 1
              i32.add
              local.tee 1
              local.get 9
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 8
          br 1 (;@2;)
        end
        local.get 1
        i32.load offset=4
        local.get 1
        i32.load
        i32.mul
        i32.const 0
        local.set 1
        block  ;; label = @3
          local.get 0
          i32.load8_u offset=96
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 0
          local.get 0
          i32.load
          i32.load offset=8
          call_indirect (type 1)
          br_if 0 (;@3;)
          local.get 0
          i32.load8_u offset=96
          i32.const 1
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          local.get 0
          i32.load
          i32.load offset=12
          call_indirect (type 1)
          local.set 1
        end
        local.get 1
        i32.mul
      end
      local.tee 1
      i32.mul
      local.tee 0
      local.get 3
      i32.eqz
      br_if 0 (;@1;)
      drop
      local.get 0
      local.get 1
      i32.const 3
      i32.div_u
      i32.add
    end
    local.get 5
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 770
  ;; Public source: hb_hashmap_t<unsigned int, unsigned int, false>::alloc(unsigned int) | third_party/externals/harfbuzz/src/hb-subset-cff2.cc (shared by several files) | match: exact
  (func $fn_770 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    local.get 0
    i32.load8_u offset=12
    i32.const 1
    i32.ne
    if  ;; label = @1
      i32.const 0
      return
    end
    block  ;; label = @1
      local.get 1
      if  ;; label = @2
        local.get 0
        i32.load offset=24
        local.get 1
        i32.const 1
        i32.shr_u
        local.get 1
        i32.add
        i32.gt_u
        br_if 1 (;@1;)
      end
      i32.const 12
      i32.const 32
      i32.const 4
      local.get 0
      i32.load offset=16
      local.tee 2
      local.get 1
      local.get 1
      local.get 2
      i32.lt_u
      select
      i32.const 1
      i32.shl
      local.tee 1
      local.get 1
      i32.const 4
      i32.le_u
      select
      i32.clz
      local.tee 5
      i32.sub
      local.tee 2
      i32.shl
      local.tee 3
      call $malloc
      local.tee 4
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store8 offset=12
        i32.const 0
        return
      end
      block  ;; label = @2
        local.get 1
        i32.const 536870911
        i32.gt_u
        br_if 0 (;@2;)
        local.get 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        i32.const 0
        local.get 3
        memory.fill
      end
      local.get 0
      i64.const 0
      i64.store offset=16 align=4
      local.get 0
      i32.load offset=24
      local.set 3
      local.get 0
      i32.const -1
      local.get 2
      i32.shl
      i32.const -1
      i32.xor
      i32.store offset=24
      i32.const 0
      local.set 1
      local.get 3
      i32.const 1
      i32.add
      i32.const 0
      local.get 3
      select
      local.set 3
      local.get 0
      i32.load offset=32
      local.set 6
      local.get 5
      if (result i32)  ;; label = @2
        local.get 2
        i32.const 2
        i32.shl
        i32.const 853824
        i32.add
        i32.load
      else
        i32.const 2147483647
      end
      local.set 5
      local.get 0
      local.get 4
      i32.store offset=32
      local.get 0
      local.get 5
      i32.store offset=28
      local.get 0
      local.get 2
      i32.const 1
      i32.shl
      i32.store16 offset=14
      local.get 3
      if  ;; label = @2
        loop  ;; label = @3
          local.get 6
          local.get 1
          i32.const 12
          i32.mul
          i32.add
          local.tee 2
          i32.load offset=4
          local.tee 4
          i32.const 1
          i32.and
          if  ;; label = @4
            local.get 0
            local.get 2
            local.get 4
            i32.const 2
            i32.shr_u
            local.get 2
            i32.const 8
            i32.add
            call $fn_677
            drop
          end
          local.get 1
          i32.const 1
          i32.add
          local.tee 1
          local.get 3
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 6
      call $free
    end
    i32.const 1)
  ;; Function 771
  ;; Public source: bool OT::OffsetTo<OT::Layout::Common::Coverage, OT::NumType<true, unsigned short, 2u>, void, true>::serialize_serialize<hb_sorted_array_t<unsigned int const>>(hb_serialize_context_t*, hb_sorted_array_t<unsigned int const>&&) | third_party/externals/harfbuzz/src/hb-subset-table-layout.cc | match: exact
  (func $fn_771 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 0
    i32.const 0
    i32.store16 align=1
    local.get 1
    call $fn_239
    local.set 3
    local.get 4
    local.get 2
    i32.load offset=8
    i32.store offset=8
    local.get 4
    local.get 2
    i64.load align=4
    i64.store
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          local.get 1
          local.get 4
          call $fn_4117
          local.tee 7
          if  ;; label = @4
            local.get 1
            i32.const 1
            call $fn_240
            local.tee 8
            i32.eqz
            br_if 3 (;@1;)
            local.get 1
            i32.load offset=24
            br_if 3 (;@1;)
            local.get 1
            i32.load offset=44
            local.tee 2
            i32.const 8
            i32.add
            local.get 2
            i32.load offset=12
            i32.const 1
            i32.add
            local.tee 3
            i32.const 0
            local.get 3
            i32.const 0
            i32.gt_s
            select
            local.tee 3
            i32.const 0
            call $fn_223
            i32.eqz
            br_if 1 (;@3;)
            block  ;; label = @5
              local.get 3
              local.get 2
              i32.load offset=12
              local.tee 5
              i32.le_u
              br_if 0 (;@5;)
              local.get 3
              local.get 5
              i32.sub
              i32.const 12
              i32.mul
              local.tee 6
              i32.eqz
              br_if 0 (;@5;)
              local.get 6
              i32.eqz
              br_if 0 (;@5;)
              local.get 2
              i32.load offset=16
              local.get 5
              i32.const 12
              i32.mul
              i32.add
              i32.const 0
              local.get 6
              memory.fill
            end
            local.get 2
            local.get 3
            i32.store offset=12
            local.get 2
            i32.load offset=16
            local.get 3
            i32.const 12
            i32.mul
            i32.add
            i32.const 12
            i32.sub
            local.set 2
            br 2 (;@2;)
          end
          local.get 1
          call $fn_254
          br 2 (;@1;)
        end
        i32.const 1858944
        local.tee 2
        i32.const 810032
        i64.load
        i64.store
        i32.const 1858952
        i32.const 810040
        i32.load
        i32.store
      end
      local.get 1
      i32.load offset=44
      i32.load offset=8
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 1
        local.get 1
        i32.load offset=24
        i32.const 1
        i32.or
        i32.store offset=24
      end
      local.get 2
      local.get 8
      i32.store offset=8
      local.get 2
      local.get 2
      i32.load
      i32.const -64
      i32.and
      i32.const 2
      i32.or
      i32.store
      local.get 1
      i32.load offset=44
      i32.load
      local.set 1
      local.get 2
      i32.const 2
      i32.store
      local.get 2
      local.get 0
      local.get 1
      i32.sub
      i32.store offset=4
    end
    local.get 4
    i32.const 16
    i32.add
    global.set 0
    local.get 7)
  ;; Function 772
  (func $fn_772 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32)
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
                                                              block  ;; label = @30
                                                                block  ;; label = @31
                                                                  block  ;; label = @32
                                                                    block  ;; label = @33
                                                                      block  ;; label = @34
                                                                        block  ;; label = @35
                                                                          block  ;; label = @36
                                                                            block  ;; label = @37
                                                                              block  ;; label = @38
                                                                                block  ;; label = @39
                                                                                  block  ;; label = @40
                                                                                    block  ;; label = @41
                                                                                      block  ;; label = @42
                                                                                        block  ;; label = @43
                                                                                          local.get 0
                                                                                          i32.load8_u
                                                                                          i32.const 1
                                                                                          i32.sub
                                                                                          br_table 0 (;@43;) 1 (;@42;) 2 (;@41;) 3 (;@40;) 4 (;@39;) 5 (;@38;) 6 (;@37;) 7 (;@36;) 8 (;@35;) 9 (;@34;) 10 (;@33;) 11 (;@32;) 12 (;@31;) 13 (;@30;) 14 (;@29;) 15 (;@28;) 16 (;@27;) 17 (;@26;) 18 (;@25;) 19 (;@24;) 20 (;@23;) 21 (;@22;) 22 (;@21;) 23 (;@20;) 24 (;@19;) 25 (;@18;) 26 (;@17;) 27 (;@16;) 28 (;@15;) 29 (;@14;) 30 (;@13;) 31 (;@12;) 32 (;@11;)
                                                                                        end
                                                                                        local.get 1
                                                                                        i32.load offset=80
                                                                                        i32.eqz
                                                                                        br_if 31 (;@11;)
                                                                                        local.get 1
                                                                                        local.get 0
                                                                                        call $fn_489
                                                                                        br_if 31 (;@11;)
                                                                                        local.get 1
                                                                                        local.get 1
                                                                                        i32.load offset=80
                                                                                        i32.const 1
                                                                                        i32.sub
                                                                                        i32.store offset=80
                                                                                        block  ;; label = @43
                                                                                          local.get 0
                                                                                          i32.load8_u offset=1
                                                                                          local.tee 4
                                                                                          i32.eqz
                                                                                          br_if 0 (;@43;)
                                                                                          local.get 1
                                                                                          i32.load offset=64
                                                                                          local.tee 5
                                                                                          i32.const 12
                                                                                          i32.add
                                                                                          local.set 3
                                                                                          local.get 4
                                                                                          local.get 0
                                                                                          i32.load offset=2 align=1
                                                                                          local.tee 2
                                                                                          i32.const 24
                                                                                          i32.shl
                                                                                          local.get 2
                                                                                          i32.const 65280
                                                                                          i32.and
                                                                                          i32.const 8
                                                                                          i32.shl
                                                                                          i32.or
                                                                                          local.get 2
                                                                                          i32.const 8
                                                                                          i32.shr_u
                                                                                          i32.const 65280
                                                                                          i32.and
                                                                                          local.get 2
                                                                                          i32.const 24
                                                                                          i32.shr_u
                                                                                          i32.or
                                                                                          i32.or
                                                                                          local.tee 2
                                                                                          i32.add
                                                                                          i32.const 1
                                                                                          i32.sub
                                                                                          local.set 4
                                                                                          local.get 5
                                                                                          i32.load8_u offset=48
                                                                                          i32.const 1
                                                                                          i32.eq
                                                                                          if  ;; label = @44
                                                                                            local.get 3
                                                                                            local.get 2
                                                                                            local.get 4
                                                                                            call $fn_504
                                                                                            br 1 (;@43;)
                                                                                          end
                                                                                          local.get 3
                                                                                          local.get 2
                                                                                          local.get 4
                                                                                          call $fn_474
                                                                                          drop
                                                                                        end
                                                                                        local.get 1
                                                                                        i32.load offset=4
                                                                                        local.tee 3
                                                                                        i32.load offset=18 align=1
                                                                                        local.tee 2
                                                                                        if (result i32)  ;; label = @43
                                                                                          local.get 3
                                                                                          local.get 2
                                                                                          i32.const 24
                                                                                          i32.shl
                                                                                          local.get 2
                                                                                          i32.const 65280
                                                                                          i32.and
                                                                                          i32.const 8
                                                                                          i32.shl
                                                                                          i32.or
                                                                                          local.get 2
                                                                                          i32.const 8
                                                                                          i32.shr_u
                                                                                          i32.const 65280
                                                                                          i32.and
                                                                                          local.get 2
                                                                                          i32.const 24
                                                                                          i32.shr_u
                                                                                          i32.or
                                                                                          i32.or
                                                                                          i32.add
                                                                                        else
                                                                                          i32.const 810032
                                                                                        end
                                                                                        local.set 4
                                                                                        local.get 0
                                                                                        i32.load offset=2 align=1
                                                                                        local.tee 2
                                                                                        i32.const 24
                                                                                        i32.shl
                                                                                        local.get 2
                                                                                        i32.const 65280
                                                                                        i32.and
                                                                                        i32.const 8
                                                                                        i32.shl
                                                                                        i32.or
                                                                                        local.get 2
                                                                                        i32.const 8
                                                                                        i32.shr_u
                                                                                        i32.const 65280
                                                                                        i32.and
                                                                                        local.get 2
                                                                                        i32.const 24
                                                                                        i32.shr_u
                                                                                        i32.or
                                                                                        i32.or
                                                                                        local.tee 2
                                                                                        local.get 2
                                                                                        local.get 0
                                                                                        i32.load8_u offset=1
                                                                                        i32.add
                                                                                        i32.lt_u
                                                                                        if  ;; label = @43
                                                                                          local.get 4
                                                                                          i32.const 4
                                                                                          i32.add
                                                                                          local.set 5
                                                                                          loop  ;; label = @44
                                                                                            i32.const 810032
                                                                                            local.get 5
                                                                                            local.get 2
                                                                                            i32.const 2
                                                                                            i32.shl
                                                                                            i32.add
                                                                                            local.get 4
                                                                                            i32.load align=1
                                                                                            local.tee 3
                                                                                            i32.const 24
                                                                                            i32.shl
                                                                                            local.get 3
                                                                                            i32.const 65280
                                                                                            i32.and
                                                                                            i32.const 8
                                                                                            i32.shl
                                                                                            i32.or
                                                                                            local.get 3
                                                                                            i32.const 8
                                                                                            i32.shr_u
                                                                                            i32.const 65280
                                                                                            i32.and
                                                                                            local.get 3
                                                                                            i32.const 24
                                                                                            i32.shr_u
                                                                                            i32.or
                                                                                            i32.or
                                                                                            local.get 2
                                                                                            i32.le_u
                                                                                            select
                                                                                            i32.load align=1
                                                                                            local.tee 3
                                                                                            if (result i32)  ;; label = @45
                                                                                              local.get 4
                                                                                              local.get 3
                                                                                              i32.const 24
                                                                                              i32.shl
                                                                                              local.get 3
                                                                                              i32.const 65280
                                                                                              i32.and
                                                                                              i32.const 8
                                                                                              i32.shl
                                                                                              i32.or
                                                                                              local.get 3
                                                                                              i32.const 8
                                                                                              i32.shr_u
                                                                                              i32.const 65280
                                                                                              i32.and
                                                                                              local.get 3
                                                                                              i32.const 24
                                                                                              i32.shr_u
                                                                                              i32.or
                                                                                              i32.or
                                                                                              i32.add
                                                                                            else
                                                                                              i32.const 810032
                                                                                            end
                                                                                            local.get 1
                                                                                            call $fn_772
                                                                                            local.get 2
                                                                                            i32.const 1
                                                                                            i32.add
                                                                                            local.tee 2
                                                                                            local.get 0
                                                                                            i32.load8_u offset=1
                                                                                            local.get 0
                                                                                            i32.load offset=2 align=1
                                                                                            local.tee 3
                                                                                            i32.const 24
                                                                                            i32.shl
                                                                                            local.get 3
                                                                                            i32.const 65280
                                                                                            i32.and
                                                                                            i32.const 8
                                                                                            i32.shl
                                                                                            i32.or
                                                                                            local.get 3
                                                                                            i32.const 8
                                                                                            i32.shr_u
                                                                                            i32.const 65280
                                                                                            i32.and
                                                                                            local.get 3
                                                                                            i32.const 24
                                                                                            i32.shr_u
                                                                                            i32.or
                                                                                            i32.or
                                                                                            i32.add
                                                                                            i32.lt_u
                                                                                            br_if 0 (;@44;)
                                                                                          end
                                                                                        end
                                                                                        br 41 (;@1;)
                                                                                      end
                                                                                      local.get 1
                                                                                      i32.load offset=80
                                                                                      i32.eqz
                                                                                      br_if 30 (;@11;)
                                                                                      local.get 1
                                                                                      local.get 0
                                                                                      call $fn_489
                                                                                      br_if 30 (;@11;)
                                                                                      local.get 1
                                                                                      local.get 1
                                                                                      i32.load offset=80
                                                                                      i32.const 1
                                                                                      i32.sub
                                                                                      i32.store offset=80
                                                                                      local.get 0
                                                                                      i32.load16_u offset=1 align=1
                                                                                      local.tee 0
                                                                                      i32.const 8
                                                                                      i32.shl
                                                                                      local.get 0
                                                                                      i32.const 8
                                                                                      i32.shr_u
                                                                                      i32.or
                                                                                      i32.const 65535
                                                                                      i32.and
                                                                                      local.set 0
                                                                                      local.get 1
                                                                                      i32.load offset=68
                                                                                      local.tee 3
                                                                                      i32.const 12
                                                                                      i32.add
                                                                                      local.set 2
                                                                                      block  ;; label = @42
                                                                                        local.get 3
                                                                                        i32.load8_u offset=48
                                                                                        i32.const 1
                                                                                        i32.eq
                                                                                        if  ;; label = @43
                                                                                          local.get 2
                                                                                          local.get 0
                                                                                          call $fn_265
                                                                                          br 1 (;@42;)
                                                                                        end
                                                                                        local.get 2
                                                                                        i32.load8_u
                                                                                        i32.const 1
                                                                                        i32.ne
                                                                                        br_if 0 (;@42;)
                                                                                        local.get 3
                                                                                        i32.const -1
                                                                                        i32.store offset=16
                                                                                        local.get 2
                                                                                        local.get 0
                                                                                        call $fn_243
                                                                                        local.tee 2
                                                                                        i32.eqz
                                                                                        br_if 0 (;@42;)
                                                                                        local.get 2
                                                                                        local.get 0
                                                                                        i32.const 3
                                                                                        i32.shr_u
                                                                                        i32.const 56
                                                                                        i32.and
                                                                                        i32.add
                                                                                        local.tee 3
                                                                                        local.get 3
                                                                                        i64.load offset=8
                                                                                        i64.const 1
                                                                                        local.get 0
                                                                                        i32.const 63
                                                                                        i32.and
                                                                                        i64.extend_i32_u
                                                                                        i64.shl
                                                                                        i64.or
                                                                                        i64.store offset=8
                                                                                        local.get 2
                                                                                        i32.const -1
                                                                                        i32.store
                                                                                      end
                                                                                      local.get 1
                                                                                      i32.const 1
                                                                                      i32.store offset=76
                                                                                      br 40 (;@1;)
                                                                                    end
                                                                                    local.get 1
                                                                                    i32.load offset=80
                                                                                    i32.eqz
                                                                                    br_if 29 (;@11;)
                                                                                    local.get 1
                                                                                    local.get 0
                                                                                    call $fn_489
                                                                                    br_if 29 (;@11;)
                                                                                    local.get 1
                                                                                    local.get 1
                                                                                    i32.load offset=80
                                                                                    i32.const 1
                                                                                    i32.sub
                                                                                    i32.store offset=80
                                                                                    local.get 1
                                                                                    i32.const 0
                                                                                    i32.store offset=76
                                                                                    local.get 0
                                                                                    i32.load16_u offset=1 align=1
                                                                                    local.tee 2
                                                                                    i32.const 8
                                                                                    i32.shl
                                                                                    local.get 2
                                                                                    i32.const 8
                                                                                    i32.shr_u
                                                                                    i32.or
                                                                                    i32.const 65535
                                                                                    i32.and
                                                                                    local.set 2
                                                                                    local.get 1
                                                                                    i32.load offset=68
                                                                                    local.tee 4
                                                                                    i32.const 12
                                                                                    i32.add
                                                                                    local.set 3
                                                                                    block  ;; label = @41
                                                                                      local.get 4
                                                                                      i32.load8_u offset=48
                                                                                      i32.const 1
                                                                                      i32.eq
                                                                                      if  ;; label = @42
                                                                                        local.get 3
                                                                                        local.get 2
                                                                                        call $fn_265
                                                                                        br 1 (;@41;)
                                                                                      end
                                                                                      local.get 3
                                                                                      i32.load8_u
                                                                                      i32.const 1
                                                                                      i32.ne
                                                                                      br_if 0 (;@41;)
                                                                                      local.get 4
                                                                                      i32.const -1
                                                                                      i32.store offset=16
                                                                                      local.get 3
                                                                                      local.get 2
                                                                                      call $fn_243
                                                                                      local.tee 3
                                                                                      i32.eqz
                                                                                      br_if 0 (;@41;)
                                                                                      local.get 3
                                                                                      local.get 2
                                                                                      i32.const 3
                                                                                      i32.shr_u
                                                                                      i32.const 56
                                                                                      i32.and
                                                                                      i32.add
                                                                                      local.tee 4
                                                                                      local.get 4
                                                                                      i64.load offset=8
                                                                                      i64.const 1
                                                                                      local.get 2
                                                                                      i32.const 63
                                                                                      i32.and
                                                                                      i64.extend_i32_u
                                                                                      i64.shl
                                                                                      i64.or
                                                                                      i64.store offset=8
                                                                                      local.get 3
                                                                                      i32.const -1
                                                                                      i32.store
                                                                                    end
                                                                                    local.get 1
                                                                                    i32.const 1
                                                                                    i32.store offset=76
                                                                                    local.get 0
                                                                                    i32.load offset=5 align=1
                                                                                    local.tee 0
                                                                                    i32.const -1
                                                                                    i32.ne
                                                                                    if  ;; label = @41
                                                                                      block  ;; label = @42
                                                                                        local.get 0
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
                                                                                        local.set 0
                                                                                        local.get 1
                                                                                        i32.load offset=72
                                                                                        local.tee 3
                                                                                        i32.const 12
                                                                                        i32.add
                                                                                        local.set 2
                                                                                        local.get 3
                                                                                        i32.load8_u offset=48
                                                                                        i32.const 1
                                                                                        i32.eq
                                                                                        if  ;; label = @43
                                                                                          local.get 2
                                                                                          local.get 0
                                                                                          local.get 0
                                                                                          call $fn_504
                                                                                          br 1 (;@42;)
                                                                                        end
                                                                                        local.get 2
                                                                                        local.get 0
                                                                                        local.get 0
                                                                                        call $fn_474
                                                                                        drop
                                                                                      end
                                                                                    end
                                                                                    br 39 (;@1;)
                                                                                  end
                                                                                  local.get 1
                                                                                  i32.load offset=80
                                                                                  i32.eqz
                                                                                  br_if 28 (;@11;)
                                                                                  local.get 1
                                                                                  local.get 0
                                                                                  call $fn_489
                                                                                  br_if 28 (;@11;)
                                                                                  br 29 (;@10;)
                                                                                end
                                                                                local.get 1
                                                                                local.get 0
                                                                                call $fn_4143
                                                                                return
                                                                              end
                                                                              local.get 1
                                                                              i32.load offset=80
                                                                              i32.eqz
                                                                              br_if 26 (;@11;)
                                                                              local.get 1
                                                                              local.get 0
                                                                              call $fn_489
                                                                              br_if 26 (;@11;)
                                                                              br 27 (;@10;)
                                                                            end
                                                                            local.get 1
                                                                            local.get 0
                                                                            call $fn_4143
                                                                            return
                                                                          end
                                                                          local.get 1
                                                                          i32.load offset=80
                                                                          i32.eqz
                                                                          br_if 24 (;@11;)
                                                                          local.get 1
                                                                          local.get 0
                                                                          call $fn_489
                                                                          br_if 24 (;@11;)
                                                                          local.get 1
                                                                          local.get 1
                                                                          i32.load offset=80
                                                                          i32.const 1
                                                                          i32.sub
                                                                          i32.store offset=80
                                                                          local.get 0
                                                                          local.get 0
                                                                          i32.load8_u offset=3
                                                                          local.get 0
                                                                          i32.load8_u offset=2
                                                                          i32.const 8
                                                                          i32.shl
                                                                          local.get 0
                                                                          i32.load8_u offset=1
                                                                          i32.const 16
                                                                          i32.shl
                                                                          i32.or
                                                                          i32.or
                                                                          local.tee 2
                                                                          i32.add
                                                                          i32.const 810032
                                                                          local.get 2
                                                                          select
                                                                          local.tee 0
                                                                          i32.load16_u offset=1 align=1
                                                                          local.tee 2
                                                                          if  ;; label = @36
                                                                            local.get 0
                                                                            local.get 2
                                                                            i32.const 8
                                                                            i32.shl
                                                                            local.get 2
                                                                            i32.const 8
                                                                            i32.shr_u
                                                                            i32.or
                                                                            i32.const 65535
                                                                            i32.and
                                                                            i32.const 6
                                                                            i32.mul
                                                                            i32.add
                                                                            i32.const 3
                                                                            i32.add
                                                                            local.set 5
                                                                            local.get 0
                                                                            i32.const 3
                                                                            i32.add
                                                                            local.set 2
                                                                            loop  ;; label = @37
                                                                              local.get 2
                                                                              i32.load16_u offset=2 align=1
                                                                              local.tee 0
                                                                              i32.const 8
                                                                              i32.shl
                                                                              local.get 0
                                                                              i32.const 8
                                                                              i32.shr_u
                                                                              i32.or
                                                                              i32.const 65535
                                                                              i32.and
                                                                              local.set 0
                                                                              local.get 1
                                                                              i32.load offset=68
                                                                              local.tee 4
                                                                              i32.const 12
                                                                              i32.add
                                                                              local.set 3
                                                                              block  ;; label = @38
                                                                                local.get 4
                                                                                i32.load8_u offset=48
                                                                                i32.const 1
                                                                                i32.eq
                                                                                if  ;; label = @39
                                                                                  local.get 3
                                                                                  local.get 0
                                                                                  call $fn_265
                                                                                  br 1 (;@38;)
                                                                                end
                                                                                local.get 3
                                                                                i32.load8_u
                                                                                i32.const 1
                                                                                i32.ne
                                                                                br_if 0 (;@38;)
                                                                                local.get 4
                                                                                i32.const -1
                                                                                i32.store offset=16
                                                                                local.get 3
                                                                                local.get 0
                                                                                call $fn_243
                                                                                local.tee 3
                                                                                i32.eqz
                                                                                br_if 0 (;@38;)
                                                                                local.get 3
                                                                                local.get 0
                                                                                i32.const 3
                                                                                i32.shr_u
                                                                                i32.const 56
                                                                                i32.and
                                                                                i32.add
                                                                                local.tee 4
                                                                                local.get 4
                                                                                i64.load offset=8
                                                                                i64.const 1
                                                                                local.get 0
                                                                                i32.const 63
                                                                                i32.and
                                                                                i64.extend_i32_u
                                                                                i64.shl
                                                                                i64.or
                                                                                i64.store offset=8
                                                                                local.get 3
                                                                                i32.const -1
                                                                                i32.store
                                                                              end
                                                                              local.get 1
                                                                              i32.const 2
                                                                              i32.store offset=76
                                                                              local.get 2
                                                                              i32.const 6
                                                                              i32.add
                                                                              local.tee 2
                                                                              local.get 5
                                                                              i32.ne
                                                                              br_if 0 (;@37;)
                                                                            end
                                                                          end
                                                                          local.get 1
                                                                          i32.const 4
                                                                          i32.store offset=76
                                                                          br 34 (;@1;)
                                                                        end
                                                                        block  ;; label = @35
                                                                          local.get 1
                                                                          i32.load offset=80
                                                                          i32.eqz
                                                                          br_if 0 (;@35;)
                                                                          local.get 1
                                                                          local.get 0
                                                                          call $fn_489
                                                                          br_if 0 (;@35;)
                                                                          local.get 1
                                                                          i32.const 0
                                                                          i32.store offset=76
                                                                          local.get 1
                                                                          local.get 1
                                                                          i32.load offset=80
                                                                          i32.const 1
                                                                          i32.sub
                                                                          i32.store offset=80
                                                                          local.get 0
                                                                          local.get 0
                                                                          i32.load8_u offset=3
                                                                          local.get 0
                                                                          i32.load8_u offset=2
                                                                          i32.const 8
                                                                          i32.shl
                                                                          local.get 0
                                                                          i32.load8_u offset=1
                                                                          i32.const 16
                                                                          i32.shl
                                                                          i32.or
                                                                          i32.or
                                                                          local.tee 2
                                                                          i32.add
                                                                          i32.const 810032
                                                                          local.get 2
                                                                          select
                                                                          local.tee 2
                                                                          i32.load16_u offset=1 align=1
                                                                          local.tee 3
                                                                          if  ;; label = @36
                                                                            local.get 2
                                                                            local.get 3
                                                                            i32.const 8
                                                                            i32.shl
                                                                            local.get 3
                                                                            i32.const 8
                                                                            i32.shr_u
                                                                            i32.or
                                                                            i32.const 65535
                                                                            i32.and
                                                                            i32.const 10
                                                                            i32.mul
                                                                            i32.add
                                                                            i32.const 3
                                                                            i32.add
                                                                            local.set 3
                                                                            local.get 2
                                                                            i32.const 3
                                                                            i32.add
                                                                            local.set 2
                                                                            loop  ;; label = @37
                                                                              local.get 2
                                                                              local.get 1
                                                                              call $fn_4128
                                                                              local.get 2
                                                                              i32.const 10
                                                                              i32.add
                                                                              local.tee 2
                                                                              local.get 3
                                                                              i32.ne
                                                                              br_if 0 (;@37;)
                                                                            end
                                                                          end
                                                                          local.get 1
                                                                          i32.const 4
                                                                          i32.store offset=76
                                                                          block  ;; label = @36
                                                                            local.get 0
                                                                            i32.load offset=12 align=1
                                                                            local.tee 0
                                                                            i32.const -1
                                                                            i32.eq
                                                                            br_if 0 (;@36;)
                                                                            local.get 0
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
                                                                            local.tee 0
                                                                            i32.const 3
                                                                            i32.add
                                                                            local.set 2
                                                                            local.get 1
                                                                            i32.load offset=72
                                                                            local.tee 4
                                                                            i32.const 12
                                                                            i32.add
                                                                            local.set 3
                                                                            local.get 4
                                                                            i32.load8_u offset=48
                                                                            i32.const 1
                                                                            i32.eq
                                                                            if  ;; label = @37
                                                                              local.get 3
                                                                              local.get 0
                                                                              local.get 2
                                                                              call $fn_504
                                                                              br 1 (;@36;)
                                                                            end
                                                                            local.get 3
                                                                            local.get 0
                                                                            local.get 2
                                                                            call $fn_474
                                                                            drop
                                                                          end
                                                                          local.get 1
                                                                          local.get 1
                                                                          i32.load offset=80
                                                                          i32.const 1
                                                                          i32.add
                                                                          i32.store offset=80
                                                                        end
                                                                        return
                                                                      end
                                                                      local.get 1
                                                                      i32.load offset=80
                                                                      i32.eqz
                                                                      br_if 22 (;@11;)
                                                                      local.get 1
                                                                      local.get 0
                                                                      call $fn_489
                                                                      br_if 22 (;@11;)
                                                                      local.get 1
                                                                      local.get 1
                                                                      i32.load offset=80
                                                                      i32.const 1
                                                                      i32.sub
                                                                      i32.store offset=80
                                                                      local.get 0
                                                                      i32.load16_u offset=4 align=1
                                                                      local.tee 2
                                                                      i32.const 8
                                                                      i32.shl
                                                                      local.get 2
                                                                      i32.const 8
                                                                      i32.shr_u
                                                                      i32.or
                                                                      i32.const 65535
                                                                      i32.and
                                                                      local.set 2
                                                                      local.get 1
                                                                      i32.load offset=60
                                                                      local.tee 4
                                                                      i32.const 12
                                                                      i32.add
                                                                      local.set 3
                                                                      block  ;; label = @34
                                                                        local.get 4
                                                                        i32.load8_u offset=48
                                                                        i32.const 1
                                                                        i32.eq
                                                                        if  ;; label = @35
                                                                          local.get 3
                                                                          local.get 2
                                                                          call $fn_265
                                                                          br 1 (;@34;)
                                                                        end
                                                                        local.get 3
                                                                        i32.load8_u
                                                                        i32.const 1
                                                                        i32.ne
                                                                        br_if 0 (;@34;)
                                                                        local.get 4
                                                                        i32.const -1
                                                                        i32.store offset=16
                                                                        local.get 3
                                                                        local.get 2
                                                                        call $fn_243
                                                                        local.tee 3
                                                                        i32.eqz
                                                                        br_if 0 (;@34;)
                                                                        local.get 3
                                                                        local.get 2
                                                                        i32.const 3
                                                                        i32.shr_u
                                                                        i32.const 56
                                                                        i32.and
                                                                        i32.add
                                                                        local.tee 4
                                                                        local.get 4
                                                                        i64.load offset=8
                                                                        i64.const 1
                                                                        local.get 2
                                                                        i32.const 63
                                                                        i32.and
                                                                        i64.extend_i32_u
                                                                        i64.shl
                                                                        i64.or
                                                                        i64.store offset=8
                                                                        local.get 3
                                                                        i32.const -1
                                                                        i32.store
                                                                      end
                                                                      local.get 0
                                                                      local.get 0
                                                                      i32.load8_u offset=3
                                                                      local.get 0
                                                                      i32.load8_u offset=2
                                                                      i32.const 8
                                                                      i32.shl
                                                                      local.get 0
                                                                      i32.load8_u offset=1
                                                                      i32.const 16
                                                                      i32.shl
                                                                      i32.or
                                                                      i32.or
                                                                      local.tee 2
                                                                      i32.add
                                                                      i32.const 810032
                                                                      local.get 2
                                                                      select
                                                                      local.get 1
                                                                      call $fn_772
                                                                      br 32 (;@1;)
                                                                    end
                                                                    local.get 1
                                                                    i32.load offset=80
                                                                    i32.eqz
                                                                    br_if 21 (;@11;)
                                                                    local.get 1
                                                                    local.get 0
                                                                    call $fn_489
                                                                    br_if 21 (;@11;)
                                                                    local.get 1
                                                                    local.get 1
                                                                    i32.load offset=80
                                                                    i32.const 1
                                                                    i32.sub
                                                                    i32.store offset=80
                                                                    local.get 0
                                                                    i32.load16_u offset=1 align=1
                                                                    local.tee 2
                                                                    i32.const 8
                                                                    i32.shr_u
                                                                    local.get 2
                                                                    i32.const 8
                                                                    i32.shl
                                                                    i32.or
                                                                    local.set 6
                                                                    block (result i32)  ;; label = @33
                                                                      i32.const 810032
                                                                      local.get 1
                                                                      i32.load offset=4
                                                                      local.tee 3
                                                                      i32.load offset=14 align=1
                                                                      local.tee 0
                                                                      if (result i32)  ;; label = @34
                                                                        local.get 3
                                                                        local.get 0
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
                                                                        i32.add
                                                                      else
                                                                        i32.const 810032
                                                                      end
                                                                      local.tee 4
                                                                      i32.load align=1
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
                                                                      local.tee 0
                                                                      i32.const 0
                                                                      i32.le_s
                                                                      br_if 0 (;@33;)
                                                                      drop
                                                                      local.get 4
                                                                      i32.const 4
                                                                      i32.add
                                                                      local.set 7
                                                                      local.get 0
                                                                      i32.const 1
                                                                      i32.sub
                                                                      local.set 0
                                                                      i32.const 0
                                                                      local.set 4
                                                                      block  ;; label = @34
                                                                        loop  ;; label = @35
                                                                          block  ;; label = @36
                                                                            local.get 6
                                                                            i32.const 65535
                                                                            i32.and
                                                                            local.get 7
                                                                            local.get 0
                                                                            local.get 4
                                                                            i32.add
                                                                            i32.const 1
                                                                            i32.shr_u
                                                                            local.tee 5
                                                                            i32.const 6
                                                                            i32.mul
                                                                            i32.add
                                                                            i32.load16_u align=1
                                                                            local.tee 8
                                                                            i32.const 8
                                                                            i32.shl
                                                                            local.get 8
                                                                            i32.const 8
                                                                            i32.shr_u
                                                                            i32.or
                                                                            i32.const 65535
                                                                            i32.and
                                                                            i32.lt_u
                                                                            if  ;; label = @37
                                                                              local.get 5
                                                                              i32.const 1
                                                                              i32.sub
                                                                              local.set 0
                                                                              br 1 (;@36;)
                                                                            end
                                                                            local.get 2
                                                                            local.get 8
                                                                            i32.eq
                                                                            br_if 2 (;@34;)
                                                                            local.get 5
                                                                            i32.const 1
                                                                            i32.add
                                                                            local.set 4
                                                                          end
                                                                          local.get 0
                                                                          local.get 4
                                                                          i32.ge_s
                                                                          br_if 0 (;@35;)
                                                                        end
                                                                        i32.const 810032
                                                                        br 1 (;@33;)
                                                                      end
                                                                      local.get 7
                                                                      local.get 5
                                                                      i32.const 6
                                                                      i32.mul
                                                                      i32.add
                                                                    end
                                                                    local.tee 5
                                                                    i32.load16_u align=1
                                                                    local.get 2
                                                                    i32.eq
                                                                    if  ;; label = @33
                                                                      local.get 6
                                                                      i32.const 65535
                                                                      i32.and
                                                                      local.set 0
                                                                      local.get 1
                                                                      i32.load offset=60
                                                                      local.tee 4
                                                                      i32.const 12
                                                                      i32.add
                                                                      local.set 2
                                                                      block  ;; label = @34
                                                                        local.get 4
                                                                        i32.load8_u offset=48
                                                                        i32.const 1
                                                                        i32.eq
                                                                        if  ;; label = @35
                                                                          local.get 2
                                                                          local.get 0
                                                                          call $fn_265
                                                                          br 1 (;@34;)
                                                                        end
                                                                        local.get 2
                                                                        i32.load8_u
                                                                        i32.const 1
                                                                        i32.ne
                                                                        br_if 0 (;@34;)
                                                                        local.get 4
                                                                        i32.const -1
                                                                        i32.store offset=16
                                                                        local.get 2
                                                                        local.get 0
                                                                        call $fn_243
                                                                        local.tee 2
                                                                        i32.eqz
                                                                        br_if 0 (;@34;)
                                                                        local.get 2
                                                                        local.get 0
                                                                        i32.const 3
                                                                        i32.shr_u
                                                                        i32.const 56
                                                                        i32.and
                                                                        i32.add
                                                                        local.tee 4
                                                                        local.get 4
                                                                        i64.load offset=8
                                                                        i64.const 1
                                                                        local.get 0
                                                                        i32.const 63
                                                                        i32.and
                                                                        i64.extend_i32_u
                                                                        i64.shl
                                                                        i64.or
                                                                        i64.store offset=8
                                                                        local.get 2
                                                                        i32.const -1
                                                                        i32.store
                                                                      end
                                                                      local.get 3
                                                                      i32.load offset=14 align=1
                                                                      local.tee 0
                                                                      if (result i32)  ;; label = @34
                                                                        local.get 3
                                                                        local.get 0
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
                                                                        i32.add
                                                                      else
                                                                        i32.const 810032
                                                                      end
                                                                      local.set 2
                                                                      local.get 5
                                                                      i32.load offset=2 align=1
                                                                      local.tee 0
                                                                      if (result i32)  ;; label = @34
                                                                        local.get 2
                                                                        local.get 0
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
                                                                        i32.add
                                                                      else
                                                                        i32.const 810032
                                                                      end
                                                                      local.get 1
                                                                      call $fn_772
                                                                    end
                                                                    br 31 (;@1;)
                                                                  end
                                                                  local.get 1
                                                                  i32.load offset=80
                                                                  i32.eqz
                                                                  br_if 20 (;@11;)
                                                                  local.get 1
                                                                  local.get 0
                                                                  call $fn_489
                                                                  br_if 20 (;@11;)
                                                                  local.get 1
                                                                  local.get 1
                                                                  i32.load offset=80
                                                                  i32.const 1
                                                                  i32.sub
                                                                  i32.store offset=80
                                                                  local.get 0
                                                                  local.get 0
                                                                  i32.load8_u offset=3
                                                                  local.get 0
                                                                  i32.load8_u offset=2
                                                                  i32.const 8
                                                                  i32.shl
                                                                  local.get 0
                                                                  i32.load8_u offset=1
                                                                  i32.const 16
                                                                  i32.shl
                                                                  i32.or
                                                                  i32.or
                                                                  local.tee 2
                                                                  i32.add
                                                                  i32.const 810032
                                                                  local.get 2
                                                                  select
                                                                  local.get 1
                                                                  call $fn_772
                                                                  local.get 1
                                                                  i32.const 6
                                                                  i32.store offset=76
                                                                  br 30 (;@1;)
                                                                end
                                                                local.get 1
                                                                i32.load offset=80
                                                                i32.eqz
                                                                br_if 19 (;@11;)
                                                                local.get 1
                                                                local.get 0
                                                                call $fn_489
                                                                br_if 19 (;@11;)
                                                                local.get 1
                                                                local.get 1
                                                                i32.load offset=80
                                                                i32.const 1
                                                                i32.sub
                                                                i32.store offset=80
                                                                local.get 0
                                                                local.get 0
                                                                i32.load8_u offset=3
                                                                local.get 0
                                                                i32.load8_u offset=2
                                                                i32.const 8
                                                                i32.shl
                                                                local.get 0
                                                                i32.load8_u offset=1
                                                                i32.const 16
                                                                i32.shl
                                                                i32.or
                                                                i32.or
                                                                local.tee 2
                                                                i32.add
                                                                i32.const 810032
                                                                local.get 2
                                                                select
                                                                local.get 1
                                                                call $fn_772
                                                                local.get 0
                                                                i32.load8_u offset=6
                                                                local.set 2
                                                                local.get 0
                                                                i32.load8_u offset=5
                                                                local.set 3
                                                                local.get 0
                                                                i32.load8_u offset=4
                                                                local.set 4
                                                                local.get 1
                                                                i32.const 6
                                                                i32.store offset=76
                                                                local.get 0
                                                                local.get 2
                                                                local.get 3
                                                                i32.const 8
                                                                i32.shl
                                                                local.get 4
                                                                i32.const 16
                                                                i32.shl
                                                                i32.or
                                                                i32.or
                                                                local.tee 2
                                                                i32.add
                                                                i32.const 810032
                                                                local.get 2
                                                                select
                                                                i32.load offset=24 align=1
                                                                local.tee 0
                                                                i32.const -1
                                                                i32.ne
                                                                if  ;; label = @31
                                                                  block  ;; label = @32
                                                                    local.get 0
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
                                                                    local.tee 0
                                                                    i32.const 5
                                                                    i32.add
                                                                    local.set 2
                                                                    local.get 1
                                                                    i32.load offset=72
                                                                    local.tee 4
                                                                    i32.const 12
                                                                    i32.add
                                                                    local.set 3
                                                                    local.get 4
                                                                    i32.load8_u offset=48
                                                                    i32.const 1
                                                                    i32.eq
                                                                    if  ;; label = @33
                                                                      local.get 3
                                                                      local.get 0
                                                                      local.get 2
                                                                      call $fn_504
                                                                      br 1 (;@32;)
                                                                    end
                                                                    local.get 3
                                                                    local.get 0
                                                                    local.get 2
                                                                    call $fn_474
                                                                    drop
                                                                  end
                                                                end
                                                                br 29 (;@1;)
                                                              end
                                                              local.get 1
                                                              i32.load offset=80
                                                              i32.eqz
                                                              br_if 18 (;@11;)
                                                              local.get 1
                                                              local.get 0
                                                              call $fn_489
                                                              br_if 18 (;@11;)
                                                              br 20 (;@9;)
                                                            end
                                                            local.get 1
                                                            i32.load offset=80
                                                            i32.eqz
                                                            br_if 17 (;@11;)
                                                            local.get 1
                                                            local.get 0
                                                            call $fn_489
                                                            br_if 17 (;@11;)
                                                            br 20 (;@8;)
                                                          end
                                                          local.get 1
                                                          i32.load offset=80
                                                          i32.eqz
                                                          br_if 16 (;@11;)
                                                          local.get 1
                                                          local.get 0
                                                          call $fn_489
                                                          br_if 16 (;@11;)
                                                          br 18 (;@9;)
                                                        end
                                                        local.get 1
                                                        i32.load offset=80
                                                        i32.eqz
                                                        br_if 15 (;@11;)
                                                        local.get 1
                                                        local.get 0
                                                        call $fn_489
                                                        br_if 15 (;@11;)
                                                        br 18 (;@8;)
                                                      end
                                                      local.get 1
                                                      i32.load offset=80
                                                      i32.eqz
                                                      br_if 14 (;@11;)
                                                      local.get 1
                                                      local.get 0
                                                      call $fn_489
                                                      br_if 14 (;@11;)
                                                      br 18 (;@7;)
                                                    end
                                                    local.get 1
                                                    i32.load offset=80
                                                    i32.eqz
                                                    br_if 13 (;@11;)
                                                    local.get 1
                                                    local.get 0
                                                    call $fn_489
                                                    br_if 13 (;@11;)
                                                    br 18 (;@6;)
                                                  end
                                                  local.get 1
                                                  i32.load offset=80
                                                  i32.eqz
                                                  br_if 12 (;@11;)
                                                  local.get 1
                                                  local.get 0
                                                  call $fn_489
                                                  br_if 12 (;@11;)
                                                  br 18 (;@5;)
                                                end
                                                local.get 1
                                                i32.load offset=80
                                                i32.eqz
                                                br_if 11 (;@11;)
                                                local.get 1
                                                local.get 0
                                                call $fn_489
                                                br_if 11 (;@11;)
                                                br 18 (;@4;)
                                              end
                                              local.get 1
                                              i32.load offset=80
                                              i32.eqz
                                              br_if 10 (;@11;)
                                              local.get 1
                                              local.get 0
                                              call $fn_489
                                              br_if 10 (;@11;)
                                              br 18 (;@3;)
                                            end
                                            local.get 1
                                            i32.load offset=80
                                            i32.eqz
                                            br_if 9 (;@11;)
                                            local.get 1
                                            local.get 0
                                            call $fn_489
                                            br_if 9 (;@11;)
                                            br 18 (;@2;)
                                          end
                                          local.get 1
                                          i32.load offset=80
                                          i32.eqz
                                          br_if 8 (;@11;)
                                          local.get 1
                                          local.get 0
                                          call $fn_489
                                          br_if 8 (;@11;)
                                          br 14 (;@5;)
                                        end
                                        local.get 1
                                        i32.load offset=80
                                        i32.eqz
                                        br_if 7 (;@11;)
                                        local.get 1
                                        local.get 0
                                        call $fn_489
                                        br_if 7 (;@11;)
                                        br 14 (;@4;)
                                      end
                                      local.get 1
                                      i32.load offset=80
                                      i32.eqz
                                      br_if 6 (;@11;)
                                      local.get 1
                                      local.get 0
                                      call $fn_489
                                      br_if 6 (;@11;)
                                      br 14 (;@3;)
                                    end
                                    local.get 1
                                    i32.load offset=80
                                    i32.eqz
                                    br_if 5 (;@11;)
                                    local.get 1
                                    local.get 0
                                    call $fn_489
                                    br_if 5 (;@11;)
                                    br 14 (;@2;)
                                  end
                                  local.get 1
                                  i32.load offset=80
                                  i32.eqz
                                  br_if 4 (;@11;)
                                  local.get 1
                                  local.get 0
                                  call $fn_489
                                  br_if 4 (;@11;)
                                  br 6 (;@9;)
                                end
                                local.get 1
                                i32.load offset=80
                                i32.eqz
                                br_if 3 (;@11;)
                                local.get 1
                                local.get 0
                                call $fn_489
                                br_if 3 (;@11;)
                                br 6 (;@8;)
                              end
                              local.get 1
                              i32.load offset=80
                              i32.eqz
                              br_if 2 (;@11;)
                              local.get 1
                              local.get 0
                              call $fn_489
                              br_if 2 (;@11;)
                              br 6 (;@7;)
                            end
                            local.get 1
                            i32.load offset=80
                            i32.eqz
                            br_if 1 (;@11;)
                            local.get 1
                            local.get 0
                            call $fn_489
                            br_if 1 (;@11;)
                            br 6 (;@6;)
                          end
                          local.get 1
                          i32.load offset=80
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 1
                          local.get 0
                          call $fn_489
                          br_if 0 (;@11;)
                          local.get 1
                          local.get 1
                          i32.load offset=80
                          i32.const 1
                          i32.sub
                          i32.store offset=80
                          local.get 0
                          local.get 0
                          i32.load8_u offset=3
                          local.get 0
                          i32.load8_u offset=2
                          i32.const 8
                          i32.shl
                          local.get 0
                          i32.load8_u offset=1
                          i32.const 16
                          i32.shl
                          i32.or
                          i32.or
                          local.tee 2
                          i32.add
                          i32.const 810032
                          local.get 2
                          select
                          local.get 1
                          call $fn_772
                          local.get 0
                          local.get 0
                          i32.load8_u offset=7
                          local.get 0
                          i32.load8_u offset=6
                          i32.const 8
                          i32.shl
                          local.get 0
                          i32.load8_u offset=5
                          i32.const 16
                          i32.shl
                          i32.or
                          i32.or
                          local.tee 2
                          i32.add
                          i32.const 810032
                          local.get 2
                          select
                          local.get 1
                          call $fn_772
                          local.get 1
                          local.get 1
                          i32.load offset=80
                          i32.const 1
                          i32.add
                          i32.store offset=80
                        end
                        return
                      end
                      local.get 1
                      local.get 1
                      i32.load offset=80
                      i32.const 1
                      i32.sub
                      i32.store offset=80
                      local.get 0
                      local.get 0
                      i32.load8_u offset=3
                      local.get 0
                      i32.load8_u offset=2
                      i32.const 8
                      i32.shl
                      local.get 0
                      i32.load8_u offset=1
                      i32.const 16
                      i32.shl
                      i32.or
                      i32.or
                      local.tee 2
                      i32.add
                      i32.const 810032
                      local.get 2
                      select
                      local.tee 0
                      i32.load16_u offset=1 align=1
                      local.tee 2
                      if  ;; label = @10
                        local.get 0
                        local.get 2
                        i32.const 8
                        i32.shl
                        local.get 2
                        i32.const 8
                        i32.shr_u
                        i32.or
                        i32.const 65535
                        i32.and
                        i32.const 6
                        i32.mul
                        i32.add
                        i32.const 3
                        i32.add
                        local.set 5
                        local.get 0
                        i32.const 3
                        i32.add
                        local.set 2
                        loop  ;; label = @11
                          local.get 2
                          i32.load16_u offset=2 align=1
                          local.tee 0
                          i32.const 8
                          i32.shl
                          local.get 0
                          i32.const 8
                          i32.shr_u
                          i32.or
                          i32.const 65535
                          i32.and
                          local.set 0
                          local.get 1
                          i32.load offset=68
                          local.tee 4
                          i32.const 12
                          i32.add
                          local.set 3
                          block  ;; label = @12
                            local.get 4
                            i32.load8_u offset=48
                            i32.const 1
                            i32.eq
                            if  ;; label = @13
                              local.get 3
                              local.get 0
                              call $fn_265
                              br 1 (;@12;)
                            end
                            local.get 3
                            i32.load8_u
                            i32.const 1
                            i32.ne
                            br_if 0 (;@12;)
                            local.get 4
                            i32.const -1
                            i32.store offset=16
                            local.get 3
                            local.get 0
                            call $fn_243
                            local.tee 3
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 3
                            local.get 0
                            i32.const 3
                            i32.shr_u
                            i32.const 56
                            i32.and
                            i32.add
                            local.tee 4
                            local.get 4
                            i64.load offset=8
                            i64.const 1
                            local.get 0
                            i32.const 63
                            i32.and
                            i64.extend_i32_u
                            i64.shl
                            i64.or
                            i64.store offset=8
                            local.get 3
                            i32.const -1
                            i32.store
                          end
                          local.get 1
                          i32.const 2
                          i32.store offset=76
                          local.get 2
                          i32.const 6
                          i32.add
                          local.tee 2
                          local.get 5
                          i32.ne
                          br_if 0 (;@11;)
                        end
                      end
                      local.get 1
                      i32.const 6
                      i32.store offset=76
                      br 8 (;@1;)
                    end
                    local.get 1
                    local.get 1
                    i32.load offset=80
                    i32.const 1
                    i32.sub
                    i32.store offset=80
                    local.get 0
                    local.get 0
                    i32.load8_u offset=3
                    local.get 0
                    i32.load8_u offset=2
                    i32.const 8
                    i32.shl
                    local.get 0
                    i32.load8_u offset=1
                    i32.const 16
                    i32.shl
                    i32.or
                    i32.or
                    local.tee 2
                    i32.add
                    i32.const 810032
                    local.get 2
                    select
                    local.get 1
                    call $fn_772
                    local.get 1
                    i32.const 2
                    i32.store offset=76
                    br 7 (;@1;)
                  end
                  local.get 1
                  local.get 1
                  i32.load offset=80
                  i32.const 1
                  i32.sub
                  i32.store offset=80
                  local.get 1
                  i32.const 0
                  i32.store offset=76
                  local.get 0
                  local.get 0
                  i32.load8_u offset=3
                  local.get 0
                  i32.load8_u offset=2
                  i32.const 8
                  i32.shl
                  local.get 0
                  i32.load8_u offset=1
                  i32.const 16
                  i32.shl
                  i32.or
                  i32.or
                  local.tee 2
                  i32.add
                  i32.const 810032
                  local.get 2
                  select
                  local.get 1
                  call $fn_772
                  local.get 1
                  i32.const 2
                  i32.store offset=76
                  local.get 0
                  i32.load offset=8 align=1
                  local.tee 0
                  i32.const -1
                  i32.ne
                  if  ;; label = @8
                    block  ;; label = @9
                      local.get 0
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
                      local.tee 0
                      i32.const 1
                      i32.add
                      local.set 2
                      local.get 1
                      i32.load offset=72
                      local.tee 4
                      i32.const 12
                      i32.add
                      local.set 3
                      local.get 4
                      i32.load8_u offset=48
                      i32.const 1
                      i32.eq
                      if  ;; label = @10
                        local.get 3
                        local.get 0
                        local.get 2
                        call $fn_504
                        br 1 (;@9;)
                      end
                      local.get 3
                      local.get 0
                      local.get 2
                      call $fn_474
                      drop
                    end
                  end
                  br 6 (;@1;)
                end
                local.get 1
                local.get 1
                i32.load offset=80
                i32.const 1
                i32.sub
                i32.store offset=80
                local.get 0
                local.get 0
                i32.load8_u offset=3
                local.get 0
                i32.load8_u offset=2
                i32.const 8
                i32.shl
                local.get 0
                i32.load8_u offset=1
                i32.const 16
                i32.shl
                i32.or
                i32.or
                local.tee 2
                i32.add
                i32.const 810032
                local.get 2
                select
                local.get 1
                call $fn_772
                local.get 1
                i32.const 4
                i32.store offset=76
                br 5 (;@1;)
              end
              local.get 1
              local.get 1
              i32.load offset=80
              i32.const 1
              i32.sub
              i32.store offset=80
              local.get 1
              i32.const 0
              i32.store offset=76
              local.get 0
              local.get 0
              i32.load8_u offset=3
              local.get 0
              i32.load8_u offset=2
              i32.const 8
              i32.shl
              local.get 0
              i32.load8_u offset=1
              i32.const 16
              i32.shl
              i32.or
              i32.or
              local.tee 2
              i32.add
              i32.const 810032
              local.get 2
              select
              local.get 1
              call $fn_772
              local.get 1
              i32.const 4
              i32.store offset=76
              local.get 0
              i32.load offset=12 align=1
              local.tee 0
              i32.const -1
              i32.ne
              if  ;; label = @6
                block  ;; label = @7
                  local.get 0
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
                  local.tee 0
                  i32.const 3
                  i32.add
                  local.set 2
                  local.get 1
                  i32.load offset=72
                  local.tee 4
                  i32.const 12
                  i32.add
                  local.set 3
                  local.get 4
                  i32.load8_u offset=48
                  i32.const 1
                  i32.eq
                  if  ;; label = @8
                    local.get 3
                    local.get 0
                    local.get 2
                    call $fn_504
                    br 1 (;@7;)
                  end
                  local.get 3
                  local.get 0
                  local.get 2
                  call $fn_474
                  drop
                end
              end
              br 4 (;@1;)
            end
            local.get 1
            local.get 1
            i32.load offset=80
            i32.const 1
            i32.sub
            i32.store offset=80
            local.get 0
            local.get 0
            i32.load8_u offset=3
            local.get 0
            i32.load8_u offset=2
            i32.const 8
            i32.shl
            local.get 0
            i32.load8_u offset=1
            i32.const 16
            i32.shl
            i32.or
            i32.or
            local.tee 2
            i32.add
            i32.const 810032
            local.get 2
            select
            local.get 1
            call $fn_772
            local.get 1
            i32.const 1
            i32.store offset=76
            br 3 (;@1;)
          end
          local.get 1
          local.get 1
          i32.load offset=80
          i32.const 1
          i32.sub
          i32.store offset=80
          local.get 1
          i32.const 0
          i32.store offset=76
          local.get 0
          local.get 0
          i32.load8_u offset=3
          local.get 0
          i32.load8_u offset=2
          i32.const 8
          i32.shl
          local.get 0
          i32.load8_u offset=1
          i32.const 16
          i32.shl
          i32.or
          i32.or
          local.tee 2
          i32.add
          i32.const 810032
          local.get 2
          select
          local.get 1
          call $fn_772
          local.get 1
          i32.const 1
          i32.store offset=76
          local.get 0
          i32.load offset=6 align=1
          local.tee 0
          i32.const -1
          i32.ne
          if  ;; label = @4
            block  ;; label = @5
              local.get 0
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
              local.set 0
              local.get 1
              i32.load offset=72
              local.tee 3
              i32.const 12
              i32.add
              local.set 2
              local.get 3
              i32.load8_u offset=48
              i32.const 1
              i32.eq
              if  ;; label = @6
                local.get 2
                local.get 0
                local.get 0
                call $fn_504
                br 1 (;@5;)
              end
              local.get 2
              local.get 0
              local.get 0
              call $fn_474
              drop
            end
          end
          br 2 (;@1;)
        end
        local.get 1
        local.get 1
        i32.load offset=80
        i32.const 1
        i32.sub
        i32.store offset=80
        local.get 0
        local.get 0
        i32.load8_u offset=3
        local.get 0
        i32.load8_u offset=2
        i32.const 8
        i32.shl
        local.get 0
        i32.load8_u offset=1
        i32.const 16
        i32.shl
        i32.or
        i32.or
        local.tee 2
        i32.add
        i32.const 810032
        local.get 2
        select
        local.get 1
        call $fn_772
        local.get 1
        i32.const 3
        i32.store offset=76
        br 1 (;@1;)
      end
      local.get 1
      local.get 1
      i32.load offset=80
      i32.const 1
      i32.sub
      i32.store offset=80
      local.get 1
      i32.const 0
      i32.store offset=76
      local.get 0
      local.get 0
      i32.load8_u offset=3
      local.get 0
      i32.load8_u offset=2
      i32.const 8
      i32.shl
      local.get 0
      i32.load8_u offset=1
      i32.const 16
      i32.shl
      i32.or
      i32.or
      local.tee 2
      i32.add
      i32.const 810032
      local.get 2
      select
      local.get 1
      call $fn_772
      local.get 1
      i32.const 3
      i32.store offset=76
      local.get 0
      i32.load offset=10 align=1
      local.tee 0
      i32.const -1
      i32.ne
      if  ;; label = @2
        block  ;; label = @3
          local.get 0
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
          local.tee 0
          i32.const 2
          i32.add
          local.set 2
          local.get 1
          i32.load offset=72
          local.tee 4
          i32.const 12
          i32.add
          local.set 3
          local.get 4
          i32.load8_u offset=48
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 3
            local.get 0
            local.get 2
            call $fn_504
            br 1 (;@3;)
          end
          local.get 3
          local.get 0
          local.get 2
          call $fn_474
          drop
        end
      end
    end
    local.get 1
    local.get 1
    i32.load offset=80
    i32.const 1
    i32.add
    i32.store offset=80)
  ;; Function 773
  ;; Public source: std::__2::pair<SkPDFUnion, SkPDFUnion>::pair[abi:nn190106]<SkPDFUnion, SkPDFUnion, 0>(SkPDFUnion&&, SkPDFUnion&&) | src/pdf/SkPDFTypes.cpp | match: exact
  (func $fn_773 (type 5) (param i32 i32 i32) (result i32)
    (local i32)
    local.get 0
    local.get 1
    i32.load8_u offset=4
    local.tee 3
    i32.store8 offset=4
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 3
                  i32.const 1
                  i32.sub
                  br_table 0 (;@7;) 0 (;@7;) 2 (;@5;) 1 (;@6;) 2 (;@5;) 3 (;@4;) 3 (;@4;) 3 (;@4;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 5 (;@2;) 0 (;@7;) 6 (;@1;)
                end
                local.get 0
                local.get 1
                i32.load
                i32.store
                br 5 (;@1;)
              end
              local.get 0
              local.get 1
              i32.load8_u
              i32.store8
              br 4 (;@1;)
            end
            local.get 0
            local.get 1
            f32.load
            f32.store
            br 3 (;@1;)
          end
          local.get 0
          local.get 1
          i32.load
          i32.store
          br 2 (;@1;)
        end
        local.get 0
        local.get 1
        call $fn_234
        drop
        br 1 (;@1;)
      end
      local.get 1
      i32.load
      local.set 3
      local.get 1
      i32.const 0
      i32.store
      local.get 0
      local.get 3
      i32.store
    end
    local.get 1
    i32.const 0
    i32.store8 offset=4
    local.get 0
    local.get 2
    i32.load8_u offset=4
    local.tee 3
    i32.store8 offset=12
    local.get 0
    i32.const 8
    i32.add
    local.set 1
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 3
                  i32.const 1
                  i32.sub
                  br_table 5 (;@2;) 5 (;@2;) 1 (;@6;) 0 (;@7;) 1 (;@6;) 5 (;@2;) 5 (;@2;) 5 (;@2;) 2 (;@5;) 2 (;@5;) 2 (;@5;) 3 (;@4;) 5 (;@2;) 4 (;@3;)
                end
                local.get 1
                local.get 2
                i32.load8_u
                i32.store8
                br 5 (;@1;)
              end
              local.get 1
              local.get 2
              f32.load
              f32.store
              br 4 (;@1;)
            end
            local.get 1
            local.get 2
            call $fn_234
            drop
            br 3 (;@1;)
          end
          local.get 2
          i32.load
          local.set 3
          local.get 2
          i32.const 0
          i32.store
          local.get 1
          local.get 3
          i32.store
        end
        local.get 2
        i32.const 0
        i32.store8 offset=4
        local.get 0
        return
      end
      local.get 1
      local.get 2
      i32.load
      i32.store
    end
    local.get 2
    i32.const 0
    i32.store8 offset=4
    local.get 0)
  ;; Function 774
  ;; Public source: SkCodec::~SkCodec() | src/codec/SkCodec.cpp | match: exact
  ;; Initial table slot: 6001
  (func $fn_774 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 1830644
    i32.store
    local.get 0
    i32.const 160
    i32.add
    call $fn_211
    drop
    local.get 0
    i32.load offset=148
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=148
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0
    i32.const 4
    i32.add
    call $via_image_encode_to_bytes_466
    drop
    local.get 0)
  ;; Function 775
  ;; Public source: emit_bits | third_party/externals/libjpeg-turbo/src/jcphuff.c | match: exact
  (func $fn_775 (type 4) (param i32 i32 i32)
    (local i32 i32 i32)
    local.get 0
    i32.load offset=40
    local.set 3
    local.get 2
    i32.eqz
    if  ;; label = @1
      local.get 0
      i32.load offset=44
      local.tee 4
      i32.load
      local.tee 5
      i32.const 40
      i32.store offset=20
      local.get 4
      local.get 5
      i32.load
      call_indirect (type 0)
    end
    local.get 0
    i32.load offset=24
    i32.eqz
    if  ;; label = @1
      local.get 0
      i32.load offset=36
      local.get 1
      i32.const -1
      local.get 2
      i32.shl
      i32.const -1
      i32.xor
      i32.and
      i32.const 24
      local.get 2
      local.get 3
      i32.add
      local.tee 1
      i32.sub
      i32.shl
      i32.or
      local.set 2
      local.get 1
      i32.const 8
      i32.ge_s
      if  ;; label = @2
        loop  ;; label = @3
          local.get 0
          local.get 0
          i32.load offset=28
          local.tee 3
          i32.const 1
          i32.add
          i32.store offset=28
          local.get 3
          local.get 2
          i32.const 16
          i32.shr_u
          i32.store8
          local.get 0
          local.get 0
          i32.load offset=32
          i32.const 1
          i32.sub
          local.tee 3
          i32.store offset=32
          local.get 3
          i32.eqz
          if  ;; label = @4
            local.get 0
            i32.load offset=44
            local.tee 3
            local.get 3
            i32.load offset=24
            local.tee 3
            i32.load offset=12
            call_indirect (type 1)
            i32.eqz
            if  ;; label = @5
              local.get 0
              i32.load offset=44
              local.tee 4
              i32.load
              local.tee 5
              i32.const 24
              i32.store offset=20
              local.get 4
              local.get 5
              i32.load
              call_indirect (type 0)
            end
            local.get 0
            local.get 3
            i32.load
            i32.store offset=28
            local.get 0
            local.get 3
            i32.load offset=4
            i32.store offset=32
          end
          local.get 1
          local.set 3
          block  ;; label = @4
            local.get 2
            i32.const 16711680
            i32.and
            i32.const 16711680
            i32.ne
            br_if 0 (;@4;)
            local.get 0
            local.get 0
            i32.load offset=28
            local.tee 1
            i32.const 1
            i32.add
            i32.store offset=28
            local.get 1
            i32.const 0
            i32.store8
            local.get 0
            local.get 0
            i32.load offset=32
            i32.const 1
            i32.sub
            local.tee 1
            i32.store offset=32
            local.get 1
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=44
            local.tee 1
            local.get 1
            i32.load offset=24
            local.tee 1
            i32.load offset=12
            call_indirect (type 1)
            i32.eqz
            if  ;; label = @5
              local.get 0
              i32.load offset=44
              local.tee 4
              i32.load
              local.tee 5
              i32.const 24
              i32.store offset=20
              local.get 4
              local.get 5
              i32.load
              call_indirect (type 0)
            end
            local.get 0
            local.get 1
            i32.load
            i32.store offset=28
            local.get 0
            local.get 1
            i32.load offset=4
            i32.store offset=32
          end
          local.get 3
          i32.const 8
          i32.sub
          local.set 1
          local.get 2
          i32.const 8
          i32.shl
          local.set 2
          local.get 3
          i32.const 15
          i32.gt_s
          br_if 0 (;@3;)
        end
      end
      local.get 0
      local.get 1
      i32.store offset=40
      local.get 0
      local.get 2
      i32.store offset=36
    end)
  ;; Function 776
  ;; Public source: OT::CFFIndex<OT::NumType<true, unsigned short, 2u>>::sanitize(hb_sanitize_context_t*) const | third_party/externals/harfbuzz/src/OT/Var/VARC/VARC.cc (shared by several files) | match: close
  (func $fn_776 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 1
      i32.load offset=12
      local.get 0
      local.get 1
      i32.load offset=4
      i32.sub
      i32.lt_u
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=8
      local.get 0
      i32.sub
      i32.const 2
      i32.lt_u
      br_if 0 (;@1;)
      local.get 0
      i32.load16_u align=1
      local.tee 2
      i32.eqz
      if  ;; label = @2
        i32.const 1
        return
      end
      local.get 1
      i32.load offset=12
      local.tee 5
      local.get 0
      i32.const 2
      i32.add
      local.tee 3
      local.get 1
      i32.load offset=4
      local.tee 6
      i32.sub
      i32.lt_u
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=8
      local.tee 7
      local.get 3
      i32.eq
      br_if 0 (;@1;)
      local.get 3
      i32.load8_u
      local.tee 8
      i32.const 1
      i32.sub
      i32.const 255
      i32.and
      i32.const 3
      i32.gt_u
      br_if 0 (;@1;)
      local.get 0
      i32.const 3
      i32.add
      local.tee 0
      local.get 6
      i32.sub
      local.get 5
      i32.gt_u
      br_if 0 (;@1;)
      local.get 2
      i32.const 8
      i32.shl
      local.get 2
      i32.const 8
      i32.shr_u
      i32.or
      i32.const 65535
      i32.and
      local.tee 2
      i32.const 1
      i32.add
      local.get 8
      i32.mul
      local.tee 9
      local.get 7
      local.get 0
      i32.sub
      i32.gt_u
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load offset=16
      local.get 9
      i32.sub
      local.tee 10
      i32.store offset=16
      local.get 10
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 3
      local.get 9
      i32.add
      local.set 3
      block (result i32)  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 8
                i32.const 2
                i32.sub
                br_table 1 (;@5;) 2 (;@4;) 3 (;@3;) 0 (;@6;)
              end
              local.get 0
              local.get 2
              i32.add
              i32.load8_u
              br 3 (;@2;)
            end
            local.get 0
            local.get 2
            i32.const 1
            i32.shl
            i32.add
            i32.load16_u align=1
            local.tee 0
            i32.const 8
            i32.shl
            local.get 0
            i32.const 8
            i32.shr_u
            i32.or
            i32.const 65535
            i32.and
            br 2 (;@2;)
          end
          local.get 0
          local.get 2
          i32.const 3
          i32.mul
          i32.add
          local.tee 0
          i32.load8_u offset=1
          i32.const 8
          i32.shl
          local.get 0
          i32.load8_u
          i32.const 16
          i32.shl
          i32.or
          local.get 0
          i32.load8_u offset=2
          i32.or
          br 1 (;@2;)
        end
        local.get 0
        local.get 2
        i32.const 2
        i32.shl
        i32.add
        i32.load align=1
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
      end
      local.set 0
      local.get 3
      local.get 6
      i32.sub
      local.get 5
      i32.gt_u
      br_if 0 (;@1;)
      local.get 7
      local.get 3
      i32.sub
      local.get 0
      i32.lt_u
      br_if 0 (;@1;)
      local.get 1
      local.get 10
      local.get 0
      i32.sub
      local.tee 0
      i32.store offset=16
      local.get 0
      i32.const 0
      i32.gt_s
      local.set 4
    end
    local.get 4)
  ;; Function 777
  ;; Public source: locale_get_default | third_party/externals/icu/source/common/locid.cpp | match: close
  (func $fn_777 (type 19) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    global.set 0
    i32.const 1856864
    call $fn_409
    i32.const 1856888
    i32.atomic.load
    drop
    i32.const 126303
    local.set 2
    i32.const 1856848
    i32.load
    local.tee 0
    i32.eqz
    if  ;; label = @1
      local.get 1
      i32.const 0
      i32.store offset=12
      local.get 1
      i32.const 12
      i32.add
      call $fn_1995
      local.set 0
    end
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load8_u offset=4
            br_table 3 (;@1;) 2 (;@2;) 0 (;@4;) 1 (;@3;)
          end
          local.get 0
          i32.load offset=28
          i32.load offset=4
          local.tee 0
          i32.const 126303
          local.get 0
          select
          local.set 2
          br 2 (;@1;)
        end
        call $fn_225
        unreachable
      end
      local.get 0
      i32.const 19
      i32.add
      local.set 2
    end
    local.get 1
    i32.const 16
    i32.add
    global.set 0
    local.get 2)
  ;; Function 778
  ;; Public source: icu::Locale::getName() const | third_party/externals/icu/source/common/locid.cpp | match: exact
  (func $fn_778 (type 1) (param i32) (result i32)
    (local i32)
    i32.const 126303
    local.set 1
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load8_u offset=4
            br_table 3 (;@1;) 2 (;@2;) 0 (;@4;) 1 (;@3;)
          end
          local.get 0
          i32.load offset=28
          i32.load offset=4
          local.tee 0
          i32.const 126303
          local.get 0
          select
          return
        end
        call $fn_225
        unreachable
      end
      local.get 0
      i32.const 19
      i32.add
      local.set 1
    end
    local.get 1)
  ;; Function 779
  (func $fn_779 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 256
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      local.get 3
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 2
            i32.const 2
            i32.ne
            if  ;; label = @5
              local.get 1
              i32.eqz
              if  ;; label = @6
                call $fn_777
                local.set 1
              end
              local.get 4
              local.get 1
              i32.store offset=20
              local.get 4
              local.get 1
              call $fn_218
              i32.store offset=24
              local.get 4
              local.get 4
              i64.load offset=20 align=4
              i64.store offset=8
              global.get 0
              i32.const 32
              i32.sub
              local.tee 5
              global.set 0
              local.get 3
              i32.load
              local.get 4
              i32.const 28
              i32.add
              local.tee 6
              i32.const 0
              i32.store offset=52
              local.get 6
              i32.const 40
              i32.store offset=4
              local.get 6
              local.get 6
              i32.const 9
              i32.add
              i32.store
              local.get 6
              i32.const 0
              i32.store16 offset=8
              i32.const 0
              i32.le_s
              if  ;; label = @6
                local.get 5
                i32.const 16
                i32.add
                local.tee 7
                local.get 6
                i32.store offset=4
                local.get 7
                i32.const 944060
                i32.store
                local.get 5
                local.get 4
                i64.load offset=8 align=4
                local.tee 12
                i64.store offset=8
                local.get 5
                local.get 12
                i64.store offset=24
                local.get 5
                i32.const 8
                i32.add
                local.get 7
                i32.const 2
                local.get 3
                call $fn_2434
              end
              local.get 5
              i32.const 32
              i32.add
              global.set 0
              local.get 3
              i32.load
              local.tee 11
              i32.const 0
              i32.gt_s
              if  ;; label = @6
                local.get 3
                i32.const 1
                i32.store
                br 3 (;@3;)
              end
              local.get 4
              i32.load offset=28
              local.set 5
              local.get 4
              i32.const 0
              i32.store offset=92
              local.get 4
              i32.const 0
              i32.store offset=88
              local.get 4
              i32.const 0
              i32.store8 offset=87
              local.get 4
              i32.const 0
              i32.store8 offset=86
              local.get 4
              i32.const 1
              i32.store8 offset=85
              block  ;; label = @6
                i32.const 1856792
                i32.atomic.load
                i32.const 2
                i32.eq
                br_if 0 (;@6;)
                i32.const 1856792
                call $fn_467
                i32.eqz
                br_if 0 (;@6;)
                i32.const 1856800
                i32.const 3838
                i32.const 3839
                i32.const 0
                i32.const 4
                local.get 3
                call $fn_450
                i32.store
                i32.const 27
                i32.const 3840
                call $fn_490
                i32.const 1856796
                local.get 3
                i32.load
                i32.store
                i32.const 1856424
                i32.load
                drop
                i32.const 1856792
                i32.const 2
                i32.atomic.store
                i32.const 1856432
                i32.load
                drop
                br 2 (;@4;)
              end
              i32.const 1856796
              i32.load
              local.tee 1
              i32.const 0
              i32.le_s
              br_if 1 (;@4;)
              local.get 3
              local.get 1
              i32.store
              i32.const 0
              local.set 1
              br 2 (;@3;)
            end
            block  ;; label = @5
              block  ;; label = @6
                i32.const 1856792
                i32.atomic.load
                i32.const 2
                i32.eq
                br_if 0 (;@6;)
                i32.const 1856792
                call $fn_467
                i32.eqz
                br_if 0 (;@6;)
                i32.const 1856800
                i32.const 3838
                i32.const 3839
                i32.const 0
                i32.const 4
                local.get 3
                call $fn_450
                i32.store
                i32.const 27
                i32.const 3840
                call $fn_490
                i32.const 1856796
                local.get 3
                i32.load
                i32.store
                i32.const 1856424
                i32.load
                drop
                i32.const 1856792
                i32.const 2
                i32.atomic.store
                i32.const 1856432
                i32.load
                drop
                br 1 (;@5;)
              end
              i32.const 1856796
              i32.load
              local.tee 5
              i32.const 0
              i32.le_s
              br_if 0 (;@5;)
              local.get 3
              local.get 5
              i32.store
              br 4 (;@1;)
            end
            local.get 3
            i32.load
            i32.const 0
            i32.gt_s
            br_if 3 (;@1;)
            block (result i32)  ;; label = @5
              local.get 1
              i32.eqz
              if  ;; label = @6
                call $fn_777
                br 1 (;@5;)
              end
              local.get 1
              i32.const 29396
              local.get 1
              i32.load8_u
              select
            end
            local.set 5
            i32.const 1856760
            call $fn_409
            local.get 5
            local.get 0
            local.get 3
            call $fn_1709
            local.set 0
            i32.const 0
            local.set 1
            block  ;; label = @5
              local.get 3
              i32.load
              i32.const 0
              i32.gt_s
              br_if 0 (;@5;)
              local.get 0
              i32.load offset=68
              if  ;; label = @6
                local.get 0
                local.get 0
                i32.load offset=64
                i32.const 1
                i32.sub
                i32.store offset=64
                br 1 (;@5;)
              end
              local.get 4
              local.get 0
              i32.store offset=28
              local.get 0
              local.set 1
              block  ;; label = @6
                local.get 5
                i32.const 29396
                call $fn_235
                i32.eqz
                br_if 0 (;@6;)
                local.get 1
                i32.load offset=8
                br_if 0 (;@6;)
                local.get 1
                i32.load8_u offset=56
                br_if 0 (;@6;)
                local.get 5
                call $fn_218
                i32.const 156
                i32.gt_u
                br_if 0 (;@6;)
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 4
                    i32.const 96
                    i32.add
                    local.get 5
                    call $fn_443
                    local.tee 5
                    i32.const 95
                    call $fn_986
                    local.tee 8
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 8
                    i32.const 0
                    i32.store8
                    local.get 5
                    i32.const 29396
                    i32.const 5
                    call $fn_219
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 4
                    i32.const 28
                    i32.add
                    local.get 5
                    local.get 3
                    call $fn_3229
                    i32.eqz
                    br_if 1 (;@7;)
                    local.get 4
                    i32.load offset=28
                    local.set 1
                  end
                  local.get 1
                  i32.load
                  i32.const 29396
                  call $fn_235
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 1
                  i32.load offset=8
                  br_if 0 (;@7;)
                  local.get 4
                  i32.const 28
                  i32.add
                  local.get 3
                  call $fn_5013
                  drop
                end
                i32.const 0
                local.set 1
                local.get 3
                i32.load
                i32.const 0
                i32.gt_s
                br_if 1 (;@5;)
                local.get 4
                i32.load offset=28
                local.set 1
              end
              local.get 1
              i32.load offset=8
              local.tee 8
              if  ;; label = @6
                loop  ;; label = @7
                  local.get 8
                  local.get 8
                  i32.load offset=64
                  i32.const 1
                  i32.add
                  i32.store offset=64
                  local.get 8
                  i32.load offset=8
                  local.tee 8
                  br_if 0 (;@7;)
                end
              end
              local.get 0
              local.set 1
            end
            i32.const 1856784
            i32.atomic.load
            drop
            br 2 (;@2;)
          end
          i32.const 0
          local.set 1
          local.get 3
          i32.load
          i32.const 0
          i32.gt_s
          br_if 0 (;@3;)
          local.get 4
          i32.const 96
          i32.add
          local.get 5
          i32.const 156
          call $fn_1576
          local.tee 7
          i32.const 0
          i32.store8 offset=156
          call $fn_777
          local.set 9
          i32.const 1856760
          call $fn_409
          i32.const 7
          local.set 6
          local.get 0
          local.get 7
          local.get 9
          local.get 2
          local.get 4
          i32.const 86
          i32.add
          local.get 4
          i32.const 85
          i32.add
          local.get 4
          i32.const 87
          i32.add
          local.get 4
          i32.const 92
          i32.add
          call $fn_3228
          local.set 5
          block  ;; label = @4
            block  ;; label = @5
              local.get 4
              i32.load offset=92
              i32.const 7
              i32.eq
              br_if 0 (;@5;)
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 5
                    i32.eqz
                    if  ;; label = @9
                      i32.const 0
                      local.set 6
                      local.get 4
                      i32.load8_u offset=86
                      local.set 1
                      br 1 (;@8;)
                    end
                    local.get 4
                    local.get 5
                    i32.store offset=88
                    block  ;; label = @9
                      local.get 4
                      i32.load8_u offset=85
                      i32.eqz
                      if  ;; label = @10
                        i32.const 1
                        local.set 6
                        local.get 4
                        i32.load8_u offset=86
                        local.set 1
                        local.get 7
                        i32.load8_u
                        i32.eqz
                        br_if 2 (;@8;)
                        i32.const 49172
                        local.get 7
                        call $via_make_webgl_gr_context_315
                        i32.eqz
                        br_if 2 (;@8;)
                        local.get 1
                        i32.const 255
                        i32.and
                        br_if 2 (;@8;)
                        br 1 (;@9;)
                      end
                      local.get 4
                      i32.load8_u offset=86
                      local.tee 1
                      i32.eqz
                      br_if 0 (;@9;)
                      i32.const 1
                      local.set 6
                      br 1 (;@8;)
                    end
                    local.get 4
                    i32.const 88
                    i32.add
                    local.get 7
                    local.get 3
                    call $fn_3229
                    i32.eqz
                    br_if 1 (;@7;)
                    i32.const 1
                    local.set 6
                    i32.const 0
                    local.set 1
                  end
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            local.get 2
                            br_if 0 (;@12;)
                            local.get 5
                            br_if 0 (;@12;)
                            local.get 4
                            i32.load8_u offset=87
                            br_if 0 (;@12;)
                            local.get 1
                            i32.const 255
                            i32.and
                            br_if 0 (;@12;)
                            i32.const 7
                            local.set 6
                            i32.const 0
                            local.set 1
                            local.get 0
                            local.get 7
                            local.get 9
                            call $fn_443
                            local.tee 10
                            local.get 9
                            i32.const 0
                            local.get 4
                            i32.const 86
                            i32.add
                            local.get 4
                            i32.const 85
                            i32.add
                            local.get 4
                            i32.const 87
                            i32.add
                            local.get 4
                            i32.const 92
                            i32.add
                            call $fn_3228
                            local.set 5
                            local.get 4
                            i32.load offset=92
                            i32.const 7
                            i32.eq
                            br_if 7 (;@5;)
                            local.get 4
                            i32.const -127
                            i32.store offset=92
                            local.get 5
                            i32.eqz
                            br_if 1 (;@11;)
                            local.get 4
                            local.get 5
                            i32.store offset=88
                            block  ;; label = @13
                              local.get 4
                              i32.load8_u offset=85
                              i32.eqz
                              if  ;; label = @14
                                local.get 4
                                i32.load8_u offset=86
                                local.set 1
                                local.get 10
                                i32.load8_u
                                i32.eqz
                                if  ;; label = @15
                                  i32.const 1
                                  local.set 6
                                  br 5 (;@10;)
                                end
                                i32.const 0
                                local.set 0
                                i32.const 49172
                                local.get 10
                                call $via_make_webgl_gr_context_315
                                i32.eqz
                                br_if 5 (;@9;)
                                local.get 1
                                i32.const 255
                                i32.and
                                br_if 5 (;@9;)
                                br 1 (;@13;)
                              end
                              local.get 4
                              i32.load8_u offset=86
                              br_if 6 (;@7;)
                            end
                            local.get 4
                            i32.const 88
                            i32.add
                            local.get 10
                            local.get 3
                            call $fn_3229
                            i32.eqz
                            br_if 5 (;@7;)
                            i32.const 1
                            local.set 6
                            i32.const 0
                            local.set 1
                            br 2 (;@10;)
                          end
                          local.get 5
                          br_if 1 (;@10;)
                        end
                        local.get 7
                        i32.const 29396
                        i32.load align=1
                        i32.store align=1
                        local.get 7
                        i32.const 29400
                        i32.load8_u
                        i32.store8 offset=4
                        i32.const 7
                        local.set 6
                        local.get 0
                        local.get 7
                        local.get 9
                        local.get 2
                        local.get 4
                        i32.const 86
                        i32.add
                        local.get 4
                        i32.const 85
                        i32.add
                        local.get 4
                        i32.const 87
                        i32.add
                        local.get 4
                        i32.const 92
                        i32.add
                        call $fn_3228
                        local.set 0
                        local.get 4
                        i32.load offset=92
                        i32.const 7
                        i32.eq
                        if  ;; label = @11
                          i32.const 0
                          local.set 1
                          br 6 (;@5;)
                        end
                        local.get 0
                        i32.eqz
                        if  ;; label = @11
                          i32.const 2
                          local.set 6
                          i32.const 0
                          local.set 1
                          br 6 (;@5;)
                        end
                        local.get 4
                        i32.const -127
                        i32.store offset=92
                        local.get 4
                        local.get 0
                        i32.store offset=88
                        local.get 0
                        local.set 5
                        local.get 4
                        i32.load8_u offset=86
                        br_if 4 (;@6;)
                        br 2 (;@8;)
                      end
                      local.get 6
                      i32.eqz
                      local.set 0
                    end
                    local.get 1
                    i32.const 255
                    i32.and
                    br_if 1 (;@7;)
                    block  ;; label = @9
                      local.get 4
                      i32.load offset=88
                      local.tee 1
                      i32.load
                      i32.const 29396
                      call $fn_235
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 1
                      i32.load offset=8
                      br_if 0 (;@9;)
                      local.get 5
                      i32.load8_u offset=56
                      br_if 0 (;@9;)
                      local.get 4
                      i32.const 88
                      i32.add
                      local.get 3
                      call $fn_5013
                      i32.eqz
                      br_if 2 (;@7;)
                      local.get 0
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 5
                      i32.const -127
                      i32.store offset=68
                    end
                    local.get 4
                    i32.load offset=88
                    local.set 0
                  end
                  local.get 0
                  i32.load offset=8
                  local.tee 1
                  i32.eqz
                  br_if 0 (;@7;)
                  loop  ;; label = @8
                    local.get 1
                    local.get 1
                    i32.load offset=64
                    i32.const 1
                    i32.add
                    i32.store offset=64
                    local.get 1
                    i32.load offset=8
                    local.tee 1
                    br_if 0 (;@8;)
                  end
                end
                local.get 5
                local.set 0
              end
              i32.const 0
              local.set 1
              local.get 3
              i32.load
              i32.const 0
              i32.gt_s
              br_if 1 (;@4;)
              local.get 0
              local.set 1
              local.get 4
              i32.load offset=92
              local.tee 6
              i32.eqz
              br_if 1 (;@4;)
            end
            local.get 3
            local.get 6
            i32.store
          end
          i32.const 1856784
          i32.atomic.load
          drop
        end
        local.get 4
        i32.load8_u offset=36
        if  ;; label = @3
          local.get 4
          i32.load offset=28
          call $fn_214
        end
        local.get 11
        i32.const 0
        i32.gt_s
        br_if 1 (;@1;)
      end
      i32.const 0
      local.set 8
      local.get 3
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      local.get 1
      i32.eqz
      if  ;; label = @2
        local.get 3
        i32.const 2
        i32.store
        br 1 (;@1;)
      end
      block (result i32)  ;; label = @2
        i32.const 112
        call $fn_228
        local.tee 0
        if  ;; label = @3
          local.get 0
          i32.const 0
          i32.const 112
          memory.fill
          i32.const 19700503
          br 1 (;@2;)
        end
        i32.const 1856760
        call $fn_409
        loop  ;; label = @3
          local.get 1
          local.get 1
          i32.load offset=64
          i32.const 1
          i32.sub
          i32.store offset=64
          local.get 1
          i32.load offset=8
          local.tee 1
          br_if 0 (;@3;)
        end
        i32.const 1856784
        i32.atomic.load
        drop
        local.get 3
        i32.const 7
        i32.store
        br 1 (;@1;)
      end
      local.set 3
      local.get 0
      i32.const 19641227
      i32.store offset=100
      local.get 0
      local.get 3
      i32.store offset=96
      local.get 0
      local.get 1
      i32.store offset=12
      local.get 0
      local.get 1
      i32.store offset=4
      i32.const 0
      local.set 3
      local.get 2
      i32.const 2
      i32.ne
      if  ;; label = @2
        local.get 1
        i32.load8_u offset=56
        i32.eqz
        local.set 3
      end
      local.get 0
      i32.const 1
      i32.store8 offset=93
      local.get 0
      local.get 3
      i32.store8 offset=92
      local.get 0
      local.get 1
      i32.load offset=36
      local.tee 2
      i32.store offset=88
      local.get 1
      i32.const 20
      i32.add
      local.get 2
      call $fn_5019
      local.set 1
      local.get 0
      i32.const -1
      i32.store offset=104
      local.get 0
      local.get 1
      i32.store offset=108
      local.get 0
      local.set 8
    end
    local.get 4
    i32.const 256
    i32.add
    global.set 0
    local.get 8)
  ;; Function 780
  ;; Public source: icu::UVector::removeAllElements() | third_party/externals/icu/source/common/uvector.cpp | match: exact
  (func $fn_780 (type 0) (param i32)
    (local i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=16
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=4
      local.tee 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 0
        i32.load offset=12
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.tee 3
        if  ;; label = @3
          local.get 3
          local.get 0
          i32.load offset=16
          call_indirect (type 0)
          local.get 0
          i32.load offset=4
          local.set 2
        end
        local.get 1
        i32.const 1
        i32.add
        local.tee 1
        local.get 2
        i32.lt_s
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.const 0
    i32.store offset=4)
  ;; Function 781
  ;; Public source: u_terminateUChars | third_party/externals/icu/source/common/ustring.cpp | match: exact
  (func $fn_781 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 3
      i32.load
      local.tee 4
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      local.get 3
      block (result i32)  ;; label = @2
        local.get 1
        local.get 2
        i32.gt_s
        if  ;; label = @3
          local.get 0
          local.get 2
          i32.const 1
          i32.shl
          i32.add
          i32.const 0
          i32.store16
          i32.const 0
          local.get 4
          i32.const -124
          i32.eq
          br_if 1 (;@2;)
          drop
          br 2 (;@1;)
        end
        i32.const -124
        i32.const 15
        local.get 1
        local.get 2
        i32.eq
        select
      end
      i32.store
    end
    local.get 2)
  ;; Function 782
  ;; Public source: SkPathIter::next() | src/core/SkPathIter.cpp | match: exact
  (func $fn_782 (type 2) (param i32 i32)
    (local i32 i32 i32 f32)
    local.get 1
    i32.load offset=4
    local.tee 3
    local.get 1
    i32.load offset=24
    i32.ge_u
    if  ;; label = @1
      local.get 0
      i32.const 0
      i32.store8
      local.get 0
      i32.const 0
      i32.store8 offset=16
      return
    end
    local.get 1
    local.get 3
    i32.const 1
    i32.add
    i32.store offset=4
    f32.const -0x1p+0 (;=-1;)
    local.set 5
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 1
                      i32.load offset=20
                      local.get 3
                      i32.add
                      i32.load8_u
                      local.tee 4
                      br_table 0 (;@9;) 5 (;@4;) 1 (;@8;) 2 (;@7;) 3 (;@6;) 4 (;@5;) 6 (;@3;)
                    end
                    local.get 1
                    local.get 1
                    i32.load
                    local.tee 2
                    i32.const 1
                    i32.add
                    i32.store
                    local.get 2
                    local.get 1
                    i32.load offset=16
                    i32.ge_u
                    br_if 6 (;@2;)
                    local.get 1
                    local.get 1
                    i32.load offset=12
                    local.get 2
                    i32.const 3
                    i32.shl
                    i32.add
                    i64.load align=4
                    i64.store offset=44 align=4
                    local.get 0
                    i32.const 0
                    i32.store8 offset=12
                    local.get 0
                    i64.const -4647714815446351871
                    i64.store offset=4 align=4
                    local.get 0
                    local.get 1
                    i32.const 44
                    i32.add
                    i32.store
                    br 7 (;@1;)
                  end
                  i32.const 2
                  local.set 2
                  br 4 (;@3;)
                end
                local.get 1
                local.get 1
                i32.load offset=8
                local.tee 3
                i32.const 1
                i32.add
                i32.store offset=8
                local.get 3
                local.get 1
                i32.load offset=32
                i32.ge_u
                br_if 4 (;@2;)
                i32.const 2
                local.set 2
                local.get 1
                i32.load offset=28
                local.get 3
                i32.const 2
                i32.shl
                i32.add
                f32.load
                local.set 5
                br 3 (;@3;)
              end
              i32.const 3
              local.set 2
              br 2 (;@3;)
            end
            local.get 1
            i32.load
            i32.const 1
            i32.sub
            local.tee 2
            local.get 1
            i32.load offset=16
            i32.ge_u
            br_if 2 (;@2;)
            local.get 1
            local.get 1
            i32.load offset=12
            local.get 2
            i32.const 3
            i32.shl
            i32.add
            i64.load align=4
            i64.store offset=36 align=4
            local.get 0
            i32.const 5
            i32.store8 offset=12
            local.get 0
            i64.const -4647714815446351870
            i64.store offset=4 align=4
            local.get 0
            local.get 1
            i32.const 36
            i32.add
            i32.store
            br 3 (;@1;)
          end
          i32.const 1
          local.set 2
        end
        local.get 1
        local.get 1
        i32.load
        local.tee 3
        local.get 2
        i32.add
        i32.store
        local.get 3
        i32.const 1
        i32.sub
        local.tee 3
        local.get 1
        i32.load offset=16
        i32.ge_u
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=12
        local.set 1
        local.get 0
        local.get 4
        i32.store8 offset=12
        local.get 0
        local.get 5
        f32.store offset=8
        local.get 0
        local.get 2
        i32.const 1
        i32.add
        i32.store offset=4
        local.get 0
        local.get 1
        local.get 3
        i32.const 3
        i32.shl
        i32.add
        i32.store
        br 1 (;@1;)
      end
      unreachable
    end
    local.get 0
    i32.const 1
    i32.store8 offset=16)
  ;; Function 783
  ;; Public source: SkCanvas::translate(float, float) | src/core/SkCanvas.cpp | match: close
  ;; Direct callers in the API: pencil_canvas_translate
  (func $fn_783 (type 31) (param i32 f32 f32)
    (local i32 i32 i32)
    local.get 1
    f32.const 0x0p+0 (;=0;)
    f32.eq
    local.get 2
    f32.const 0x0p+0 (;=0;)
    f32.eq
    i32.and
    i32.eqz
    if  ;; label = @1
      local.get 0
      i32.load offset=2596
      local.tee 3
      i32.load offset=76
      i32.const 0
      i32.gt_s
      if (result i32)  ;; label = @2
        local.get 0
        local.get 0
        i32.load
        i32.load offset=52
        call_indirect (type 0)
        local.get 0
        i32.load offset=2596
        local.tee 3
        local.get 3
        i32.load offset=76
        i32.const 1
        i32.sub
        i32.store offset=76
        local.get 0
        i32.const 2564
        i32.add
        call $fn_670
        local.set 3
        local.get 0
        i32.load offset=2596
        local.set 4
        local.get 3
        i32.const 0
        i32.store
        local.get 4
        i32.load offset=4
        local.set 5
        local.get 3
        i32.const 0
        i32.store offset=8
        local.get 3
        local.get 5
        i32.store offset=4
        local.get 3
        local.get 4
        v128.load offset=12 align=4
        v128.store offset=12 align=4
        local.get 3
        local.get 4
        v128.load offset=28 align=4
        v128.store offset=28 align=4
        local.get 3
        local.get 4
        v128.load offset=44 align=4
        v128.store offset=44 align=4
        local.get 3
        local.get 4
        v128.load offset=60 align=4
        v128.store offset=60 align=4
        local.get 3
        i32.const 0
        i32.store offset=76
        local.get 0
        local.get 3
        i32.store offset=2596
        local.get 5
        local.get 5
        i32.load
        i32.load offset=20
        call_indirect (type 0)
        local.get 0
        i32.load offset=2596
      else
        local.get 3
      end
      i32.const 12
      i32.add
      local.get 1
      local.get 2
      call $fn_3618
      local.get 0
      i32.load offset=2596
      local.tee 3
      i32.load offset=4
      local.get 3
      i32.const 12
      i32.add
      call $fn_1349
      local.get 0
      local.get 1
      local.get 2
      local.get 0
      i32.load
      i32.load offset=80
      call_indirect (type 31)
    end)
  ;; Function 784
  (func $fn_784 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 f32 f32 f32 f32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          f32.load
          local.tee 7
          local.get 1
          f32.load offset=8
          local.tee 8
          f32.le
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          f32.load offset=4
          local.tee 9
          local.get 1
          f32.load offset=12
          local.tee 10
          f32.le
          i32.eqz
          br_if 0 (;@3;)
          local.get 8
          local.get 7
          f32.sub
          local.tee 7
          local.get 7
          f32.sub
          local.get 10
          local.get 9
          f32.sub
          f32.mul
          local.tee 7
          local.get 7
          f32.eq
          br_if 1 (;@2;)
        end
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      i32.const 64
      call $allocate_or_abort_207
      local.get 3
      i32.load
      local.set 6
      local.get 3
      i32.const 0
      i32.store
      local.get 4
      local.get 6
      i32.store offset=8
      local.get 4
      i32.const 0
      i32.store16 offset=6
      local.get 4
      i32.const 0
      i32.store16 offset=14 align=1
      local.get 4
      i32.const 8
      i32.add
      i32.const 1
      local.get 4
      i32.const 6
      i32.add
      call $fn_582
      local.tee 3
      i32.const 937488
      i32.store
      local.get 3
      local.get 1
      v128.load align=4
      v128.store offset=40 align=4
      local.get 3
      local.get 2
      i32.store offset=56
      local.get 0
      local.get 3
      i32.store
      local.get 4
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
    local.get 4
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 785
  ;; Public source: SkSL::Analysis::IsCompileTimeConstant(SkSL::Expression const&) | src/sksl/SkSLAnalysis.cpp | match: exact
  (func $fn_785 (type 1) (param i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    global.set 0
    i32.const 1
    local.set 2
    local.get 1
    i32.const 1
    i32.store8 offset=12
    local.get 1
    i32.const 934184
    i32.store offset=8
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=8
        i32.const 27
        i32.sub
        local.tee 3
        i32.const 14
        i32.le_u
        if  ;; label = @3
          i32.const 1
          local.get 3
          i32.shl
          i32.const 437
          i32.and
          br_if 1 (;@2;)
          local.get 3
          i32.const 14
          i32.eq
          br_if 2 (;@1;)
        end
        i32.const 0
        local.set 2
        br 1 (;@1;)
      end
      local.get 1
      i32.const 8
      i32.add
      local.get 0
      call $fn_585
      drop
      local.get 1
      i32.load8_u offset=12
      local.set 2
    end
    local.get 1
    i32.const 16
    i32.add
    global.set 0
    local.get 2
    i32.const 1
    i32.and)
  ;; Function 786
  ;; Public source: SkSL::TProgramVisitor<SkSL::ProgramVisitorTypes>::visitProgramElement(SkSL::ProgramElement const&) | src/sksl/SkSLAnalysis.cpp | match: exact
  ;; Initial table slot: 2177, 2489
  (func $fn_786 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    local.get 1
    i32.load offset=8
    local.tee 3
    i32.const 6
    i32.le_u
    if  ;; label = @1
      i32.const 1
      local.get 3
      i32.shl
      i32.const 117
      i32.and
      if (result i32)  ;; label = @2
        i32.const 0
      else
        i32.const 16
        local.set 2
        local.get 0
        i32.const 12
        i32.const 16
        local.get 3
        i32.const 1
        i32.ne
        select
        local.get 1
        i32.add
        local.get 0
        i32.load
        i32.load offset=24
        call_indirect (type 3)
      end
      return
    end
    unreachable)
  ;; Function 787
  (func $fn_787 (type 31) (param i32 f32 f32)
    (local i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 3
    global.set 0
    local.get 1
    f32.const 0x1p+0 (;=1;)
    f32.eq
    local.get 2
    f32.const 0x1p+0 (;=1;)
    f32.eq
    i32.and
    i32.eqz
    if  ;; label = @1
      local.get 3
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x3f800000
      v128.store offset=28 align=4
      local.get 3
      i32.const 0
      i32.store offset=20
      local.get 3
      i64.const 0
      i64.store offset=12 align=4
      local.get 3
      local.get 2
      f32.store offset=24
      local.get 3
      local.get 1
      f32.store offset=8
      local.get 3
      i32.const 2
      i32.const 2
      i32.const 18
      local.get 2
      f32.const 0x0p+0 (;=0;)
      f32.eq
      select
      local.get 1
      f32.const 0x0p+0 (;=0;)
      f32.eq
      select
      i32.store offset=44
      local.get 0
      local.get 3
      i32.const 8
      i32.add
      local.get 0
      call $fn_406
    end
    local.get 3
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 788
  ;; Public source: png_malloc_base | third_party/externals/libpng/pngmem.c | match: exact
  ;; Direct call path from pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_788 (type 3) (param i32 i32) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=748
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      local.get 2
      call_indirect (type 3)
      return
    end
    local.get 1
    call $malloc)
  ;; Function 789
  ;; Public source: cf2_stack_popInt | third_party/externals/freetype/src/psaux/psaux.c | match: exact
  (func $fn_789 (type 1) (param i32) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=12
      local.tee 1
      local.get 0
      i32.load offset=8
      i32.eq
      if  ;; label = @2
        i32.const 0
        local.set 1
        local.get 0
        i32.load offset=4
        local.tee 0
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.load
        br_if 1 (;@1;)
        local.get 0
        i32.const 161
        i32.store
        i32.const 0
        return
      end
      local.get 1
      i32.const 4
      i32.sub
      i32.load
      i32.const 2
      i32.ne
      if  ;; label = @2
        i32.const 0
        local.set 1
        local.get 0
        i32.load offset=4
        local.tee 0
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.load
        br_if 1 (;@1;)
        local.get 0
        i32.const 160
        i32.store
        i32.const 0
        return
      end
      local.get 0
      local.get 1
      i32.const 8
      i32.sub
      local.tee 0
      i32.store offset=12
      local.get 0
      i32.load
      local.set 1
    end
    local.get 1)
  ;; Function 790
  ;; Public source: SkAutoPixmapStorage::~SkAutoPixmapStorage() | src/core/SkAutoPixmapStorage.cpp | match: exact
  (func $fn_790 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.load offset=28
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=28
    local.get 1
    if  ;; label = @1
      local.get 1
      call $free_if_nonzero_208
    end
    local.get 0
    i32.const 8
    i32.add
    call $fn_211
    drop)
  ;; Function 791
  ;; Public source: SkStrokeRec::SkStrokeRec(SkPaint const&, float) | src/core/SkStrokeRec.cpp | match: exact
  ;; Direct call path from pencil_path_make_stroked
  (func $via_path_make_stroked_791 (type 84) (param i32 i32 f32) (result i32)
    (local i32)
    local.get 1
    i32.load8_u offset=48
    local.set 3
    local.get 0
    local.get 2
    f32.store
    local.get 0
    block (result i32)  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 3
              i32.const 6
              i32.shr_u
              i32.const 1
              i32.sub
              br_table 1 (;@4;) 2 (;@3;) 3 (;@2;) 0 (;@5;)
            end
            local.get 0
            i32.const -1082130432
            i32.store offset=4
            local.get 0
            i32.load offset=12
            i32.const 2147483647
            i32.and
            br 3 (;@1;)
          end
          local.get 0
          local.get 1
          f32.load offset=40
          f32.store offset=4
          local.get 0
          i32.load offset=12
          i32.const 2147483647
          i32.and
          br 2 (;@1;)
        end
        local.get 1
        f32.load offset=40
        local.tee 2
        f32.const 0x0p+0 (;=0;)
        f32.eq
        if  ;; label = @3
          local.get 0
          i32.const -1082130432
          i32.store offset=4
          local.get 0
          i32.load offset=12
          i32.const 2147483647
          i32.and
          br 2 (;@1;)
        end
        local.get 0
        local.get 2
        f32.store offset=4
        local.get 0
        i32.load offset=12
        i32.const -2147483648
        i32.or
        br 1 (;@1;)
      end
      local.get 0
      i32.const -1082130432
      i32.store offset=4
      local.get 0
      i32.load offset=12
      i32.const 2147483647
      i32.and
    end
    local.tee 3
    i32.store offset=12
    local.get 0
    local.get 1
    f32.load offset=44
    f32.store offset=8
    local.get 0
    local.get 1
    i32.load offset=48
    i32.const 2
    i32.shr_u
    i32.const 3
    i32.and
    local.get 3
    i32.const -65536
    i32.and
    i32.or
    local.tee 3
    i32.store offset=12
    local.get 0
    local.get 1
    i32.load offset=48
    i32.const 12
    i32.shl
    i32.const 196608
    i32.and
    local.get 3
    i32.const -2147483645
    i32.and
    i32.or
    i32.store offset=12
    local.get 0)
  ;; Function 792
  ;; Public source: SkAAClip::isRect() const | src/core/SkAAClip.cpp | match: exact
  (func $fn_792 (type 1) (param i32) (result i32)
    (local i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=16
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=12
      local.get 0
      i32.load offset=12
      i32.const 1
      i32.sub
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=8
      local.get 0
      i32.load
      i32.sub
      local.set 3
      local.get 1
      local.get 1
      i32.load offset=16
      i32.add
      i32.const 20
      i32.add
      local.set 0
      loop  ;; label = @2
        local.get 0
        i32.load8_u offset=1
        local.tee 1
        i32.const 255
        i32.eq
        local.set 2
        local.get 1
        i32.const 255
        i32.ne
        br_if 1 (;@1;)
        local.get 0
        i32.load8_u
        local.set 1
        local.get 0
        i32.const 2
        i32.add
        local.set 0
        local.get 3
        local.get 1
        i32.sub
        local.tee 3
        i32.const 0
        i32.gt_s
        br_if 0 (;@2;)
      end
    end
    local.get 2)
  ;; Function 793
  ;; Public source: SkRRect::initializeRect(SkRect const&) | src/core/SkRRect.cpp | match: exact
  (func $fn_793 (type 3) (param i32 i32) (result i32)
    (local f32 f32 f32 f32 f32 f32)
    local.get 1
    f32.load
    local.tee 2
    local.get 2
    f32.sub
    local.get 1
    f32.load offset=4
    local.tee 3
    f32.mul
    local.get 1
    f32.load offset=8
    local.tee 4
    f32.mul
    local.get 1
    f32.load offset=12
    local.tee 5
    f32.mul
    local.tee 6
    local.get 6
    f32.ne
    if  ;; label = @1
      local.get 0
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store align=4
      local.get 0
      i32.const 0
      i32.store offset=48
      local.get 0
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=32 align=4
      local.get 0
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=16 align=4
      i32.const 0
      return
    end
    local.get 0
    local.get 5
    local.get 3
    local.get 3
    local.get 5
    f32.lt
    select
    local.tee 6
    f32.store offset=12
    local.get 0
    local.get 4
    local.get 2
    local.get 2
    local.get 4
    f32.lt
    select
    local.tee 7
    f32.store offset=8
    local.get 0
    local.get 5
    local.get 3
    local.get 3
    local.get 5
    f32.gt
    select
    local.tee 3
    f32.store offset=4
    local.get 0
    local.get 4
    local.get 2
    local.get 2
    local.get 4
    f32.gt
    select
    local.tee 2
    f32.store
    block (result i32)  ;; label = @1
      local.get 2
      local.get 7
      f32.lt
      if  ;; label = @2
        i32.const 1
        local.get 3
        local.get 6
        f32.lt
        br_if 1 (;@1;)
        drop
      end
      local.get 0
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=16 align=4
      local.get 0
      i32.const 0
      i32.store offset=48
      local.get 0
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=32 align=4
      i32.const 0
    end)
  ;; Function 794
  ;; Public source: std::__2::basic_streambuf<char, std::__2::char_traits<char>>::sbumpc[abi:nqn230103]() | match: exact
  (func $fn_794 (type 1) (param i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.load offset=12
    local.tee 1
    local.get 0
    i32.load offset=16
    i32.eq
    if  ;; label = @1
      local.get 0
      local.get 0
      i32.load
      i32.load offset=40
      call_indirect (type 1)
      return
    end
    local.get 1
    i32.load8_u
    local.get 0
    local.get 1
    i32.const 1
    i32.add
    i32.store offset=12)
  ;; Function 795
  ;; Direct call path from pencil_typeface_provider_register_font
  (func $via_typeface_provider_register_font_795 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.const 211
    i32.le_u
    if  ;; label = @1
      i32.const 898224
      i32.const 898416
      local.get 0
      call $via_typeface_provider_register_font_5986
      i32.load
      return
    end
    block  ;; label = @1
      local.get 0
      i32.const -4
      i32.lt_u
      if  ;; label = @2
        i32.const 898416
        i32.const 898608
        local.get 0
        local.get 0
        i32.const 210
        i32.div_u
        local.tee 4
        i32.const 210
        i32.mul
        local.tee 0
        i32.sub
        call $via_typeface_provider_register_font_5986
        local.tee 1
        i32.load
        local.get 0
        i32.add
        local.set 0
        local.get 1
        i32.const 898416
        i32.sub
        i32.const 2
        i32.shr_s
        local.set 5
        loop  ;; label = @3
          i32.const 5
          local.set 3
          local.get 6
          local.set 1
          block  ;; label = @4
            loop  ;; label = @5
              local.get 1
              local.set 6
              local.get 3
              i32.const 47
              i32.eq
              if  ;; label = @6
                i32.const 211
                local.set 3
                loop  ;; label = @7
                  local.get 0
                  local.get 3
                  i32.div_u
                  local.tee 1
                  local.get 3
                  i32.lt_u
                  br_if 6 (;@1;)
                  local.get 0
                  local.get 1
                  local.get 3
                  i32.mul
                  i32.eq
                  br_if 3 (;@4;)
                  local.get 0
                  local.get 3
                  i32.const 10
                  i32.add
                  local.tee 1
                  i32.div_u
                  local.tee 2
                  local.get 1
                  i32.lt_u
                  br_if 6 (;@1;)
                  local.get 0
                  local.get 1
                  local.get 2
                  i32.mul
                  i32.eq
                  br_if 3 (;@4;)
                  local.get 0
                  local.get 3
                  i32.const 12
                  i32.add
                  local.tee 1
                  i32.div_u
                  local.tee 2
                  local.get 1
                  i32.lt_u
                  br_if 6 (;@1;)
                  local.get 0
                  local.get 1
                  local.get 2
                  i32.mul
                  i32.eq
                  br_if 3 (;@4;)
                  local.get 0
                  local.get 3
                  i32.const 16
                  i32.add
                  local.tee 1
                  i32.div_u
                  local.tee 2
                  local.get 1
                  i32.lt_u
                  br_if 6 (;@1;)
                  local.get 0
                  local.get 1
                  local.get 2
                  i32.mul
                  i32.eq
                  br_if 3 (;@4;)
                  local.get 0
                  local.get 3
                  i32.const 18
                  i32.add
                  local.tee 1
                  i32.div_u
                  local.tee 2
                  local.get 1
                  i32.lt_u
                  br_if 6 (;@1;)
                  local.get 0
                  local.get 1
                  local.get 2
                  i32.mul
                  i32.eq
                  br_if 3 (;@4;)
                  local.get 0
                  local.get 3
                  i32.const 22
                  i32.add
                  local.tee 1
                  i32.div_u
                  local.tee 2
                  local.get 1
                  i32.lt_u
                  br_if 6 (;@1;)
                  local.get 0
                  local.get 1
                  local.get 2
                  i32.mul
                  i32.eq
                  br_if 3 (;@4;)
                  local.get 0
                  local.get 3
                  i32.const 28
                  i32.add
                  local.tee 1
                  i32.div_u
                  local.tee 2
                  local.get 1
                  i32.lt_u
                  br_if 6 (;@1;)
                  local.get 0
                  local.get 1
                  local.get 2
                  i32.mul
                  i32.eq
                  br_if 3 (;@4;)
                  local.get 0
                  local.get 3
                  i32.const 30
                  i32.add
                  local.tee 1
                  i32.div_u
                  local.tee 2
                  local.get 1
                  i32.lt_u
                  br_if 6 (;@1;)
                  local.get 0
                  local.get 1
                  local.get 2
                  i32.mul
                  i32.eq
                  br_if 3 (;@4;)
                  local.get 0
                  local.get 3
                  i32.const 36
                  i32.add
                  local.tee 1
                  i32.div_u
                  local.tee 2
                  local.get 1
                  i32.lt_u
                  br_if 6 (;@1;)
                  local.get 0
                  local.get 1
                  local.get 2
                  i32.mul
                  i32.eq
                  br_if 3 (;@4;)
                  local.get 0
                  local.get 3
                  i32.const 40
                  i32.add
                  local.tee 1
                  i32.div_u
                  local.tee 2
                  local.get 1
                  i32.lt_u
                  br_if 6 (;@1;)
                  local.get 0
                  local.get 1
                  local.get 2
                  i32.mul
                  i32.eq
                  br_if 3 (;@4;)
                  local.get 0
                  local.get 3
                  i32.const 42
                  i32.add
                  local.tee 1
                  i32.div_u
                  local.tee 2
                  local.get 1
                  i32.lt_u
                  br_if 6 (;@1;)
                  local.get 0
                  local.get 1
                  local.get 2
                  i32.mul
                  i32.eq
                  br_if 3 (;@4;)
                  local.get 0
                  local.get 3
                  i32.const 46
                  i32.add
                  local.tee 1
                  i32.div_u
                  local.tee 2
                  local.get 1
                  i32.lt_u
                  br_if 6 (;@1;)
                  local.get 0
                  local.get 1
                  local.get 2
                  i32.mul
                  i32.eq
                  br_if 3 (;@4;)
                  local.get 0
                  local.get 3
                  i32.const 52
                  i32.add
                  local.tee 1
                  i32.div_u
                  local.tee 2
                  local.get 1
                  i32.lt_u
                  br_if 6 (;@1;)
                  local.get 0
                  local.get 1
                  local.get 2
                  i32.mul
                  i32.eq
                  br_if 3 (;@4;)
                  local.get 0
                  local.get 3
                  i32.const 58
                  i32.add
                  local.tee 1
                  i32.div_u
                  local.tee 2
                  local.get 1
                  i32.lt_u
                  br_if 6 (;@1;)
                  local.get 0
                  local.get 1
                  local.get 2
                  i32.mul
                  i32.eq
                  br_if 3 (;@4;)
                  local.get 0
                  local.get 3
                  i32.const 60
                  i32.add
                  local.tee 1
                  i32.div_u
                  local.tee 2
                  local.get 1
                  i32.lt_u
                  br_if 6 (;@1;)
                  local.get 0
                  local.get 1
                  local.get 2
                  i32.mul
                  i32.eq
                  br_if 3 (;@4;)
                  local.get 0
                  local.get 3
                  i32.const 66
                  i32.add
                  local.tee 1
                  i32.div_u
                  local.tee 2
                  local.get 1
                  i32.lt_u
                  br_if 6 (;@1;)
                  local.get 0
                  local.get 1
                  local.get 2
                  i32.mul
                  i32.eq
                  br_if 3 (;@4;)
                  local.get 0
                  local.get 3
                  i32.const 70
                  i32.add
                  local.tee 1
                  i32.div_u
                  local.tee 2
                  local.get 1
                  i32.lt_u
                  br_if 6 (;@1;)
                  local.get 0
                  local.get 1
                  local.get 2
                  i32.mul
                  i32.eq
                  br_if 3 (;@4;)
                  local.get 0
                  local.get 3
                  i32.const 72
                  i32.add
                  local.tee 1
                  i32.div_u
                  local.tee 2
                  local.get 1
                  i32.lt_u
                  br_if 6 (;@1;)
                  local.get 0
                  local.get 1
                  local.get 2
                  i32.mul
                  i32.eq
                  br_if 3 (;@4;)
                  local.get 0
                  local.get 3
                  i32.const 78
                  i32.add
                  local.tee 1
                  i32.div_u
                  local.tee 2
                  local.get 1
                  i32.lt_u
                  br_if 6 (;@1;)
                  local.get 0
                  local.get 1
                  local.get 2
                  i32.mul
                  i32.eq
                  br_if 3 (;@4;)
                  local.get 0
                  local.get 3
                  i32.const 82
                  i32.add
                  local.tee 1
                  i32.div_u
                  local.tee 2
                  local.get 1
                  i32.lt_u
                  br_if 6 (;@1;)
                  local.get 0
                  local.get 1
                  local.get 2
                  i32.mul
                  i32.eq
                  br_if 3 (;@4;)
                  local.get 0
                  local.get 3
                  i32.const 88
                  i32.add
                  local.tee 1
                  i32.div_u
                  local.tee 2
                  local.get 1
                  i32.lt_u
                  br_if 6 (;@1;)
                  local.get 0
                  local.get 1
                  local.get 2
                  i32.mul
                  i32.eq
                  br_if 3 (;@4;)
                  local.get 0
                  local.get 3
                  i32.const 96
                  i32.add
                  local.tee 1
                  i32.div_u
                  local.tee 2
                  local.get 1
                  i32.lt_u
                  br_if 6 (;@1;)
                  local.get 0
                  local.get 1
                  local.get 2
                  i32.mul
                  i32.eq
                  br_if 3 (;@4;)
                  local.get 0
                  local.get 3
                  i32.const 100
                  i32.add
                  local.tee 1
                  i32.div_u
                  local.tee 2
                  local.get 1
                  i32.lt_u
                  br_if 6 (;@1;)
                  local.get 0
                  local.get 1
                  local.get 2
                  i32.mul
                  i32.eq
                  br_if 3 (;@4;)
                  local.get 0
                  local.get 3
                  i32.const 102
                  i32.add
                  local.tee 1
                  i32.div_u
                  local.tee 2
                  local.get 1
                  i32.lt_u
                  br_if 6 (;@1;)
                  local.get 0
                  local.get 1
                  local.get 2
                  i32.mul
                  i32.eq
                  br_if 3 (;@4;)
                  local.get 0
                  local.get 3
                  i32.const 106
                  i32.add
                  local.tee 1
                  i32.div_u
                  local.tee 2
                  local.get 1
                  i32.lt_u
                  br_if 6 (;@1;)
                  local.get 0
                  local.get 1
                  local.get 2
                  i32.mul
                  i32.eq
                  br_if 3 (;@4;)
                  local.get 0
                  local.get 3
                  i32.const 108
                  i32.add
                  local.tee 1
                  i32.div_u
                  local.tee 2
                  local.get 1
                  i32.lt_u
                  br_if 6 (;@1;)
                  local.get 0
                  local.get 1
                  local.get 2
                  i32.mul
                  i32.eq
                  br_if 3 (;@4;)
                  local.get 0
                  local.get 3
                  i32.const 112
                  i32.add
                  local.tee 1
                  i32.div_u
                  local.tee 2
                  local.get 1
                  i32.lt_u
                  br_if 6 (;@1;)
                  local.get 0
                  local.get 1
                  local.get 2
                  i32.mul
                  i32.eq
                  br_if 3 (;@4;)
                  local.get 0
                  local.get 3
                  i32.const 120
                  i32.add
                  local.tee 1
                  i32.div_u
                  local.tee 2
                  local.get 1
                  i32.lt_u
                  br_if 6 (;@1;)
                  local.get 0
                  local.get 1
                  local.get 2
                  i32.mul
                  i32.eq
                  br_if 3 (;@4;)
                  local.get 0
                  local.get 3
                  i32.const 126
                  i32.add
                  local.tee 1
                  i32.div_u
                  local.tee 2
                  local.get 1
                  i32.lt_u
                  br_if 6 (;@1;)
                  local.get 0
                  local.get 1
                  local.get 2
                  i32.mul
                  i32.eq
                  br_if 3 (;@4;)
                  local.get 0
                  local.get 3
                  i32.const 130
                  i32.add
                  local.tee 1
                  i32.div_u
                  local.tee 2
                  local.get 1
                  i32.lt_u
                  br_if 6 (;@1;)
                  local.get 0
                  local.get 1
                  local.get 2
                  i32.mul
                  i32.eq
                  br_if 3 (;@4;)
                  local.get 0
                  local.get 3
                  i32.const 136
                  i32.add
                  local.tee 1
                  i32.div_u
                  local.tee 2
                  local.get 1
                  i32.lt_u
                  br_if 6 (;@1;)
                  local.get 0
                  local.get 1
                  local.get 2
                  i32.mul
                  i32.eq
                  br_if 3 (;@4;)
                  local.get 0
                  local.get 3
                  i32.const 138
                  i32.add
                  local.tee 1
                  i32.div_u
                  local.tee 2
                  local.get 1
                  i32.lt_u
                  br_if 6 (;@1;)
                  local.get 0
                  local.get 1
                  local.get 2
                  i32.mul
                  i32.eq
                  br_if 3 (;@4;)
                  local.get 0
                  local.get 3
                  i32.const 142
                  i32.add
                  local.tee 1
                  i32.div_u
                  local.tee 2
                  local.get 1
                  i32.lt_u
                  br_if 6 (;@1;)
                  local.get 0
                  local.get 1
                  local.get 2
                  i32.mul
                  i32.eq
                  br_if 3 (;@4;)
                  local.get 0
                  local.get 3
                  i32.const 148
                  i32.add
                  local.tee 1
                  i32.div_u
                  local.tee 2
                  local.get 1
                  i32.lt_u
                  br_if 6 (;@1;)
                  local.get 0
                  local.get 1
                  local.get 2
                  i32.mul
                  i32.eq
                  br_if 3 (;@4;)
                  local.get 0
                  local.get 3
                  i32.const 150
                  i32.add
                  local.tee 1
                  i32.div_u
                  local.tee 2
                  local.get 1
                  i32.lt_u
                  br_if 6 (;@1;)
                  local.get 0
                  local.get 1
                  local.get 2
                  i32.mul
                  i32.eq
                  br_if 3 (;@4;)
                  local.get 0
                  local.get 3
                  i32.const 156
                  i32.add
                  local.tee 1
                  i32.div_u
                  local.tee 2
                  local.get 1
                  i32.lt_u
                  br_if 6 (;@1;)
                  local.get 0
                  local.get 1
                  local.get 2
                  i32.mul
                  i32.eq
                  br_if 3 (;@4;)
                  local.get 0
                  local.get 3
                  i32.const 162
                  i32.add
                  local.tee 1
                  i32.div_u
                  local.tee 2
                  local.get 1
                  i32.lt_u
                  br_if 6 (;@1;)
                  local.get 0
                  local.get 1
                  local.get 2
                  i32.mul
                  i32.eq
                  br_if 3 (;@4;)
                  local.get 0
                  local.get 3
                  i32.const 166
                  i32.add
                  local.tee 1
                  i32.div_u
                  local.tee 2
                  local.get 1
                  i32.lt_u
                  br_if 6 (;@1;)
                  local.get 0
                  local.get 1
                  local.get 2
                  i32.mul
                  i32.eq
                  br_if 3 (;@4;)
                  local.get 0
                  local.get 3
                  i32.const 168
                  i32.add
                  local.tee 1
                  i32.div_u
                  local.tee 2
                  local.get 1
                  i32.lt_u
                  br_if 6 (;@1;)
                  local.get 0
                  local.get 1
                  local.get 2
                  i32.mul
                  i32.eq
                  br_if 3 (;@4;)
                  local.get 0
                  local.get 3
                  i32.const 172
                  i32.add
                  local.tee 1
                  i32.div_u
                  local.tee 2
                  local.get 1
                  i32.lt_u
                  br_if 6 (;@1;)
                  local.get 0
                  local.get 1
                  local.get 2
                  i32.mul
                  i32.eq
                  br_if 3 (;@4;)
                  local.get 0
                  local.get 3
                  i32.const 178
                  i32.add
                  local.tee 1
                  i32.div_u
                  local.tee 2
                  local.get 1
                  i32.lt_u
                  br_if 6 (;@1;)
                  local.get 0
                  local.get 1
                  local.get 2
                  i32.mul
                  i32.eq
                  br_if 3 (;@4;)
                  local.get 0
                  local.get 3
                  i32.const 180
                  i32.add
                  local.tee 1
                  i32.div_u
                  local.tee 2
                  local.get 1
                  i32.lt_u
                  br_if 6 (;@1;)
                  local.get 0
                  local.get 1
                  local.get 2
                  i32.mul
                  i32.eq
                  br_if 3 (;@4;)
                  local.get 0
                  local.get 3
                  i32.const 186
                  i32.add
                  local.tee 1
                  i32.div_u
                  local.tee 2
                  local.get 1
                  i32.lt_u
                  br_if 6 (;@1;)
                  local.get 0
                  local.get 1
                  local.get 2
                  i32.mul
                  i32.eq
                  br_if 3 (;@4;)
                  local.get 0
                  local.get 3
                  i32.const 190
                  i32.add
                  local.tee 1
                  i32.div_u
                  local.tee 2
                  local.get 1
                  i32.lt_u
                  br_if 6 (;@1;)
                  local.get 0
                  local.get 1
                  local.get 2
                  i32.mul
                  i32.eq
                  br_if 3 (;@4;)
                  local.get 0
                  local.get 3
                  i32.const 192
                  i32.add
                  local.tee 1
                  i32.div_u
                  local.tee 2
                  local.get 1
                  i32.lt_u
                  br_if 6 (;@1;)
                  local.get 0
                  local.get 1
                  local.get 2
                  i32.mul
                  i32.eq
                  br_if 3 (;@4;)
                  local.get 0
                  local.get 3
                  i32.const 196
                  i32.add
                  local.tee 1
                  i32.div_u
                  local.tee 2
                  local.get 1
                  i32.lt_u
                  br_if 6 (;@1;)
                  local.get 0
                  local.get 1
                  local.get 2
                  i32.mul
                  i32.eq
                  br_if 3 (;@4;)
                  local.get 0
                  local.get 3
                  i32.const 198
                  i32.add
                  local.tee 1
                  i32.div_u
                  local.tee 2
                  local.get 1
                  i32.lt_u
                  br_if 6 (;@1;)
                  local.get 0
                  local.get 1
                  local.get 2
                  i32.mul
                  i32.eq
                  br_if 3 (;@4;)
                  local.get 0
                  local.get 3
                  i32.const 208
                  i32.add
                  local.tee 1
                  i32.div_u
                  local.tee 2
                  local.get 1
                  i32.lt_u
                  br_if 6 (;@1;)
                  local.get 3
                  i32.const 210
                  i32.add
                  local.set 3
                  local.get 0
                  local.get 1
                  local.get 2
                  i32.mul
                  i32.ne
                  br_if 0 (;@7;)
                end
                br 2 (;@4;)
              end
              local.get 6
              local.get 0
              local.get 0
              local.get 3
              i32.const 2
              i32.shl
              i32.load offset=898224
              local.tee 2
              i32.div_u
              local.tee 7
              local.get 2
              i32.ge_u
              select
              local.set 1
              local.get 2
              local.get 7
              i32.mul
              local.set 8
              local.get 2
              local.get 7
              i32.gt_u
              local.tee 2
              i32.eqz
              if  ;; label = @6
                local.get 3
                i32.const 1
                i32.add
                local.set 3
                local.get 0
                local.get 8
                i32.ne
                br_if 1 (;@5;)
              end
            end
            local.get 2
            i32.eqz
            local.get 0
            local.get 8
            i32.eq
            i32.and
            br_if 0 (;@4;)
            local.get 1
            return
          end
          i32.const 0
          local.get 5
          i32.const 1
          i32.add
          local.tee 0
          local.get 0
          i32.const 48
          i32.eq
          local.tee 0
          select
          local.tee 5
          i32.const 2
          i32.shl
          i32.load offset=898416
          local.get 0
          local.get 4
          i32.add
          local.tee 4
          i32.const 210
          i32.mul
          i32.add
          local.set 0
          br 0 (;@3;)
        end
        unreachable
      end
      call $fn_225
      unreachable
    end
    local.get 0)
  ;; Function 796
  ;; Public source: snprintf | match: exact
  ;; Direct call path from pencil_path_to_svg
  (func $via_path_to_svg_796 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    local.get 3
    i32.store offset=12
    local.get 0
    local.get 1
    local.get 2
    local.get 3
    call $fn_1256
    local.get 4
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 797
  ;; Direct call path from pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_797 (type 52) (param f32) (result f32)
    (local i32 i32 f64 f64)
    local.get 0
    i32.reinterpret_f32
    local.tee 1
    i32.const 1065353216
    i32.eq
    if  ;; label = @1
      f32.const 0x0p+0 (;=0;)
      return
    end
    block  ;; label = @1
      local.get 1
      i32.const 2139095040
      i32.sub
      i32.const -2130706433
      i32.le_u
      if  ;; label = @2
        local.get 1
        i32.const 1
        i32.shl
        local.tee 2
        i32.eqz
        if  ;; label = @3
          global.get 0
          i32.const 16
          i32.sub
          local.tee 1
          f32.const -0x1p+0 (;=-1;)
          f32.store offset=12
          local.get 1
          f32.load offset=12
          f32.const 0x0p+0 (;=0;)
          f32.div
          return
        end
        local.get 1
        i32.const 2139095040
        i32.eq
        br_if 1 (;@1;)
        local.get 2
        i32.const -16777216
        i32.lt_u
        local.get 1
        i32.const 0
        i32.ge_s
        i32.and
        i32.eqz
        if  ;; label = @3
          local.get 0
          local.get 0
          f32.sub
          local.tee 0
          local.get 0
          f32.div
          return
        end
        local.get 0
        f32.const 0x1p+23 (;=8.38861e+06;)
        f32.mul
        i32.reinterpret_f32
        i32.const 192937984
        i32.sub
        local.set 1
      end
      i32.const 884192
      f64.load
      local.get 1
      local.get 1
      i32.const 1060306944
      i32.sub
      local.tee 1
      i32.const -8388608
      i32.and
      i32.sub
      f32.reinterpret_i32
      f64.promote_f32
      local.get 1
      i32.const 15
      i32.shr_u
      i32.const 240
      i32.and
      local.tee 2
      f64.load offset=883936
      f64.mul
      f64.const -0x1p+0 (;=-1;)
      f64.add
      local.tee 3
      local.get 3
      f64.mul
      local.tee 4
      f64.mul
      i32.const 884200
      f64.load
      local.get 3
      f64.mul
      i32.const 884208
      f64.load
      f64.add
      f64.add
      local.get 4
      f64.mul
      i32.const 884216
      f64.load
      local.get 3
      f64.mul
      local.get 2
      f64.load offset=883944
      local.get 1
      i32.const 23
      i32.shr_s
      f64.convert_i32_s
      f64.add
      f64.add
      f64.add
      f32.demote_f64
      local.set 0
    end
    local.get 0)
  ;; Function 798
  ;; Public source: rewind(GrTriangulator::EdgeList*, GrTriangulator::Vertex**, GrTriangulator::Vertex*, GrTriangulator::Comparator const&) | src/gpu/ganesh/geometry/GrTriangulator.cpp | match: exact
  (func $fn_798 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 f32 f32 f32 f32)
    i32.const 1
    local.set 8
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load
      local.tee 9
      local.get 2
      i32.eq
      br_if 0 (;@1;)
      local.get 2
      f32.load offset=4
      local.set 10
      local.get 2
      f32.load
      local.set 11
      local.get 9
      f32.load offset=4
      local.set 12
      local.get 9
      f32.load
      local.set 13
      block  ;; label = @2
        local.get 3
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 11
          local.get 13
          f32.gt
          br_if 2 (;@1;)
          local.get 11
          local.get 13
          f32.ne
          br_if 1 (;@2;)
          local.get 10
          local.get 12
          f32.lt
          i32.eqz
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 10
        local.get 12
        f32.gt
        br_if 1 (;@1;)
        local.get 10
        local.get 12
        f32.ne
        br_if 0 (;@2;)
        local.get 11
        local.get 13
        f32.gt
        br_if 1 (;@1;)
      end
      loop  ;; label = @2
        local.get 9
        i32.load offset=8
        local.tee 9
        i32.load offset=24
        local.tee 4
        if  ;; label = @3
          loop  ;; label = @4
            local.get 4
            i32.load offset=20
            local.set 7
            block  ;; label = @5
              block  ;; label = @6
                local.get 4
                i32.load offset=16
                local.tee 5
                i32.eqz
                if  ;; label = @7
                  local.get 7
                  br_if 1 (;@6;)
                  local.get 0
                  i32.load
                  local.get 4
                  i32.eq
                  br_if 1 (;@6;)
                  i32.const 0
                  return
                end
                local.get 5
                local.get 7
                i32.store offset=20
                br 1 (;@5;)
              end
              local.get 0
              local.get 7
              i32.store
            end
            local.get 4
            i32.load offset=16
            local.set 5
            block  ;; label = @5
              local.get 7
              if  ;; label = @6
                local.get 7
                local.get 5
                i32.store offset=16
                br 1 (;@5;)
              end
              local.get 0
              local.get 5
              i32.store offset=4
            end
            local.get 4
            i64.const 0
            i64.store offset=16 align=4
            local.get 4
            i32.load offset=36
            local.tee 4
            br_if 0 (;@4;)
          end
        end
        local.get 9
        i32.load offset=16
        local.tee 7
        if  ;; label = @3
          local.get 9
          i32.load offset=32
          local.set 4
          loop  ;; label = @4
            local.get 4
            local.set 5
            i32.const 0
            local.set 8
            local.get 7
            local.tee 4
            i32.load offset=4
            local.tee 7
            i32.eqz
            br_if 3 (;@1;)
            local.get 4
            i32.load offset=8
            i32.eqz
            br_if 3 (;@1;)
            local.get 4
            i32.load offset=16
            br_if 3 (;@1;)
            local.get 4
            i32.load offset=20
            br_if 3 (;@1;)
            local.get 0
            i32.load
            local.tee 6
            local.get 4
            i32.eq
            br_if 3 (;@1;)
            block  ;; label = @5
              block  ;; label = @6
                local.get 5
                if  ;; label = @7
                  local.get 4
                  local.get 5
                  i32.load offset=20
                  local.tee 6
                  i32.store offset=20
                  local.get 4
                  local.get 5
                  i32.store offset=16
                  local.get 5
                  local.get 4
                  i32.store offset=20
                  local.get 6
                  i32.eqz
                  br_if 1 (;@6;)
                  local.get 6
                  local.get 4
                  i32.store offset=16
                  br 2 (;@5;)
                end
                local.get 4
                local.get 6
                i32.store offset=20
                local.get 4
                i32.const 0
                i32.store offset=16
                local.get 0
                local.get 4
                i32.store
                local.get 6
                i32.eqz
                br_if 0 (;@6;)
                local.get 6
                local.get 4
                i32.store offset=16
                br 1 (;@5;)
              end
              local.get 0
              local.get 4
              i32.store offset=4
            end
            local.get 7
            i32.load offset=32
            local.tee 5
            if  ;; label = @5
              local.get 5
              i32.load offset=4
              i32.eqz
              br_if 4 (;@1;)
              local.get 5
              i32.load offset=8
              i32.eqz
              br_if 4 (;@1;)
            end
            local.get 7
            i32.load offset=36
            local.tee 6
            if  ;; label = @5
              local.get 6
              i32.load offset=4
              i32.eqz
              br_if 4 (;@1;)
              local.get 6
              i32.load offset=8
              i32.eqz
              br_if 4 (;@1;)
            end
            local.get 2
            f32.load offset=4
            local.set 12
            local.get 2
            f32.load
            local.set 13
            local.get 7
            f32.load offset=4
            local.set 10
            local.get 7
            f32.load
            local.set 11
            block  ;; label = @5
              block  ;; label = @6
                local.get 3
                i32.const 1
                i32.eq
                if  ;; label = @7
                  local.get 11
                  local.get 13
                  f32.lt
                  br_if 1 (;@6;)
                  local.get 11
                  local.get 13
                  f32.ne
                  br_if 2 (;@5;)
                  local.get 10
                  local.get 12
                  f32.gt
                  br_if 1 (;@6;)
                  br 2 (;@5;)
                end
                local.get 10
                local.get 12
                f32.lt
                br_if 0 (;@6;)
                local.get 10
                local.get 12
                f32.ne
                br_if 1 (;@5;)
                local.get 11
                local.get 13
                f32.lt
                i32.eqz
                br_if 1 (;@5;)
              end
              block  ;; label = @6
                local.get 5
                if  ;; label = @7
                  block  ;; label = @8
                    local.get 5
                    i32.load offset=4
                    local.tee 8
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 11
                    local.get 8
                    f32.load
                    f32.ne
                    br_if 0 (;@8;)
                    local.get 10
                    local.get 8
                    f32.load offset=4
                    f32.eq
                    br_if 2 (;@6;)
                  end
                  block  ;; label = @8
                    local.get 5
                    i32.load offset=8
                    local.tee 8
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 11
                    local.get 8
                    f32.load
                    f32.ne
                    br_if 0 (;@8;)
                    local.get 10
                    local.get 8
                    f32.load offset=4
                    f32.eq
                    br_if 2 (;@6;)
                  end
                  local.get 5
                  f64.load offset=88
                  local.get 5
                  f64.load offset=72
                  local.get 11
                  f64.promote_f32
                  f64.mul
                  local.get 5
                  f64.load offset=80
                  local.get 10
                  f64.promote_f32
                  f64.mul
                  f64.add
                  f64.add
                  f64.const 0x0p+0 (;=0;)
                  f64.gt
                  i32.eqz
                  br_if 1 (;@6;)
                end
                local.get 6
                i32.eqz
                br_if 1 (;@5;)
                block  ;; label = @7
                  local.get 6
                  i32.load offset=4
                  local.tee 5
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 11
                  local.get 5
                  f32.load
                  f32.ne
                  br_if 0 (;@7;)
                  local.get 10
                  local.get 5
                  f32.load offset=4
                  f32.eq
                  br_if 1 (;@6;)
                end
                block  ;; label = @7
                  local.get 6
                  i32.load offset=8
                  local.tee 5
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 11
                  local.get 5
                  f32.load
                  f32.ne
                  br_if 0 (;@7;)
                  local.get 10
                  local.get 5
                  f32.load offset=4
                  f32.eq
                  br_if 1 (;@6;)
                end
                local.get 6
                f64.load offset=88
                local.get 6
                f64.load offset=72
                local.get 11
                f64.promote_f32
                f64.mul
                local.get 6
                f64.load offset=80
                local.get 10
                f64.promote_f32
                f64.mul
                f64.add
                f64.add
                f64.const 0x0p+0 (;=0;)
                f64.lt
                br_if 1 (;@5;)
              end
              local.get 7
              local.set 2
            end
            local.get 4
            i32.load offset=28
            local.tee 7
            br_if 0 (;@4;)
          end
        end
        local.get 2
        local.get 9
        i32.ne
        br_if 0 (;@2;)
      end
      local.get 1
      local.get 9
      i32.store
      i32.const 1
      local.set 8
    end
    local.get 8)
  ;; Function 799
  ;; Public source: GrRenderTask::makeClosed(GrRecordingContext*) | src/gpu/ganesh/GrRenderTask.cpp | match: exact
  (func $fn_799 (type 2) (param i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load8_u offset=52
      i32.const 1
      i32.and
      i32.eqz
      if  ;; label = @2
        local.get 3
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=8 align=8
        block  ;; label = @3
          local.get 0
          local.get 1
          local.get 3
          i32.const 8
          i32.add
          local.get 0
          i32.load
          i32.load offset=32
          call_indirect (type 5)
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=28
          i32.const 0
          i32.le_s
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=24
          i32.load
          local.tee 2
          i32.load8_u offset=12
          i32.const 4
          i32.and
          if  ;; label = @4
            local.get 2
            local.get 2
            i32.load
            i32.load offset=20
            call_indirect (type 1)
            local.get 3
            local.get 3
            v128.load offset=8 align=8
            v128.store offset=24 align=8
            i32.const 8
            i32.add
            local.get 3
            i32.const 24
            i32.add
            call $fn_576
            local.get 0
            i32.load offset=28
            i32.const 0
            i32.le_s
            br_if 3 (;@1;)
          end
          local.get 0
          i32.load offset=24
          i32.load
          local.tee 2
          local.get 2
          i32.load
          i32.load offset=12
          call_indirect (type 1)
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          call $fn_595
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.const 1
          i32.store offset=8
        end
        local.get 0
        i32.load offset=96
        local.tee 2
        if  ;; label = @3
          local.get 3
          local.get 2
          i32.store offset=44
          local.get 0
          i32.const -64
          i32.sub
          local.get 3
          i32.const 44
          i32.add
          call $fn_403
          local.get 3
          i32.load offset=44
          local.get 3
          local.get 0
          i32.store offset=24
          i32.const 84
          i32.add
          local.get 3
          i32.const 24
          i32.add
          call $fn_403
          local.get 0
          i32.load offset=96
          local.get 1
          call $fn_799
          local.get 0
          i32.const 0
          i32.store offset=96
        end
        local.get 0
        local.get 0
        i32.load offset=52
        i32.const 1
        i32.or
        i32.store offset=52
      end
      local.get 3
      i32.const 48
      i32.add
      global.set 0
      return
    end
    unreachable)
