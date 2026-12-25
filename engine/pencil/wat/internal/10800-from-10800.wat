  ;; Function 10800
  ;; Public source: SkBinaryWriteBuffer::writePointArray(SkSpan<SkPoint const, 4294967295ul>) | src/core/SkWriteBuffer.cpp | match: exact
  ;; Initial table slot: 1239
  (func $fn_10800 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32)
    local.get 0
    i32.const 36
    i32.add
    local.set 6
    local.get 1
    i32.load offset=4
    local.set 2
    local.get 0
    i32.load offset=48
    local.tee 5
    i32.const 4
    i32.add
    local.tee 4
    local.get 0
    i32.load offset=44
    local.tee 3
    i32.gt_u
    if  ;; label = @1
      local.get 6
      local.get 4
      call $fn_247
      local.get 0
      i32.load offset=44
      local.set 3
    end
    local.get 0
    local.get 4
    i32.store offset=48
    local.get 0
    i32.load offset=40
    local.get 5
    i32.add
    local.get 2
    i32.store
    local.get 1
    i32.load
    local.set 5
    local.get 3
    local.get 4
    local.get 2
    i32.const 3
    i32.shl
    local.tee 1
    i32.add
    local.tee 2
    i32.lt_u
    if  ;; label = @1
      local.get 6
      local.get 2
      call $fn_247
    end
    local.get 0
    local.get 2
    i32.store offset=48
    block  ;; label = @1
      local.get 1
      i32.eqz
      local.tee 3
      br_if 0 (;@1;)
      local.get 3
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=40
      local.get 4
      i32.add
      local.get 5
      local.get 1
      memory.copy
    end)
  ;; Function 10801
  ;; Public source: SkBinaryWriteBuffer::writePoint3(SkPoint3 const&) | src/core/SkWriteBuffer.cpp | match: exact
  ;; Initial table slot: 1240
  (func $fn_10801 (type 2) (param i32 i32)
    local.get 0
    local.get 1
    i32.const 12
    local.get 0
    i32.load
    i32.load offset=8
    call_indirect (type 4))
  ;; Function 10802
  ;; Public source: SkBinaryWriteBuffer::writePoint(SkPoint const&) | src/core/SkWriteBuffer.cpp | match: exact
  ;; Initial table slot: 1238
  (func $fn_10802 (type 2) (param i32 i32)
    (local f32 i32 i32 i32 i32 i32)
    local.get 0
    i32.const 36
    i32.add
    local.set 6
    local.get 1
    f32.load
    local.set 2
    local.get 0
    i32.load offset=48
    local.tee 7
    i32.const 4
    i32.add
    local.tee 3
    local.get 0
    i32.load offset=44
    local.tee 4
    i32.gt_u
    if  ;; label = @1
      local.get 6
      local.get 3
      call $fn_247
      local.get 0
      i32.load offset=44
      local.set 4
    end
    local.get 0
    local.get 3
    i32.store offset=48
    local.get 0
    i32.load offset=40
    local.tee 5
    local.get 7
    i32.add
    local.get 2
    f32.store
    local.get 1
    f32.load offset=4
    local.set 2
    local.get 4
    local.get 7
    i32.const 8
    i32.add
    local.tee 1
    i32.lt_u
    if  ;; label = @1
      local.get 6
      local.get 1
      call $fn_247
      local.get 0
      i32.load offset=40
      local.set 5
    end
    local.get 0
    local.get 1
    i32.store offset=48
    local.get 3
    local.get 5
    i32.add
    local.get 2
    f32.store)
  ;; Function 10803
  ;; Public source: SkBinaryWriteBuffer::writeColor4fArray(SkSpan<SkRGBA4f<(SkAlphaType)3> const, 4294967295ul>) | src/core/SkWriteBuffer.cpp | match: exact
  ;; Initial table slot: 1237
  (func $fn_10803 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32)
    local.get 0
    i32.const 36
    i32.add
    local.set 6
    local.get 1
    i32.load offset=4
    local.set 2
    local.get 0
    i32.load offset=48
    local.tee 5
    i32.const 4
    i32.add
    local.tee 4
    local.get 0
    i32.load offset=44
    local.tee 3
    i32.gt_u
    if  ;; label = @1
      local.get 6
      local.get 4
      call $fn_247
      local.get 0
      i32.load offset=44
      local.set 3
    end
    local.get 0
    local.get 4
    i32.store offset=48
    local.get 0
    i32.load offset=40
    local.get 5
    i32.add
    local.get 2
    i32.store
    local.get 1
    i32.load
    local.set 5
    local.get 3
    local.get 4
    local.get 2
    i32.const 4
    i32.shl
    local.tee 1
    i32.add
    local.tee 2
    i32.lt_u
    if  ;; label = @1
      local.get 6
      local.get 2
      call $fn_247
    end
    local.get 0
    local.get 2
    i32.store offset=48
    block  ;; label = @1
      local.get 1
      i32.eqz
      local.tee 3
      br_if 0 (;@1;)
      local.get 3
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=40
      local.get 4
      i32.add
      local.get 5
      local.get 1
      memory.copy
    end)
  ;; Function 10804
  ;; Public source: SkBinaryWriteBuffer::writeString(std::__2::basic_string_view<char, std::__2::char_traits<char>>) | src/core/SkWriteBuffer.cpp | match: exact
  ;; Initial table slot: 1232
  (func $fn_10804 (type 2) (param i32 i32)
    local.get 0
    i32.const 36
    i32.add
    local.get 1
    i32.load
    local.get 1
    i32.load offset=4
    call $fn_5816)
  ;; Function 10805
  ;; Public source: SkBinaryWriteBuffer::writeScalar(float) | src/core/SkWriteBuffer.cpp | match: exact
  ;; Initial table slot: 1227
  (func $fn_10805 (type 20) (param i32 f32)
    (local i32 i32)
    local.get 0
    i32.load offset=48
    local.tee 3
    i32.const 4
    i32.add
    local.tee 2
    local.get 0
    i32.load offset=44
    i32.gt_u
    if  ;; label = @1
      local.get 0
      i32.const 36
      i32.add
      local.get 2
      call $fn_247
    end
    local.get 0
    local.get 2
    i32.store offset=48
    local.get 0
    i32.load offset=40
    local.get 3
    i32.add
    local.get 1
    f32.store)
  ;; Function 10806
  ;; Public source: SkBinaryWriteBuffer::~SkBinaryWriteBuffer() | match: likely
  ;; Initial table slot: 1223
  (func $fn_10806 (type 0) (param i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    local.get 0
    i32.load offset=64
    local.set 4
    local.get 0
    i32.const 0
    i32.store offset=64
    local.get 0
    i32.const 915120
    i32.store
    local.get 4
    if  ;; label = @1
      block  ;; label = @2
        local.get 4
        i32.const 4
        i32.sub
        local.tee 6
        i32.load
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        local.get 1
        i32.const 12
        i32.mul
        local.tee 2
        i32.add
        local.set 1
        local.get 2
        i32.const 12
        i32.sub
        local.tee 2
        i32.const 12
        i32.div_u
        local.set 3
        local.get 2
        i32.const 36
        i32.ge_u
        if  ;; label = @3
          local.get 1
          i32.const 48
          i32.sub
          local.set 7
          local.get 1
          i32.const 36
          i32.sub
          local.set 8
          local.get 1
          i32.const 24
          i32.sub
          local.set 9
          local.get 1
          i32.const 12
          i32.sub
          local.set 10
          local.get 1
          local.get 3
          i32.const 1
          i32.add
          local.tee 11
          i32.const 1073741820
          i32.and
          local.tee 5
          i32.const -12
          i32.mul
          i32.add
          local.set 1
          i32.const 0
          local.set 2
          loop  ;; label = @4
            local.get 7
            local.get 2
            i32.const -12
            i32.mul
            local.tee 3
            i32.add
            local.tee 12
            local.get 3
            local.get 8
            i32.add
            local.tee 13
            local.get 3
            local.get 9
            i32.add
            local.tee 14
            local.get 3
            local.get 10
            i32.add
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
          i32.const 12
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
    i32.load offset=36
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=36
    local.get 1
    if  ;; label = @1
      local.get 1
      call $free_if_nonzero_208
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=32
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
    block  ;; label = @1
      local.get 0
      i32.load offset=28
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
  ;; Function 10807
  ;; Public source: SkSRGBColorSpaceLuminance::fromLuma(float, float) const | src/core/SkMaskGamma.cpp | match: exact
  ;; Initial table slot: 1221
  (func $fn_10807 (type 54) (param i32 f32 f32) (result f32)
    local.get 2
    f32.const 0x1.9a5c38p-9 (;=0.0031308;)
    f32.le
    if  ;; label = @1
      local.get 2
      f32.const 0x1.9d70a4p+3 (;=12.92;)
      f32.mul
      return
    end
    local.get 2
    f32.const 0x1.aaaaaap-2 (;=0.416667;)
    call $fn_1148
    f32.const 0x1.0e147ap+0 (;=1.055;)
    f32.mul
    f32.const -0x1.c28f5cp-5 (;=-0.055;)
    f32.add)
  ;; Function 10808
  ;; Public source: SkSRGBColorSpaceLuminance::toLuma(float, float) const | src/core/SkMaskGamma.cpp | match: exact
  ;; Initial table slot: 1220
  (func $fn_10808 (type 54) (param i32 f32 f32) (result f32)
    local.get 2
    f32.const 0x1.4b5dccp-5 (;=0.04045;)
    f32.le
    if  ;; label = @1
      local.get 2
      f32.const 0x1.9d70a4p+3 (;=12.92;)
      f32.div
      return
    end
    local.get 2
    f32.const 0x1.c28f5cp-5 (;=0.055;)
    f32.add
    f32.const 0x1.0e147ap+0 (;=1.055;)
    f32.div
    f32.const 0x1.333334p+1 (;=2.4;)
    call $fn_1148)
  ;; Function 10809
  ;; Initial table slot: 1218
  (func $fn_10809 (type 54) (param i32 f32 f32) (result f32)
    local.get 2
    f32.const 0x1p+0 (;=1;)
    local.get 1
    f32.div
    call $fn_1148)
  ;; Function 10810
  ;; Initial table slot: 1217
  (func $fn_10810 (type 54) (param i32 f32 f32) (result f32)
    local.get 2
    local.get 1
    call $fn_1148)
  ;; Function 10811
  ;; Public source: SkImage::~SkImage() | src/image/SkImage.cpp (shared by several files) | match: exact
  ;; Initial table slot: 1210
  (func $fn_10811 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 914988
    i32.store
    local.get 0
    i32.const 8
    i32.add
    call $fn_211
    drop
    local.get 0)
  ;; Function 10812
  ;; Initial table slot: 4383
  (func $fn_10812 (type 1) (param i32) (result i32)
    local.get 0
    local.get 0
    i32.load
    i32.load offset=56
    call_indirect (type 1))
  ;; Function 10813
  ;; Initial table slot: 1207
  (func $fn_10813 (type 0) (param i32)
    local.get 0
    i32.load offset=56
    i32.const 1
    i32.atomic.store8 offset=84)
  ;; Function 10814
  ;; Initial table slot: 1201
  (func $fn_10814 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=88)
  ;; Function 10815
  ;; Initial table slot: 1199
  (func $fn_10815 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=88
    i32.const 0
    i32.ne)
  ;; Function 10816
  ;; Initial table slot: 1197
  (func $fn_10816 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 56
    i32.add)
  ;; Function 10817
  ;; Public source: SkImage_Base::isLazyGenerated() const | src/gpu/ganesh/image/SkImage_Ganesh.cpp (shared by several files) | match: exact
  ;; Initial table slot: 1176
  (func $fn_10817 (type 1) (param i32) (result i32)
    (local i32)
    i32.const 1
    local.set 1
    block  ;; label = @1
      local.get 0
      local.get 0
      i32.load
      i32.load offset=108
      call_indirect (type 1)
      i32.const 2
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      i32.load offset=108
      call_indirect (type 1)
      i32.const 3
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      i32.load offset=108
      call_indirect (type 1)
      i32.const 4
      i32.eq
      local.set 1
    end
    local.get 1)
  ;; Function 10818
  ;; Public source: SkImage_Raster::isValid(SkRecorder*) const | src/gpu/ganesh/image/SkImage_RasterPinnable.cpp (shared by several files) | match: exact
  ;; Initial table slot: 1194
  (func $fn_10818 (type 3) (param i32 i32) (result i32)
    local.get 1
    i32.eqz
    if  ;; label = @1
      i32.const 0
      return
    end
    local.get 1
    local.get 1
    i32.load
    i32.load offset=12
    call_indirect (type 1)
    i32.const 0
    i32.ne)
  ;; Function 10819
  ;; Public source: SkImage_Base::isTextureBacked() const | src/gpu/ganesh/image/SkImage_Ganesh.cpp (shared by several files) | match: exact
  ;; Initial table slot: 1173
  (func $fn_10819 (type 1) (param i32) (result i32)
    (local i32)
    i32.const 1
    local.set 1
    block  ;; label = @1
      local.get 0
      local.get 0
      i32.load
      i32.load offset=108
      call_indirect (type 1)
      i32.const 5
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      i32.load offset=108
      call_indirect (type 1)
      i32.const 6
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      i32.load offset=108
      call_indirect (type 1)
      i32.const 7
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      i32.load offset=108
      call_indirect (type 1)
      i32.const 8
      i32.eq
      local.set 1
    end
    local.get 1)
  ;; Function 10820
  ;; Initial table slot: 1208
  (func $fn_10820 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    local.get 1
    i64.load offset=60 align=4
    i64.store offset=16
    local.get 1
    i32.load offset=68
    local.tee 4
    if  ;; label = @1
      local.get 4
      i32.const 1
      i32.atomic.rmw.add
      drop
    end
    local.get 3
    i32.const 24
    i32.add
    local.tee 6
    local.get 4
    i32.store
    local.get 6
    local.get 1
    i64.load offset=72 align=4
    i64.store offset=4 align=4
    local.get 3
    local.get 1
    i64.load offset=80 align=4
    i64.store offset=36 align=4
    local.get 2
    i32.load
    local.set 1
    local.get 2
    i32.const 0
    i32.store
    local.get 3
    local.get 1
    i32.store offset=12
    local.get 3
    i32.const 16
    i32.add
    local.get 3
    i32.const 12
    i32.add
    call $fn_2684
    block  ;; label = @1
      local.get 3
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
      call $free
    end
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 3
        i32.const 24
        i32.add
        local.tee 1
        local.get 3
        i32.load offset=20
        local.get 2
        i32.const 4
        i32.add
        call $fn_3582
        if  ;; label = @3
          local.get 3
          i32.load offset=16
          local.tee 4
          br_if 1 (;@2;)
        end
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      local.get 2
      local.get 4
      local.get 2
      i32.load offset=4
      call $fn_395
      local.get 3
      i32.load offset=20
      local.set 4
      i32.const 92
      call $allocate_or_abort_207
      local.get 2
      i32.const 0
      i32.store offset=8
      local.get 2
      local.get 2
      i32.load
      i32.store offset=12
      local.get 2
      i32.const 0
      i32.store
      local.get 1
      local.get 2
      i32.const 12
      i32.add
      local.get 4
      local.get 2
      i32.const 8
      i32.add
      call $fn_2658
      local.set 4
      local.get 2
      i32.load offset=8
      local.tee 1
      if  ;; label = @2
        local.get 1
        i32.const 0
        call $via_image_make_copy_with_default_mipmaps_287
      end
      block  ;; label = @2
        local.get 2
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
        i32.load offset=4
        local.tee 5
        if  ;; label = @3
          local.get 1
          i32.load offset=12
          local.get 1
          i32.load offset=8
          local.get 5
          call_indirect (type 2)
        end
        local.get 1
        call $free
      end
      local.get 0
      local.get 4
      i32.store
      local.get 2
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
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    local.get 6
    call $fn_211
    drop
    local.get 3
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 10821
  ;; Initial table slot: 1195
  (func $fn_10821 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i64)
    global.get 0
    i32.const 112
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i64.const 0
    i64.store offset=84 align=4
    local.get 2
    i32.const 92
    i32.add
    local.tee 7
    local.tee 5
    i64.const 0
    i64.store offset=4 align=4
    local.get 5
    i32.const 0
    i32.store
    local.get 5
    i64.const 0
    i64.store offset=12 align=4
    local.get 1
    i32.const 56
    i32.add
    local.get 2
    i32.const 84
    i32.add
    call $fn_1203
    drop
    local.get 2
    i32.const 52
    i32.add
    local.tee 5
    i32.const 0
    i32.store offset=8
    local.get 5
    i64.const 0
    i64.store align=4
    local.get 5
    i64.const 0
    i64.store offset=16 align=4
    local.get 5
    i32.const 0
    i32.store offset=12
    local.get 5
    i64.const 0
    i64.store offset=24 align=4
    local.get 1
    i64.load offset=80 align=4
    local.set 8
    local.get 2
    i32.const 32
    i32.add
    local.tee 6
    local.get 1
    i32.const 68
    i32.add
    local.get 3
    call $fn_824
    local.get 6
    i32.load
    local.set 3
    local.get 6
    i32.const 0
    i32.store
    local.get 2
    i32.const 12
    i32.add
    local.tee 1
    local.get 3
    i32.store
    local.get 1
    local.get 6
    i64.load offset=4 align=4
    i64.store offset=4 align=4
    local.get 1
    local.get 8
    i64.store offset=12 align=4
    local.get 6
    call $fn_211
    drop
    local.get 4
    i32.load
    local.tee 3
    if  ;; label = @1
      local.get 3
      i32.const 1
      i32.atomic.rmw.add
      drop
    end
    local.get 2
    local.get 3
    i32.store offset=8
    local.get 2
    i32.const 32
    i32.add
    local.tee 3
    local.get 1
    local.get 2
    i32.const 8
    i32.add
    call $fn_1343
    local.get 3
    i32.load offset=4
    local.tee 4
    i32.const 30
    i32.ge_u
    if  ;; label = @1
      unreachable
    end
    local.get 5
    local.get 3
    local.get 2
    i64.load32_s offset=44
    local.get 4
    i32.const 2
    i32.shl
    i32.const 129996
    i32.add
    i64.load32_s
    i64.mul
    local.tee 8
    i32.wrap_i64
    i32.const 0
    local.get 8
    i64.const 2147483648
    i64.lt_u
    select
    call $via_image_encode_to_bytes_623
    local.set 4
    local.get 3
    call $fn_211
    drop
    block  ;; label = @1
      local.get 2
      i32.load offset=8
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 3
      call $free
    end
    local.get 1
    call $fn_211
    drop
    block  ;; label = @1
      local.get 4
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      local.get 5
      local.get 2
      i32.const 84
      i32.add
      i32.const 0
      i32.const 0
      call $fn_3282
      drop
      local.get 5
      i32.load
      local.tee 1
      if  ;; label = @2
        local.get 1
        i32.const 2
        i32.store8 offset=85
      end
      local.get 0
      local.get 5
      call $fn_873
    end
    local.get 5
    call $fn_246
    local.get 7
    call $fn_211
    drop
    local.get 2
    i32.const 112
    i32.add
    global.set 0)
  ;; Function 10822
  ;; Initial table slot: 1209
  (func $fn_10822 (type 4) (param i32 i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 2
      i32.load
      local.tee 4
      br_if 0 (;@1;)
      local.get 1
      i32.const 60
      i32.add
      i32.const 0
      i32.const 1
      call $fn_1727
      local.set 4
      local.get 2
      i32.load
      local.set 5
      local.get 2
      local.get 4
      i32.store
      local.get 5
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      i32.const 0
      call $via_image_make_copy_with_default_mipmaps_287
      local.get 2
      i32.load
      local.set 4
    end
    local.get 2
    i32.const 0
    i32.store
    local.get 3
    local.get 4
    i32.store offset=8
    local.get 3
    i32.const 12
    i32.add
    local.get 1
    i32.const 56
    i32.add
    i32.const 1
    local.get 3
    i32.const 8
    i32.add
    call $fn_1561
    local.get 0
    local.get 3
    i32.load offset=12
    i32.store
    local.get 3
    i32.load offset=8
    local.tee 0
    if  ;; label = @1
      local.get 0
      i32.const 0
      call $via_image_make_copy_with_default_mipmaps_287
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 10823
  ;; Initial table slot: 1204
  (func $fn_10823 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    global.set 0
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.const 56
        i32.add
        local.tee 3
        i32.load
        local.tee 4
        if (result i32)  ;; label = @3
          local.get 4
          i32.load8_u offset=85
          i32.const 0
          i32.ne
        else
          i32.const 0
        end
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        i32.load
        i32.load8_u offset=85
        i32.const 1
        i32.eq
        br_if 0 (;@2;)
        local.get 1
        i32.const 8
        i32.add
        local.get 3
        call $fn_1728
        local.get 2
        local.get 0
        i32.const 68
        i32.add
        local.get 0
        i32.load offset=64
        call $fn_960
        drop
        local.get 0
        i32.load offset=56
        local.tee 0
        if  ;; label = @3
          local.get 0
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
        end
        local.get 1
        local.get 0
        i32.store offset=4
        local.get 2
        local.get 1
        i32.const 4
        i32.add
        local.get 1
        i32.load offset=8
        local.get 1
        i32.load offset=12
        call $fn_5108
        block  ;; label = @3
          local.get 1
          i32.load offset=4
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
          local.get 0
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        i32.const 1
        br 1 (;@1;)
      end
      local.get 0
      i32.const 0
      local.get 2
      call $fn_5829
    end
    local.get 1
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 10824
  ;; Initial table slot: 1203
  (func $fn_10824 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 128
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    local.get 4
    i32.const 1
    i32.and
    local.tee 4
    i32.store8 offset=23
    block  ;; label = @1
      block  ;; label = @2
        local.get 4
        if  ;; label = @3
          local.get 1
          i32.const 56
          i32.add
          i32.const 0
          local.set 4
          block  ;; label = @4
            local.get 3
            v128.load align=4
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 1
            i64.load offset=80 align=4
            local.tee 14
            i32.wrap_i64
            i32x4.replace_lane 2
            local.get 14
            i64.const 32
            i64.shr_u
            i32.wrap_i64
            i32x4.replace_lane 3
            i32x4.eq
            i32x4.all_true
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            i32.load offset=88
            local.tee 5
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            i32.const 60
            i32.add
            i32.const 0
            i32.const 0
            call $fn_1727
            local.tee 1
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            i32.load offset=48
            i32.const 0
            i32.gt_s
            if  ;; label = @5
              local.get 2
              i32.const 32
              i32.add
              local.set 6
              local.get 2
              i32.const 72
              i32.add
              local.set 9
              loop  ;; label = @6
                local.get 2
                i64.const 0
                i64.store offset=64
                local.get 9
                i64.const 0
                i64.store offset=4 align=4
                local.get 9
                i32.const 0
                i32.store
                local.get 9
                i64.const 0
                i64.store offset=12 align=4
                local.get 2
                i64.const 0
                i64.store offset=24
                local.get 6
                i64.const 0
                i64.store offset=4 align=4
                local.get 6
                i32.const 0
                i32.store
                local.get 6
                i64.const 0
                i64.store offset=12 align=4
                local.get 5
                local.get 4
                local.get 2
                i32.const -64
                i32.sub
                local.tee 8
                call $fn_1201
                drop
                local.get 1
                local.get 4
                local.get 2
                i32.const 24
                i32.add
                call $fn_1201
                drop
                local.get 8
                local.get 6
                local.get 2
                i32.load offset=24
                local.get 2
                i32.load offset=28
                i32.const 0
                i32.const 0
                call $via_image_encode_to_bytes_2131
                drop
                local.get 6
                call $fn_211
                drop
                local.get 9
                call $fn_211
                drop
                local.get 4
                i32.const 1
                i32.add
                local.tee 4
                local.get 1
                i32.load offset=48
                i32.lt_s
                br_if 0 (;@6;)
              end
            end
            local.get 1
            local.set 4
          end
          local.get 2
          i32.const -64
          i32.sub
          local.tee 5
          i32.const 0
          i32.store offset=8
          local.get 5
          i64.const 0
          i64.store align=4
          local.get 5
          i64.const 0
          i64.store offset=16 align=4
          local.get 5
          i32.const 0
          i32.store offset=12
          local.get 5
          i64.const 0
          i64.store offset=24 align=4
          local.get 5
          local.tee 8
          local.get 3
          call $fn_1202
          if  ;; label = @4
            i32.const 92
            call $allocate_or_abort_207
            local.get 2
            i32.const 0
            i32.store offset=16
            local.get 5
            local.get 2
            i32.const 16
            i32.add
            call $fn_5827
            local.set 3
            local.get 2
            local.get 4
            i32.store offset=12
            local.get 2
            i32.const 24
            i32.add
            local.get 3
            local.get 2
            i32.const 12
            i32.add
            call $fn_5821
            local.get 2
            i32.load offset=24
            local.set 4
            local.get 2
            i32.const 0
            i32.store offset=24
            local.get 2
            i32.load offset=12
            local.tee 1
            if  ;; label = @5
              local.get 1
              i32.const 0
              call $via_image_make_copy_with_default_mipmaps_287
            end
            local.get 3
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.eq
            if  ;; label = @5
              local.get 3
              local.get 3
              i32.load
              i32.load offset=8
              call_indirect (type 0)
            end
            local.get 8
            call $fn_246
            br 2 (;@2;)
          end
          local.get 0
          i32.const 0
          i32.store
          local.get 8
          call $fn_246
          local.get 4
          i32.eqz
          br_if 2 (;@1;)
          local.get 4
          i32.const 0
          call $via_image_make_copy_with_default_mipmaps_287
          br 2 (;@1;)
        end
        local.get 3
        i32.load offset=4
        local.set 9
        local.get 3
        i32.load offset=12
        local.set 11
        local.get 3
        i32.load
        local.set 5
        local.get 3
        i32.load offset=8
        local.set 4
        local.get 1
        i32.load offset=68
        local.tee 6
        if  ;; label = @3
          local.get 6
          i32.const 1
          i32.atomic.rmw.add
          drop
        end
        local.get 2
        i32.const 108
        i32.add
        local.tee 8
        local.get 6
        i32.store
        local.get 8
        local.get 1
        i64.load offset=72 align=4
        i64.store offset=4 align=4
        local.get 8
        local.get 4
        local.get 5
        i32.sub
        i64.extend_i32_u
        local.get 11
        local.get 9
        i32.sub
        i64.extend_i32_u
        i64.const 32
        i64.shl
        i64.or
        i64.store offset=12 align=4
        local.get 2
        i32.const -64
        i32.sub
        local.tee 4
        i32.const 0
        i32.store offset=8
        local.get 4
        i64.const 0
        i64.store align=4
        local.get 4
        i64.const 0
        i64.store offset=16 align=4
        local.get 4
        i32.const 0
        i32.store offset=12
        local.get 4
        i64.const 0
        i64.store offset=24 align=4
        block  ;; label = @3
          local.get 4
          local.tee 12
          local.get 8
          local.get 8
          i32.load offset=4
          local.tee 4
          i32.const 30
          i32.ge_u
          if  ;; label = @4
            unreachable
          end
          local.get 4
          i32.const 2
          i32.shl
          i32.const 129996
          i32.add
          i64.load32_s
          local.get 8
          i64.load32_s offset=12
          i64.mul
          local.tee 14
          i32.wrap_i64
          i32.const 0
          local.get 14
          i64.const 2147483648
          i64.lt_u
          select
          call $via_image_encode_to_bytes_623
          i32.eqz
          if  ;; label = @4
            local.get 2
            i32.const 24
            i32.add
            local.tee 1
            i32.const 0
            i32.store offset=8
            local.get 1
            i64.const 0
            i64.store align=4
            local.get 1
            i64.const 0
            i64.store offset=16 align=4
            local.get 1
            i32.const 0
            i32.store offset=12
            local.get 1
            i64.const 0
            i64.store offset=24 align=4
            br 1 (;@3;)
          end
          local.get 12
          i32.load offset=4
          local.tee 4
          i32.const 0
          local.get 1
          i32.const 56
          i32.add
          local.get 3
          i32.load
          local.get 3
          i32.load offset=4
          call $fn_1110
          local.tee 10
          select
          i32.eqz
          if  ;; label = @4
            local.get 2
            i32.const 24
            i32.add
            local.tee 1
            i32.const 0
            i32.store offset=8
            local.get 1
            i64.const 0
            i64.store align=4
            local.get 1
            i64.const 0
            i64.store offset=16 align=4
            local.get 1
            i32.const 0
            i32.store offset=12
            local.get 1
            i64.const 0
            i64.store offset=24 align=4
            br 1 (;@3;)
          end
          local.get 3
          i32.load offset=12
          local.tee 5
          local.get 3
          i32.load offset=4
          local.tee 3
          i32.sub
          local.set 6
          block  ;; label = @4
            local.get 12
            i32.load offset=8
            local.tee 7
            local.get 1
            i32.load offset=64
            local.tee 13
            i32.ne
            if  ;; label = @5
              local.get 6
              i32.const 0
              i32.le_s
              br_if 1 (;@4;)
              local.get 3
              local.get 5
              i32.sub
              i32.const -4
              i32.le_u
              if  ;; label = @6
                local.get 6
                i32.const 2147483644
                i32.and
                local.set 1
                i32.const 0
                local.set 11
                loop  ;; label = @7
                  local.get 7
                  i32.eqz
                  local.tee 9
                  i32.eqz
                  if  ;; label = @8
                    local.get 4
                    local.get 10
                    local.get 7
                    memory.copy
                  end
                  local.get 10
                  local.get 13
                  i32.add
                  local.set 5
                  local.get 4
                  local.get 7
                  i32.add
                  local.set 3
                  local.get 9
                  i32.eqz
                  if  ;; label = @8
                    local.get 3
                    local.get 5
                    local.get 7
                    memory.copy
                  end
                  local.get 5
                  local.get 13
                  i32.add
                  local.set 4
                  local.get 3
                  local.get 7
                  i32.add
                  local.set 3
                  local.get 9
                  i32.eqz
                  if  ;; label = @8
                    local.get 3
                    local.get 4
                    local.get 7
                    memory.copy
                  end
                  local.get 4
                  local.get 13
                  i32.add
                  local.set 4
                  local.get 3
                  local.get 7
                  i32.add
                  local.set 3
                  local.get 9
                  i32.eqz
                  if  ;; label = @8
                    local.get 3
                    local.get 4
                    local.get 7
                    memory.copy
                  end
                  local.get 4
                  local.get 13
                  i32.add
                  local.set 10
                  local.get 3
                  local.get 7
                  i32.add
                  local.set 4
                  local.get 11
                  i32.const 4
                  i32.add
                  local.tee 11
                  local.get 1
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              local.get 6
              i32.const 3
              i32.and
              local.tee 3
              i32.eqz
              br_if 1 (;@4;)
              i32.const 0
              local.set 1
              loop  ;; label = @6
                local.get 7
                if  ;; label = @7
                  local.get 4
                  local.get 10
                  local.get 7
                  memory.copy
                end
                local.get 10
                local.get 13
                i32.add
                local.set 10
                local.get 4
                local.get 7
                i32.add
                local.set 4
                local.get 1
                i32.const 1
                i32.add
                local.tee 1
                local.get 3
                i32.ne
                br_if 0 (;@6;)
              end
              br 1 (;@4;)
            end
            local.get 6
            local.get 7
            i32.mul
            local.tee 1
            i32.eqz
            br_if 0 (;@4;)
            local.get 4
            local.get 10
            local.get 1
            memory.copy
          end
          local.get 12
          i32.load
          local.tee 1
          if  ;; label = @4
            local.get 1
            i32.const 2
            i32.store8 offset=85
          end
          local.get 2
          i32.const 24
          i32.add
          local.get 12
          call $fn_1491
          drop
        end
        local.get 12
        call $fn_246
        local.get 8
        call $fn_211
        drop
        local.get 2
        i32.load offset=24
        if (result i32)  ;; label = @3
          local.get 2
          i32.const -64
          i32.sub
          local.get 2
          i32.const 24
          i32.add
          call $fn_873
          local.get 2
          i32.load offset=64
        else
          i32.const 0
        end
        local.set 4
        local.get 2
        i32.const 24
        i32.add
        call $fn_246
      end
      local.get 0
      local.get 4
      i32.store
    end
    local.get 2
    i32.const 128
    i32.add
    global.set 0)
  ;; Function 10825
  ;; Initial table slot: 1202
  (func $fn_10825 (type 8) (param i32 i32 i32 i32) (result i32)
    local.get 2
    local.get 0
    i32.const 56
    i32.add
    call $fn_2016
    i32.const 1)
  ;; Function 10826
  ;; Initial table slot: 1196
  (func $fn_10826 (type 3) (param i32 i32) (result i32)
    local.get 0
    i32.const 56
    i32.add
    local.get 1
    call $fn_1203)
  ;; Function 10827
  ;; Initial table slot: 1198
  (func $fn_10827 (type 15) (param i32 i32 i32 i32 i32 i32 i32 i32) (result i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 1
    global.set 0
    local.get 1
    local.get 0
    i32.const 56
    i32.add
    call $fn_320
    local.tee 0
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 6
    call $fn_3283
    local.get 0
    call $fn_246
    local.get 1
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 10828
  ;; Initial table slot: 1193
  (func $fn_10828 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.const 914856
    i32.store
    local.get 0
    i32.load offset=88
    local.tee 1
    if  ;; label = @1
      local.get 1
      i32.const 0
      call $via_image_make_copy_with_default_mipmaps_287
    end
    local.get 0
    i32.const 56
    i32.add
    call $fn_246
    local.get 0
    call $fn_1563
    call $free)
  ;; Function 10829
  ;; Initial table slot: 1192
  (func $fn_10829 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 914856
    i32.store
    local.get 0
    i32.load offset=88
    local.tee 1
    if  ;; label = @1
      local.get 1
      i32.const 0
      call $via_image_make_copy_with_default_mipmaps_287
    end
    local.get 0
    i32.const 56
    i32.add
    call $fn_246
    local.get 0
    call $fn_1563)
  ;; Function 10830
  ;; Initial table slot: 1189
  (func $fn_10830 (type 0) (param i32)
    local.get 0
    i32.const 1
    i32.atomic.store8 offset=52)
  ;; Function 10831
  ;; Initial table slot: 1177
  (func $fn_10831 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    local.get 4
    i32.const 1
    i32.and
    i32.store8 offset=15
    local.get 1
    i32.load offset=12
    local.set 4
    local.get 3
    i32.load
    local.set 6
    local.get 3
    i32.const 0
    i32.store
    local.get 5
    local.get 6
    i32.store offset=8
    local.get 0
    local.get 1
    local.get 2
    local.get 4
    local.get 5
    i32.const 8
    i32.add
    local.get 5
    i32.load8_u offset=15
    local.get 1
    i32.load
    i32.load offset=36
    call_indirect (type 11)
    block  ;; label = @1
      local.get 5
      i32.load offset=8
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
      call $free
    end
    local.get 5
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 10832
  ;; Initial table slot: 1175
  (func $fn_10832 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i64 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    local.get 6
    local.get 4
    i32.const 1
    i32.and
    i32.store8 offset=15
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.load offset=8
          local.tee 5
          i64.extend_i32_s
          local.get 3
          i32.load
          local.tee 7
          i64.extend_i32_s
          i64.sub
          local.tee 9
          i64.const 0
          i64.le_s
          br_if 0 (;@3;)
          local.get 3
          i32.load offset=12
          local.tee 4
          i64.extend_i32_s
          local.get 3
          i32.load offset=4
          local.tee 8
          i64.extend_i32_s
          i64.sub
          local.tee 10
          i64.const 0
          i64.le_s
          br_if 0 (;@3;)
          local.get 9
          local.get 10
          i64.or
          i64.const 2147483648
          i64.lt_u
          br_if 1 (;@2;)
        end
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      block  ;; label = @2
        block  ;; label = @3
          local.get 4
          local.get 1
          i32.load offset=24
          local.tee 4
          i32.gt_s
          br_if 0 (;@3;)
          local.get 5
          local.get 1
          i32.load offset=20
          local.tee 5
          i32.gt_s
          br_if 0 (;@3;)
          local.get 5
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          local.get 4
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          local.get 7
          local.get 8
          i32.or
          local.get 5
          i32.or
          local.get 4
          i32.or
          i32.const 0
          i32.ge_s
          br_if 1 (;@2;)
        end
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      local.get 0
      local.get 1
      local.get 2
      local.get 3
      local.get 6
      i32.load8_u offset=15
      local.get 1
      i32.load
      i32.load offset=92
      call_indirect (type 9)
    end
    local.get 6
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 10833
  ;; Initial table slot: 1182
  (func $fn_10833 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 112
    i32.sub
    local.tee 8
    global.set 0
    local.get 8
    i32.const 80
    i32.add
    local.tee 7
    i32.const 0
    i32.store offset=8
    local.get 7
    i64.const 0
    i64.store align=4
    local.get 7
    i64.const 0
    i64.store offset=16 align=4
    local.get 7
    i32.const 0
    i32.store offset=12
    local.get 7
    i64.const 0
    i64.store offset=24 align=4
    local.get 8
    i64.const 0
    i64.store offset=52 align=4
    local.get 8
    i32.const 60
    i32.add
    local.tee 12
    local.tee 9
    i64.const 0
    i64.store offset=4 align=4
    local.get 9
    i32.const 0
    i32.store
    local.get 9
    i64.const 0
    i64.store offset=12 align=4
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          local.get 8
          i32.const 52
          i32.add
          local.tee 9
          call $fn_5823
          if  ;; label = @4
            local.get 7
            local.get 9
            call $fn_3284
            local.get 8
            local.get 2
            v128.load align=4
            v128.store offset=32 align=8
            br 1 (;@3;)
          end
          local.get 0
          local.get 0
          i32.load
          i32.load offset=80
          call_indirect (type 1)
          local.set 13
          local.get 2
          i32.load offset=4
          local.set 9
          local.get 2
          i32.load offset=12
          local.set 14
          local.get 2
          i32.load
          local.set 10
          local.get 2
          i32.load offset=8
          local.set 15
          local.get 0
          i32.load offset=8
          local.tee 11
          if  ;; label = @4
            local.get 11
            i32.const 1
            i32.atomic.rmw.add
            drop
          end
          local.get 8
          i32.const 32
          i32.add
          local.tee 2
          local.get 11
          i32.store
          local.get 2
          local.get 0
          i64.load offset=12 align=4
          i64.store offset=4 align=4
          local.get 2
          local.get 15
          local.get 10
          i32.sub
          i64.extend_i32_u
          local.get 14
          local.get 9
          i32.sub
          i64.extend_i32_u
          i64.const 32
          i64.shl
          i64.or
          i64.store offset=12 align=4
          local.get 7
          local.get 2
          i32.const 0
          call $fn_960
          drop
          local.get 2
          call $fn_211
          drop
          local.get 7
          call $fn_3285
          local.get 0
          local.get 13
          local.get 7
          i32.const 12
          i32.add
          local.get 7
          i32.load offset=4
          local.get 7
          i32.load offset=8
          local.get 10
          local.get 9
          i32.const 0
          local.get 0
          i32.load
          i32.load offset=48
          call_indirect (type 15)
          i32.eqz
          br_if 1 (;@2;)
          local.get 8
          local.get 7
          i64.load offset=24 align=4
          local.tee 16
          i64.store32 offset=40
          local.get 8
          i64.const 0
          i64.store offset=32 align=4
          local.get 8
          local.get 16
          i64.const 32
          i64.shr_u
          i64.store32 offset=44
        end
        local.get 8
        local.get 7
        call $fn_320
        local.tee 0
        local.get 1
        local.get 8
        i32.const 32
        i32.add
        local.get 3
        local.get 4
        local.get 5
        local.get 6
        call $fn_5211
        local.get 0
        call $fn_246
        br 1 (;@1;)
      end
      local.get 6
      i32.const 0
      local.get 5
      call_indirect (type 2)
    end
    local.get 12
    call $fn_211
    drop
    local.get 7
    call $fn_246
    local.get 8
    i32.const 112
    i32.add
    global.set 0)
  ;; Function 10834
  ;; Public source: SkImageShader::getTypeName() const | src/shaders/SkImageShader.cpp | match: exact
  ;; Initial table slot: 1165
  (func $fn_10834 (type 1) (param i32) (result i32)
    i32.const 42117)
  ;; Function 10835
  ;; Initial table slot: 1164
  (func $fn_10835 (type 1) (param i32) (result i32)
    i32.const 1161)
  ;; Function 10836
  ;; Initial table slot: 1163
  (func $fn_10836 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.const 914652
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
      local.get 1
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 0
    call $free)
  ;; Function 10837
  ;; Initial table slot: 1162
  (func $fn_10837 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 914652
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
      local.get 1
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 0)
  ;; Function 10838
  ;; Initial table slot: 1169
  (func $fn_10838 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 f32 f32 i64 v128 v128 f64)
    global.get 0
    i32.const 512
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    local.get 0
    v128.load offset=20 align=4
    v128.store offset=488 align=8
    local.get 3
    local.get 0
    i64.load offset=12 align=4
    local.tee 26
    i64.store offset=480
    local.get 26
    i32.wrap_i64
    if  ;; label = @1
      local.get 0
      i32.load offset=8
      local.tee 4
      local.get 4
      i32.load
      i32.load offset=56
      call_indirect (type 1)
      local.set 4
      local.get 3
      i32.const 1
      i32.store offset=496
      local.get 3
      i64.const 0
      i64.store offset=488
      local.get 3
      i32.const 0
      i32.store8 offset=484
      local.get 3
      i32.const 0
      i32.store offset=480
      local.get 3
      i32.const 2
      i32.const 0
      local.get 4
      select
      i32.store offset=500
    end
    local.get 3
    local.get 1
    i32.load
    i32.store offset=476
    local.get 3
    local.get 1
    i32.load offset=4
    local.tee 10
    i32.store offset=472
    local.get 3
    i64.const 69784829952
    i64.store offset=464
    local.get 3
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store offset=448
    local.get 3
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store offset=432
    block  ;; label = @1
      local.get 2
      i32.load8_u offset=120
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 3
        i64.const 69784829952
        i64.store offset=368
        local.get 3
        v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
        v128.store offset=352
        local.get 3
        v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
        v128.store offset=336
        local.get 3
        i32.const 336
        i32.add
        local.tee 4
        local.get 2
        local.get 2
        i32.const 40
        i32.add
        call $fn_406
        local.get 3
        i32.const 160
        i32.add
        local.get 4
        call $fn_303
        local.get 3
        i32.load8_u offset=200
        i32.const 1
        i32.ne
        br_if 1 (;@1;)
        local.get 3
        local.get 3
        i64.load offset=192 align=4
        i64.store offset=464
        local.get 3
        local.get 3
        v128.load offset=176 align=4
        v128.store offset=448
        local.get 3
        local.get 3
        v128.load offset=160 align=4
        v128.store offset=432
        local.get 3
        f32.load offset=464
        f32.const 0x1p+0 (;=1;)
        f32.ne
        if  ;; label = @3
          block  ;; label = @4
            local.get 3
            i32.const 432
            i32.add
            local.tee 4
            f32.load offset=24
            f32.const 0x0p+0 (;=0;)
            f32.ne
            br_if 0 (;@4;)
            local.get 4
            f32.load offset=28
            f32.const 0x0p+0 (;=0;)
            f32.ne
            br_if 0 (;@4;)
            block  ;; label = @5
              local.get 4
              f32.load offset=32
              local.tee 22
              f32.const 0x0p+0 (;=0;)
              f32.eq
              br_if 0 (;@5;)
              local.get 22
              f32.const 0x1p+0 (;=1;)
              f32.eq
              br_if 0 (;@5;)
              local.get 4
              i32.const 1065353216
              i32.store offset=32
              local.get 4
              f64.const 0x1p+0 (;=1;)
              local.get 22
              f64.promote_f32
              f64.div
              local.tee 29
              local.get 4
              f32.load offset=16
              f64.promote_f32
              f64.mul
              f32.demote_f64
              f32.store offset=16
              local.get 4
              local.get 29
              local.get 4
              f32.load offset=20
              f64.promote_f32
              f64.mul
              f32.demote_f64
              f32.store offset=20
              local.get 4
              local.get 29
              f64x2.splat
              local.tee 28
              local.get 4
              v128.load64_zero align=4
              f64x2.promote_low_f32x4
              f64x2.mul
              local.tee 27
              f64x2.extract_lane 0
              f32.demote_f64
              f32x4.splat
              local.get 27
              f64x2.extract_lane 1
              f32.demote_f64
              f32x4.replace_lane 1
              local.get 28
              local.get 4
              i32.const 8
              i32.add
              v128.load64_zero align=4
              f64x2.promote_low_f32x4
              f64x2.mul
              local.tee 27
              f64x2.extract_lane 0
              f32.demote_f64
              f32x4.replace_lane 2
              local.get 27
              f64x2.extract_lane 1
              f32.demote_f64
              f32x4.replace_lane 3
              v128.store align=4
            end
            local.get 4
            i32.const 128
            i32.store offset=36
          end
        end
        local.get 3
        i32.load offset=472
        local.set 10
      end
      local.get 0
      i32.load offset=8
      local.get 3
      i32.load offset=500
      local.set 4
      local.get 10
      i32.const 181
      i32.const 4
      call $fn_261
      local.set 11
      local.get 10
      i32.load offset=4
      local.set 8
      local.get 10
      local.get 11
      i32.const 176
      i32.add
      i32.store offset=4
      local.get 10
      i32.const 1160
      local.get 11
      local.get 8
      i32.sub
      call $fn_262
      local.set 9
      local.get 3
      i32.const 432
      i32.add
      local.tee 18
      local.set 12
      i32.const 0
      local.set 6
      i32.const 0
      local.set 8
      global.get 0
      i32.const 112
      i32.sub
      local.tee 7
      global.set 0
      local.get 11
      local.tee 5
      i64.const 0
      i64.store align=4
      local.get 5
      i32.const 8
      i32.add
      local.tee 19
      local.tee 11
      i64.const 0
      i64.store offset=4 align=4
      local.get 11
      i32.const 0
      i32.store
      local.get 11
      i64.const 0
      i64.store offset=12 align=4
      local.get 5
      i64.const 0
      i64.store offset=28 align=4
      local.get 5
      i32.const 36
      i32.add
      local.tee 20
      local.tee 11
      i64.const 0
      i64.store offset=4 align=4
      local.get 11
      i32.const 0
      i32.store
      local.get 11
      i64.const 0
      i64.store offset=12 align=4
      local.get 5
      i64.const 69784829952
      i64.store offset=132 align=4
      local.get 5
      v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
      v128.store offset=116 align=4
      local.get 5
      v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
      v128.store offset=100 align=4
      local.get 5
      i64.const 69784829952
      i64.store offset=92 align=4
      local.get 5
      v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
      v128.store offset=76 align=4
      local.get 5
      v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
      v128.store offset=60 align=4
      local.get 5
      i32.const 140
      i32.add
      local.tee 11
      i32.const 0
      i32.store offset=8
      local.get 11
      i64.const 0
      i64.store align=4
      local.get 11
      i64.const 0
      i64.store offset=16 align=4
      local.get 11
      i32.const 0
      i32.store offset=12
      local.get 11
      i64.const 0
      i64.store offset=24 align=4
      local.get 5
      i32.const 0
      i32.store offset=56
      local.get 5
      i32.const 0
      i32.store offset=172
      block (result i32)  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 4
            i32.eqz
            br_if 0 (;@4;)
            local.get 12
            local.get 7
            i32.const -64
            i32.sub
            i32.const 0
            call $fn_1534
            i32.eqz
            br_if 0 (;@4;)
            local.get 7
            f32.const 0x1p+0 (;=1;)
            local.get 7
            f32.load offset=64
            f32.div
            f32.store offset=104
            local.get 7
            f32.const 0x1p+0 (;=1;)
            local.get 7
            f32.load offset=68
            f32.div
            f32.store offset=108
            local.get 7
            local.get 7
            i64.load offset=104 align=4
            i64.store offset=8
            f32.const -0x1p+0 (;=-1;)
            local.set 25
            block  ;; label = @5
              local.get 7
              f32.load offset=12
              local.tee 24
              local.get 7
              f32.load offset=8
              local.tee 22
              local.get 22
              local.get 24
              f32.gt
              select
              local.tee 24
              f32.const 0x1p+0 (;=1;)
              f32.ge
              br_if 0 (;@5;)
              local.get 24
              f32.const 0x0p+0 (;=0;)
              f32.le
              br_if 0 (;@5;)
              local.get 24
              local.get 24
              f32.sub
              local.tee 22
              local.get 22
              f32.ne
              br_if 0 (;@5;)
              f32.const 0x0p+0 (;=0;)
              f32.const -0x1p-1 (;=-0.5;)
              local.get 24
              call $via_image_encode_to_bytes_797
              f32.sub
              local.tee 22
              local.get 22
              f32.const 0x0p+0 (;=0;)
              f32.lt
              select
              local.tee 22
              f32.const -0x1p+0 (;=-1;)
              local.get 22
              local.get 22
              f32.sub
              local.tee 22
              local.get 22
              f32.eq
              select
              local.set 25
            end
            local.get 25
            local.tee 22
            f32.const 0x0p+0 (;=0;)
            f32.le
            br_if 0 (;@4;)
            local.get 4
            i32.const 1
            i32.eq
            br_if 1 (;@3;)
            local.get 4
            local.set 6
            local.get 22
            local.set 23
          end
          local.get 23
          f32.floor
          local.tee 22
          f32.const 0x1.fffffep+30 (;=2.14748e+09;)
          local.get 22
          f32.const 0x1.fffffep+30 (;=2.14748e+09;)
          f32.lt
          select
          local.tee 22
          f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
          local.get 22
          f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
          f32.gt
          select
          local.set 25
          local.get 6
          i32.const 2
          i32.eq
          br 1 (;@2;)
        end
        local.get 22
        f64.promote_f32
        f64.const 0x1p-1 (;=0.5;)
        f64.add
        f64.floor
        f32.demote_f64
        local.tee 23
        f32.const 0x1.fffffep+30 (;=2.14748e+09;)
        local.get 23
        f32.const 0x1.fffffep+30 (;=2.14748e+09;)
        f32.lt
        select
        local.tee 23
        f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
        local.get 23
        f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
        f32.gt
        select
        local.set 25
        local.get 22
        local.set 23
        i32.const 0
      end
      local.set 17
      local.get 23
      local.get 25
      i32.trunc_sat_f32_s
      local.tee 14
      f32.convert_i32_s
      f32.sub
      local.set 22
      block  ;; label = @2
        block (result i32)  ;; label = @3
          block  ;; label = @4
            local.get 14
            i32.eqz
            if  ;; label = @5
              local.get 5
              i32.load offset=144
              br_if 1 (;@4;)
              local.get 9
              local.get 9
              local.get 9
              i32.load
              i32.load offset=80
              call_indirect (type 1)
              local.get 11
              i32.const 0
              local.get 9
              i32.load
              i32.load offset=88
              call_indirect (type 8)
              drop
              local.get 5
              local.get 5
              i32.const 152
              i32.add
              local.get 5
              i32.load offset=144
              local.get 5
              i32.load offset=148
              call $fn_628
              br 1 (;@4;)
            end
            local.get 14
            i32.const 0
            i32.le_s
            br_if 0 (;@4;)
            i32.const 1
            br 1 (;@3;)
          end
          local.get 17
          i32.eqz
          local.get 22
          f32.const 0x0p+0 (;=0;)
          f32.gt
          i32.eqz
          i32.or
          br_if 1 (;@2;)
          i32.const 0
        end
        local.set 10
        block  ;; label = @3
          local.get 9
          local.get 9
          i32.load
          i32.load offset=64
          call_indirect (type 1)
          local.tee 12
          if  ;; label = @4
            local.get 12
            i32.const 0
            call $fn_468
            br 1 (;@3;)
          end
          local.get 9
          i32.const 20
          i32.add
          local.get 9
          v128.load32_zero offset=28
          v128.load32_lane 3
          local.set 27
          local.get 7
          i32.const -64
          i32.sub
          local.tee 4
          local.get 9
          i32.load offset=24
          i32.store offset=16
          local.get 4
          local.get 27
          v128.store align=4
          global.get 0
          i32.const 48
          i32.sub
          local.tee 6
          global.set 0
          local.get 6
          local.get 4
          i32.load offset=16
          i32.store offset=44
          local.get 6
          local.get 4
          i64.load offset=8 align=4
          i64.store offset=36 align=4
          local.get 6
          local.get 4
          i64.load align=4
          local.tee 26
          i64.store offset=28 align=4
          local.get 6
          i32.const 8
          i32.add
          local.tee 4
          i32.const 1855916
          local.get 26
          i64.const 4294967295
          i64.and
          i64.const 7092432121842630656
          i64.or
          i32.const 20
          call $fn_961
          local.get 4
          i32.const 3677
          local.get 6
          i32.const 4
          i32.add
          call $fn_1207
          i32.eqz
          if  ;; label = @4
            local.get 6
            i32.const 0
            i32.store offset=4
          end
          local.get 6
          i32.load offset=4
          local.set 12
          local.get 6
          i32.const 48
          i32.add
          global.set 0
          local.get 12
          br_if 0 (;@3;)
          i32.const 0
          local.set 12
          global.get 0
          i32.const 32
          i32.sub
          local.tee 6
          global.set 0
          local.get 6
          i32.const 0
          i32.store offset=8
          local.get 6
          i64.const 0
          i64.store align=4
          local.get 6
          i64.const 0
          i64.store offset=16 align=4
          local.get 6
          i32.const 0
          i32.store offset=12
          local.get 6
          i64.const 0
          i64.store offset=24 align=4
          block  ;; label = @4
            local.get 9
            i32.const 0
            local.get 6
            i32.const 0
            local.get 9
            i32.load
            i32.load offset=88
            call_indirect (type 8)
            i32.eqz
            br_if 0 (;@4;)
            call $fn_5118
            local.set 13
            global.get 0
            i32.const 32
            i32.sub
            local.tee 15
            global.set 0
            local.get 15
            i64.const 0
            i64.store offset=4 align=4
            local.get 15
            i32.const 12
            i32.add
            local.tee 16
            i64.const 0
            i64.store offset=4 align=4
            local.get 16
            i32.const 0
            i32.store
            local.get 16
            i64.const 0
            i64.store offset=12 align=4
            local.get 6
            local.get 15
            i32.const 4
            i32.add
            local.tee 4
            call $fn_1203
            if  ;; label = @5
              local.get 4
              local.get 13
              i32.const 1
              call $fn_1727
              local.set 8
            end
            local.get 16
            call $fn_211
            drop
            local.get 15
            i32.const 32
            i32.add
            global.set 0
            local.get 8
            local.tee 4
            i32.eqz
            br_if 0 (;@4;)
            i32.const 56
            call $allocate_or_abort_207
            local.set 12
            local.get 9
            i32.const 20
            i32.add
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 9
            i32.load offset=28
            local.tee 8
            i32x4.replace_lane 0
            v128.load32_lane 3
            local.set 27
            local.get 12
            local.get 9
            i32.load offset=24
            i32.store offset=48
            local.get 12
            local.get 27
            v128.store offset=32 align=4
            local.get 12
            i32.const 942960
            i32.store
            local.get 12
            i64.const 0
            i64.store offset=4 align=4
            local.get 12
            i32.const 12
            i32.add
            i32.const 1855916
            local.get 8
            i64.extend_i32_u
            i64.const 7092432121842630656
            i64.or
            i32.const 20
            call $fn_961
            local.get 12
            local.get 4
            i32.store offset=52
            local.get 4
            i32.const 1
            call $fn_468
            local.get 12
            i32.const 0
            call $fn_1206
            local.get 9
            local.get 9
            i32.load
            i32.load offset=112
            call_indirect (type 0)
            local.get 4
            local.set 12
          end
          local.get 6
          call $fn_246
          local.get 6
          i32.const 32
          i32.add
          global.set 0
        end
        local.get 5
        i32.load offset=172
        local.set 4
        local.get 5
        local.get 12
        i32.store offset=172
        local.get 4
        if (result i32)  ;; label = @3
          local.get 4
          i32.const 0
          call $via_image_make_copy_with_default_mipmaps_287
          local.get 5
          i32.load offset=172
        else
          local.get 12
        end
        i32.eqz
        if  ;; label = @3
          local.get 5
          i32.load offset=144
          br_if 1 (;@2;)
          local.get 9
          local.get 9
          local.get 9
          i32.load
          i32.load offset=80
          call_indirect (type 1)
          local.get 11
          i32.const 0
          local.get 9
          i32.load
          i32.load offset=88
          call_indirect (type 8)
          drop
          local.get 5
          local.get 5
          i32.const 152
          i32.add
          local.get 5
          i32.load offset=144
          local.get 5
          i32.load offset=148
          call $fn_628
          br 1 (;@2;)
        end
        local.get 7
        i64.const 0
        i64.store offset=64
        local.get 7
        i32.const 72
        i32.add
        local.tee 8
        i64.const 0
        i64.store offset=4 align=4
        local.get 8
        i32.const 0
        i32.store
        local.get 8
        i64.const 0
        i64.store offset=12 align=4
        block  ;; label = @3
          block  ;; label = @4
            local.get 10
            if  ;; label = @5
              local.get 5
              i32.load offset=172
              local.get 14
              i32.const 1
              i32.sub
              local.get 7
              i32.const -64
              i32.sub
              call $fn_1201
              i32.eqz
              br_if 1 (;@4;)
              local.get 5
              local.get 7
              i64.load offset=64
              i64.store align=4
              local.get 19
              local.get 8
              call $fn_360
              local.get 5
              local.get 7
              i64.load offset=84 align=4
              i64.store offset=20 align=4
            end
            local.get 17
            i32.eqz
            br_if 1 (;@3;)
            local.get 5
            i32.load offset=172
            local.get 14
            local.get 7
            i32.const -64
            i32.sub
            call $fn_1201
            i32.eqz
            br_if 1 (;@3;)
            local.get 5
            local.get 7
            i64.load offset=64
            i64.store offset=28 align=4
            local.get 20
            local.get 8
            call $fn_360
            local.get 7
            i64.load offset=84 align=4
            local.set 26
            local.get 5
            local.get 22
            f32.store offset=56
            local.get 5
            local.get 26
            i64.store offset=48 align=4
            local.get 9
            i32.load offset=20
            local.set 6
            local.get 9
            i32.load offset=24
            local.set 4
            local.get 7
            i64.const 69784829952
            i64.store offset=48
            local.get 7
            v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
            v128.store offset=32
            local.get 7
            v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
            v128.store offset=16
            local.get 7
            i32.const 16
            i32.add
            local.get 26
            i32.wrap_i64
            f32.convert_i32_s
            local.get 6
            f32.convert_i32_s
            f32.div
            local.get 26
            i64.const 32
            i64.shr_u
            i32.wrap_i64
            f32.convert_i32_s
            local.get 4
            f32.convert_i32_s
            f32.div
            call $fn_462
            local.get 5
            local.get 7
            i64.load offset=48
            i64.store offset=132 align=4
            local.get 5
            local.get 7
            v128.load offset=32
            v128.store offset=116 align=4
            local.get 5
            local.get 7
            v128.load offset=16
            v128.store offset=100 align=4
            br 1 (;@3;)
          end
          local.get 5
          i32.load offset=144
          br_if 0 (;@3;)
          local.get 9
          local.get 9
          local.get 9
          i32.load
          i32.load offset=80
          call_indirect (type 1)
          local.get 11
          i32.const 0
          local.get 9
          i32.load
          i32.load offset=88
          call_indirect (type 8)
          drop
          local.get 5
          local.get 5
          i32.const 152
          i32.add
          local.get 5
          i32.load offset=144
          local.get 5
          i32.load offset=148
          call $fn_628
        end
        local.get 8
        call $fn_211
        drop
      end
      local.get 9
      i32.load offset=20
      local.set 11
      local.get 9
      i32.load offset=24
      local.set 8
      local.get 5
      i32.load offset=20
      local.set 6
      local.get 5
      i32.load offset=24
      local.set 4
      local.get 7
      i64.const 69784829952
      i64.store offset=96
      local.get 7
      v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
      v128.store offset=80
      local.get 7
      v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
      v128.store offset=64
      local.get 7
      i32.const -64
      i32.sub
      local.get 6
      f32.convert_i32_s
      local.get 11
      f32.convert_i32_s
      f32.div
      local.get 4
      f32.convert_i32_s
      local.get 8
      f32.convert_i32_s
      f32.div
      call $fn_462
      local.get 5
      local.get 7
      i64.load offset=96
      i64.store offset=92 align=4
      local.get 5
      local.get 7
      v128.load offset=80
      v128.store offset=76 align=4
      local.get 5
      local.get 7
      v128.load offset=64
      v128.store offset=60 align=4
      local.get 7
      i32.const 112
      i32.add
      global.set 0
      local.get 5
      i32.const 0
      local.get 5
      i32.load
      select
      local.tee 13
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i64.const 0
      i64.store offset=336
      local.get 3
      i32.const 344
      i32.add
      local.tee 9
      local.tee 4
      i64.const 0
      i64.store offset=4 align=4
      local.get 4
      i32.const 0
      i32.store
      local.get 4
      i64.const 0
      i64.store offset=12 align=4
      local.get 3
      i64.const 69784829952
      i64.store offset=396 align=4
      local.get 3
      v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
      v128.store offset=380 align=4
      local.get 3
      i32.const 0
      i32.store offset=416
      local.get 3
      v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
      v128.store offset=364 align=4
      local.get 3
      local.get 13
      i64.load align=4
      i64.store offset=160
      local.get 13
      i32.load offset=8
      local.tee 4
      if  ;; label = @2
        local.get 4
        i32.const 1
        i32.atomic.rmw.add
        drop
      end
      local.get 3
      i32.const 168
      i32.add
      local.tee 6
      local.get 4
      i32.store
      local.get 6
      local.get 13
      i64.load offset=12 align=4
      i64.store offset=4 align=4
      local.get 3
      local.get 13
      i64.load offset=20 align=4
      i64.store offset=180 align=4
      local.get 3
      local.get 13
      v128.load offset=68 align=4
      v128.store offset=196 align=4
      local.get 3
      local.get 13
      v128.load offset=84 align=4
      v128.store offset=212 align=4
      local.get 3
      local.get 13
      i64.load offset=60 align=4
      i64.store offset=188 align=4
      local.get 3
      local.get 3
      i64.load offset=160
      i64.store offset=336
      local.get 9
      local.get 6
      call $fn_390
      local.get 3
      local.get 3
      v128.load offset=196 align=4
      v128.store offset=372 align=4
      local.get 3
      local.get 3
      v128.load offset=212 align=4
      v128.store offset=388 align=4
      local.get 3
      local.get 3
      v128.load offset=180 align=4
      v128.store offset=356 align=4
      local.get 6
      call $fn_211
      drop
      local.get 2
      i32.load8_u offset=121
      local.set 11
      local.get 3
      i64.const 69784829952
      i64.store offset=320
      local.get 3
      v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
      v128.store offset=304
      local.get 3
      v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
      v128.store offset=288
      local.get 3
      i32.const 288
      i32.add
      local.tee 8
      local.get 3
      i32.const 364
      i32.add
      local.tee 6
      local.get 18
      call $fn_406
      block  ;; label = @2
        local.get 3
        i32.load8_u offset=484
        br_if 0 (;@2;)
        local.get 2
        i32.load8_u offset=120
        i32.const 1
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        i32.load offset=500
        local.set 4
        block  ;; label = @3
          local.get 3
          i32.load offset=496
          local.tee 10
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 3
          i32.load offset=324
          local.tee 5
          i32.const 128
          i32.and
          if  ;; label = @4
            local.get 3
            local.get 8
            call $fn_252
            local.tee 5
            i32.store offset=324
          end
          i32.const 1
          local.set 10
          local.get 5
          i32.const 14
          i32.and
          br_if 0 (;@3;)
          local.get 3
          f32.load offset=296
          local.tee 22
          local.get 22
          i32.trunc_sat_f32_s
          f32.convert_i32_s
          f32.ne
          br_if 0 (;@3;)
          local.get 3
          f32.load offset=308
          local.tee 22
          local.get 22
          i32.trunc_sat_f32_s
          f32.convert_i32_s
          f32.ne
          br_if 0 (;@3;)
          i32.const 0
          local.set 10
        end
        local.get 3
        local.get 4
        i32.store offset=500
        local.get 3
        local.get 10
        i32.store offset=496
        local.get 3
        i64.const 0
        i64.store offset=488
        local.get 3
        i32.const 0
        i32.store8 offset=484
        local.get 3
        i32.const 0
        i32.store offset=480
      end
      local.get 3
      i32.const 160
      i32.add
      local.get 2
      local.get 1
      local.get 6
      call $fn_1737
      local.get 3
      i32.load8_u offset=284
      local.tee 21
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 3
        i32.const 336
        i32.add
        local.get 3
        i32.load offset=472
        local.get 3
        i32.const 480
        i32.add
        local.get 0
        i32.load offset=36
        local.get 0
        i32.load offset=40
        call $fn_5831
        local.get 3
        i64.const 0
        i64.store offset=160
        i32.const 0
        local.set 10
        local.get 3
        i32.const 168
        i32.add
        local.tee 12
        local.tee 4
        i64.const 0
        i64.store offset=4 align=4
        local.get 4
        i32.const 0
        i32.store
        local.get 4
        i64.const 0
        i64.store offset=12 align=4
        local.get 3
        i32.const 0
        i32.store offset=240
        local.get 3
        i64.const 69784829952
        i64.store offset=220 align=4
        local.get 3
        v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
        v128.store offset=204 align=4
        local.get 3
        v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
        v128.store offset=188 align=4
        local.get 13
        f32.load offset=56
        local.tee 22
        f32.const 0x0p+0 (;=0;)
        f32.gt
        if  ;; label = @3
          local.get 3
          local.get 13
          i64.load offset=28 align=4
          i64.store offset=80
          local.get 13
          i32.load offset=36
          local.tee 4
          if  ;; label = @4
            local.get 4
            i32.const 1
            i32.atomic.rmw.add
            drop
          end
          local.get 3
          i32.const 88
          i32.add
          local.tee 6
          local.get 4
          i32.store
          local.get 6
          local.get 13
          i64.load offset=40 align=4
          i64.store offset=4 align=4
          local.get 3
          local.get 13
          i64.load offset=48 align=4
          i64.store offset=100 align=4
          local.get 3
          local.get 13
          v128.load offset=108 align=4
          v128.store offset=116 align=4
          local.get 3
          local.get 13
          v128.load offset=124 align=4
          v128.store offset=132 align=4
          local.get 3
          local.get 13
          i64.load offset=100 align=4
          i64.store offset=108 align=4
          local.get 3
          local.get 3
          i64.load offset=80
          i64.store offset=160
          local.get 12
          local.get 6
          call $fn_390
          local.get 3
          local.get 3
          i64.load offset=100 align=4
          i64.store offset=180 align=4
          local.get 3
          local.get 3
          i64.load offset=140 align=4
          i64.store offset=220 align=4
          local.get 3
          local.get 3
          v128.load offset=124 align=4
          v128.store offset=204 align=4
          local.get 3
          local.get 3
          v128.load offset=108 align=4
          v128.store offset=188 align=4
          local.get 6
          call $fn_211
          drop
          local.get 3
          i32.load offset=472
          local.tee 6
          local.set 5
          i32.const 0
          local.get 6
          i32.load offset=4
          local.tee 10
          i32.sub
          i32.const 3
          i32.and
          local.tee 4
          i32.const 396
          i32.or
          local.get 6
          i32.load offset=8
          local.get 10
          i32.sub
          i32.gt_u
          if  ;; label = @4
            local.get 6
            i32.const 396
            i32.const 4
            call $fn_232
            local.get 3
            i32.load offset=472
            local.set 5
            i32.const 0
            local.get 6
            i32.load offset=4
            local.tee 10
            i32.sub
            i32.const 3
            i32.and
            local.set 4
          end
          local.get 6
          local.get 4
          local.get 10
          i32.add
          local.tee 10
          i32.const 396
          i32.add
          i32.store offset=4
          local.get 10
          local.get 22
          f32.store offset=392
          local.get 10
          local.get 3
          i32.load offset=180
          f32.convert_i32_s
          local.get 3
          i32.load offset=356
          f32.convert_i32_s
          f32.div
          f32.store offset=384
          local.get 10
          local.get 3
          i32.load offset=184
          f32.convert_i32_s
          local.get 3
          i32.load offset=360
          f32.convert_i32_s
          f32.div
          f32.store offset=388
          local.get 3
          i32.const 160
          i32.add
          local.get 5
          local.get 3
          i32.const 480
          i32.add
          local.get 0
          i32.load offset=36
          local.get 0
          i32.load offset=40
          call $fn_5831
          local.get 3
          i32.load offset=476
          i32.const 222
          local.get 10
          call $via_image_encode_to_bytes_227
        end
        local.get 3
        local.get 0
        i32.load offset=36
        local.tee 8
        i32.const 3
        i32.eq
        local.get 0
        i32.load offset=40
        local.tee 6
        i32.const 3
        i32.eq
        i32.and
        i32.store8 offset=79
        local.get 3
        local.get 0
        i32.store offset=72
        local.get 3
        local.get 3
        i32.const 476
        i32.add
        local.tee 4
        i32.store offset=68
        local.get 3
        local.get 3
        i32.const 79
        i32.add
        i32.store offset=64
        local.get 3
        local.get 1
        i32.store offset=56
        local.get 3
        local.get 0
        i32.store offset=44
        local.get 3
        i32.load offset=348
        local.set 5
        local.get 3
        local.get 3
        i32.const 480
        i32.add
        i32.store offset=60
        local.get 3
        local.get 3
        i32.const 472
        i32.add
        i32.store offset=52
        local.get 3
        local.get 4
        i32.store offset=48
        local.get 3
        local.get 3
        i32.const 336
        i32.add
        i32.store offset=40
        local.get 3
        i32.load8_u offset=484
        local.set 4
        block  ;; label = @3
          block  ;; label = @4
            local.get 5
            i32.const 4
            i32.eq
            local.get 5
            i32.const 6
            i32.eq
            i32.or
            local.tee 0
            i32.eqz
            br_if 0 (;@4;)
            local.get 4
            i32.const 1
            i32.and
            br_if 0 (;@4;)
            local.get 3
            i32.load offset=496
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 3
            i32.load offset=500
            i32.const 2
            i32.eq
            br_if 0 (;@4;)
            local.get 8
            br_if 0 (;@4;)
            local.get 6
            br_if 0 (;@4;)
            i32.const 0
            local.set 8
            block  ;; label = @5
              local.get 1
              f32.load offset=36
              local.tee 24
              local.get 1
              f32.load offset=44
              local.tee 25
              f32.lt
              i32.eqz
              br_if 0 (;@5;)
              local.get 1
              f32.load offset=40
              local.tee 23
              local.get 1
              f32.load offset=48
              local.tee 22
              f32.lt
              i32.eqz
              br_if 0 (;@5;)
              local.get 3
              local.get 22
              f32.store offset=100
              local.get 3
              local.get 25
              f32.store offset=96
              local.get 3
              local.get 23
              f32.store offset=84
              local.get 3
              local.get 24
              f32.store offset=80
              local.get 3
              local.get 22
              f32.store offset=108
              local.get 3
              local.get 24
              f32.store offset=104
              local.get 3
              local.get 23
              f32.store offset=92
              local.get 3
              local.get 25
              f32.store offset=88
              local.get 3
              i32.const 4
              i32.store offset=508
              local.get 3
              local.get 3
              i32.const 80
              i32.add
              local.tee 0
              i64.extend_i32_u
              i64.const 17179869184
              i64.or
              local.tee 26
              i64.store offset=16
              local.get 3
              local.get 26
              i64.store offset=24
              local.get 3
              local.get 0
              i32.store offset=504
              local.get 3
              local.get 3
              i64.load offset=504 align=4
              i64.store offset=8
              local.get 3
              i32.const 432
              i32.add
              local.get 3
              i32.const 16
              i32.add
              local.get 3
              i32.const 8
              i32.add
              call $fn_362
              local.get 3
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=24 align=8
              local.get 3
              i32.const 4
              i32.store offset=508
              local.get 3
              local.get 0
              i32.store offset=504
              local.get 3
              local.get 3
              i64.load offset=504 align=4
              i64.store
              local.get 3
              i32.const 24
              i32.add
              local.get 3
              call $fn_1954
              drop
              i32.const 1
              local.set 8
              local.get 3
              f32.load offset=24
              local.tee 22
              f32.const 0x1.fffcp+14 (;=32767;)
              f32.gt
              br_if 0 (;@5;)
              local.get 22
              f32.const -0x1p+15 (;=-32768;)
              f32.lt
              br_if 0 (;@5;)
              local.get 22
              i32.reinterpret_f32
              i32.const 2147483647
              i32.and
              i32.const 2139095039
              i32.gt_u
              br_if 0 (;@5;)
              local.get 3
              f32.load offset=28
              local.tee 22
              f32.const 0x1.fffcp+14 (;=32767;)
              f32.gt
              br_if 0 (;@5;)
              local.get 22
              f32.const -0x1p+15 (;=-32768;)
              f32.lt
              br_if 0 (;@5;)
              local.get 22
              i32.reinterpret_f32
              i32.const 2147483647
              i32.and
              i32.const 2139095039
              i32.gt_u
              br_if 0 (;@5;)
              local.get 3
              f32.load offset=32
              local.tee 22
              f32.const 0x1.fffcp+14 (;=32767;)
              f32.gt
              br_if 0 (;@5;)
              local.get 22
              f32.const -0x1p+15 (;=-32768;)
              f32.lt
              br_if 0 (;@5;)
              local.get 22
              i32.reinterpret_f32
              i32.const 2147483647
              i32.and
              i32.const 2139095039
              i32.gt_u
              br_if 0 (;@5;)
              local.get 3
              f32.load offset=36
              local.tee 22
              f32.const 0x1.fffcp+14 (;=32767;)
              f32.gt
              local.get 22
              f32.const -0x1p+15 (;=-32768;)
              f32.lt
              i32.or
              local.get 22
              i32.reinterpret_f32
              i32.const 2147483647
              i32.and
              i32.const 2139095039
              i32.gt_u
              i32.or
              local.set 8
            end
            i32.const 45
            local.set 1
            block  ;; label = @5
              local.get 11
              i32.const 1
              i32.and
              br_if 0 (;@5;)
              local.get 2
              i32.load8_u offset=120
              i32.const 1
              i32.and
              i32.eqz
              br_if 0 (;@5;)
              local.get 3
              i64.const 69784829952
              i64.store offset=112
              local.get 3
              v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
              v128.store offset=96
              local.get 3
              v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
              v128.store offset=80
              local.get 3
              i32.const 80
              i32.add
              local.get 2
              local.get 2
              i32.const 40
              i32.add
              call $fn_406
              local.get 3
              i32.load offset=116
              local.tee 2
              i32.const 192
              i32.and
              i32.const 128
              i32.eq
              if  ;; label = @6
                local.get 3
                i32.const 15
                i32.const 15
                i32.const 15
                i32.const 192
                local.get 3
                f32.load offset=112
                f32.const 0x1p+0 (;=1;)
                f32.ne
                select
                local.get 3
                f32.load offset=108
                f32.const 0x0p+0 (;=0;)
                f32.ne
                select
                local.get 3
                f32.load offset=104
                f32.const 0x0p+0 (;=0;)
                f32.ne
                select
                local.tee 2
                i32.store offset=116
              end
              local.get 2
              i32.const 8
              i32.and
              br_if 0 (;@5;)
              local.get 3
              i32.load offset=324
              local.tee 2
              i32.const 192
              i32.and
              i32.const 128
              i32.eq
              if  ;; label = @6
                local.get 3
                i32.const 15
                i32.const 15
                i32.const 15
                i32.const 192
                local.get 3
                f32.load offset=320
                f32.const 0x1p+0 (;=1;)
                f32.ne
                select
                local.get 3
                f32.load offset=316
                f32.const 0x0p+0 (;=0;)
                f32.ne
                select
                local.get 3
                f32.load offset=312
                f32.const 0x0p+0 (;=0;)
                f32.ne
                select
                local.tee 2
                i32.store offset=324
              end
              local.get 2
              i32.const 8
              i32.and
              br_if 0 (;@5;)
              i32.const 46
              i32.const 45
              local.get 3
              f32.load offset=300
              f32.const 0x0p+0 (;=0;)
              f32.eq
              select
              local.set 1
            end
            local.get 3
            i32.load offset=476
            i32.const 204
            local.get 1
            local.get 8
            select
            local.get 3
            i32.load offset=404
            call $via_image_encode_to_bytes_227
            local.get 5
            i32.const 6
            i32.eq
            if  ;; label = @5
              local.get 3
              i32.load offset=476
              i32.const 11
              i32.const 0
              call $via_image_encode_to_bytes_227
            end
            br 1 (;@3;)
          end
          block  ;; label = @4
            local.get 0
            local.get 4
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            local.get 8
            br_if 0 (;@4;)
            local.get 6
            br_if 0 (;@4;)
            local.get 3
            i32.load offset=476
            i32.const 205
            local.get 3
            i32.load offset=404
            call $via_image_encode_to_bytes_227
            local.get 5
            i32.const 6
            i32.eq
            if  ;; label = @5
              local.get 3
              i32.load offset=476
              i32.const 11
              i32.const 0
              call $via_image_encode_to_bytes_227
            end
            br 1 (;@3;)
          end
          i32.const 0
          local.get 3
          i32.load offset=472
          local.tee 0
          i32.load offset=4
          local.tee 8
          i32.sub
          i32.const 3
          i32.and
          local.tee 2
          i32.const 960
          i32.or
          local.get 0
          i32.load offset=8
          local.get 8
          i32.sub
          i32.gt_u
          if  ;; label = @4
            local.get 0
            i32.const 960
            i32.const 4
            call $fn_232
            i32.const 0
            local.get 0
            i32.load offset=4
            local.tee 8
            i32.sub
            i32.const 3
            i32.and
            local.set 2
          end
          local.get 0
          local.get 2
          local.get 8
          i32.add
          local.tee 0
          i32.const 960
          i32.add
          i32.store offset=4
          local.get 3
          local.get 0
          i32.store offset=504
          local.get 3
          local.get 3
          i32.const -64
          i32.sub
          local.tee 2
          i32.store offset=32
          local.get 3
          local.get 3
          i32.const 504
          i32.add
          local.tee 1
          i32.store offset=28
          local.get 3
          local.get 3
          i32.const 476
          i32.add
          local.tee 0
          i32.store offset=24
          local.get 3
          local.get 2
          i32.store offset=96
          local.get 3
          local.get 3
          i32.const 24
          i32.add
          i32.store offset=92
          local.get 3
          local.get 0
          i32.store offset=88
          local.get 3
          local.get 1
          i32.store offset=84
          local.get 3
          local.get 3
          i32.const 480
          i32.add
          i32.store offset=80
          local.get 3
          i32.const 80
          i32.add
          local.tee 0
          local.get 3
          i32.const 336
          i32.add
          call $fn_5830
          local.get 10
          if  ;; label = @4
            local.get 3
            i32.load offset=476
            i32.const 223
            local.get 10
            call $via_image_encode_to_bytes_227
            local.get 0
            local.get 3
            i32.const 160
            i32.add
            call $fn_5830
            local.get 3
            i32.load offset=476
            i32.const 224
            local.get 10
            call $via_image_encode_to_bytes_227
          end
        end
        local.get 3
        i32.load offset=44
        local.set 4
        local.get 3
        i32.load offset=40
        local.tee 1
        i32.load offset=8
        local.set 8
        block  ;; label = @3
          local.get 1
          i32.load offset=12
          local.tee 0
          i32.const 29
          i32.le_u
          if  ;; label = @4
            local.get 1
            i32.load offset=16
            local.set 2
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    i32.const 1
                    local.get 0
                    i32.shl
                    i32.const 1064304637
                    i32.and
                    i32.eqz
                    if  ;; label = @9
                      local.get 4
                      i32.load8_u offset=60
                      i32.const 1
                      i32.ne
                      br_if 1 (;@8;)
                    end
                    local.get 3
                    i32.load offset=60
                    i32.load8_u offset=4
                    i32.eqz
                    br_if 3 (;@5;)
                    i32.const 3
                    local.set 0
                    local.get 3
                    i32.load offset=48
                    i32.load
                    local.set 1
                    local.get 2
                    i32.const 3
                    i32.ne
                    br_if 1 (;@7;)
                    i32.const 3
                    local.set 2
                    br 2 (;@6;)
                  end
                  local.get 3
                  i32.load offset=48
                  i32.load
                  local.get 3
                  i32.load offset=52
                  i32.load
                  local.get 3
                  i32.load offset=56
                  i32.const 16
                  i32.add
                  call $fn_5961
                  local.get 3
                  i32.load offset=56
                  i32.load offset=12
                  local.set 8
                  i32.const 3
                  local.set 2
                  local.get 3
                  i32.load offset=60
                  i32.load8_u offset=4
                  i32.const 1
                  i32.ne
                  br_if 2 (;@5;)
                  local.get 3
                  i32.load offset=48
                  i32.load
                  local.set 1
                  i32.const 3
                  local.set 0
                  br 1 (;@6;)
                end
                i32.const 3
                i32.const 5
                local.get 4
                i32.load8_u offset=61
                select
                local.set 0
              end
              local.get 1
              local.get 0
              i32.const 0
              call $via_image_encode_to_bytes_227
            end
            local.get 4
            i32.load8_u offset=60
            i32.eqz
            if  ;; label = @5
              local.get 3
              i32.load offset=56
              local.set 4
              i32.const 0
              local.get 3
              i32.load offset=52
              i32.load
              local.tee 6
              i32.load offset=4
              local.tee 0
              i32.sub
              i32.const 3
              i32.and
              local.tee 1
              i32.const 132
              i32.or
              local.get 6
              i32.load offset=8
              local.get 0
              i32.sub
              i32.gt_u
              if  ;; label = @6
                local.get 6
                i32.const 132
                i32.const 4
                call $fn_232
                i32.const 0
                local.get 6
                i32.load offset=4
                local.tee 0
                i32.sub
                i32.const 3
                i32.and
                local.set 1
              end
              local.get 6
              local.get 0
              local.get 1
              i32.add
              local.tee 0
              i32.const 132
              i32.add
              i32.store offset=4
              local.get 0
              local.get 8
              local.get 2
              local.get 4
              i32.load offset=12
              i32.const 2
              call $fn_428
              local.get 3
              i32.load offset=48
              i32.load
              call $via_image_encode_to_bytes_983
            end
            br 1 (;@3;)
          end
          unreachable
        end
        local.get 12
        call $fn_211
        drop
      end
      local.get 9
      call $fn_211
      drop
    end
    local.get 3
    i32.const 512
    i32.add
    global.set 0
    local.get 21)
  ;; Function 10839
  ;; Public source: SkImageShader::onIsAImage(SkMatrix*, SkTileMode*) const | src/shaders/SkImageShader.cpp | match: exact
  ;; Initial table slot: 1170
  (func $fn_10839 (type 5) (param i32 i32 i32) (result i32)
    local.get 1
    if  ;; label = @1
      local.get 1
      i32.const 908636
      v128.load align=4
      v128.store align=4
      local.get 1
      i32.const 908668
      i64.load align=4
      i64.store offset=32 align=4
      local.get 1
      i32.const 908652
      v128.load align=4
      v128.store offset=16 align=4
    end
    local.get 2
    if  ;; label = @1
      local.get 2
      local.get 0
      i32.load offset=36
      i32.store
      local.get 2
      local.get 0
      i32.load offset=40
      i32.store offset=4
    end
    local.get 0
    i32.load offset=8)
  ;; Function 10840
  ;; Public source: SkImageShader::isOpaque() const | src/shaders/SkImageShader.cpp | match: exact
  ;; Initial table slot: 1167
  (func $fn_10840 (type 1) (param i32) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=8
      i32.load offset=16
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=36
      i32.const 3
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=40
      i32.const 3
      i32.ne
      local.set 1
    end
    local.get 1)
  ;; Function 10841
  ;; Public source: SkImageShader::flatten(SkWriteBuffer&) const | src/shaders/SkImageShader.cpp | match: exact
  ;; Initial table slot: 1166
  (func $fn_10841 (type 2) (param i32 i32)
    local.get 1
    local.get 0
    i32.load offset=36
    local.get 1
    i32.load
    i32.load offset=36
    call_indirect (type 2)
    local.get 1
    local.get 0
    i32.load offset=40
    local.get 1
    i32.load
    i32.load offset=36
    call_indirect (type 2)
    local.get 1
    local.get 0
    i32.const 12
    i32.add
    local.get 1
    i32.load
    i32.load offset=96
    call_indirect (type 2)
    local.get 1
    local.get 0
    i32.load offset=8
    local.get 1
    i32.load
    i32.load offset=108
    call_indirect (type 2)
    local.get 1
    local.get 0
    i32.load8_u offset=60
    local.get 1
    i32.load
    i32.load offset=16
    call_indirect (type 2))
  ;; Function 10842
  ;; Initial table slot: 1161
  (func $fn_10842 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 112
    i32.sub
    local.tee 2
    global.set 0
    local.get 1
    call $fn_269
    local.tee 4
    i32.const 4
    i32.ge_u
    if  ;; label = @1
      local.get 1
      i32.load8_u offset=97
      i32.eqz
      if  ;; label = @2
        local.get 1
        i32.const 1
        i32.store8 offset=97
        local.get 1
        local.get 1
        i32.load offset=4
        i32.store
      end
    end
    local.get 1
    i32.load8_u offset=97
    local.set 5
    local.get 1
    call $fn_269
    local.tee 6
    i32.const 4
    i32.ge_u
    if  ;; label = @1
      local.get 1
      i32.load8_u offset=97
      i32.eqz
      if  ;; label = @2
        local.get 1
        i32.const 1
        i32.store8 offset=97
        local.get 1
        local.get 1
        i32.load offset=4
        i32.store
      end
    end
    local.get 1
    i32.load8_u offset=97
    local.set 7
    local.get 2
    i32.const 0
    i32.store8 offset=72
    local.get 2
    i32.const 0
    i32.store offset=68
    local.get 2
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=76 align=4
    block  ;; label = @1
      local.get 1
      i32.load offset=24
      i32.const 1
      i32.sub
      i32.const 83
      i32.le_u
      if  ;; label = @2
        local.get 1
        call $fn_541
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 2
      i32.const 68
      i32.add
      local.get 1
      call $fn_1339
    end
    local.get 2
    i64.const 69784829952
    i64.store offset=48
    local.get 2
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store offset=32
    local.get 2
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store offset=16
    local.get 1
    i32.load offset=24
    i32.const 1
    i32.sub
    i32.const 92
    i32.le_u
    if  ;; label = @1
      local.get 1
      local.get 2
      i32.const 16
      i32.add
      call $fn_822
    end
    local.get 2
    i32.const 12
    i32.add
    local.get 1
    call $fn_3275
    block  ;; label = @1
      local.get 2
      i32.load offset=12
      local.tee 3
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      i32.const 0
      local.get 4
      local.get 5
      select
      local.set 4
      i32.const 0
      local.get 6
      local.get 7
      select
      local.set 5
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 1
                i32.load offset=24
                i32.const 1
                i32.sub
                i32.const 89
                i32.le_u
                if  ;; label = @7
                  local.get 2
                  i32.const 0
                  i32.store offset=12
                  br 1 (;@6;)
                end
                local.get 1
                call $fn_541
                local.get 2
                i32.load offset=12
                local.set 3
                local.get 2
                i32.const 0
                i32.store offset=12
                br_if 3 (;@3;)
                local.get 3
                i32.eqz
                br_if 1 (;@5;)
              end
              local.get 3
              i32.load offset=20
              local.set 1
              local.get 3
              i32.load offset=24
              local.set 6
              local.get 2
              i64.const 0
              i64.store offset=96
              local.get 2
              local.get 6
              f32.convert_i32_s
              f32.store offset=108
              local.get 2
              local.get 1
              f32.convert_i32_s
              f32.store offset=104
              br 1 (;@4;)
            end
            local.get 2
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=96 align=8
            i32.const 0
            local.set 3
          end
          local.get 2
          local.get 3
          i32.store offset=92
          local.get 2
          i32.const 8
          i32.add
          local.get 2
          i32.const 92
          i32.add
          local.get 2
          i32.const 96
          i32.add
          local.get 4
          local.get 5
          local.get 2
          i32.const 68
          i32.add
          local.get 2
          i32.const 16
          i32.add
          call $fn_2660
          block  ;; label = @4
            local.get 2
            i32.load offset=92
            local.tee 1
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 1
            local.get 1
            i32.load
            i32.load offset=8
            call_indirect (type 0)
          end
          local.get 0
          local.get 2
          i32.load offset=8
          i32.store
          br 1 (;@2;)
        end
        local.get 2
        local.get 3
        i32.store offset=4
        local.get 2
        i32.const 8
        i32.add
        local.get 2
        i32.const 4
        i32.add
        local.get 4
        local.get 5
        local.get 2
        i32.const 68
        i32.add
        local.get 2
        i32.const 16
        i32.add
        call $fn_5833
        local.get 2
        i32.load offset=8
        local.set 1
        local.get 2
        i32.const 0
        i32.store offset=8
        local.get 0
        local.get 1
        i32.store
        local.get 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 3
        local.get 3
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      local.get 2
      i32.load offset=12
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
    local.get 2
    i32.const 112
    i32.add
    global.set 0)
  ;; Function 10843
  ;; Initial table slot: 1160
  (func $fn_10843 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 9
    i32.sub
    i32.load
    local.tee 1
    if  ;; label = @1
      local.get 1
      i32.const 0
      call $via_image_make_copy_with_default_mipmaps_287
    end
    local.get 0
    i32.const 41
    i32.sub
    call $fn_246
    local.get 0
    i32.const 145
    i32.sub
    call $fn_211
    drop
    local.get 0
    i32.const 173
    i32.sub
    call $fn_211
    drop
    local.get 0
    i32.const 181
    i32.sub)
  ;; Function 10844
  ;; Public source: SkEmptyShader::getTypeName() const | src/shaders/SkEmptyShader.cpp | match: exact
  ;; Initial table slot: 1155
  (func $fn_10844 (type 1) (param i32) (result i32)
    i32.const 41821)
  ;; Function 10845
  ;; Initial table slot: 1154
  (func $fn_10845 (type 1) (param i32) (result i32)
    i32.const 1151)
  ;; Function 10846
  ;; Initial table slot: 1151
  (func $fn_10846 (type 2) (param i32 i32)
    i32.const 8
    call $allocate_or_abort_207
    local.tee 1
    i32.const 1
    i32.store offset=4
    local.get 1
    i32.const 939912
    i32.store
    local.get 1
    i32.const 914580
    i32.store
    local.get 0
    local.get 1
    i32.store)
  ;; Function 10847
  ;; Public source: SkBlitter::allocBlitMemory(unsigned long) | src/core/SkAAClip.cpp (shared by several files) | match: exact
  ;; Initial table slot: 955
  (func $fn_10847 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.load offset=8
    local.get 1
    i32.lt_u
    if  ;; label = @1
      local.get 1
      i32.const 2
      call $fn_313
      local.set 3
      local.get 0
      i32.load offset=4
      local.set 2
      local.get 0
      local.get 3
      i32.store offset=4
      local.get 2
      if  ;; label = @2
        local.get 2
        call $free_if_nonzero_208
      end
      local.get 0
      local.get 1
      i32.store offset=8
    end
    local.get 0
    i32.load offset=4)
  ;; Function 10848
  ;; Public source: SkBlitter::canDirectBlit() | src/core/SkAAClip.cpp (shared by several files) | match: exact
  ;; Initial table slot: 954
  (func $fn_10848 (type 2) (param i32 i32)
    local.get 0
    i32.const 0
    i32.store8 offset=40
    local.get 0
    i32.const 0
    i32.store8)
  ;; Function 10849
  ;; Public source: SkBlitter::blitAntiV2(int, int, unsigned int, unsigned int) | src/core/SkAAClip.cpp (shared by several files) | match: exact
  ;; Initial table slot: 952
  (func $fn_10849 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    i32.const 1
    i32.store offset=12 align=2
    local.get 5
    local.get 3
    i32.store8 offset=11
    local.get 0
    local.get 1
    local.get 2
    local.get 5
    i32.const 11
    i32.add
    local.tee 3
    local.get 5
    i32.const 12
    i32.add
    local.tee 6
    local.get 0
    i32.load
    i32.load offset=12
    call_indirect (type 9)
    local.get 5
    local.get 4
    i32.store8 offset=11
    local.get 5
    i32.const 1
    i32.store offset=12 align=2
    local.get 0
    local.get 1
    local.get 2
    i32.const 1
    i32.add
    local.get 3
    local.get 6
    local.get 0
    i32.load
    i32.load offset=12
    call_indirect (type 9)
    local.get 5
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 10850
  ;; Public source: SkBlitter::blitAntiH2(int, int, unsigned int, unsigned int) | src/core/SkAAClip.cpp (shared by several files) | match: exact
  ;; Initial table slot: 951
  (func $fn_10850 (type 9) (param i32 i32 i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    i32.const 0
    i32.store16 offset=14
    local.get 5
    i32.const 65537
    i32.store offset=10 align=2
    local.get 5
    local.get 4
    i32.store8 offset=9
    local.get 5
    local.get 3
    i32.store8 offset=8
    local.get 0
    local.get 1
    local.get 2
    local.get 5
    i32.const 8
    i32.add
    local.get 5
    i32.const 10
    i32.add
    local.get 0
    i32.load
    i32.load offset=12
    call_indirect (type 9)
    local.get 5
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 10851
  ;; Public source: SkRgnBuilder::blitH(int, int, int) | src/core/SkRegion_path.cpp | match: exact
  ;; Initial table slot: 1149
  (func $fn_10851 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=16
        local.tee 4
        i32.eqz
        if  ;; label = @3
          local.get 0
          local.get 2
          i32.store offset=28
          local.get 0
          local.get 0
          i32.load offset=12
          local.tee 4
          i32.store offset=16
          br 1 (;@2;)
        end
        local.get 0
        i32.load offset=24
        local.set 5
        local.get 2
        local.get 4
        i32.load
        local.tee 7
        i32.le_s
        br_if 1 (;@1;)
        local.get 4
        local.get 5
        local.get 4
        i32.const 8
        i32.add
        local.tee 9
        i32.sub
        local.tee 10
        i32.const 2
        i32.shr_s
        local.tee 8
        i32.store offset=4
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              i32.load offset=20
              local.tee 6
              i32.eqz
              br_if 0 (;@5;)
              local.get 6
              i32.load
              i32.const 1
              i32.add
              local.get 7
              i32.ne
              br_if 0 (;@5;)
              local.get 6
              i32.load offset=4
              local.get 8
              i32.ne
              br_if 0 (;@5;)
              local.get 8
              i32.const 0
              i32.le_s
              br_if 1 (;@4;)
              local.get 6
              i32.const 8
              i32.add
              local.set 11
              i32.const 0
              local.set 5
              loop  ;; label = @6
                local.get 11
                local.get 5
                i32.const 2
                i32.shl
                local.tee 12
                i32.add
                i32.load
                local.get 9
                local.get 12
                i32.add
                i32.load
                i32.ne
                br_if 1 (;@5;)
                local.get 8
                local.get 5
                i32.const 1
                i32.add
                local.tee 5
                i32.ne
                br_if 0 (;@6;)
              end
              br 1 (;@4;)
            end
            local.get 0
            local.get 4
            i32.store offset=20
            local.get 0
            local.get 9
            local.get 10
            i32.add
            i32.const 4
            i32.add
            local.tee 4
            i32.store offset=16
            br 1 (;@3;)
          end
          local.get 6
          local.get 7
          i32.store
        end
        local.get 7
        local.get 2
        i32.const 1
        i32.sub
        local.tee 5
        i32.lt_s
        if  ;; label = @3
          local.get 4
          i32.const 0
          i32.store offset=4
          local.get 4
          local.get 5
          i32.store
          local.get 0
          local.get 4
          i32.const 12
          i32.add
          local.tee 4
          i32.store offset=16
        end
      end
      local.get 4
      local.get 2
      i32.store
      local.get 0
      local.get 4
      i32.const 8
      i32.add
      local.tee 5
      i32.store offset=24
    end
    block  ;; label = @1
      local.get 5
      local.get 4
      i32.const 8
      i32.add
      i32.le_u
      br_if 0 (;@1;)
      local.get 5
      i32.const 4
      i32.sub
      local.tee 2
      i32.load
      local.get 1
      i32.ne
      br_if 0 (;@1;)
      local.get 2
      local.get 1
      local.get 3
      i32.add
      i32.store
      return
    end
    local.get 5
    local.get 1
    i32.store
    local.get 5
    local.get 1
    local.get 3
    i32.add
    i32.store offset=4
    local.get 0
    local.get 5
    i32.const 8
    i32.add
    i32.store offset=24)
  ;; Function 10852
  ;; Public source: SkRgnBuilder::~SkRgnBuilder() | match: likely
  ;; Initial table slot: 1148
  (func $fn_10852 (type 0) (param i32)
    local.get 0
    i32.const 914516
    i32.store
    local.get 0
    i32.load offset=12
    call $free_if_nonzero_208
    local.get 0
    call $fn_410
    call $free)
  ;; Function 10853
  ;; Public source: InverseBlitter::blitH(int, int, int) | src/core/SkScan_Path.cpp | match: exact
  ;; Initial table slot: 1142
  (func $fn_10853 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32)
    local.get 1
    local.get 0
    i32.load offset=24
    local.tee 4
    i32.sub
    local.tee 5
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 0
      i32.load offset=12
      local.tee 6
      local.get 4
      local.get 2
      local.get 5
      local.get 6
      i32.load
      i32.load offset=8
      call_indirect (type 6)
    end
    local.get 0
    local.get 1
    local.get 3
    i32.add
    i32.store offset=24)
  ;; Function 10854
  ;; Public source: SkEdgeBuilder::~SkEdgeBuilder() | src/core/SkEdgeBuilder.cpp (shared by several files) | match: exact
  ;; Initial table slot: 1076
  (func $fn_10854 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 914416
    i32.store
    local.get 0
    i32.const 536
    i32.add
    call $fn_280
    drop
    local.get 0
    i32.const 8
    i32.add
    call $fn_264
    drop
    local.get 0)
  ;; Function 10855
  ;; Public source: PrePostInverseBlitterProc(SkBlitter*, int, bool) | src/core/SkScan_Path.cpp | match: exact
  ;; Initial table slot: 1139
  (func $fn_10855 (type 4) (param i32 i32 i32)
    (local i32)
    local.get 2
    if  ;; label = @1
      local.get 0
      local.get 0
      i32.load offset=16
      i32.store offset=24
      return
    end
    local.get 0
    i32.load offset=20
    local.get 0
    i32.load offset=24
    local.tee 2
    i32.sub
    local.tee 3
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 0
      i32.load offset=12
      local.tee 0
      local.get 2
      local.get 1
      local.get 3
      local.get 0
      i32.load
      i32.load offset=8
      call_indirect (type 6)
    end)
  ;; Function 10856
  ;; Public source: compare_edges(SkEdge const*, SkEdge const*) | src/core/SkScan_Path.cpp | match: exact
  ;; Initial table slot: 1138
  (func $fn_10856 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.load offset=20
    local.tee 2
    local.get 1
    i32.load offset=20
    local.tee 3
    i32.ne
    if  ;; label = @1
      local.get 2
      local.get 3
      i32.lt_s
      return
    end
    local.get 0
    i32.load offset=12
    local.get 1
    i32.load offset=12
    i32.lt_s)
  ;; Function 10857
  ;; Public source: SkAAClip::Builder::Blitter::blitMask(SkMask const&, SkIRect const&) | src/core/SkAAClip.cpp | match: likely
  ;; Initial table slot: 1137
  (func $fn_10857 (type 4) (param i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    i32.const 842
    i32.store offset=4
    local.get 0
    i32.const 43914
    i32.store
    i32.const 122517
    local.get 0
    call $fn_231
    unreachable)
  ;; Function 10858
  ;; Public source: SkAAClip::Builder::Blitter::blitAntiRect(int, int, int, int, unsigned char, unsigned char) | src/core/SkAAClip.cpp | match: exact
  ;; Initial table slot: 1136
  (func $fn_10858 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32)
    local.get 0
    i32.load offset=28
    local.get 2
    i32.gt_s
    if  ;; label = @1
      local.get 0
      local.get 2
      i32.store offset=28
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=12
      local.tee 7
      i32.const -2147483646
      i32.ge_s
      local.get 2
      local.get 7
      i32.sub
      i32.const 1
      i32.gt_s
      i32.and
      i32.eqz
      if  ;; label = @2
        local.get 2
        i32.const 1
        i32.sub
        local.set 8
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=16
      local.get 0
      i32.load offset=20
      local.tee 7
      local.get 2
      i32.const 1
      i32.sub
      local.tee 8
      i32.const 0
      local.get 0
      i32.load offset=24
      local.get 7
      i32.sub
      call $fn_874
    end
    local.get 0
    local.get 2
    i32.store offset=12
    local.get 0
    i32.load offset=16
    local.set 7
    block  ;; label = @1
      local.get 5
      if  ;; label = @2
        local.get 5
        i32.const 255
        i32.eq
        if  ;; label = @3
          local.get 3
          i32.const 1
          i32.add
          local.set 3
          br 2 (;@1;)
        end
        local.get 7
        local.get 1
        local.get 2
        local.get 5
        i32.const 1
        call $fn_874
        local.get 1
        i32.const 1
        i32.add
        local.set 1
        br 1 (;@1;)
      end
      local.get 1
      i32.const 1
      i32.add
      local.set 1
    end
    local.get 3
    local.get 6
    i32.const 255
    i32.eq
    i32.add
    local.tee 5
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 7
      local.get 1
      local.get 2
      i32.const 255
      local.get 5
      call $fn_874
    end
    local.get 6
    i32.const 1
    i32.sub
    i32.const 255
    i32.and
    i32.const 253
    i32.le_u
    if  ;; label = @1
      local.get 7
      local.get 1
      local.get 3
      i32.add
      local.get 2
      local.get 6
      i32.const 1
      call $fn_874
    end
    local.get 7
    i32.load offset=32
    local.tee 3
    if  ;; label = @1
      local.get 7
      i32.load offset=40
      local.tee 1
      local.get 3
      i32.load offset=4
      local.tee 5
      i32.gt_s
      if (result i32)  ;; label = @2
        local.get 1
        local.get 5
        i32.sub
        local.set 1
        local.get 3
        i32.load offset=8
        local.set 5
        loop  ;; label = @3
          local.get 5
          i32.const 2
          call $fn_499
          local.get 5
          i32.load offset=4
          local.get 5
          i32.load offset=12
          i32.add
          local.tee 6
          i32.const 1
          i32.sub
          i32.const 0
          i32.store8
          local.get 6
          i32.const 2
          i32.sub
          i32.const 255
          local.get 1
          local.get 1
          i32.const 255
          i32.ge_s
          select
          local.tee 6
          i32.store8
          local.get 1
          local.get 6
          i32.sub
          local.tee 1
          i32.const 0
          i32.gt_s
          br_if 0 (;@3;)
        end
        local.get 3
        local.get 7
        i32.load offset=40
        i32.store offset=4
        local.get 7
        i32.load offset=32
      else
        local.get 3
      end
      local.get 2
      local.get 4
      i32.add
      local.get 7
      i32.load offset=4
      i32.const -1
      i32.xor
      i32.add
      i32.store
    end
    local.get 0
    local.get 4
    local.get 8
    i32.add
    i32.store offset=12)
  ;; Function 10859
  ;; Public source: SkAAClip::Builder::Blitter::blitRect(int, int, int, int) | src/core/SkAAClip.cpp | match: exact
  ;; Initial table slot: 1135
  (func $fn_10859 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32)
    local.get 0
    i32.load offset=28
    local.get 2
    i32.gt_s
    if  ;; label = @1
      local.get 0
      local.get 2
      i32.store offset=28
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=12
      local.tee 5
      i32.const -2147483646
      i32.lt_s
      br_if 0 (;@1;)
      local.get 2
      local.get 5
      i32.sub
      i32.const 2
      i32.lt_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=16
      local.get 0
      i32.load offset=20
      local.tee 5
      local.get 2
      i32.const 1
      i32.sub
      i32.const 0
      local.get 0
      i32.load offset=24
      local.get 5
      i32.sub
      call $fn_874
    end
    local.get 0
    local.get 2
    i32.store offset=12
    local.get 0
    i32.load offset=16
    local.tee 5
    local.get 1
    local.get 2
    i32.const 255
    local.get 3
    call $fn_874
    local.get 5
    i32.load offset=40
    local.tee 3
    local.get 5
    i32.load offset=32
    local.tee 1
    i32.load offset=4
    local.tee 6
    i32.gt_s
    if (result i32)  ;; label = @1
      local.get 3
      local.get 6
      i32.sub
      local.set 3
      local.get 1
      i32.load offset=8
      local.set 6
      loop  ;; label = @2
        local.get 6
        i32.const 2
        call $fn_499
        local.get 6
        i32.load offset=4
        local.get 6
        i32.load offset=12
        i32.add
        local.tee 7
        i32.const 1
        i32.sub
        i32.const 0
        i32.store8
        local.get 7
        i32.const 2
        i32.sub
        i32.const 255
        local.get 3
        local.get 3
        i32.const 255
        i32.ge_s
        select
        local.tee 7
        i32.store8
        local.get 3
        local.get 7
        i32.sub
        local.tee 3
        i32.const 0
        i32.gt_s
        br_if 0 (;@2;)
      end
      local.get 1
      local.get 5
      i32.load offset=40
      i32.store offset=4
      local.get 5
      i32.load offset=32
    else
      local.get 1
    end
    local.get 2
    local.get 4
    i32.add
    i32.const 1
    i32.sub
    local.tee 1
    local.get 5
    i32.load offset=4
    i32.sub
    i32.store
    local.get 0
    local.get 1
    i32.store offset=12)
  ;; Function 10860
  ;; Public source: SkAAClip::Builder::Blitter::blitV(int, int, int, unsigned char) | src/core/SkAAClip.cpp | match: exact
  ;; Initial table slot: 1134
  (func $fn_10860 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      local.get 3
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 5
        i32.const 0
        i32.store8 offset=15
        local.get 5
        local.get 4
        i32.store8 offset=14
        local.get 5
        i32.const 1
        i32.store offset=8
        local.get 0
        local.get 1
        local.get 2
        local.get 5
        i32.const 14
        i32.add
        local.get 5
        i32.const 8
        i32.add
        call $fn_5842
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=28
      local.get 2
      i32.gt_s
      if  ;; label = @2
        local.get 0
        local.get 2
        i32.store offset=28
      end
      local.get 0
      i32.load offset=16
      local.tee 6
      local.get 1
      local.get 2
      local.get 4
      i32.const 1
      call $fn_874
      local.get 6
      i32.load offset=40
      local.tee 4
      local.get 6
      i32.load offset=32
      local.tee 1
      i32.load offset=4
      local.tee 7
      i32.gt_s
      if (result i32)  ;; label = @2
        local.get 4
        local.get 7
        i32.sub
        local.set 4
        local.get 1
        i32.load offset=8
        local.set 7
        loop  ;; label = @3
          local.get 7
          i32.const 2
          call $fn_499
          local.get 7
          i32.load offset=4
          local.get 7
          i32.load offset=12
          i32.add
          local.tee 8
          i32.const 1
          i32.sub
          i32.const 0
          i32.store8
          local.get 8
          i32.const 2
          i32.sub
          i32.const 255
          local.get 4
          local.get 4
          i32.const 255
          i32.ge_s
          select
          local.tee 8
          i32.store8
          local.get 4
          local.get 8
          i32.sub
          local.tee 4
          i32.const 0
          i32.gt_s
          br_if 0 (;@3;)
        end
        local.get 1
        local.get 6
        i32.load offset=40
        i32.store offset=4
        local.get 6
        i32.load offset=32
      else
        local.get 1
      end
      local.get 2
      local.get 3
      i32.add
      i32.const 1
      i32.sub
      local.tee 1
      local.get 6
      i32.load offset=4
      i32.sub
      i32.store
      local.get 0
      local.get 1
      i32.store offset=12
    end
    local.get 5
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 10861
  ;; Public source: SkAAClip::Builder::Blitter::blitH(int, int, int) | src/core/SkAAClip.cpp | match: exact
  ;; Initial table slot: 1132
  (func $fn_10861 (type 6) (param i32 i32 i32 i32)
    (local i32)
    local.get 0
    i32.load offset=28
    local.get 2
    i32.gt_s
    if  ;; label = @1
      local.get 0
      local.get 2
      i32.store offset=28
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=12
      local.tee 4
      i32.const -2147483646
      i32.lt_s
      br_if 0 (;@1;)
      local.get 2
      local.get 4
      i32.sub
      i32.const 2
      i32.lt_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=16
      local.get 0
      i32.load offset=20
      local.tee 4
      local.get 2
      i32.const 1
      i32.sub
      i32.const 0
      local.get 0
      i32.load offset=24
      local.get 4
      i32.sub
      call $fn_874
    end
    local.get 0
    local.get 2
    i32.store offset=12
    local.get 0
    i32.load offset=16
    local.get 1
    local.get 2
    i32.const 255
    local.get 3
    call $fn_874)
  ;; Function 10862
  ;; Public source: void mergeT<unsigned char>(void const*, int, unsigned char const*, int, void*) | src/core/SkAAClip.cpp | match: exact
  ;; Initial table slot: 1123
  (func $fn_10862 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 v128 v128 v128)
    loop  ;; label = @1
      local.get 1
      local.get 3
      local.get 1
      local.get 3
      i32.lt_s
      select
      local.set 6
      block  ;; label = @2
        local.get 2
        i32.load8_u offset=1
        local.tee 8
        if  ;; label = @3
          local.get 8
          i32.const 255
          i32.ne
          if  ;; label = @4
            local.get 6
            i32.const 0
            i32.le_s
            br_if 2 (;@2;)
            i32.const 0
            local.set 5
            block  ;; label = @5
              local.get 6
              i32.const 16
              i32.lt_u
              br_if 0 (;@5;)
              local.get 4
              local.get 0
              i32.sub
              i32.const 16
              i32.lt_u
              br_if 0 (;@5;)
              local.get 6
              i32.const 2147483632
              i32.and
              local.set 5
              local.get 8
              i32x4.splat
              local.set 9
              i32.const 0
              local.set 7
              loop  ;; label = @6
                local.get 4
                local.get 7
                i32.add
                local.get 9
                local.get 0
                local.get 7
                i32.add
                v128.load align=1
                local.tee 10
                i16x8.extend_low_i8x16_u
                i32x4.extend_low_i16x8_u
                i32x4.mul
                v128.const i32x4 0x00000080 0x00000080 0x00000080 0x00000080
                i32x4.add
                local.tee 11
                i32.const 8
                i32x4.shr_u
                local.get 11
                i32x4.add
                i32.const 8
                i32x4.shr_u
                v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
                v128.and
                local.get 9
                local.get 10
                local.get 9
                i8x16.shuffle 4 5 6 7 0 0 0 0 0 0 0 0 0 0 0 0
                i16x8.extend_low_i8x16_u
                i32x4.extend_low_i16x8_u
                i32x4.mul
                v128.const i32x4 0x00000080 0x00000080 0x00000080 0x00000080
                i32x4.add
                local.tee 11
                i32.const 8
                i32x4.shr_u
                local.get 11
                i32x4.add
                i32.const 8
                i32x4.shr_u
                v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
                v128.and
                i16x8.narrow_i32x4_u
                local.get 9
                local.get 10
                local.get 9
                i8x16.shuffle 8 9 10 11 0 0 0 0 0 0 0 0 0 0 0 0
                i16x8.extend_low_i8x16_u
                i32x4.extend_low_i16x8_u
                i32x4.mul
                v128.const i32x4 0x00000080 0x00000080 0x00000080 0x00000080
                i32x4.add
                local.tee 11
                i32.const 8
                i32x4.shr_u
                local.get 11
                i32x4.add
                i32.const 8
                i32x4.shr_u
                v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
                v128.and
                local.get 9
                local.get 10
                local.get 9
                i8x16.shuffle 12 13 14 15 0 0 0 0 0 0 0 0 0 0 0 0
                i16x8.extend_low_i8x16_u
                i32x4.extend_low_i16x8_u
                i32x4.mul
                v128.const i32x4 0x00000080 0x00000080 0x00000080 0x00000080
                i32x4.add
                local.tee 10
                i32.const 8
                i32x4.shr_u
                local.get 10
                i32x4.add
                i32.const 8
                i32x4.shr_u
                v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
                v128.and
                i16x8.narrow_i32x4_u
                i8x16.narrow_i16x8_u
                v128.store align=1
                local.get 7
                i32.const 16
                i32.add
                local.tee 7
                local.get 5
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 5
              local.get 6
              i32.eq
              br_if 3 (;@2;)
            end
            local.get 5
            i32.const 1
            i32.or
            local.set 7
            local.get 6
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 4
              local.get 5
              i32.add
              local.get 0
              local.get 5
              i32.add
              i32.load8_u
              local.get 8
              i32.mul
              i32.const 128
              i32.add
              local.tee 5
              i32.const 8
              i32.shr_u
              local.get 5
              i32.add
              i32.const 8
              i32.shr_u
              i32.store8
              local.get 7
              local.set 5
            end
            local.get 6
            local.get 7
            i32.eq
            br_if 2 (;@2;)
            loop  ;; label = @5
              local.get 4
              local.get 5
              i32.add
              local.get 0
              local.get 5
              i32.add
              i32.load8_u
              local.get 8
              i32.mul
              i32.const 128
              i32.add
              local.tee 7
              i32.const 8
              i32.shr_u
              local.get 7
              i32.add
              i32.const 8
              i32.shr_u
              i32.store8
              local.get 4
              local.get 5
              i32.const 1
              i32.add
              local.tee 7
              i32.add
              local.get 0
              local.get 7
              i32.add
              i32.load8_u
              local.get 8
              i32.mul
              i32.const 128
              i32.add
              local.tee 7
              i32.const 8
              i32.shr_u
              local.get 7
              i32.add
              i32.const 8
              i32.shr_u
              i32.store8
              local.get 5
              i32.const 2
              i32.add
              local.tee 5
              local.get 6
              i32.ne
              br_if 0 (;@5;)
            end
            br 2 (;@2;)
          end
          local.get 6
          i32.eqz
          br_if 1 (;@2;)
          local.get 4
          local.get 0
          local.get 6
          memory.copy
          br 1 (;@2;)
        end
        local.get 6
        i32.eqz
        local.tee 5
        br_if 0 (;@2;)
        local.get 5
        br_if 0 (;@2;)
        local.get 4
        i32.const 0
        local.get 6
        memory.fill
      end
      local.get 1
      local.get 3
      i32.gt_s
      if  ;; label = @2
        local.get 4
        local.get 6
        i32.add
        local.set 4
        local.get 0
        local.get 6
        i32.add
        local.set 0
        local.get 1
        local.get 6
        i32.sub
        local.set 1
        local.get 2
        i32.load8_u offset=2
        local.set 3
        local.get 2
        i32.const 2
        i32.add
        local.set 2
        br 1 (;@1;)
      end
    end)
  ;; Function 10863
  ;; Initial table slot: 1122
  (func $fn_10863 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 v128 v128 v128 v128)
    loop  ;; label = @1
      local.get 1
      local.get 3
      local.get 1
      local.get 3
      i32.lt_s
      select
      local.set 7
      block  ;; label = @2
        local.get 2
        i32.load8_u offset=1
        local.tee 8
        if  ;; label = @3
          local.get 8
          i32.const 255
          i32.ne
          if  ;; label = @4
            local.get 7
            i32.const 0
            i32.le_s
            br_if 2 (;@2;)
            i32.const 0
            local.set 5
            block  ;; label = @5
              local.get 7
              i32.const 8
              i32.lt_u
              br_if 0 (;@5;)
              local.get 4
              local.get 0
              i32.sub
              i32.const 16
              i32.lt_u
              br_if 0 (;@5;)
              local.get 7
              i32.const 2147483640
              i32.and
              local.set 5
              local.get 8
              i32x4.splat
              local.set 11
              i32.const 0
              local.set 6
              loop  ;; label = @6
                local.get 4
                local.get 6
                i32.const 1
                i32.shl
                local.tee 9
                i32.add
                local.get 0
                local.get 9
                i32.add
                v128.load align=2
                local.tee 12
                i32x4.extend_low_i16x8_u
                local.tee 10
                i32.const 11
                i32x4.shr_u
                local.get 11
                i32x4.mul
                v128.const i32x4 0x00000080 0x00000080 0x00000080 0x00000080
                i32x4.add
                local.tee 13
                i32.const 8
                i32x4.shr_u
                local.get 13
                i32x4.add
                i32.const 3
                i32x4.shl
                v128.const i32x4 0x0000f800 0x0000f800 0x0000f800 0x0000f800
                v128.and
                local.get 10
                v128.const i32x4 0x0000001f 0x0000001f 0x0000001f 0x0000001f
                v128.and
                local.get 11
                i32x4.mul
                v128.const i32x4 0x00000080 0x00000080 0x00000080 0x00000080
                i32x4.add
                local.tee 13
                i32.const 8
                i32x4.shr_u
                local.get 13
                i32x4.add
                i32.const 8
                i32x4.shr_u
                v128.or
                local.get 10
                i32.const 5
                i32x4.shr_u
                v128.const i32x4 0x0000003f 0x0000003f 0x0000003f 0x0000003f
                v128.and
                local.get 11
                i32x4.mul
                v128.const i32x4 0x00000080 0x00000080 0x00000080 0x00000080
                i32x4.add
                local.tee 10
                i32.const 8
                i32x4.shr_u
                local.get 10
                i32x4.add
                i32.const 3
                i32x4.shr_u
                v128.const i32x4 0x0000ffe0 0x0000ffe0 0x0000ffe0 0x0000ffe0
                v128.and
                v128.or
                v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
                v128.and
                local.get 12
                i32x4.extend_high_i16x8_u
                local.tee 10
                i32.const 11
                i32x4.shr_u
                local.get 11
                i32x4.mul
                v128.const i32x4 0x00000080 0x00000080 0x00000080 0x00000080
                i32x4.add
                local.tee 12
                i32.const 8
                i32x4.shr_u
                local.get 12
                i32x4.add
                i32.const 3
                i32x4.shl
                v128.const i32x4 0x0000f800 0x0000f800 0x0000f800 0x0000f800
                v128.and
                local.get 10
                v128.const i32x4 0x0000001f 0x0000001f 0x0000001f 0x0000001f
                v128.and
                local.get 11
                i32x4.mul
                v128.const i32x4 0x00000080 0x00000080 0x00000080 0x00000080
                i32x4.add
                local.tee 12
                i32.const 8
                i32x4.shr_u
                local.get 12
                i32x4.add
                i32.const 8
                i32x4.shr_u
                v128.or
                local.get 10
                i32.const 5
                i32x4.shr_u
                v128.const i32x4 0x0000003f 0x0000003f 0x0000003f 0x0000003f
                v128.and
                local.get 11
                i32x4.mul
                v128.const i32x4 0x00000080 0x00000080 0x00000080 0x00000080
                i32x4.add
                local.tee 10
                i32.const 8
                i32x4.shr_u
                local.get 10
                i32x4.add
                i32.const 3
                i32x4.shr_u
                v128.const i32x4 0x0000ffe0 0x0000ffe0 0x0000ffe0 0x0000ffe0
                v128.and
                v128.or
                v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
                v128.and
                i16x8.narrow_i32x4_u
                v128.store align=2
                local.get 6
                i32.const 8
                i32.add
                local.tee 6
                local.get 5
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 5
              local.get 7
              i32.eq
              br_if 3 (;@2;)
            end
            loop  ;; label = @5
              local.get 4
              local.get 5
              i32.const 1
              i32.shl
              local.tee 6
              i32.add
              local.get 0
              local.get 6
              i32.add
              i32.load16_u
              local.tee 6
              i32.const 11
              i32.shr_u
              local.get 8
              i32.mul
              i32.const 128
              i32.add
              local.tee 9
              i32.const 8
              i32.shr_u
              local.get 9
              i32.add
              i32.const 3
              i32.shl
              i32.const 63488
              i32.and
              local.get 6
              i32.const 31
              i32.and
              local.get 8
              i32.mul
              i32.const 128
              i32.add
              local.tee 9
              i32.const 8
              i32.shr_u
              local.get 9
              i32.add
              i32.const 8
              i32.shr_u
              i32.or
              local.get 6
              i32.const 5
              i32.shr_u
              i32.const 63
              i32.and
              local.get 8
              i32.mul
              i32.const 128
              i32.add
              local.tee 6
              i32.const 8
              i32.shr_u
              local.get 6
              i32.add
              i32.const 3
              i32.shr_u
              i32.const 8160
              i32.and
              i32.or
              i32.store16
              local.get 5
              i32.const 1
              i32.add
              local.tee 5
              local.get 7
              i32.ne
              br_if 0 (;@5;)
            end
            br 2 (;@2;)
          end
          local.get 7
          i32.const 1
          i32.shl
          local.tee 5
          i32.eqz
          br_if 1 (;@2;)
          local.get 4
          local.get 0
          local.get 5
          memory.copy
          br 1 (;@2;)
        end
        local.get 7
        i32.const 1
        i32.shl
        local.tee 5
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        i32.const 0
        local.get 5
        memory.fill
      end
      local.get 1
      local.get 3
      i32.gt_s
      if  ;; label = @2
        local.get 1
        local.get 7
        i32.sub
        local.set 1
        local.get 4
        local.get 7
        i32.const 1
        i32.shl
        local.tee 3
        i32.add
        local.set 4
        local.get 0
        local.get 3
        i32.add
        local.set 0
        local.get 2
        i32.load8_u offset=2
        local.set 3
        local.get 2
        i32.const 2
        i32.add
        local.set 2
        br 1 (;@1;)
      end
    end)
  ;; Function 10864
  ;; Public source: SkAAClipBlitter::blitMask(SkMask const&, SkIRect const&) | src/core/SkAAClip.cpp | match: close
  ;; Initial table slot: 1130
  (func $fn_10864 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128 v128 i64)
    global.get 0
    i32.const -64
    i32.add
    local.tee 7
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=16
      local.get 2
      i32.load
      local.get 2
      i32.load offset=4
      local.get 2
      i32.load offset=8
      local.get 2
      i32.load offset=12
      call $fn_932
      if  ;; label = @2
        local.get 0
        i32.load offset=12
        local.tee 0
        local.get 1
        local.get 2
        local.get 0
        i32.load
        i32.load offset=28
        call_indirect (type 4)
        br 1 (;@1;)
      end
      local.get 7
      i32.const 0
      i32.store8 offset=56
      local.get 7
      i64.const 0
      i64.store offset=48
      local.get 7
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=32 align=8
      block  ;; label = @2
        local.get 1
        i32.load8_u offset=24
        if  ;; label = @3
          local.get 1
          i32.const 24
          i32.add
          local.set 17
          br 1 (;@2;)
        end
        local.get 7
        i32.const 1
        i32.store8 offset=56
        local.get 7
        local.get 1
        v128.load offset=4 align=4
        v128.store offset=36 align=4
        local.get 7
        local.get 1
        i32.load offset=12
        local.get 1
        i32.load offset=4
        i32.sub
        i32.store offset=52
        local.get 7
        i32.const 56
        i32.add
        local.set 17
        local.get 7
        block (result i32)  ;; label = @3
          i32.const 1024
          local.get 7
          i64.load32_s offset=52
          local.get 7
          i32.load offset=48
          local.get 7
          i32.load offset=40
          i32.sub
          i64.extend_i32_s
          i64.mul
          local.tee 30
          i32.wrap_i64
          i32.const 0
          local.get 30
          i64.const 1
          i64.sub
          i64.const 2147483647
          i64.lt_u
          select
          local.tee 4
          local.get 4
          i32.const 1024
          i32.le_u
          select
          local.tee 3
          local.get 0
          i32.load offset=44
          local.tee 10
          i32.ne
          if  ;; label = @4
            local.get 0
            i32.load offset=40
            local.tee 9
            local.get 3
            local.get 10
            i32.le_u
            br_if 1 (;@3;)
            drop
            local.get 0
            i32.const 0
            i32.store offset=40
            local.get 9
            if  ;; label = @5
              local.get 9
              call $free_if_nonzero_208
            end
            block  ;; label = @5
              local.get 4
              i32.const 1025
              i32.lt_u
              br_if 0 (;@5;)
              local.get 3
              i32.const 2
              call $fn_313
              local.set 9
              local.get 0
              i32.load offset=40
              local.set 4
              local.get 0
              local.get 9
              i32.store offset=40
              local.get 4
              i32.eqz
              br_if 0 (;@5;)
              local.get 4
              call $free_if_nonzero_208
            end
            local.get 0
            local.get 3
            i32.store offset=44
          end
          local.get 0
          i32.load offset=40
        end
        local.tee 3
        local.get 0
        i32.const 48
        i32.add
        local.get 3
        select
        local.tee 4
        i32.store offset=32
        local.get 7
        i32.const 32
        i32.add
        block  ;; label = @3
          local.get 1
          i32.load offset=16
          local.tee 9
          local.get 1
          i32.load offset=8
          local.tee 6
          i32.sub
          local.tee 15
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=12
          local.get 1
          i32.load offset=4
          i32.sub
          local.tee 3
          i32.const 7
          i32.and
          local.set 5
          local.get 1
          i32.load offset=20
          local.set 12
          local.get 1
          i32.load
          local.set 8
          local.get 7
          i32.load offset=52
          local.set 14
          local.get 3
          i32.const 3
          i32.shr_s
          local.tee 11
          i32.const 0
          i32.gt_s
          if  ;; label = @4
            local.get 14
            local.get 9
            local.get 6
            i32.const -1
            i32.xor
            i32.add
            local.tee 1
            i32.mul
            local.set 6
            local.get 5
            if  ;; label = @5
              local.get 11
              i32.const 2147483632
              i32.and
              local.tee 9
              i32.const 3
              i32.shl
              local.set 16
              local.get 4
              local.get 8
              local.get 11
              i32.add
              local.get 1
              local.get 12
              i32.mul
              i32.add
              i32.lt_u
              local.get 8
              local.get 4
              local.get 6
              i32.add
              local.get 3
              i32.const -8
              i32.and
              i32.add
              i32.lt_u
              i32.and
              local.get 12
              local.get 14
              i32.or
              i32.const 0
              i32.lt_s
              i32.or
              local.get 11
              i32.const 16
              i32.lt_u
              i32.or
              local.set 13
              local.get 5
              i32.const 5
              i32.eq
              local.set 18
              local.get 5
              i32.const 6
              i32.eq
              local.set 19
              loop  ;; label = @6
                i32.const 0
                local.set 3
                local.get 4
                local.set 1
                block  ;; label = @7
                  local.get 13
                  i32.eqz
                  if  ;; label = @8
                    local.get 1
                    local.get 16
                    i32.add
                    local.set 1
                    loop  ;; label = @9
                      local.get 4
                      local.get 3
                      i32.const 3
                      i32.shl
                      i32.add
                      local.tee 6
                      local.get 3
                      local.get 8
                      i32.add
                      v128.load align=1
                      local.tee 24
                      i16x8.extend_high_i8x16_u
                      local.tee 23
                      v128.const i32x4 0x00800080 0x00800080 0x00800080 0x00800080
                      v128.and
                      i16x8.neg
                      i32.const 8
                      i16x8.shr_u
                      local.tee 26
                      local.get 23
                      v128.const i32x4 0x00400040 0x00400040 0x00400040 0x00400040
                      v128.and
                      i16x8.neg
                      i32.const 8
                      i16x8.shr_u
                      local.tee 27
                      i8x16.shuffle 12 28 0 0 0 0 0 0 14 30 0 0 0 0 0 0
                      local.get 23
                      v128.const i32x4 0x00200020 0x00200020 0x00200020 0x00200020
                      v128.and
                      i16x8.neg
                      i32.const 8
                      i16x8.shr_u
                      local.tee 21
                      i16x8.extract_lane_u 6
                      i8x16.replace_lane 2
                      local.get 23
                      v128.const i32x4 0x00100010 0x00100010 0x00100010 0x00100010
                      v128.and
                      i16x8.neg
                      i32.const 8
                      i16x8.shr_u
                      local.tee 22
                      i16x8.extract_lane_u 6
                      i8x16.replace_lane 3
                      local.get 21
                      i16x8.extract_lane_u 7
                      i8x16.replace_lane 10
                      local.get 22
                      i16x8.extract_lane_u 7
                      i8x16.replace_lane 11
                      local.get 23
                      v128.const i32x4 0x00080008 0x00080008 0x00080008 0x00080008
                      v128.and
                      i16x8.neg
                      i32.const 8
                      i16x8.shr_u
                      local.tee 28
                      local.get 23
                      v128.const i32x4 0x00040004 0x00040004 0x00040004 0x00040004
                      v128.and
                      i16x8.neg
                      i32.const 8
                      i16x8.shr_u
                      local.tee 29
                      i8x16.shuffle 0 0 0 0 12 28 0 0 0 0 0 0 14 30 0 0
                      local.get 24
                      i16x8.extend_low_i8x16_u
                      local.tee 25
                      v128.const i32x4 0x00020002 0x00020002 0x00020002 0x00020002
                      v128.and
                      i16x8.neg
                      i32.const 8
                      i16x8.shr_u
                      local.get 23
                      v128.const i32x4 0x00020002 0x00020002 0x00020002 0x00020002
                      v128.and
                      i16x8.neg
                      i32.const 8
                      i16x8.shr_u
                      i8x16.narrow_i16x8_u
                      local.tee 23
                      local.get 24
                      v128.const i32x4 0x01010101 0x01010101 0x01010101 0x01010101
                      v128.and
                      i8x16.neg
                      local.tee 24
                      i8x16.shuffle 0 0 0 0 0 0 14 30 0 0 0 0 0 0 15 31
                      i8x16.shuffle 0 0 0 0 4 5 22 23 0 0 0 0 12 13 30 31
                      i8x16.shuffle 0 1 2 3 20 21 22 23 8 9 10 11 28 29 30 31
                      v128.store offset=112 align=1
                      local.get 6
                      local.get 26
                      local.get 27
                      i8x16.shuffle 8 24 0 0 0 0 0 0 10 26 0 0 0 0 0 0
                      local.get 21
                      i16x8.extract_lane_u 4
                      i8x16.replace_lane 2
                      local.get 22
                      i16x8.extract_lane_u 4
                      i8x16.replace_lane 3
                      local.get 21
                      i16x8.extract_lane_u 5
                      i8x16.replace_lane 10
                      local.get 22
                      i16x8.extract_lane_u 5
                      i8x16.replace_lane 11
                      local.get 28
                      local.get 29
                      i8x16.shuffle 0 0 0 0 8 24 0 0 0 0 0 0 10 26 0 0
                      local.get 23
                      local.get 24
                      i8x16.shuffle 0 0 0 0 0 0 12 28 0 0 0 0 0 0 13 29
                      i8x16.shuffle 0 0 0 0 4 5 22 23 0 0 0 0 12 13 30 31
                      i8x16.shuffle 0 1 2 3 20 21 22 23 8 9 10 11 28 29 30 31
                      v128.store offset=96 align=1
                      local.get 6
                      local.get 26
                      local.get 27
                      i8x16.shuffle 4 20 0 0 0 0 0 0 6 22 0 0 0 0 0 0
                      local.get 21
                      i16x8.extract_lane_u 2
                      i8x16.replace_lane 2
                      local.get 22
                      i16x8.extract_lane_u 2
                      i8x16.replace_lane 3
                      local.get 21
                      i16x8.extract_lane_u 3
                      i8x16.replace_lane 10
                      local.get 22
                      i16x8.extract_lane_u 3
                      i8x16.replace_lane 11
                      local.get 28
                      local.get 29
                      i8x16.shuffle 0 0 0 0 4 20 0 0 0 0 0 0 6 22 0 0
                      local.get 23
                      local.get 24
                      i8x16.shuffle 0 0 0 0 0 0 10 26 0 0 0 0 0 0 11 27
                      i8x16.shuffle 0 0 0 0 4 5 22 23 0 0 0 0 12 13 30 31
                      i8x16.shuffle 0 1 2 3 20 21 22 23 8 9 10 11 28 29 30 31
                      v128.store offset=80 align=1
                      local.get 6
                      local.get 26
                      local.get 27
                      i8x16.shuffle 0 16 0 0 0 0 0 0 2 18 0 0 0 0 0 0
                      local.get 21
                      i16x8.extract_lane_u 0
                      i8x16.replace_lane 2
                      local.get 22
                      i16x8.extract_lane_u 0
                      i8x16.replace_lane 3
                      local.get 21
                      i16x8.extract_lane_u 1
                      i8x16.replace_lane 10
                      local.get 22
                      i16x8.extract_lane_u 1
                      i8x16.replace_lane 11
                      local.get 28
                      local.get 29
                      i8x16.shuffle 0 0 0 0 0 16 0 0 0 0 0 0 2 18 0 0
                      local.get 23
                      local.get 24
                      i8x16.shuffle 0 0 0 0 0 0 8 24 0 0 0 0 0 0 9 25
                      i8x16.shuffle 0 0 0 0 4 5 22 23 0 0 0 0 12 13 30 31
                      i8x16.shuffle 0 1 2 3 20 21 22 23 8 9 10 11 28 29 30 31
                      v128.store offset=64 align=1
                      local.get 6
                      local.get 25
                      v128.const i32x4 0x00800080 0x00800080 0x00800080 0x00800080
                      v128.and
                      i16x8.neg
                      i32.const 8
                      i16x8.shr_u
                      local.tee 26
                      local.get 25
                      v128.const i32x4 0x00400040 0x00400040 0x00400040 0x00400040
                      v128.and
                      i16x8.neg
                      i32.const 8
                      i16x8.shr_u
                      local.tee 27
                      i8x16.shuffle 12 28 0 0 0 0 0 0 14 30 0 0 0 0 0 0
                      local.get 25
                      v128.const i32x4 0x00200020 0x00200020 0x00200020 0x00200020
                      v128.and
                      i16x8.neg
                      i32.const 8
                      i16x8.shr_u
                      local.tee 21
                      i16x8.extract_lane_u 6
                      i8x16.replace_lane 2
                      local.get 25
                      v128.const i32x4 0x00100010 0x00100010 0x00100010 0x00100010
                      v128.and
                      i16x8.neg
                      i32.const 8
                      i16x8.shr_u
                      local.tee 22
                      i16x8.extract_lane_u 6
                      i8x16.replace_lane 3
                      local.get 21
                      i16x8.extract_lane_u 7
                      i8x16.replace_lane 10
                      local.get 22
                      i16x8.extract_lane_u 7
                      i8x16.replace_lane 11
                      local.get 25
                      v128.const i32x4 0x00080008 0x00080008 0x00080008 0x00080008
                      v128.and
                      i16x8.neg
                      i32.const 8
                      i16x8.shr_u
                      local.tee 28
                      local.get 25
                      v128.const i32x4 0x00040004 0x00040004 0x00040004 0x00040004
                      v128.and
                      i16x8.neg
                      i32.const 8
                      i16x8.shr_u
                      local.tee 25
                      i8x16.shuffle 0 0 0 0 12 28 0 0 0 0 0 0 14 30 0 0
                      local.get 23
                      local.get 24
                      i8x16.shuffle 0 0 0 0 0 0 6 22 0 0 0 0 0 0 7 23
                      i8x16.shuffle 0 0 0 0 4 5 22 23 0 0 0 0 12 13 30 31
                      i8x16.shuffle 0 1 2 3 20 21 22 23 8 9 10 11 28 29 30 31
                      v128.store offset=48 align=1
                      local.get 6
                      local.get 26
                      local.get 27
                      i8x16.shuffle 8 24 0 0 0 0 0 0 10 26 0 0 0 0 0 0
                      local.get 21
                      i16x8.extract_lane_u 4
                      i8x16.replace_lane 2
                      local.get 22
                      i16x8.extract_lane_u 4
                      i8x16.replace_lane 3
                      local.get 21
                      i16x8.extract_lane_u 5
                      i8x16.replace_lane 10
                      local.get 22
                      i16x8.extract_lane_u 5
                      i8x16.replace_lane 11
                      local.get 28
                      local.get 25
                      i8x16.shuffle 0 0 0 0 8 24 0 0 0 0 0 0 10 26 0 0
                      local.get 23
                      local.get 24
                      i8x16.shuffle 0 0 0 0 0 0 4 20 0 0 0 0 0 0 5 21
                      i8x16.shuffle 0 0 0 0 4 5 22 23 0 0 0 0 12 13 30 31
                      i8x16.shuffle 0 1 2 3 20 21 22 23 8 9 10 11 28 29 30 31
                      v128.store offset=32 align=1
                      local.get 6
                      local.get 26
                      local.get 27
                      i8x16.shuffle 4 20 0 0 0 0 0 0 6 22 0 0 0 0 0 0
                      local.get 21
                      i16x8.extract_lane_u 2
                      i8x16.replace_lane 2
                      local.get 22
                      i16x8.extract_lane_u 2
                      i8x16.replace_lane 3
                      local.get 21
                      i16x8.extract_lane_u 3
                      i8x16.replace_lane 10
                      local.get 22
                      i16x8.extract_lane_u 3
                      i8x16.replace_lane 11
                      local.get 28
                      local.get 25
                      i8x16.shuffle 0 0 0 0 4 20 0 0 0 0 0 0 6 22 0 0
                      local.get 23
                      local.get 24
                      i8x16.shuffle 0 0 0 0 0 0 2 18 0 0 0 0 0 0 3 19
                      i8x16.shuffle 0 0 0 0 4 5 22 23 0 0 0 0 12 13 30 31
                      i8x16.shuffle 0 1 2 3 20 21 22 23 8 9 10 11 28 29 30 31
                      v128.store offset=16 align=1
                      local.get 6
                      local.get 26
                      local.get 27
                      i8x16.shuffle 0 16 0 0 0 0 0 0 2 18 0 0 0 0 0 0
                      local.get 21
                      i16x8.extract_lane_u 0
                      i8x16.replace_lane 2
                      local.get 22
                      i16x8.extract_lane_u 0
                      i8x16.replace_lane 3
                      local.get 21
                      i16x8.extract_lane_u 1
                      i8x16.replace_lane 10
                      local.get 22
                      i16x8.extract_lane_u 1
                      i8x16.replace_lane 11
                      local.get 28
                      local.get 25
                      i8x16.shuffle 0 0 0 0 0 16 0 0 0 0 0 0 2 18 0 0
                      local.get 23
                      local.get 24
                      i8x16.shuffle 0 0 0 0 0 0 0 16 0 0 0 0 0 0 1 17
                      i8x16.shuffle 0 0 0 0 4 5 22 23 0 0 0 0 12 13 30 31
                      i8x16.shuffle 0 1 2 3 20 21 22 23 8 9 10 11 28 29 30 31
                      v128.store align=1
                      local.get 3
                      i32.const 16
                      i32.add
                      local.tee 3
                      local.get 9
                      i32.ne
                      br_if 0 (;@9;)
                    end
                    local.get 9
                    local.tee 3
                    local.get 11
                    i32.eq
                    br_if 1 (;@7;)
                  end
                  loop  ;; label = @8
                    local.get 1
                    i32.const 0
                    local.get 3
                    local.get 8
                    i32.add
                    i32.load8_u
                    local.tee 6
                    i32.const 1
                    i32.and
                    i32.sub
                    i32.store8 offset=7
                    local.get 1
                    i32.const 0
                    local.get 6
                    i32.const 2
                    i32.and
                    i32.sub
                    i32.const 8
                    i32.shr_u
                    i32.store8 offset=6
                    local.get 1
                    i32.const 0
                    local.get 6
                    i32.const 4
                    i32.and
                    i32.sub
                    i32.const 8
                    i32.shr_u
                    i32.store8 offset=5
                    local.get 1
                    i32.const 0
                    local.get 6
                    i32.const 8
                    i32.and
                    i32.sub
                    i32.const 8
                    i32.shr_u
                    i32.store8 offset=4
                    local.get 1
                    i32.const 0
                    local.get 6
                    i32.const 16
                    i32.and
                    i32.sub
                    i32.const 8
                    i32.shr_u
                    i32.store8 offset=3
                    local.get 1
                    i32.const 0
                    local.get 6
                    i32.const 32
                    i32.and
                    i32.sub
                    i32.const 8
                    i32.shr_u
                    i32.store8 offset=2
                    local.get 1
                    i32.const 0
                    local.get 6
                    i32.const 64
                    i32.and
                    i32.sub
                    i32.const 8
                    i32.shr_u
                    i32.store8 offset=1
                    local.get 1
                    i32.const 0
                    local.get 6
                    i32.const 128
                    i32.and
                    i32.sub
                    i32.const 8
                    i32.shr_u
                    i32.store8
                    local.get 1
                    i32.const 8
                    i32.add
                    local.set 1
                    local.get 3
                    i32.const 1
                    i32.add
                    local.tee 3
                    local.get 11
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                local.get 1
                i32.const 0
                local.get 8
                local.get 11
                i32.add
                i32.load8_u
                local.tee 3
                i32.const 128
                i32.and
                i32.sub
                i32.const 8
                i32.shr_u
                i32.store8
                block  ;; label = @7
                  local.get 5
                  i32.const 1
                  i32.eq
                  br_if 0 (;@7;)
                  local.get 1
                  i32.const 0
                  local.get 3
                  i32.const 1
                  i32.shl
                  i32.const 128
                  i32.and
                  i32.sub
                  i32.const 8
                  i32.shr_u
                  i32.store8 offset=1
                  local.get 5
                  i32.const 2
                  i32.eq
                  br_if 0 (;@7;)
                  local.get 1
                  i32.const 0
                  local.get 3
                  i32.const 2
                  i32.shl
                  i32.const 128
                  i32.and
                  i32.sub
                  i32.const 8
                  i32.shr_u
                  i32.store8 offset=2
                  local.get 5
                  i32.const 3
                  i32.eq
                  br_if 0 (;@7;)
                  local.get 1
                  i32.const 0
                  local.get 3
                  i32.const 3
                  i32.shl
                  i32.const 128
                  i32.and
                  i32.sub
                  i32.const 8
                  i32.shr_u
                  i32.store8 offset=3
                  local.get 5
                  i32.const 4
                  i32.eq
                  br_if 0 (;@7;)
                  local.get 1
                  i32.const 0
                  local.get 3
                  i32.const 4
                  i32.shl
                  i32.const 128
                  i32.and
                  i32.sub
                  i32.const 8
                  i32.shr_u
                  i32.store8 offset=4
                  local.get 18
                  br_if 0 (;@7;)
                  local.get 1
                  i32.const 0
                  local.get 3
                  i32.const 5
                  i32.shl
                  i32.const 128
                  i32.and
                  i32.sub
                  i32.const 8
                  i32.shr_u
                  i32.store8 offset=5
                  local.get 19
                  br_if 0 (;@7;)
                  local.get 1
                  i32.const 0
                  local.get 3
                  i32.const 6
                  i32.shl
                  i32.const 128
                  i32.and
                  i32.sub
                  i32.const 8
                  i32.shr_u
                  i32.store8 offset=6
                end
                local.get 4
                local.get 14
                i32.add
                local.set 4
                local.get 8
                local.get 12
                i32.add
                local.set 8
                local.get 20
                i32.const 1
                i32.add
                local.tee 20
                local.get 15
                i32.ne
                br_if 0 (;@6;)
              end
              br 2 (;@3;)
            end
            local.get 11
            i32.const 2147483632
            i32.and
            local.tee 9
            i32.const 3
            i32.shl
            local.set 16
            local.get 4
            local.get 8
            local.get 11
            i32.add
            local.get 1
            local.get 12
            i32.mul
            i32.add
            i32.lt_u
            local.get 8
            local.get 4
            local.get 6
            i32.add
            local.get 3
            i32.add
            i32.lt_u
            i32.and
            local.get 12
            local.get 14
            i32.or
            i32.const 0
            i32.lt_s
            i32.or
            local.get 11
            i32.const 16
            i32.lt_u
            i32.or
            local.set 13
            i32.const 0
            local.set 6
            loop  ;; label = @5
              i32.const 0
              local.set 3
              local.get 4
              local.set 1
              block  ;; label = @6
                local.get 13
                i32.eqz
                if  ;; label = @7
                  local.get 1
                  local.get 16
                  i32.add
                  local.set 1
                  loop  ;; label = @8
                    local.get 4
                    local.get 3
                    i32.const 3
                    i32.shl
                    i32.add
                    local.tee 5
                    local.get 3
                    local.get 8
                    i32.add
                    v128.load align=1
                    local.tee 24
                    i16x8.extend_high_i8x16_u
                    local.tee 23
                    v128.const i32x4 0x00800080 0x00800080 0x00800080 0x00800080
                    v128.and
                    i16x8.neg
                    i32.const 8
                    i16x8.shr_u
                    local.tee 26
                    local.get 23
                    v128.const i32x4 0x00400040 0x00400040 0x00400040 0x00400040
                    v128.and
                    i16x8.neg
                    i32.const 8
                    i16x8.shr_u
                    local.tee 27
                    i8x16.shuffle 12 28 0 0 0 0 0 0 14 30 0 0 0 0 0 0
                    local.get 23
                    v128.const i32x4 0x00200020 0x00200020 0x00200020 0x00200020
                    v128.and
                    i16x8.neg
                    i32.const 8
                    i16x8.shr_u
                    local.tee 21
                    i16x8.extract_lane_u 6
                    i8x16.replace_lane 2
                    local.get 23
                    v128.const i32x4 0x00100010 0x00100010 0x00100010 0x00100010
                    v128.and
                    i16x8.neg
                    i32.const 8
                    i16x8.shr_u
                    local.tee 22
                    i16x8.extract_lane_u 6
                    i8x16.replace_lane 3
                    local.get 21
                    i16x8.extract_lane_u 7
                    i8x16.replace_lane 10
                    local.get 22
                    i16x8.extract_lane_u 7
                    i8x16.replace_lane 11
                    local.get 23
                    v128.const i32x4 0x00080008 0x00080008 0x00080008 0x00080008
                    v128.and
                    i16x8.neg
                    i32.const 8
                    i16x8.shr_u
                    local.tee 28
                    local.get 23
                    v128.const i32x4 0x00040004 0x00040004 0x00040004 0x00040004
                    v128.and
                    i16x8.neg
                    i32.const 8
                    i16x8.shr_u
                    local.tee 29
                    i8x16.shuffle 0 0 0 0 12 28 0 0 0 0 0 0 14 30 0 0
                    local.get 24
                    i16x8.extend_low_i8x16_u
                    local.tee 25
                    v128.const i32x4 0x00020002 0x00020002 0x00020002 0x00020002
                    v128.and
                    i16x8.neg
                    i32.const 8
                    i16x8.shr_u
                    local.get 23
                    v128.const i32x4 0x00020002 0x00020002 0x00020002 0x00020002
                    v128.and
                    i16x8.neg
                    i32.const 8
                    i16x8.shr_u
                    i8x16.narrow_i16x8_u
                    local.tee 23
                    local.get 24
                    v128.const i32x4 0x01010101 0x01010101 0x01010101 0x01010101
                    v128.and
                    i8x16.neg
                    local.tee 24
                    i8x16.shuffle 0 0 0 0 0 0 14 30 0 0 0 0 0 0 15 31
                    i8x16.shuffle 0 0 0 0 4 5 22 23 0 0 0 0 12 13 30 31
                    i8x16.shuffle 0 1 2 3 20 21 22 23 8 9 10 11 28 29 30 31
                    v128.store offset=112 align=1
                    local.get 5
                    local.get 26
                    local.get 27
                    i8x16.shuffle 8 24 0 0 0 0 0 0 10 26 0 0 0 0 0 0
                    local.get 21
                    i16x8.extract_lane_u 4
                    i8x16.replace_lane 2
                    local.get 22
                    i16x8.extract_lane_u 4
                    i8x16.replace_lane 3
                    local.get 21
                    i16x8.extract_lane_u 5
                    i8x16.replace_lane 10
                    local.get 22
                    i16x8.extract_lane_u 5
                    i8x16.replace_lane 11
                    local.get 28
                    local.get 29
                    i8x16.shuffle 0 0 0 0 8 24 0 0 0 0 0 0 10 26 0 0
                    local.get 23
                    local.get 24
                    i8x16.shuffle 0 0 0 0 0 0 12 28 0 0 0 0 0 0 13 29
                    i8x16.shuffle 0 0 0 0 4 5 22 23 0 0 0 0 12 13 30 31
                    i8x16.shuffle 0 1 2 3 20 21 22 23 8 9 10 11 28 29 30 31
                    v128.store offset=96 align=1
                    local.get 5
                    local.get 26
                    local.get 27
                    i8x16.shuffle 4 20 0 0 0 0 0 0 6 22 0 0 0 0 0 0
                    local.get 21
                    i16x8.extract_lane_u 2
                    i8x16.replace_lane 2
                    local.get 22
                    i16x8.extract_lane_u 2
                    i8x16.replace_lane 3
                    local.get 21
                    i16x8.extract_lane_u 3
                    i8x16.replace_lane 10
                    local.get 22
                    i16x8.extract_lane_u 3
                    i8x16.replace_lane 11
                    local.get 28
                    local.get 29
                    i8x16.shuffle 0 0 0 0 4 20 0 0 0 0 0 0 6 22 0 0
                    local.get 23
                    local.get 24
                    i8x16.shuffle 0 0 0 0 0 0 10 26 0 0 0 0 0 0 11 27
                    i8x16.shuffle 0 0 0 0 4 5 22 23 0 0 0 0 12 13 30 31
                    i8x16.shuffle 0 1 2 3 20 21 22 23 8 9 10 11 28 29 30 31
                    v128.store offset=80 align=1
                    local.get 5
                    local.get 26
                    local.get 27
                    i8x16.shuffle 0 16 0 0 0 0 0 0 2 18 0 0 0 0 0 0
                    local.get 21
                    i16x8.extract_lane_u 0
                    i8x16.replace_lane 2
                    local.get 22
                    i16x8.extract_lane_u 0
                    i8x16.replace_lane 3
                    local.get 21
                    i16x8.extract_lane_u 1
                    i8x16.replace_lane 10
                    local.get 22
                    i16x8.extract_lane_u 1
                    i8x16.replace_lane 11
                    local.get 28
                    local.get 29
                    i8x16.shuffle 0 0 0 0 0 16 0 0 0 0 0 0 2 18 0 0
                    local.get 23
                    local.get 24
                    i8x16.shuffle 0 0 0 0 0 0 8 24 0 0 0 0 0 0 9 25
                    i8x16.shuffle 0 0 0 0 4 5 22 23 0 0 0 0 12 13 30 31
                    i8x16.shuffle 0 1 2 3 20 21 22 23 8 9 10 11 28 29 30 31
                    v128.store offset=64 align=1
                    local.get 5
                    local.get 25
                    v128.const i32x4 0x00800080 0x00800080 0x00800080 0x00800080
                    v128.and
                    i16x8.neg
                    i32.const 8
                    i16x8.shr_u
                    local.tee 26
                    local.get 25
                    v128.const i32x4 0x00400040 0x00400040 0x00400040 0x00400040
                    v128.and
                    i16x8.neg
                    i32.const 8
                    i16x8.shr_u
                    local.tee 27
                    i8x16.shuffle 12 28 0 0 0 0 0 0 14 30 0 0 0 0 0 0
                    local.get 25
                    v128.const i32x4 0x00200020 0x00200020 0x00200020 0x00200020
                    v128.and
                    i16x8.neg
                    i32.const 8
                    i16x8.shr_u
                    local.tee 21
                    i16x8.extract_lane_u 6
                    i8x16.replace_lane 2
                    local.get 25
                    v128.const i32x4 0x00100010 0x00100010 0x00100010 0x00100010
                    v128.and
                    i16x8.neg
                    i32.const 8
                    i16x8.shr_u
                    local.tee 22
                    i16x8.extract_lane_u 6
                    i8x16.replace_lane 3
                    local.get 21
                    i16x8.extract_lane_u 7
                    i8x16.replace_lane 10
                    local.get 22
                    i16x8.extract_lane_u 7
                    i8x16.replace_lane 11
                    local.get 25
                    v128.const i32x4 0x00080008 0x00080008 0x00080008 0x00080008
                    v128.and
                    i16x8.neg
                    i32.const 8
                    i16x8.shr_u
                    local.tee 28
                    local.get 25
                    v128.const i32x4 0x00040004 0x00040004 0x00040004 0x00040004
                    v128.and
                    i16x8.neg
                    i32.const 8
                    i16x8.shr_u
                    local.tee 25
                    i8x16.shuffle 0 0 0 0 12 28 0 0 0 0 0 0 14 30 0 0
                    local.get 23
                    local.get 24
                    i8x16.shuffle 0 0 0 0 0 0 6 22 0 0 0 0 0 0 7 23
                    i8x16.shuffle 0 0 0 0 4 5 22 23 0 0 0 0 12 13 30 31
                    i8x16.shuffle 0 1 2 3 20 21 22 23 8 9 10 11 28 29 30 31
                    v128.store offset=48 align=1
                    local.get 5
                    local.get 26
                    local.get 27
                    i8x16.shuffle 8 24 0 0 0 0 0 0 10 26 0 0 0 0 0 0
                    local.get 21
                    i16x8.extract_lane_u 4
                    i8x16.replace_lane 2
                    local.get 22
                    i16x8.extract_lane_u 4
                    i8x16.replace_lane 3
                    local.get 21
                    i16x8.extract_lane_u 5
                    i8x16.replace_lane 10
                    local.get 22
                    i16x8.extract_lane_u 5
                    i8x16.replace_lane 11
                    local.get 28
                    local.get 25
                    i8x16.shuffle 0 0 0 0 8 24 0 0 0 0 0 0 10 26 0 0
                    local.get 23
                    local.get 24
                    i8x16.shuffle 0 0 0 0 0 0 4 20 0 0 0 0 0 0 5 21
                    i8x16.shuffle 0 0 0 0 4 5 22 23 0 0 0 0 12 13 30 31
                    i8x16.shuffle 0 1 2 3 20 21 22 23 8 9 10 11 28 29 30 31
                    v128.store offset=32 align=1
                    local.get 5
                    local.get 26
                    local.get 27
                    i8x16.shuffle 4 20 0 0 0 0 0 0 6 22 0 0 0 0 0 0
                    local.get 21
                    i16x8.extract_lane_u 2
                    i8x16.replace_lane 2
                    local.get 22
                    i16x8.extract_lane_u 2
                    i8x16.replace_lane 3
                    local.get 21
                    i16x8.extract_lane_u 3
                    i8x16.replace_lane 10
                    local.get 22
                    i16x8.extract_lane_u 3
                    i8x16.replace_lane 11
                    local.get 28
                    local.get 25
                    i8x16.shuffle 0 0 0 0 4 20 0 0 0 0 0 0 6 22 0 0
                    local.get 23
                    local.get 24
                    i8x16.shuffle 0 0 0 0 0 0 2 18 0 0 0 0 0 0 3 19
                    i8x16.shuffle 0 0 0 0 4 5 22 23 0 0 0 0 12 13 30 31
                    i8x16.shuffle 0 1 2 3 20 21 22 23 8 9 10 11 28 29 30 31
                    v128.store offset=16 align=1
                    local.get 5
                    local.get 26
                    local.get 27
                    i8x16.shuffle 0 16 0 0 0 0 0 0 2 18 0 0 0 0 0 0
                    local.get 21
                    i16x8.extract_lane_u 0
                    i8x16.replace_lane 2
                    local.get 22
                    i16x8.extract_lane_u 0
                    i8x16.replace_lane 3
                    local.get 21
                    i16x8.extract_lane_u 1
                    i8x16.replace_lane 10
                    local.get 22
                    i16x8.extract_lane_u 1
                    i8x16.replace_lane 11
                    local.get 28
                    local.get 25
                    i8x16.shuffle 0 0 0 0 0 16 0 0 0 0 0 0 2 18 0 0
                    local.get 23
                    local.get 24
                    i8x16.shuffle 0 0 0 0 0 0 0 16 0 0 0 0 0 0 1 17
                    i8x16.shuffle 0 0 0 0 4 5 22 23 0 0 0 0 12 13 30 31
                    i8x16.shuffle 0 1 2 3 20 21 22 23 8 9 10 11 28 29 30 31
                    v128.store align=1
                    local.get 3
                    i32.const 16
                    i32.add
                    local.tee 3
                    local.get 9
                    i32.ne
                    br_if 0 (;@8;)
                  end
                  local.get 9
                  local.tee 3
                  local.get 11
                  i32.eq
                  br_if 1 (;@6;)
                end
                loop  ;; label = @7
                  local.get 1
                  i32.const 0
                  local.get 3
                  local.get 8
                  i32.add
                  i32.load8_u
                  local.tee 5
                  i32.const 1
                  i32.and
                  i32.sub
                  i32.store8 offset=7
                  local.get 1
                  i32.const 0
                  local.get 5
                  i32.const 2
                  i32.and
                  i32.sub
                  i32.const 8
                  i32.shr_u
                  i32.store8 offset=6
                  local.get 1
                  i32.const 0
                  local.get 5
                  i32.const 4
                  i32.and
                  i32.sub
                  i32.const 8
                  i32.shr_u
                  i32.store8 offset=5
                  local.get 1
                  i32.const 0
                  local.get 5
                  i32.const 8
                  i32.and
                  i32.sub
                  i32.const 8
                  i32.shr_u
                  i32.store8 offset=4
                  local.get 1
                  i32.const 0
                  local.get 5
                  i32.const 16
                  i32.and
                  i32.sub
                  i32.const 8
                  i32.shr_u
                  i32.store8 offset=3
                  local.get 1
                  i32.const 0
                  local.get 5
                  i32.const 32
                  i32.and
                  i32.sub
                  i32.const 8
                  i32.shr_u
                  i32.store8 offset=2
                  local.get 1
                  i32.const 0
                  local.get 5
                  i32.const 64
                  i32.and
                  i32.sub
                  i32.const 8
                  i32.shr_u
                  i32.store8 offset=1
                  local.get 1
                  i32.const 0
                  local.get 5
                  i32.const 128
                  i32.and
                  i32.sub
                  i32.const 8
                  i32.shr_u
                  i32.store8
                  local.get 1
                  i32.const 8
                  i32.add
                  local.set 1
                  local.get 3
                  i32.const 1
                  i32.add
                  local.tee 3
                  local.get 11
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              local.get 4
              local.get 14
              i32.add
              local.set 4
              local.get 8
              local.get 12
              i32.add
              local.set 8
              local.get 6
              i32.const 1
              i32.add
              local.tee 6
              local.get 15
              i32.ne
              br_if 0 (;@5;)
            end
            br 1 (;@3;)
          end
          local.get 5
          i32.eqz
          br_if 0 (;@3;)
          local.get 5
          i32.const 1
          i32.eq
          local.set 9
          local.get 5
          i32.const 2
          i32.eq
          local.set 6
          local.get 5
          i32.const 3
          i32.eq
          local.set 16
          local.get 5
          i32.const 4
          i32.eq
          local.set 13
          local.get 5
          i32.const 5
          i32.eq
          local.set 18
          local.get 5
          i32.const 6
          i32.eq
          local.set 5
          i32.const 0
          local.set 1
          loop  ;; label = @4
            local.get 4
            i32.const 0
            local.get 8
            local.get 11
            i32.add
            i32.load8_u
            local.tee 3
            i32.const 128
            i32.and
            i32.sub
            i32.const 8
            i32.shr_u
            i32.store8
            block  ;; label = @5
              local.get 9
              br_if 0 (;@5;)
              local.get 4
              i32.const 0
              local.get 3
              i32.const 1
              i32.shl
              i32.const 128
              i32.and
              i32.sub
              i32.const 8
              i32.shr_u
              i32.store8 offset=1
              local.get 6
              br_if 0 (;@5;)
              local.get 4
              i32.const 0
              local.get 3
              i32.const 2
              i32.shl
              i32.const 128
              i32.and
              i32.sub
              i32.const 8
              i32.shr_u
              i32.store8 offset=2
              local.get 16
              br_if 0 (;@5;)
              local.get 4
              i32.const 0
              local.get 3
              i32.const 3
              i32.shl
              i32.const 128
              i32.and
              i32.sub
              i32.const 8
              i32.shr_u
              i32.store8 offset=3
              local.get 13
              br_if 0 (;@5;)
              local.get 4
              i32.const 0
              local.get 3
              i32.const 4
              i32.shl
              i32.const 128
              i32.and
              i32.sub
              i32.const 8
              i32.shr_u
              i32.store8 offset=4
              local.get 18
              br_if 0 (;@5;)
              local.get 4
              i32.const 0
              local.get 3
              i32.const 5
              i32.shl
              i32.const 128
              i32.and
              i32.sub
              i32.const 8
              i32.shr_u
              i32.store8 offset=5
              local.get 5
              br_if 0 (;@5;)
              local.get 4
              i32.const 0
              local.get 3
              i32.const 6
              i32.shl
              i32.const 128
              i32.and
              i32.sub
              i32.const 8
              i32.shr_u
              i32.store8 offset=6
            end
            local.get 4
            local.get 14
            i32.add
            local.set 4
            local.get 8
            local.get 12
            i32.add
            local.set 8
            local.get 1
            i32.const 1
            i32.add
            local.tee 1
            local.get 15
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.set 1
      end
      local.get 0
      i32.load offset=1072
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.load offset=28
        local.get 0
        i32.load offset=20
        i32.sub
        i32.const 1
        i32.add
        local.tee 4
        i32.const 2
        i32.shl
        i32.const 2
        call $fn_313
        local.set 9
        local.get 0
        i32.load offset=1072
        local.set 3
        local.get 0
        local.get 9
        i32.store offset=1072
        local.get 3
        if  ;; label = @3
          local.get 3
          call $free_if_nonzero_208
          local.get 0
          i32.load offset=1072
          local.set 9
        end
        local.get 0
        local.get 9
        i32.store offset=1076
        local.get 0
        local.get 9
        local.get 4
        i32.const 1
        i32.shl
        i32.add
        i32.store offset=1080
      end
      local.get 1
      local.get 2
      i32.load
      local.get 2
      i32.load offset=4
      call $fn_2674
      local.set 9
      i32.const 1122
      local.set 5
      local.get 2
      i32.load
      local.set 4
      local.get 2
      i32.load offset=8
      local.set 10
      local.get 1
      i32.load offset=20
      local.set 12
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 17
            i32.load8_u
            local.tee 3
            i32.const 1
            i32.sub
            br_table 1 (;@3;) 1 (;@3;) 0 (;@4;) 2 (;@2;) 0 (;@4;)
          end
          i32.const 0
          local.set 5
          br 1 (;@2;)
        end
        i32.const 1123
        local.set 5
        i32.const 1
        local.set 3
      end
      local.get 10
      local.get 4
      i32.sub
      local.set 6
      local.get 7
      i32.const 0
      i32.store offset=20
      local.get 7
      i64.const 0
      i64.store offset=12 align=4
      local.get 7
      local.get 3
      i32.store8 offset=28
      local.get 7
      local.get 12
      i32.store offset=24
      local.get 7
      local.get 4
      i32.store offset=8
      local.get 7
      local.get 10
      i32.store offset=16
      local.get 7
      local.get 0
      i32.load offset=1072
      i32.store offset=4
      local.get 7
      i32.const 8
      i32.add
      local.set 14
      local.get 2
      i32.load offset=12
      local.set 11
      local.get 2
      i32.load offset=4
      local.set 1
      loop  ;; label = @2
        local.get 1
        local.get 0
        i32.load offset=16
        local.tee 10
        i32.load offset=4
        local.tee 8
        i32.sub
        local.set 15
        local.get 10
        i32.load offset=16
        local.tee 17
        i32.const 12
        i32.add
        local.tee 16
        local.set 3
        loop  ;; label = @3
          local.get 3
          local.tee 4
          i32.const 8
          i32.add
          local.set 3
          local.get 4
          i32.load
          local.tee 13
          local.get 15
          i32.lt_s
          br_if 0 (;@3;)
        end
        local.get 11
        local.get 8
        local.get 13
        i32.add
        i32.const 1
        i32.add
        local.tee 15
        i32.lt_s
        local.set 13
        local.get 2
        i32.load
        local.get 10
        i32.load
        i32.sub
        local.tee 10
        local.get 4
        i32.load offset=4
        local.get 16
        local.get 17
        i32.load offset=4
        i32.const 3
        i32.shl
        i32.add
        i32.add
        local.tee 3
        i32.load8_u
        local.tee 8
        i32.ge_s
        if  ;; label = @3
          loop  ;; label = @4
            local.get 10
            local.get 8
            i32.sub
            local.set 10
            local.get 3
            i32.load8_u offset=2
            local.set 8
            local.get 3
            i32.const 2
            i32.add
            local.set 3
            local.get 8
            local.get 10
            i32.le_s
            br_if 0 (;@4;)
          end
        end
        local.get 11
        local.get 15
        local.get 13
        select
        local.set 4
        local.get 8
        local.get 10
        i32.sub
        local.set 10
        loop  ;; label = @3
          local.get 9
          local.get 6
          local.get 3
          local.get 10
          local.get 7
          i32.load offset=4
          local.get 5
          call_indirect (type 9)
          local.get 7
          local.get 1
          i32.store offset=12
          local.get 7
          local.get 1
          i32.const 1
          i32.add
          local.tee 1
          i32.store offset=20
          local.get 0
          i32.load offset=12
          local.tee 8
          local.get 7
          i32.const 4
          i32.add
          local.get 14
          local.get 8
          i32.load
          i32.load offset=28
          call_indirect (type 4)
          local.get 9
          local.get 12
          i32.add
          local.set 9
          local.get 1
          local.get 4
          i32.lt_s
          br_if 0 (;@3;)
        end
        local.get 1
        local.get 11
        i32.lt_s
        br_if 0 (;@2;)
      end
    end
    local.get 7
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 10865
  ;; Public source: SkAAClipBlitter::blitRect(int, int, int, int) | src/core/SkAAClip.cpp | match: exact
  ;; Initial table slot: 1129
  (func $fn_10865 (type 9) (param i32 i32 i32 i32 i32)
    (local i32)
    local.get 0
    i32.load offset=16
    local.get 1
    local.get 2
    local.get 1
    local.get 3
    i32.add
    local.get 2
    local.get 4
    i32.add
    call $fn_932
    i32.eqz
    if  ;; label = @1
      block  ;; label = @2
        local.get 4
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 4
        i32.const 1
        i32.and
        if (result i32)  ;; label = @3
          local.get 0
          local.get 1
          local.get 2
          local.get 3
          local.get 0
          i32.load
          i32.load offset=8
          call_indirect (type 6)
          local.get 2
          i32.const 1
          i32.add
          local.set 2
          local.get 4
          i32.const 1
          i32.sub
        else
          local.get 4
        end
        local.set 5
        local.get 4
        i32.const 1
        i32.eq
        br_if 0 (;@2;)
        loop  ;; label = @3
          local.get 0
          local.get 1
          local.get 2
          local.get 3
          local.get 0
          i32.load
          i32.load offset=8
          call_indirect (type 6)
          local.get 0
          local.get 1
          local.get 2
          i32.const 1
          i32.add
          local.get 3
          local.get 0
          i32.load
          i32.load offset=8
          call_indirect (type 6)
          local.get 2
          i32.const 2
          i32.add
          local.set 2
          local.get 5
          i32.const 3
          i32.sub
          local.get 5
          i32.const 2
          i32.sub
          local.set 5
          i32.const -2
          i32.lt_u
          br_if 0 (;@3;)
        end
      end
      return
    end
    local.get 0
    i32.load offset=12
    local.tee 0
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 0
    i32.load
    i32.load offset=20
    call_indirect (type 9))
  ;; Function 10866
  ;; Public source: SkAAClipBlitter::blitV(int, int, int, unsigned char) | src/core/SkAAClip.cpp | match: exact
  ;; Initial table slot: 1128
  (func $fn_10866 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=16
    local.get 1
    local.get 2
    local.get 1
    i32.const 1
    i32.add
    local.get 2
    local.get 3
    i32.add
    call $fn_932
    i32.eqz
    if  ;; label = @1
      loop  ;; label = @2
        local.get 2
        local.get 0
        i32.load offset=16
        local.tee 10
        i32.load offset=4
        local.tee 7
        i32.sub
        local.set 8
        local.get 10
        i32.load offset=16
        local.tee 11
        i32.const 12
        i32.add
        local.tee 12
        local.set 5
        loop  ;; label = @3
          local.get 5
          local.tee 6
          i32.const 8
          i32.add
          local.set 5
          local.get 6
          i32.load
          local.tee 9
          local.get 8
          i32.lt_s
          br_if 0 (;@3;)
        end
        local.get 7
        local.get 9
        i32.add
        local.tee 9
        local.get 2
        i32.sub
        local.tee 5
        i32.const 1
        i32.add
        local.get 3
        local.get 3
        local.get 5
        i32.gt_s
        select
        local.set 8
        local.get 1
        local.get 10
        i32.load
        i32.sub
        local.tee 7
        local.get 6
        i32.load offset=4
        local.get 12
        local.get 11
        i32.load offset=4
        i32.const 3
        i32.shl
        i32.add
        i32.add
        local.tee 5
        i32.load8_u
        local.tee 6
        i32.ge_s
        if  ;; label = @3
          loop  ;; label = @4
            local.get 7
            local.get 6
            i32.sub
            local.set 7
            local.get 5
            i32.load8_u offset=2
            local.set 6
            local.get 5
            i32.const 2
            i32.add
            local.set 5
            local.get 6
            local.get 7
            i32.le_s
            br_if 0 (;@4;)
          end
        end
        local.get 3
        local.get 8
        i32.sub
        local.set 3
        local.get 5
        i32.load8_u offset=1
        local.get 4
        i32.mul
        i32.const 128
        i32.add
        local.tee 6
        i32.const 8
        i32.shr_u
        local.get 6
        i32.add
        local.tee 5
        i32.const 256
        i32.ge_u
        if  ;; label = @3
          local.get 0
          i32.load offset=12
          local.tee 6
          local.get 1
          local.get 2
          local.get 8
          local.get 5
          i32.const 8
          i32.shr_u
          local.get 6
          i32.load
          i32.load offset=16
          call_indirect (type 9)
        end
        local.get 9
        i32.const 1
        i32.add
        local.set 2
        local.get 3
        i32.const 0
        i32.gt_s
        br_if 0 (;@2;)
      end
      return
    end
    local.get 0
    i32.load offset=12
    local.tee 0
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 0
    i32.load
    i32.load offset=16
    call_indirect (type 9))
  ;; Function 10867
  ;; Public source: SkAAClipBlitter::blitAntiH(int, int, unsigned char const*, short const*) | src/core/SkAAClip.cpp | match: exact
  ;; Initial table slot: 1127
  (func $fn_10867 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 2
    local.get 0
    i32.load offset=16
    local.tee 10
    i32.load offset=4
    i32.sub
    local.set 7
    local.get 10
    i32.load offset=16
    local.tee 8
    i32.const 12
    i32.add
    local.tee 9
    local.set 5
    loop  ;; label = @1
      local.get 5
      local.tee 6
      i32.const 8
      i32.add
      local.set 5
      local.get 6
      i32.load
      local.get 7
      i32.lt_s
      br_if 0 (;@1;)
    end
    local.get 1
    local.get 10
    i32.load
    i32.sub
    local.tee 5
    local.get 6
    i32.load offset=4
    local.get 9
    local.get 8
    i32.load offset=4
    i32.const 3
    i32.shl
    i32.add
    i32.add
    local.tee 10
    i32.load8_u
    local.tee 6
    i32.ge_s
    if  ;; label = @1
      loop  ;; label = @2
        local.get 5
        local.get 6
        i32.sub
        local.set 5
        local.get 10
        i32.load8_u offset=2
        local.set 6
        local.get 10
        i32.const 2
        i32.add
        local.set 10
        local.get 5
        local.get 6
        i32.ge_s
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=1072
      if  ;; label = @2
        local.get 0
        i32.load offset=1076
        local.set 8
        local.get 0
        i32.load offset=1080
        local.set 9
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=28
      local.get 0
      i32.load offset=20
      i32.sub
      i32.const 1
      i32.add
      local.tee 9
      i32.const 2
      i32.shl
      i32.const 2
      call $fn_313
      local.set 8
      local.get 0
      i32.load offset=1072
      local.set 7
      local.get 0
      local.get 8
      i32.store offset=1072
      local.get 7
      if  ;; label = @2
        local.get 7
        call $free_if_nonzero_208
        local.get 0
        i32.load offset=1072
        local.set 8
      end
      local.get 0
      local.get 8
      i32.store offset=1076
      local.get 0
      local.get 8
      local.get 9
      i32.const 1
      i32.shl
      i32.add
      local.tee 9
      i32.store offset=1080
    end
    local.get 4
    i32.load16_u
    local.tee 11
    if  ;; label = @1
      local.get 6
      local.get 5
      i32.sub
      local.set 5
      local.get 11
      i32.extend16_s
      local.set 6
      loop  ;; label = @2
        local.get 10
        i32.load8_u offset=1
        local.set 14
        block  ;; label = @3
          loop  ;; label = @4
            local.get 3
            i32.load8_u
            local.set 7
            local.get 8
            local.get 5
            local.get 6
            local.get 5
            local.get 6
            i32.lt_s
            local.tee 13
            select
            local.tee 12
            i32.store16
            local.get 9
            local.get 7
            local.get 14
            i32.mul
            i32.const 128
            i32.add
            local.tee 7
            i32.const 8
            i32.shr_u
            local.get 7
            i32.add
            i32.const 8
            i32.shr_u
            i32.store8
            local.get 8
            local.get 12
            i32.const 1
            i32.shl
            i32.add
            local.set 8
            local.get 13
            if (result i32)  ;; label = @5
              local.get 6
              local.get 12
              i32.sub
            else
              local.get 4
              local.get 11
              i32.extend16_s
              local.tee 7
              i32.const 1
              i32.shl
              i32.add
              local.tee 4
              i32.load16_u
              local.tee 11
              i32.eqz
              br_if 2 (;@3;)
              local.get 3
              local.get 7
              i32.add
              local.set 3
              local.get 11
              i32.extend16_s
            end
            local.get 9
            local.get 12
            i32.add
            local.set 9
            local.get 5
            local.get 6
            i32.gt_s
            local.set 13
            local.get 5
            local.get 12
            i32.sub
            local.set 5
            local.set 6
            local.get 13
            br_if 0 (;@4;)
          end
          local.get 10
          i32.load8_u offset=2
          local.set 5
          local.get 10
          i32.const 2
          i32.add
          local.set 10
          br 1 (;@2;)
        end
      end
      local.get 8
      i32.const 0
      i32.store16
      local.get 0
      i32.load offset=1080
      local.set 9
    end
    local.get 0
    i32.load offset=12
    local.tee 3
    local.get 1
    local.get 2
    local.get 9
    local.get 0
    i32.load offset=1076
    local.get 3
    i32.load
    i32.load offset=12
    call_indirect (type 9))
  ;; Function 10868
  ;; Public source: SkAAClipBlitter::blitH(int, int, int) | src/core/SkAAClip.cpp | match: exact
  ;; Initial table slot: 1126
  (func $fn_10868 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    local.get 2
    local.get 0
    i32.load offset=16
    local.tee 6
    i32.load offset=4
    i32.sub
    local.set 4
    local.get 6
    i32.load offset=16
    local.tee 8
    i32.const 12
    i32.add
    local.tee 9
    local.set 7
    loop  ;; label = @1
      local.get 7
      local.tee 5
      i32.const 8
      i32.add
      local.set 7
      local.get 5
      i32.load
      local.get 4
      i32.lt_s
      br_if 0 (;@1;)
    end
    block  ;; label = @1
      local.get 1
      local.get 6
      i32.load
      i32.sub
      local.tee 6
      local.get 5
      i32.load offset=4
      local.get 9
      local.get 8
      i32.load offset=4
      i32.const 3
      i32.shl
      i32.add
      i32.add
      local.tee 5
      i32.load8_u
      local.tee 4
      i32.lt_s
      if  ;; label = @2
        local.get 5
        local.set 7
        br 1 (;@1;)
      end
      loop  ;; label = @2
        local.get 6
        local.get 4
        i32.sub
        local.set 6
        local.get 5
        i32.load8_u offset=2
        local.set 4
        local.get 5
        i32.const 2
        i32.add
        local.tee 7
        local.set 5
        local.get 4
        local.get 6
        i32.le_s
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      block  ;; label = @2
        local.get 4
        local.get 6
        i32.sub
        local.tee 6
        local.get 3
        i32.lt_s
        local.tee 9
        br_if 0 (;@2;)
        local.get 7
        i32.load8_u offset=1
        local.tee 5
        i32.eqz
        br_if 1 (;@1;)
        local.get 5
        i32.const 255
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=12
        local.tee 0
        local.get 1
        local.get 2
        local.get 3
        local.get 0
        i32.load
        i32.load offset=8
        call_indirect (type 6)
        return
      end
      block  ;; label = @2
        local.get 0
        i32.load offset=1072
        if  ;; label = @3
          local.get 0
          i32.load offset=1080
          local.set 8
          local.get 0
          i32.load offset=1076
          local.set 4
          br 1 (;@2;)
        end
        local.get 0
        i32.load offset=28
        local.get 0
        i32.load offset=20
        i32.sub
        i32.const 1
        i32.add
        local.tee 8
        i32.const 2
        i32.shl
        i32.const 2
        call $fn_313
        local.set 4
        local.get 0
        i32.load offset=1072
        local.set 5
        local.get 0
        local.get 4
        i32.store offset=1072
        local.get 5
        if  ;; label = @3
          local.get 5
          call $free_if_nonzero_208
          local.get 0
          i32.load offset=1072
          local.set 4
        end
        local.get 0
        local.get 4
        i32.store offset=1076
        local.get 0
        local.get 4
        local.get 8
        i32.const 1
        i32.shl
        i32.add
        local.tee 8
        i32.store offset=1080
      end
      local.get 4
      local.get 6
      local.get 3
      local.get 9
      select
      local.tee 6
      i32.store16
      local.get 8
      local.get 7
      i32.load8_u offset=1
      i32.store8
      local.get 4
      local.get 6
      i32.const 1
      i32.shl
      i32.add
      local.set 5
      local.get 3
      local.get 6
      i32.sub
      local.tee 4
      if  ;; label = @2
        loop  ;; label = @3
          local.get 5
          local.get 7
          i32.load8_u offset=2
          local.tee 3
          local.get 4
          local.get 3
          local.get 4
          i32.lt_s
          select
          local.tee 3
          i32.store16
          local.get 6
          local.get 8
          i32.add
          local.tee 8
          local.get 7
          i32.load8_u offset=3
          i32.store8
          local.get 7
          i32.const 2
          i32.add
          local.set 7
          local.get 5
          local.get 3
          i32.const 1
          i32.shl
          i32.add
          local.set 5
          local.get 4
          local.get 3
          local.tee 6
          i32.sub
          local.tee 4
          br_if 0 (;@3;)
        end
      end
      local.get 5
      i32.const 0
      i32.store16
      local.get 0
      i32.load offset=12
      local.tee 3
      local.get 1
      local.get 2
      local.get 0
      i32.load offset=1080
      local.get 0
      i32.load offset=1076
      local.get 3
      i32.load
      i32.load offset=12
      call_indirect (type 9)
    end)
  ;; Function 10869
  ;; Public source: SkAAClipBlitter::~SkAAClipBlitter() | match: likely
  ;; Initial table slot: 1125
  (func $fn_10869 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.load offset=1072
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=1072
    local.get 0
    i32.const 914296
    i32.store
    local.get 1
    if  ;; label = @1
      local.get 1
      call $free_if_nonzero_208
    end
    local.get 0
    i32.load offset=40
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=40
    local.get 1
    if  ;; label = @1
      local.get 1
      call $free_if_nonzero_208
    end
    local.get 0
    call $fn_410
    call $free)
  ;; Function 10870
  ;; Public source: SkAAClip::Builder::operateY(SkAAClip const&, SkAAClip const&, SkClipOp)::$_0::__invoke(unsigned int, unsigned int) | src/core/SkAAClip.cpp | match: exact
  ;; Initial table slot: 1121
  (func $fn_10870 (type 3) (param i32 i32) (result i32)
    i32.const 255
    local.get 1
    i32.sub
    local.get 0
    i32.mul
    i32.const 128
    i32.add
    local.tee 0
    i32.const 8
    i32.shr_u
    local.get 0
    i32.add
    i32.const 8
    i32.shr_u)
  ;; Function 10871
  ;; Public source: SkAAClip::Builder::operateY(SkAAClip const&, SkAAClip const&, SkClipOp)::$_1::__invoke(unsigned int, unsigned int) | src/core/SkAAClip.cpp | match: exact
  ;; Initial table slot: 1120
  (func $fn_10871 (type 3) (param i32 i32) (result i32)
    local.get 0
    local.get 1
    i32.mul
    i32.const 128
    i32.add
    local.tee 0
    i32.const 8
    i32.shr_u
    local.get 0
    i32.add
    i32.const 8
    i32.shr_u)
  ;; Function 10872
  ;; Public source: RunBasedAdditiveBlitter::flush_if_y_changed(int, int) | src/core/SkScan_AAAPath.cpp | match: exact
  ;; Initial table slot: 1115
  (func $fn_10872 (type 4) (param i32 i32 i32)
    local.get 1
    local.get 2
    i32.xor
    i32.const 65536
    i32.ge_u
    if  ;; label = @1
      local.get 0
      call $fn_1053
    end)
  ;; Function 10873
  ;; Public source: RunBasedAdditiveBlitter::getRealBlitter(bool) | src/core/SkScan_AAAPath.cpp | match: exact
  ;; Initial table slot: 1110
  (func $fn_10873 (type 3) (param i32 i32) (result i32)
    local.get 0
    i32.load offset=12)
  ;; Function 10874
  ;; Public source: MaskAdditiveBlitter::getWidth() | src/core/SkScan_AAAPath.cpp | match: exact
  ;; Initial table slot: 1103
  (func $fn_10874 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=52
    local.get 0
    i32.load offset=44
    i32.sub)
  ;; Function 10875
  ;; Public source: MaskAdditiveBlitter::getRealBlitter(bool) | src/core/SkScan_AAAPath.cpp | match: exact
  ;; Initial table slot: 1099
  (func $fn_10875 (type 3) (param i32 i32) (result i32)
    local.get 0
    i32.load offset=12
    local.get 0
    local.get 1
    select)
  ;; Function 10876
  ;; Public source: MaskAdditiveBlitter::~MaskAdditiveBlitter() | match: likely
  ;; Initial table slot: 1093
  (func $fn_10876 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.const 914044
    i32.store
    local.get 0
    i32.load offset=12
    local.tee 1
    local.get 0
    i32.const 16
    i32.add
    local.get 0
    i32.const 44
    i32.add
    local.get 1
    i32.load
    i32.load offset=28
    call_indirect (type 4)
    local.get 0
    call $fn_410
    call $free)
  ;; Function 10877
  ;; Public source: RunBasedAdditiveBlitter::~RunBasedAdditiveBlitter() | src/core/SkScan_AAAPath.cpp | match: exact
  ;; Initial table slot: 1105
  (func $fn_10877 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 914128
    i32.store
    local.get 0
    call $fn_1053
    local.get 0
    call $fn_410)
  ;; Function 10878
  ;; Public source: MaskAdditiveBlitter::~MaskAdditiveBlitter() | src/core/SkScan_AAAPath.cpp | match: exact
  ;; Initial table slot: 1092
  (func $fn_10878 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 914044
    i32.store
    local.get 0
    i32.load offset=12
    local.tee 1
    local.get 0
    i32.const 16
    i32.add
    local.get 0
    i32.const 44
    i32.add
    local.get 1
    i32.load
    i32.load offset=28
    call_indirect (type 4)
    local.get 0
    call $fn_410)
  ;; Function 10879
  ;; Public source: compare_edges(SkAnalyticEdge const*, SkAnalyticEdge const*) | src/core/SkScan_AAAPath.cpp | match: exact
  ;; Initial table slot: 1091
  (func $fn_10879 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.load offset=24
    local.tee 2
    local.get 1
    i32.load offset=24
    local.tee 3
    i32.ne
    if  ;; label = @1
      local.get 2
      local.get 3
      i32.lt_s
      return
    end
    local.get 0
    i32.load offset=8
    local.tee 2
    local.get 1
    i32.load offset=8
    local.tee 3
    i32.ne
    if  ;; label = @1
      local.get 2
      local.get 3
      i32.lt_s
      return
    end
    local.get 0
    i32.load offset=12
    local.get 1
    i32.load offset=12
    i32.lt_s)
  ;; Function 10880
  ;; Public source: SafeRLEAdditiveBlitter::blitAntiH(int, int, int, unsigned char) | src/core/SkScan_AAAPath.cpp | match: exact
  ;; Initial table slot: 1119
  (func $fn_10880 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=16
    local.get 2
    i32.ne
    if  ;; label = @1
      local.get 0
      call $fn_1053
      local.get 0
      local.get 2
      i32.store offset=16
    end
    local.get 0
    i32.load offset=20
    local.get 1
    local.get 0
    i32.load offset=24
    i32.sub
    local.tee 1
    i32.const 0
    local.get 1
    i32.const 0
    i32.gt_s
    select
    local.tee 2
    i32.sub
    local.tee 5
    local.get 1
    i32.const 31
    i32.shr_s
    local.get 1
    i32.and
    local.get 3
    i32.add
    local.tee 1
    local.get 1
    local.get 5
    i32.gt_s
    select
    local.tee 9
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 0
      i32.load offset=52
      local.tee 3
      local.get 2
      i32.gt_s
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store offset=52
        i32.const 0
        local.set 3
      end
      local.get 0
      i32.load offset=48
      local.set 8
      local.get 0
      i32.load offset=44
      local.tee 5
      local.get 2
      i32.const 1
      i32.shl
      i32.add
      local.set 1
      block  ;; label = @2
        local.get 2
        local.get 3
        i32.sub
        local.tee 6
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 3
        local.get 8
        i32.add
        local.set 7
        local.get 5
        local.get 3
        i32.const 1
        i32.shl
        i32.add
        local.set 5
        loop  ;; label = @3
          local.get 5
          i32.load16_s
          local.tee 3
          local.get 6
          i32.gt_s
          if  ;; label = @4
            local.get 6
            local.get 7
            i32.add
            local.get 7
            i32.load8_u
            i32.store8
            local.get 5
            local.get 6
            i32.store16
            local.get 5
            local.get 6
            i32.const 1
            i32.shl
            i32.add
            local.get 3
            local.get 6
            i32.sub
            i32.store16
            br 2 (;@2;)
          end
          local.get 3
          local.get 7
          i32.add
          local.set 7
          local.get 5
          local.get 3
          i32.const 1
          i32.shl
          i32.add
          local.set 5
          local.get 6
          local.get 3
          i32.sub
          local.tee 6
          i32.const 0
          i32.gt_s
          br_if 0 (;@3;)
        end
      end
      local.get 2
      local.get 9
      i32.add
      local.set 10
      local.get 2
      local.get 8
      i32.add
      local.set 6
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.load16_s
          local.tee 3
          local.get 9
          i32.gt_s
          if  ;; label = @4
            local.get 9
            local.set 7
            local.get 6
            local.set 8
            local.get 1
            local.set 5
            br 1 (;@3;)
          end
          local.get 1
          local.set 5
          local.get 6
          local.set 8
          local.get 9
          local.set 7
          loop  ;; label = @4
            local.get 7
            local.get 3
            i32.sub
            local.tee 7
            i32.const 0
            i32.le_s
            br_if 2 (;@2;)
            local.get 3
            local.get 8
            i32.add
            local.set 8
            local.get 7
            local.get 5
            local.get 3
            i32.const 1
            i32.shl
            i32.add
            local.tee 5
            i32.load16_s
            local.tee 3
            i32.ge_s
            br_if 0 (;@4;)
          end
        end
        local.get 7
        local.get 8
        i32.add
        local.get 8
        i32.load8_u
        i32.store8
        local.get 5
        local.get 7
        i32.store16
        local.get 5
        local.get 7
        i32.const 1
        i32.shl
        i32.add
        local.get 3
        local.get 7
        i32.sub
        i32.store16
      end
      loop  ;; label = @2
        local.get 6
        local.get 1
        i32.load16_s
        local.tee 3
        i32.add
        local.set 6
        local.get 1
        local.get 3
        i32.const 1
        i32.shl
        i32.add
        local.set 1
        local.get 9
        local.get 3
        i32.sub
        local.tee 9
        i32.const 0
        i32.gt_s
        br_if 0 (;@2;)
      end
      local.get 0
      local.get 6
      local.get 0
      i32.load offset=48
      i32.sub
      i32.store offset=52
      loop  ;; label = @2
        local.get 0
        i32.load offset=48
        local.get 2
        i32.add
        local.tee 1
        i32.const 255
        local.get 1
        i32.load8_u
        local.get 4
        i32.add
        local.tee 1
        local.get 1
        i32.const 255
        i32.ge_u
        select
        i32.store8
        local.get 2
        local.get 0
        i32.load offset=44
        local.get 2
        i32.const 1
        i32.shl
        i32.add
        i32.load16_s
        i32.add
        local.tee 2
        local.get 10
        i32.lt_s
        br_if 0 (;@2;)
      end
    end)
  ;; Function 10881
  ;; Public source: SafeRLEAdditiveBlitter::blitAntiH(int, int, unsigned char) | src/core/SkScan_AAAPath.cpp | match: exact
  ;; Initial table slot: 1118
  (func $fn_10881 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=16
    local.get 2
    i32.ne
    if  ;; label = @1
      local.get 0
      call $fn_1053
      local.get 0
      local.get 2
      i32.store offset=16
    end
    local.get 1
    local.get 0
    i32.load offset=24
    i32.sub
    local.tee 8
    local.get 0
    i32.load offset=52
    local.tee 1
    i32.lt_s
    if  ;; label = @1
      local.get 0
      i32.const 0
      i32.store offset=52
      i32.const 0
      local.set 1
    end
    block  ;; label = @1
      local.get 8
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 8
      local.get 0
      i32.load offset=20
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=48
      local.set 9
      i32.const 1
      local.set 7
      local.get 0
      i32.load offset=44
      local.tee 4
      local.get 8
      i32.const 1
      i32.shl
      i32.add
      local.set 2
      block  ;; label = @2
        local.get 8
        local.get 1
        i32.sub
        local.tee 5
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 1
        local.get 9
        i32.add
        local.set 6
        local.get 4
        local.get 1
        i32.const 1
        i32.shl
        i32.add
        local.set 4
        loop  ;; label = @3
          local.get 4
          i32.load16_s
          local.tee 1
          local.get 5
          i32.gt_s
          if  ;; label = @4
            local.get 5
            local.get 6
            i32.add
            local.get 6
            i32.load8_u
            i32.store8
            local.get 4
            local.get 5
            i32.store16
            local.get 4
            local.get 5
            i32.const 1
            i32.shl
            i32.add
            local.get 1
            local.get 5
            i32.sub
            i32.store16
            br 2 (;@2;)
          end
          local.get 1
          local.get 6
          i32.add
          local.set 6
          local.get 4
          local.get 1
          i32.const 1
          i32.shl
          i32.add
          local.set 4
          local.get 5
          local.get 1
          i32.sub
          local.tee 5
          i32.const 0
          i32.gt_s
          br_if 0 (;@3;)
        end
      end
      local.get 8
      local.get 9
      i32.add
      local.set 5
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.load16_s
          local.tee 1
          i32.const 1
          i32.gt_s
          if  ;; label = @4
            local.get 5
            local.set 4
            local.get 2
            local.set 6
            br 1 (;@3;)
          end
          local.get 2
          local.set 6
          local.get 5
          local.set 4
          loop  ;; label = @4
            local.get 7
            local.get 1
            i32.sub
            local.tee 7
            i32.const 0
            i32.le_s
            br_if 2 (;@2;)
            local.get 1
            local.get 4
            i32.add
            local.set 4
            local.get 7
            local.get 6
            local.get 1
            i32.const 1
            i32.shl
            i32.add
            local.tee 6
            i32.load16_s
            local.tee 1
            i32.ge_s
            br_if 0 (;@4;)
          end
        end
        local.get 4
        local.get 7
        i32.add
        local.get 4
        i32.load8_u
        i32.store8
        local.get 6
        local.get 7
        i32.store16
        local.get 6
        local.get 7
        i32.const 1
        i32.shl
        i32.add
        local.get 1
        local.get 7
        i32.sub
        i32.store16
      end
      i32.const 1
      local.set 4
      loop  ;; label = @2
        local.get 5
        local.get 2
        i32.load16_s
        local.tee 1
        i32.add
        local.set 5
        local.get 2
        local.get 1
        i32.const 1
        i32.shl
        i32.add
        local.set 2
        local.get 4
        local.get 1
        i32.sub
        local.tee 4
        i32.const 0
        i32.gt_s
        br_if 0 (;@2;)
      end
      local.get 0
      local.get 5
      local.get 0
      i32.load offset=48
      local.tee 0
      i32.sub
      i32.store offset=52
      local.get 0
      local.get 8
      i32.add
      local.tee 0
      i32.const 255
      local.get 0
      i32.load8_u
      local.get 3
      i32.add
      local.tee 0
      local.get 0
      i32.const 255
      i32.ge_u
      select
      i32.store8
    end)
  ;; Function 10882
  ;; Public source: SafeRLEAdditiveBlitter::blitAntiH(int, int, unsigned char const*, int) | src/core/SkScan_AAAPath.cpp | match: exact
  ;; Initial table slot: 1117
  (func $fn_10882 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=16
    local.get 2
    i32.ne
    if  ;; label = @1
      local.get 0
      call $fn_1053
      local.get 0
      local.get 2
      i32.store offset=16
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=20
      local.get 1
      local.get 0
      i32.load offset=24
      i32.sub
      local.tee 5
      i32.const 0
      local.get 5
      i32.const 0
      i32.gt_s
      select
      local.tee 8
      i32.sub
      local.tee 7
      local.get 5
      i32.const 31
      i32.shr_s
      local.tee 2
      local.get 5
      i32.and
      local.get 4
      i32.add
      local.tee 1
      local.get 1
      local.get 7
      i32.gt_s
      select
      local.tee 7
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=52
      local.tee 4
      local.get 8
      i32.gt_s
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store offset=52
        i32.const 0
        local.set 4
      end
      i32.const 0
      local.get 5
      i32.sub
      local.get 2
      i32.and
      local.set 9
      local.get 0
      i32.load offset=48
      local.set 11
      local.get 0
      i32.load offset=44
      local.tee 5
      local.get 8
      i32.const 1
      i32.shl
      i32.add
      local.set 2
      block  ;; label = @2
        local.get 8
        local.get 4
        i32.sub
        local.tee 1
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 4
        local.get 11
        i32.add
        local.set 6
        local.get 5
        local.get 4
        i32.const 1
        i32.shl
        i32.add
        local.set 5
        loop  ;; label = @3
          local.get 5
          i32.load16_s
          local.tee 4
          local.get 1
          i32.gt_s
          if  ;; label = @4
            local.get 1
            local.get 6
            i32.add
            local.get 6
            i32.load8_u
            i32.store8
            local.get 5
            local.get 1
            i32.store16
            local.get 5
            local.get 1
            i32.const 1
            i32.shl
            i32.add
            local.get 4
            local.get 1
            i32.sub
            i32.store16
            br 2 (;@2;)
          end
          local.get 4
          local.get 6
          i32.add
          local.set 6
          local.get 5
          local.get 4
          i32.const 1
          i32.shl
          i32.add
          local.set 5
          local.get 1
          local.get 4
          i32.sub
          local.tee 1
          i32.const 0
          i32.gt_s
          br_if 0 (;@3;)
        end
      end
      local.get 3
      local.get 9
      i32.add
      local.set 10
      local.get 8
      local.get 11
      i32.add
      local.set 1
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.load16_s
          local.tee 4
          local.get 7
          i32.gt_s
          if  ;; label = @4
            local.get 7
            local.set 5
            local.get 1
            local.set 6
            local.get 2
            local.set 3
            br 1 (;@3;)
          end
          local.get 2
          local.set 3
          local.get 1
          local.set 6
          local.get 7
          local.set 5
          loop  ;; label = @4
            local.get 5
            local.get 4
            i32.sub
            local.tee 5
            i32.const 0
            i32.le_s
            br_if 2 (;@2;)
            local.get 4
            local.get 6
            i32.add
            local.set 6
            local.get 5
            local.get 3
            local.get 4
            i32.const 1
            i32.shl
            i32.add
            local.tee 3
            i32.load16_s
            local.tee 4
            i32.ge_s
            br_if 0 (;@4;)
          end
        end
        local.get 5
        local.get 6
        i32.add
        local.get 6
        i32.load8_u
        i32.store8
        local.get 3
        local.get 5
        i32.store16
        local.get 3
        local.get 5
        i32.const 1
        i32.shl
        i32.add
        local.get 4
        local.get 5
        i32.sub
        i32.store16
      end
      local.get 7
      local.set 5
      loop  ;; label = @2
        local.get 1
        local.get 2
        i32.load16_s
        local.tee 3
        i32.add
        local.set 1
        local.get 2
        local.get 3
        i32.const 1
        i32.shl
        i32.add
        local.set 2
        i32.const 0
        local.set 6
        local.get 5
        local.get 3
        i32.sub
        local.tee 5
        i32.const 0
        i32.gt_s
        br_if 0 (;@2;)
      end
      local.get 0
      local.get 1
      local.get 0
      i32.load offset=48
      i32.sub
      i32.store offset=52
      i32.const 1
      local.get 7
      local.get 7
      i32.const 1
      i32.le_s
      select
      local.set 9
      loop  ;; label = @2
        i32.const 1
        local.set 2
        local.get 0
        i32.load offset=44
        local.tee 1
        local.get 6
        local.get 8
        i32.add
        local.tee 4
        i32.const 1
        i32.shl
        i32.add
        local.tee 5
        i32.load16_s
        i32.const 1
        i32.gt_s
        if  ;; label = @3
          loop  ;; label = @4
            local.get 1
            local.get 2
            local.get 4
            i32.add
            local.tee 3
            i32.const 1
            i32.shl
            i32.add
            i32.const 1
            i32.store16
            local.get 0
            i32.load offset=48
            local.tee 1
            local.get 3
            i32.add
            local.get 1
            local.get 4
            i32.add
            i32.load8_u
            i32.store8
            local.get 2
            i32.const 1
            i32.add
            local.tee 2
            local.get 0
            i32.load offset=44
            local.tee 1
            local.get 4
            i32.const 1
            i32.shl
            i32.add
            local.tee 5
            i32.load16_s
            i32.lt_s
            br_if 0 (;@4;)
          end
        end
        local.get 5
        i32.const 1
        i32.store16
        local.get 6
        i32.const 1
        i32.add
        local.tee 6
        local.get 9
        i32.ne
        br_if 0 (;@2;)
      end
      i32.const 0
      local.set 2
      local.get 7
      i32.const 1
      i32.ne
      if  ;; label = @2
        local.get 9
        i32.const 2147483646
        i32.and
        local.set 7
        i32.const 0
        local.set 4
        loop  ;; label = @3
          local.get 0
          i32.load offset=48
          local.get 8
          i32.add
          local.get 2
          i32.add
          local.tee 1
          i32.const 255
          local.get 1
          i32.load8_u
          local.get 2
          local.get 10
          i32.add
          i32.load8_u
          i32.add
          local.tee 1
          local.get 1
          i32.const 255
          i32.ge_u
          select
          i32.store8
          local.get 2
          i32.const 1
          i32.or
          local.tee 3
          local.get 0
          i32.load offset=48
          local.get 8
          i32.add
          i32.add
          local.tee 1
          i32.const 255
          local.get 1
          i32.load8_u
          local.get 3
          local.get 10
          i32.add
          i32.load8_u
          i32.add
          local.tee 1
          local.get 1
          i32.const 255
          i32.ge_u
          select
          i32.store8
          local.get 2
          i32.const 2
          i32.add
          local.set 2
          local.get 4
          i32.const 2
          i32.add
          local.tee 4
          local.get 7
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 9
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=48
      local.get 8
      i32.add
      local.get 2
      i32.add
      local.tee 0
      i32.const 255
      local.get 0
      i32.load8_u
      local.get 2
      local.get 10
      i32.add
      i32.load8_u
      i32.add
      local.tee 0
      local.get 0
      i32.const 255
      i32.ge_u
      select
      i32.store8
    end)
  ;; Function 10883
  ;; Public source: RunBasedAdditiveBlitter::blitAntiH(int, int, int, unsigned char) | src/core/SkScan_AAAPath.cpp | match: exact
  ;; Initial table slot: 1113
  (func $fn_10883 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=16
    local.get 2
    i32.ne
    if  ;; label = @1
      local.get 0
      call $fn_1053
      local.get 0
      local.get 2
      i32.store offset=16
    end
    local.get 0
    i32.load offset=20
    local.get 1
    local.get 0
    i32.load offset=24
    i32.sub
    local.tee 1
    i32.const 0
    local.get 1
    i32.const 0
    i32.gt_s
    select
    local.tee 6
    i32.sub
    local.tee 2
    local.get 1
    i32.const 31
    i32.shr_s
    local.get 1
    i32.and
    local.get 3
    i32.add
    local.tee 1
    local.get 1
    local.get 2
    i32.gt_s
    select
    local.tee 8
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 0
      i32.load offset=52
      local.tee 2
      local.get 6
      i32.gt_s
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store offset=52
        i32.const 0
        local.set 2
      end
      local.get 0
      i32.load offset=48
      local.set 9
      local.get 0
      i32.load offset=44
      local.tee 5
      local.get 6
      i32.const 1
      i32.shl
      i32.add
      local.set 3
      block  ;; label = @2
        local.get 6
        local.get 2
        i32.sub
        local.tee 1
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 2
        local.get 9
        i32.add
        local.set 7
        local.get 5
        local.get 2
        i32.const 1
        i32.shl
        i32.add
        local.set 5
        loop  ;; label = @3
          local.get 5
          i32.load16_s
          local.tee 2
          local.get 1
          i32.gt_s
          if  ;; label = @4
            local.get 1
            local.get 7
            i32.add
            local.get 7
            i32.load8_u
            i32.store8
            local.get 5
            local.get 1
            i32.store16
            local.get 5
            local.get 1
            i32.const 1
            i32.shl
            i32.add
            local.get 2
            local.get 1
            i32.sub
            i32.store16
            br 2 (;@2;)
          end
          local.get 2
          local.get 7
          i32.add
          local.set 7
          local.get 5
          local.get 2
          i32.const 1
          i32.shl
          i32.add
          local.set 5
          local.get 1
          local.get 2
          i32.sub
          local.tee 1
          i32.const 0
          i32.gt_s
          br_if 0 (;@3;)
        end
      end
      local.get 6
      local.get 9
      i32.add
      local.set 2
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.load16_s
          local.tee 1
          local.get 8
          i32.gt_s
          if  ;; label = @4
            local.get 8
            local.set 5
            local.get 2
            local.set 7
            local.get 3
            local.set 6
            br 1 (;@3;)
          end
          local.get 3
          local.set 6
          local.get 2
          local.set 7
          local.get 8
          local.set 5
          loop  ;; label = @4
            local.get 5
            local.get 1
            i32.sub
            local.tee 5
            i32.const 0
            i32.le_s
            br_if 2 (;@2;)
            local.get 1
            local.get 7
            i32.add
            local.set 7
            local.get 5
            local.get 6
            local.get 1
            i32.const 1
            i32.shl
            i32.add
            local.tee 6
            i32.load16_s
            local.tee 1
            i32.ge_s
            br_if 0 (;@4;)
          end
        end
        local.get 5
        local.get 7
        i32.add
        local.get 7
        i32.load8_u
        i32.store8
        local.get 6
        local.get 5
        i32.store16
        local.get 6
        local.get 5
        i32.const 1
        i32.shl
        i32.add
        local.get 1
        local.get 5
        i32.sub
        i32.store16
      end
      loop  ;; label = @2
        local.get 2
        local.get 2
        i32.load8_u
        local.get 4
        i32.add
        local.tee 1
        local.get 1
        i32.const 8
        i32.shr_u
        i32.sub
        i32.store8
        local.get 2
        local.get 3
        i32.load16_s
        local.tee 1
        i32.add
        local.set 2
        local.get 3
        local.get 1
        i32.const 1
        i32.shl
        i32.add
        local.set 3
        local.get 8
        local.get 1
        i32.sub
        local.tee 8
        i32.const 0
        i32.gt_s
        br_if 0 (;@2;)
      end
      local.get 0
      local.get 2
      local.get 0
      i32.load offset=48
      i32.sub
      i32.store offset=52
    end)
  ;; Function 10884
  ;; Public source: RunBasedAdditiveBlitter::blitAntiH(int, int, unsigned char) | src/core/SkScan_AAAPath.cpp | match: exact
  ;; Initial table slot: 1112
  (func $fn_10884 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=16
    local.get 2
    i32.ne
    if  ;; label = @1
      local.get 0
      call $fn_1053
      local.get 0
      local.get 2
      i32.store offset=16
    end
    local.get 1
    local.get 0
    i32.load offset=24
    i32.sub
    local.tee 8
    local.get 0
    i32.load offset=52
    local.tee 2
    i32.lt_s
    if  ;; label = @1
      local.get 0
      i32.const 0
      i32.store offset=52
      i32.const 0
      local.set 2
    end
    block  ;; label = @1
      local.get 8
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 8
      local.get 0
      i32.load offset=20
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=48
      local.set 9
      i32.const 1
      local.set 7
      local.get 0
      i32.load offset=44
      local.tee 4
      local.get 8
      i32.const 1
      i32.shl
      i32.add
      local.set 1
      block  ;; label = @2
        local.get 8
        local.get 2
        i32.sub
        local.tee 6
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 2
        local.get 9
        i32.add
        local.set 5
        local.get 4
        local.get 2
        i32.const 1
        i32.shl
        i32.add
        local.set 4
        loop  ;; label = @3
          local.get 4
          i32.load16_s
          local.tee 2
          local.get 6
          i32.gt_s
          if  ;; label = @4
            local.get 5
            local.get 6
            i32.add
            local.get 5
            i32.load8_u
            i32.store8
            local.get 4
            local.get 6
            i32.store16
            local.get 4
            local.get 6
            i32.const 1
            i32.shl
            i32.add
            local.get 2
            local.get 6
            i32.sub
            i32.store16
            br 2 (;@2;)
          end
          local.get 2
          local.get 5
          i32.add
          local.set 5
          local.get 4
          local.get 2
          i32.const 1
          i32.shl
          i32.add
          local.set 4
          local.get 6
          local.get 2
          i32.sub
          local.tee 6
          i32.const 0
          i32.gt_s
          br_if 0 (;@3;)
        end
      end
      local.get 8
      local.get 9
      i32.add
      local.set 2
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.load16_s
          local.tee 6
          i32.const 1
          i32.gt_s
          if  ;; label = @4
            local.get 2
            local.set 4
            local.get 1
            local.set 5
            br 1 (;@3;)
          end
          local.get 1
          local.set 5
          local.get 2
          local.set 4
          loop  ;; label = @4
            local.get 7
            local.get 6
            i32.sub
            local.tee 7
            i32.const 0
            i32.le_s
            br_if 2 (;@2;)
            local.get 4
            local.get 6
            i32.add
            local.set 4
            local.get 7
            local.get 5
            local.get 6
            i32.const 1
            i32.shl
            i32.add
            local.tee 5
            i32.load16_s
            local.tee 6
            i32.ge_s
            br_if 0 (;@4;)
          end
        end
        local.get 4
        local.get 7
        i32.add
        local.get 4
        i32.load8_u
        i32.store8
        local.get 5
        local.get 7
        i32.store16
        local.get 5
        local.get 7
        i32.const 1
        i32.shl
        i32.add
        local.get 6
        local.get 7
        i32.sub
        i32.store16
      end
      i32.const 1
      local.set 4
      loop  ;; label = @2
        local.get 2
        local.get 2
        i32.load8_u
        local.get 3
        i32.add
        local.tee 5
        local.get 5
        i32.const 8
        i32.shr_u
        i32.sub
        i32.store8
        local.get 2
        local.get 1
        i32.load16_s
        local.tee 5
        i32.add
        local.set 2
        local.get 1
        local.get 5
        i32.const 1
        i32.shl
        i32.add
        local.set 1
        local.get 4
        local.get 5
        i32.sub
        local.tee 4
        i32.const 0
        i32.gt_s
        br_if 0 (;@2;)
      end
      local.get 0
      local.get 2
      local.get 0
      i32.load offset=48
      i32.sub
      i32.store offset=52
    end)
  ;; Function 10885
  ;; Public source: RunBasedAdditiveBlitter::blitAntiH(int, int, unsigned char const*, int) | src/core/SkScan_AAAPath.cpp | match: exact
  ;; Initial table slot: 1111
  (func $fn_10885 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=16
    local.get 2
    i32.ne
    if  ;; label = @1
      local.get 0
      call $fn_1053
      local.get 0
      local.get 2
      i32.store offset=16
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=20
      local.get 1
      local.get 0
      i32.load offset=24
      i32.sub
      local.tee 5
      i32.const 0
      local.get 5
      i32.const 0
      i32.gt_s
      select
      local.tee 8
      i32.sub
      local.tee 7
      local.get 5
      i32.const 31
      i32.shr_s
      local.tee 2
      local.get 5
      i32.and
      local.get 4
      i32.add
      local.tee 1
      local.get 1
      local.get 7
      i32.gt_s
      select
      local.tee 7
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=52
      local.tee 4
      local.get 8
      i32.gt_s
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store offset=52
        i32.const 0
        local.set 4
      end
      i32.const 0
      local.get 5
      i32.sub
      local.get 2
      i32.and
      local.set 9
      local.get 0
      i32.load offset=48
      local.set 11
      local.get 0
      i32.load offset=44
      local.tee 5
      local.get 8
      i32.const 1
      i32.shl
      i32.add
      local.set 2
      block  ;; label = @2
        local.get 8
        local.get 4
        i32.sub
        local.tee 1
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 4
        local.get 11
        i32.add
        local.set 6
        local.get 5
        local.get 4
        i32.const 1
        i32.shl
        i32.add
        local.set 5
        loop  ;; label = @3
          local.get 5
          i32.load16_s
          local.tee 4
          local.get 1
          i32.gt_s
          if  ;; label = @4
            local.get 1
            local.get 6
            i32.add
            local.get 6
            i32.load8_u
            i32.store8
            local.get 5
            local.get 1
            i32.store16
            local.get 5
            local.get 1
            i32.const 1
            i32.shl
            i32.add
            local.get 4
            local.get 1
            i32.sub
            i32.store16
            br 2 (;@2;)
          end
          local.get 4
          local.get 6
          i32.add
          local.set 6
          local.get 5
          local.get 4
          i32.const 1
          i32.shl
          i32.add
          local.set 5
          local.get 1
          local.get 4
          i32.sub
          local.tee 1
          i32.const 0
          i32.gt_s
          br_if 0 (;@3;)
        end
      end
      local.get 3
      local.get 9
      i32.add
      local.set 10
      local.get 8
      local.get 11
      i32.add
      local.set 1
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.load16_s
          local.tee 4
          local.get 7
          i32.gt_s
          if  ;; label = @4
            local.get 7
            local.set 5
            local.get 1
            local.set 6
            local.get 2
            local.set 3
            br 1 (;@3;)
          end
          local.get 2
          local.set 3
          local.get 1
          local.set 6
          local.get 7
          local.set 5
          loop  ;; label = @4
            local.get 5
            local.get 4
            i32.sub
            local.tee 5
            i32.const 0
            i32.le_s
            br_if 2 (;@2;)
            local.get 4
            local.get 6
            i32.add
            local.set 6
            local.get 5
            local.get 3
            local.get 4
            i32.const 1
            i32.shl
            i32.add
            local.tee 3
            i32.load16_s
            local.tee 4
            i32.ge_s
            br_if 0 (;@4;)
          end
        end
        local.get 5
        local.get 6
        i32.add
        local.get 6
        i32.load8_u
        i32.store8
        local.get 3
        local.get 5
        i32.store16
        local.get 3
        local.get 5
        i32.const 1
        i32.shl
        i32.add
        local.get 4
        local.get 5
        i32.sub
        i32.store16
      end
      local.get 7
      local.set 5
      loop  ;; label = @2
        local.get 1
        local.get 2
        i32.load16_s
        local.tee 3
        i32.add
        local.set 1
        local.get 2
        local.get 3
        i32.const 1
        i32.shl
        i32.add
        local.set 2
        i32.const 0
        local.set 6
        local.get 5
        local.get 3
        i32.sub
        local.tee 5
        i32.const 0
        i32.gt_s
        br_if 0 (;@2;)
      end
      local.get 0
      local.get 1
      local.get 0
      i32.load offset=48
      i32.sub
      i32.store offset=52
      i32.const 1
      local.get 7
      local.get 7
      i32.const 1
      i32.le_s
      select
      local.set 9
      loop  ;; label = @2
        i32.const 1
        local.set 2
        local.get 0
        i32.load offset=44
        local.tee 1
        local.get 6
        local.get 8
        i32.add
        local.tee 4
        i32.const 1
        i32.shl
        i32.add
        local.tee 5
        i32.load16_s
        i32.const 1
        i32.gt_s
        if  ;; label = @3
          loop  ;; label = @4
            local.get 1
            local.get 2
            local.get 4
            i32.add
            local.tee 3
            i32.const 1
            i32.shl
            i32.add
            i32.const 1
            i32.store16
            local.get 0
            i32.load offset=48
            local.tee 1
            local.get 3
            i32.add
            local.get 1
            local.get 4
            i32.add
            i32.load8_u
            i32.store8
            local.get 2
            i32.const 1
            i32.add
            local.tee 2
            local.get 0
            i32.load offset=44
            local.tee 1
            local.get 4
            i32.const 1
            i32.shl
            i32.add
            local.tee 5
            i32.load16_s
            i32.lt_s
            br_if 0 (;@4;)
          end
        end
        local.get 5
        i32.const 1
        i32.store16
        local.get 6
        i32.const 1
        i32.add
        local.tee 6
        local.get 9
        i32.ne
        br_if 0 (;@2;)
      end
      i32.const 0
      local.set 2
      local.get 7
      i32.const 1
      i32.ne
      if  ;; label = @2
        local.get 9
        i32.const 2147483646
        i32.and
        local.set 7
        i32.const 0
        local.set 4
        loop  ;; label = @3
          local.get 0
          i32.load offset=48
          local.get 8
          i32.add
          local.get 2
          i32.add
          local.tee 1
          local.get 1
          i32.load8_u
          local.get 2
          local.get 10
          i32.add
          i32.load8_u
          i32.add
          local.tee 1
          local.get 1
          i32.const 8
          i32.shr_u
          i32.sub
          i32.store8
          local.get 2
          i32.const 1
          i32.or
          local.tee 3
          local.get 0
          i32.load offset=48
          local.get 8
          i32.add
          i32.add
          local.tee 1
          local.get 1
          i32.load8_u
          local.get 3
          local.get 10
          i32.add
          i32.load8_u
          i32.add
          local.tee 1
          local.get 1
          i32.const 8
          i32.shr_u
          i32.sub
          i32.store8
          local.get 2
          i32.const 2
          i32.add
          local.set 2
          local.get 4
          i32.const 2
          i32.add
          local.tee 4
          local.get 7
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 9
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=48
      local.get 8
      i32.add
      local.get 2
      i32.add
      local.tee 0
      local.get 0
      i32.load8_u
      local.get 2
      local.get 10
      i32.add
      i32.load8_u
      i32.add
      local.tee 0
      local.get 0
      i32.const 8
      i32.shr_u
      i32.sub
      i32.store8
    end)
  ;; Function 10886
  ;; Public source: MaskAdditiveBlitter::blitAntiRect(int, int, int, int, unsigned char, unsigned char) | src/core/SkScan_AAAPath.cpp | match: exact
  ;; Initial table slot: 1098
  (func $fn_10886 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    local.get 1
    local.get 2
    local.get 4
    local.get 5
    local.get 0
    i32.load
    i32.load offset=16
    call_indirect (type 9)
    local.get 0
    local.get 3
    local.get 1
    i32.const 1
    i32.add
    local.tee 1
    i32.add
    local.get 2
    local.get 4
    local.get 6
    local.get 0
    i32.load
    i32.load offset=16
    call_indirect (type 9)
    local.get 0
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 0
    i32.load
    i32.load offset=20
    call_indirect (type 9))
  ;; Function 10887
  ;; Public source: MaskAdditiveBlitter::blitRect(int, int, int, int) | src/core/SkScan_AAAPath.cpp | match: exact
  ;; Initial table slot: 1097
  (func $fn_10887 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=1096
      local.get 2
      i32.eq
      if  ;; label = @2
        local.get 0
        i32.load offset=1092
        local.set 2
        br 1 (;@1;)
      end
      local.get 0
      local.get 2
      i32.store offset=1096
      local.get 0
      local.get 0
      i32.load offset=16
      local.get 0
      i32.load offset=36
      local.get 2
      local.get 0
      i32.load offset=24
      i32.sub
      i32.mul
      i32.add
      local.get 0
      i32.load offset=20
      i32.sub
      local.tee 2
      i32.store offset=1092
    end
    block  ;; label = @1
      local.get 4
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 4
      i32.const 4
      i32.ge_u
      if  ;; label = @2
        local.get 4
        i32.const 2147483644
        i32.and
        local.set 7
        loop  ;; label = @3
          local.get 3
          i32.eqz
          local.tee 5
          i32.eqz
          if  ;; label = @4
            local.get 1
            local.get 2
            i32.add
            i32.const 255
            local.get 3
            memory.fill
          end
          local.get 2
          local.get 0
          i32.load offset=36
          i32.add
          local.set 2
          local.get 5
          i32.eqz
          if  ;; label = @4
            local.get 1
            local.get 2
            i32.add
            i32.const 255
            local.get 3
            memory.fill
          end
          local.get 2
          local.get 0
          i32.load offset=36
          i32.add
          local.set 2
          local.get 5
          i32.eqz
          if  ;; label = @4
            local.get 1
            local.get 2
            i32.add
            i32.const 255
            local.get 3
            memory.fill
          end
          local.get 2
          local.get 0
          i32.load offset=36
          i32.add
          local.set 2
          local.get 5
          i32.eqz
          if  ;; label = @4
            local.get 1
            local.get 2
            i32.add
            i32.const 255
            local.get 3
            memory.fill
          end
          local.get 2
          local.get 0
          i32.load offset=36
          i32.add
          local.set 2
          local.get 6
          i32.const 4
          i32.add
          local.tee 6
          local.get 7
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 4
      i32.const 3
      i32.and
      local.tee 5
      i32.eqz
      br_if 0 (;@1;)
      i32.const 0
      local.set 4
      loop  ;; label = @2
        local.get 3
        if  ;; label = @3
          local.get 1
          local.get 2
          i32.add
          i32.const 255
          local.get 3
          memory.fill
        end
        local.get 2
        local.get 0
        i32.load offset=36
        i32.add
        local.set 2
        local.get 4
        i32.const 1
        i32.add
        local.tee 4
        local.get 5
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 10888
  ;; Public source: MaskAdditiveBlitter::blitV(int, int, int, unsigned char) | src/core/SkScan_AAAPath.cpp | match: exact
  ;; Initial table slot: 1096
  (func $fn_10888 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 4
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 0
        i32.load offset=1096
        local.get 2
        i32.eq
        if  ;; label = @3
          local.get 0
          i32.load offset=1092
          local.set 2
          br 1 (;@2;)
        end
        local.get 0
        local.get 2
        i32.store offset=1096
        local.get 0
        local.get 0
        i32.load offset=16
        local.get 0
        i32.load offset=36
        local.get 2
        local.get 0
        i32.load offset=24
        i32.sub
        i32.mul
        i32.add
        local.get 0
        i32.load offset=20
        i32.sub
        local.tee 2
        i32.store offset=1092
      end
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 3
      i32.const 3
      i32.and
      local.set 5
      local.get 3
      i32.const 4
      i32.ge_u
      if  ;; label = @2
        local.get 3
        i32.const 2147483644
        i32.and
        local.set 6
        i32.const 0
        local.set 3
        loop  ;; label = @3
          local.get 1
          local.get 2
          i32.add
          local.get 4
          i32.store8
          local.get 2
          local.get 0
          i32.load offset=36
          i32.add
          local.tee 2
          local.get 1
          i32.add
          local.get 4
          i32.store8
          local.get 2
          local.get 0
          i32.load offset=36
          i32.add
          local.tee 2
          local.get 1
          i32.add
          local.get 4
          i32.store8
          local.get 2
          local.get 0
          i32.load offset=36
          i32.add
          local.tee 2
          local.get 1
          i32.add
          local.get 4
          i32.store8
          local.get 2
          local.get 0
          i32.load offset=36
          i32.add
          local.set 2
          local.get 3
          i32.const 4
          i32.add
          local.tee 3
          local.get 6
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 5
      i32.eqz
      br_if 0 (;@1;)
      i32.const 0
      local.set 3
      loop  ;; label = @2
        local.get 1
        local.get 2
        i32.add
        local.get 4
        i32.store8
        local.get 2
        local.get 0
        i32.load offset=36
        i32.add
        local.set 2
        local.get 3
        i32.const 1
        i32.add
        local.tee 3
        local.get 5
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 10889
  ;; Public source: MaskAdditiveBlitter::blitAntiH(int, int, int, unsigned char) | src/core/SkScan_AAAPath.cpp | match: exact
  ;; Initial table slot: 1102
  (func $fn_10889 (type 9) (param i32 i32 i32 i32 i32)
    (local v128 v128 v128 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=1096
      local.get 2
      i32.eq
      if  ;; label = @2
        local.get 0
        i32.load offset=1092
        local.set 2
        br 1 (;@1;)
      end
      local.get 0
      local.get 2
      i32.store offset=1096
      local.get 0
      local.get 0
      i32.load offset=16
      local.get 0
      i32.load offset=36
      local.get 2
      local.get 0
      i32.load offset=24
      i32.sub
      i32.mul
      i32.add
      local.get 0
      i32.load offset=20
      i32.sub
      local.tee 2
      i32.store offset=1092
    end
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      local.get 2
      i32.add
      local.set 1
      i32.const 0
      local.set 0
      local.get 3
      i32.const 16
      i32.ge_u
      if  ;; label = @2
        local.get 3
        i32.const 2147483632
        i32.and
        local.set 0
        local.get 4
        i16x8.splat
        local.set 6
        i32.const 0
        local.set 2
        loop  ;; label = @3
          local.get 1
          local.get 2
          i32.add
          local.tee 8
          local.get 6
          local.get 8
          v128.load align=1
          local.tee 5
          i16x8.extend_low_i8x16_u
          i16x8.add
          local.tee 7
          local.get 7
          i32.const 8
          i16x8.shr_u
          i16x8.sub
          v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
          v128.and
          local.get 6
          local.get 5
          i16x8.extend_high_i8x16_u
          i16x8.add
          local.tee 5
          local.get 5
          i32.const 8
          i16x8.shr_u
          i16x8.sub
          v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
          v128.and
          i8x16.narrow_i16x8_u
          v128.store align=1
          local.get 2
          i32.const 16
          i32.add
          local.tee 2
          local.get 0
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 0
        local.get 3
        i32.eq
        br_if 1 (;@1;)
      end
      loop  ;; label = @2
        local.get 0
        local.get 1
        i32.add
        local.tee 2
        local.get 2
        i32.load8_u
        local.get 4
        i32.add
        local.tee 2
        local.get 2
        i32.const 8
        i32.shr_u
        i32.sub
        i32.store8
        local.get 0
        i32.const 1
        i32.add
        local.tee 0
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 10890
  ;; Public source: MaskAdditiveBlitter::blitAntiH(int, int, unsigned char) | src/core/SkScan_AAAPath.cpp | match: exact
  ;; Initial table slot: 1101
  (func $fn_10890 (type 6) (param i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=1096
      local.get 2
      i32.eq
      if  ;; label = @2
        local.get 0
        i32.load offset=1092
        local.set 2
        br 1 (;@1;)
      end
      local.get 0
      local.get 2
      i32.store offset=1096
      local.get 0
      local.get 0
      i32.load offset=16
      local.get 0
      i32.load offset=36
      local.get 2
      local.get 0
      i32.load offset=24
      i32.sub
      i32.mul
      i32.add
      local.get 0
      i32.load offset=20
      i32.sub
      local.tee 2
      i32.store offset=1092
    end
    local.get 1
    local.get 2
    i32.add
    local.tee 0
    local.get 0
    i32.load8_u
    local.get 3
    i32.add
    local.tee 0
    local.get 0
    i32.const 8
    i32.shr_u
    i32.sub
    i32.store8)
  ;; Function 10891
  ;; Public source: MaskAdditiveBlitter::blitAntiH(int, int, unsigned char const*, int) | src/core/SkScan_AAAPath.cpp | match: likely
  ;; Initial table slot: 1100
  (func $fn_10891 (type 9) (param i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    i32.const 233
    i32.store offset=4
    local.get 0
    i32.const 44429
    i32.store
    i32.const 124587
    local.get 0
    call $fn_231
    unreachable)
  ;; Function 10892
  ;; Public source: SkEdgeBuilder::build(SkPathRaw const&, SkIRect const*, bool)::$_0::__invoke(SkEdgeClipper*, bool, void*) | src/core/SkEdgeBuilder.cpp | match: exact
  ;; Initial table slot: 1075
  (func $fn_10892 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 f32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 1
    global.set 0
    local.get 1
    i32.const 14
    i32.add
    local.get 0
    local.get 1
    i32.const 16
    i32.add
    local.tee 3
    call $fn_2112
    block  ;; label = @1
      local.get 1
      i32.load8_u offset=15
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 3
      i32.const 12
      i32.or
      local.set 7
      local.get 3
      i32.const 8
      i32.or
      local.set 8
      local.get 3
      i32.const 4
      i32.or
      local.set 9
      loop  ;; label = @2
        local.get 1
        f32.load offset=16
        local.tee 12
        local.get 12
        f32.sub
        local.set 12
        local.get 1
        i32.load8_u offset=14
        local.tee 10
        i32.const 135468
        i32.add
        i32.load8_u
        local.tee 3
        if  ;; label = @3
          i32.const 1
          local.set 4
          local.get 3
          i32.const 1
          i32.shl
          local.tee 3
          i32.const 1
          i32.sub
          local.set 5
          local.get 3
          i32.const 2
          i32.sub
          i32.const 3
          i32.ge_u
          if  ;; label = @4
            local.get 5
            i32.const -4
            i32.and
            local.set 11
            i32.const 0
            local.set 6
            loop  ;; label = @5
              local.get 12
              local.get 4
              i32.const 2
              i32.shl
              local.tee 3
              local.get 1
              i32.const 16
              i32.add
              i32.add
              f32.load
              f32.mul
              local.get 3
              local.get 9
              i32.add
              f32.load
              f32.mul
              local.get 3
              local.get 8
              i32.add
              f32.load
              f32.mul
              local.get 3
              local.get 7
              i32.add
              f32.load
              f32.mul
              local.set 12
              local.get 4
              i32.const 4
              i32.add
              local.set 4
              local.get 6
              i32.const 4
              i32.add
              local.tee 6
              local.get 11
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 5
          i32.const 3
          i32.and
          local.set 5
          i32.const 0
          local.set 3
          loop  ;; label = @4
            local.get 12
            local.get 1
            i32.const 16
            i32.add
            local.get 4
            i32.const 2
            i32.shl
            i32.add
            f32.load
            f32.mul
            local.set 12
            local.get 4
            i32.const 1
            i32.add
            local.set 4
            local.get 3
            i32.const 1
            i32.add
            local.tee 3
            local.get 5
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 12
        local.get 12
        f32.ne
        if  ;; label = @3
          local.get 2
          i32.const 0
          i32.store8 offset=4
          br 2 (;@1;)
        end
        i32.const 16
        local.set 4
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 10
                i32.const 1
                i32.sub
                br_table 2 (;@4;) 0 (;@6;) 3 (;@3;) 1 (;@5;) 3 (;@3;)
              end
              i32.const 20
              local.set 4
              br 1 (;@4;)
            end
            i32.const 24
            local.set 4
          end
          local.get 2
          i32.load
          local.tee 3
          local.get 1
          i32.const 16
          i32.add
          local.get 3
          i32.load
          local.get 4
          i32.add
          i32.load
          call_indirect (type 2)
        end
        local.get 1
        i32.const 14
        i32.add
        local.get 0
        local.get 1
        i32.const 16
        i32.add
        call $fn_2112
        local.get 1
        i32.load8_u offset=15
        br_if 0 (;@2;)
      end
    end
    local.get 1
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 10893
  ;; Public source: SkAnalyticEdgeBuilder::allocEdges(unsigned long, unsigned long*) | src/core/SkEdgeBuilder.cpp | match: exact
  ;; Initial table slot: 1085
  (func $fn_10893 (type 5) (param i32 i32 i32) (result i32)
    (local i32)
    local.get 2
    i32.const 40
    i32.store
    local.get 1
    i32.const 107374183
    i32.lt_u
    if  ;; label = @1
      i32.const 0
      local.get 0
      i32.load offset=540
      local.tee 2
      i32.sub
      i32.const 3
      i32.and
      local.tee 3
      local.get 1
      i32.const 40
      i32.mul
      local.tee 1
      i32.or
      local.get 0
      i32.load offset=544
      local.get 2
      i32.sub
      i32.gt_u
      if  ;; label = @2
        local.get 0
        i32.const 536
        i32.add
        local.get 1
        i32.const 4
        call $fn_232
        i32.const 0
        local.get 0
        i32.load offset=540
        local.tee 2
        i32.sub
        i32.const 3
        i32.and
        local.set 3
      end
      local.get 0
      local.get 2
      local.get 3
      i32.add
      local.tee 0
      local.get 1
      i32.add
      i32.store offset=540
      local.get 0
      return
    end
    call $fn_225
    unreachable)
  ;; Function 10894
  ;; Public source: SkAnalyticEdgeBuilder::addPolyLine(SkPoint const*, char*, char**) | src/core/SkEdgeBuilder.cpp | match: exact
  ;; Initial table slot: 1090
  (func $fn_10894 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 v128 v128 v128)
    i32.const 1
    local.set 4
    block  ;; label = @1
      local.get 2
      local.get 1
      local.get 1
      i32.const 8
      i32.add
      call $fn_5861
      i32.eqz
      br_if 0 (;@1;)
      i32.const 0
      local.set 4
      local.get 2
      i32.load offset=12
      br_if 0 (;@1;)
      local.get 2
      i32.load8_u offset=36
      br_if 0 (;@1;)
      local.get 3
      local.get 0
      i32.load offset=4
      i32.le_u
      br_if 0 (;@1;)
      local.get 3
      i32.const 4
      i32.sub
      i32.load
      local.tee 1
      i32.load8_u offset=36
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=12
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=8
      local.get 1
      i32.load offset=8
      i32.ne
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 2
        i32.load8_u offset=39
        local.tee 3
        local.get 1
        i32.load8_u offset=39
        i32.eq
        if  ;; label = @3
          local.get 2
          i32.load offset=24
          local.set 0
          local.get 2
          i32.load offset=28
          local.tee 2
          local.get 1
          i32.load offset=24
          i32.eq
          if  ;; label = @4
            local.get 1
            local.get 0
            i32.store offset=20
            local.get 1
            local.get 0
            i32.store offset=24
            br 2 (;@2;)
          end
          local.get 0
          local.get 1
          i32.load offset=28
          i32.sub
          local.tee 0
          local.get 0
          i32.const 31
          i32.shr_s
          local.tee 0
          i32.xor
          local.get 0
          i32.sub
          i32.const 255
          i32.gt_u
          br_if 2 (;@1;)
          local.get 1
          local.get 2
          i32.store offset=28
          br 1 (;@2;)
        end
        local.get 0
        i32.load8_u offset=552
        i32.const 1
        i32.ne
        br_if 1 (;@1;)
        local.get 2
        v128.load64_zero offset=24 align=4
        local.tee 5
        local.get 1
        v128.load64_zero offset=24 align=4
        local.tee 6
        i32x4.sub
        i32x4.abs
        v128.const i32x4 0x00000100 0x00000100 0x00000100 0x00000100
        i32x4.lt_u
        local.tee 7
        i32x4.extract_lane 0
        i32.const 1
        i32.and
        if  ;; label = @3
          i32.const 2
          local.set 4
          local.get 7
          i64x2.extend_low_i32x4_s
          i32x4.extract_lane 2
          i32.const 1
          i32.and
          br_if 2 (;@1;)
          local.get 5
          i32x4.extract_lane 1
          local.tee 0
          local.get 6
          i32x4.extract_lane 1
          local.tee 2
          i32.lt_s
          if  ;; label = @4
            local.get 1
            local.get 0
            i32.store offset=20
            local.get 1
            local.get 0
            i32.store offset=24
            br 2 (;@2;)
          end
          local.get 1
          local.get 3
          i32.store8 offset=39
          local.get 1
          local.get 0
          i32.store offset=28
          local.get 1
          local.get 2
          i32.store offset=20
          local.get 1
          local.get 2
          i32.store offset=24
          br 1 (;@2;)
        end
        local.get 7
        i64x2.extend_low_i32x4_s
        i32x4.extract_lane 2
        i32.const 1
        i32.and
        i32.eqz
        br_if 1 (;@1;)
        local.get 5
        i32x4.extract_lane 0
        local.tee 0
        local.get 6
        i32x4.extract_lane 0
        local.tee 2
        i32.gt_s
        if  ;; label = @3
          local.get 1
          local.get 0
          i32.store offset=28
          br 1 (;@2;)
        end
        local.get 1
        local.get 0
        i32.store offset=24
        local.get 1
        local.get 2
        i32.store offset=28
        local.get 1
        local.get 3
        i32.store8 offset=39
        local.get 1
        local.get 0
        i32.store offset=20
      end
      i32.const 1
      local.set 4
    end
    local.get 4)
  ;; Function 10895
  ;; Public source: SkAnalyticEdgeBuilder::addCubic(SkPoint const*) | src/core/SkEdgeBuilder.cpp | match: exact
  ;; Initial table slot: 1089
  (func $fn_10895 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 i64 i64)
    i32.const 0
    local.get 0
    i32.load offset=540
    local.tee 3
    i32.sub
    i32.const 3
    i32.and
    local.tee 2
    i32.const 88
    i32.or
    local.get 0
    i32.load offset=544
    local.get 3
    i32.sub
    i32.gt_u
    if  ;; label = @1
      local.get 0
      i32.const 536
      i32.add
      i32.const 88
      i32.const 4
      call $fn_232
      i32.const 0
      local.get 0
      i32.load offset=540
      local.tee 3
      i32.sub
      i32.const 3
      i32.and
      local.set 2
    end
    local.get 0
    local.get 2
    local.get 3
    i32.add
    local.tee 2
    i32.const 88
    i32.add
    i32.store offset=540
    local.get 2
    i32.const 0
    i32.const 88
    memory.fill
    i32.const 1
    local.set 3
    local.get 1
    v128.load64_zero offset=16 align=4
    v128.const i32x4 0x43800000 0x43800000 0x43800000 0x43800000
    f32x4.mul
    i32x4.trunc_sat_f32x4_s
    local.set 18
    local.get 1
    v128.load64_zero offset=8 align=4
    v128.const i32x4 0x43800000 0x43800000 0x43800000 0x43800000
    f32x4.mul
    i32x4.trunc_sat_f32x4_s
    local.set 13
    block  ;; label = @1
      local.get 1
      v128.load64_zero align=4
      v128.const i32x4 0x43800000 0x43800000 0x43800000 0x43800000
      f32x4.mul
      i32x4.trunc_sat_f32x4_s
      local.tee 14
      local.get 1
      v128.load64_zero offset=24 align=4
      v128.const i32x4 0x43800000 0x43800000 0x43800000 0x43800000
      f32x4.mul
      i32x4.trunc_sat_f32x4_s
      local.tee 17
      i32x4.gt_s
      i64x2.extend_low_i32x4_s
      i32x4.extract_lane 2
      i32.const 1
      i32.and
      i32.eqz
      if  ;; label = @2
        local.get 13
        local.set 15
        local.get 14
        local.set 16
        local.get 18
        local.set 13
        local.get 17
        local.set 14
        br 1 (;@1;)
      end
      i32.const 255
      local.set 3
      local.get 18
      local.set 15
      local.get 17
      local.set 16
    end
    local.get 14
    i32x4.extract_lane 1
    local.tee 11
    i32.const 32
    i32.add
    local.get 16
    i32x4.extract_lane 1
    local.tee 6
    i32.const 32
    i32.add
    i32.xor
    local.tee 12
    i32.const 64
    i32.ge_u
    if  ;; label = @1
      local.get 2
      i32.const 2
      i32.store8 offset=36
      local.get 2
      local.get 3
      i32.store8 offset=39
      local.get 2
      local.get 11
      i32.const 10
      i32.shl
      i32.store offset=76
      local.get 2
      local.get 6
      i32.const 10
      i32.shl
      i32.store offset=44
      local.get 2
      local.get 16
      i32x4.extract_lane 0
      local.tee 4
      i32.const 10
      i32.shl
      i32.store offset=40
      local.get 2
      local.get 14
      i32x4.extract_lane 0
      local.tee 9
      i32.const 10
      i32.shl
      i32.store offset=72
      local.get 2
      i32.const 5
      i32.const 32
      local.get 15
      v128.const i32x4 0xfffffff1 0xfffffff1 0xfffffff1 0xfffffff1
      i32x4.mul
      local.get 16
      i32.const 3
      i32x4.shl
      i32x4.add
      local.get 13
      v128.const i32x4 0x00000006 0x00000006 0x00000006 0x00000006
      i32x4.mul
      i32x4.add
      local.get 14
      i32x4.add
      v128.const i32x4 0x00000013 0x00000013 0x00000013 0x00000013
      i32x4.mul
      i32.const 9
      i32x4.shr_s
      i32x4.abs
      local.get 15
      v128.const i32x4 0x00000006 0x00000006 0x00000006 0x00000006
      i32x4.mul
      local.get 16
      i32x4.add
      local.get 13
      v128.const i32x4 0xfffffff1 0xfffffff1 0xfffffff1 0xfffffff1
      i32x4.mul
      i32x4.add
      local.get 14
      i32.const 3
      i32x4.shl
      i32x4.add
      v128.const i32x4 0x00000013 0x00000013 0x00000013 0x00000013
      i32x4.mul
      i32.const 9
      i32x4.shr_s
      i32x4.abs
      i32x4.max_u
      local.tee 17
      i32x4.extract_lane 1
      local.tee 3
      i32.const 1
      i32.shr_u
      local.get 17
      i32x4.extract_lane 0
      local.tee 1
      i32.add
      local.get 3
      local.get 1
      i32.const 1
      i32.shr_u
      i32.add
      local.get 1
      local.get 3
      i32.gt_u
      select
      local.tee 3
      i32.const 16
      i32.add
      i32.const 5
      i32.shr_u
      i32.clz
      i32.sub
      i32.const 1
      i32.shr_u
      local.tee 1
      local.get 1
      i32.const 5
      i32.ge_u
      select
      local.tee 7
      i32.const 1
      i32.add
      local.tee 10
      i32.store8 offset=38
      local.get 2
      i32.const -2
      local.get 7
      i32.shl
      i32.store8 offset=37
      local.get 2
      i32.const 0
      local.get 7
      i32.const 3
      i32.sub
      local.get 3
      i32.const 1008
      i32.lt_u
      local.tee 1
      select
      i32.store8 offset=84
      local.get 2
      local.get 9
      local.get 15
      i32x4.extract_lane 0
      local.tee 8
      local.get 13
      i32x4.extract_lane 0
      local.tee 3
      i32.sub
      i32.const 3
      i32.mul
      local.get 4
      i32.sub
      i32.add
      i32.const 9
      local.get 7
      i32.sub
      i32.const 6
      local.get 1
      select
      local.tee 5
      i32.shl
      local.tee 1
      i64.extend_i32_s
      i64.const 3
      i64.mul
      local.get 7
      i64.extend_i32_u
      local.tee 19
      i64.shr_s
      local.tee 20
      i64.store32 offset=64
      local.get 2
      local.get 8
      local.get 4
      i32.sub
      i32.const 3
      i32.mul
      local.get 5
      i32.shl
      local.get 4
      local.get 8
      i32.const 1
      i32.shl
      i32.sub
      local.get 3
      i32.add
      i32.const 3
      i32.mul
      local.get 5
      i32.shl
      local.tee 8
      local.get 10
      i32.shr_s
      i32.add
      local.get 1
      local.get 10
      i32.const 1
      i32.shl
      local.tee 9
      i32.shr_s
      i32.add
      i32.store offset=48
      local.get 2
      local.get 11
      local.get 15
      i32x4.extract_lane 1
      local.tee 4
      local.get 13
      i32x4.extract_lane 1
      local.tee 1
      i32.sub
      i32.const 3
      i32.mul
      local.get 6
      i32.sub
      i32.add
      local.get 5
      i32.shl
      local.tee 3
      i64.extend_i32_s
      i64.const 3
      i64.mul
      local.get 19
      i64.shr_s
      local.tee 19
      i64.store32 offset=68
      local.get 2
      local.get 4
      local.get 6
      i32.sub
      i32.const 3
      i32.mul
      local.get 5
      i32.shl
      local.get 6
      local.get 4
      i32.const 1
      i32.shl
      i32.sub
      local.get 1
      i32.add
      i32.const 3
      i32.mul
      local.get 5
      i32.shl
      local.tee 1
      local.get 10
      i32.shr_s
      i32.add
      local.get 3
      local.get 9
      i32.shr_s
      i32.add
      i32.store offset=52
      local.get 2
      local.get 20
      local.get 8
      i32.const 1
      i32.shl
      i64.extend_i32_u
      i64.add
      i64.store32 offset=56
      local.get 2
      local.get 19
      local.get 1
      i32.const 1
      i32.shl
      i64.extend_i32_u
      i64.add
      i64.store32 offset=60
    end
    block  ;; label = @1
      local.get 12
      i32.const 63
      i32.gt_u
      if (result i32)  ;; label = @2
        local.get 2
        i32.const 2
        i32.store8 offset=36
        local.get 2
        local.get 2
        i32.load offset=40
        i32.const 2
        i32.shr_s
        i32.store offset=40
        local.get 2
        local.get 2
        v128.load offset=48 align=4
        i32.const 2
        i32x4.shr_s
        v128.store offset=48 align=4
        local.get 2
        local.get 2
        i32.load offset=64
        i32.const 2
        i32.shr_s
        i32.store offset=64
        local.get 2
        local.get 2
        i32.load offset=68
        i32.const 2
        i32.shr_s
        i32.store offset=68
        local.get 2
        local.get 2
        i32.load offset=72
        i32.const 2
        i32.shr_s
        i32.store offset=72
        local.get 2
        local.get 2
        i32.load offset=44
        i32.const 2
        i32.shr_s
        i32.const -8192
        i32.sub
        i32.const -16384
        i32.and
        local.tee 1
        i32.store offset=44
        local.get 2
        local.get 2
        i32.load offset=76
        i32.const 2
        i32.shr_s
        i32.const -8192
        i32.sub
        i32.const -16384
        i32.and
        i32.store offset=76
        local.get 2
        local.get 1
        i32.store offset=80
        local.get 2
        call $fn_3604
      else
        i32.const 0
      end
      if  ;; label = @2
        local.get 0
        i32.const 8
        i32.add
        call $fn_238
        local.get 0
        i32.load offset=20
        local.tee 1
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=12
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        i32.const 4
        i32.sub
        local.get 2
        i32.store
      end
      return
    end
    unreachable)
  ;; Function 10896
  ;; Initial table slot: 1074
  (func $fn_10896 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 81
    i32.sub)
  ;; Function 10897
  ;; Initial table slot: 1082
  (func $fn_10897 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 536
    i32.add
    local.tee 3
    i32.const 81
    i32.const 4
    call $fn_261
    local.set 2
    local.get 0
    i32.load offset=540
    local.set 4
    local.get 0
    local.get 2
    i32.const 76
    i32.add
    i32.store offset=540
    local.get 3
    i32.const 1074
    local.get 2
    local.get 4
    i32.sub
    call $fn_262
    local.get 2
    i32.const 4
    i32.add
    i32.const 0
    i32.const 72
    memory.fill
    local.get 2
    i32.const 913944
    i32.store
    i32.const 1
    local.set 3
    local.get 1
    v128.load64_zero offset=16 align=4
    v128.const i32x4 0x42800000 0x42800000 0x42800000 0x42800000
    f32x4.mul
    i32x4.trunc_sat_f32x4_s
    local.set 18
    local.get 1
    v128.load64_zero offset=8 align=4
    v128.const i32x4 0x42800000 0x42800000 0x42800000 0x42800000
    f32x4.mul
    i32x4.trunc_sat_f32x4_s
    local.set 15
    block  ;; label = @1
      local.get 1
      v128.load64_zero align=4
      v128.const i32x4 0x42800000 0x42800000 0x42800000 0x42800000
      f32x4.mul
      i32x4.trunc_sat_f32x4_s
      local.tee 14
      local.get 1
      v128.load64_zero offset=24 align=4
      v128.const i32x4 0x42800000 0x42800000 0x42800000 0x42800000
      f32x4.mul
      i32x4.trunc_sat_f32x4_s
      local.tee 19
      i32x4.gt_s
      i64x2.extend_low_i32x4_s
      i32x4.extract_lane 2
      i32.const 1
      i32.and
      i32.eqz
      if  ;; label = @2
        local.get 15
        local.set 16
        local.get 14
        local.set 17
        local.get 18
        local.set 15
        local.get 19
        local.set 14
        br 1 (;@1;)
      end
      i32.const 255
      local.set 3
      local.get 18
      local.set 16
      local.get 19
      local.set 17
    end
    block  ;; label = @1
      local.get 14
      i32x4.extract_lane 1
      local.tee 6
      i32.const 32
      i32.add
      local.get 17
      i32x4.extract_lane 1
      local.tee 4
      i32.const 32
      i32.add
      i32.xor
      i32.const 64
      i32.ge_u
      if (result i32)  ;; label = @2
        local.get 2
        i32.const 2
        i32.store8 offset=28
        local.get 2
        local.get 3
        i32.store8 offset=29
        local.get 2
        local.get 6
        i32.const 10
        i32.shl
        i32.store offset=68
        local.get 2
        local.get 4
        i32.const 10
        i32.shl
        i32.store offset=36
        local.get 2
        local.get 14
        i32x4.extract_lane 0
        local.tee 7
        i32.const 10
        i32.shl
        i32.store offset=64
        local.get 2
        local.get 17
        i32x4.extract_lane 0
        local.tee 5
        i32.const 10
        i32.shl
        i32.store offset=32
        local.get 2
        i32.const 5
        i32.const 32
        local.get 16
        v128.const i32x4 0xfffffff1 0xfffffff1 0xfffffff1 0xfffffff1
        i32x4.mul
        local.get 17
        i32.const 3
        i32x4.shl
        i32x4.add
        local.get 15
        v128.const i32x4 0x00000006 0x00000006 0x00000006 0x00000006
        i32x4.mul
        i32x4.add
        local.get 14
        i32x4.add
        v128.const i32x4 0x00000013 0x00000013 0x00000013 0x00000013
        i32x4.mul
        i32.const 9
        i32x4.shr_s
        i32x4.abs
        local.get 16
        v128.const i32x4 0x00000006 0x00000006 0x00000006 0x00000006
        i32x4.mul
        local.get 17
        i32x4.add
        local.get 15
        v128.const i32x4 0xfffffff1 0xfffffff1 0xfffffff1 0xfffffff1
        i32x4.mul
        i32x4.add
        local.get 14
        i32.const 3
        i32x4.shl
        i32x4.add
        v128.const i32x4 0x00000013 0x00000013 0x00000013 0x00000013
        i32x4.mul
        i32.const 9
        i32x4.shr_s
        i32x4.abs
        i32x4.max_u
        local.tee 14
        i32x4.extract_lane 1
        local.tee 1
        i32.const 1
        i32.shr_u
        local.get 14
        i32x4.extract_lane 0
        local.tee 3
        i32.add
        local.get 1
        local.get 3
        i32.const 1
        i32.shr_u
        i32.add
        local.get 1
        local.get 3
        i32.lt_u
        select
        local.tee 3
        i32.const 16
        i32.add
        i32.const 5
        i32.shr_u
        i32.clz
        i32.sub
        i32.const 1
        i32.shr_u
        local.tee 1
        local.get 1
        i32.const 5
        i32.ge_u
        select
        local.tee 1
        i32.const 1
        i32.add
        local.tee 9
        i32.store8 offset=31
        local.get 2
        i32.const 2
        local.get 1
        i32.shl
        i32.store8 offset=30
        local.get 2
        i32.const 0
        local.get 1
        i32.const 3
        i32.sub
        local.get 3
        i32.const 1008
        i32.lt_u
        local.tee 3
        select
        i32.store8 offset=72
        local.get 2
        local.get 7
        local.get 16
        i32x4.extract_lane 0
        local.tee 8
        local.get 15
        i32x4.extract_lane 0
        local.tee 10
        i32.sub
        i32.const 3
        i32.mul
        local.get 5
        i32.sub
        i32.add
        i32.const 9
        local.get 1
        i32.sub
        i32.const 6
        local.get 3
        select
        local.tee 3
        i32.shl
        local.tee 11
        i32.const 3
        i32.mul
        local.get 1
        i32.shr_s
        local.tee 12
        i32.store offset=56
        local.get 2
        local.get 6
        local.get 16
        i32x4.extract_lane 1
        local.tee 7
        local.get 15
        i32x4.extract_lane 1
        local.tee 13
        i32.sub
        i32.const 3
        i32.mul
        local.get 4
        i32.sub
        i32.add
        local.get 3
        i32.shl
        local.tee 6
        i32.const 3
        i32.mul
        local.get 1
        i32.shr_s
        local.tee 1
        i32.store offset=60
        local.get 2
        local.get 12
        local.get 5
        local.get 8
        i32.const 1
        i32.shl
        i32.sub
        local.get 10
        i32.add
        i32.const 3
        i32.mul
        local.get 3
        i32.shl
        local.tee 10
        i32.const 1
        i32.shl
        i32.add
        i32.store offset=48
        local.get 2
        local.get 8
        local.get 5
        i32.sub
        i32.const 3
        i32.mul
        local.get 3
        i32.shl
        local.get 10
        local.get 9
        i32.shr_s
        i32.add
        local.get 11
        local.get 9
        i32.const 1
        i32.shl
        local.tee 5
        i32.shr_s
        i32.add
        i32.store offset=40
        local.get 2
        local.get 1
        local.get 4
        local.get 7
        i32.const 1
        i32.shl
        i32.sub
        local.get 13
        i32.add
        i32.const 3
        i32.mul
        local.get 3
        i32.shl
        local.tee 8
        i32.const 1
        i32.shl
        i32.add
        i32.store offset=52
        local.get 2
        local.get 7
        local.get 4
        i32.sub
        i32.const 3
        i32.mul
        local.get 3
        i32.shl
        local.get 8
        local.get 9
        i32.shr_s
        i32.add
        local.get 6
        local.get 5
        i32.shr_s
        i32.add
        i32.store offset=44
        local.get 2
        call $fn_5862
      else
        i32.const 0
      end
      if  ;; label = @2
        local.get 0
        i32.const 8
        i32.add
        call $fn_238
        local.get 0
        i32.load offset=20
        local.tee 1
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=12
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        i32.const 4
        i32.sub
        local.get 2
        i32.store
      end
      return
    end
    unreachable)
  ;; Function 10898
  ;; Public source: SkAnalyticEdgeBuilder::addQuad(SkPoint const*) | src/core/SkEdgeBuilder.cpp | match: exact
  ;; Initial table slot: 1088
  (func $fn_10898 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 v128 v128 v128 v128)
    i32.const 0
    local.get 0
    i32.load offset=540
    local.tee 6
    i32.sub
    i32.const 3
    i32.and
    local.tee 4
    i32.const 80
    i32.or
    local.get 0
    i32.load offset=544
    local.get 6
    i32.sub
    i32.gt_u
    if  ;; label = @1
      local.get 0
      i32.const 536
      i32.add
      i32.const 80
      i32.const 4
      call $fn_232
      i32.const 0
      local.get 0
      i32.load offset=540
      local.tee 6
      i32.sub
      i32.const 3
      i32.and
      local.set 4
    end
    local.get 0
    local.get 4
    local.get 6
    i32.add
    local.tee 2
    i32.const 80
    i32.add
    i32.store offset=540
    local.get 2
    i32.const 0
    i32.const 80
    memory.fill
    i32.const 1
    local.set 8
    local.get 1
    local.tee 9
    v128.load64_zero offset=16 align=4
    v128.const i32x4 0x43800000 0x43800000 0x43800000 0x43800000
    f32x4.mul
    i32x4.trunc_sat_f32x4_s
    local.tee 11
    i32x4.extract_lane 0
    local.set 3
    local.get 1
    v128.load64_zero align=4
    v128.const i32x4 0x43800000 0x43800000 0x43800000 0x43800000
    f32x4.mul
    i32x4.trunc_sat_f32x4_s
    local.tee 13
    i32x4.extract_lane 0
    local.set 4
    block  ;; label = @1
      local.get 13
      i32x4.extract_lane 1
      local.tee 1
      local.get 11
      i32x4.extract_lane 1
      local.tee 5
      i32.le_s
      if  ;; label = @2
        local.get 4
        local.set 7
        local.get 1
        local.set 6
        local.get 3
        local.set 4
        local.get 5
        local.set 1
        br 1 (;@1;)
      end
      i32.const 255
      local.set 8
      local.get 3
      local.set 7
      local.get 5
      local.set 6
    end
    local.get 1
    i32.const 32
    i32.add
    local.get 6
    i32.const 32
    i32.add
    i32.xor
    local.tee 10
    i32.const 64
    i32.ge_u
    if  ;; label = @1
      local.get 9
      v128.load64_zero offset=8 align=4
      local.set 12
      local.get 2
      i32.const 1
      i32.store8 offset=36
      local.get 2
      local.get 8
      i32.store8 offset=39
      local.get 2
      local.get 7
      i32.const 10
      i32.shl
      i32.store offset=40
      local.get 2
      local.get 1
      i32.const 10
      i32.shl
      i32.store offset=68
      local.get 2
      local.get 4
      i32.const 10
      i32.shl
      i32.store offset=64
      local.get 2
      local.get 6
      i32.const 10
      i32.shl
      i32.store offset=44
      local.get 2
      i32.const 1
      i32.const 6
      i32.const 32
      local.get 12
      v128.const i32x4 0x43800000 0x43800000 0x43800000 0x43800000
      f32x4.mul
      i32x4.trunc_sat_f32x4_s
      local.tee 12
      i32.const 1
      i32x4.shl
      local.tee 14
      local.get 13
      local.get 11
      i32x4.add
      i32x4.sub
      i32.const 2
      i32x4.shr_s
      i32x4.abs
      local.tee 11
      i32x4.extract_lane 1
      local.tee 3
      i32.const 1
      i32.shr_u
      local.get 11
      i32x4.extract_lane 0
      local.tee 5
      i32.add
      local.get 3
      local.get 5
      i32.const 1
      i32.shr_u
      i32.add
      local.get 3
      local.get 5
      i32.lt_u
      select
      i32.const 16
      i32.add
      i32.const 5
      i32.shr_s
      local.tee 3
      i32.clz
      i32.sub
      i32.const 1
      i32.shr_u
      local.tee 5
      local.get 5
      i32.const 6
      i32.ge_u
      select
      local.get 3
      i32.const 1
      i32.le_u
      select
      local.tee 3
      i32.const 1
      i32.sub
      local.tee 5
      i32.store8 offset=38
      local.get 2
      i32.const 1
      local.get 3
      i32.shl
      i32.store8 offset=37
      local.get 2
      local.get 7
      local.get 14
      i32x4.extract_lane 0
      i32.sub
      local.get 4
      i32.add
      i32.const 9
      i32.shl
      local.tee 4
      local.get 5
      i32.shr_s
      i32.store offset=56
      local.get 2
      local.get 12
      i32x4.extract_lane 0
      local.get 7
      i32.sub
      i32.const 10
      i32.shl
      local.get 4
      local.get 3
      i32.shr_s
      i32.add
      i32.store offset=48
      local.get 2
      local.get 6
      local.get 14
      i32x4.extract_lane 1
      i32.sub
      local.get 1
      i32.add
      i32.const 9
      i32.shl
      local.tee 1
      local.get 5
      i32.shr_s
      i32.store offset=60
      local.get 2
      local.get 12
      i32x4.extract_lane 1
      local.get 6
      i32.sub
      i32.const 10
      i32.shl
      local.get 1
      local.get 3
      i32.shr_s
      i32.add
      i32.store offset=52
    end
    block  ;; label = @1
      local.get 10
      i32.const 63
      i32.gt_u
      if (result i32)  ;; label = @2
        local.get 2
        i32.const 1
        i32.store8 offset=36
        local.get 2
        local.get 2
        i32.load offset=40
        i32.const 2
        i32.shr_s
        local.tee 1
        i32.store offset=40
        local.get 2
        local.get 2
        v128.load offset=48 align=4
        i32.const 2
        i32x4.shr_s
        v128.store offset=48 align=4
        local.get 2
        local.get 2
        i32.load offset=64
        i32.const 2
        i32.shr_s
        i32.store offset=64
        local.get 2
        local.get 1
        i32.store offset=72
        local.get 2
        local.get 2
        i32.load offset=44
        i32.const 2
        i32.shr_s
        i32.const -8192
        i32.sub
        i32.const -16384
        i32.and
        local.tee 1
        i32.store offset=44
        local.get 2
        local.get 2
        i32.load offset=68
        i32.const 2
        i32.shr_s
        i32.const -8192
        i32.sub
        i32.const -16384
        i32.and
        i32.store offset=68
        local.get 2
        local.get 1
        i32.store offset=76
        local.get 2
        call $fn_3603
      else
        i32.const 0
      end
      if  ;; label = @2
        local.get 0
        i32.const 8
        i32.add
        call $fn_238
        local.get 0
        i32.load offset=20
        local.tee 1
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=12
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        i32.const 4
        i32.sub
        local.get 2
        i32.store
      end
      return
    end
    unreachable)
  ;; Function 10899
  ;; Initial table slot: 1081
  (func $fn_10899 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 v128 v128 v128 v128)
    local.get 0
    i32.const 536
    i32.add
    local.tee 6
    i32.const 69
    i32.const 4
    call $fn_261
    local.set 2
    local.get 0
    i32.load offset=540
    local.set 5
    local.get 0
    local.get 2
    i32.const -64
    i32.sub
    i32.store offset=540
    local.get 6
    i32.const 1073
    local.get 2
    local.get 5
    i32.sub
    call $fn_262
    local.get 2
    i32.const 0
    i32.store offset=60
    local.get 2
    i64.const 0
    i64.store offset=52 align=4
    local.get 2
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=36 align=4
    local.get 2
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=20 align=4
    local.get 2
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=4 align=4
    local.get 2
    i32.const 913904
    i32.store
    local.get 1
    local.tee 9
    v128.load64_zero offset=16 align=4
    v128.const i32x4 0x42800000 0x42800000 0x42800000 0x42800000
    f32x4.mul
    i32x4.trunc_sat_f32x4_s
    local.tee 10
    i32x4.extract_lane 0
    local.set 3
    local.get 1
    v128.load64_zero align=4
    v128.const i32x4 0x42800000 0x42800000 0x42800000 0x42800000
    f32x4.mul
    i32x4.trunc_sat_f32x4_s
    local.tee 12
    i32x4.extract_lane 0
    local.set 5
    i32.const 1
    local.set 8
    block  ;; label = @1
      local.get 12
      i32x4.extract_lane 1
      local.tee 1
      local.get 10
      i32x4.extract_lane 1
      local.tee 4
      i32.le_s
      if  ;; label = @2
        local.get 5
        local.set 7
        local.get 1
        local.set 6
        local.get 3
        local.set 5
        local.get 4
        local.set 1
        br 1 (;@1;)
      end
      i32.const 255
      local.set 8
      local.get 3
      local.set 7
      local.get 4
      local.set 6
    end
    block  ;; label = @1
      local.get 1
      i32.const 32
      i32.add
      local.get 6
      i32.const 32
      i32.add
      i32.xor
      i32.const 64
      i32.ge_u
      if (result i32)  ;; label = @2
        local.get 9
        v128.load64_zero offset=8 align=4
        local.set 11
        local.get 2
        i32.const 1
        i32.store8 offset=28
        local.get 2
        local.get 8
        i32.store8 offset=29
        local.get 2
        local.get 1
        i32.const 10
        i32.shl
        i32.store offset=60
        local.get 2
        local.get 5
        i32.const 10
        i32.shl
        i32.store offset=56
        local.get 2
        local.get 6
        i32.const 10
        i32.shl
        i32.store offset=36
        local.get 2
        local.get 7
        i32.const 10
        i32.shl
        i32.store offset=32
        local.get 2
        i32.const 1
        i32.const 6
        i32.const 32
        local.get 11
        v128.const i32x4 0x42800000 0x42800000 0x42800000 0x42800000
        f32x4.mul
        i32x4.trunc_sat_f32x4_s
        local.tee 11
        i32.const 1
        i32x4.shl
        local.tee 13
        local.get 12
        local.get 10
        i32x4.add
        i32x4.sub
        i32.const 2
        i32x4.shr_s
        i32x4.abs
        local.tee 10
        i32x4.extract_lane 1
        local.tee 3
        i32.const 1
        i32.shr_u
        local.get 10
        i32x4.extract_lane 0
        local.tee 4
        i32.add
        local.get 3
        local.get 4
        i32.const 1
        i32.shr_u
        i32.add
        local.get 3
        local.get 4
        i32.lt_u
        select
        local.tee 3
        i32.const 4
        i32.add
        i32.const 3
        i32.shr_u
        i32.clz
        i32.sub
        i32.const 1
        i32.shr_u
        local.tee 4
        local.get 4
        i32.const 6
        i32.ge_u
        select
        local.get 3
        i32.const 12
        i32.lt_u
        select
        local.tee 3
        i32.const 1
        i32.sub
        local.tee 4
        i32.store8 offset=31
        local.get 2
        i32.const 1
        local.get 3
        i32.shl
        i32.store8 offset=30
        local.get 2
        local.get 7
        local.get 13
        i32x4.extract_lane 0
        i32.sub
        local.get 5
        i32.add
        i32.const 9
        i32.shl
        local.tee 5
        local.get 4
        i32.shr_s
        i32.store offset=48
        local.get 2
        local.get 11
        i32x4.extract_lane 0
        local.get 7
        i32.sub
        i32.const 10
        i32.shl
        local.get 5
        local.get 3
        i32.shr_s
        i32.add
        i32.store offset=40
        local.get 2
        local.get 6
        local.get 13
        i32x4.extract_lane 1
        i32.sub
        local.get 1
        i32.add
        i32.const 9
        i32.shl
        local.tee 1
        local.get 4
        i32.shr_s
        i32.store offset=52
        local.get 2
        local.get 11
        i32x4.extract_lane 1
        local.get 6
        i32.sub
        i32.const 10
        i32.shl
        local.get 1
        local.get 3
        i32.shr_s
        i32.add
        i32.store offset=44
        local.get 2
        call $fn_5863
      else
        i32.const 0
      end
      if  ;; label = @2
        local.get 0
        i32.const 8
        i32.add
        call $fn_238
        local.get 0
        i32.load offset=20
        local.tee 1
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=12
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        i32.const 4
        i32.sub
        local.get 2
        i32.store
      end
      return
    end
    unreachable)
