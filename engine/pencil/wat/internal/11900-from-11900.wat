  ;; Function 11900
  ;; Public source: virtual thunk to GrGLTexture::onRelease() | src/gpu/ganesh/gl/GrGLTexture.cpp | match: exact
  ;; Initial table slot: 8721
  (func $fn_11900 (type 0) (param i32)
    (local i32 i32)
    local.get 0
    local.get 0
    i32.load
    i32.const 28
    i32.sub
    i32.load
    i32.add
    local.tee 0
    i32.load offset=20
    if  ;; label = @1
      local.get 0
      i32.const 20
      i32.add
      local.set 1
      local.get 0
      i32.load8_u offset=28
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 0
        local.get 0
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        i32.load offset=112
        i32.load offset=72
        i32.load offset=4
        local.tee 2
        i32.const 872
        i32.add
        i32.const 1
        local.get 1
        local.get 2
        i32.load offset=868
        call_indirect (type 4)
      end
      local.get 1
      i32.const 0
      i32.store
    end
    local.get 0
    local.get 0
    i32.load
    i32.const 12
    i32.sub
    i32.load
    i32.add
    call $fn_941)
  ;; Function 11901
  ;; Public source: portable::lowp::load_a8(SkRasterPipelineStage*, unsigned long, unsigned long, unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 749
  (func $fn_11901 (type 14) (param i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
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
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 0
    i32.load offset=8
    call_indirect (type 14))
  ;; Function 11902
  ;; Public source: GrGLBackendRenderTargetData::copyTo(SkAnySubclass<GrBackendRenderTargetData, 176ul>&) const | src/gpu/ganesh/gl/GrGLBackendSurface.cpp | match: exact
  ;; Initial table slot: 8701
  (func $fn_11902 (type 2) (param i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    i32.const 8
    i32.add
    local.get 0
    i32.load offset=12
    i32.store
    local.get 2
    local.get 0
    i64.load offset=4 align=4
    i64.store
    local.get 1
    i32.const 1849560
    i32.store
    local.get 1
    local.get 2
    i64.load
    i64.store offset=4 align=4
    local.get 1
    local.get 2
    i32.load offset=8
    i32.store offset=12
    local.get 1
    i32.const 1
    i32.store8 offset=176)
  ;; Function 11903
  ;; Public source: GrGLBackendRenderTargetData::getBackendFormat() const | src/gpu/ganesh/gl/GrGLBackendSurface.cpp | match: exact
  ;; Initial table slot: 8699
  (func $fn_11903 (type 2) (param i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    local.get 1
    i32.load offset=8
    local.tee 1
    i32.store offset=12
    local.get 2
    i32.const 1849508
    i32.store offset=8
    local.get 0
    i32.const 1
    i32.store8 offset=96
    local.get 0
    i64.const 0
    i64.store offset=88
    local.get 0
    i32.const 1
    i32.store8 offset=80
    local.get 0
    local.get 1
    i32.store offset=4
    local.get 0
    i32.const 1849508
    i32.store
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 11904
  ;; Public source: GrGLBackendFormatData::copyTo(SkAnySubclass<GrBackendFormatData, 80ul>&) const | src/gpu/ganesh/gl/GrGLBackendSurface.cpp | match: exact
  ;; Initial table slot: 8695
  (func $fn_11904 (type 2) (param i32 i32)
    local.get 0
    i32.load offset=4
    local.set 0
    local.get 1
    i32.const 1
    i32.store8 offset=80
    local.get 1
    local.get 0
    i32.store offset=4
    local.get 1
    i32.const 1849508
    i32.store)
  ;; Function 11905
  ;; Public source: GrMockBackendFormatData::toString() const | src/gpu/ganesh/mock/GrMockBackendSurface.cpp | match: exact
  ;; Initial table slot: 8694
  (func $fn_11905 (type 2) (param i32 i32)
    local.get 0
    i32.const 0
    i32.store8
    local.get 0
    i32.const 0
    i32.store8 offset=11)
  ;; Function 11906
  ;; Public source: GrGLBackendFormatData::desc() const | src/gpu/ganesh/gl/GrGLBackendSurface.cpp | match: exact
  ;; Initial table slot: 8693
  (func $fn_11906 (type 2) (param i32 i32)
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
                                            local.get 1
                                            i32.load offset=4
                                            call $fn_1153
                                            i32.const 1
                                            i32.sub
                                            br_table 16 (;@4;) 0 (;@20;) 1 (;@19;) 18 (;@2;) 18 (;@2;) 16 (;@4;) 2 (;@18;) 3 (;@17;) 4 (;@16;) 19 (;@1;) 19 (;@1;) 5 (;@15;) 6 (;@14;) 7 (;@13;) 8 (;@12;) 15 (;@5;) 15 (;@5;) 15 (;@5;) 15 (;@5;) 9 (;@11;) 10 (;@10;) 11 (;@9;) 12 (;@8;) 13 (;@7;) 15 (;@5;) 15 (;@5;) 14 (;@6;) 15 (;@5;)
                                          end
                                          local.get 0
                                          i32.const 8
                                          i32.store
                                          br 16 (;@3;)
                                        end
                                        local.get 0
                                        i64.const 0
                                        i64.store offset=16 align=4
                                        local.get 0
                                        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000008
                                        v128.store align=4
                                        return
                                      end
                                      local.get 0
                                      i64.const 0
                                      i64.store offset=16 align=4
                                      local.get 0
                                      v128.const i32x4 0x00000005 0x00000006 0x00000005 0x00000000
                                      v128.store align=4
                                      return
                                    end
                                    local.get 0
                                    i64.const 8589934592
                                    i64.store offset=16 align=4
                                    local.get 0
                                    v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
                                    v128.store align=4
                                    return
                                  end
                                  local.get 0
                                  i32.const 16
                                  i32.store
                                  local.get 0
                                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                                  v128.store offset=4 align=4
                                  local.get 0
                                  i32.const 2
                                  i32.store offset=20
                                  return
                                end
                                local.get 0
                                i64.const 34359738376
                                i64.store align=4
                                local.get 0
                                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                                v128.store offset=8 align=4
                                return
                              end
                              local.get 0
                              i64.const 0
                              i64.store offset=16 align=4
                              local.get 0
                              v128.const i32x4 0x0000000a 0x0000000a 0x0000000a 0x00000002
                              v128.store align=4
                              return
                            end
                            local.get 0
                            i64.const 0
                            i64.store offset=16 align=4
                            local.get 0
                            v128.const i32x4 0x00000004 0x00000004 0x00000004 0x00000004
                            v128.store align=4
                            return
                          end
                          local.get 0
                          i64.const 4294967296
                          i64.store offset=16 align=4
                          local.get 0
                          v128.const i32x4 0x00000008 0x00000008 0x00000008 0x00000008
                          v128.store align=4
                          return
                        end
                        local.get 0
                        i32.const 16
                        i32.store
                        br 7 (;@3;)
                      end
                      local.get 0
                      i64.const 68719476752
                      i64.store align=4
                      local.get 0
                      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                      v128.store offset=8 align=4
                      return
                    end
                    local.get 0
                    i64.const 0
                    i64.store offset=16 align=4
                    local.get 0
                    v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
                    v128.store align=4
                    return
                  end
                  local.get 0
                  i64.const 8589934592
                  i64.store offset=16 align=4
                  local.get 0
                  v128.const i32x4 0x00000010 0x00000010 0x00000000 0x00000000
                  v128.store align=4
                  return
                end
                local.get 0
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store align=4
                local.get 0
                i64.const 8589934608
                i64.store offset=16 align=4
                return
              end
              local.get 0
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store align=4
              local.get 0
              i64.const 0
              i64.store offset=16 align=4
              return
            end
            local.get 0
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store align=4
            local.get 0
            i64.const 0
            i64.store offset=16 align=4
            return
          end
          local.get 0
          i64.const 0
          i64.store offset=16 align=4
          local.get 0
          v128.const i32x4 0x00000008 0x00000008 0x00000008 0x00000008
          v128.store align=4
          return
        end
        local.get 0
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=4 align=4
        local.get 0
        i32.const 0
        i32.store offset=20
        return
      end
      local.get 0
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store align=4
      local.get 0
      i64.const 8
      i64.store offset=16 align=4
      return
    end
    local.get 0
    i64.const 0
    i64.store offset=16 align=4
    local.get 0
    v128.const i32x4 0x00000008 0x00000008 0x00000008 0x00000000
    v128.store align=4)
  ;; Function 11907
  ;; Public source: GrGLBackendFormatData::channelMask() const | src/gpu/ganesh/gl/GrGLBackendSurface.cpp | match: exact
  ;; Initial table slot: 8692
  (func $fn_11907 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=4
    call $fn_1153
    i32.const 2
    i32.shl
    i32.const 875148
    i32.add
    i32.load)
  ;; Function 11908
  ;; Public source: GrGLBackendFormatData::equal(GrBackendFormatData const*) const | src/gpu/ganesh/gl/GrGLBackendSurface.cpp | match: exact
  ;; Initial table slot: 8691
  (func $fn_11908 (type 3) (param i32 i32) (result i32)
    local.get 1
    i32.eqz
    if  ;; label = @1
      i32.const 0
      return
    end
    local.get 0
    i32.load offset=4
    local.get 1
    i32.load offset=4
    i32.eq)
  ;; Function 11909
  ;; Public source: portable::lowp::seed_shader(SkRasterPipelineStage*, unsigned long, unsigned long, unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 748
  (func $fn_11909 (type 14) (param i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 1
    i32x4.splat
    f32x4.convert_i32x4_s
    local.get 10
    i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
    local.tee 3
    v128.const i32x4 0x3f000000 0x3fc00000 0x40200000 0x40600000
    f32x4.add
    local.get 3
    v128.const i32x4 0x40900000 0x40b00000 0x40d00000 0x40f00000
    f32x4.add
    local.get 2
    i32x4.splat
    f32x4.convert_i32x4_s
    v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
    f32x4.add
    local.get 10
    i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
    local.tee 3
    local.get 3
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 0
    i32.load offset=8
    call_indirect (type 14))
  ;; Function 11910
  ;; Public source: GrGLBackendFormatData::stencilBits() const | src/gpu/ganesh/gl/GrGLBackendSurface.cpp | match: exact
  ;; Initial table slot: 8690
  (func $fn_11910 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=4
    call $fn_1153
    i32.const 2
    i32.shl
    i32.const 875036
    i32.add
    i32.load)
  ;; Function 11911
  ;; Public source: GrGLBackendFormatData::bytesPerBlock() const | src/gpu/ganesh/gl/GrGLBackendSurface.cpp | match: exact
  ;; Initial table slot: 8689
  (func $fn_11911 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=4
    call $fn_1153
    i32.const 2
    i32.shl
    i32.const 874924
    i32.add
    i32.load)
  ;; Function 11912
  ;; Public source: GrGLBackendFormatData::compressionType() const | src/gpu/ganesh/gl/GrGLBackendSurface.cpp | match: exact
  ;; Initial table slot: 8688
  (func $fn_11912 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=4
    call $fn_1153
    i32.const 16
    i32.sub
    local.tee 0
    i32.const 3
    i32.le_u
    if (result i32)  ;; label = @1
      local.get 0
      i32.const 2
      i32.shl
      i32.const 874908
      i32.add
      i32.load
    else
      i32.const 0
    end)
  ;; Function 11913
  ;; Initial table slot: 8679
  (func $fn_11913 (type 0) (param i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=20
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
    call $free)
  ;; Function 11914
  ;; Initial table slot: 8678
  (func $fn_11914 (type 1) (param i32) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=20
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
    local.get 0)
  ;; Function 11915
  ;; Initial table slot: 8682
  (func $fn_11915 (type 2) (param i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 1
    i32.load offset=12
    local.set 3
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.load offset=4
          local.tee 1
          i32.const 34036
          i32.le_s
          if  ;; label = @4
            local.get 1
            i32.eqz
            br_if 3 (;@1;)
            local.get 1
            i32.const 3553
            i32.ne
            br_if 1 (;@3;)
            i32.const 1
            local.set 1
            br 3 (;@1;)
          end
          local.get 1
          i32.const 34037
          i32.eq
          br_if 1 (;@2;)
          local.get 1
          i32.const 36197
          i32.ne
          br_if 0 (;@3;)
          i32.const 3
          local.set 1
          br 2 (;@1;)
        end
        unreachable
      end
      i32.const 2
      local.set 1
    end
    local.get 2
    local.get 3
    i32.store offset=12
    local.get 2
    i32.const 1849508
    i32.store offset=8
    local.get 0
    i32.const 1
    i32.store8 offset=96
    local.get 0
    local.get 1
    i32.store offset=92
    local.get 0
    i32.const 0
    i32.store offset=88
    local.get 0
    i32.const 1
    i32.store8 offset=80
    local.get 0
    local.get 3
    i32.store offset=4
    local.get 0
    i32.const 1849508
    i32.store
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 11916
  ;; Public source: portable::lowp::uniform_color_dst(SkRasterPipelineStage*, unsigned long, unsigned long, unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 747
  (func $fn_11916 (type 14) (param i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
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
    local.tee 1
    v128.load16_splat offset=16
    local.get 1
    v128.load16_splat offset=18
    local.get 1
    v128.load16_splat offset=20
    local.get 1
    v128.load16_splat offset=22
    local.get 0
    i32.load offset=8
    call_indirect (type 14))
  ;; Function 11917
  ;; Public source: GrGLBackendTextureData::isSameTexture(GrBackendTextureData const*) const | src/gpu/ganesh/gl/GrGLBackendSurface.cpp | match: exact
  ;; Initial table slot: 8681
  (func $fn_11917 (type 3) (param i32 i32) (result i32)
    local.get 1
    i32.eqz
    if  ;; label = @1
      i32.const 0
      return
    end
    local.get 0
    i32.load offset=8
    local.get 1
    i32.load offset=8
    i32.eq)
  ;; Function 11918
  ;; Initial table slot: 8680
  (func $fn_11918 (type 1) (param i32) (result i32)
    local.get 0
    i32.load8_u offset=16)
  ;; Function 11919
  ;; Initial table slot: 8683
  (func $fn_11919 (type 2) (param i32 i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=20
      local.tee 2
      i32.eqz
      if  ;; label = @2
        local.get 1
        i32.const 1849468
        i32.store
        local.get 1
        local.get 0
        v128.load offset=4 align=4
        v128.store offset=4 align=4
        local.get 1
        i32.const 0
        i32.store offset=20
        br 1 (;@1;)
      end
      local.get 2
      i32.const 1
      i32.atomic.rmw.add
      drop
      local.get 1
      i32.const 1849468
      i32.store
      local.get 2
      i32.const 1
      i32.atomic.rmw.add
      drop
      local.get 1
      local.get 0
      v128.load offset=4 align=4
      v128.store offset=4 align=4
      local.get 1
      local.get 2
      i32.store offset=20
      local.get 2
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 2
      call $free
    end
    local.get 1
    i32.const 1
    i32.store8 offset=176)
  ;; Function 11920
  ;; Initial table slot: 8677
  (func $fn_11920 (type 17) (param i32 i32 i32 i32 i32 i32 i32) (result i32)
    i32.const 0)
  ;; Function 11921
  ;; Initial table slot: 8676
  (func $fn_11921 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.const 1849444
    i32.store
    block  ;; label = @1
      local.get 0
      i32.load offset=132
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
    i32.load offset=128
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=128
    local.get 1
    if  ;; label = @1
      local.get 1
      call $fn_3700
      call $free
    end
    local.get 0
    i32.load offset=124
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=124
    local.get 1
    if  ;; label = @1
      local.get 1
      call $fn_3697
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=120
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
  ;; Function 11922
  ;; Public source: portable::lowp::uniform_color(SkRasterPipelineStage*, unsigned long, unsigned long, unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 746
  (func $fn_11922 (type 14) (param i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 0
    i32.load offset=4
    local.tee 1
    v128.load16_splat offset=16
    local.get 1
    v128.load16_splat offset=18
    local.get 1
    v128.load16_splat offset=20
    local.get 1
    v128.load16_splat offset=22
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 0
    i32.load offset=8
    call_indirect (type 14))
  ;; Function 11923
  ;; Initial table slot: 8675
  (func $fn_11923 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 1849444
    i32.store
    block  ;; label = @1
      local.get 0
      i32.load offset=132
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
    i32.load offset=128
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=128
    local.get 1
    if  ;; label = @1
      local.get 1
      call $fn_3700
      call $free
    end
    local.get 0
    i32.load offset=124
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=124
    local.get 1
    if  ;; label = @1
      local.get 1
      call $fn_3697
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=120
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
  ;; Function 11924
  ;; Initial table slot: 8674
  (func $fn_11924 (type 6) (param i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 2
            i32.load
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            i32.load offset=4
            i32.load offset=8
            local.tee 1
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            local.get 1
            i32.load
            i32.const 12
            i32.sub
            i32.load
            i32.add
            i32.load offset=8
            local.tee 1
            br_if 1 (;@3;)
          end
          local.get 3
          i32.const 0
          i32.store offset=12
          local.get 3
          i32.load offset=12
          local.set 1
          local.get 3
          i32.const 0
          i32.store offset=12
          local.get 0
          i32.const 1
          i32.store8 offset=8
          local.get 0
          i32.const 1
          i32.store offset=4
          local.get 0
          local.get 1
          i32.store
          local.get 3
          i32.load offset=12
          local.tee 2
          i32.eqz
          br_if 2 (;@1;)
          local.get 2
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.eq
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 1
        local.get 1
        i32.load
        i32.load offset=48
        call_indirect (type 1)
        local.tee 1
        if  ;; label = @3
          local.get 1
          local.get 1
          i32.load
          i32.const 12
          i32.sub
          i32.load
          i32.add
          i32.const 4
          i32.add
          i32.const 1
          i32.atomic.rmw.add
          drop
        end
        local.get 3
        local.get 1
        i32.store offset=8
        local.get 0
        local.get 3
        i32.const 8
        i32.add
        call $fn_2739
        local.get 3
        i32.load offset=8
        local.tee 0
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        local.get 0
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
        br_if 1 (;@1;)
      end
      local.get 2
      call $fn_241
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 11925
  ;; Initial table slot: 8673
  (func $fn_11925 (type 0) (param i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=4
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
  ;; Function 11926
  ;; Initial table slot: 8672
  (func $fn_11926 (type 0) (param i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=4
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
  ;; Function 11927
  ;; Initial table slot: 8671
  (func $fn_11927 (type 2) (param i32 i32)
    local.get 0
    i32.load offset=4
    local.set 0
    local.get 1
    i32.const 1849408
    i32.store
    local.get 0
    if  ;; label = @1
      local.get 0
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 1
    local.get 0
    i32.store offset=4)
  ;; Function 11928
  ;; Initial table slot: 8670
  (func $fn_11928 (type 1) (param i32) (result i32)
    (local i32)
    i32.const 8
    call $allocate_or_abort_207
    local.set 1
    local.get 0
    i32.load offset=4
    local.set 0
    local.get 1
    i32.const 1849408
    i32.store
    local.get 0
    if  ;; label = @1
      local.get 0
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 1
    local.get 0
    i32.store offset=4
    local.get 1)
  ;; Function 11929
  ;; Initial table slot: 8669
  (func $fn_11929 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.const 1849408
    i32.store
    block  ;; label = @1
      local.get 0
      i32.load offset=4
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
  ;; Function 11930
  ;; Initial table slot: 8668
  (func $fn_11930 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 1849408
    i32.store
    block  ;; label = @1
      local.get 0
      i32.load offset=4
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
  ;; Function 11931
  ;; Public source: portable::lowp::white_color(SkRasterPipelineStage*, unsigned long, unsigned long, unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 745
  (func $fn_11931 (type 14) (param i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 0
    i32.load offset=8
    call_indirect (type 14))
  ;; Function 11932
  ;; Initial table slot: 8667
  (func $fn_11932 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.const 1849388
    i32.store
    block  ;; label = @1
      local.get 0
      i32.load offset=8
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      local.tee 1
      i32.const 4
      i32.add
      i32.const -1
      i32.atomic.rmw.add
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
  ;; Function 11933
  ;; Initial table slot: 8666
  (func $fn_11933 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 1849388
    i32.store
    block  ;; label = @1
      local.get 0
      i32.load offset=8
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      local.tee 1
      i32.const 4
      i32.add
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0)
  ;; Function 11934
  ;; Public source: portable::lowp::black_color(SkRasterPipelineStage*, unsigned long, unsigned long, unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 744
  (func $fn_11934 (type 14) (param i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 0
    i32.load offset=8
    call_indirect (type 14))
  ;; Function 11935
  ;; Public source: portable::lowp::swap_rb_dst(SkRasterPipelineStage*, unsigned long, unsigned long, unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 743
  (func $fn_11935 (type 14) (param i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 6
    local.get 9
    local.get 8
    local.get 7
    local.get 10
    local.get 0
    i32.load offset=8
    call_indirect (type 14))
  ;; Function 11936
  ;; Public source: GrGpuResource::dumpMemoryStatistics(SkTraceMemoryDump*) const | src/gpu/ganesh/GrGpuResource.cpp | match: close
  ;; Initial table slot: 6835
  (func $fn_11936 (type 2) (param i32 i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load8_u offset=121
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 1
        local.get 1
        i32.load
        i32.load offset=20
        call_indirect (type 1)
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 2
      i32.const 12
      i32.add
      i32.const 70166
      call $fn_236
      local.tee 3
      local.get 0
      i32.load offset=124
      call $fn_1765
      local.get 0
      local.get 0
      i32.load
      i32.load offset=4
      call_indirect (type 1)
      local.set 5
      local.get 0
      i32.load offset=116
      local.tee 4
      i32.const -1
      i32.eq
      if  ;; label = @2
        local.get 0
        local.get 0
        local.get 0
        i32.load
        i32.load offset=36
        call_indirect (type 1)
        local.tee 4
        i32.store offset=116
      end
      local.get 0
      local.get 1
      local.get 3
      local.get 5
      local.get 4
      call $fn_3702
      local.get 3
      call $fn_209
      drop
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 11937
  ;; Public source: portable::lowp::swap_rb(SkRasterPipelineStage*, unsigned long, unsigned long, unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 742
  (func $fn_11937 (type 14) (param i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 5
    local.get 4
    local.get 3
    local.get 6
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 0
    i32.load offset=8
    call_indirect (type 14))
  ;; Function 11938
  ;; Public source: portable::lowp::set_rgb(SkRasterPipelineStage*, unsigned long, unsigned long, unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 741
  (func $fn_11938 (type 14) (param i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 0
    i32.load offset=4
    local.tee 1
    f32.load
    f32.const 0x1.fep+7 (;=255;)
    f32.mul
    f32.const 0x1p-1 (;=0.5;)
    f32.add
    i32.trunc_sat_f32_u
    i16x8.splat
    local.get 1
    f32.load offset=4
    f32.const 0x1.fep+7 (;=255;)
    f32.mul
    f32.const 0x1p-1 (;=0.5;)
    f32.add
    i32.trunc_sat_f32_u
    i16x8.splat
    local.get 1
    f32.load offset=8
    f32.const 0x1.fep+7 (;=255;)
    f32.mul
    f32.const 0x1p-1 (;=0.5;)
    f32.add
    i32.trunc_sat_f32_u
    i16x8.splat
    local.get 6
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 0
    i32.load offset=8
    call_indirect (type 14))
  ;; Function 11939
  ;; Public source: portable::lowp::force_opaque_dst(SkRasterPipelineStage*, unsigned long, unsigned long, unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 740
  (func $fn_11939 (type 14) (param i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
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
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    local.get 0
    i32.load offset=8
    call_indirect (type 14))
  ;; Function 11940
  ;; Initial table slot: 8661
  (func $fn_11940 (type 3) (param i32 i32) (result i32)
    local.get 0
    i32.load
    i32.load offset=16
    local.get 1
    i32.load
    i32.load offset=16
    i32.lt_u)
  ;; Function 11941
  ;; Public source: portable::lowp::force_opaque(SkRasterPipelineStage*, unsigned long, unsigned long, unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 739
  (func $fn_11941 (type 14) (param i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 0
    i32.load offset=8
    call_indirect (type 14))
  ;; Function 11942
  ;; Public source: std::__2::__function::__func<GrProxyProvider::createMippedProxyFromBitmap(GrMippedBitmap const&, skgpu::Budgeted)::$_0, std::__2::allocator<GrProxyProvider::createMippedProxyFromBitmap(GrMippedBitmap const&, skgpu::Budgeted)::$_0>, GrSurfaceProxy::LazyCallbackResult (GrResourceProvider*, GrSurfaceProxy::LazySurfaceDesc const&)>::operator()(GrResourceProvider*&&, GrSurfaceProxy::LazySurfaceDesc const&) | src/gpu/ganesh/GrProxyProvider.cpp | match: likely
  ;; Initial table slot: 8660
  (func $fn_11942 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i64 i64)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 4
    global.set 0
    local.get 2
    i32.load
    local.set 10
    i32.const -1
    i32.const -1
    local.get 1
    i32.load offset=36
    i32.load offset=48
    local.tee 7
    i32.const 1
    i32.add
    local.tee 2
    i64.extend_i32_u
    i64.const 12
    i64.mul
    local.tee 12
    i32.wrap_i64
    local.tee 5
    i32.const 4
    i32.add
    local.tee 6
    local.get 5
    local.get 6
    i32.gt_u
    select
    local.get 12
    i64.const 32
    i64.shr_u
    i32.wrap_i64
    select
    call $allocate_or_abort_207
    local.tee 5
    local.get 2
    i32.store
    local.get 5
    i32.const 4
    i32.add
    local.set 8
    block  ;; label = @1
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 7
      i32.const 12
      i32.mul
      local.tee 2
      local.get 2
      i32.const 12
      i32.rem_u
      i32.sub
      i32.const 12
      i32.add
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 8
      i32.const 0
      local.get 2
      memory.fill
    end
    local.get 1
    i32.load offset=20
    local.tee 2
    i32.const 30
    i32.lt_u
    if  ;; label = @1
      local.get 5
      local.get 1
      i32.load offset=8
      i32.store offset=4
      local.get 5
      local.get 1
      i32.load offset=12
      i32.store offset=8
      local.get 2
      i32.const 2
      i32.shl
      i32.const 874668
      i32.add
      i32.load
      local.set 11
      local.get 7
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        local.get 4
        i32.const 48
        i32.add
        local.set 6
        i32.const 1
        local.set 2
        loop  ;; label = @3
          local.get 4
          i64.const 0
          i64.store offset=40
          local.get 6
          i64.const 0
          i64.store offset=4 align=4
          local.get 6
          i32.const 0
          i32.store
          local.get 6
          i64.const 0
          i64.store offset=12 align=4
          local.get 1
          i32.load offset=36
          local.get 2
          i32.const 1
          i32.sub
          local.get 4
          i32.const 40
          i32.add
          call $fn_1201
          drop
          local.get 8
          local.get 2
          i32.const 12
          i32.mul
          i32.add
          local.tee 9
          local.get 4
          i32.load offset=40
          i32.store
          local.get 9
          local.get 4
          i32.load offset=44
          i32.store offset=4
          local.get 6
          call $fn_211
          drop
          local.get 2
          local.get 7
          i32.eq
          local.get 2
          i32.const 1
          i32.add
          local.set 2
          i32.eqz
          br_if 0 (;@3;)
        end
      end
      local.get 4
      local.get 3
      i64.load align=4
      local.tee 12
      i64.store offset=40
      local.get 3
      i32.load8_u offset=29
      local.set 1
      local.get 3
      i32.load offset=24
      local.set 2
      local.get 3
      i32.load offset=20
      local.set 6
      local.get 4
      local.get 3
      i64.load offset=32 align=4
      local.tee 13
      i64.store offset=24
      local.get 4
      local.get 12
      i64.store offset=16
      local.get 4
      local.get 13
      i64.store offset=8
      local.get 4
      i32.const 36
      i32.add
      local.tee 3
      local.get 10
      local.get 4
      i32.const 16
      i32.add
      local.get 6
      local.get 2
      local.get 11
      i32.const 0
      i32.const 1
      local.get 1
      i32.const 1
      i32.const 0
      local.get 8
      local.get 4
      i32.const 8
      i32.add
      call $fn_3861
      local.get 0
      local.get 3
      call $fn_2739
      block  ;; label = @2
        local.get 4
        i32.load offset=36
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        local.get 0
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        local.tee 0
        i32.const 4
        i32.add
        i32.const -1
        i32.atomic.rmw.add
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        call $fn_241
      end
      local.get 5
      i32.load
      local.tee 0
      if  ;; label = @2
        local.get 5
        i32.const 4
        i32.sub
        local.set 1
        local.get 0
        i32.const 12
        i32.mul
        i32.const 4
        i32.add
        local.set 2
        loop  ;; label = @3
          block  ;; label = @4
            local.get 1
            local.get 2
            i32.add
            i32.load
            local.tee 0
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.const -1
            i32.atomic.rmw.add
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=4
            local.tee 3
            if  ;; label = @5
              local.get 0
              i32.load offset=12
              local.get 0
              i32.load offset=8
              local.get 3
              call_indirect (type 2)
            end
            local.get 0
            call $free
          end
          local.get 2
          i32.const 12
          i32.sub
          local.tee 2
          i32.const 4
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 5
      call $free
      local.get 4
      i32.const 80
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 11943
  ;; Public source: std::__2::__function::__func<GrProxyProvider::createMippedProxyFromBitmap(GrMippedBitmap const&, skgpu::Budgeted)::$_0, std::__2::allocator<GrProxyProvider::createMippedProxyFromBitmap(GrMippedBitmap const&, skgpu::Budgeted)::$_0>, GrSurfaceProxy::LazyCallbackResult (GrResourceProvider*, GrSurfaceProxy::LazySurfaceDesc const&)>::destroy_deallocate() | src/gpu/ganesh/GrProxyProvider.cpp | match: likely
  ;; Initial table slot: 8659
  (func $fn_11943 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.load offset=36
    local.tee 1
    if  ;; label = @1
      local.get 1
      i32.const 0
      call $via_image_make_copy_with_default_mipmaps_287
    end
    local.get 0
    i32.const 4
    i32.add
    call $fn_246
    local.get 0
    call $free)
  ;; Function 11944
  ;; Public source: std::__2::__function::__func<GrProxyProvider::createMippedProxyFromBitmap(GrMippedBitmap const&, skgpu::Budgeted)::$_0, std::__2::allocator<GrProxyProvider::createMippedProxyFromBitmap(GrMippedBitmap const&, skgpu::Budgeted)::$_0>, GrSurfaceProxy::LazyCallbackResult (GrResourceProvider*, GrSurfaceProxy::LazySurfaceDesc const&)>::destroy() | src/gpu/ganesh/GrProxyProvider.cpp | match: likely
  ;; Initial table slot: 8658
  (func $fn_11944 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.load offset=36
    local.tee 1
    if  ;; label = @1
      local.get 1
      i32.const 0
      call $via_image_make_copy_with_default_mipmaps_287
    end
    local.get 0
    i32.const 4
    i32.add
    call $fn_246)
  ;; Function 11945
  ;; Public source: std::__2::__function::__func<GrProxyProvider::createMippedProxyFromBitmap(GrMippedBitmap const&, skgpu::Budgeted)::$_0, std::__2::allocator<GrProxyProvider::createMippedProxyFromBitmap(GrMippedBitmap const&, skgpu::Budgeted)::$_0>, GrSurfaceProxy::LazyCallbackResult (GrResourceProvider*, GrSurfaceProxy::LazySurfaceDesc const&)>::__clone(std::__2::__function::__base<GrSurfaceProxy::LazyCallbackResult (GrResourceProvider*, GrSurfaceProxy::LazySurfaceDesc const&)>*) const | src/gpu/ganesh/GrProxyProvider.cpp | match: likely
  ;; Initial table slot: 8657
  (func $fn_11945 (type 2) (param i32 i32)
    local.get 1
    i32.const 1849296
    i32.store
    local.get 1
    i32.const 4
    i32.add
    local.get 0
    i32.const 4
    i32.add
    call $fn_320
    drop
    local.get 0
    i32.load offset=36
    local.tee 0
    if  ;; label = @1
      local.get 0
      i32.const 0
      call $fn_468
    end
    local.get 1
    local.get 0
    i32.store offset=36)
  ;; Function 11946
  ;; Public source: std::__2::__function::__func<GrProxyProvider::createMippedProxyFromBitmap(GrMippedBitmap const&, skgpu::Budgeted)::$_0, std::__2::allocator<GrProxyProvider::createMippedProxyFromBitmap(GrMippedBitmap const&, skgpu::Budgeted)::$_0>, GrSurfaceProxy::LazyCallbackResult (GrResourceProvider*, GrSurfaceProxy::LazySurfaceDesc const&)>::__clone() const | src/gpu/ganesh/GrProxyProvider.cpp | match: likely
  ;; Initial table slot: 8656
  (func $fn_11946 (type 1) (param i32) (result i32)
    (local i32)
    i32.const 40
    call $allocate_or_abort_207
    local.tee 1
    i32.const 1849296
    i32.store
    local.get 1
    i32.const 4
    i32.add
    local.get 0
    i32.const 4
    i32.add
    call $fn_320
    drop
    local.get 0
    i32.load offset=36
    local.tee 0
    if  ;; label = @1
      local.get 0
      i32.const 0
      call $fn_468
    end
    local.get 1
    local.get 0
    i32.store offset=36
    local.get 1)
  ;; Function 11947
  ;; Public source: std::__2::__function::__func<GrProxyProvider::createMippedProxyFromBitmap(GrMippedBitmap const&, skgpu::Budgeted)::$_0, std::__2::allocator<GrProxyProvider::createMippedProxyFromBitmap(GrMippedBitmap const&, skgpu::Budgeted)::$_0>, GrSurfaceProxy::LazyCallbackResult (GrResourceProvider*, GrSurfaceProxy::LazySurfaceDesc const&)>::~__func() | match: likely
  ;; Initial table slot: 8655
  (func $fn_11947 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.const 1849296
    i32.store
    local.get 0
    i32.load offset=36
    local.tee 1
    if  ;; label = @1
      local.get 1
      i32.const 0
      call $via_image_make_copy_with_default_mipmaps_287
    end
    local.get 0
    i32.const 4
    i32.add
    call $fn_246
    local.get 0
    call $free)
  ;; Function 11948
  ;; Public source: std::__2::__function::__func<GrProxyProvider::createMippedProxyFromBitmap(GrMippedBitmap const&, skgpu::Budgeted)::$_0, std::__2::allocator<GrProxyProvider::createMippedProxyFromBitmap(GrMippedBitmap const&, skgpu::Budgeted)::$_0>, GrSurfaceProxy::LazyCallbackResult (GrResourceProvider*, GrSurfaceProxy::LazySurfaceDesc const&)>::~__func() | src/gpu/ganesh/GrProxyProvider.cpp | match: likely
  ;; Initial table slot: 8654
  (func $fn_11948 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 1849296
    i32.store
    local.get 0
    i32.load offset=36
    local.tee 1
    if  ;; label = @1
      local.get 1
      i32.const 0
      call $via_image_make_copy_with_default_mipmaps_287
    end
    local.get 0
    i32.const 4
    i32.add
    call $fn_246
    local.get 0)
  ;; Function 11949
  ;; Initial table slot: 8653
  (func $fn_11949 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 5
    global.set 0
    local.get 2
    i32.load
    local.set 7
    local.get 5
    local.get 1
    i32.load offset=8
    i32.store offset=36
    local.get 1
    i32.load offset=12
    local.set 2
    local.get 5
    i32.const 0
    i32.store offset=44
    local.get 5
    local.get 2
    i32.store offset=40
    local.get 1
    i32.load offset=20
    local.tee 8
    i32.const 30
    i32.lt_u
    if  ;; label = @1
      local.get 5
      local.get 3
      i64.load align=4
      local.tee 16
      i64.store offset=24
      local.get 3
      i32.load8_u offset=28
      local.set 12
      local.get 3
      i32.load offset=8
      local.set 13
      local.get 3
      i32.load8_u offset=29
      local.set 14
      local.get 3
      i32.load offset=16
      local.set 10
      local.get 3
      i32.load8_u offset=12
      local.set 11
      local.get 3
      i32.load offset=24
      local.set 2
      local.get 3
      i32.load offset=20
      local.set 1
      local.get 5
      local.get 3
      i64.load offset=32 align=4
      local.tee 15
      i64.store offset=16
      local.get 5
      local.get 16
      i64.store offset=8
      local.get 5
      local.get 15
      i64.store
      local.get 5
      i32.const 32
      i32.add
      local.set 6
      local.get 5
      i32.const 8
      i32.add
      local.set 9
      local.get 8
      i32.const 2
      i32.shl
      i32.const 874668
      i32.add
      i32.load
      local.set 8
      global.get 0
      i32.const 96
      i32.sub
      local.tee 4
      global.set 0
      block  ;; label = @2
        local.get 5
        i32.const 36
        i32.add
        local.tee 3
        i32.load
        i32.eqz
        if  ;; label = @3
          local.get 6
          i32.const 0
          i32.store
          br 1 (;@2;)
        end
        local.get 13
        i32.eqz
        if  ;; label = @3
          local.get 7
          i32.load
          i32.eqz
          if  ;; label = @4
            local.get 6
            i32.const 0
            i32.store
            br 2 (;@2;)
          end
          local.get 7
          i32.load offset=8
          local.get 9
          local.get 1
          local.get 11
          local.get 10
          i32.const 0
          local.get 2
          call $fn_1280
          i32.eqz
          if  ;; label = @4
            local.get 6
            i32.const 0
            i32.store
            br 2 (;@2;)
          end
          local.get 4
          local.get 9
          i64.load align=4
          local.tee 16
          i64.store offset=80
          local.get 4
          local.get 5
          i64.load align=4
          local.tee 15
          i64.store offset=72
          local.get 4
          local.get 16
          i64.store offset=16
          local.get 4
          local.get 15
          i64.store offset=8
          local.get 4
          i32.const 92
          i32.add
          local.get 7
          local.get 4
          i32.const 16
          i32.add
          local.get 1
          local.get 2
          local.get 11
          local.get 10
          local.get 12
          local.get 4
          i32.const 8
          i32.add
          call $fn_3857
          local.get 4
          i32.load offset=92
          local.tee 1
          i32.eqz
          if  ;; label = @4
            local.get 6
            i32.const 0
            i32.store
            br 2 (;@2;)
          end
          local.get 4
          local.get 1
          i32.store offset=68
          local.get 4
          i32.const 0
          i32.store offset=92
          local.get 4
          local.get 9
          i64.load align=4
          local.tee 15
          i64.store
          local.get 4
          local.get 15
          i64.store offset=56
          local.get 6
          local.get 7
          local.get 4
          i32.const 68
          i32.add
          local.get 8
          local.get 4
          local.get 3
          i32.const 1
          call $fn_3859
          block  ;; label = @4
            local.get 4
            i32.load offset=68
            local.tee 1
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            local.get 1
            i32.load
            i32.const 12
            i32.sub
            i32.load
            i32.add
            local.tee 1
            i32.const 4
            i32.add
            i32.const -1
            i32.atomic.rmw.add
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 1
            call $fn_241
          end
          local.get 4
          i32.load offset=92
          local.tee 1
          i32.eqz
          br_if 1 (;@2;)
          local.get 1
          local.get 1
          i32.load
          i32.const 12
          i32.sub
          i32.load
          i32.add
          local.tee 1
          i32.const 4
          i32.add
          i32.const -1
          i32.atomic.rmw.add
          i32.const 1
          i32.ne
          br_if 1 (;@2;)
          local.get 1
          call $fn_241
          br 1 (;@2;)
        end
        local.get 4
        local.get 9
        i64.load align=4
        local.tee 16
        i64.store offset=48
        local.get 4
        local.get 5
        i64.load align=4
        local.tee 15
        i64.store offset=40
        local.get 4
        local.get 16
        i64.store offset=32
        local.get 4
        local.get 15
        i64.store offset=24
        local.get 6
        local.get 7
        local.get 4
        i32.const 32
        i32.add
        local.get 1
        local.get 2
        local.get 8
        local.get 11
        local.get 10
        local.get 14
        i32.const 0
        local.get 12
        local.get 3
        local.get 4
        i32.const 24
        i32.add
        call $fn_3861
      end
      local.get 4
      i32.const 96
      i32.add
      global.set 0
      local.get 0
      local.get 6
      call $fn_2739
      block  ;; label = @2
        local.get 5
        i32.load offset=32
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        local.get 0
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        local.tee 0
        i32.const 4
        i32.add
        i32.const -1
        i32.atomic.rmw.add
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        call $fn_241
      end
      block  ;; label = @2
        local.get 5
        i32.load offset=44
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
        i32.load offset=4
        local.tee 0
        if  ;; label = @3
          local.get 1
          i32.load offset=12
          local.get 1
          i32.load offset=8
          local.get 0
          call_indirect (type 2)
        end
        local.get 1
        call $free
      end
      local.get 5
      i32.const 48
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 11950
  ;; Public source: std::__2::__function::__func<SkImage_GaneshBase::MakePromiseImageLazyProxy(GrContextThreadSafeProxy*, SkISize, GrBackendFormat const&, skgpu::Mipmapped, sk_sp<GrPromiseImageTexture> (*)(void*), sk_sp<skgpu::RefCntedCallback>)::PromiseLazyInstantiateCallback, std::__2::allocator<SkImage_GaneshBase::MakePromiseImageLazyProxy(GrContextThreadSafeProxy*, SkISize, GrBackendFormat const&, skgpu::Mipmapped, sk_sp<GrPromiseImageTexture> (*)(void*), sk_sp<skgpu::RefCntedCallback>)::PromiseLazyInstantiateCallback>, GrSurfaceProxy::LazyCallbackResult (GrResourceProvider*, GrSurfaceProxy::LazySurfaceDesc const&)>::destroy_deallocate() | src/gpu/ganesh/image/SkImage_GaneshBase.cpp | match: likely
  ;; Initial table slot: 8652
  (func $fn_11950 (type 0) (param i32)
    local.get 0
    i32.const 4
    i32.add
    call $fn_246
    local.get 0
    call $free)
  ;; Function 11951
  ;; Public source: portable::lowp::premul_dst(SkRasterPipelineStage*, unsigned long, unsigned long, unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 738
  (func $fn_11951 (type 14) (param i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 6
    local.get 10
    local.get 7
    i16x8.mul
    v128.const i32x4 0x00800080 0x00800080 0x00800080 0x00800080
    i16x8.add
    local.tee 3
    i32.const 8
    i16x8.shr_u
    local.get 3
    i16x8.add
    i32.const 8
    i16x8.shr_u
    local.get 10
    local.get 8
    i16x8.mul
    v128.const i32x4 0x00800080 0x00800080 0x00800080 0x00800080
    i16x8.add
    local.tee 3
    i32.const 8
    i16x8.shr_u
    local.get 3
    i16x8.add
    i32.const 8
    i16x8.shr_u
    local.get 10
    local.get 9
    i16x8.mul
    v128.const i32x4 0x00800080 0x00800080 0x00800080 0x00800080
    i16x8.add
    local.tee 3
    i32.const 8
    i16x8.shr_u
    local.get 3
    i16x8.add
    i32.const 8
    i16x8.shr_u
    local.get 10
    local.get 0
    i32.load offset=8
    call_indirect (type 14))
  ;; Function 11952
  ;; Public source: std::__2::__function::__func<SkImage_GaneshBase::MakePromiseImageLazyProxy(GrContextThreadSafeProxy*, SkISize, GrBackendFormat const&, skgpu::Mipmapped, sk_sp<GrPromiseImageTexture> (*)(void*), sk_sp<skgpu::RefCntedCallback>)::PromiseLazyInstantiateCallback, std::__2::allocator<SkImage_GaneshBase::MakePromiseImageLazyProxy(GrContextThreadSafeProxy*, SkISize, GrBackendFormat const&, skgpu::Mipmapped, sk_sp<GrPromiseImageTexture> (*)(void*), sk_sp<skgpu::RefCntedCallback>)::PromiseLazyInstantiateCallback>, GrSurfaceProxy::LazyCallbackResult (GrResourceProvider*, GrSurfaceProxy::LazySurfaceDesc const&)>::destroy() | src/gpu/ganesh/image/SkImage_GaneshBase.cpp | match: likely
  ;; Initial table slot: 8651
  (func $fn_11952 (type 0) (param i32)
    local.get 0
    i32.const 4
    i32.add
    call $fn_246)
  ;; Function 11953
  ;; Public source: std::__2::__function::__func<GrProxyProvider::createNonMippedProxyFromBitmap(SkBitmap const&, SkBackingFit, skgpu::Budgeted)::$_0, std::__2::allocator<GrProxyProvider::createNonMippedProxyFromBitmap(SkBitmap const&, SkBackingFit, skgpu::Budgeted)::$_0>, GrSurfaceProxy::LazyCallbackResult (GrResourceProvider*, GrSurfaceProxy::LazySurfaceDesc const&)>::__clone(std::__2::__function::__base<GrSurfaceProxy::LazyCallbackResult (GrResourceProvider*, GrSurfaceProxy::LazySurfaceDesc const&)>*) const | src/gpu/ganesh/GrProxyProvider.cpp | match: likely
  ;; Initial table slot: 8650
  (func $fn_11953 (type 2) (param i32 i32)
    local.get 1
    i32.const 1849260
    i32.store
    local.get 1
    i32.const 4
    i32.add
    local.get 0
    i32.const 4
    i32.add
    call $fn_320
    drop)
  ;; Function 11954
  ;; Public source: std::__2::__function::__func<GrProxyProvider::createNonMippedProxyFromBitmap(SkBitmap const&, SkBackingFit, skgpu::Budgeted)::$_0, std::__2::allocator<GrProxyProvider::createNonMippedProxyFromBitmap(SkBitmap const&, SkBackingFit, skgpu::Budgeted)::$_0>, GrSurfaceProxy::LazyCallbackResult (GrResourceProvider*, GrSurfaceProxy::LazySurfaceDesc const&)>::__clone() const | src/gpu/ganesh/GrProxyProvider.cpp | match: likely
  ;; Initial table slot: 8649
  (func $fn_11954 (type 1) (param i32) (result i32)
    (local i32)
    i32.const 36
    call $allocate_or_abort_207
    local.tee 1
    i32.const 1849260
    i32.store
    local.get 1
    i32.const 4
    i32.add
    local.get 0
    i32.const 4
    i32.add
    call $fn_320
    drop
    local.get 1)
  ;; Function 11955
  ;; Public source: std::__2::__function::__func<SkImage_GaneshBase::MakePromiseImageLazyProxy(GrContextThreadSafeProxy*, SkISize, GrBackendFormat const&, skgpu::Mipmapped, sk_sp<GrPromiseImageTexture> (*)(void*), sk_sp<skgpu::RefCntedCallback>)::PromiseLazyInstantiateCallback, std::__2::allocator<SkImage_GaneshBase::MakePromiseImageLazyProxy(GrContextThreadSafeProxy*, SkISize, GrBackendFormat const&, skgpu::Mipmapped, sk_sp<GrPromiseImageTexture> (*)(void*), sk_sp<skgpu::RefCntedCallback>)::PromiseLazyInstantiateCallback>, GrSurfaceProxy::LazyCallbackResult (GrResourceProvider*, GrSurfaceProxy::LazySurfaceDesc const&)>::~__func() | match: likely
  ;; Initial table slot: 8648
  (func $fn_11955 (type 0) (param i32)
    local.get 0
    i32.const 1849260
    i32.store
    local.get 0
    i32.const 4
    i32.add
    call $fn_246
    local.get 0
    call $free)
  ;; Function 11956
  ;; Public source: std::__2::__function::__func<SkImage_GaneshBase::MakePromiseImageLazyProxy(GrContextThreadSafeProxy*, SkISize, GrBackendFormat const&, skgpu::Mipmapped, sk_sp<GrPromiseImageTexture> (*)(void*), sk_sp<skgpu::RefCntedCallback>)::PromiseLazyInstantiateCallback, std::__2::allocator<SkImage_GaneshBase::MakePromiseImageLazyProxy(GrContextThreadSafeProxy*, SkISize, GrBackendFormat const&, skgpu::Mipmapped, sk_sp<GrPromiseImageTexture> (*)(void*), sk_sp<skgpu::RefCntedCallback>)::PromiseLazyInstantiateCallback>, GrSurfaceProxy::LazyCallbackResult (GrResourceProvider*, GrSurfaceProxy::LazySurfaceDesc const&)>::~__func() | src/gpu/ganesh/image/SkImage_GaneshBase.cpp | match: likely
  ;; Initial table slot: 8647
  (func $fn_11956 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 1849260
    i32.store
    local.get 0
    i32.const 4
    i32.add
    call $fn_246
    local.get 0)
  ;; Function 11957
  ;; Public source: GrUniquelyKeyedProxyRegistry::~GrUniquelyKeyedProxyRegistry() | match: likely
  ;; Initial table slot: 8646
  (func $fn_11957 (type 0) (param i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    local.get 0
    i32.load offset=20
    local.set 4
    local.get 0
    i32.const 0
    i32.store offset=20
    local.get 0
    i32.const 1849240
    i32.store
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
    call $free)
  ;; Function 11958
  ;; Public source: GrUniquelyKeyedProxyRegistry::~GrUniquelyKeyedProxyRegistry() | src/gpu/ganesh/GrProxyProvider.cpp | match: exact
  ;; Initial table slot: 8645
  (func $fn_11958 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    local.get 0
    i32.load offset=20
    local.set 4
    local.get 0
    i32.const 0
    i32.store offset=20
    local.get 0
    i32.const 1849240
    i32.store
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
    local.get 0)
  ;; Function 11959
  ;; Public source: portable::lowp::premul(SkRasterPipelineStage*, unsigned long, unsigned long, unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 737
  (func $fn_11959 (type 14) (param i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 6
    local.get 3
    i16x8.mul
    v128.const i32x4 0x00800080 0x00800080 0x00800080 0x00800080
    i16x8.add
    local.tee 3
    i32.const 8
    i16x8.shr_u
    local.get 3
    i16x8.add
    i32.const 8
    i16x8.shr_u
    local.get 6
    local.get 4
    i16x8.mul
    v128.const i32x4 0x00800080 0x00800080 0x00800080 0x00800080
    i16x8.add
    local.tee 3
    i32.const 8
    i16x8.shr_u
    local.get 3
    i16x8.add
    i32.const 8
    i16x8.shr_u
    local.get 6
    local.get 5
    i16x8.mul
    v128.const i32x4 0x00800080 0x00800080 0x00800080 0x00800080
    i16x8.add
    local.tee 3
    i32.const 8
    i16x8.shr_u
    local.get 3
    i16x8.add
    i32.const 8
    i16x8.shr_u
    local.get 6
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 0
    i32.load offset=8
    call_indirect (type 14))
  ;; Function 11960
  ;; Initial table slot: 8640
  (func $fn_11960 (type 0) (param i32)
    (local i32 i32)
    local.get 0
    local.get 0
    i32.load
    i32.const 12
    i32.sub
    i32.load
    i32.add
    local.tee 0
    i32.const 32
    i32.add
    i32.const 1848940
    call $fn_1156
    drop
    local.get 0
    i32.const 1849048
    i32.store offset=104
    local.get 0
    i32.const 1848968
    i32.store
    local.get 0
    i32.const 104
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
  ;; Function 11961
  ;; Public source: portable::lowp::clamp_gamut(SkRasterPipelineStage*, unsigned long, unsigned long, unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 736
  (func $fn_11961 (type 14) (param i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 6
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    i16x8.min_u
    local.tee 3
    i16x8.min_u
    local.get 4
    local.get 3
    i16x8.min_u
    local.get 5
    local.get 3
    i16x8.min_u
    local.get 3
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 0
    i32.load offset=8
    call_indirect (type 14))
  ;; Function 11962
  ;; Initial table slot: 8639
  (func $fn_11962 (type 1) (param i32) (result i32)
    (local i32 i32)
    local.get 0
    local.get 0
    i32.load
    i32.const 12
    i32.sub
    i32.load
    i32.add
    local.tee 0
    i32.const 32
    i32.add
    i32.const 1848940
    call $fn_1156
    drop
    local.get 0
    i32.const 1849048
    i32.store offset=104
    local.get 0
    i32.const 1848968
    i32.store
    local.get 0
    i32.const 104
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
  ;; Function 11963
  ;; Initial table slot: 8635
  (func $fn_11963 (type 0) (param i32)
    (local i32 i32)
    local.get 0
    i32.const 1848940
    call $fn_1156
    local.set 1
    local.get 0
    i32.const 32
    i32.sub
    local.tee 2
    i32.const 1848968
    i32.store
    local.get 1
    i32.const 1849048
    i32.store offset=72
    local.get 1
    i32.const 72
    i32.add
    block  ;; label = @1
      local.get 1
      i32.const 8
      i32.sub
      i32.load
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
    local.get 2
    call $free)
  ;; Function 11964
  ;; Initial table slot: 8634
  (func $fn_11964 (type 1) (param i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.const 1848940
    call $fn_1156
    local.set 1
    local.get 0
    i32.const 32
    i32.sub
    local.tee 2
    i32.const 1848968
    i32.store
    local.get 1
    i32.const 1849048
    i32.store offset=72
    local.get 1
    i32.const 72
    i32.add
    block  ;; label = @1
      local.get 1
      i32.const 8
      i32.sub
      i32.load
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
    local.get 2)
  ;; Function 11965
  ;; Initial table slot: 8632
  (func $fn_11965 (type 0) (param i32)
    (local i32 i32)
    local.get 0
    i32.const 32
    i32.add
    i32.const 1848940
    call $fn_1156
    drop
    local.get 0
    i32.const 1849048
    i32.store offset=104
    local.get 0
    i32.const 1848968
    i32.store
    local.get 0
    i32.const 104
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
  ;; Function 11966
  ;; Initial table slot: 8631
  (func $fn_11966 (type 1) (param i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.const 32
    i32.add
    i32.const 1848940
    call $fn_1156
    drop
    local.get 0
    i32.const 1849048
    i32.store offset=104
    local.get 0
    i32.const 1848968
    i32.store
    local.get 0
    i32.const 104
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
  ;; Function 11967
  ;; Public source: virtual thunk to GrTextureRenderTargetProxy::callbackDesc() const | src/gpu/ganesh/GrTextureRenderTargetProxy.cpp | match: exact
  ;; Initial table slot: 8644
  (func $fn_11967 (type 2) (param i32 i32)
    local.get 0
    local.get 1
    local.get 1
    i32.load
    i32.const 48
    i32.sub
    i32.load
    i32.add
    call $fn_3711)
  ;; Function 11968
  ;; Initial table slot: 8637
  (func $fn_11968 (type 2) (param i32 i32)
    local.get 0
    local.get 1
    i32.const 32
    i32.sub
    call $fn_3711)
  ;; Function 11969
  ;; Initial table slot: 8642
  (func $fn_11969 (type 4) (param i32 i32 i32)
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
    local.get 0
    i32.const 32
    i32.add
    call $fn_595
    call $fn_1408)
  ;; Function 11970
  ;; Initial table slot: 8636
  (func $fn_11970 (type 4) (param i32 i32 i32)
    local.get 0
    local.get 1
    i32.const 32
    i32.sub
    local.tee 0
    local.get 0
    i32.load
    i32.const 12
    i32.sub
    i32.load
    i32.add
    local.get 2
    local.get 1
    i32.const 28
    i32.sub
    i32.load8_s
    i32.const 1
    local.get 1
    call $fn_595
    call $fn_1408)
  ;; Function 11971
  ;; Public source: portable::lowp::clamp_a_01(SkRasterPipelineStage*, unsigned long, unsigned long, unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 735
  (func $fn_11971 (type 14) (param i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 6
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    i16x8.min_u
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 0
    i32.load offset=8
    call_indirect (type 14))
  ;; Function 11972
  ;; Initial table slot: 8628
  (func $fn_11972 (type 4) (param i32 i32 i32)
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
    local.get 1
    i32.const 32
    i32.add
    call $fn_595
    call $fn_1408
    local.get 0
    local.get 3
    i32.load offset=12
    i32.store
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 11973
  ;; Public source: virtual thunk to GrTextureRenderTargetProxy::instantiate(GrResourceProvider*) | src/gpu/ganesh/GrTextureRenderTargetProxy.cpp | match: exact
  ;; Initial table slot: 8641
  (func $fn_11973 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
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
      local.get 0
      i32.const 32
      i32.add
      local.tee 2
      local.get 0
      i32.load offset=32
      i32.load offset=12
      call_indirect (type 1)
      local.set 3
      local.get 0
      local.get 0
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      local.get 1
      local.get 0
      i32.load8_s offset=4
      i32.const 1
      local.get 2
      call $fn_595
      local.get 3
      i32.const 0
      local.get 3
      i32.load
      i32.load16_u offset=4
      select
      call $fn_1589
    end)
  ;; Function 11974
  ;; Public source: non-virtual thunk to GrTextureRenderTargetProxy::instantiate(GrResourceProvider*) | src/gpu/ganesh/GrTextureRenderTargetProxy.cpp | match: exact
  ;; Initial table slot: 8633
  (func $fn_11974 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    block (result i32)  ;; label = @1
      local.get 0
      i32.const 32
      i32.sub
      local.tee 3
      local.get 3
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
      local.get 0
      local.get 0
      i32.load
      i32.load offset=12
      call_indirect (type 1)
      local.set 2
      local.get 3
      local.get 3
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      local.get 1
      local.get 0
      i32.const 28
      i32.sub
      i32.load8_s
      i32.const 1
      local.get 0
      call $fn_595
      local.get 2
      i32.const 0
      local.get 2
      i32.load
      i32.load16_u offset=4
      select
      call $fn_1589
    end)
  ;; Function 11975
  ;; Public source: GrTextureRenderTargetProxy::instantiate(GrResourceProvider*) | src/gpu/ganesh/GrTextureRenderTargetProxy.cpp | match: exact
  ;; Initial table slot: 8627
  (func $fn_11975 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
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
      local.get 0
      i32.const 32
      i32.add
      local.tee 2
      local.get 0
      i32.load offset=32
      i32.load offset=12
      call_indirect (type 1)
      local.set 3
      local.get 0
      local.get 0
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      local.get 1
      local.get 0
      i32.load8_s offset=4
      i32.const 1
      local.get 2
      call $fn_595
      local.get 3
      i32.const 0
      local.get 3
      i32.load
      i32.load16_u offset=4
      select
      call $fn_1589
    end)
  ;; Function 11976
  ;; Public source: virtual thunk to GrTextureRenderTargetProxy::onUninstantiatedGpuMemorySize() const | src/gpu/ganesh/GrTextureRenderTargetProxy.cpp | match: exact
  ;; Initial table slot: 8643
  (func $fn_11976 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i64)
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
    local.tee 3
    i64.load offset=120
    local.tee 5
    i64.store offset=8
    local.get 3
    i32.load offset=128
    local.set 4
    local.get 0
    i32.load8_u offset=36
    local.set 0
    local.get 1
    local.get 5
    i64.store
    local.get 3
    i32.const 16
    i32.add
    local.get 1
    local.get 2
    local.get 2
    i32.const 1
    i32.gt_s
    i32.add
    local.get 0
    local.get 4
    i32.const 1
    i32.ne
    call $fn_769
    local.get 1
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 11977
  ;; Public source: non-virtual thunk to GrTextureRenderTargetProxy::onUninstantiatedGpuMemorySize() const | src/gpu/ganesh/GrTextureRenderTargetProxy.cpp | match: exact
  ;; Initial table slot: 8638
  (func $fn_11977 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    global.set 0
    local.get 0
    i32.const 28
    i32.sub
    i32.load8_s
    local.set 3
    local.get 1
    local.get 0
    i32.const 32
    i32.sub
    local.tee 2
    local.get 2
    i32.load
    i32.const 12
    i32.sub
    i32.load
    i32.add
    local.tee 2
    i64.load offset=120
    local.tee 5
    i64.store offset=8
    local.get 2
    i32.load offset=128
    local.set 4
    local.get 0
    i32.load8_u offset=4
    local.set 0
    local.get 1
    local.get 5
    i64.store
    local.get 2
    i32.const 16
    i32.add
    local.get 1
    local.get 3
    local.get 3
    i32.const 1
    i32.gt_s
    i32.add
    local.get 0
    local.get 4
    i32.const 1
    i32.ne
    call $fn_769
    local.get 1
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 11978
  ;; Public source: GrTextureRenderTargetProxy::onUninstantiatedGpuMemorySize() const | src/gpu/ganesh/GrTextureRenderTargetProxy.cpp | match: exact
  ;; Initial table slot: 8629
  (func $fn_11978 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i64)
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
    local.tee 3
    i64.load offset=120
    local.tee 5
    i64.store offset=8
    local.get 3
    i32.load offset=128
    local.set 4
    local.get 0
    i32.load8_u offset=36
    local.set 0
    local.get 1
    local.get 5
    i64.store
    local.get 3
    i32.const 16
    i32.add
    local.get 1
    local.get 2
    local.get 2
    i32.const 1
    i32.gt_s
    i32.add
    local.get 0
    local.get 4
    i32.const 1
    i32.ne
    call $fn_769
    local.get 1
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 11979
  ;; Public source: portable::lowp::clamp_01(SkRasterPipelineStage*, unsigned long, unsigned long, unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 734
  (func $fn_11979 (type 14) (param i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    i16x8.min_u
    local.get 4
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    i16x8.min_u
    local.get 5
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    i16x8.min_u
    local.get 6
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    i16x8.min_u
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 0
    i32.load offset=8
    call_indirect (type 14))
  ;; Function 11980
  ;; Initial table slot: 8626
  (func $fn_11980 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i64)
    block (result i32)  ;; label = @1
      global.get 0
      i32.const 32
      i32.sub
      local.tee 2
      global.set 0
      local.get 0
      i32.load offset=4
      local.tee 3
      i32.load8_u offset=49
      i32.eqz
      if  ;; label = @2
        local.get 3
        i32.const 1
        i32.atomic.rmw.sub offset=36
        i32.const 0
        i32.le_s
        if  ;; label = @3
          local.get 3
          i32.const 36
          i32.add
          call $fn_253
        end
        local.get 3
        i32.const 1
        i32.store8 offset=49
      end
      block  ;; label = @2
        local.get 3
        i32.load offset=16
        local.tee 5
        i32.const 30
        i32.lt_u
        if  ;; label = @3
          local.get 3
          i32.load offset=4
          local.tee 6
          if  ;; label = @4
            local.get 3
            i32.load offset=8
            local.set 4
            local.get 0
            i32.load offset=8
            local.set 7
            local.get 2
            local.get 3
            i64.load offset=24 align=4
            local.tee 8
            i64.const 32
            i64.shr_u
            i64.store32 offset=12
            local.get 2
            local.get 8
            i64.store32 offset=8
            local.get 2
            i64.const 0
            i64.store
            local.get 2
            local.get 7
            i32.store offset=28
            local.get 2
            local.get 5
            i32.const 2
            i32.shl
            i32.const 874540
            i32.add
            i32.load
            i32.store offset=24
            local.get 2
            local.get 6
            i32.store offset=20
            local.get 2
            local.get 4
            i32.store offset=16
            local.get 1
            i32.load offset=16
            local.tee 1
            i32.eqz
            br_if 2 (;@2;)
            local.get 1
            local.get 2
            i32.const 28
            i32.add
            local.get 2
            local.get 2
            i32.const 24
            i32.add
            local.get 2
            i32.const 20
            i32.add
            local.get 2
            i32.const 16
            i32.add
            local.get 1
            i32.load
            i32.load offset=24
            call_indirect (type 12)
            local.set 4
          end
          local.get 0
          i32.load offset=8
          local.tee 1
          i32.load offset=64
          local.set 0
          local.get 1
          i32.const 0
          i32.store offset=64
          local.get 0
          if  ;; label = @4
            local.get 0
            local.get 0
            i32.load
            i32.load offset=4
            call_indirect (type 0)
          end
          local.get 2
          i32.const 32
          i32.add
          global.set 0
          local.get 4
          br 2 (;@1;)
        end
        unreachable
      end
      call $fn_237
      unreachable
    end)
  ;; Function 11981
  ;; Initial table slot: 8623
  (func $fn_11981 (type 2) (param i32 i32)
    local.get 1
    i32.const 1848716
    i32.store
    local.get 1
    local.get 0
    i64.load offset=4 align=4
    i64.store offset=4 align=4)
  ;; Function 11982
  ;; Initial table slot: 8622
  (func $fn_11982 (type 1) (param i32) (result i32)
    (local i32)
    i32.const 12
    call $allocate_or_abort_207
    local.tee 1
    i32.const 1848716
    i32.store
    local.get 1
    local.get 0
    i64.load offset=4 align=4
    i64.store offset=4 align=4
    local.get 1)
  ;; Function 11983
  ;; Public source: virtual thunk to GrTextureProxy::getUniqueKey() const | src/gpu/ganesh/GrTextureProxy.cpp (shared by several files) | match: exact
  ;; Initial table slot: 8616
  (func $fn_11983 (type 1) (param i32) (result i32)
    local.get 0
    local.get 0
    i32.load
    i32.const 36
    i32.sub
    i32.load
    i32.add
    i32.const 16
    i32.add)
  ;; Function 11984
  ;; Initial table slot: 8615
  (func $fn_11984 (type 1) (param i32) (result i32)
    local.get 0
    local.get 0
    i32.load
    i32.const 24
    i32.sub
    i32.load
    i32.add)
  ;; Function 11985
  ;; Initial table slot: 8614
  (func $fn_11985 (type 1) (param i32) (result i32)
    local.get 0
    local.get 0
    i32.load
    i32.const 20
    i32.sub
    i32.load
    i32.add)
  ;; Function 11986
  ;; Public source: virtual thunk to GrTextureProxy::callbackDesc() const | src/gpu/ganesh/GrTextureProxy.cpp | match: exact
  ;; Initial table slot: 8619
  (func $fn_11986 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i64)
    block (result i32)  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.const 48
      i32.sub
      i32.load
      i32.add
      local.tee 1
      local.get 1
      i32.load
      i32.const 12
      i32.sub
      i32.load
      local.tee 3
      i32.add
      local.tee 2
      i32.load offset=120
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        i32.const -1
        local.set 2
        i32.const -1
        br 1 (;@1;)
      end
      local.get 2
      call $fn_1588
      local.set 4
      local.get 1
      local.get 1
      i32.load
      i32.const 12
      i32.sub
      i32.load
      local.tee 3
      i32.add
      i64.load offset=120
      local.tee 6
      i32.wrap_i64
      local.set 2
      local.get 6
      i64.const 32
      i64.shr_u
      i32.wrap_i64
    end
    local.set 5
    local.get 0
    i32.const 0
    i32.store8 offset=12
    local.get 0
    local.get 4
    i32.store offset=8
    local.get 0
    local.get 5
    i32.store offset=4
    local.get 0
    local.get 2
    i32.store
    local.get 1
    i32.load8_u offset=4
    local.set 2
    local.get 0
    local.get 1
    local.get 3
    i32.add
    local.tee 1
    i32.const 16
    i32.add
    i32.store offset=20
    local.get 0
    i32.const 1
    i32.store offset=16
    local.get 0
    local.get 2
    i32.store8 offset=13
    local.get 0
    local.get 1
    i32.load offset=108
    i32.store offset=24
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
    local.set 3
    local.get 0
    local.get 1
    i32.load offset=180
    local.get 1
    i32.load8_s offset=187
    local.tee 2
    local.get 2
    i32.const 0
    i32.lt_s
    local.tee 2
    select
    i32.store offset=36
    local.get 0
    local.get 3
    local.get 1
    i32.const 176
    i32.add
    local.get 2
    select
    i32.store offset=32)
  ;; Function 11987
  ;; Public source: GrTextureProxy::callbackDesc() const | src/gpu/ganesh/GrTextureProxy.cpp | match: exact
  ;; Initial table slot: 8609
  (func $fn_11987 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i64)
    block (result i32)  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.const 12
      i32.sub
      i32.load
      local.tee 3
      i32.add
      local.tee 2
      i32.load offset=120
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        i32.const -1
        local.set 2
        i32.const -1
        br 1 (;@1;)
      end
      local.get 2
      call $fn_1588
      local.set 4
      local.get 1
      local.get 1
      i32.load
      i32.const 12
      i32.sub
      i32.load
      local.tee 3
      i32.add
      i64.load offset=120
      local.tee 6
      i32.wrap_i64
      local.set 2
      local.get 6
      i64.const 32
      i64.shr_u
      i32.wrap_i64
    end
    local.set 5
    local.get 0
    i32.const 0
    i32.store8 offset=12
    local.get 0
    local.get 4
    i32.store offset=8
    local.get 0
    local.get 5
    i32.store offset=4
    local.get 0
    local.get 2
    i32.store
    local.get 1
    i32.load8_u offset=4
    local.set 2
    local.get 0
    local.get 1
    local.get 3
    i32.add
    local.tee 1
    i32.const 16
    i32.add
    i32.store offset=20
    local.get 0
    i32.const 1
    i32.store offset=16
    local.get 0
    local.get 2
    i32.store8 offset=13
    local.get 0
    local.get 1
    i32.load offset=108
    i32.store offset=24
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
    local.set 3
    local.get 0
    local.get 1
    i32.load offset=180
    local.get 1
    i32.load8_s offset=187
    local.tee 2
    local.get 2
    i32.const 0
    i32.lt_s
    local.tee 2
    select
    i32.store offset=36
    local.get 0
    local.get 3
    local.get 1
    i32.const 176
    i32.add
    local.get 2
    select
    i32.store offset=32)
  ;; Function 11988
  ;; Public source: virtual thunk to GrTextureProxy::onUninstantiatedGpuMemorySize() const | src/gpu/ganesh/GrTextureProxy.cpp | match: exact
  ;; Initial table slot: 8618
  (func $fn_11988 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    global.set 0
    local.get 1
    local.get 0
    local.get 0
    i32.load
    i32.const 44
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
    i64.load offset=120
    local.tee 4
    i64.store offset=8
    local.get 2
    i32.load offset=128
    local.set 3
    local.get 0
    i32.load8_u offset=4
    local.set 0
    local.get 1
    local.get 4
    i64.store
    local.get 2
    i32.const 16
    i32.add
    local.get 1
    i32.const 1
    local.get 0
    local.get 3
    i32.const 1
    i32.ne
    call $fn_769
    local.get 1
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 11989
  ;; Public source: portable::lowp::swap_src_dst(SkRasterPipelineStage*, unsigned long, unsigned long, unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 733
  (func $fn_11989 (type 14) (param i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 3
    local.get 4
    local.get 5
    local.get 6
    local.get 0
    i32.load offset=8
    call_indirect (type 14))
  ;; Function 11990
  ;; Public source: GrTextureProxy::onUninstantiatedGpuMemorySize() const | src/gpu/ganesh/GrTextureProxy.cpp | match: exact
  ;; Initial table slot: 8610
  (func $fn_11990 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    global.set 0
    local.get 1
    local.get 0
    local.get 0
    i32.load
    i32.const 12
    i32.sub
    i32.load
    i32.add
    local.tee 2
    i64.load offset=120
    local.tee 4
    i64.store offset=8
    local.get 2
    i32.load offset=128
    local.set 3
    local.get 0
    i32.load8_u offset=4
    local.set 0
    local.get 1
    local.get 4
    i64.store
    local.get 2
    i32.const 16
    i32.add
    local.get 1
    i32.const 1
    local.get 0
    local.get 3
    i32.const 1
    i32.ne
    call $fn_769
    local.get 1
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 11991
  ;; Initial table slot: 8617
  (func $fn_11991 (type 4) (param i32 i32 i32)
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
    i32.const 1
    i32.const 0
    local.get 0
    i32.load8_u offset=4
    call $fn_1408)
  ;; Function 11992
  ;; Initial table slot: 8608
  (func $fn_11992 (type 4) (param i32 i32 i32)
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
    i32.const 1
    i32.const 0
    local.get 1
    i32.load8_u offset=4
    call $fn_1408
    local.get 0
    local.get 3
    i32.load offset=12
    i32.store
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 11993
  ;; Public source: virtual thunk to GrTextureProxy::instantiate(GrResourceProvider*) | src/gpu/ganesh/GrTextureProxy.cpp | match: exact
  ;; Initial table slot: 8613
  (func $fn_11993 (type 3) (param i32 i32) (result i32)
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
      i32.const 1
      i32.const 0
      local.get 0
      i32.load8_u offset=4
      local.get 0
      i32.const 16
      i32.add
      i32.const 0
      local.get 0
      i32.load offset=16
      i32.load16_u offset=4
      select
      call $fn_1589
    end)
  ;; Function 11994
  ;; Public source: GrTextureProxy::instantiate(GrResourceProvider*) | src/gpu/ganesh/GrTextureProxy.cpp | match: exact
  ;; Initial table slot: 8604
  (func $fn_11994 (type 3) (param i32 i32) (result i32)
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
      i32.const 1
      i32.const 0
      local.get 0
      i32.load8_u offset=4
      local.get 0
      i32.const 16
      i32.add
      i32.const 0
      local.get 0
      i32.load offset=16
      i32.load16_u offset=4
      select
      call $fn_1589
    end)
  ;; Function 11995
  ;; Public source: virtual thunk to GrTextureProxy::~GrTextureProxy() | match: likely
  ;; Initial table slot: 8612
  (func $fn_11995 (type 0) (param i32)
    local.get 0
    local.get 0
    i32.load
    i32.const 12
    i32.sub
    i32.load
    i32.add
    i32.const 1848700
    call $fn_1156
    local.tee 0
    i32.const 72
    i32.add
    call $fn_837
    drop
    local.get 0
    call $free)
  ;; Function 11996
  ;; Public source: GrTextureProxy::~GrTextureProxy() | match: likely
  ;; Initial table slot: 8607
  (func $fn_11996 (type 0) (param i32)
    local.get 0
    i32.const 1848700
    call $fn_1156
    local.tee 0
    i32.const 72
    i32.add
    call $fn_837
    drop
    local.get 0
    call $free)
  ;; Function 11997
  ;; Public source: virtual thunk to GrTextureProxy::~GrTextureProxy() | src/gpu/ganesh/GrTextureProxy.cpp | match: exact
  ;; Initial table slot: 8611
  (func $fn_11997 (type 1) (param i32) (result i32)
    local.get 0
    local.get 0
    i32.load
    i32.const 12
    i32.sub
    i32.load
    i32.add
    i32.const 1848700
    call $fn_1156
    local.tee 0
    i32.const 72
    i32.add
    call $fn_837
    drop
    local.get 0)
  ;; Function 11998
  ;; Public source: GrTextureProxy::~GrTextureProxy() | match: likely
  ;; Initial table slot: 8606
  (func $fn_11998 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 1848700
    call $fn_1156
    local.tee 0
    i32.const 72
    i32.add
    call $fn_837
    drop
    local.get 0)
  ;; Function 11999
  ;; Public source: portable::lowp::move_dst_src(SkRasterPipelineStage*, unsigned long, unsigned long, unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 732
  (func $fn_11999 (type 14) (param i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 0
    i32.load offset=8
    call_indirect (type 14))
