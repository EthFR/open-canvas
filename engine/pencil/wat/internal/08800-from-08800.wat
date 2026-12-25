  ;; Function 8800
  ;; Initial table slot: 159
  (func $fn_8800 (type 6) (param i32 i32 i32 i32)
    (local v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 i32 i32 i32 i32 i32 i32 f32 f32)
    local.get 3
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 1
      local.get 2
      i32.add
      local.set 18
      block  ;; label = @2
        local.get 3
        i32.const 8
        i32.le_u
        br_if 0 (;@2;)
        local.get 0
        local.get 2
        local.get 1
        local.get 3
        i32.const 2
        i32.shl
        i32.add
        i32.const 2
        i32.sub
        local.tee 2
        i32.add
        i32.lt_u
        local.get 18
        local.get 0
        local.get 3
        i32.const 1
        i32.shl
        i32.add
        local.tee 17
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 0
        local.get 2
        i32.lt_u
        local.get 1
        local.get 17
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 18
        local.get 3
        local.get 3
        i32.const 7
        i32.and
        local.tee 2
        i32.const 8
        local.get 2
        select
        i32.sub
        local.tee 19
        i32.const 2
        i32.shl
        local.tee 2
        i32.add
        local.get 1
        local.get 2
        i32.add
        i32.const 0
        local.set 2
        loop  ;; label = @3
          local.get 0
          local.get 2
          i32.const 1
          i32.shl
          i32.add
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 1
          local.get 2
          i32.const 2
          i32.shl
          local.tee 20
          i32.add
          local.tee 22
          v128.load align=2
          local.tee 4
          local.get 22
          v128.load offset=16 align=2
          local.tee 9
          i8x16.shuffle 0 1 4 5 8 9 12 13 16 17 20 21 24 25 28 29
          local.tee 5
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 7
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          local.tee 10
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 5
          i32x4.extend_low_i16x8_s
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 4
          i16x8.extract_lane_u 0
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 4
          i16x8.extract_lane_u 2
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 1
          local.get 4
          i16x8.extract_lane_u 4
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 2
          local.get 4
          i16x8.extract_lane_u 6
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 3
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 7
          i32x4.extend_low_i16x8_u
          i32.const 13
          i32x4.shl
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 7
          v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
          i16x8.lt_u
          local.tee 11
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 18
          local.get 20
          i32.add
          local.tee 20
          v128.load align=2
          local.tee 6
          local.get 20
          v128.load offset=16 align=2
          local.tee 12
          i8x16.shuffle 0 1 4 5 8 9 12 13 16 17 20 21 24 25 28 29
          local.tee 4
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 8
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          local.tee 13
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 4
          i32x4.extend_low_i16x8_s
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 6
          i16x8.extract_lane_u 0
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 6
          i16x8.extract_lane_u 2
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 1
          local.get 6
          i16x8.extract_lane_u 4
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 2
          local.get 6
          i16x8.extract_lane_u 6
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 3
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 8
          i32x4.extend_low_i16x8_u
          i32.const 13
          i32x4.shl
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 8
          v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
          i16x8.lt_u
          local.tee 6
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          f32x4.add
          v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
          f32x4.mul
          local.tee 14
          f32x4.abs
          v128.const i32x4 0x47800000 0x47800000 0x47800000 0x47800000
          i32x4.min_u
          local.tee 15
          v128.const i32x4 0x46000000 0x46000000 0x46000000 0x46000000
          f32x4.mul
          v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
          f32x4.pmax
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.and
          local.tee 16
          i32.const 13
          i32x4.shr_u
          local.get 15
          local.get 16
          f32x4.add
          i32x4.add
          v128.const i32x4 0x00000800 0x00000800 0x00000800 0x00000800
          i32x4.add
          local.get 14
          i32.const 16
          i32x4.shr_u
          v128.const i32x4 0x00008000 0x00008000 0x00008000 0x00008000
          v128.and
          v128.or
          v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
          v128.and
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 10
          i32x4.extend_high_i16x8_s
          v128.bitselect
          local.get 9
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_s
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 5
          i16x8.extract_lane_u 4
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 5
          i16x8.extract_lane_u 5
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 1
          local.get 5
          i16x8.extract_lane_u 6
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 2
          local.get 5
          i16x8.extract_lane_u 7
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 3
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 7
          i32x4.extend_high_i16x8_u
          i32.const 13
          i32x4.shl
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 11
          i32x4.extend_high_i16x8_s
          v128.bitselect
          v128.or
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 13
          i32x4.extend_high_i16x8_s
          v128.bitselect
          local.get 12
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_s
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 4
          i16x8.extract_lane_u 4
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 4
          i16x8.extract_lane_u 5
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 1
          local.get 4
          i16x8.extract_lane_u 6
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 2
          local.get 4
          i16x8.extract_lane_u 7
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 3
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 8
          i32x4.extend_high_i16x8_u
          i32.const 13
          i32x4.shl
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 6
          i32x4.extend_high_i16x8_s
          v128.bitselect
          v128.or
          f32x4.add
          v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
          f32x4.mul
          local.tee 5
          f32x4.abs
          v128.const i32x4 0x47800000 0x47800000 0x47800000 0x47800000
          i32x4.min_u
          local.tee 4
          v128.const i32x4 0x46000000 0x46000000 0x46000000 0x46000000
          f32x4.mul
          v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
          f32x4.pmax
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.and
          local.tee 6
          i32.const 13
          i32x4.shr_u
          local.get 4
          local.get 6
          f32x4.add
          i32x4.add
          v128.const i32x4 0x00000800 0x00000800 0x00000800 0x00000800
          i32x4.add
          local.get 5
          i32.const 16
          i32x4.shr_u
          v128.const i32x4 0x00008000 0x00008000 0x00008000 0x00008000
          v128.and
          v128.or
          v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
          v128.and
          i16x8.narrow_i32x4_u
          v128.store align=2
          local.get 2
          i32.const 8
          i32.add
          local.tee 2
          local.get 19
          i32.ne
          br_if 0 (;@3;)
        end
        local.set 1
        local.set 18
      end
      loop  ;; label = @2
        local.get 0
        local.get 19
        i32.const 1
        i32.shl
        i32.add
        f32.const 0x1p-1 (;=0.5;)
        i32.const 1199570944
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        local.get 1
        i32.load16_u
        local.tee 2
        i16x8.splat
        local.get 18
        i32.load16_u
        local.tee 17
        i16x8.replace_lane 1
        local.tee 4
        v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
        v128.and
        local.tee 5
        v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
        i16x8.gt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        local.get 4
        i32x4.extend_low_i16x8_s
        v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
        v128.and
        v128.or
        local.get 2
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.splat
        local.get 17
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.replace_lane 1
        v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
        f32x4.mul
        local.get 5
        i32x4.extend_low_i16x8_u
        i32.const 13
        i32x4.shl
        v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
        i32x4.add
        local.get 5
        v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
        i16x8.lt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        v128.or
        local.tee 5
        f32x4.extract_lane 0
        local.get 5
        f32x4.extract_lane 1
        f32.add
        f32.const 0x1p-1 (;=0.5;)
        f32.mul
        i32.reinterpret_f32
        local.tee 2
        i32.const 2147483647
        i32.and
        local.tee 17
        local.get 17
        i32.const 1199570944
        i32.ge_u
        select
        f32.reinterpret_i32
        local.tee 23
        f32.const 0x1p+13 (;=8192;)
        f32.mul
        local.tee 24
        local.get 24
        f32.const 0x1p-1 (;=0.5;)
        f32.lt
        select
        i32.reinterpret_f32
        i32.const 2139095040
        i32.and
        local.tee 17
        i32.const 13
        i32.shr_u
        local.get 23
        local.get 17
        f32.reinterpret_i32
        f32.add
        i32.reinterpret_f32
        i32.add
        i32.const 2048
        i32.add
        local.get 2
        i32.const 16
        i32.shr_u
        i32.const 32768
        i32.and
        i32.or
        i32.store16
        local.get 18
        i32.const 4
        i32.add
        local.set 18
        local.get 1
        i32.const 4
        i32.add
        local.set 1
        local.get 19
        i32.const 1
        i32.add
        local.tee 19
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8801
  ;; Initial table slot: 4019
  (func $fn_8801 (type 19) (result i32)
    (local i32 i32)
    i32.const 1856968
    i32.load
    local.tee 0
    if  ;; label = @1
      local.get 0
      i32.load
      local.tee 1
      if  ;; label = @2
        local.get 1
        local.get 1
        i32.load
        i32.load offset=4
        call_indirect (type 0)
      end
      local.get 0
      call $fn_222
    end
    i32.const 1856968
    i32.const 0
    i32.store
    i32.const 1856984
    i32.const 0
    i32.atomic.store
    i32.const 1856972
    i32.load
    local.tee 0
    if  ;; label = @1
      local.get 0
      i32.load
      local.tee 1
      if  ;; label = @2
        local.get 1
        local.get 1
        i32.load
        i32.load offset=4
        call_indirect (type 0)
      end
      local.get 0
      call $fn_222
    end
    i32.const 1856972
    i32.const 0
    i32.store
    i32.const 1856992
    i32.const 0
    i32.atomic.store
    i32.const 1856976
    i32.load
    local.tee 0
    if  ;; label = @1
      local.get 0
      i32.load
      local.tee 1
      if  ;; label = @2
        local.get 1
        local.get 1
        i32.load
        i32.load offset=4
        call_indirect (type 0)
      end
      local.get 0
      call $fn_222
    end
    i32.const 1856976
    i32.const 0
    i32.store
    i32.const 1857000
    i32.const 0
    i32.atomic.store
    i32.const 1856980
    i32.load
    call $fn_367
    i32.const 1856980
    i32.const 0
    i32.store
    i32.const 1)
  ;; Function 8802
  ;; Public source: icu::LoadedNormalizer2Impl::isAcceptable(void*, char const*, char const*, UDataInfo const*) | third_party/externals/icu/source/common/loadednormalizer2impl.cpp | match: exact
  ;; Initial table slot: 4018
  (func $fn_8802 (type 8) (param i32 i32 i32 i32) (result i32)
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 3
        i32.load16_u
        i32.const 20
        i32.lt_u
        br_if 0 (;@2;)
        local.get 3
        i32.load8_u offset=4
        br_if 0 (;@2;)
        local.get 3
        i32.load8_u offset=5
        br_if 0 (;@2;)
        local.get 3
        i32.load8_u offset=8
        i32.const 78
        i32.ne
        br_if 0 (;@2;)
        local.get 3
        i32.load8_u offset=9
        i32.const 114
        i32.ne
        br_if 0 (;@2;)
        local.get 3
        i32.load8_u offset=10
        i32.const 109
        i32.ne
        br_if 0 (;@2;)
        local.get 3
        i32.load8_u offset=11
        i32.const 50
        i32.ne
        br_if 0 (;@2;)
        i32.const 1
        local.get 3
        i32.load8_u offset=12
        i32.const 5
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      i32.const 0
    end)
  ;; Function 8803
  ;; Public source: icu::LoadedNormalizer2Impl::~LoadedNormalizer2Impl() | match: exact
  ;; Initial table slot: 4021
  (func $fn_8803 (type 0) (param i32)
    local.get 0
    i32.const 1819064
    i32.store
    local.get 0
    i32.load offset=56
    call $fn_507
    local.get 0
    i32.load offset=60
    call $fn_214
    local.get 0
    call $fn_3199
    call $fn_222)
  ;; Function 8804
  ;; Public source: icu::LoadedNormalizer2Impl::~LoadedNormalizer2Impl() | third_party/externals/icu/source/common/loadednormalizer2impl.cpp | match: exact
  ;; Initial table slot: 4020
  (func $fn_8804 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 1819064
    i32.store
    local.get 0
    i32.load offset=56
    call $fn_507
    local.get 0
    i32.load offset=60
    call $fn_214
    local.get 0
    call $fn_3199)
  ;; Function 8805
  ;; Initial table slot: 158
  (func $fn_8805 (type 6) (param i32 i32 i32 i32)
    (local v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 i32 i32 i32 i32 i32 i32 i32 i32 f32 f32)
    local.get 3
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 1
      local.get 2
      i32.add
      local.tee 25
      local.get 2
      i32.add
      local.set 26
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.const 8
          i32.le_u
          br_if 0 (;@3;)
          local.get 0
          local.get 1
          local.get 3
          i32.const 2
          i32.shl
          i32.add
          i32.const 2
          i32.sub
          local.tee 22
          local.get 2
          i32.const 1
          i32.shl
          i32.add
          i32.lt_u
          local.get 26
          local.get 0
          local.get 3
          i32.const 1
          i32.shl
          i32.add
          local.tee 23
          i32.lt_u
          i32.and
          br_if 0 (;@3;)
          local.get 0
          local.get 2
          local.get 22
          i32.add
          i32.lt_u
          local.get 23
          local.get 25
          i32.gt_u
          i32.and
          br_if 0 (;@3;)
          local.get 0
          local.get 22
          i32.lt_u
          local.get 1
          local.get 23
          i32.lt_u
          i32.and
          br_if 0 (;@3;)
          local.get 25
          local.get 3
          local.get 3
          i32.const 7
          i32.and
          local.tee 2
          i32.const 8
          local.get 2
          select
          i32.sub
          local.tee 24
          i32.const 2
          i32.shl
          local.tee 2
          i32.add
          local.set 22
          local.get 2
          local.get 26
          i32.add
          local.set 23
          local.get 1
          local.get 2
          i32.add
          local.set 27
          i32.const 0
          local.set 2
          loop  ;; label = @4
            local.get 0
            local.get 2
            i32.const 1
            i32.shl
            i32.add
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 1
            local.get 2
            i32.const 2
            i32.shl
            local.tee 28
            i32.add
            local.tee 29
            v128.load align=2
            local.tee 4
            local.get 29
            v128.load offset=16 align=2
            local.tee 11
            i8x16.shuffle 0 1 4 5 8 9 12 13 16 17 20 21 24 25 28 29
            local.tee 5
            v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
            v128.and
            local.tee 8
            v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
            i16x8.gt_u
            local.tee 12
            i32x4.extend_low_i16x8_s
            v128.bitselect
            local.get 5
            i32x4.extend_low_i16x8_s
            v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
            v128.and
            v128.or
            local.get 4
            i16x8.extract_lane_u 0
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.splat
            local.get 4
            i16x8.extract_lane_u 2
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 1
            local.get 4
            i16x8.extract_lane_u 4
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 2
            local.get 4
            i16x8.extract_lane_u 6
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 3
            v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
            f32x4.mul
            local.get 8
            i32x4.extend_low_i16x8_u
            i32.const 13
            i32x4.shl
            v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
            i32x4.add
            local.get 8
            v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
            i16x8.lt_u
            local.tee 13
            i32x4.extend_low_i16x8_s
            v128.bitselect
            v128.or
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 25
            local.get 28
            i32.add
            local.tee 29
            v128.load align=2
            local.tee 6
            local.get 29
            v128.load offset=16 align=2
            local.tee 14
            i8x16.shuffle 0 1 4 5 8 9 12 13 16 17 20 21 24 25 28 29
            local.tee 4
            v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
            v128.and
            local.tee 9
            v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
            i16x8.gt_u
            local.tee 15
            i32x4.extend_low_i16x8_s
            v128.bitselect
            local.get 4
            i32x4.extend_low_i16x8_s
            v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
            v128.and
            v128.or
            local.get 6
            i16x8.extract_lane_u 0
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.splat
            local.get 6
            i16x8.extract_lane_u 2
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 1
            local.get 6
            i16x8.extract_lane_u 4
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 2
            local.get 6
            i16x8.extract_lane_u 6
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 3
            v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
            f32x4.mul
            local.get 9
            i32x4.extend_low_i16x8_u
            i32.const 13
            i32x4.shl
            v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
            i32x4.add
            local.get 9
            v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
            i16x8.lt_u
            local.tee 16
            i32x4.extend_low_i16x8_s
            v128.bitselect
            v128.or
            local.tee 6
            f32x4.add
            local.get 6
            f32x4.add
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 26
            local.get 28
            i32.add
            local.tee 28
            v128.load align=2
            local.tee 7
            local.get 28
            v128.load offset=16 align=2
            local.tee 17
            i8x16.shuffle 0 1 4 5 8 9 12 13 16 17 20 21 24 25 28 29
            local.tee 6
            v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
            v128.and
            local.tee 10
            v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
            i16x8.gt_u
            local.tee 18
            i32x4.extend_low_i16x8_s
            v128.bitselect
            local.get 6
            i32x4.extend_low_i16x8_s
            v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
            v128.and
            v128.or
            local.get 7
            i16x8.extract_lane_u 0
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.splat
            local.get 7
            i16x8.extract_lane_u 2
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 1
            local.get 7
            i16x8.extract_lane_u 4
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 2
            local.get 7
            i16x8.extract_lane_u 6
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 3
            v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
            f32x4.mul
            local.get 10
            i32x4.extend_low_i16x8_u
            i32.const 13
            i32x4.shl
            v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
            i32x4.add
            local.get 10
            v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
            i16x8.lt_u
            local.tee 7
            i32x4.extend_low_i16x8_s
            v128.bitselect
            v128.or
            f32x4.add
            v128.const i32x4 0x3e800000 0x3e800000 0x3e800000 0x3e800000
            f32x4.mul
            local.tee 19
            f32x4.abs
            v128.const i32x4 0x47800000 0x47800000 0x47800000 0x47800000
            i32x4.min_u
            local.tee 20
            v128.const i32x4 0x46000000 0x46000000 0x46000000 0x46000000
            f32x4.mul
            v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
            f32x4.pmax
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.and
            local.tee 21
            i32.const 13
            i32x4.shr_u
            local.get 20
            local.get 21
            f32x4.add
            i32x4.add
            v128.const i32x4 0x00000800 0x00000800 0x00000800 0x00000800
            i32x4.add
            local.get 19
            i32.const 16
            i32x4.shr_u
            v128.const i32x4 0x00008000 0x00008000 0x00008000 0x00008000
            v128.and
            v128.or
            v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
            v128.and
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 12
            i32x4.extend_high_i16x8_s
            v128.bitselect
            local.get 11
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_s
            v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
            v128.and
            v128.or
            local.get 5
            i16x8.extract_lane_u 4
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.splat
            local.get 5
            i16x8.extract_lane_u 5
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 1
            local.get 5
            i16x8.extract_lane_u 6
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 2
            local.get 5
            i16x8.extract_lane_u 7
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 3
            v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
            f32x4.mul
            local.get 8
            i32x4.extend_high_i16x8_u
            i32.const 13
            i32x4.shl
            v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
            i32x4.add
            local.get 13
            i32x4.extend_high_i16x8_s
            v128.bitselect
            v128.or
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 15
            i32x4.extend_high_i16x8_s
            v128.bitselect
            local.get 14
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_s
            v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
            v128.and
            v128.or
            local.get 4
            i16x8.extract_lane_u 4
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.splat
            local.get 4
            i16x8.extract_lane_u 5
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 1
            local.get 4
            i16x8.extract_lane_u 6
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 2
            local.get 4
            i16x8.extract_lane_u 7
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 3
            v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
            f32x4.mul
            local.get 9
            i32x4.extend_high_i16x8_u
            i32.const 13
            i32x4.shl
            v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
            i32x4.add
            local.get 16
            i32x4.extend_high_i16x8_s
            v128.bitselect
            v128.or
            local.tee 5
            f32x4.add
            local.get 5
            f32x4.add
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 18
            i32x4.extend_high_i16x8_s
            v128.bitselect
            local.get 17
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_s
            v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
            v128.and
            v128.or
            local.get 6
            i16x8.extract_lane_u 4
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.splat
            local.get 6
            i16x8.extract_lane_u 5
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 1
            local.get 6
            i16x8.extract_lane_u 6
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 2
            local.get 6
            i16x8.extract_lane_u 7
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 3
            v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
            f32x4.mul
            local.get 10
            i32x4.extend_high_i16x8_u
            i32.const 13
            i32x4.shl
            v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
            i32x4.add
            local.get 7
            i32x4.extend_high_i16x8_s
            v128.bitselect
            v128.or
            f32x4.add
            v128.const i32x4 0x3e800000 0x3e800000 0x3e800000 0x3e800000
            f32x4.mul
            local.tee 5
            f32x4.abs
            v128.const i32x4 0x47800000 0x47800000 0x47800000 0x47800000
            i32x4.min_u
            local.tee 4
            v128.const i32x4 0x46000000 0x46000000 0x46000000 0x46000000
            f32x4.mul
            v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
            f32x4.pmax
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.and
            local.tee 6
            i32.const 13
            i32x4.shr_u
            local.get 4
            local.get 6
            f32x4.add
            i32x4.add
            v128.const i32x4 0x00000800 0x00000800 0x00000800 0x00000800
            i32x4.add
            local.get 5
            i32.const 16
            i32x4.shr_u
            v128.const i32x4 0x00008000 0x00008000 0x00008000 0x00008000
            v128.and
            v128.or
            v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
            v128.and
            i16x8.narrow_i32x4_u
            v128.store align=2
            local.get 2
            i32.const 8
            i32.add
            local.tee 2
            local.get 24
            i32.ne
            br_if 0 (;@4;)
          end
          br 1 (;@2;)
        end
        local.get 1
        local.set 27
        local.get 26
        local.set 23
        local.get 25
        local.set 22
      end
      loop  ;; label = @2
        local.get 0
        local.get 24
        i32.const 1
        i32.shl
        i32.add
        f32.const 0x1p-1 (;=0.5;)
        i32.const 1199570944
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        local.get 27
        i32.load16_u
        local.tee 1
        i16x8.splat
        local.get 22
        i32.load16_u
        local.tee 2
        i16x8.replace_lane 1
        local.tee 4
        v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
        v128.and
        local.tee 5
        v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
        i16x8.gt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        local.get 4
        i32x4.extend_low_i16x8_s
        v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
        v128.and
        v128.or
        local.get 1
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.splat
        local.get 2
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.replace_lane 1
        v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
        f32x4.mul
        local.get 5
        i32x4.extend_low_i16x8_u
        i32.const 13
        i32x4.shl
        v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
        i32x4.add
        local.get 5
        v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
        i16x8.lt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        v128.or
        local.tee 5
        f32x4.extract_lane 0
        local.get 5
        f32x4.extract_lane 1
        local.tee 30
        f32.add
        local.get 30
        f32.add
        i32.const 2139095040
        i32.const 0
        local.get 23
        i32.load16_s
        local.tee 2
        i32.const 32767
        i32.and
        local.tee 1
        i32.const 31743
        i32.gt_u
        select
        local.get 2
        i32.const -2147483648
        i32.and
        i32.or
        local.get 1
        f32.convert_i32_u
        f32.const 0x1p-24 (;=5.96046e-08;)
        f32.mul
        i32.reinterpret_f32
        local.get 1
        i32.const 13
        i32.shl
        i32.const 939524096
        i32.add
        local.get 1
        i32.const 1024
        i32.lt_u
        select
        i32.or
        f32.reinterpret_i32
        f32.add
        f32.const 0x1p-2 (;=0.25;)
        f32.mul
        i32.reinterpret_f32
        local.tee 1
        i32.const 2147483647
        i32.and
        local.tee 2
        local.get 2
        i32.const 1199570944
        i32.ge_u
        select
        f32.reinterpret_i32
        local.tee 30
        f32.const 0x1p+13 (;=8192;)
        f32.mul
        local.tee 31
        local.get 31
        f32.const 0x1p-1 (;=0.5;)
        f32.lt
        select
        i32.reinterpret_f32
        i32.const 2139095040
        i32.and
        local.tee 2
        i32.const 13
        i32.shr_u
        local.get 30
        local.get 2
        f32.reinterpret_i32
        f32.add
        i32.reinterpret_f32
        i32.add
        i32.const 2048
        i32.add
        local.get 1
        i32.const 16
        i32.shr_u
        i32.const 32768
        i32.and
        i32.or
        i32.store16
        local.get 23
        i32.const 4
        i32.add
        local.set 23
        local.get 22
        i32.const 4
        i32.add
        local.set 22
        local.get 27
        i32.const 4
        i32.add
        local.set 27
        local.get 24
        i32.const 1
        i32.add
        local.tee 24
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8806
  ;; Public source: icu::NoopNormalizer2::spanQuickCheckYes(icu::UnicodeString const&, UErrorCode&) const | third_party/externals/icu/source/common/normalizer2.cpp | match: exact
  ;; Initial table slot: 4014
  (func $fn_8806 (type 5) (param i32 i32 i32) (result i32)
    local.get 1
    i32.load offset=8
    local.get 1
    i32.load16_s offset=4
    local.tee 0
    i32.const 5
    i32.shr_s
    local.get 0
    i32.const 0
    i32.lt_s
    select)
  ;; Function 8807
  ;; Initial table slot: 4004
  (func $fn_8807 (type 11) (param i32 i32 i32 i32 i32 i32)
    local.get 5
    i32.load
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 4
      if  ;; label = @2
        local.get 1
        i32.const 8192
        i32.and
        i32.eqz
        if  ;; label = @3
          local.get 4
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=8 align=4
        end
        local.get 4
        local.get 2
        i32.load offset=4
        call $fn_1106
      end
      local.get 1
      i32.const 16384
      i32.and
      i32.eqz
      if  ;; label = @2
        local.get 3
        local.get 2
        i32.load
        local.get 2
        i32.load offset=4
        local.get 3
        i32.load
        i32.load offset=8
        call_indirect (type 4)
      end
      local.get 3
      local.get 3
      i32.load
      i32.load offset=16
      call_indirect (type 0)
    end)
  ;; Function 8808
  ;; Initial table slot: 4003
  (func $fn_8808 (type 8) (param i32 i32 i32 i32) (result i32)
    local.get 3
    i32.load
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 1
      local.get 2
      i32.ne
      if  ;; label = @2
        local.get 2
        local.get 1
        call $fn_904
        local.get 2
        return
      end
      local.get 3
      i32.const 1
      i32.store
    end
    local.get 2)
  ;; Function 8809
  ;; Public source: icu::FCDNormalizer2::spanQuickCheckYes(char16_t const*, char16_t const*, UErrorCode&) const | third_party/externals/icu/source/common/normalizer2.cpp | match: exact
  ;; Initial table slot: 4000
  (func $fn_8809 (type 8) (param i32 i32 i32 i32) (result i32)
    local.get 0
    i32.load offset=4
    local.get 1
    local.get 2
    i32.const 0
    local.get 3
    call $fn_2415)
  ;; Function 8810
  ;; Initial table slot: 3999
  (func $fn_8810 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=4
    local.set 8
    local.get 2
    local.set 12
    local.get 3
    local.set 15
    global.get 0
    i32.const 80
    i32.sub
    local.tee 13
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 5
        i32.load offset=8
        local.get 5
        i32.load offset=16
        i32.eq
        if  ;; label = @3
          local.get 1
          local.set 3
          br 1 (;@2;)
        end
        local.get 8
        local.get 1
        local.get 12
        call $fn_4944
        local.tee 3
        local.get 1
        i32.eq
        if  ;; label = @3
          local.get 1
          local.set 3
          br 1 (;@2;)
        end
        local.get 13
        i32.const 16
        i32.add
        block (result i32)  ;; label = @3
          block  ;; label = @4
            local.get 5
            i32.load offset=8
            local.tee 14
            local.get 5
            i32.load offset=16
            local.tee 2
            i32.ge_u
            br_if 0 (;@4;)
            loop  ;; label = @5
              block  ;; label = @6
                local.get 2
                i32.const 2
                i32.sub
                local.tee 0
                i32.load16_u
                local.tee 10
                i32.const 63488
                i32.and
                i32.const 55296
                i32.ne
                if  ;; label = @7
                  local.get 8
                  i32.load offset=32
                  local.tee 9
                  i32.load
                  local.get 10
                  i32.const 5
                  i32.shr_u
                  i32.const 2046
                  i32.and
                  i32.add
                  i32.load16_u
                  local.get 10
                  i32.const 63
                  i32.and
                  i32.add
                  local.set 11
                  br 1 (;@6;)
                end
                block  ;; label = @7
                  local.get 0
                  local.get 14
                  i32.ne
                  i32.const 0
                  local.get 10
                  i32.const 1024
                  i32.and
                  select
                  i32.eqz
                  if  ;; label = @8
                    local.get 8
                    i32.load offset=32
                    local.set 9
                    br 1 (;@7;)
                  end
                  local.get 8
                  i32.load offset=32
                  local.set 9
                  local.get 2
                  i32.const 4
                  i32.sub
                  local.tee 7
                  i32.load16_u
                  local.tee 11
                  i32.const 64512
                  i32.and
                  i32.const 55296
                  i32.ne
                  br_if 0 (;@7;)
                  block  ;; label = @8
                    local.get 10
                    local.get 11
                    i32.const 10
                    i32.shl
                    i32.add
                    i32.const 56613888
                    i32.sub
                    local.tee 10
                    local.get 9
                    i32.load offset=16
                    i32.ge_s
                    if  ;; label = @9
                      local.get 9
                      i32.load offset=12
                      i32.const 2
                      i32.sub
                      local.set 11
                      br 1 (;@8;)
                    end
                    local.get 9
                    local.get 10
                    call $fn_359
                    local.set 11
                    local.get 8
                    i32.load offset=32
                    local.set 9
                  end
                  local.get 7
                  local.set 0
                  br 1 (;@6;)
                end
                local.get 9
                i32.load offset=12
                i32.const 1
                i32.sub
                local.set 11
              end
              local.get 10
              local.get 8
              i32.load16_u offset=4
              i32.lt_u
              br_if 1 (;@4;)
              local.get 9
              i32.load offset=4
              local.get 11
              i32.const 1
              i32.shl
              i32.add
              i32.load16_u
              local.tee 7
              local.get 8
              i32.load16_u offset=10
              i32.le_u
              br_if 1 (;@4;)
              local.get 7
              local.get 8
              i32.load16_u offset=12
              i32.const 1
              i32.or
              i32.eq
              br_if 1 (;@4;)
              block  ;; label = @6
                block  ;; label = @7
                  local.get 8
                  i32.load16_u offset=22
                  local.tee 10
                  local.get 7
                  i32.gt_u
                  if  ;; label = @8
                    local.get 8
                    i32.load16_u offset=26
                    local.set 9
                    br 1 (;@7;)
                  end
                  local.get 8
                  i32.load16_u offset=30
                  local.get 7
                  i32.le_u
                  if  ;; label = @8
                    local.get 7
                    i32.const 64513
                    i32.lt_u
                    br_if 4 (;@4;)
                    local.get 7
                    i32.const 65024
                    i32.ne
                    br_if 2 (;@6;)
                    br 4 (;@4;)
                  end
                  local.get 7
                  local.get 8
                  i32.load16_u offset=26
                  local.tee 9
                  i32.ge_u
                  br_if 0 (;@7;)
                  local.get 7
                  i32.const 6
                  i32.and
                  i32.const 3
                  i32.lt_u
                  br_if 3 (;@4;)
                  br 1 (;@6;)
                end
                local.get 8
                i32.load offset=36
                local.get 7
                local.get 7
                local.get 10
                i32.add
                local.get 9
                i32.sub
                local.get 7
                local.get 9
                i32.lt_u
                select
                i32.const 65534
                i32.and
                i32.add
                local.tee 11
                i32.load16_u
                local.tee 9
                i32.const 511
                i32.gt_u
                br_if 0 (;@6;)
                local.get 9
                i32.const 256
                i32.lt_u
                br_if 2 (;@4;)
                local.get 9
                i32.const 128
                i32.and
                i32.eqz
                br_if 2 (;@4;)
                local.get 11
                i32.const 2
                i32.sub
                i32.load16_u
                i32.const 256
                i32.lt_u
                br_if 2 (;@4;)
              end
              local.get 0
              local.get 8
              i32.load16_u offset=18
              local.get 7
              i32.gt_u
              br_if 2 (;@3;)
              drop
              local.get 7
              local.get 10
              i32.ge_u
              if  ;; label = @6
                local.get 0
                local.get 7
                i32.const 64513
                i32.lt_u
                br_if 3 (;@3;)
                drop
                local.get 0
                local.get 7
                i32.const 65024
                i32.eq
                br_if 3 (;@3;)
                drop
                local.get 0
                local.tee 2
                local.get 14
                i32.gt_u
                br_if 1 (;@5;)
                br 2 (;@4;)
              end
              local.get 0
              local.get 8
              i32.load offset=36
              local.get 7
              i32.const 65534
              i32.and
              i32.add
              local.tee 2
              i32.load8_u
              i32.const 128
              i32.and
              i32.eqz
              br_if 2 (;@3;)
              drop
              local.get 0
              local.get 2
              i32.const 2
              i32.sub
              i32.load16_u
              i32.const 256
              i32.lt_u
              br_if 2 (;@3;)
              drop
              local.get 0
              local.tee 2
              local.get 14
              i32.gt_u
              br_if 0 (;@5;)
            end
          end
          local.get 2
        end
        local.tee 0
        local.get 5
        i32.load offset=16
        local.get 0
        i32.sub
        local.tee 9
        i32.const 1
        i32.shr_s
        local.tee 7
        call $fn_3263
        local.set 0
        block  ;; label = @3
          local.get 9
          local.get 5
          i32.load offset=16
          local.tee 10
          local.get 5
          i32.load offset=8
          local.tee 2
          i32.sub
          i32.lt_s
          if  ;; label = @4
            local.get 5
            local.get 10
            local.get 7
            i32.const 1
            i32.shl
            i32.sub
            local.tee 2
            i32.store offset=16
            local.get 5
            local.get 5
            i32.load offset=20
            local.get 7
            i32.add
            i32.store offset=20
            br 1 (;@3;)
          end
          local.get 5
          local.get 2
          i32.store offset=16
          local.get 5
          i32.const 29
          local.get 5
          i32.load offset=4
          local.tee 7
          i32.load offset=12
          local.get 7
          i32.load16_u offset=4
          i32.const 2
          i32.and
          select
          i32.store offset=20
        end
        local.get 5
        local.get 2
        i32.store offset=12
        local.get 5
        i32.const 0
        i32.store8 offset=24
        local.get 4
        local.get 0
        call $fn_904
        local.get 0
        local.get 1
        i32.const 0
        local.get 3
        local.get 1
        i32.sub
        i32.const 1
        i32.shr_s
        call $fn_372
        drop
        local.get 13
        local.get 1
        i32.store offset=12
        local.get 0
        i32.load16_u offset=4
        local.tee 2
        i32.extend16_s
        local.set 1
        local.get 8
        block (result i32)  ;; label = @3
          i32.const 0
          local.get 2
          i32.const 17
          i32.and
          br_if 0 (;@3;)
          drop
          local.get 0
          i32.const 6
          i32.add
          local.get 1
          i32.const 2
          i32.and
          br_if 0 (;@3;)
          drop
          local.get 0
          i32.load offset=16
        end
        local.tee 2
        local.get 2
        local.get 0
        i32.load offset=8
        local.get 1
        i32.const 5
        i32.shr_s
        local.get 1
        i32.const 0
        i32.lt_s
        select
        i32.const 1
        i32.shl
        i32.add
        local.get 5
        local.get 6
        call $fn_2415
        drop
        local.get 6
        i32.load
        local.get 0
        call $fn_268
        drop
        i32.const 0
        i32.gt_s
        br_if 1 (;@1;)
      end
      local.get 15
      if  ;; label = @2
        local.get 8
        local.get 3
        local.get 12
        local.get 5
        local.get 6
        call $fn_2415
        drop
        br 1 (;@1;)
      end
      local.get 5
      local.get 3
      local.get 12
      if (result i32)  ;; label = @2
        local.get 12
      else
        local.get 3
        i32.const 0
        call $fn_1108
      end
      local.get 6
      call $fn_682
      drop
    end
    local.get 13
    i32.const 80
    i32.add
    global.set 0)
  ;; Function 8811
  ;; Public source: icu::FCDNormalizer2::normalize(char16_t const*, char16_t const*, icu::ReorderingBuffer&, UErrorCode&) const | third_party/externals/icu/source/common/normalizer2.cpp | match: exact
  ;; Initial table slot: 3998
  (func $fn_8811 (type 9) (param i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=4
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    call $fn_2415
    drop)
  ;; Function 8812
  ;; Public source: icu::FCDNormalizer2::isInert(int) const | third_party/externals/icu/source/common/normalizer2.cpp | match: exact
  ;; Initial table slot: 3997
  (func $fn_8812 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    i32.const 1
    local.set 2
    block  ;; label = @1
      local.get 1
      local.get 0
      i32.load offset=4
      local.tee 0
      i32.load16_u offset=4
      i32.lt_s
      br_if 0 (;@1;)
      local.get 1
      i32.const 65535
      i32.le_u
      if  ;; label = @2
        local.get 0
        i32.load offset=40
        local.get 1
        i32.const 8
        i32.shr_u
        i32.add
        i32.load8_u
        local.tee 3
        i32.eqz
        br_if 1 (;@1;)
        i32.const 1
        local.get 1
        i32.const 5
        i32.shr_u
        i32.const 7
        i32.and
        i32.shl
        local.get 3
        i32.and
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 0
      local.get 1
      call $fn_1101
      i32.const 2
      i32.lt_u
      local.set 2
    end
    local.get 2)
  ;; Function 8813
  ;; Initial table slot: 157
  (func $fn_8813 (type 6) (param i32 i32 i32 i32)
    (local v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 i32 i32 i32 f32 f32)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 3
        i32.const 8
        i32.lt_u
        if  ;; label = @3
          local.get 1
          local.set 2
          br 1 (;@2;)
        end
        block  ;; label = @3
          local.get 0
          local.get 1
          local.get 3
          i32.const 2
          i32.shl
          i32.add
          i32.ge_u
          br_if 0 (;@3;)
          local.get 1
          local.get 0
          local.get 3
          i32.const 1
          i32.shl
          i32.add
          i32.ge_u
          br_if 0 (;@3;)
          local.get 1
          local.set 2
          br 1 (;@2;)
        end
        local.get 1
        local.get 3
        i32.const 2147483640
        i32.and
        local.tee 17
        i32.const 2
        i32.shl
        i32.add
        local.set 2
        loop  ;; label = @3
          local.get 0
          local.get 16
          i32.const 1
          i32.shl
          i32.add
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 1
          local.get 16
          i32.const 2
          i32.shl
          i32.add
          local.tee 18
          v128.load align=2
          local.tee 4
          local.get 18
          v128.load offset=16 align=2
          local.tee 6
          i8x16.shuffle 0 1 4 5 8 9 12 13 16 17 20 21 24 25 28 29
          local.tee 5
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 8
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          local.tee 10
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 5
          i32x4.extend_low_i16x8_s
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 4
          i16x8.extract_lane_u 0
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 4
          i16x8.extract_lane_u 2
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 1
          local.get 4
          i16x8.extract_lane_u 4
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 2
          local.get 4
          i16x8.extract_lane_u 6
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 3
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 8
          i32x4.extend_low_i16x8_u
          i32.const 13
          i32x4.shl
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 8
          v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
          i16x8.lt_u
          local.tee 11
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 4
          local.get 6
          i8x16.shuffle 2 3 6 7 10 11 14 15 18 19 22 23 26 27 30 31
          local.tee 7
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 9
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          local.tee 12
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 7
          i32x4.extend_low_i16x8_s
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 4
          i16x8.extract_lane_u 1
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 4
          i16x8.extract_lane_u 3
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 1
          local.get 4
          i16x8.extract_lane_u 5
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 2
          local.get 4
          i16x8.extract_lane_u 7
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 3
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 9
          i32x4.extend_low_i16x8_u
          i32.const 13
          i32x4.shl
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 9
          v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
          i16x8.lt_u
          local.tee 4
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          f32x4.add
          v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
          f32x4.mul
          local.tee 13
          f32x4.abs
          v128.const i32x4 0x47800000 0x47800000 0x47800000 0x47800000
          i32x4.min_u
          local.tee 14
          v128.const i32x4 0x46000000 0x46000000 0x46000000 0x46000000
          f32x4.mul
          v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
          f32x4.pmax
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.and
          local.tee 15
          i32.const 13
          i32x4.shr_u
          local.get 14
          local.get 15
          f32x4.add
          i32x4.add
          v128.const i32x4 0x00000800 0x00000800 0x00000800 0x00000800
          i32x4.add
          local.get 13
          i32.const 16
          i32x4.shr_u
          v128.const i32x4 0x00008000 0x00008000 0x00008000 0x00008000
          v128.and
          v128.or
          v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
          v128.and
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 10
          i32x4.extend_high_i16x8_s
          v128.bitselect
          local.get 6
          v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_s
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 5
          i16x8.extract_lane_u 4
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 5
          i16x8.extract_lane_u 5
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 1
          local.get 5
          i16x8.extract_lane_u 6
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 2
          local.get 5
          i16x8.extract_lane_u 7
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 3
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 8
          i32x4.extend_high_i16x8_u
          i32.const 13
          i32x4.shl
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 11
          i32x4.extend_high_i16x8_s
          v128.bitselect
          v128.or
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 12
          i32x4.extend_high_i16x8_s
          v128.bitselect
          local.get 6
          v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
          i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_s
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 7
          i16x8.extract_lane_u 4
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 7
          i16x8.extract_lane_u 5
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 1
          local.get 7
          i16x8.extract_lane_u 6
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 2
          local.get 6
          i16x8.extract_lane_u 7
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 3
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 9
          i32x4.extend_high_i16x8_u
          i32.const 13
          i32x4.shl
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 4
          i32x4.extend_high_i16x8_s
          v128.bitselect
          v128.or
          f32x4.add
          v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
          f32x4.mul
          local.tee 4
          f32x4.abs
          v128.const i32x4 0x47800000 0x47800000 0x47800000 0x47800000
          i32x4.min_u
          local.tee 5
          v128.const i32x4 0x46000000 0x46000000 0x46000000 0x46000000
          f32x4.mul
          v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
          f32x4.pmax
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.and
          local.tee 6
          i32.const 13
          i32x4.shr_u
          local.get 5
          local.get 6
          f32x4.add
          i32x4.add
          v128.const i32x4 0x00000800 0x00000800 0x00000800 0x00000800
          i32x4.add
          local.get 4
          i32.const 16
          i32x4.shr_u
          v128.const i32x4 0x00008000 0x00008000 0x00008000 0x00008000
          v128.and
          v128.or
          v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
          v128.and
          i16x8.narrow_i32x4_u
          v128.store align=2
          local.get 16
          i32.const 8
          i32.add
          local.tee 16
          local.get 17
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 3
        local.get 17
        i32.eq
        br_if 1 (;@1;)
      end
      loop  ;; label = @2
        local.get 0
        local.get 17
        i32.const 1
        i32.shl
        i32.add
        f32.const 0x1p-1 (;=0.5;)
        i32.const 1199570944
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        local.get 2
        v128.load32_zero align=2
        local.tee 4
        v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
        v128.and
        local.tee 5
        v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
        i16x8.gt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        local.get 4
        i32x4.extend_low_i16x8_s
        v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
        v128.and
        v128.or
        local.get 4
        i16x8.extract_lane_u 0
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.splat
        local.get 4
        i16x8.extract_lane_u 1
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.replace_lane 1
        v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
        f32x4.mul
        local.get 5
        i32x4.extend_low_i16x8_u
        i32.const 13
        i32x4.shl
        v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
        i32x4.add
        local.get 5
        v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
        i16x8.lt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        v128.or
        local.tee 4
        f32x4.extract_lane 0
        local.get 4
        f32x4.extract_lane 1
        f32.add
        f32.const 0x1p-1 (;=0.5;)
        f32.mul
        i32.reinterpret_f32
        local.tee 1
        i32.const 2147483647
        i32.and
        local.tee 16
        local.get 16
        i32.const 1199570944
        i32.ge_u
        select
        f32.reinterpret_i32
        local.tee 19
        f32.const 0x1p+13 (;=8192;)
        f32.mul
        local.tee 20
        local.get 20
        f32.const 0x1p-1 (;=0.5;)
        f32.lt
        select
        i32.reinterpret_f32
        i32.const 2139095040
        i32.and
        local.tee 16
        i32.const 13
        i32.shr_u
        local.get 19
        local.get 16
        f32.reinterpret_i32
        f32.add
        i32.reinterpret_f32
        i32.add
        i32.const 2048
        i32.add
        local.get 1
        i32.const 16
        i32.shr_u
        i32.const 32768
        i32.and
        i32.or
        i32.store16
        local.get 2
        i32.const 4
        i32.add
        local.set 2
        local.get 17
        i32.const 1
        i32.add
        local.tee 17
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8814
  ;; Public source: icu::ComposeNormalizer2::getQuickCheck(int) const | third_party/externals/icu/source/common/normalizer2.cpp | match: close
  ;; Initial table slot: 3991
  (func $fn_8814 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.load offset=4
    local.set 2
    i32.const 1
    local.set 0
    local.get 1
    i32.const -1024
    i32.and
    i32.const 55296
    i32.ne
    if  ;; label = @1
      local.get 2
      i32.load offset=32
      local.tee 0
      i32.load offset=4
      block (result i32)  ;; label = @2
        local.get 1
        i32.const 65535
        i32.le_u
        if  ;; label = @3
          local.get 0
          i32.load
          local.get 1
          i32.const 5
          i32.shr_u
          i32.const 134217726
          i32.and
          i32.add
          i32.load16_u
          local.get 1
          i32.const 63
          i32.and
          i32.add
          br 1 (;@2;)
        end
        local.get 1
        i32.const 1114111
        i32.le_u
        if  ;; label = @3
          local.get 0
          i32.load offset=16
          local.get 1
          i32.le_s
          if  ;; label = @4
            local.get 0
            i32.load offset=12
            i32.const 2
            i32.sub
            br 2 (;@2;)
          end
          local.get 0
          local.get 1
          call $fn_359
          br 1 (;@2;)
        end
        local.get 0
        i32.load offset=12
        i32.const 1
        i32.sub
      end
      i32.const 1
      i32.shl
      i32.add
      i32.load16_u
      local.set 0
    end
    i32.const 1
    i32.const 1
    i32.const 2
    i32.const 0
    local.get 2
    i32.load16_u offset=26
    local.get 0
    i32.le_u
    select
    local.get 0
    local.get 2
    i32.load16_u offset=14
    i32.lt_u
    select
    local.get 0
    i32.const 65025
    i32.gt_u
    select)
  ;; Function 8815
  ;; Public source: icu::ComposeNormalizer2::spanQuickCheckYes(char16_t const*, char16_t const*, UErrorCode&) const | third_party/externals/icu/source/common/normalizer2.cpp | match: exact
  ;; Initial table slot: 3990
  (func $fn_8815 (type 8) (param i32 i32 i32 i32) (result i32)
    local.get 0
    i32.load offset=4
    local.get 1
    local.get 2
    local.get 0
    i32.load8_s offset=8
    i32.const 0
    call $fn_4946)
  ;; Function 8816
  ;; Initial table slot: 3989
  (func $fn_8816 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=4
    local.set 8
    local.get 1
    local.set 12
    local.get 2
    local.set 11
    local.get 0
    i32.load8_s offset=8
    local.set 14
    global.get 0
    i32.const 80
    i32.sub
    local.tee 15
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 5
        i32.load offset=8
        local.get 5
        i32.load offset=16
        i32.eq
        if  ;; label = @3
          local.get 1
          local.set 0
          br 1 (;@2;)
        end
        block (result i32)  ;; label = @3
          block  ;; label = @4
            local.get 11
            local.get 12
            local.tee 0
            i32.eq
            br_if 0 (;@4;)
            loop  ;; label = @5
              local.get 0
              i32.const 2
              i32.add
              local.set 1
              block  ;; label = @6
                local.get 0
                i32.load16_u
                local.tee 7
                i32.const 63488
                i32.and
                i32.const 55296
                i32.ne
                if  ;; label = @7
                  local.get 8
                  i32.load offset=32
                  local.tee 2
                  i32.load
                  local.get 7
                  i32.const 5
                  i32.shr_u
                  i32.const 2046
                  i32.and
                  i32.add
                  i32.load16_u
                  local.get 7
                  i32.const 63
                  i32.and
                  i32.add
                  local.set 9
                  br 1 (;@6;)
                end
                block  ;; label = @7
                  local.get 7
                  i32.const 1024
                  i32.and
                  i32.eqz
                  local.get 1
                  local.get 11
                  i32.ne
                  i32.and
                  i32.eqz
                  if  ;; label = @8
                    local.get 8
                    i32.load offset=32
                    local.set 2
                    br 1 (;@7;)
                  end
                  local.get 8
                  i32.load offset=32
                  local.set 2
                  local.get 1
                  i32.load16_u
                  local.tee 9
                  i32.const 64512
                  i32.and
                  i32.const 56320
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 0
                  i32.const 4
                  i32.add
                  local.set 1
                  local.get 7
                  i32.const 10
                  i32.shl
                  local.get 9
                  i32.add
                  i32.const 56613888
                  i32.sub
                  local.tee 7
                  local.get 2
                  i32.load offset=16
                  i32.ge_s
                  if  ;; label = @8
                    local.get 2
                    i32.load offset=12
                    i32.const 2
                    i32.sub
                    local.set 9
                    br 2 (;@6;)
                  end
                  local.get 2
                  local.get 7
                  call $fn_359
                  local.set 9
                  local.get 8
                  i32.load offset=32
                  local.set 2
                  br 1 (;@6;)
                end
                local.get 2
                i32.load offset=12
                i32.const 1
                i32.sub
                local.set 9
              end
              local.get 7
              local.get 8
              i32.load16_u offset=6
              i32.lt_u
              br_if 1 (;@4;)
              local.get 2
              i32.load offset=4
              local.get 9
              i32.const 1
              i32.shl
              i32.add
              i32.load16_u
              local.tee 2
              local.get 8
              i32.load16_u offset=18
              i32.lt_u
              br_if 1 (;@4;)
              local.get 2
              local.get 8
              i32.load16_u offset=22
              i32.ge_u
              if  ;; label = @6
                local.get 2
                local.get 8
                i32.load16_u offset=26
                i32.lt_u
                br_if 2 (;@4;)
              end
              local.get 2
              i32.const 1
              i32.and
              if  ;; label = @6
                local.get 1
                local.get 14
                i32.eqz
                br_if 3 (;@3;)
                drop
                local.get 1
                local.get 2
                i32.const 1
                i32.eq
                br_if 3 (;@3;)
                drop
                local.get 1
                local.get 8
                i32.load offset=36
                local.get 2
                i32.const 65534
                i32.and
                i32.add
                i32.load16_u
                i32.const 512
                i32.lt_u
                br_if 3 (;@3;)
                drop
                local.get 1
                local.tee 0
                local.get 11
                i32.ne
                br_if 1 (;@5;)
                br 2 (;@4;)
              end
              local.get 1
              local.tee 0
              local.get 11
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 0
        end
        local.tee 0
        local.get 12
        i32.eq
        if  ;; label = @3
          local.get 12
          local.set 0
          br 1 (;@2;)
        end
        local.get 15
        i32.const 16
        i32.add
        block (result i32)  ;; label = @3
          local.get 5
          i32.load offset=8
          local.set 16
          local.get 5
          i32.load offset=16
          local.set 2
          loop  ;; label = @4
            block  ;; label = @5
              local.get 2
              local.get 16
              i32.eq
              br_if 0 (;@5;)
              block  ;; label = @6
                local.get 2
                i32.const 2
                i32.sub
                local.tee 1
                i32.load16_u
                local.tee 10
                i32.const 63488
                i32.and
                i32.const 55296
                i32.ne
                if  ;; label = @7
                  local.get 8
                  i32.load offset=32
                  local.tee 9
                  i32.load
                  local.get 10
                  i32.const 5
                  i32.shr_u
                  i32.const 2046
                  i32.and
                  i32.add
                  i32.load16_u
                  local.get 10
                  i32.const 63
                  i32.and
                  i32.add
                  local.set 13
                  br 1 (;@6;)
                end
                block  ;; label = @7
                  local.get 1
                  local.get 16
                  i32.ne
                  i32.const 0
                  local.get 10
                  i32.const 1024
                  i32.and
                  select
                  i32.eqz
                  if  ;; label = @8
                    local.get 8
                    i32.load offset=32
                    local.set 9
                    br 1 (;@7;)
                  end
                  local.get 8
                  i32.load offset=32
                  local.set 9
                  local.get 2
                  i32.const 4
                  i32.sub
                  local.tee 7
                  i32.load16_u
                  local.tee 13
                  i32.const 64512
                  i32.and
                  i32.const 55296
                  i32.ne
                  br_if 0 (;@7;)
                  block  ;; label = @8
                    local.get 10
                    local.get 13
                    i32.const 10
                    i32.shl
                    i32.add
                    i32.const 56613888
                    i32.sub
                    local.tee 10
                    local.get 9
                    i32.load offset=16
                    i32.ge_s
                    if  ;; label = @9
                      local.get 9
                      i32.load offset=12
                      i32.const 2
                      i32.sub
                      local.set 13
                      br 1 (;@8;)
                    end
                    local.get 9
                    local.get 10
                    call $fn_359
                    local.set 13
                    local.get 8
                    i32.load offset=32
                    local.set 9
                  end
                  local.get 7
                  local.set 1
                  br 1 (;@6;)
                end
                local.get 9
                i32.load offset=12
                i32.const 1
                i32.sub
                local.set 13
              end
              block  ;; label = @6
                local.get 9
                i32.load offset=4
                local.get 13
                i32.const 1
                i32.shl
                i32.add
                i32.load16_u
                local.tee 7
                i32.const 1
                i32.and
                i32.eqz
                br_if 0 (;@6;)
                local.get 14
                i32.eqz
                br_if 1 (;@5;)
                local.get 7
                i32.const 1
                i32.eq
                br_if 1 (;@5;)
                block  ;; label = @7
                  local.get 8
                  i32.load16_u offset=22
                  local.get 7
                  i32.gt_u
                  br_if 0 (;@7;)
                  local.get 7
                  local.get 8
                  i32.load16_u offset=26
                  i32.ge_u
                  br_if 0 (;@7;)
                  local.get 7
                  i32.const 6
                  i32.and
                  i32.const 3
                  i32.ge_u
                  br_if 1 (;@6;)
                  br 2 (;@5;)
                end
                local.get 8
                i32.load offset=36
                local.get 7
                i32.const 65534
                i32.and
                i32.add
                i32.load16_u
                i32.const 512
                i32.lt_u
                br_if 1 (;@5;)
              end
              local.get 1
              local.get 8
              i32.load16_u offset=6
              local.get 10
              i32.gt_u
              br_if 2 (;@3;)
              drop
              local.get 1
              local.get 8
              i32.load16_u offset=18
              local.get 7
              i32.gt_u
              br_if 2 (;@3;)
              drop
              local.get 1
              local.set 2
              local.get 8
              i32.load16_u offset=22
              local.get 7
              i32.gt_u
              br_if 1 (;@4;)
              local.get 7
              local.get 8
              i32.load16_u offset=26
              i32.ge_u
              br_if 1 (;@4;)
            end
          end
          local.get 2
        end
        local.tee 1
        local.get 5
        i32.load offset=16
        local.get 1
        i32.sub
        local.tee 9
        i32.const 1
        i32.shr_s
        local.tee 7
        call $fn_3263
        local.set 1
        block  ;; label = @3
          local.get 9
          local.get 5
          i32.load offset=16
          local.tee 10
          local.get 5
          i32.load offset=8
          local.tee 2
          i32.sub
          i32.lt_s
          if  ;; label = @4
            local.get 5
            local.get 10
            local.get 7
            i32.const 1
            i32.shl
            i32.sub
            local.tee 2
            i32.store offset=16
            local.get 5
            local.get 5
            i32.load offset=20
            local.get 7
            i32.add
            i32.store offset=20
            br 1 (;@3;)
          end
          local.get 5
          local.get 2
          i32.store offset=16
          local.get 5
          i32.const 29
          local.get 5
          i32.load offset=4
          local.tee 7
          i32.load offset=12
          local.get 7
          i32.load16_u offset=4
          i32.const 2
          i32.and
          select
          i32.store offset=20
        end
        local.get 5
        local.get 2
        i32.store offset=12
        local.get 5
        i32.const 0
        i32.store8 offset=24
        local.get 4
        local.get 1
        call $fn_904
        local.get 1
        local.get 12
        i32.const 0
        local.get 0
        local.get 12
        i32.sub
        i32.const 1
        i32.shr_s
        call $fn_372
        drop
        local.get 15
        local.get 12
        i32.store offset=12
        local.get 1
        i32.load16_u offset=4
        local.tee 4
        i32.extend16_s
        local.set 2
        local.get 8
        block (result i32)  ;; label = @3
          i32.const 0
          local.get 4
          i32.const 17
          i32.and
          br_if 0 (;@3;)
          drop
          local.get 1
          i32.const 6
          i32.add
          local.get 2
          i32.const 2
          i32.and
          br_if 0 (;@3;)
          drop
          local.get 1
          i32.load offset=16
        end
        local.tee 4
        local.get 4
        local.get 1
        i32.load offset=8
        local.get 2
        i32.const 5
        i32.shr_s
        local.get 2
        i32.const 0
        i32.lt_s
        select
        i32.const 1
        i32.shl
        i32.add
        local.get 14
        i32.const 1
        local.get 5
        local.get 6
        call $fn_1983
        drop
        local.get 6
        i32.load
        local.get 1
        call $fn_268
        drop
        i32.const 0
        i32.gt_s
        br_if 1 (;@1;)
      end
      local.get 3
      if  ;; label = @2
        local.get 8
        local.get 0
        local.get 11
        local.get 14
        i32.const 1
        local.get 5
        local.get 6
        call $fn_1983
        drop
        br 1 (;@1;)
      end
      local.get 5
      local.get 0
      local.get 11
      if (result i32)  ;; label = @2
        local.get 11
      else
        local.get 0
        i32.const 0
        call $fn_1108
      end
      local.get 6
      call $fn_682
      drop
    end
    local.get 15
    i32.const 80
    i32.add
    global.set 0)
  ;; Function 8817
  ;; Public source: icu::ComposeNormalizer2::normalize(char16_t const*, char16_t const*, icu::ReorderingBuffer&, UErrorCode&) const | third_party/externals/icu/source/common/normalizer2.cpp | match: exact
  ;; Initial table slot: 3988
  (func $fn_8817 (type 9) (param i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=4
    local.get 1
    local.get 2
    local.get 0
    i32.load8_s offset=8
    i32.const 1
    local.get 3
    local.get 4
    call $fn_1983
    drop)
  ;; Function 8818
  ;; Public source: icu::ComposeNormalizer2::isInert(int) const | third_party/externals/icu/source/common/normalizer2.cpp | match: close
  ;; Initial table slot: 3987
  (func $fn_8818 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    i32.load8_u offset=8
    local.set 4
    local.get 0
    i32.load offset=4
    local.set 2
    i32.const 1
    local.set 0
    local.get 1
    i32.const -1024
    i32.and
    i32.const 55296
    i32.ne
    if  ;; label = @1
      local.get 2
      i32.load offset=32
      local.tee 0
      i32.load offset=4
      block (result i32)  ;; label = @2
        local.get 1
        i32.const 65535
        i32.le_u
        if  ;; label = @3
          local.get 0
          i32.load
          local.get 1
          i32.const 5
          i32.shr_u
          i32.const 134217726
          i32.and
          i32.add
          i32.load16_u
          local.get 1
          i32.const 63
          i32.and
          i32.add
          br 1 (;@2;)
        end
        local.get 1
        i32.const 1114111
        i32.le_u
        if  ;; label = @3
          local.get 0
          i32.load offset=16
          local.get 1
          i32.le_s
          if  ;; label = @4
            local.get 0
            i32.load offset=12
            i32.const 2
            i32.sub
            br 2 (;@2;)
          end
          local.get 0
          local.get 1
          call $fn_359
          br 1 (;@2;)
        end
        local.get 0
        i32.load offset=12
        i32.const 1
        i32.sub
      end
      i32.const 1
      i32.shl
      i32.add
      i32.load16_u
      local.set 0
    end
    i32.const 0
    local.set 1
    block  ;; label = @1
      local.get 0
      i32.const 65535
      i32.and
      local.tee 3
      local.get 2
      i32.load16_u offset=14
      i32.ge_u
      br_if 0 (;@1;)
      local.get 0
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1
      local.set 1
      local.get 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.const 1
      i32.eq
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=36
      local.get 0
      i32.const 65534
      i32.and
      i32.add
      i32.load16_u
      i32.const 512
      i32.lt_u
      local.set 1
    end
    local.get 1)
  ;; Function 8819
  ;; Public source: icu::ComposeNormalizer2::hasBoundaryAfter(int) const | third_party/externals/icu/source/common/normalizer2.cpp | match: close
  ;; Initial table slot: 3986
  (func $fn_8819 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32)
    local.get 1
    i32.const -1024
    i32.and
    i32.const 55296
    i32.eq
    if  ;; label = @1
      i32.const 1
      return
    end
    local.get 0
    i32.load8_u offset=8
    local.set 3
    local.get 0
    i32.load offset=4
    local.tee 2
    i32.load offset=32
    local.tee 0
    i32.load offset=4
    block (result i32)  ;; label = @1
      local.get 1
      i32.const 65535
      i32.le_u
      if  ;; label = @2
        local.get 0
        i32.load
        local.get 1
        i32.const 5
        i32.shr_u
        i32.const 134217726
        i32.and
        i32.add
        i32.load16_u
        local.get 1
        i32.const 63
        i32.and
        i32.add
        br 1 (;@1;)
      end
      local.get 1
      i32.const 1114111
      i32.le_u
      if  ;; label = @2
        local.get 0
        i32.load offset=16
        local.get 1
        i32.le_s
        if  ;; label = @3
          local.get 0
          i32.load offset=12
          i32.const 2
          i32.sub
          br 2 (;@1;)
        end
        local.get 0
        local.get 1
        call $fn_359
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=12
      i32.const 1
      i32.sub
    end
    i32.const 1
    local.set 0
    i32.const 1
    i32.shl
    i32.add
    i32.load16_u
    local.tee 1
    i32.const 1
    i32.and
    i32.eqz
    if  ;; label = @1
      i32.const 0
      return
    end
    block  ;; label = @1
      local.get 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const 1
      i32.eq
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 2
        i32.load16_u offset=22
        local.get 1
        i32.gt_u
        br_if 0 (;@2;)
        local.get 1
        local.get 2
        i32.load16_u offset=26
        i32.ge_u
        br_if 0 (;@2;)
        local.get 1
        i32.const 6
        i32.and
        i32.const 3
        i32.lt_u
        return
      end
      local.get 2
      i32.load offset=36
      local.get 1
      i32.const 65534
      i32.and
      i32.add
      i32.load16_u
      i32.const 512
      i32.lt_u
      local.set 0
    end
    local.get 0)
  ;; Function 8820
  ;; Public source: icu::ComposeNormalizer2::hasBoundaryBefore(int) const | third_party/externals/icu/source/common/normalizer2.cpp | match: close
  ;; Initial table slot: 3985
  (func $fn_8820 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32)
    i32.const 1
    local.set 3
    block  ;; label = @1
      local.get 1
      local.get 0
      i32.load offset=4
      local.tee 2
      i32.load16_u offset=6
      i32.lt_s
      br_if 0 (;@1;)
      i32.const 1
      local.set 0
      local.get 1
      i32.const -1024
      i32.and
      i32.const 55296
      i32.ne
      if  ;; label = @2
        local.get 2
        i32.load offset=32
        local.tee 0
        i32.load offset=4
        block (result i32)  ;; label = @3
          local.get 1
          i32.const 65535
          i32.le_u
          if  ;; label = @4
            local.get 0
            i32.load
            local.get 1
            i32.const 5
            i32.shr_u
            i32.const 134217726
            i32.and
            i32.add
            i32.load16_u
            local.get 1
            i32.const 63
            i32.and
            i32.add
            br 1 (;@3;)
          end
          local.get 1
          i32.const 1114111
          i32.le_u
          if  ;; label = @4
            local.get 0
            i32.load offset=16
            local.get 1
            i32.le_s
            if  ;; label = @5
              local.get 0
              i32.load offset=12
              i32.const 2
              i32.sub
              br 2 (;@3;)
            end
            local.get 0
            local.get 1
            call $fn_359
            br 1 (;@3;)
          end
          local.get 0
          i32.load offset=12
          i32.const 1
          i32.sub
        end
        i32.const 1
        i32.shl
        i32.add
        i32.load16_u
        local.set 0
      end
      local.get 2
      i32.load16_u offset=18
      local.get 0
      i32.gt_u
      br_if 0 (;@1;)
      local.get 0
      local.get 2
      i32.load16_u offset=26
      i32.lt_u
      local.get 2
      i32.load16_u offset=22
      local.get 0
      i32.le_u
      i32.and
      local.set 3
    end
    local.get 3)
  ;; Function 8821
  ;; Public source: icu::ComposeNormalizer2::quickCheck(icu::UnicodeString const&, UErrorCode&) const | third_party/externals/icu/source/common/normalizer2.cpp | match: exact
  ;; Initial table slot: 3984
  (func $fn_8821 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    i32.const 2
    local.set 5
    block  ;; label = @1
      local.get 2
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 1
        i32.load16_u offset=4
        local.tee 3
        i32.const 17
        i32.and
        i32.eqz
        if  ;; label = @3
          local.get 3
          i32.extend16_s
          local.tee 6
          i32.const 2
          i32.and
          if  ;; label = @4
            local.get 1
            i32.const 6
            i32.add
            local.set 3
            br 2 (;@2;)
          end
          local.get 1
          i32.load offset=16
          local.tee 3
          br_if 1 (;@2;)
        end
        local.get 2
        i32.const 1
        i32.store
        br 1 (;@1;)
      end
      local.get 4
      i32.const 1
      i32.store offset=12
      local.get 0
      i32.load offset=4
      local.get 3
      local.get 3
      local.get 1
      i32.load offset=8
      local.get 6
      i32.const 5
      i32.shr_s
      local.get 6
      i32.const 0
      i32.lt_s
      select
      i32.const 1
      i32.shl
      i32.add
      local.get 0
      i32.load8_s offset=8
      local.get 4
      i32.const 12
      i32.add
      call $fn_4946
      drop
      local.get 4
      i32.load offset=12
      local.set 5
    end
    local.get 4
    i32.const 16
    i32.add
    global.set 0
    local.get 5)
  ;; Function 8822
  ;; Public source: icu::ComposeNormalizer2::isNormalizedUTF8(icu::StringPiece, UErrorCode&) const | third_party/externals/icu/source/common/normalizer2.cpp | match: exact
  ;; Initial table slot: 3983
  (func $fn_8822 (type 5) (param i32 i32 i32) (result i32)
    (local i32)
    local.get 2
    i32.load
    i32.const 0
    i32.le_s
    if (result i32)  ;; label = @1
      local.get 0
      i32.load offset=4
      i32.const 0
      local.get 0
      i32.load8_s offset=8
      local.get 1
      i32.load
      local.tee 0
      local.get 0
      local.get 1
      i32.load offset=4
      i32.add
      i32.const 0
      i32.const 0
      local.get 2
      call $fn_4945
    else
      i32.const 0
    end)
  ;; Function 8823
  ;; Public source: icu::ComposeNormalizer2::isNormalized(icu::UnicodeString const&, UErrorCode&) const | third_party/externals/icu/source/common/normalizer2.cpp | match: exact
  ;; Initial table slot: 3982
  (func $fn_8823 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 112
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 2
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 1
        i32.load16_u offset=4
        local.tee 4
        i32.const 17
        i32.and
        i32.eqz
        if  ;; label = @3
          local.get 4
          i32.const 2
          i32.and
          if  ;; label = @4
            local.get 1
            i32.const 6
            i32.add
            local.set 4
            br 2 (;@2;)
          end
          local.get 1
          i32.load offset=16
          local.tee 4
          br_if 1 (;@2;)
        end
        local.get 2
        i32.const 1
        i32.store
        br 1 (;@1;)
      end
      local.get 3
      i32.const 2
      i32.store16 offset=52
      local.get 3
      i32.const 943520
      i32.store offset=48
      local.get 0
      i32.load offset=4
      local.set 6
      local.get 3
      i32.const 0
      i32.store8 offset=36
      local.get 3
      local.get 6
      i32.store offset=12
      local.get 3
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=20 align=4
      local.get 3
      local.get 3
      i32.const 48
      i32.add
      i32.store offset=16
      local.get 3
      i32.const 12
      i32.add
      local.tee 6
      i32.const 5
      local.get 2
      call $fn_2420
      if  ;; label = @2
        local.get 0
        i32.load offset=4
        local.get 4
        local.get 4
        local.get 1
        i32.load offset=8
        local.get 1
        i32.load16_s offset=4
        local.tee 1
        i32.const 5
        i32.shr_s
        local.get 1
        i32.const 0
        i32.lt_s
        select
        i32.const 1
        i32.shl
        i32.add
        local.get 0
        i32.load8_s offset=8
        i32.const 0
        local.get 6
        local.get 2
        call $fn_1983
        local.set 5
      end
      local.get 3
      i32.load offset=20
      local.tee 0
      if  ;; label = @2
        local.get 3
        i32.load offset=16
        local.get 3
        i32.load offset=28
        local.get 0
        i32.sub
        i32.const 1
        i32.shr_s
        call $fn_820
      end
      local.get 3
      i32.const 48
      i32.add
      call $fn_268
      drop
    end
    local.get 3
    i32.const 112
    i32.add
    global.set 0
    local.get 5)
  ;; Function 8824
  ;; Initial table slot: 156
  (func $fn_8824 (type 6) (param i32 i32 i32 i32)
    (local v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 i32 i32 i32 i32 i32 i32 f32 f32)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      local.get 2
      i32.add
      local.set 25
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.const 8
          i32.lt_u
          br_if 0 (;@3;)
          local.get 0
          local.get 2
          local.get 1
          local.get 3
          i32.const 2
          i32.shl
          i32.add
          local.tee 2
          i32.add
          i32.lt_u
          local.get 25
          local.get 0
          local.get 3
          i32.const 1
          i32.shl
          i32.add
          local.tee 26
          i32.lt_u
          i32.and
          br_if 0 (;@3;)
          local.get 0
          local.get 2
          i32.lt_u
          local.get 1
          local.get 26
          i32.lt_u
          i32.and
          br_if 0 (;@3;)
          local.get 25
          local.get 3
          i32.const 2147483640
          i32.and
          local.tee 27
          i32.const 2
          i32.shl
          local.tee 2
          i32.add
          local.set 26
          local.get 1
          local.get 2
          i32.add
          local.set 2
          loop  ;; label = @4
            local.get 0
            local.get 28
            i32.const 1
            i32.shl
            i32.add
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 1
            local.get 28
            i32.const 2
            i32.shl
            local.tee 29
            i32.add
            local.tee 30
            v128.load align=2
            local.tee 4
            local.get 30
            v128.load offset=16 align=2
            local.tee 8
            i8x16.shuffle 0 1 4 5 8 9 12 13 16 17 20 21 24 25 28 29
            local.tee 6
            v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
            v128.and
            local.tee 11
            v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
            i16x8.gt_u
            local.tee 15
            i32x4.extend_low_i16x8_s
            v128.bitselect
            local.get 6
            i32x4.extend_low_i16x8_s
            v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
            v128.and
            v128.or
            local.get 4
            i16x8.extract_lane_u 0
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.splat
            local.get 4
            i16x8.extract_lane_u 2
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 1
            local.get 4
            i16x8.extract_lane_u 4
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 2
            local.get 4
            i16x8.extract_lane_u 6
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 3
            v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
            f32x4.mul
            local.get 11
            i32x4.extend_low_i16x8_u
            i32.const 13
            i32x4.shl
            v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
            i32x4.add
            local.get 11
            v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
            i16x8.lt_u
            local.tee 16
            i32x4.extend_low_i16x8_s
            v128.bitselect
            v128.or
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 25
            local.get 29
            i32.add
            local.tee 29
            v128.load align=2
            local.tee 5
            local.get 29
            v128.load offset=16 align=2
            local.tee 9
            i8x16.shuffle 0 1 4 5 8 9 12 13 16 17 20 21 24 25 28 29
            local.tee 7
            v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
            v128.and
            local.tee 12
            v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
            i16x8.gt_u
            local.tee 17
            i32x4.extend_low_i16x8_s
            v128.bitselect
            local.get 7
            i32x4.extend_low_i16x8_s
            v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
            v128.and
            v128.or
            local.get 5
            i16x8.extract_lane_u 0
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.splat
            local.get 5
            i16x8.extract_lane_u 2
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 1
            local.get 5
            i16x8.extract_lane_u 4
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 2
            local.get 5
            i16x8.extract_lane_u 6
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 3
            v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
            f32x4.mul
            local.get 12
            i32x4.extend_low_i16x8_u
            i32.const 13
            i32x4.shl
            v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
            i32x4.add
            local.get 12
            v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
            i16x8.lt_u
            local.tee 18
            i32x4.extend_low_i16x8_s
            v128.bitselect
            v128.or
            f32x4.add
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 4
            local.get 8
            i8x16.shuffle 2 3 6 7 10 11 14 15 18 19 22 23 26 27 30 31
            local.tee 10
            v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
            v128.and
            local.tee 13
            v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
            i16x8.gt_u
            local.tee 19
            i32x4.extend_low_i16x8_s
            v128.bitselect
            local.get 10
            i32x4.extend_low_i16x8_s
            v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
            v128.and
            v128.or
            local.get 4
            i16x8.extract_lane_u 1
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.splat
            local.get 4
            i16x8.extract_lane_u 3
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 1
            local.get 4
            i16x8.extract_lane_u 5
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 2
            local.get 4
            i16x8.extract_lane_u 7
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 3
            v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
            f32x4.mul
            local.get 13
            i32x4.extend_low_i16x8_u
            i32.const 13
            i32x4.shl
            v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
            i32x4.add
            local.get 13
            v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
            i16x8.lt_u
            local.tee 20
            i32x4.extend_low_i16x8_s
            v128.bitselect
            v128.or
            f32x4.add
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 5
            local.get 9
            i8x16.shuffle 2 3 6 7 10 11 14 15 18 19 22 23 26 27 30 31
            local.tee 4
            v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
            v128.and
            local.tee 14
            v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
            i16x8.gt_u
            local.tee 21
            i32x4.extend_low_i16x8_s
            v128.bitselect
            local.get 4
            i32x4.extend_low_i16x8_s
            v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
            v128.and
            v128.or
            local.get 5
            i16x8.extract_lane_u 1
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.splat
            local.get 5
            i16x8.extract_lane_u 3
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 1
            local.get 5
            i16x8.extract_lane_u 5
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 2
            local.get 5
            i16x8.extract_lane_u 7
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 3
            v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
            f32x4.mul
            local.get 14
            i32x4.extend_low_i16x8_u
            i32.const 13
            i32x4.shl
            v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
            i32x4.add
            local.get 14
            v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
            i16x8.lt_u
            local.tee 5
            i32x4.extend_low_i16x8_s
            v128.bitselect
            v128.or
            f32x4.add
            v128.const i32x4 0x3e800000 0x3e800000 0x3e800000 0x3e800000
            f32x4.mul
            local.tee 22
            f32x4.abs
            v128.const i32x4 0x47800000 0x47800000 0x47800000 0x47800000
            i32x4.min_u
            local.tee 23
            v128.const i32x4 0x46000000 0x46000000 0x46000000 0x46000000
            f32x4.mul
            v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
            f32x4.pmax
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.and
            local.tee 24
            i32.const 13
            i32x4.shr_u
            local.get 23
            local.get 24
            f32x4.add
            i32x4.add
            v128.const i32x4 0x00000800 0x00000800 0x00000800 0x00000800
            i32x4.add
            local.get 22
            i32.const 16
            i32x4.shr_u
            v128.const i32x4 0x00008000 0x00008000 0x00008000 0x00008000
            v128.and
            v128.or
            v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
            v128.and
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 15
            i32x4.extend_high_i16x8_s
            v128.bitselect
            local.get 8
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_s
            v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
            v128.and
            v128.or
            local.get 6
            i16x8.extract_lane_u 4
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.splat
            local.get 6
            i16x8.extract_lane_u 5
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 1
            local.get 6
            i16x8.extract_lane_u 6
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 2
            local.get 6
            i16x8.extract_lane_u 7
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 3
            v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
            f32x4.mul
            local.get 11
            i32x4.extend_high_i16x8_u
            i32.const 13
            i32x4.shl
            v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
            i32x4.add
            local.get 16
            i32x4.extend_high_i16x8_s
            v128.bitselect
            v128.or
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 17
            i32x4.extend_high_i16x8_s
            v128.bitselect
            local.get 9
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_s
            v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
            v128.and
            v128.or
            local.get 7
            i16x8.extract_lane_u 4
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.splat
            local.get 7
            i16x8.extract_lane_u 5
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 1
            local.get 7
            i16x8.extract_lane_u 6
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 2
            local.get 7
            i16x8.extract_lane_u 7
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 3
            v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
            f32x4.mul
            local.get 12
            i32x4.extend_high_i16x8_u
            i32.const 13
            i32x4.shl
            v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
            i32x4.add
            local.get 18
            i32x4.extend_high_i16x8_s
            v128.bitselect
            v128.or
            f32x4.add
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 19
            i32x4.extend_high_i16x8_s
            v128.bitselect
            local.get 8
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_s
            v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
            v128.and
            v128.or
            local.get 10
            i16x8.extract_lane_u 4
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.splat
            local.get 10
            i16x8.extract_lane_u 5
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 1
            local.get 10
            i16x8.extract_lane_u 6
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 2
            local.get 8
            i16x8.extract_lane_u 7
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 3
            v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
            f32x4.mul
            local.get 13
            i32x4.extend_high_i16x8_u
            i32.const 13
            i32x4.shl
            v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
            i32x4.add
            local.get 20
            i32x4.extend_high_i16x8_s
            v128.bitselect
            v128.or
            f32x4.add
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 21
            i32x4.extend_high_i16x8_s
            v128.bitselect
            local.get 9
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_s
            v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
            v128.and
            v128.or
            local.get 4
            i16x8.extract_lane_u 4
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.splat
            local.get 4
            i16x8.extract_lane_u 5
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 1
            local.get 4
            i16x8.extract_lane_u 6
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 2
            local.get 9
            i16x8.extract_lane_u 7
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 3
            v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
            f32x4.mul
            local.get 14
            i32x4.extend_high_i16x8_u
            i32.const 13
            i32x4.shl
            v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
            i32x4.add
            local.get 5
            i32x4.extend_high_i16x8_s
            v128.bitselect
            v128.or
            f32x4.add
            v128.const i32x4 0x3e800000 0x3e800000 0x3e800000 0x3e800000
            f32x4.mul
            local.tee 4
            f32x4.abs
            v128.const i32x4 0x47800000 0x47800000 0x47800000 0x47800000
            i32x4.min_u
            local.tee 5
            v128.const i32x4 0x46000000 0x46000000 0x46000000 0x46000000
            f32x4.mul
            v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
            f32x4.pmax
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.and
            local.tee 6
            i32.const 13
            i32x4.shr_u
            local.get 5
            local.get 6
            f32x4.add
            i32x4.add
            v128.const i32x4 0x00000800 0x00000800 0x00000800 0x00000800
            i32x4.add
            local.get 4
            i32.const 16
            i32x4.shr_u
            v128.const i32x4 0x00008000 0x00008000 0x00008000 0x00008000
            v128.and
            v128.or
            v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
            v128.and
            i16x8.narrow_i32x4_u
            v128.store align=2
            local.get 28
            i32.const 8
            i32.add
            local.tee 28
            local.get 27
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 3
          local.get 27
          i32.eq
          br_if 2 (;@1;)
          br 1 (;@2;)
        end
        local.get 1
        local.set 2
        local.get 25
        local.set 26
      end
      loop  ;; label = @2
        local.get 0
        local.get 27
        i32.const 1
        i32.shl
        i32.add
        f32.const 0x1p-1 (;=0.5;)
        i32.const 1199570944
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        local.get 2
        i32.load16_u
        local.tee 1
        i16x8.splat
        local.get 26
        i32.load16_u
        local.tee 25
        i16x8.replace_lane 1
        local.tee 5
        v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
        v128.and
        local.tee 4
        v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
        i16x8.gt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        local.get 5
        i32x4.extend_low_i16x8_s
        v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
        v128.and
        v128.or
        local.get 1
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.splat
        local.get 25
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.replace_lane 1
        v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
        f32x4.mul
        local.get 4
        i32x4.extend_low_i16x8_u
        i32.const 13
        i32x4.shl
        v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
        i32x4.add
        local.get 4
        v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
        i16x8.lt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        v128.or
        local.tee 4
        f32x4.extract_lane 0
        local.get 4
        f32x4.extract_lane 1
        f32.add
        i32.const 2139095040
        i32.const 0
        local.get 2
        i32.load16_s offset=2
        local.tee 25
        i32.const 32767
        i32.and
        local.tee 1
        i32.const 31743
        i32.gt_u
        select
        local.get 25
        i32.const -2147483648
        i32.and
        i32.or
        local.get 1
        f32.convert_i32_u
        f32.const 0x1p-24 (;=5.96046e-08;)
        f32.mul
        i32.reinterpret_f32
        local.get 1
        i32.const 13
        i32.shl
        i32.const 939524096
        i32.add
        local.get 1
        i32.const 1024
        i32.lt_u
        select
        i32.or
        f32.reinterpret_i32
        f32.add
        i32.const 2139095040
        i32.const 0
        local.get 26
        i32.load16_s offset=2
        local.tee 25
        i32.const 32767
        i32.and
        local.tee 1
        i32.const 31743
        i32.gt_u
        select
        local.get 25
        i32.const -2147483648
        i32.and
        i32.or
        local.get 1
        f32.convert_i32_u
        f32.const 0x1p-24 (;=5.96046e-08;)
        f32.mul
        i32.reinterpret_f32
        local.get 1
        i32.const 13
        i32.shl
        i32.const 939524096
        i32.add
        local.get 1
        i32.const 1024
        i32.lt_u
        select
        i32.or
        f32.reinterpret_i32
        f32.add
        f32.const 0x1p-2 (;=0.25;)
        f32.mul
        i32.reinterpret_f32
        local.tee 1
        i32.const 2147483647
        i32.and
        local.tee 25
        local.get 25
        i32.const 1199570944
        i32.ge_u
        select
        f32.reinterpret_i32
        local.tee 31
        f32.const 0x1p+13 (;=8192;)
        f32.mul
        local.tee 32
        local.get 32
        f32.const 0x1p-1 (;=0.5;)
        f32.lt
        select
        i32.reinterpret_f32
        i32.const 2139095040
        i32.and
        local.tee 25
        i32.const 13
        i32.shr_u
        local.get 31
        local.get 25
        f32.reinterpret_i32
        f32.add
        i32.reinterpret_f32
        i32.add
        i32.const 2048
        i32.add
        local.get 1
        i32.const 16
        i32.shr_u
        i32.const 32768
        i32.and
        i32.or
        i32.store16
        local.get 26
        i32.const 4
        i32.add
        local.set 26
        local.get 2
        i32.const 4
        i32.add
        local.set 2
        local.get 27
        i32.const 1
        i32.add
        local.tee 27
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8825
  ;; Public source: icu::ComposeNormalizer2::normalizeUTF8(unsigned int, icu::StringPiece, icu::ByteSink&, icu::Edits*, UErrorCode&) const | third_party/externals/icu/source/common/normalizer2.cpp | match: close
  ;; Initial table slot: 3981
  (func $fn_8825 (type 11) (param i32 i32 i32 i32 i32 i32)
    local.get 5
    i32.load
    i32.const 0
    i32.le_s
    if  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.const 8192
        i32.and
        br_if 0 (;@2;)
        local.get 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=8 align=4
      end
      local.get 0
      i32.load offset=4
      local.get 1
      local.get 0
      i32.load8_s offset=8
      local.get 2
      i32.load
      local.tee 0
      local.get 0
      local.get 2
      i32.load offset=4
      i32.add
      local.get 3
      local.get 4
      local.get 5
      call $fn_4945
      drop
      local.get 3
      local.get 3
      i32.load
      i32.load offset=16
      call_indirect (type 0)
    end)
  ;; Function 8826
  ;; Public source: icu::DecomposeNormalizer2::getQuickCheck(int) const | third_party/externals/icu/source/common/normalizer2.cpp | match: close
  ;; Initial table slot: 3979
  (func $fn_8826 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.load offset=4
    local.set 2
    i32.const 1
    local.set 0
    local.get 1
    i32.const -1024
    i32.and
    i32.const 55296
    i32.ne
    if  ;; label = @1
      local.get 2
      i32.load offset=32
      local.tee 0
      i32.load offset=4
      block (result i32)  ;; label = @2
        local.get 1
        i32.const 65535
        i32.le_u
        if  ;; label = @3
          local.get 0
          i32.load
          local.get 1
          i32.const 5
          i32.shr_u
          i32.const 134217726
          i32.and
          i32.add
          i32.load16_u
          local.get 1
          i32.const 63
          i32.and
          i32.add
          br 1 (;@2;)
        end
        local.get 1
        i32.const 1114111
        i32.le_u
        if  ;; label = @3
          local.get 0
          i32.load offset=16
          local.get 1
          i32.le_s
          if  ;; label = @4
            local.get 0
            i32.load offset=12
            i32.const 2
            i32.sub
            br 2 (;@2;)
          end
          local.get 0
          local.get 1
          call $fn_359
          br 1 (;@2;)
        end
        local.get 0
        i32.load offset=12
        i32.const 1
        i32.sub
      end
      i32.const 1
      i32.shl
      i32.add
      i32.load16_u
      local.set 0
    end
    local.get 2
    i32.load16_u offset=30
    local.get 0
    i32.le_u
    local.get 2
    i32.load16_u offset=10
    local.get 0
    i32.gt_u
    i32.or)
  ;; Function 8827
  ;; Public source: icu::DecomposeNormalizer2::spanQuickCheckYes(char16_t const*, char16_t const*, UErrorCode&) const | third_party/externals/icu/source/common/normalizer2.cpp | match: exact
  ;; Initial table slot: 3978
  (func $fn_8827 (type 8) (param i32 i32 i32 i32) (result i32)
    local.get 0
    i32.load offset=4
    local.get 1
    local.get 2
    i32.const 0
    local.get 3
    call $fn_3198)
  ;; Function 8828
  ;; Initial table slot: 3977
  (func $fn_8828 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=4
    local.set 8
    local.get 1
    local.set 10
    local.get 2
    local.set 9
    i32.const 0
    local.set 2
    global.get 0
    i32.const 16
    i32.sub
    local.tee 11
    global.set 0
    local.get 5
    i32.load offset=16
    local.set 1
    local.get 5
    i32.load offset=12
    local.set 0
    local.get 4
    i32.load8_u offset=4
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 4
      i32.const 2
      i32.store16 offset=4
    end
    local.get 4
    i32.const 0
    local.get 4
    i32.load offset=8
    local.get 4
    i32.load16_s offset=4
    local.tee 4
    i32.const 5
    i32.shr_s
    local.get 4
    i32.const 0
    i32.lt_s
    select
    local.get 0
    i32.const 0
    local.get 1
    local.get 0
    i32.sub
    i32.const 1
    i32.shr_s
    call $fn_854
    drop
    local.get 11
    local.get 0
    i32.store offset=12
    block  ;; label = @1
      block (result i32)  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 3
              i32.eqz
              if  ;; label = @6
                local.get 9
                local.get 10
                i32.eq
                br_if 3 (;@3;)
                local.get 10
                i32.const 2
                i32.add
                local.set 1
                block  ;; label = @7
                  local.get 10
                  i32.load16_u
                  local.tee 0
                  i32.const 63488
                  i32.and
                  i32.const 55296
                  i32.ne
                  if  ;; label = @8
                    local.get 8
                    i32.load offset=32
                    local.tee 7
                    i32.load
                    local.get 0
                    i32.const 5
                    i32.shr_u
                    i32.const 2046
                    i32.and
                    i32.add
                    i32.load16_u
                    local.get 0
                    i32.const 63
                    i32.and
                    i32.add
                    local.set 0
                    br 1 (;@7;)
                  end
                  block  ;; label = @8
                    local.get 0
                    i32.const 1024
                    i32.and
                    br_if 0 (;@8;)
                    local.get 1
                    local.get 9
                    i32.eq
                    br_if 0 (;@8;)
                    local.get 1
                    i32.load16_u
                    local.tee 3
                    i32.const 64512
                    i32.and
                    i32.const 56320
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 10
                    i32.const 4
                    i32.add
                    local.set 1
                    local.get 0
                    i32.const 10
                    i32.shl
                    local.get 3
                    i32.add
                    i32.const 56613888
                    i32.sub
                    local.tee 0
                    local.get 8
                    i32.load offset=32
                    local.tee 7
                    i32.load offset=16
                    i32.ge_s
                    if  ;; label = @9
                      local.get 7
                      i32.load offset=12
                      i32.const 2
                      i32.sub
                      local.set 0
                      br 2 (;@7;)
                    end
                    local.get 7
                    local.get 0
                    call $fn_359
                    local.set 0
                    local.get 8
                    i32.load offset=32
                    local.set 7
                    br 1 (;@7;)
                  end
                  local.get 8
                  i32.load offset=32
                  local.tee 7
                  i32.load offset=12
                  i32.const 1
                  i32.sub
                  local.set 0
                end
                block (result i32)  ;; label = @7
                  local.get 7
                  i32.load offset=4
                  local.get 0
                  i32.const 1
                  i32.shl
                  i32.add
                  i32.load16_u
                  local.tee 0
                  i32.const 64511
                  i32.le_u
                  if  ;; label = @8
                    local.get 0
                    local.get 8
                    i32.load16_u offset=14
                    i32.lt_u
                    br_if 5 (;@3;)
                    local.get 8
                    i32.load16_u offset=22
                    local.get 0
                    i32.le_u
                    br_if 5 (;@3;)
                    local.get 8
                    i32.load offset=36
                    local.get 0
                    i32.const 65534
                    i32.and
                    i32.add
                    local.tee 0
                    i32.load8_u
                    i32.const 128
                    i32.and
                    i32.eqz
                    br_if 5 (;@3;)
                    local.get 0
                    i32.const 2
                    i32.sub
                    i32.load8_u
                    br 1 (;@7;)
                  end
                  local.get 0
                  i32.const 1
                  i32.shr_u
                end
                local.set 3
                local.get 10
                local.set 0
                i32.const 0
                local.get 3
                i32.const 255
                i32.and
                i32.eqz
                br_if 4 (;@2;)
                drop
                local.get 1
                local.get 9
                i32.ne
                br_if 1 (;@5;)
                local.get 3
                local.set 2
                local.get 1
                local.set 0
                br 2 (;@4;)
              end
              local.get 8
              local.get 10
              local.get 9
              local.get 5
              local.get 6
              call $fn_3198
              drop
              br 4 (;@1;)
            end
            local.get 3
            local.set 2
            block  ;; label = @5
              loop  ;; label = @6
                local.get 1
                i32.const 2
                i32.add
                local.set 0
                block  ;; label = @7
                  local.get 1
                  i32.load16_u
                  local.tee 4
                  i32.const 63488
                  i32.and
                  i32.const 55296
                  i32.ne
                  if  ;; label = @8
                    local.get 7
                    i32.load
                    local.get 4
                    i32.const 5
                    i32.shr_u
                    i32.const 2046
                    i32.and
                    i32.add
                    i32.load16_u
                    local.get 4
                    i32.const 63
                    i32.and
                    i32.add
                    local.set 4
                    br 1 (;@7;)
                  end
                  block  ;; label = @8
                    local.get 4
                    i32.const 1024
                    i32.and
                    br_if 0 (;@8;)
                    local.get 0
                    local.get 9
                    i32.eq
                    br_if 0 (;@8;)
                    local.get 0
                    i32.load16_u
                    local.tee 12
                    i32.const 64512
                    i32.and
                    i32.const 56320
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 1
                    i32.const 4
                    i32.add
                    local.set 0
                    local.get 4
                    i32.const 10
                    i32.shl
                    local.get 12
                    i32.add
                    i32.const 56613888
                    i32.sub
                    local.tee 4
                    local.get 7
                    i32.load offset=16
                    i32.ge_s
                    if  ;; label = @9
                      local.get 7
                      i32.load offset=12
                      i32.const 2
                      i32.sub
                      local.set 4
                      br 2 (;@7;)
                    end
                    local.get 7
                    local.get 4
                    call $fn_359
                    local.set 4
                    local.get 8
                    i32.load offset=32
                    local.set 7
                    br 1 (;@7;)
                  end
                  local.get 7
                  i32.load offset=12
                  i32.const 1
                  i32.sub
                  local.set 4
                end
                block (result i32)  ;; label = @7
                  local.get 7
                  i32.load offset=4
                  local.get 4
                  i32.const 1
                  i32.shl
                  i32.add
                  i32.load16_u
                  local.tee 4
                  i32.const 64512
                  i32.ge_u
                  if  ;; label = @8
                    local.get 4
                    i32.const 1
                    i32.shr_u
                    br 1 (;@7;)
                  end
                  local.get 4
                  local.get 8
                  i32.load16_u offset=14
                  i32.lt_u
                  br_if 2 (;@5;)
                  local.get 8
                  i32.load16_u offset=22
                  local.get 4
                  i32.le_u
                  br_if 2 (;@5;)
                  local.get 8
                  i32.load offset=36
                  local.get 4
                  i32.const 65534
                  i32.and
                  i32.add
                  local.tee 4
                  i32.load8_u
                  i32.const 128
                  i32.and
                  i32.eqz
                  br_if 2 (;@5;)
                  local.get 4
                  i32.const 2
                  i32.sub
                  i32.load8_u
                end
                local.tee 4
                i32.const 255
                i32.and
                i32.eqz
                br_if 1 (;@5;)
                local.get 4
                local.set 2
                local.get 0
                local.tee 1
                local.get 9
                i32.ne
                br_if 0 (;@6;)
              end
              br 1 (;@4;)
            end
            local.get 1
            local.set 0
          end
          local.get 3
          br 1 (;@2;)
        end
        local.get 10
        local.set 0
        i32.const 0
      end
      local.set 1
      local.get 9
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 0
        call $fn_1108
        local.set 9
      end
      local.get 5
      local.get 10
      local.get 0
      local.get 10
      i32.sub
      i32.const 1
      i32.shr_s
      i32.const 0
      local.get 1
      i32.const 255
      i32.and
      local.get 2
      i32.const 255
      i32.and
      local.get 6
      call $fn_3200
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      local.get 0
      local.get 9
      local.get 6
      call $fn_682
      drop
    end
    local.get 11
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 8829
  ;; Public source: icu::DecomposeNormalizer2::normalize(char16_t const*, char16_t const*, icu::ReorderingBuffer&, UErrorCode&) const | third_party/externals/icu/source/common/normalizer2.cpp | match: exact
  ;; Initial table slot: 3976
  (func $fn_8829 (type 9) (param i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=4
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    call $fn_3198
    drop)
  ;; Function 8830
  ;; Public source: icu::DecomposeNormalizer2::isInert(int) const | third_party/externals/icu/source/common/normalizer2.cpp | match: close
  ;; Initial table slot: 3975
  (func $fn_8830 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    i32.load offset=4
    local.set 2
    i32.const 1
    local.set 3
    i32.const 1
    local.set 0
    block  ;; label = @1
      local.get 1
      i32.const -1024
      i32.and
      i32.const 55296
      i32.ne
      if (result i32)  ;; label = @2
        local.get 2
        i32.load offset=32
        local.tee 0
        i32.load offset=4
        block (result i32)  ;; label = @3
          local.get 1
          i32.const 65535
          i32.le_u
          if  ;; label = @4
            local.get 0
            i32.load
            local.get 1
            i32.const 5
            i32.shr_u
            i32.const 134217726
            i32.and
            i32.add
            i32.load16_u
            local.get 1
            i32.const 63
            i32.and
            i32.add
            br 1 (;@3;)
          end
          local.get 1
          i32.const 1114111
          i32.le_u
          if  ;; label = @4
            local.get 0
            i32.load offset=16
            local.get 1
            i32.le_s
            if  ;; label = @5
              local.get 0
              i32.load offset=12
              i32.const 2
              i32.sub
              br 2 (;@3;)
            end
            local.get 0
            local.get 1
            call $fn_359
            br 1 (;@3;)
          end
          local.get 0
          i32.load offset=12
          i32.const 1
          i32.sub
        end
        i32.const 1
        i32.shl
        i32.add
        i32.load16_u
      else
        i32.const 1
      end
      i32.const 65535
      i32.and
      local.tee 0
      local.tee 1
      i32.const 65024
      i32.eq
      br_if 0 (;@1;)
      local.get 1
      local.get 2
      i32.load16_u offset=10
      i32.lt_u
      br_if 0 (;@1;)
      local.get 0
      i32.const 64513
      i32.lt_u
      local.get 2
      i32.load16_u offset=30
      local.get 0
      i32.le_u
      i32.and
      local.set 3
    end
    local.get 3)
  ;; Function 8831
  ;; Public source: icu::DecomposeNormalizer2::isNormalizedUTF8(icu::StringPiece, UErrorCode&) const | third_party/externals/icu/source/common/normalizer2.cpp | match: exact
  ;; Initial table slot: 3970
  (func $fn_8831 (type 5) (param i32 i32 i32) (result i32)
    (local i32)
    local.get 2
    i32.load
    i32.const 0
    i32.le_s
    if (result i32)  ;; label = @1
      local.get 1
      i32.load
      local.tee 3
      local.get 1
      i32.load offset=4
      i32.add
      local.set 1
      local.get 0
      i32.load offset=4
      i32.const 0
      local.get 3
      local.get 1
      i32.const 0
      i32.const 0
      local.get 2
      call $fn_4948
      local.get 1
      i32.eq
    else
      i32.const 0
    end)
  ;; Function 8832
  ;; Public source: icu::DecomposeNormalizer2::normalizeUTF8(unsigned int, icu::StringPiece, icu::ByteSink&, icu::Edits*, UErrorCode&) const | third_party/externals/icu/source/common/normalizer2.cpp | match: close
  ;; Initial table slot: 3962
  (func $fn_8832 (type 11) (param i32 i32 i32 i32 i32 i32)
    local.get 5
    i32.load
    i32.const 0
    i32.le_s
    if  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.const 8192
        i32.and
        br_if 0 (;@2;)
        local.get 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=8 align=4
      end
      local.get 0
      i32.load offset=4
      local.get 1
      local.get 2
      i32.load
      local.tee 0
      local.get 0
      local.get 2
      i32.load offset=4
      i32.add
      local.get 3
      local.get 4
      local.get 5
      call $fn_4948
      drop
      local.get 3
      local.get 3
      i32.load
      i32.load offset=16
      call_indirect (type 0)
    end)
  ;; Function 8833
  ;; Initial table slot: 155
  (func $fn_8833 (type 6) (param i32 i32 i32 i32)
    (local v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 i32 i32 i32 i32 i32 i32 i32 i32 f32 f32)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      local.get 2
      i32.add
      local.tee 34
      local.get 2
      i32.add
      local.set 38
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.const 8
          i32.lt_u
          br_if 0 (;@3;)
          local.get 0
          local.get 1
          local.get 3
          i32.const 2
          i32.shl
          i32.add
          local.tee 35
          local.get 2
          i32.const 1
          i32.shl
          i32.add
          i32.lt_u
          local.get 38
          local.get 0
          local.get 3
          i32.const 1
          i32.shl
          i32.add
          local.tee 36
          i32.lt_u
          i32.and
          br_if 0 (;@3;)
          local.get 34
          local.get 36
          i32.lt_u
          local.get 0
          local.get 2
          local.get 35
          i32.add
          i32.lt_u
          i32.and
          br_if 0 (;@3;)
          local.get 0
          local.get 35
          i32.lt_u
          local.get 1
          local.get 36
          i32.lt_u
          i32.and
          br_if 0 (;@3;)
          local.get 34
          local.get 3
          i32.const 2147483640
          i32.and
          local.tee 37
          i32.const 2
          i32.shl
          local.tee 2
          i32.add
          local.set 35
          local.get 2
          local.get 38
          i32.add
          local.set 36
          local.get 1
          local.get 2
          i32.add
          local.set 2
          loop  ;; label = @4
            local.get 0
            local.get 39
            i32.const 1
            i32.shl
            i32.add
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 1
            local.get 39
            i32.const 2
            i32.shl
            local.tee 40
            i32.add
            local.tee 41
            v128.load align=2
            local.tee 4
            local.get 41
            v128.load offset=16 align=2
            local.tee 10
            i8x16.shuffle 0 1 4 5 8 9 12 13 16 17 20 21 24 25 28 29
            local.tee 7
            v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
            v128.and
            local.tee 14
            v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
            i16x8.gt_u
            local.tee 20
            i32x4.extend_low_i16x8_s
            v128.bitselect
            local.get 7
            i32x4.extend_low_i16x8_s
            v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
            v128.and
            v128.or
            local.get 4
            i16x8.extract_lane_u 0
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.splat
            local.get 4
            i16x8.extract_lane_u 2
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 1
            local.get 4
            i16x8.extract_lane_u 4
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 2
            local.get 4
            i16x8.extract_lane_u 6
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 3
            v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
            f32x4.mul
            local.get 14
            i32x4.extend_low_i16x8_u
            i32.const 13
            i32x4.shl
            v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
            i32x4.add
            local.get 14
            v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
            i16x8.lt_u
            local.tee 21
            i32x4.extend_low_i16x8_s
            v128.bitselect
            v128.or
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 34
            local.get 40
            i32.add
            local.tee 41
            v128.load align=2
            local.tee 5
            local.get 41
            v128.load offset=16 align=2
            local.tee 11
            i8x16.shuffle 0 1 4 5 8 9 12 13 16 17 20 21 24 25 28 29
            local.tee 8
            v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
            v128.and
            local.tee 15
            v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
            i16x8.gt_u
            local.tee 22
            i32x4.extend_low_i16x8_s
            v128.bitselect
            local.get 8
            i32x4.extend_low_i16x8_s
            v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
            v128.and
            v128.or
            local.get 5
            i16x8.extract_lane_u 0
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.splat
            local.get 5
            i16x8.extract_lane_u 2
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 1
            local.get 5
            i16x8.extract_lane_u 4
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 2
            local.get 5
            i16x8.extract_lane_u 6
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 3
            v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
            f32x4.mul
            local.get 15
            i32x4.extend_low_i16x8_u
            i32.const 13
            i32x4.shl
            v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
            i32x4.add
            local.get 15
            v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
            i16x8.lt_u
            local.tee 23
            i32x4.extend_low_i16x8_s
            v128.bitselect
            v128.or
            local.tee 6
            f32x4.add
            local.get 6
            f32x4.add
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 38
            local.get 40
            i32.add
            local.tee 40
            v128.load align=2
            local.tee 6
            local.get 40
            v128.load offset=16 align=2
            local.tee 12
            i8x16.shuffle 0 1 4 5 8 9 12 13 16 17 20 21 24 25 28 29
            local.tee 9
            v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
            v128.and
            local.tee 16
            v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
            i16x8.gt_u
            local.tee 24
            i32x4.extend_low_i16x8_s
            v128.bitselect
            local.get 9
            i32x4.extend_low_i16x8_s
            v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
            v128.and
            v128.or
            local.get 6
            i16x8.extract_lane_u 0
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.splat
            local.get 6
            i16x8.extract_lane_u 2
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 1
            local.get 6
            i16x8.extract_lane_u 4
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 2
            local.get 6
            i16x8.extract_lane_u 6
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 3
            v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
            f32x4.mul
            local.get 16
            i32x4.extend_low_i16x8_u
            i32.const 13
            i32x4.shl
            v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
            i32x4.add
            local.get 16
            v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
            i16x8.lt_u
            local.tee 25
            i32x4.extend_low_i16x8_s
            v128.bitselect
            v128.or
            f32x4.add
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 4
            local.get 10
            i8x16.shuffle 2 3 6 7 10 11 14 15 18 19 22 23 26 27 30 31
            local.tee 13
            v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
            v128.and
            local.tee 17
            v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
            i16x8.gt_u
            local.tee 26
            i32x4.extend_low_i16x8_s
            v128.bitselect
            local.get 13
            i32x4.extend_low_i16x8_s
            v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
            v128.and
            v128.or
            local.get 4
            i16x8.extract_lane_u 1
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.splat
            local.get 4
            i16x8.extract_lane_u 3
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 1
            local.get 4
            i16x8.extract_lane_u 5
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 2
            local.get 4
            i16x8.extract_lane_u 7
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 3
            v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
            f32x4.mul
            local.get 17
            i32x4.extend_low_i16x8_u
            i32.const 13
            i32x4.shl
            v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
            i32x4.add
            local.get 17
            v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
            i16x8.lt_u
            local.tee 27
            i32x4.extend_low_i16x8_s
            v128.bitselect
            v128.or
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 5
            local.get 11
            i8x16.shuffle 2 3 6 7 10 11 14 15 18 19 22 23 26 27 30 31
            local.tee 4
            v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
            v128.and
            local.tee 18
            v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
            i16x8.gt_u
            local.tee 28
            i32x4.extend_low_i16x8_s
            v128.bitselect
            local.get 4
            i32x4.extend_low_i16x8_s
            v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
            v128.and
            v128.or
            local.get 5
            i16x8.extract_lane_u 1
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.splat
            local.get 5
            i16x8.extract_lane_u 3
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 1
            local.get 5
            i16x8.extract_lane_u 5
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 2
            local.get 5
            i16x8.extract_lane_u 7
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 3
            v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
            f32x4.mul
            local.get 18
            i32x4.extend_low_i16x8_u
            i32.const 13
            i32x4.shl
            v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
            i32x4.add
            local.get 18
            v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
            i16x8.lt_u
            local.tee 29
            i32x4.extend_low_i16x8_s
            v128.bitselect
            v128.or
            local.tee 5
            f32x4.add
            local.get 5
            f32x4.add
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 6
            local.get 12
            i8x16.shuffle 2 3 6 7 10 11 14 15 18 19 22 23 26 27 30 31
            local.tee 5
            v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
            v128.and
            local.tee 19
            v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
            i16x8.gt_u
            local.tee 30
            i32x4.extend_low_i16x8_s
            v128.bitselect
            local.get 5
            i32x4.extend_low_i16x8_s
            v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
            v128.and
            v128.or
            local.get 6
            i16x8.extract_lane_u 1
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.splat
            local.get 6
            i16x8.extract_lane_u 3
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 1
            local.get 6
            i16x8.extract_lane_u 5
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 2
            local.get 6
            i16x8.extract_lane_u 7
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 3
            v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
            f32x4.mul
            local.get 19
            i32x4.extend_low_i16x8_u
            i32.const 13
            i32x4.shl
            v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
            i32x4.add
            local.get 19
            v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
            i16x8.lt_u
            local.tee 6
            i32x4.extend_low_i16x8_s
            v128.bitselect
            v128.or
            f32x4.add
            f32x4.add
            v128.const i32x4 0x3e000000 0x3e000000 0x3e000000 0x3e000000
            f32x4.mul
            local.tee 31
            f32x4.abs
            v128.const i32x4 0x47800000 0x47800000 0x47800000 0x47800000
            i32x4.min_u
            local.tee 32
            v128.const i32x4 0x46000000 0x46000000 0x46000000 0x46000000
            f32x4.mul
            v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
            f32x4.pmax
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.and
            local.tee 33
            i32.const 13
            i32x4.shr_u
            local.get 32
            local.get 33
            f32x4.add
            i32x4.add
            v128.const i32x4 0x00000800 0x00000800 0x00000800 0x00000800
            i32x4.add
            local.get 31
            i32.const 16
            i32x4.shr_u
            v128.const i32x4 0x00008000 0x00008000 0x00008000 0x00008000
            v128.and
            v128.or
            v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
            v128.and
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 20
            i32x4.extend_high_i16x8_s
            v128.bitselect
            local.get 10
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_s
            v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
            v128.and
            v128.or
            local.get 7
            i16x8.extract_lane_u 4
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.splat
            local.get 7
            i16x8.extract_lane_u 5
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 1
            local.get 7
            i16x8.extract_lane_u 6
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 2
            local.get 7
            i16x8.extract_lane_u 7
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 3
            v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
            f32x4.mul
            local.get 14
            i32x4.extend_high_i16x8_u
            i32.const 13
            i32x4.shl
            v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
            i32x4.add
            local.get 21
            i32x4.extend_high_i16x8_s
            v128.bitselect
            v128.or
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 22
            i32x4.extend_high_i16x8_s
            v128.bitselect
            local.get 11
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_s
            v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
            v128.and
            v128.or
            local.get 8
            i16x8.extract_lane_u 4
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.splat
            local.get 8
            i16x8.extract_lane_u 5
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 1
            local.get 8
            i16x8.extract_lane_u 6
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 2
            local.get 8
            i16x8.extract_lane_u 7
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 3
            v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
            f32x4.mul
            local.get 15
            i32x4.extend_high_i16x8_u
            i32.const 13
            i32x4.shl
            v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
            i32x4.add
            local.get 23
            i32x4.extend_high_i16x8_s
            v128.bitselect
            v128.or
            local.tee 7
            f32x4.add
            local.get 7
            f32x4.add
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 24
            i32x4.extend_high_i16x8_s
            v128.bitselect
            local.get 12
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_s
            v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
            v128.and
            v128.or
            local.get 9
            i16x8.extract_lane_u 4
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.splat
            local.get 9
            i16x8.extract_lane_u 5
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 1
            local.get 9
            i16x8.extract_lane_u 6
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 2
            local.get 9
            i16x8.extract_lane_u 7
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 3
            v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
            f32x4.mul
            local.get 16
            i32x4.extend_high_i16x8_u
            i32.const 13
            i32x4.shl
            v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
            i32x4.add
            local.get 25
            i32x4.extend_high_i16x8_s
            v128.bitselect
            v128.or
            f32x4.add
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 26
            i32x4.extend_high_i16x8_s
            v128.bitselect
            local.get 10
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_s
            v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
            v128.and
            v128.or
            local.get 13
            i16x8.extract_lane_u 4
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.splat
            local.get 13
            i16x8.extract_lane_u 5
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 1
            local.get 13
            i16x8.extract_lane_u 6
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 2
            local.get 10
            i16x8.extract_lane_u 7
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 3
            v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
            f32x4.mul
            local.get 17
            i32x4.extend_high_i16x8_u
            i32.const 13
            i32x4.shl
            v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
            i32x4.add
            local.get 27
            i32x4.extend_high_i16x8_s
            v128.bitselect
            v128.or
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 28
            i32x4.extend_high_i16x8_s
            v128.bitselect
            local.get 11
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_s
            v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
            v128.and
            v128.or
            local.get 4
            i16x8.extract_lane_u 4
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.splat
            local.get 4
            i16x8.extract_lane_u 5
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 1
            local.get 4
            i16x8.extract_lane_u 6
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 2
            local.get 11
            i16x8.extract_lane_u 7
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 3
            v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
            f32x4.mul
            local.get 18
            i32x4.extend_high_i16x8_u
            i32.const 13
            i32x4.shl
            v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
            i32x4.add
            local.get 29
            i32x4.extend_high_i16x8_s
            v128.bitselect
            v128.or
            local.tee 4
            f32x4.add
            local.get 4
            f32x4.add
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 30
            i32x4.extend_high_i16x8_s
            v128.bitselect
            local.get 12
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_s
            v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
            v128.and
            v128.or
            local.get 5
            i16x8.extract_lane_u 4
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.splat
            local.get 5
            i16x8.extract_lane_u 5
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 1
            local.get 5
            i16x8.extract_lane_u 6
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 2
            local.get 12
            i16x8.extract_lane_u 7
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 3
            v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
            f32x4.mul
            local.get 19
            i32x4.extend_high_i16x8_u
            i32.const 13
            i32x4.shl
            v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
            i32x4.add
            local.get 6
            i32x4.extend_high_i16x8_s
            v128.bitselect
            v128.or
            f32x4.add
            f32x4.add
            v128.const i32x4 0x3e000000 0x3e000000 0x3e000000 0x3e000000
            f32x4.mul
            local.tee 4
            f32x4.abs
            v128.const i32x4 0x47800000 0x47800000 0x47800000 0x47800000
            i32x4.min_u
            local.tee 5
            v128.const i32x4 0x46000000 0x46000000 0x46000000 0x46000000
            f32x4.mul
            v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
            f32x4.pmax
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.and
            local.tee 6
            i32.const 13
            i32x4.shr_u
            local.get 5
            local.get 6
            f32x4.add
            i32x4.add
            v128.const i32x4 0x00000800 0x00000800 0x00000800 0x00000800
            i32x4.add
            local.get 4
            i32.const 16
            i32x4.shr_u
            v128.const i32x4 0x00008000 0x00008000 0x00008000 0x00008000
            v128.and
            v128.or
            v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
            v128.and
            i16x8.narrow_i32x4_u
            v128.store align=2
            local.get 39
            i32.const 8
            i32.add
            local.tee 39
            local.get 37
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 3
          local.get 37
          i32.eq
          br_if 2 (;@1;)
          br 1 (;@2;)
        end
        local.get 1
        local.set 2
        local.get 38
        local.set 36
        local.get 34
        local.set 35
      end
      loop  ;; label = @2
        local.get 0
        local.get 37
        i32.const 1
        i32.shl
        i32.add
        f32.const 0x1p-1 (;=0.5;)
        i32.const 1199570944
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        local.get 2
        v128.load32_zero align=2
        local.tee 4
        v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
        v128.and
        local.tee 5
        v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
        i16x8.gt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        local.get 4
        i32x4.extend_low_i16x8_s
        v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
        v128.and
        v128.or
        local.get 4
        i16x8.extract_lane_u 0
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.splat
        local.get 4
        i16x8.extract_lane_u 1
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.replace_lane 1
        v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
        f32x4.mul
        local.get 5
        i32x4.extend_low_i16x8_u
        i32.const 13
        i32x4.shl
        v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
        i32x4.add
        local.get 5
        v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
        i16x8.lt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        v128.or
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        local.get 35
        v128.load32_zero align=2
        local.tee 4
        v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
        v128.and
        local.tee 5
        v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
        i16x8.gt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        local.get 4
        i32x4.extend_low_i16x8_s
        v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
        v128.and
        v128.or
        local.get 4
        i16x8.extract_lane_u 0
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.splat
        local.get 4
        i16x8.extract_lane_u 1
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.replace_lane 1
        v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
        f32x4.mul
        local.get 5
        i32x4.extend_low_i16x8_u
        i32.const 13
        i32x4.shl
        v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
        i32x4.add
        local.get 5
        v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
        i16x8.lt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        v128.or
        local.tee 4
        f32x4.add
        local.get 4
        f32x4.add
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        local.get 36
        v128.load32_zero align=2
        local.tee 4
        v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
        v128.and
        local.tee 5
        v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
        i16x8.gt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        local.get 4
        i32x4.extend_low_i16x8_s
        v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
        v128.and
        v128.or
        local.get 4
        i16x8.extract_lane_u 0
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.splat
        local.get 4
        i16x8.extract_lane_u 1
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.replace_lane 1
        v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
        f32x4.mul
        local.get 5
        i32x4.extend_low_i16x8_u
        i32.const 13
        i32x4.shl
        v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
        i32x4.add
        local.get 5
        v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
        i16x8.lt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        v128.or
        f32x4.add
        local.tee 4
        f32x4.extract_lane 0
        local.get 4
        f32x4.extract_lane 1
        f32.add
        f32.const 0x1p-3 (;=0.125;)
        f32.mul
        i32.reinterpret_f32
        local.tee 1
        i32.const 2147483647
        i32.and
        local.tee 34
        local.get 34
        i32.const 1199570944
        i32.ge_u
        select
        f32.reinterpret_i32
        local.tee 42
        f32.const 0x1p+13 (;=8192;)
        f32.mul
        local.tee 43
        local.get 43
        f32.const 0x1p-1 (;=0.5;)
        f32.lt
        select
        i32.reinterpret_f32
        i32.const 2139095040
        i32.and
        local.tee 34
        i32.const 13
        i32.shr_u
        local.get 42
        local.get 34
        f32.reinterpret_i32
        f32.add
        i32.reinterpret_f32
        i32.add
        i32.const 2048
        i32.add
        local.get 1
        i32.const 16
        i32.shr_u
        i32.const 32768
        i32.and
        i32.or
        i32.store16
        local.get 36
        i32.const 4
        i32.add
        local.set 36
        local.get 35
        i32.const 4
        i32.add
        local.set 35
        local.get 2
        i32.const 4
        i32.add
        local.set 2
        local.get 37
        i32.const 1
        i32.add
        local.tee 37
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8834
  ;; Public source: icu::Normalizer2WithImpl::spanQuickCheckYes(icu::UnicodeString const&, UErrorCode&) const | third_party/externals/icu/source/common/normalizer2.cpp | match: exact
  ;; Initial table slot: 3972
  (func $fn_8834 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 2
      i32.load
      i32.const 0
      i32.le_s
      if  ;; label = @2
        local.get 1
        i32.load16_u offset=4
        local.tee 3
        i32.const 17
        i32.and
        i32.eqz
        if  ;; label = @3
          local.get 3
          i32.extend16_s
          local.tee 4
          i32.const 2
          i32.and
          if  ;; label = @4
            local.get 1
            i32.const 6
            i32.add
            local.set 3
            br 3 (;@1;)
          end
          local.get 1
          i32.load offset=16
          local.tee 3
          br_if 2 (;@1;)
        end
        local.get 2
        i32.const 1
        i32.store
      end
      i32.const 0
      return
    end
    local.get 0
    local.get 3
    local.get 3
    local.get 1
    i32.load offset=8
    local.get 4
    i32.const 5
    i32.shr_s
    local.get 4
    i32.const 0
    i32.lt_s
    select
    i32.const 1
    i32.shl
    i32.add
    local.get 2
    local.get 0
    i32.load
    i32.load offset=80
    call_indirect (type 8)
    local.get 3
    i32.sub
    i32.const 1
    i32.shr_s)
  ;; Function 8835
  ;; Public source: icu::Normalizer2WithImpl::getCombiningClass(int) const | third_party/externals/icu/source/common/normalizer2.cpp | match: close
  ;; Initial table slot: 3968
  (func $fn_8835 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.load offset=4
    local.set 2
    i32.const 1
    local.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.const -1024
        i32.and
        i32.const 55296
        i32.eq
        br_if 0 (;@2;)
        local.get 2
        i32.load offset=32
        local.tee 0
        i32.load offset=4
        block (result i32)  ;; label = @3
          local.get 1
          i32.const 65535
          i32.le_u
          if  ;; label = @4
            local.get 0
            i32.load
            local.get 1
            i32.const 5
            i32.shr_u
            i32.const 134217726
            i32.and
            i32.add
            i32.load16_u
            local.get 1
            i32.const 63
            i32.and
            i32.add
            br 1 (;@3;)
          end
          local.get 1
          i32.const 1114111
          i32.le_u
          if  ;; label = @4
            local.get 0
            i32.load offset=16
            local.get 1
            i32.le_s
            if  ;; label = @5
              local.get 0
              i32.load offset=12
              i32.const 2
              i32.sub
              br 2 (;@3;)
            end
            local.get 0
            local.get 1
            call $fn_359
            br 1 (;@3;)
          end
          local.get 0
          i32.load offset=12
          i32.const 1
          i32.sub
        end
        i32.const 1
        i32.shl
        i32.add
        i32.load16_u
        local.tee 0
        i32.const 64512
        i32.lt_u
        br_if 0 (;@2;)
        local.get 0
        i32.const 1
        i32.shr_u
        local.set 1
        br 1 (;@1;)
      end
      i32.const 0
      local.set 1
      local.get 0
      local.get 2
      i32.load16_u offset=14
      i32.lt_u
      br_if 0 (;@1;)
      local.get 2
      i32.load16_u offset=22
      local.get 0
      i32.le_u
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=36
      local.get 0
      i32.const 65534
      i32.and
      i32.add
      local.tee 0
      i32.load8_u
      i32.const 128
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 2
      i32.sub
      i32.load8_u
      local.set 1
    end
    local.get 1
    i32.const 255
    i32.and)
  ;; Function 8836
  ;; Initial table slot: 3967
  (func $fn_8836 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32)
    block (result i32)  ;; label = @1
      local.get 0
      i32.load offset=4
      local.set 0
      i32.const -1
      local.set 5
      block  ;; label = @2
        local.get 1
        i32.const -1024
        i32.and
        i32.const 55296
        i32.eq
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=32
        local.tee 3
        i32.load offset=4
        block (result i32)  ;; label = @3
          local.get 1
          i32.const 65535
          i32.le_u
          if  ;; label = @4
            local.get 3
            i32.load
            local.get 1
            i32.const 5
            i32.shr_u
            i32.const 134217726
            i32.and
            i32.add
            i32.load16_u
            local.get 1
            i32.const 63
            i32.and
            i32.add
            br 1 (;@3;)
          end
          local.get 1
          i32.const 1114111
          i32.le_u
          if  ;; label = @4
            local.get 3
            i32.load offset=16
            local.get 1
            i32.le_s
            if  ;; label = @5
              local.get 3
              i32.load offset=12
              i32.const 2
              i32.sub
              br 2 (;@3;)
            end
            local.get 3
            local.get 1
            call $fn_359
            br 1 (;@3;)
          end
          local.get 3
          i32.load offset=12
          i32.const 1
          i32.sub
        end
        i32.const 1
        i32.shl
        i32.add
        i32.load16_u
        local.tee 3
        i32.const 1
        i32.eq
        br_if 0 (;@2;)
        block (result i32)  ;; label = @3
          local.get 0
          i32.load16_u offset=12
          local.get 3
          i32.gt_u
          if  ;; label = @4
            local.get 3
            i32.const 2
            i32.eq
            if  ;; label = @5
              local.get 2
              i32.const 4449
              i32.sub
              i32.const 20
              i32.gt_u
              br_if 3 (;@2;)
              local.get 1
              i32.const 21
              i32.mul
              local.get 2
              i32.add
              i32.const 28
              i32.mul
              i32.const 2639516
              i32.sub
              br 4 (;@1;)
            end
            local.get 0
            i32.load16_u offset=10
            local.tee 4
            local.get 3
            i32.eq
            if  ;; label = @5
              local.get 2
              i32.const 4520
              i32.sub
              i32.const 26
              i32.gt_u
              br_if 3 (;@2;)
              local.get 1
              local.get 2
              i32.add
              i32.const 4519
              i32.sub
              br 4 (;@1;)
            end
            local.get 0
            i32.load offset=36
            local.get 3
            i32.const 65534
            i32.and
            i32.add
            local.tee 0
            local.get 3
            local.get 4
            i32.le_u
            br_if 1 (;@3;)
            drop
            local.get 0
            local.get 0
            i32.load16_u
            i32.const 31
            i32.and
            i32.const 1
            i32.shl
            i32.add
            i32.const 2
            i32.add
            br 1 (;@3;)
          end
          local.get 3
          i32.const 64511
          i32.gt_u
          br_if 1 (;@2;)
          local.get 3
          local.get 0
          i32.load16_u offset=28
          i32.lt_u
          br_if 1 (;@2;)
          local.get 0
          i32.load offset=36
          local.get 0
          i32.load16_u offset=22
          local.get 3
          local.get 0
          i32.load16_u offset=26
          i32.sub
          i32.add
          i32.const -2
          i32.and
          i32.add
          local.tee 1
          local.get 3
          local.get 0
          i32.load16_u offset=30
          i32.ge_u
          br_if 0 (;@3;)
          drop
          local.get 1
          local.get 1
          i32.load16_u
          i32.const 31
          i32.and
          i32.const 1
          i32.shl
          i32.add
          i32.const 2
          i32.add
        end
        local.set 0
        local.get 2
        i32.const 1114111
        i32.gt_u
        br_if 0 (;@2;)
        block  ;; label = @3
          block (result i32)  ;; label = @4
            local.get 2
            i32.const 13311
            i32.le_u
            if  ;; label = @5
              local.get 2
              i32.const 1
              i32.shl
              local.tee 3
              local.get 0
              i32.load16_u
              local.tee 2
              i32.gt_u
              if  ;; label = @6
                loop  ;; label = @7
                  local.get 0
                  local.get 2
                  i32.const 1
                  i32.and
                  i32.const 1
                  i32.shl
                  i32.add
                  local.tee 1
                  i32.const 4
                  i32.add
                  local.set 0
                  local.get 3
                  local.get 1
                  i32.load16_u offset=4
                  local.tee 2
                  i32.gt_u
                  br_if 0 (;@7;)
                end
              end
              i32.const -1
              local.set 1
              local.get 3
              local.get 2
              i32.const 32766
              i32.and
              i32.ne
              br_if 2 (;@3;)
              local.get 0
              i32.load16_u offset=2
              local.set 1
              local.get 2
              i32.const 1
              i32.and
              i32.eqz
              br_if 2 (;@3;)
              local.get 1
              i32.const 16
              i32.shl
              br 1 (;@4;)
            end
            local.get 2
            i32.const 6
            i32.shl
            i32.const 65472
            i32.and
            local.set 3
            local.get 2
            i32.const 9
            i32.shr_u
            i32.const 13312
            i32.add
            i32.const 32766
            i32.and
            local.set 5
            loop  ;; label = @5
              local.get 0
              i32.load16_u
              local.tee 2
              local.get 5
              i32.lt_u
              if  ;; label = @6
                local.get 0
                local.get 2
                i32.const 1
                i32.and
                i32.const 1
                i32.shl
                i32.add
                i32.const 4
                i32.add
                local.set 0
                br 1 (;@5;)
              end
              i32.const -1
              local.set 1
              local.get 5
              local.get 2
              i32.const 32766
              i32.and
              i32.ne
              br_if 2 (;@3;)
              local.get 0
              i32.load16_u offset=2
              local.tee 4
              local.get 3
              i32.lt_u
              if  ;; label = @6
                local.get 2
                i32.extend16_s
                i32.const 0
                i32.lt_s
                br_if 3 (;@3;)
                local.get 0
                i32.const 6
                i32.add
                local.set 0
                br 1 (;@5;)
              end
            end
            local.get 3
            local.get 4
            i32.const 65472
            i32.and
            i32.ne
            br_if 1 (;@3;)
            local.get 4
            i32.const 16
            i32.shl
            i32.const 4128768
            i32.and
          end
          local.get 0
          i32.load16_u offset=4
          i32.or
          local.set 1
        end
        local.get 1
        i32.const 1
        i32.shr_s
        local.set 5
      end
      local.get 5
    end)
  ;; Function 8837
  ;; Initial table slot: 3966
  (func $fn_8837 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 5
    global.set 0
    block (result i32)  ;; label = @1
      local.get 5
      i32.const 16
      i32.add
      local.set 6
      block  ;; label = @2
        local.get 1
        local.get 0
        i32.load offset=4
        local.tee 3
        i32.load16_u offset=4
        i32.lt_s
        br_if 0 (;@2;)
        i32.const 1
        local.set 0
        local.get 1
        i32.const -1024
        i32.and
        i32.const 55296
        i32.ne
        if  ;; label = @3
          local.get 3
          i32.load offset=32
          local.tee 0
          i32.load offset=4
          block (result i32)  ;; label = @4
            local.get 1
            i32.const 65535
            i32.le_u
            if  ;; label = @5
              local.get 0
              i32.load
              local.get 1
              i32.const 5
              i32.shr_u
              i32.const 134217726
              i32.and
              i32.add
              i32.load16_u
              local.get 1
              i32.const 63
              i32.and
              i32.add
              br 1 (;@4;)
            end
            local.get 1
            i32.const 1114111
            i32.le_u
            if  ;; label = @5
              local.get 0
              i32.load offset=16
              local.get 1
              i32.le_s
              if  ;; label = @6
                local.get 0
                i32.load offset=12
                i32.const 2
                i32.sub
                br 2 (;@4;)
              end
              local.get 0
              local.get 1
              call $fn_359
              br 1 (;@4;)
            end
            local.get 0
            i32.load offset=12
            i32.const 1
            i32.sub
          end
          i32.const 1
          i32.shl
          i32.add
          i32.load16_u
          local.set 0
        end
        local.get 3
        i32.load16_u offset=10
        local.tee 7
        local.get 0
        i32.gt_u
        br_if 0 (;@2;)
        local.get 3
        i32.load16_u offset=30
        local.get 0
        i32.le_u
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 0
          local.get 7
          i32.ne
          if  ;; label = @4
            local.get 0
            local.get 3
            i32.load16_u offset=12
            i32.const 1
            i32.or
            i32.ne
            br_if 1 (;@3;)
          end
          local.get 6
          block (result i32)  ;; label = @4
            local.get 1
            i32.const 44032
            i32.sub
            local.tee 3
            local.get 3
            i32.const 28
            i32.div_s
            local.tee 4
            i32.const 28
            i32.mul
            i32.sub
            local.tee 0
            i32.eqz
            if  ;; label = @5
              local.get 4
              i32.const 21
              i32.rem_s
              local.set 0
              i32.const 4449
              local.set 4
              local.get 3
              i32.const 588
              i32.div_s
              i32.const 4352
              i32.add
              br 1 (;@4;)
            end
            i32.const 4519
            local.set 4
            local.get 1
            local.get 0
            i32.sub
          end
          i32.store16
          local.get 6
          local.get 0
          local.get 4
          i32.add
          i32.store16 offset=2
          local.get 5
          i32.const 2
          i32.store offset=12
          local.get 6
          br 2 (;@1;)
        end
        local.get 3
        i32.load16_u offset=26
        local.set 4
        block  ;; label = @3
          local.get 0
          local.get 3
          i32.load16_u offset=22
          local.tee 7
          i32.lt_u
          br_if 0 (;@3;)
          local.get 0
          local.get 4
          i32.ge_u
          br_if 0 (;@3;)
          local.get 1
          local.get 0
          i32.const 65528
          i32.and
          i32.const 3
          i32.shr_u
          i32.add
          local.get 3
          i32.load16_u offset=24
          i32.sub
          local.tee 0
          i32.const 65535
          i32.le_u
          if  ;; label = @4
            local.get 5
            i32.const 1
            i32.store offset=12
            local.get 6
            local.get 0
            i32.store16
            local.get 6
            br 3 (;@1;)
          end
          local.get 6
          local.get 0
          i32.const 10
          i32.shr_u
          i32.const 10304
          i32.sub
          i32.store16
          local.get 5
          i32.const 2
          i32.store offset=12
          local.get 6
          local.get 0
          i32.const 1023
          i32.and
          i32.const 56320
          i32.or
          i32.store16 offset=2
          local.get 6
          br 2 (;@1;)
        end
        local.get 3
        i32.load offset=36
        local.get 0
        local.get 7
        i32.add
        local.get 4
        i32.sub
        local.get 0
        local.get 0
        local.get 4
        i32.ge_u
        select
        i32.const 65534
        i32.and
        i32.add
        local.tee 0
        i32.load16_u
        local.tee 3
        i32.const 31
        i32.and
        local.set 1
        local.get 3
        i32.const 64
        i32.and
        if  ;; label = @3
          local.get 0
          local.get 3
          i32.const 24
          i32.shl
          i32.const 31
          i32.shr_s
          i32.const 1
          i32.shl
          i32.add
          i32.const 2
          i32.sub
          local.tee 4
          i32.load16_u
          local.tee 3
          i32.const 31
          i32.le_u
          if  ;; label = @4
            local.get 5
            local.get 3
            i32.store offset=12
            local.get 4
            local.get 3
            i32.const 1
            i32.shl
            i32.sub
            br 3 (;@1;)
          end
          local.get 6
          local.get 3
          i32.store16
          local.get 6
          i32.const 2
          i32.add
          local.set 3
          local.get 0
          i32.const 6
          i32.add
          local.set 0
          block  ;; label = @4
            local.get 1
            i32.const 2
            i32.sub
            local.tee 4
            i32.const 0
            i32.le_s
            br_if 0 (;@4;)
            local.get 4
            i32.const 1
            i32.shl
            local.tee 4
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            local.get 0
            local.get 4
            memory.copy
          end
          local.get 5
          local.get 1
          i32.const 1
          i32.sub
          i32.store offset=12
          local.get 6
          br 2 (;@1;)
        end
        local.get 5
        local.get 1
        i32.store offset=12
        local.get 0
        i32.const 2
        i32.add
        local.set 4
      end
      local.get 4
    end
    local.tee 0
    if (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 0
        local.get 6
        i32.eq
        if  ;; label = @3
          local.get 5
          i32.load offset=12
          local.set 0
          local.get 2
          i32.load8_u offset=4
          i32.const 1
          i32.and
          if  ;; label = @4
            local.get 2
            i32.const 2
            i32.store16 offset=4
          end
          local.get 2
          i32.const 0
          local.get 2
          i32.load offset=8
          local.get 2
          i32.load16_s offset=4
          local.tee 1
          i32.const 5
          i32.shr_s
          local.get 1
          i32.const 0
          i32.lt_s
          select
          local.get 6
          i32.const 0
          local.get 0
          call $fn_854
          drop
          br 1 (;@2;)
        end
        local.get 5
        local.get 0
        i32.store offset=8
        local.get 2
        i32.const 0
        local.get 5
        i32.const 8
        i32.add
        local.get 5
        i32.load offset=12
        call $fn_1023
        local.get 5
        local.get 5
        i32.load offset=8
        i32.store offset=4
      end
      i32.const 1
    else
      i32.const 0
    end
    local.get 5
    i32.const 80
    i32.add
    global.set 0)
  ;; Function 8838
  ;; Initial table slot: 3965
  (func $fn_8838 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
    global.set 0
    block (result i32)  ;; label = @1
      local.get 3
      i32.const 24
      i32.add
      local.set 6
      block  ;; label = @2
        local.get 1
        local.get 0
        i32.load offset=4
        local.tee 4
        i32.load16_u offset=4
        i32.lt_s
        br_if 0 (;@2;)
        i32.const 1
        local.set 5
        local.get 1
        i32.const -1024
        i32.and
        i32.const 55296
        i32.ne
        if  ;; label = @3
          local.get 4
          i32.load offset=32
          local.tee 0
          i32.load offset=4
          block (result i32)  ;; label = @4
            local.get 1
            i32.const 65535
            i32.le_u
            if  ;; label = @5
              local.get 0
              i32.load
              local.get 1
              i32.const 5
              i32.shr_u
              i32.const 134217726
              i32.and
              i32.add
              i32.load16_u
              local.get 1
              i32.const 63
              i32.and
              i32.add
              br 1 (;@4;)
            end
            local.get 1
            i32.const 1114111
            i32.le_u
            if  ;; label = @5
              local.get 0
              i32.load offset=16
              local.get 1
              i32.le_s
              if  ;; label = @6
                local.get 0
                i32.load offset=12
                i32.const 2
                i32.sub
                br 2 (;@4;)
              end
              local.get 0
              local.get 1
              call $fn_359
              br 1 (;@4;)
            end
            local.get 0
            i32.load offset=12
            i32.const 1
            i32.sub
          end
          i32.const 1
          i32.shl
          i32.add
          i32.load16_u
          local.set 5
        end
        local.get 5
        i32.const 65535
        i32.and
        local.tee 0
        local.get 4
        i32.load16_u offset=30
        i32.ge_u
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 4
          i32.load16_u offset=22
          local.get 0
          i32.gt_u
          br_if 0 (;@3;)
          local.get 0
          local.get 4
          i32.load16_u offset=26
          i32.ge_u
          br_if 0 (;@3;)
          block  ;; label = @4
            local.get 1
            local.get 5
            i32.const 65528
            i32.and
            i32.const 3
            i32.shr_u
            i32.add
            local.get 4
            i32.load16_u offset=24
            i32.sub
            local.tee 1
            i32.const 65535
            i32.le_u
            if  ;; label = @5
              local.get 3
              i32.const 1
              i32.store offset=20
              local.get 6
              local.get 1
              i32.store16
              local.get 4
              i32.load offset=32
              local.tee 0
              i32.load
              local.get 1
              i32.const 5
              i32.shr_u
              i32.const 134217726
              i32.and
              i32.add
              i32.load16_u
              local.get 1
              i32.const 63
              i32.and
              i32.add
              local.set 7
              local.get 0
              i32.load offset=4
              local.set 5
              br 1 (;@4;)
            end
            local.get 6
            local.get 1
            i32.const 10
            i32.shr_u
            i32.const 10304
            i32.sub
            i32.store16
            local.get 3
            i32.const 2
            i32.store offset=20
            local.get 6
            local.get 1
            i32.const 1023
            i32.and
            i32.const 56320
            i32.or
            i32.store16 offset=2
            local.get 4
            i32.load offset=32
            local.tee 0
            i32.load offset=4
            local.set 5
            local.get 1
            i32.const 1114111
            i32.le_u
            if  ;; label = @5
              local.get 0
              i32.load offset=16
              local.get 1
              i32.le_s
              if  ;; label = @6
                local.get 0
                i32.load offset=12
                i32.const 2
                i32.sub
                local.set 7
                br 2 (;@4;)
              end
              local.get 0
              local.get 1
              call $fn_359
              local.set 7
              br 1 (;@4;)
            end
            local.get 0
            i32.load offset=12
            i32.const 1
            i32.sub
            local.set 7
          end
          local.get 5
          local.get 7
          i32.const 1
          i32.shl
          i32.add
          i32.load16_u
          local.set 5
          local.get 6
          local.set 7
        end
        local.get 5
        i32.const 65535
        i32.and
        local.tee 0
        local.get 4
        i32.load16_u offset=10
        local.tee 8
        i32.lt_u
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 0
          local.get 8
          i32.ne
          if  ;; label = @4
            local.get 4
            i32.load16_u offset=12
            i32.const 1
            i32.or
            local.get 0
            i32.ne
            br_if 1 (;@3;)
          end
          local.get 6
          local.get 1
          i32.const 44032
          i32.sub
          local.tee 0
          i32.const 588
          i32.div_s
          i32.const 4352
          i32.add
          i32.store16
          local.get 6
          local.get 0
          i32.const 28
          i32.div_s
          local.tee 1
          i32.const 21
          i32.rem_s
          i32.const 4449
          i32.add
          i32.store16 offset=2
          local.get 3
          local.get 0
          local.get 1
          i32.const 28
          i32.mul
          i32.sub
          local.tee 0
          if (result i32)  ;; label = @4
            local.get 6
            local.get 0
            i32.const 4519
            i32.add
            i32.store16 offset=4
            i32.const 3
          else
            i32.const 2
          end
          i32.store offset=20
          local.get 6
          br 2 (;@1;)
        end
        local.get 3
        local.get 4
        i32.load offset=36
        local.get 5
        local.get 4
        i32.load16_u offset=22
        local.get 5
        local.get 4
        i32.load16_u offset=26
        local.tee 1
        i32.sub
        i32.add
        local.get 0
        local.get 1
        i32.lt_u
        select
        i32.const 65534
        i32.and
        i32.add
        local.tee 0
        i32.load16_u
        i32.const 31
        i32.and
        i32.store offset=20
        local.get 0
        i32.const 2
        i32.add
        local.set 7
      end
      local.get 7
    end
    local.tee 0
    if (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 3
        i32.const 24
        i32.add
        local.tee 1
        local.get 0
        i32.eq
        if  ;; label = @3
          local.get 3
          i32.load offset=20
          local.set 0
          local.get 2
          i32.load8_u offset=4
          i32.const 1
          i32.and
          if  ;; label = @4
            local.get 2
            i32.const 2
            i32.store16 offset=4
          end
          local.get 2
          i32.const 0
          local.get 2
          i32.load offset=8
          local.get 2
          i32.load16_s offset=4
          local.tee 2
          i32.const 5
          i32.shr_s
          local.get 2
          i32.const 0
          i32.lt_s
          select
          local.get 1
          i32.const 0
          local.get 0
          call $fn_854
          drop
          br 1 (;@2;)
        end
        local.get 3
        local.get 0
        i32.store offset=16
        local.get 2
        i32.const 0
        local.get 3
        i32.const 16
        i32.add
        local.get 3
        i32.load offset=20
        call $fn_1023
        local.get 3
        local.get 3
        i32.load offset=16
        i32.store offset=12
      end
      i32.const 1
    else
      i32.const 0
    end
    local.get 3
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 8839
  ;; Public source: icu::Normalizer2WithImpl::append(icu::UnicodeString&, icu::UnicodeString const&, UErrorCode&) const | third_party/externals/icu/source/common/normalizer2.cpp | match: exact
  ;; Initial table slot: 3964
  (func $fn_8839 (type 8) (param i32 i32 i32 i32) (result i32)
    local.get 0
    local.get 1
    local.get 2
    i32.const 0
    local.get 3
    call $fn_4940)
  ;; Function 8840
  ;; Public source: icu::Normalizer2WithImpl::normalizeSecondAndAppend(icu::UnicodeString&, icu::UnicodeString const&, UErrorCode&) const | third_party/externals/icu/source/common/normalizer2.cpp | match: exact
  ;; Initial table slot: 3963
  (func $fn_8840 (type 8) (param i32 i32 i32 i32) (result i32)
    local.get 0
    local.get 1
    local.get 2
    i32.const 1
    local.get 3
    call $fn_4940)
  ;; Function 8841
  ;; Public source: icu::Normalizer2WithImpl::normalize(icu::UnicodeString const&, icu::UnicodeString&, UErrorCode&) const | third_party/externals/icu/source/common/normalizer2.cpp | match: exact
  ;; Initial table slot: 3961
  (func $fn_8841 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      local.get 3
      i32.load
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        local.get 2
        call $fn_856
        br 1 (;@1;)
      end
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.load16_u offset=4
          local.tee 6
          i32.const 17
          i32.and
          br_if 0 (;@3;)
          local.get 1
          local.get 2
          i32.eq
          br_if 0 (;@3;)
          local.get 1
          i32.const 6
          i32.add
          local.get 1
          i32.load offset=16
          local.get 6
          i32.const 2
          i32.and
          select
          local.tee 6
          br_if 1 (;@2;)
        end
        local.get 3
        i32.const 1
        i32.store
        local.get 2
        call $fn_856
        br 1 (;@1;)
      end
      local.get 2
      i32.const 2
      local.get 2
      i32.load16_u offset=4
      local.tee 5
      i32.const 30
      i32.and
      local.get 5
      i32.const 1
      i32.and
      select
      i32.store16 offset=4
      local.get 0
      i32.load offset=4
      local.set 5
      local.get 4
      i32.const 0
      i32.store8 offset=36
      local.get 4
      local.get 2
      i32.store offset=16
      local.get 4
      local.get 5
      i32.store offset=12
      local.get 4
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=20 align=4
      local.get 4
      i32.const 12
      i32.add
      local.tee 7
      local.get 1
      i32.load offset=8
      local.get 1
      i32.load16_s offset=4
      local.tee 5
      i32.const 5
      i32.shr_s
      local.get 5
      i32.const 0
      i32.lt_s
      select
      local.get 3
      call $fn_2420
      if  ;; label = @2
        local.get 0
        local.get 6
        local.get 6
        local.get 1
        i32.load offset=8
        local.get 1
        i32.load16_s offset=4
        local.tee 1
        i32.const 5
        i32.shr_s
        local.get 1
        i32.const 0
        i32.lt_s
        select
        i32.const 1
        i32.shl
        i32.add
        local.get 7
        local.get 3
        local.get 0
        i32.load
        i32.load offset=72
        call_indirect (type 9)
      end
      local.get 4
      i32.load offset=20
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      i32.load offset=16
      local.get 4
      i32.load offset=28
      local.get 0
      i32.sub
      i32.const 1
      i32.shr_s
      call $fn_820
    end
    local.get 4
    i32.const 48
    i32.add
    global.set 0
    local.get 2)
  ;; Function 8842
  ;; Initial table slot: 154
  (func $fn_8842 (type 6) (param i32 i32 i32 i32)
    (local v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 i32 i32 i32 f32 f32)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      i32.const 2139095040
      i32.const 0
      local.get 1
      i32.load16_s
      local.tee 17
      i32.const 32767
      i32.and
      local.tee 2
      i32.const 31743
      i32.gt_u
      select
      local.get 17
      i32.const -2147483648
      i32.and
      i32.or
      local.get 2
      f32.convert_i32_u
      f32.const 0x1p-24 (;=5.96046e-08;)
      f32.mul
      i32.reinterpret_f32
      local.get 2
      i32.const 13
      i32.shl
      i32.const 939524096
      i32.add
      local.get 2
      i32.const 1024
      i32.lt_u
      select
      i32.or
      local.set 2
      block  ;; label = @2
        local.get 3
        i32.const 8
        i32.lt_u
        if  ;; label = @3
          i32.const 0
          local.set 17
          br 1 (;@2;)
        end
        block  ;; label = @3
          local.get 0
          local.get 1
          i32.const 2
          i32.add
          local.tee 18
          local.get 3
          i32.const 2
          i32.shl
          i32.add
          i32.ge_u
          br_if 0 (;@3;)
          local.get 18
          local.get 0
          local.get 3
          i32.const 1
          i32.shl
          i32.add
          i32.ge_u
          br_if 0 (;@3;)
          i32.const 0
          local.set 17
          br 1 (;@2;)
        end
        local.get 1
        local.get 3
        i32.const 2147483640
        i32.and
        local.tee 17
        i32.const 2
        i32.shl
        i32.add
        local.set 1
        local.get 2
        i32x4.splat
        local.set 4
        i32.const 0
        local.set 2
        loop  ;; label = @3
          local.get 0
          local.get 2
          i32.const 1
          i32.shl
          i32.add
          local.get 4
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 18
          local.get 2
          i32.const 2
          i32.shl
          i32.add
          local.tee 19
          v128.load align=2
          local.tee 4
          local.get 19
          v128.load offset=16 align=2
          local.tee 6
          i8x16.shuffle 2 3 6 7 10 11 14 15 18 19 22 23 26 27 30 31
          local.tee 7
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 8
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          local.tee 12
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 7
          i32x4.extend_low_i16x8_s
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 4
          i16x8.extract_lane_u 1
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 4
          i16x8.extract_lane_u 3
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 1
          local.get 4
          i16x8.extract_lane_u 5
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 2
          local.get 4
          i16x8.extract_lane_u 7
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 3
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 8
          i32x4.extend_low_i16x8_u
          i32.const 13
          i32x4.shl
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 8
          v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
          i16x8.lt_u
          local.tee 13
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          local.tee 11
          i8x16.shuffle 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 4
          local.get 6
          i8x16.shuffle 0 1 4 5 8 9 12 13 16 17 20 21 24 25 28 29
          local.tee 5
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 9
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          local.tee 14
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 5
          i32x4.extend_low_i16x8_s
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 4
          i16x8.extract_lane_u 0
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 4
          i16x8.extract_lane_u 2
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 1
          local.get 4
          i16x8.extract_lane_u 4
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 2
          local.get 4
          i16x8.extract_lane_u 6
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 3
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 9
          i32x4.extend_low_i16x8_u
          i32.const 13
          i32x4.shl
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 9
          v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
          i16x8.lt_u
          local.tee 10
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          local.tee 4
          f32x4.add
          local.get 4
          f32x4.add
          local.get 11
          f32x4.add
          v128.const i32x4 0x3e800000 0x3e800000 0x3e800000 0x3e800000
          f32x4.mul
          local.tee 4
          f32x4.abs
          v128.const i32x4 0x47800000 0x47800000 0x47800000 0x47800000
          i32x4.min_u
          local.tee 15
          v128.const i32x4 0x46000000 0x46000000 0x46000000 0x46000000
          f32x4.mul
          v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
          f32x4.pmax
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.and
          local.tee 16
          i32.const 13
          i32x4.shr_u
          local.get 15
          local.get 16
          f32x4.add
          i32x4.add
          v128.const i32x4 0x00000800 0x00000800 0x00000800 0x00000800
          i32x4.add
          local.get 4
          i32.const 16
          i32x4.shr_u
          v128.const i32x4 0x00008000 0x00008000 0x00008000 0x00008000
          v128.and
          v128.or
          v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
          v128.and
          local.get 11
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 12
          i32x4.extend_high_i16x8_s
          v128.bitselect
          local.get 6
          local.get 10
          i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_s
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 7
          i16x8.extract_lane_u 4
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 7
          i16x8.extract_lane_u 5
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 1
          local.get 7
          i16x8.extract_lane_u 6
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 2
          local.get 6
          i16x8.extract_lane_u 7
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 3
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 8
          i32x4.extend_high_i16x8_u
          i32.const 13
          i32x4.shl
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 13
          i32x4.extend_high_i16x8_s
          v128.bitselect
          v128.or
          local.tee 4
          i8x16.shuffle 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 14
          i32x4.extend_high_i16x8_s
          v128.bitselect
          local.get 6
          local.get 10
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_s
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 5
          i16x8.extract_lane_u 4
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 5
          i16x8.extract_lane_u 5
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 1
          local.get 5
          i16x8.extract_lane_u 6
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 2
          local.get 5
          i16x8.extract_lane_u 7
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 3
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 9
          i32x4.extend_high_i16x8_u
          i32.const 13
          i32x4.shl
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 10
          i32x4.extend_high_i16x8_s
          v128.bitselect
          v128.or
          local.tee 5
          f32x4.add
          local.get 5
          f32x4.add
          local.get 4
          f32x4.add
          v128.const i32x4 0x3e800000 0x3e800000 0x3e800000 0x3e800000
          f32x4.mul
          local.tee 5
          f32x4.abs
          v128.const i32x4 0x47800000 0x47800000 0x47800000 0x47800000
          i32x4.min_u
          local.tee 6
          v128.const i32x4 0x46000000 0x46000000 0x46000000 0x46000000
          f32x4.mul
          v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
          f32x4.pmax
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.and
          local.tee 7
          i32.const 13
          i32x4.shr_u
          local.get 6
          local.get 7
          f32x4.add
          i32x4.add
          v128.const i32x4 0x00000800 0x00000800 0x00000800 0x00000800
          i32x4.add
          local.get 5
          i32.const 16
          i32x4.shr_u
          v128.const i32x4 0x00008000 0x00008000 0x00008000 0x00008000
          v128.and
          v128.or
          v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
          v128.and
          i16x8.narrow_i32x4_u
          v128.store align=2
          local.get 2
          i32.const 8
          i32.add
          local.tee 2
          local.get 17
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 3
        local.get 17
        i32.eq
        br_if 1 (;@1;)
        local.get 4
        i32x4.extract_lane 3
        local.set 2
      end
      loop  ;; label = @2
        local.get 0
        local.get 17
        i32.const 1
        i32.shl
        i32.add
        f32.const 0x1p-1 (;=0.5;)
        i32.const 1199570944
        local.get 2
        f32.reinterpret_i32
        i32.const 2139095040
        i32.const 0
        local.get 1
        i32.load16_s offset=2
        local.tee 18
        i32.const 32767
        i32.and
        local.tee 2
        i32.const 31743
        i32.gt_u
        select
        local.get 18
        i32.const -2147483648
        i32.and
        i32.or
        local.get 2
        f32.convert_i32_u
        f32.const 0x1p-24 (;=5.96046e-08;)
        f32.mul
        i32.reinterpret_f32
        local.get 2
        i32.const 13
        i32.shl
        i32.const 939524096
        i32.add
        local.get 2
        i32.const 1024
        i32.lt_u
        select
        i32.or
        f32.reinterpret_i32
        local.tee 20
        f32.add
        local.get 20
        f32.add
        i32.const 2139095040
        i32.const 0
        local.get 1
        i32.load16_s offset=4
        local.tee 18
        i32.const 32767
        i32.and
        local.tee 2
        i32.const 31743
        i32.gt_u
        select
        local.get 18
        i32.const -2147483648
        i32.and
        i32.or
        local.get 2
        f32.convert_i32_u
        f32.const 0x1p-24 (;=5.96046e-08;)
        f32.mul
        i32.reinterpret_f32
        local.get 2
        i32.const 13
        i32.shl
        i32.const 939524096
        i32.add
        local.get 2
        i32.const 1024
        i32.lt_u
        select
        i32.or
        local.tee 2
        f32.reinterpret_i32
        f32.add
        f32.const 0x1p-2 (;=0.25;)
        f32.mul
        i32.reinterpret_f32
        local.tee 18
        i32.const 2147483647
        i32.and
        local.tee 19
        local.get 19
        i32.const 1199570944
        i32.ge_u
        select
        f32.reinterpret_i32
        local.tee 20
        f32.const 0x1p+13 (;=8192;)
        f32.mul
        local.tee 21
        local.get 21
        f32.const 0x1p-1 (;=0.5;)
        f32.lt
        select
        i32.reinterpret_f32
        i32.const 2139095040
        i32.and
        local.tee 19
        i32.const 13
        i32.shr_u
        local.get 20
        local.get 19
        f32.reinterpret_i32
        f32.add
        i32.reinterpret_f32
        i32.add
        i32.const 2048
        i32.add
        local.get 18
        i32.const 16
        i32.shr_u
        i32.const 32768
        i32.and
        i32.or
        i32.store16
        local.get 1
        i32.const 4
        i32.add
        local.set 1
        local.get 17
        i32.const 1
        i32.add
        local.tee 17
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8843
  ;; Initial table slot: 3958
  (func $fn_8843 (type 19) (result i32)
    (local i32 i32)
    i32.const 1856944
    i32.load
    local.tee 0
    if  ;; label = @1
      local.get 0
      local.get 0
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    i32.const 1856944
    i32.const 0
    i32.store
    i32.const 1856952
    i32.const 0
    i32.atomic.store
    i32.const 1856948
    i32.load
    local.tee 0
    if  ;; label = @1
      local.get 0
      i32.load
      local.tee 1
      if  ;; label = @2
        local.get 1
        local.get 1
        i32.load
        i32.load offset=4
        call_indirect (type 0)
      end
      local.get 0
      call $fn_222
    end
    i32.const 1856948
    i32.const 0
    i32.store
    i32.const 1856960
    i32.const 0
    i32.atomic.store
    i32.const 1)
  ;; Function 8844
  ;; Public source: icu::Normalizer2::isNormalizedUTF8(icu::StringPiece, UErrorCode&) const | third_party/externals/icu/source/common/normalizer2.cpp | match: exact
  ;; Initial table slot: 3994
  (func $fn_8844 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i64)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 3
    global.set 0
    local.get 2
    i32.load
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 3
      local.get 1
      i64.load align=4
      local.tee 5
      i64.store
      local.get 3
      local.get 5
      i64.store offset=8
      local.get 3
      i32.const 16
      i32.add
      local.tee 1
      local.get 3
      call $fn_2453
      local.get 0
      local.get 1
      local.get 2
      local.get 0
      i32.load
      i32.load offset=44
      call_indirect (type 5)
      i32.const 0
      i32.ne
      local.set 4
      local.get 1
      call $fn_268
      drop
    end
    local.get 3
    i32.const 80
    i32.add
    global.set 0
    local.get 4)
  ;; Function 8845
  ;; Initial table slot: 3993
  (func $fn_8845 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 144
    i32.sub
    local.tee 1
    global.set 0
    block  ;; label = @1
      local.get 5
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      local.get 4
      if  ;; label = @2
        local.get 5
        i32.const 16
        i32.store
        br 1 (;@1;)
      end
      local.get 1
      local.get 2
      i64.load align=4
      local.tee 11
      i64.store
      local.get 1
      local.get 11
      i64.store offset=72
      local.get 1
      i32.const 80
      i32.add
      local.tee 9
      local.get 1
      call $fn_2453
      local.get 1
      i32.const 2
      i32.store16 offset=12
      local.get 1
      i32.const 943520
      i32.store offset=8
      local.get 0
      local.get 9
      local.get 1
      i32.const 8
      i32.add
      local.tee 2
      local.get 5
      local.get 0
      i32.load
      i32.load offset=12
      call_indirect (type 8)
      drop
      i32.const 0
      local.set 5
      global.get 0
      i32.const 1040
      i32.sub
      local.tee 6
      global.set 0
      block  ;; label = @2
        local.get 2
        i32.load offset=8
        local.get 2
        i32.load16_s offset=4
        local.tee 0
        i32.const 5
        i32.shr_s
        local.get 0
        i32.const 0
        i32.lt_s
        select
        local.tee 7
        i32.eqz
        br_if 0 (;@2;)
        local.get 6
        i32.const 1024
        i32.store offset=12
        local.get 3
        i32.const 1024
        local.get 7
        local.get 7
        i32.const 1024
        i32.ge_s
        select
        local.get 7
        i32.const 3
        i32.mul
        local.get 6
        i32.const 16
        i32.add
        i32.const 1024
        local.get 6
        i32.const 12
        i32.add
        local.get 3
        i32.load
        i32.load offset=12
        call_indirect (type 12)
        local.set 8
        local.get 6
        i32.const 0
        i32.store offset=8
        local.get 6
        i32.const 0
        i32.store offset=4
        local.get 6
        i32.load offset=12
        local.set 4
        block  ;; label = @3
          local.get 2
          i32.load16_u offset=4
          local.tee 0
          i32.const 17
          i32.and
          br_if 0 (;@3;)
          local.get 0
          i32.const 2
          i32.and
          if  ;; label = @4
            local.get 2
            i32.const 6
            i32.add
            local.set 5
            br 1 (;@3;)
          end
          local.get 2
          i32.load offset=16
          local.set 5
        end
        local.get 8
        local.get 4
        local.get 6
        i32.const 8
        i32.add
        local.tee 10
        local.get 5
        local.get 7
        i32.const 65533
        local.get 6
        i32.const 4
        i32.add
        call $fn_2009
        local.get 6
        i32.load offset=4
        local.tee 4
        local.set 0
        block  ;; label = @3
          local.get 4
          i32.const 15
          i32.eq
          if (result i32)  ;; label = @4
            local.get 6
            i32.load offset=8
            call $fn_228
            local.tee 8
            i32.eqz
            br_if 2 (;@2;)
            local.get 6
            i32.const 0
            i32.store offset=4
            local.get 8
            local.get 6
            i32.load offset=8
            local.get 10
            block (result i32)  ;; label = @5
              i32.const 0
              local.get 2
              i32.load16_u offset=4
              local.tee 0
              i32.const 17
              i32.and
              br_if 0 (;@5;)
              drop
              local.get 2
              i32.const 6
              i32.add
              local.get 0
              i32.const 2
              i32.and
              br_if 0 (;@5;)
              drop
              local.get 2
              i32.load offset=16
            end
            local.get 7
            i32.const 65533
            local.get 6
            i32.const 4
            i32.add
            call $fn_2009
            local.get 6
            i32.load offset=4
          else
            local.get 0
          end
          i32.const 0
          i32.le_s
          if  ;; label = @4
            local.get 3
            local.get 8
            local.get 6
            i32.load offset=8
            local.get 3
            i32.load
            i32.load offset=8
            call_indirect (type 4)
            local.get 3
            local.get 3
            i32.load
            i32.load offset=16
            call_indirect (type 0)
            local.get 4
            i32.const 15
            i32.eq
            br_if 1 (;@3;)
            br 2 (;@2;)
          end
          local.get 4
          i32.const 15
          i32.ne
          br_if 1 (;@2;)
        end
        local.get 8
        call $fn_214
      end
      local.get 6
      i32.const 1040
      i32.add
      global.set 0
      local.get 2
      call $fn_268
      drop
      local.get 9
      call $fn_268
      drop
    end
    local.get 1
    i32.const 144
    i32.add
    global.set 0)
  ;; Function 8846
  ;; Initial table slot: 153
  (func $fn_8846 (type 6) (param i32 i32 i32 i32)
    (local v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 i32 i32 i32 i32 i32 i32 f32 f32 f32)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      local.get 1
      i32.load16_u
      local.tee 27
      i16x8.splat
      local.get 1
      local.get 2
      i32.add
      local.tee 28
      i32.load16_u
      local.tee 26
      i16x8.replace_lane 1
      local.tee 5
      v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
      v128.and
      local.tee 4
      v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
      i16x8.gt_u
      i32x4.extend_low_i16x8_s
      v128.bitselect
      local.get 5
      i32x4.extend_low_i16x8_s
      v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
      v128.and
      v128.or
      local.get 27
      i32.const 32767
      i32.and
      f32.convert_i32_u
      f32x4.splat
      local.get 26
      i32.const 32767
      i32.and
      f32.convert_i32_u
      f32x4.replace_lane 1
      v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
      f32x4.mul
      local.get 4
      i32x4.extend_low_i16x8_u
      i32.const 13
      i32x4.shl
      v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
      i32x4.add
      local.get 4
      v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
      i16x8.lt_u
      i32x4.extend_low_i16x8_s
      v128.bitselect
      v128.or
      local.tee 4
      f32x4.extract_lane 0
      local.get 4
      f32x4.extract_lane 1
      f32.add
      local.set 32
      block  ;; label = @2
        local.get 3
        i32.const 8
        i32.lt_u
        if  ;; label = @3
          i32.const 0
          local.set 27
          br 1 (;@2;)
        end
        local.get 0
        local.get 2
        local.get 1
        i32.const 2
        i32.add
        local.tee 2
        i32.add
        local.tee 27
        local.get 3
        i32.const 2
        i32.shl
        local.tee 26
        i32.add
        i32.lt_u
        local.get 27
        local.get 0
        local.get 3
        i32.const 1
        i32.shl
        i32.add
        local.tee 29
        i32.lt_u
        i32.and
        if  ;; label = @3
          i32.const 0
          local.set 27
          br 1 (;@2;)
        end
        local.get 2
        local.get 29
        i32.lt_u
        local.get 0
        local.get 2
        local.get 26
        i32.add
        i32.lt_u
        i32.and
        if  ;; label = @3
          i32.const 0
          local.set 27
          br 1 (;@2;)
        end
        local.get 28
        i32.const 2
        i32.add
        local.set 26
        local.get 1
        i32.const 2
        i32.add
        local.set 29
        local.get 28
        local.get 3
        i32.const 2147483640
        i32.and
        local.tee 27
        i32.const 2
        i32.shl
        local.tee 2
        i32.add
        local.set 28
        local.get 1
        local.get 2
        i32.add
        local.set 1
        local.get 32
        f32x4.splat
        local.set 5
        i32.const 0
        local.set 2
        loop  ;; label = @3
          local.get 0
          local.get 2
          i32.const 1
          i32.shl
          i32.add
          local.get 5
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 29
          local.get 2
          i32.const 2
          i32.shl
          local.tee 30
          i32.add
          local.tee 31
          v128.load align=2
          local.tee 4
          local.get 31
          v128.load offset=16 align=2
          local.tee 7
          i8x16.shuffle 2 3 6 7 10 11 14 15 18 19 22 23 26 27 30 31
          local.tee 8
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 11
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          local.tee 16
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 8
          i32x4.extend_low_i16x8_s
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 4
          i16x8.extract_lane_u 1
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 4
          i16x8.extract_lane_u 3
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 1
          local.get 4
          i16x8.extract_lane_u 5
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 2
          local.get 4
          i16x8.extract_lane_u 7
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 3
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 11
          i32x4.extend_low_i16x8_u
          i32.const 13
          i32x4.shl
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 11
          v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
          i16x8.lt_u
          local.tee 17
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 26
          local.get 30
          i32.add
          local.tee 30
          v128.load align=2
          local.tee 5
          local.get 30
          v128.load offset=16 align=2
          local.tee 9
          i8x16.shuffle 2 3 6 7 10 11 14 15 18 19 22 23 26 27 30 31
          local.tee 10
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 12
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          local.tee 18
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 10
          i32x4.extend_low_i16x8_s
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 5
          i16x8.extract_lane_u 1
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 5
          i16x8.extract_lane_u 3
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 1
          local.get 5
          i16x8.extract_lane_u 5
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 2
          local.get 5
          i16x8.extract_lane_u 7
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 3
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 12
          i32x4.extend_low_i16x8_u
          i32.const 13
          i32x4.shl
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 12
          v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
          i16x8.lt_u
          local.tee 19
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          f32x4.add
          local.tee 15
          i8x16.shuffle 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 4
          local.get 7
          i8x16.shuffle 0 1 4 5 8 9 12 13 16 17 20 21 24 25 28 29
          local.tee 6
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 13
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          local.tee 20
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 6
          i32x4.extend_low_i16x8_s
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 4
          i16x8.extract_lane_u 0
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 4
          i16x8.extract_lane_u 2
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 1
          local.get 4
          i16x8.extract_lane_u 4
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 2
          local.get 4
          i16x8.extract_lane_u 6
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 3
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 13
          i32x4.extend_low_i16x8_u
          i32.const 13
          i32x4.shl
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 13
          v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
          i16x8.lt_u
          local.tee 21
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          local.tee 4
          local.get 4
          f32x4.add
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 5
          local.get 9
          i8x16.shuffle 0 1 4 5 8 9 12 13 16 17 20 21 24 25 28 29
          local.tee 4
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 14
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          local.tee 22
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 4
          i32x4.extend_low_i16x8_s
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 5
          i16x8.extract_lane_u 0
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 5
          i16x8.extract_lane_u 2
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 1
          local.get 5
          i16x8.extract_lane_u 4
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 2
          local.get 5
          i16x8.extract_lane_u 6
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 3
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 14
          i32x4.extend_low_i16x8_u
          i32.const 13
          i32x4.shl
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 14
          v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
          i16x8.lt_u
          local.tee 23
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          local.tee 5
          f32x4.add
          local.get 5
          f32x4.add
          f32x4.add
          local.get 15
          f32x4.add
          v128.const i32x4 0x3e000000 0x3e000000 0x3e000000 0x3e000000
          f32x4.mul
          local.tee 5
          f32x4.abs
          v128.const i32x4 0x47800000 0x47800000 0x47800000 0x47800000
          i32x4.min_u
          local.tee 24
          v128.const i32x4 0x46000000 0x46000000 0x46000000 0x46000000
          f32x4.mul
          v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
          f32x4.pmax
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.and
          local.tee 25
          i32.const 13
          i32x4.shr_u
          local.get 24
          local.get 25
          f32x4.add
          i32x4.add
          v128.const i32x4 0x00000800 0x00000800 0x00000800 0x00000800
          i32x4.add
          local.get 5
          i32.const 16
          i32x4.shr_u
          v128.const i32x4 0x00008000 0x00008000 0x00008000 0x00008000
          v128.and
          v128.or
          v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
          v128.and
          local.get 15
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 16
          i32x4.extend_high_i16x8_s
          v128.bitselect
          local.get 7
          local.get 4
          i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_s
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 8
          i16x8.extract_lane_u 4
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 8
          i16x8.extract_lane_u 5
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 1
          local.get 8
          i16x8.extract_lane_u 6
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 2
          local.get 7
          i16x8.extract_lane_u 7
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 3
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 11
          i32x4.extend_high_i16x8_u
          i32.const 13
          i32x4.shl
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 17
          i32x4.extend_high_i16x8_s
          v128.bitselect
          v128.or
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 18
          i32x4.extend_high_i16x8_s
          v128.bitselect
          local.get 9
          local.get 4
          i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_s
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 10
          i16x8.extract_lane_u 4
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 10
          i16x8.extract_lane_u 5
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 1
          local.get 10
          i16x8.extract_lane_u 6
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 2
          local.get 9
          i16x8.extract_lane_u 7
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 3
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 12
          i32x4.extend_high_i16x8_u
          i32.const 13
          i32x4.shl
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 19
          i32x4.extend_high_i16x8_s
          v128.bitselect
          v128.or
          f32x4.add
          local.tee 5
          i8x16.shuffle 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 20
          i32x4.extend_high_i16x8_s
          v128.bitselect
          local.get 7
          local.get 4
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_s
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 6
          i16x8.extract_lane_u 4
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 6
          i16x8.extract_lane_u 5
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 1
          local.get 6
          i16x8.extract_lane_u 6
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 2
          local.get 6
          i16x8.extract_lane_u 7
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 3
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 13
          i32x4.extend_high_i16x8_u
          i32.const 13
          i32x4.shl
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 21
          i32x4.extend_high_i16x8_s
          v128.bitselect
          v128.or
          local.tee 6
          local.get 6
          f32x4.add
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 22
          i32x4.extend_high_i16x8_s
          v128.bitselect
          local.get 9
          local.get 4
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_s
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 4
          i16x8.extract_lane_u 4
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 4
          i16x8.extract_lane_u 5
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 1
          local.get 4
          i16x8.extract_lane_u 6
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 2
          local.get 4
          i16x8.extract_lane_u 7
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 3
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 14
          i32x4.extend_high_i16x8_u
          i32.const 13
          i32x4.shl
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 23
          i32x4.extend_high_i16x8_s
          v128.bitselect
          v128.or
          local.tee 4
          f32x4.add
          local.get 4
          f32x4.add
          f32x4.add
          local.get 5
          f32x4.add
          v128.const i32x4 0x3e000000 0x3e000000 0x3e000000 0x3e000000
          f32x4.mul
          local.tee 4
          f32x4.abs
          v128.const i32x4 0x47800000 0x47800000 0x47800000 0x47800000
          i32x4.min_u
          local.tee 6
          v128.const i32x4 0x46000000 0x46000000 0x46000000 0x46000000
          f32x4.mul
          v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
          f32x4.pmax
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.and
          local.tee 7
          i32.const 13
          i32x4.shr_u
          local.get 6
          local.get 7
          f32x4.add
          i32x4.add
          v128.const i32x4 0x00000800 0x00000800 0x00000800 0x00000800
          i32x4.add
          local.get 4
          i32.const 16
          i32x4.shr_u
          v128.const i32x4 0x00008000 0x00008000 0x00008000 0x00008000
          v128.and
          v128.or
          v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
          v128.and
          i16x8.narrow_i32x4_u
          v128.store align=2
          local.get 2
          i32.const 8
          i32.add
          local.tee 2
          local.get 27
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 3
        local.get 27
        i32.eq
        br_if 1 (;@1;)
        local.get 5
        f32x4.extract_lane 3
        local.set 32
      end
      loop  ;; label = @2
        local.get 0
        local.get 27
        i32.const 1
        i32.shl
        i32.add
        f32.const 0x1p-1 (;=0.5;)
        i32.const 1199570944
        local.get 32
        i32.const 2139095040
        i32.const 0
        local.get 1
        i32.load16_s offset=2
        local.tee 26
        i32.const 32767
        i32.and
        local.tee 2
        i32.const 31743
        i32.gt_u
        select
        local.get 26
        i32.const -2147483648
        i32.and
        i32.or
        local.get 2
        f32.convert_i32_u
        f32.const 0x1p-24 (;=5.96046e-08;)
        f32.mul
        i32.reinterpret_f32
        local.get 2
        i32.const 13
        i32.shl
        i32.const 939524096
        i32.add
        local.get 2
        i32.const 1024
        i32.lt_u
        select
        i32.or
        f32.reinterpret_i32
        local.tee 32
        local.get 32
        f32.add
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        local.get 28
        v128.load32_zero offset=2 align=2
        local.tee 4
        v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
        v128.and
        local.tee 5
        v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
        i16x8.gt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        local.get 4
        i32x4.extend_low_i16x8_s
        v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
        v128.and
        v128.or
        local.get 4
        i16x8.extract_lane_u 0
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.splat
        local.get 4
        i16x8.extract_lane_u 1
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.replace_lane 1
        v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
        f32x4.mul
        local.get 5
        i32x4.extend_low_i16x8_u
        i32.const 13
        i32x4.shl
        v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
        i32x4.add
        local.get 5
        v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
        i16x8.lt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        v128.or
        local.tee 4
        f32x4.extract_lane 0
        f32.add
        f32x4.splat
        i32.const 2139095040
        i32.const 0
        local.get 1
        i32.load16_s offset=4
        local.tee 26
        i32.const 32767
        i32.and
        local.tee 2
        i32.const 31743
        i32.gt_u
        select
        local.get 26
        i32.const -2147483648
        i32.and
        i32.or
        local.get 2
        f32.convert_i32_u
        f32.const 0x1p-24 (;=5.96046e-08;)
        f32.mul
        i32.reinterpret_f32
        local.get 2
        i32.const 13
        i32.shl
        i32.const 939524096
        i32.add
        local.get 2
        i32.const 1024
        i32.lt_u
        select
        i32.or
        f32.reinterpret_i32
        f32x4.replace_lane 1
        local.get 4
        f32x4.add
        local.tee 4
        f32x4.extract_lane 0
        f32.add
        local.get 4
        f32x4.extract_lane 1
        local.tee 32
        f32.add
        f32.const 0x1p-3 (;=0.125;)
        f32.mul
        i32.reinterpret_f32
        local.tee 2
        i32.const 2147483647
        i32.and
        local.tee 26
        local.get 26
        i32.const 1199570944
        i32.ge_u
        select
        f32.reinterpret_i32
        local.tee 33
        f32.const 0x1p+13 (;=8192;)
        f32.mul
        local.tee 34
        local.get 34
        f32.const 0x1p-1 (;=0.5;)
        f32.lt
        select
        i32.reinterpret_f32
        i32.const 2139095040
        i32.and
        local.tee 26
        i32.const 13
        i32.shr_u
        local.get 33
        local.get 26
        f32.reinterpret_i32
        f32.add
        i32.reinterpret_f32
        i32.add
        i32.const 2048
        i32.add
        local.get 2
        i32.const 16
        i32.shr_u
        i32.const 32768
        i32.and
        i32.or
        i32.store16
        local.get 28
        i32.const 4
        i32.add
        local.set 28
        local.get 1
        i32.const 4
        i32.add
        local.set 1
        local.get 27
        i32.const 1
        i32.add
        local.tee 27
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8847
  ;; Initial table slot: 152
  (func $fn_8847 (type 6) (param i32 i32 i32 i32)
    (local v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 f32)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      local.get 1
      i32.load16_u
      local.tee 36
      i16x8.splat
      local.get 1
      local.get 2
      i32.add
      local.tee 38
      i32.load16_u
      local.tee 37
      i16x8.replace_lane 1
      local.tee 5
      v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
      v128.and
      local.tee 4
      v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
      i16x8.gt_u
      i32x4.extend_low_i16x8_s
      v128.bitselect
      local.get 5
      i32x4.extend_low_i16x8_s
      v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
      v128.and
      v128.or
      local.get 36
      i32.const 32767
      i32.and
      f32.convert_i32_u
      f32x4.splat
      local.get 37
      i32.const 32767
      i32.and
      f32.convert_i32_u
      f32x4.replace_lane 1
      v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
      f32x4.mul
      local.get 4
      i32x4.extend_low_i16x8_u
      i32.const 13
      i32x4.shl
      v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
      i32x4.add
      local.get 4
      v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
      i16x8.lt_u
      i32x4.extend_low_i16x8_s
      v128.bitselect
      v128.or
      local.tee 4
      f32x4.extract_lane 0
      local.get 4
      f32x4.extract_lane 1
      local.tee 43
      f32.add
      local.get 43
      f32.add
      i32.const 2139095040
      i32.const 0
      local.get 2
      local.get 38
      i32.add
      local.tee 37
      i32.load16_s
      local.tee 35
      i32.const 32767
      i32.and
      local.tee 36
      i32.const 31743
      i32.gt_u
      select
      local.get 35
      i32.const -2147483648
      i32.and
      i32.or
      local.get 36
      f32.convert_i32_u
      f32.const 0x1p-24 (;=5.96046e-08;)
      f32.mul
      i32.reinterpret_f32
      local.get 36
      i32.const 13
      i32.shl
      i32.const 939524096
      i32.add
      local.get 36
      i32.const 1024
      i32.lt_u
      select
      i32.or
      f32.reinterpret_i32
      f32.add
      local.set 43
      block  ;; label = @2
        local.get 3
        i32.const 8
        i32.lt_u
        if  ;; label = @3
          i32.const 0
          local.set 36
          br 1 (;@2;)
        end
        local.get 0
        local.get 1
        i32.const 2
        i32.add
        local.tee 36
        local.get 3
        i32.const 2
        i32.shl
        local.tee 39
        i32.add
        local.tee 40
        local.get 2
        i32.const 1
        i32.shl
        local.tee 41
        i32.add
        i32.lt_u
        local.get 0
        local.get 3
        i32.const 1
        i32.shl
        i32.add
        local.tee 35
        local.get 36
        local.get 41
        i32.add
        i32.gt_u
        i32.and
        if  ;; label = @3
          i32.const 0
          local.set 36
          br 1 (;@2;)
        end
        local.get 0
        local.get 2
        local.get 36
        i32.add
        local.tee 2
        local.get 39
        i32.add
        i32.lt_u
        local.get 2
        local.get 35
        i32.lt_u
        i32.and
        if  ;; label = @3
          i32.const 0
          local.set 36
          br 1 (;@2;)
        end
        local.get 0
        local.get 40
        i32.lt_u
        local.get 35
        local.get 36
        i32.gt_u
        i32.and
        if  ;; label = @3
          i32.const 0
          local.set 36
          br 1 (;@2;)
        end
        local.get 37
        i32.const 2
        i32.add
        local.set 39
        local.get 38
        i32.const 2
        i32.add
        local.set 40
        local.get 1
        i32.const 2
        i32.add
        local.set 41
        local.get 38
        local.get 3
        i32.const 2147483640
        i32.and
        local.tee 36
        i32.const 2
        i32.shl
        local.tee 2
        i32.add
        local.set 38
        local.get 2
        local.get 37
        i32.add
        local.set 37
        local.get 1
        local.get 2
        i32.add
        local.set 1
        local.get 43
        f32x4.splat
        local.set 6
        i32.const 0
        local.set 2
        loop  ;; label = @3
          local.get 0
          local.get 2
          i32.const 1
          i32.shl
          i32.add
          local.get 6
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 41
          local.get 2
          i32.const 2
          i32.shl
          local.tee 35
          i32.add
          local.tee 42
          v128.load align=2
          local.tee 4
          local.get 42
          v128.load offset=16 align=2
          local.tee 8
          i8x16.shuffle 2 3 6 7 10 11 14 15 18 19 22 23 26 27 30 31
          local.tee 9
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 14
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          local.tee 21
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 9
          i32x4.extend_low_i16x8_s
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 4
          i16x8.extract_lane_u 1
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 4
          i16x8.extract_lane_u 3
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 1
          local.get 4
          i16x8.extract_lane_u 5
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 2
          local.get 4
          i16x8.extract_lane_u 7
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 3
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 14
          i32x4.extend_low_i16x8_u
          i32.const 13
          i32x4.shl
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 14
          v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
          i16x8.lt_u
          local.tee 22
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 35
          local.get 40
          i32.add
          local.tee 42
          v128.load align=2
          local.tee 5
          local.get 42
          v128.load offset=16 align=2
          local.tee 10
          i8x16.shuffle 2 3 6 7 10 11 14 15 18 19 22 23 26 27 30 31
          local.tee 11
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 15
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          local.tee 23
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 11
          i32x4.extend_low_i16x8_s
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 5
          i16x8.extract_lane_u 1
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 5
          i16x8.extract_lane_u 3
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 1
          local.get 5
          i16x8.extract_lane_u 5
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 2
          local.get 5
          i16x8.extract_lane_u 7
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 3
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 15
          i32x4.extend_low_i16x8_u
          i32.const 13
          i32x4.shl
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 15
          v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
          i16x8.lt_u
          local.tee 24
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          local.tee 6
          f32x4.add
          local.get 6
          f32x4.add
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 35
          local.get 39
          i32.add
          local.tee 35
          v128.load align=2
          local.tee 6
          local.get 35
          v128.load offset=16 align=2
          local.tee 12
          i8x16.shuffle 2 3 6 7 10 11 14 15 18 19 22 23 26 27 30 31
          local.tee 13
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 16
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          local.tee 25
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 13
          i32x4.extend_low_i16x8_s
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 6
          i16x8.extract_lane_u 1
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 6
          i16x8.extract_lane_u 3
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 1
          local.get 6
          i16x8.extract_lane_u 5
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 2
          local.get 6
          i16x8.extract_lane_u 7
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 3
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 16
          i32x4.extend_low_i16x8_u
          i32.const 13
          i32x4.shl
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 16
          v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
          i16x8.lt_u
          local.tee 26
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          f32x4.add
          local.tee 20
          i8x16.shuffle 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 4
          local.get 8
          i8x16.shuffle 0 1 4 5 8 9 12 13 16 17 20 21 24 25 28 29
          local.tee 7
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 17
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          local.tee 27
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 7
          i32x4.extend_low_i16x8_s
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 4
          i16x8.extract_lane_u 0
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 4
          i16x8.extract_lane_u 2
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 1
          local.get 4
          i16x8.extract_lane_u 4
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 2
          local.get 4
          i16x8.extract_lane_u 6
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 3
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 17
          i32x4.extend_low_i16x8_u
          i32.const 13
          i32x4.shl
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 17
          v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
          i16x8.lt_u
          local.tee 28
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 5
          local.get 10
          i8x16.shuffle 0 1 4 5 8 9 12 13 16 17 20 21 24 25 28 29
          local.tee 4
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 18
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          local.tee 29
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 4
          i32x4.extend_low_i16x8_s
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 5
          i16x8.extract_lane_u 0
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 5
          i16x8.extract_lane_u 2
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 1
          local.get 5
          i16x8.extract_lane_u 4
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 2
          local.get 5
          i16x8.extract_lane_u 6
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 3
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 18
          i32x4.extend_low_i16x8_u
          i32.const 13
          i32x4.shl
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 18
          v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
          i16x8.lt_u
          local.tee 30
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          local.tee 5
          f32x4.add
          local.get 5
          f32x4.add
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 6
          local.get 12
          i8x16.shuffle 0 1 4 5 8 9 12 13 16 17 20 21 24 25 28 29
          local.tee 5
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 19
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          local.tee 31
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 5
          i32x4.extend_low_i16x8_s
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 6
          i16x8.extract_lane_u 0
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 6
          i16x8.extract_lane_u 2
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 1
          local.get 6
          i16x8.extract_lane_u 4
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 2
          local.get 6
          i16x8.extract_lane_u 6
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 3
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 19
          i32x4.extend_low_i16x8_u
          i32.const 13
          i32x4.shl
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 19
          v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
          i16x8.lt_u
          local.tee 32
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          f32x4.add
          local.tee 6
          local.get 6
          f32x4.add
          f32x4.add
          local.get 20
          f32x4.add
          v128.const i32x4 0x3d800000 0x3d800000 0x3d800000 0x3d800000
          f32x4.mul
          local.tee 6
          f32x4.abs
          v128.const i32x4 0x47800000 0x47800000 0x47800000 0x47800000
          i32x4.min_u
          local.tee 33
          v128.const i32x4 0x46000000 0x46000000 0x46000000 0x46000000
          f32x4.mul
          v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
          f32x4.pmax
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.and
          local.tee 34
          i32.const 13
          i32x4.shr_u
          local.get 33
          local.get 34
          f32x4.add
          i32x4.add
          v128.const i32x4 0x00000800 0x00000800 0x00000800 0x00000800
          i32x4.add
          local.get 6
          i32.const 16
          i32x4.shr_u
          v128.const i32x4 0x00008000 0x00008000 0x00008000 0x00008000
          v128.and
          v128.or
          v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
          v128.and
          local.get 20
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 21
          i32x4.extend_high_i16x8_s
          v128.bitselect
          local.get 8
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_s
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 9
          i16x8.extract_lane_u 4
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 9
          i16x8.extract_lane_u 5
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 1
          local.get 9
          i16x8.extract_lane_u 6
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 2
          local.get 8
          i16x8.extract_lane_u 7
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 3
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 14
          i32x4.extend_high_i16x8_u
          i32.const 13
          i32x4.shl
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 22
          i32x4.extend_high_i16x8_s
          v128.bitselect
          v128.or
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 23
          i32x4.extend_high_i16x8_s
          v128.bitselect
          local.get 10
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_s
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 11
          i16x8.extract_lane_u 4
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 11
          i16x8.extract_lane_u 5
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 1
          local.get 11
          i16x8.extract_lane_u 6
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 2
          local.get 10
          i16x8.extract_lane_u 7
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 3
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 15
          i32x4.extend_high_i16x8_u
          i32.const 13
          i32x4.shl
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 24
          i32x4.extend_high_i16x8_s
          v128.bitselect
          v128.or
          local.tee 6
          f32x4.add
          local.get 6
          f32x4.add
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 25
          i32x4.extend_high_i16x8_s
          v128.bitselect
          local.get 12
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_s
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 13
          i16x8.extract_lane_u 4
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 13
          i16x8.extract_lane_u 5
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 1
          local.get 13
          i16x8.extract_lane_u 6
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 2
          local.get 12
          i16x8.extract_lane_u 7
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 3
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 16
          i32x4.extend_high_i16x8_u
          i32.const 13
          i32x4.shl
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 26
          i32x4.extend_high_i16x8_s
          v128.bitselect
          v128.or
          f32x4.add
          local.tee 6
          i8x16.shuffle 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 27
          i32x4.extend_high_i16x8_s
          v128.bitselect
          local.get 8
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_s
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 7
          i16x8.extract_lane_u 4
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 7
          i16x8.extract_lane_u 5
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 1
          local.get 7
          i16x8.extract_lane_u 6
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 2
          local.get 7
          i16x8.extract_lane_u 7
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 3
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 17
          i32x4.extend_high_i16x8_u
          i32.const 13
          i32x4.shl
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 28
          i32x4.extend_high_i16x8_s
          v128.bitselect
          v128.or
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 29
          i32x4.extend_high_i16x8_s
          v128.bitselect
          local.get 10
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_s
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 4
          i16x8.extract_lane_u 4
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 4
          i16x8.extract_lane_u 5
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 1
          local.get 4
          i16x8.extract_lane_u 6
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 2
          local.get 4
          i16x8.extract_lane_u 7
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 3
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 18
          i32x4.extend_high_i16x8_u
          i32.const 13
          i32x4.shl
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 30
          i32x4.extend_high_i16x8_s
          v128.bitselect
          v128.or
          local.tee 4
          f32x4.add
          local.get 4
          f32x4.add
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 31
          i32x4.extend_high_i16x8_s
          v128.bitselect
          local.get 12
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_s
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 5
          i16x8.extract_lane_u 4
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 5
          i16x8.extract_lane_u 5
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 1
          local.get 5
          i16x8.extract_lane_u 6
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 2
          local.get 5
          i16x8.extract_lane_u 7
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 3
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 19
          i32x4.extend_high_i16x8_u
          i32.const 13
          i32x4.shl
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 32
          i32x4.extend_high_i16x8_s
          v128.bitselect
          v128.or
          f32x4.add
          local.tee 4
          local.get 4
          f32x4.add
          f32x4.add
          local.get 6
          f32x4.add
          v128.const i32x4 0x3d800000 0x3d800000 0x3d800000 0x3d800000
          f32x4.mul
          local.tee 4
          f32x4.abs
          v128.const i32x4 0x47800000 0x47800000 0x47800000 0x47800000
          i32x4.min_u
          local.tee 5
          v128.const i32x4 0x46000000 0x46000000 0x46000000 0x46000000
          f32x4.mul
          v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
          f32x4.pmax
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.and
          local.tee 7
          i32.const 13
          i32x4.shr_u
          local.get 5
          local.get 7
          f32x4.add
          i32x4.add
          v128.const i32x4 0x00000800 0x00000800 0x00000800 0x00000800
          i32x4.add
          local.get 4
          i32.const 16
          i32x4.shr_u
          v128.const i32x4 0x00008000 0x00008000 0x00008000 0x00008000
          v128.and
          v128.or
          v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
          v128.and
          i16x8.narrow_i32x4_u
          v128.store align=2
          local.get 2
          i32.const 8
          i32.add
          local.tee 2
          local.get 36
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 3
        local.get 36
        i32.eq
        br_if 1 (;@1;)
        local.get 6
        f32x4.extract_lane 3
        local.set 43
      end
      loop  ;; label = @2
        local.get 0
        local.get 36
        i32.const 1
        i32.shl
        i32.add
        f32.const 0x1p-1 (;=0.5;)
        i32.const 1199570944
        local.get 43
        f32x4.splat
        i32.const 2139095040
        i32.const 0
        local.get 37
        i32.load16_s offset=4
        local.tee 35
        i32.const 32767
        i32.and
        local.tee 2
        i32.const 31743
        i32.gt_u
        select
        local.get 35
        i32.const -2147483648
        i32.and
        i32.or
        local.get 2
        f32.convert_i32_u
        f32.const 0x1p-24 (;=5.96046e-08;)
        f32.mul
        i32.reinterpret_f32
        local.get 2
        i32.const 13
        i32.shl
        i32.const 939524096
        i32.add
        local.get 2
        i32.const 1024
        i32.lt_u
        select
        i32.or
        f32.reinterpret_i32
        f32x4.replace_lane 1
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        local.get 1
        i32.load16_u offset=2
        local.tee 2
        i16x8.splat
        local.get 38
        i32.load16_u offset=2
        local.tee 35
        i16x8.replace_lane 1
        local.tee 5
        v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
        v128.and
        local.tee 4
        v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
        i16x8.gt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        local.get 5
        i32x4.extend_low_i16x8_s
        v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
        v128.and
        v128.or
        local.get 2
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.splat
        local.get 35
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.replace_lane 1
        v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
        f32x4.mul
        local.get 4
        i32x4.extend_low_i16x8_u
        i32.const 13
        i32x4.shl
        v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
        i32x4.add
        local.get 4
        v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
        i16x8.lt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        v128.or
        local.tee 4
        f32x4.extract_lane 0
        local.get 4
        f32x4.extract_lane 1
        local.tee 43
        f32.add
        local.get 43
        f32.add
        f32x4.splat
        i32.const 2139095040
        i32.const 0
        local.get 1
        i32.load16_s offset=4
        local.tee 35
        i32.const 32767
        i32.and
        local.tee 2
        i32.const 31743
        i32.gt_u
        select
        local.get 35
        i32.const -2147483648
        i32.and
        i32.or
        local.get 2
        f32.convert_i32_u
        f32.const 0x1p-24 (;=5.96046e-08;)
        f32.mul
        i32.reinterpret_f32
        local.get 2
        i32.const 13
        i32.shl
        i32.const 939524096
        i32.add
        local.get 2
        i32.const 1024
        i32.lt_u
        select
        i32.or
        f32.reinterpret_i32
        f32x4.replace_lane 1
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        local.get 37
        i32.load16_u offset=2
        local.tee 2
        i16x8.splat
        local.get 38
        i32.load16_u offset=4
        local.tee 35
        i16x8.replace_lane 1
        local.tee 5
        v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
        v128.and
        local.tee 4
        v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
        i16x8.gt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        local.get 5
        i32x4.extend_low_i16x8_s
        v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
        v128.and
        v128.or
        local.get 2
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.splat
        local.get 35
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.replace_lane 1
        v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
        f32x4.mul
        local.get 4
        i32x4.extend_low_i16x8_u
        i32.const 13
        i32x4.shl
        v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
        i32x4.add
        local.get 4
        v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
        i16x8.lt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        v128.or
        local.tee 4
        f32x4.add
        local.tee 5
        local.get 4
        f32.const 0x1p+1 (;=2;)
        f32x4.replace_lane 0
        f32x4.mul
        local.get 5
        local.get 4
        f32x4.add
        i8x16.shuffle 0 1 2 3 20 21 22 23 0 1 2 3 0 1 2 3
        f32x4.add
        local.tee 4
        f32x4.extract_lane 0
        local.get 4
        f32x4.extract_lane 1
        local.tee 43
        f32.add
        f32.const 0x1p-4 (;=0.0625;)
        f32.mul
        i32.reinterpret_f32
        local.tee 2
        i32.const 2147483647
        i32.and
        local.tee 35
        local.get 35
        i32.const 1199570944
        i32.ge_u
        select
        f32.reinterpret_i32
        local.tee 44
        f32.const 0x1p+13 (;=8192;)
        f32.mul
        local.tee 45
        local.get 45
        f32.const 0x1p-1 (;=0.5;)
        f32.lt
        select
        i32.reinterpret_f32
        i32.const 2139095040
        i32.and
        local.tee 35
        i32.const 13
        i32.shr_u
        local.get 44
        local.get 35
        f32.reinterpret_i32
        f32.add
        i32.reinterpret_f32
        i32.add
        i32.const 2048
        i32.add
        local.get 2
        i32.const 16
        i32.shr_u
        i32.const 32768
        i32.and
        i32.or
        i32.store16
        local.get 37
        i32.const 4
        i32.add
        local.set 37
        local.get 38
        i32.const 4
        i32.add
        local.set 38
        local.get 1
        i32.const 4
        i32.add
        local.set 1
        local.get 36
        i32.const 1
        i32.add
        local.tee 36
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8848
  ;; Initial table slot: 3955
  (func $fn_8848 (type 3) (param i32 i32) (result i32)
    local.get 1
    i32.const -2147483648
    i32.and)
  ;; Function 8849
  ;; Public source: icu::Normalizer2Impl::~Normalizer2Impl() | match: exact
  ;; Initial table slot: 3957
  (func $fn_8849 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.const 1818552
    i32.store
    local.get 0
    i32.load offset=52
    local.tee 1
    if  ;; label = @1
      local.get 1
      i32.load
      call $fn_2423
      local.get 1
      i32.load offset=4
      call $fn_214
      local.get 1
      i32.const 8
      i32.add
      call $fn_819
      drop
      local.get 1
      call $fn_222
    end
    local.get 0
    call $fn_222)
  ;; Function 8850
  ;; Public source: void (anonymous namespace)::downsample_1_2<(anonymous namespace)::ColorTypeFilter_1010102>(void*, void const*, unsigned long, int) | src/core/SkMipmapHQDownSampler.cpp | match: exact
  ;; Initial table slot: 151
  (func $fn_8850 (type 6) (param i32 i32 i32 i32)
    (local v128 v128 i32 i32 i32 i32 i32 i32 i64)
    local.get 3
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 1
      local.get 2
      i32.add
      local.set 6
      block  ;; label = @2
        local.get 3
        i32.const 4
        i32.le_u
        br_if 0 (;@2;)
        local.get 0
        local.get 2
        local.get 1
        local.get 3
        i32.const 3
        i32.shl
        i32.add
        i32.const 4
        i32.sub
        local.tee 2
        i32.add
        i32.lt_u
        local.get 6
        local.get 0
        local.get 3
        i32.const 2
        i32.shl
        i32.add
        local.tee 8
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 0
        local.get 2
        i32.lt_u
        local.get 1
        local.get 8
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 6
        local.get 3
        local.get 3
        i32.const 3
        i32.and
        local.tee 2
        i32.const 4
        local.get 2
        select
        i32.sub
        local.tee 7
        i32.const 3
        i32.shl
        local.tee 2
        i32.add
        local.get 1
        local.get 2
        i32.add
        i32.const 0
        local.set 2
        loop  ;; label = @3
          local.get 0
          local.get 2
          i32.const 2
          i32.shl
          i32.add
          local.get 6
          local.get 2
          i32.const 3
          i32.shl
          local.tee 9
          i32.add
          local.tee 11
          v128.load align=4
          local.get 5
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i64x2.extend_low_i32x4_u
          local.tee 4
          i32.const 10
          i64x2.shl
          v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
          local.tee 5
          v128.and
          local.get 4
          v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
          v128.and
          v128.or
          local.get 4
          i32.const 20
          i64x2.shl
          v128.const i32x4 0x00000000 0x0003ff00 0x00000000 0x0003ff00
          v128.and
          v128.or
          local.get 4
          i32.const 30
          i64x2.shl
          v128.const i32x4 0x00000000 0x30000000 0x00000000 0x30000000
          v128.and
          v128.or
          local.get 1
          local.get 9
          i32.add
          local.tee 9
          v128.load align=4
          v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i64x2.extend_low_i32x4_u
          local.tee 4
          i32.const 10
          i64x2.shl
          v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
          v128.and
          local.get 4
          v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
          v128.and
          v128.or
          local.get 4
          i32.const 20
          i64x2.shl
          v128.const i32x4 0x00000000 0x0003ff00 0x00000000 0x0003ff00
          v128.and
          v128.or
          local.get 4
          i32.const 30
          i64x2.shl
          v128.const i32x4 0x00000000 0x30000000 0x00000000 0x30000000
          v128.and
          v128.or
          i64x2.add
          local.tee 4
          i32.const 11
          i64x2.shr_u
          v128.const i32x4 0x000ffc00 0x00000000 0x000ffc00 0x00000000
          v128.and
          local.get 4
          i32.const 1
          i64x2.shr_u
          v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
          v128.and
          v128.or
          local.get 4
          i32.const 21
          i64x2.shr_u
          v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
          v128.and
          v128.or
          local.get 4
          i32.const 31
          i64x2.shr_u
          v128.const i32x4 0xc0000000 0x00000000 0xc0000000 0x00000000
          v128.and
          v128.or
          local.get 11
          v128.load offset=16 align=4
          v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i64x2.extend_low_i32x4_u
          local.tee 4
          i32.const 10
          i64x2.shl
          v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
          v128.and
          local.get 4
          v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
          v128.and
          v128.or
          local.get 4
          i32.const 20
          i64x2.shl
          v128.const i32x4 0x00000000 0x0003ff00 0x00000000 0x0003ff00
          v128.and
          v128.or
          local.get 4
          i32.const 30
          i64x2.shl
          v128.const i32x4 0x00000000 0x30000000 0x00000000 0x30000000
          v128.and
          v128.or
          local.get 9
          v128.load offset=16 align=4
          v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i64x2.extend_low_i32x4_u
          local.tee 4
          i32.const 10
          i64x2.shl
          v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
          v128.and
          local.get 4
          v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
          v128.and
          v128.or
          local.get 4
          i32.const 20
          i64x2.shl
          v128.const i32x4 0x00000000 0x0003ff00 0x00000000 0x0003ff00
          v128.and
          v128.or
          local.get 4
          i32.const 30
          i64x2.shl
          v128.const i32x4 0x00000000 0x30000000 0x00000000 0x30000000
          v128.and
          v128.or
          i64x2.add
          local.tee 4
          i32.const 11
          i64x2.shr_u
          v128.const i32x4 0x000ffc00 0x00000000 0x000ffc00 0x00000000
          v128.and
          local.get 4
          i32.const 1
          i64x2.shr_u
          v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
          v128.and
          v128.or
          local.get 4
          i32.const 21
          i64x2.shr_u
          v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
          v128.and
          v128.or
          local.get 4
          i32.const 31
          i64x2.shr_u
          v128.const i32x4 0xc0000000 0x00000000 0xc0000000 0x00000000
          v128.and
          v128.or
          i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
          v128.store align=4
          local.get 2
          i32.const 4
          i32.add
          local.tee 2
          local.get 7
          i32.ne
          br_if 0 (;@3;)
        end
        local.set 1
        local.set 6
      end
      loop  ;; label = @2
        local.get 0
        local.get 7
        i32.const 2
        i32.shl
        i32.add
        local.get 1
        local.get 6
        v128.load32_zero
        v128.load32_lane 1
        i64x2.extend_low_i32x4_u
        local.tee 4
        i32.const 10
        i64x2.shl
        v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
        v128.and
        local.get 4
        v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
        v128.and
        v128.or
        local.get 4
        i32.const 20
        i64x2.shl
        v128.const i32x4 0x00000000 0x0003ff00 0x00000000 0x0003ff00
        v128.and
        v128.or
        local.get 4
        i32.const 30
        i64x2.shl
        v128.const i32x4 0x00000000 0x30000000 0x00000000 0x30000000
        v128.and
        v128.or
        local.tee 4
        i64x2.extract_lane 0
        local.get 4
        i64x2.extract_lane 1
        i64.add
        local.tee 12
        i64.const 11
        i64.shr_u
        i64.const 1047552
        i64.and
        local.get 12
        i64.const 1
        i64.shr_u
        i64.const 1023
        i64.and
        i64.or
        local.get 12
        i64.const 21
        i64.shr_u
        i64.const 1072693248
        i64.and
        i64.or
        local.get 12
        i64.const 31
        i64.shr_u
        i64.const 3221225472
        i64.and
        i64.or
        i64.store32
        local.get 6
        i32.const 8
        i32.add
        local.set 6
        local.get 1
        i32.const 8
        i32.add
        local.set 1
        local.get 7
        i32.const 1
        i32.add
        local.tee 7
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8851
  ;; Public source: void (anonymous namespace)::downsample_1_3<(anonymous namespace)::ColorTypeFilter_1010102>(void*, void const*, unsigned long, int) | src/core/SkMipmapHQDownSampler.cpp | match: exact
  ;; Initial table slot: 150
  (func $fn_8851 (type 6) (param i32 i32 i32 i32)
    (local v128 v128 i64 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 3
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 1
      local.get 2
      i32.add
      local.tee 7
      local.get 2
      i32.add
      local.set 8
      block  ;; label = @2
        local.get 3
        i32.const 8
        i32.le_u
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        local.get 3
        i32.const 3
        i32.shl
        i32.add
        i32.const 4
        i32.sub
        local.tee 10
        local.get 2
        i32.const 1
        i32.shl
        i32.add
        i32.lt_u
        local.get 8
        local.get 0
        local.get 3
        i32.const 2
        i32.shl
        i32.add
        local.tee 11
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 7
        local.get 11
        i32.lt_u
        local.get 0
        local.get 2
        local.get 10
        i32.add
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 0
        local.get 10
        i32.lt_u
        local.get 1
        local.get 11
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 7
        local.get 3
        local.get 3
        i32.const 3
        i32.and
        local.tee 2
        i32.const 4
        local.get 2
        select
        i32.sub
        local.tee 9
        i32.const 3
        i32.shl
        local.tee 2
        i32.add
        local.get 2
        local.get 8
        i32.add
        local.get 1
        local.get 2
        i32.add
        i32.const 0
        local.set 2
        loop  ;; label = @3
          local.get 0
          local.get 2
          i32.const 2
          i32.shl
          i32.add
          local.get 1
          local.get 2
          i32.const 3
          i32.shl
          local.tee 12
          i32.add
          local.tee 14
          v128.load align=4
          local.get 5
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i64x2.extend_low_i32x4_u
          local.tee 4
          i32.const 20
          i64x2.shl
          v128.const i32x4 0x00000000 0x0003ff00 0x00000000 0x0003ff00
          v128.and
          local.get 4
          v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
          local.tee 5
          v128.and
          v128.or
          local.get 4
          i32.const 30
          i64x2.shl
          v128.const i32x4 0x00000000 0x30000000 0x00000000 0x30000000
          v128.and
          v128.or
          local.get 4
          i32.const 10
          i64x2.shl
          v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
          v128.and
          v128.or
          local.get 7
          local.get 12
          i32.add
          local.tee 15
          v128.load align=4
          v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i64x2.extend_low_i32x4_u
          local.tee 4
          i32.const 10
          i64x2.shl
          v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
          v128.and
          local.get 4
          v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
          v128.and
          v128.or
          local.get 4
          i32.const 20
          i64x2.shl
          v128.const i32x4 0x00000000 0x0003ff00 0x00000000 0x0003ff00
          v128.and
          v128.or
          local.get 4
          i32.const 30
          i64x2.shl
          v128.const i32x4 0x00000000 0x30000000 0x00000000 0x30000000
          v128.and
          v128.or
          i32.const 1
          i64x2.shl
          i64x2.add
          local.get 8
          local.get 12
          i32.add
          local.tee 12
          v128.load align=4
          v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i64x2.extend_low_i32x4_u
          local.tee 4
          i32.const 10
          i64x2.shl
          v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
          v128.and
          local.get 4
          v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
          v128.and
          v128.or
          local.get 4
          i32.const 20
          i64x2.shl
          v128.const i32x4 0x00000000 0x0003ff00 0x00000000 0x0003ff00
          v128.and
          v128.or
          local.get 4
          i32.const 30
          i64x2.shl
          v128.const i32x4 0x00000000 0x30000000 0x00000000 0x30000000
          v128.and
          v128.or
          i64x2.add
          local.tee 4
          i32.const 12
          i64x2.shr_u
          v128.const i32x4 0x000ffc00 0x00000000 0x000ffc00 0x00000000
          v128.and
          local.get 4
          i32.const 2
          i64x2.shr_u
          v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
          v128.and
          v128.or
          local.get 4
          i32.const 22
          i64x2.shr_u
          v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
          v128.and
          v128.or
          local.get 4
          i32.const 32
          i64x2.shr_u
          v128.const i32x4 0xc0000000 0x00000000 0xc0000000 0x00000000
          v128.and
          v128.or
          local.get 14
          v128.load offset=16 align=4
          v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i64x2.extend_low_i32x4_u
          local.tee 4
          i32.const 20
          i64x2.shl
          v128.const i32x4 0x00000000 0x0003ff00 0x00000000 0x0003ff00
          v128.and
          local.get 4
          v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
          v128.and
          v128.or
          local.get 4
          i32.const 30
          i64x2.shl
          v128.const i32x4 0x00000000 0x30000000 0x00000000 0x30000000
          v128.and
          v128.or
          local.get 4
          i32.const 10
          i64x2.shl
          v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
          v128.and
          v128.or
          local.get 15
          v128.load offset=16 align=4
          v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i64x2.extend_low_i32x4_u
          local.tee 4
          i32.const 10
          i64x2.shl
          v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
          v128.and
          local.get 4
          v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
          v128.and
          v128.or
          local.get 4
          i32.const 20
          i64x2.shl
          v128.const i32x4 0x00000000 0x0003ff00 0x00000000 0x0003ff00
          v128.and
          v128.or
          local.get 4
          i32.const 30
          i64x2.shl
          v128.const i32x4 0x00000000 0x30000000 0x00000000 0x30000000
          v128.and
          v128.or
          i32.const 1
          i64x2.shl
          i64x2.add
          local.get 12
          v128.load offset=16 align=4
          v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i64x2.extend_low_i32x4_u
          local.tee 4
          i32.const 10
          i64x2.shl
          v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
          v128.and
          local.get 4
          v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
          v128.and
          v128.or
          local.get 4
          i32.const 20
          i64x2.shl
          v128.const i32x4 0x00000000 0x0003ff00 0x00000000 0x0003ff00
          v128.and
          v128.or
          local.get 4
          i32.const 30
          i64x2.shl
          v128.const i32x4 0x00000000 0x30000000 0x00000000 0x30000000
          v128.and
          v128.or
          i64x2.add
          local.tee 4
          i32.const 12
          i64x2.shr_u
          v128.const i32x4 0x000ffc00 0x00000000 0x000ffc00 0x00000000
          v128.and
          local.get 4
          i32.const 2
          i64x2.shr_u
          v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
          v128.and
          v128.or
          local.get 4
          i32.const 22
          i64x2.shr_u
          v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
          v128.and
          v128.or
          local.get 4
          i32.const 32
          i64x2.shr_u
          v128.const i32x4 0xc0000000 0x00000000 0xc0000000 0x00000000
          v128.and
          v128.or
          i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
          v128.store align=4
          local.get 2
          i32.const 4
          i32.add
          local.tee 2
          local.get 9
          i32.ne
          br_if 0 (;@3;)
        end
        local.set 1
        local.set 8
        local.set 7
      end
      loop  ;; label = @2
        local.get 0
        local.get 9
        i32.const 2
        i32.shl
        i32.add
        local.get 1
        i64.load32_u
        local.tee 6
        i64.const 20
        i64.shl
        local.get 6
        i64.or
        i64.const 1124800395215871
        i64.and
        local.get 6
        i64.const 30
        i64.shl
        i64.const 3458764513820540928
        i64.and
        i64.or
        local.get 6
        i64.const 10
        i64.shl
        i64.const 1072693248
        i64.and
        i64.or
        local.get 7
        i64.load32_u
        local.tee 6
        i64.const 10
        i64.shl
        i64.const 1072693248
        i64.and
        local.get 6
        i64.const 1023
        i64.and
        i64.or
        local.get 6
        i64.const 20
        i64.shl
        i64.const 1124800395214848
        i64.and
        i64.or
        local.get 6
        i64.const 30
        i64.shl
        i64.const 3458764513820540928
        i64.and
        i64.or
        i64.const 1
        i64.shl
        i64.add
        local.get 8
        i64.load32_u
        local.tee 6
        i64.const 10
        i64.shl
        i64.const 1072693248
        i64.and
        local.get 6
        i64.const 1023
        i64.and
        i64.or
        local.get 6
        i64.const 20
        i64.shl
        i64.const 1124800395214848
        i64.and
        i64.or
        local.get 6
        i64.const 30
        i64.shl
        i64.const 3458764513820540928
        i64.and
        i64.or
        i64.add
        local.tee 6
        i64.const 12
        i64.shr_u
        i64.const 1047552
        i64.and
        local.get 6
        i64.const 2
        i64.shr_u
        i64.const 1023
        i64.and
        i64.or
        local.get 6
        i64.const 22
        i64.shr_u
        i64.const 1072693248
        i64.and
        i64.or
        local.get 6
        i64.const 32
        i64.shr_u
        i64.const 3221225472
        i64.and
        i64.or
        i64.store32
        local.get 8
        i32.const 8
        i32.add
        local.set 8
        local.get 7
        i32.const 8
        i32.add
        local.set 7
        local.get 1
        i32.const 8
        i32.add
        local.set 1
        local.get 9
        i32.const 1
        i32.add
        local.tee 9
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8852
  ;; Public source: icu::EmojiProps::isAcceptable(void*, char const*, char const*, UDataInfo const*) | third_party/externals/icu/source/common/emojiprops.cpp | match: exact
  ;; Initial table slot: 3954
  (func $fn_8852 (type 8) (param i32 i32 i32 i32) (result i32)
    local.get 3
    i32.load8_u offset=5
    local.get 3
    i32.load8_u offset=4
    i32.or
    i32.eqz
    local.get 3
    i32.load offset=8 align=2
    i32.const 1785687365
    i32.eq
    i32.and
    local.get 3
    i32.load16_u
    i32.const 19
    i32.gt_u
    i32.and
    local.get 3
    i32.load8_u offset=12
    i32.const 1
    i32.eq
    i32.and)
  ;; Function 8853
  ;; Initial table slot: 3953
  (func $fn_8853 (type 19) (result i32)
    (local i32)
    i32.const 1856932
    i32.load
    local.tee 0
    if  ;; label = @1
      local.get 0
      i32.load
      call $fn_507
      local.get 0
      i32.load offset=4
      call $fn_214
      local.get 0
      call $fn_222
    end
    i32.const 1856932
    i32.const 0
    i32.store
    i32.const 1856936
    i32.const 0
    i32.atomic.store
    i32.const 1)
  ;; Function 8854
  ;; Public source: void (anonymous namespace)::downsample_2_1<(anonymous namespace)::ColorTypeFilter_1010102>(void*, void const*, unsigned long, int) | src/core/SkMipmapHQDownSampler.cpp | match: exact
  ;; Initial table slot: 149
  (func $fn_8854 (type 6) (param i32 i32 i32 i32)
    (local v128 v128 v128 i32 i32 i32 i64)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 3
        i32.const 4
        i32.lt_u
        if  ;; label = @3
          local.get 1
          local.set 2
          br 1 (;@2;)
        end
        block  ;; label = @3
          local.get 0
          local.get 1
          local.get 3
          i32.const 3
          i32.shl
          i32.add
          i32.ge_u
          br_if 0 (;@3;)
          local.get 1
          local.get 0
          local.get 3
          i32.const 2
          i32.shl
          i32.add
          i32.ge_u
          br_if 0 (;@3;)
          local.get 1
          local.set 2
          br 1 (;@2;)
        end
        local.get 1
        local.get 3
        i32.const 2147483644
        i32.and
        local.tee 7
        i32.const 3
        i32.shl
        i32.add
        local.set 2
        loop  ;; label = @3
          local.get 0
          local.get 8
          i32.const 2
          i32.shl
          i32.add
          local.get 1
          local.get 8
          i32.const 3
          i32.shl
          i32.add
          local.tee 9
          v128.load align=4
          local.tee 5
          local.get 6
          i8x16.shuffle 4 5 6 7 12 13 14 15 0 1 2 3 0 1 2 3
          i64x2.extend_low_i32x4_u
          local.tee 4
          i32.const 10
          i64x2.shl
          v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
          local.tee 6
          v128.and
          local.get 4
          v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
          v128.and
          v128.or
          local.get 4
          i32.const 20
          i64x2.shl
          v128.const i32x4 0x00000000 0x0003ff00 0x00000000 0x0003ff00
          v128.and
          v128.or
          local.get 4
          i32.const 30
          i64x2.shl
          v128.const i32x4 0x00000000 0x30000000 0x00000000 0x30000000
          v128.and
          v128.or
          local.get 5
          v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i64x2.extend_low_i32x4_u
          local.tee 4
          i32.const 10
          i64x2.shl
          v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
          v128.and
          local.get 4
          v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
          v128.and
          v128.or
          local.get 4
          i32.const 20
          i64x2.shl
          v128.const i32x4 0x00000000 0x0003ff00 0x00000000 0x0003ff00
          v128.and
          v128.or
          local.get 4
          i32.const 30
          i64x2.shl
          v128.const i32x4 0x00000000 0x30000000 0x00000000 0x30000000
          v128.and
          v128.or
          i64x2.add
          local.tee 4
          i32.const 11
          i64x2.shr_u
          v128.const i32x4 0x000ffc00 0x00000000 0x000ffc00 0x00000000
          v128.and
          local.get 4
          i32.const 1
          i64x2.shr_u
          v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
          v128.and
          v128.or
          local.get 4
          i32.const 21
          i64x2.shr_u
          v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
          v128.and
          v128.or
          local.get 4
          i32.const 31
          i64x2.shr_u
          v128.const i32x4 0xc0000000 0x00000000 0xc0000000 0x00000000
          v128.and
          v128.or
          local.get 9
          v128.load offset=16 align=4
          local.tee 5
          v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
          i8x16.shuffle 4 5 6 7 12 13 14 15 0 1 2 3 0 1 2 3
          i64x2.extend_low_i32x4_u
          local.tee 4
          i32.const 10
          i64x2.shl
          v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
          v128.and
          local.get 4
          v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
          v128.and
          v128.or
          local.get 4
          i32.const 20
          i64x2.shl
          v128.const i32x4 0x00000000 0x0003ff00 0x00000000 0x0003ff00
          v128.and
          v128.or
          local.get 4
          i32.const 30
          i64x2.shl
          v128.const i32x4 0x00000000 0x30000000 0x00000000 0x30000000
          v128.and
          v128.or
          local.get 5
          v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i64x2.extend_low_i32x4_u
          local.tee 4
          i32.const 10
          i64x2.shl
          v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
          v128.and
          local.get 4
          v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
          v128.and
          v128.or
          local.get 4
          i32.const 20
          i64x2.shl
          v128.const i32x4 0x00000000 0x0003ff00 0x00000000 0x0003ff00
          v128.and
          v128.or
          local.get 4
          i32.const 30
          i64x2.shl
          v128.const i32x4 0x00000000 0x30000000 0x00000000 0x30000000
          v128.and
          v128.or
          i64x2.add
          local.tee 4
          i32.const 11
          i64x2.shr_u
          v128.const i32x4 0x000ffc00 0x00000000 0x000ffc00 0x00000000
          v128.and
          local.get 4
          i32.const 1
          i64x2.shr_u
          v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
          v128.and
          v128.or
          local.get 4
          i32.const 21
          i64x2.shr_u
          v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
          v128.and
          v128.or
          local.get 4
          i32.const 31
          i64x2.shr_u
          v128.const i32x4 0xc0000000 0x00000000 0xc0000000 0x00000000
          v128.and
          v128.or
          i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
          v128.store align=4
          local.get 8
          i32.const 4
          i32.add
          local.tee 8
          local.get 7
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 3
        local.get 7
        i32.eq
        br_if 1 (;@1;)
      end
      loop  ;; label = @2
        local.get 0
        local.get 7
        i32.const 2
        i32.shl
        i32.add
        local.get 2
        v128.load32x2_u align=4
        local.tee 4
        i32.const 10
        i64x2.shl
        v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
        v128.and
        local.get 4
        v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
        v128.and
        v128.or
        local.get 4
        i32.const 20
        i64x2.shl
        v128.const i32x4 0x00000000 0x0003ff00 0x00000000 0x0003ff00
        v128.and
        v128.or
        local.get 4
        i32.const 30
        i64x2.shl
        v128.const i32x4 0x00000000 0x30000000 0x00000000 0x30000000
        v128.and
        v128.or
        local.tee 4
        i64x2.extract_lane 1
        local.get 4
        i64x2.extract_lane 0
        i64.add
        local.tee 10
        i64.const 11
        i64.shr_u
        i64.const 1047552
        i64.and
        local.get 10
        i64.const 1
        i64.shr_u
        i64.const 1023
        i64.and
        i64.or
        local.get 10
        i64.const 21
        i64.shr_u
        i64.const 1072693248
        i64.and
        i64.or
        local.get 10
        i64.const 31
        i64.shr_u
        i64.const 3221225472
        i64.and
        i64.or
        i64.store32
        local.get 2
        i32.const 8
        i32.add
        local.set 2
        local.get 7
        i32.const 1
        i32.add
        local.tee 7
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8855
  ;; Initial table slot: 3952
  (func $fn_8855 (type 1) (param i32) (result i32)
    i32.const 1856931)
  ;; Function 8856
  ;; Public source: void (anonymous namespace)::downsample_2_2<(anonymous namespace)::ColorTypeFilter_1010102>(void*, void const*, unsigned long, int) | src/core/SkMipmapHQDownSampler.cpp | match: exact
  ;; Initial table slot: 148
  (func $fn_8856 (type 6) (param i32 i32 i32 i32)
    (local v128 v128 v128 v128 i64 i64 i64 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      local.get 2
      i32.add
      local.set 13
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.const 4
          i32.lt_u
          br_if 0 (;@3;)
          local.get 0
          local.get 2
          local.get 1
          local.get 3
          i32.const 3
          i32.shl
          i32.add
          local.tee 2
          i32.add
          i32.lt_u
          local.get 13
          local.get 0
          local.get 3
          i32.const 2
          i32.shl
          i32.add
          local.tee 11
          i32.lt_u
          i32.and
          br_if 0 (;@3;)
          local.get 0
          local.get 2
          i32.lt_u
          local.get 1
          local.get 11
          i32.lt_u
          i32.and
          br_if 0 (;@3;)
          local.get 13
          local.get 3
          i32.const 2147483644
          i32.and
          local.tee 12
          i32.const 3
          i32.shl
          local.tee 2
          i32.add
          local.set 11
          local.get 1
          local.get 2
          i32.add
          local.set 2
          loop  ;; label = @4
            local.get 0
            local.get 14
            i32.const 2
            i32.shl
            i32.add
            local.get 1
            local.get 14
            i32.const 3
            i32.shl
            local.tee 15
            i32.add
            local.tee 16
            v128.load align=4
            local.tee 5
            local.get 7
            i8x16.shuffle 4 5 6 7 12 13 14 15 0 1 2 3 0 1 2 3
            i64x2.extend_low_i32x4_u
            local.tee 4
            v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
            local.tee 7
            v128.and
            local.get 5
            v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
            i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
            i64x2.extend_low_i32x4_u
            local.tee 5
            v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
            v128.and
            i64x2.add
            local.get 5
            i32.const 30
            i64x2.shl
            v128.const i32x4 0x00000000 0x30000000 0x00000000 0x30000000
            v128.and
            v128.or
            local.get 5
            i32.const 20
            i64x2.shl
            v128.const i32x4 0x00000000 0x0003ff00 0x00000000 0x0003ff00
            v128.and
            v128.or
            local.get 5
            i32.const 10
            i64x2.shl
            v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
            v128.and
            v128.or
            local.get 13
            local.get 15
            i32.add
            local.tee 15
            v128.load align=4
            local.tee 6
            v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
            i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
            i64x2.extend_low_i32x4_u
            local.tee 5
            v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
            v128.and
            i64x2.add
            local.get 4
            i32.const 10
            i64x2.shl
            v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
            v128.and
            i64x2.add
            local.get 4
            i32.const 30
            i64x2.shl
            v128.const i32x4 0x00000000 0x30000000 0x00000000 0x30000000
            v128.and
            i64x2.add
            local.get 4
            i32.const 20
            i64x2.shl
            v128.const i32x4 0x00000000 0x0003ff00 0x00000000 0x0003ff00
            v128.and
            i64x2.add
            local.get 5
            i32.const 10
            i64x2.shl
            v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
            v128.and
            i64x2.add
            local.get 5
            i32.const 30
            i64x2.shl
            v128.const i32x4 0x00000000 0x30000000 0x00000000 0x30000000
            v128.and
            i64x2.add
            local.get 5
            i32.const 20
            i64x2.shl
            v128.const i32x4 0x00000000 0x0003ff00 0x00000000 0x0003ff00
            v128.and
            i64x2.add
            local.get 6
            v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
            i8x16.shuffle 4 5 6 7 12 13 14 15 0 1 2 3 0 1 2 3
            i64x2.extend_low_i32x4_u
            local.tee 4
            i32.const 10
            i64x2.shl
            v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
            v128.and
            local.get 4
            v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
            v128.and
            v128.or
            local.get 4
            i32.const 20
            i64x2.shl
            v128.const i32x4 0x00000000 0x0003ff00 0x00000000 0x0003ff00
            v128.and
            v128.or
            local.get 4
            i32.const 30
            i64x2.shl
            v128.const i32x4 0x00000000 0x30000000 0x00000000 0x30000000
            v128.and
            v128.or
            i64x2.add
            local.tee 4
            i32.const 12
            i64x2.shr_u
            v128.const i32x4 0x000ffc00 0x00000000 0x000ffc00 0x00000000
            v128.and
            local.get 4
            i32.const 2
            i64x2.shr_u
            v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
            v128.and
            v128.or
            local.get 4
            i32.const 22
            i64x2.shr_u
            v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
            v128.and
            v128.or
            local.get 4
            i32.const 32
            i64x2.shr_u
            v128.const i32x4 0xc0000000 0x00000000 0xc0000000 0x00000000
            v128.and
            v128.or
            local.get 16
            v128.load offset=16 align=4
            local.tee 5
            v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
            i8x16.shuffle 4 5 6 7 12 13 14 15 0 1 2 3 0 1 2 3
            i64x2.extend_low_i32x4_u
            local.tee 4
            v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
            v128.and
            local.get 5
            v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
            i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
            i64x2.extend_low_i32x4_u
            local.tee 5
            v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
            v128.and
            i64x2.add
            local.get 5
            i32.const 30
            i64x2.shl
            v128.const i32x4 0x00000000 0x30000000 0x00000000 0x30000000
            v128.and
            v128.or
            local.get 5
            i32.const 20
            i64x2.shl
            v128.const i32x4 0x00000000 0x0003ff00 0x00000000 0x0003ff00
            v128.and
            v128.or
            local.get 5
            i32.const 10
            i64x2.shl
            v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
            v128.and
            v128.or
            local.get 15
            v128.load offset=16 align=4
            local.tee 6
            v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
            i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
            i64x2.extend_low_i32x4_u
            local.tee 5
            v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
            v128.and
            i64x2.add
            local.get 4
            i32.const 10
            i64x2.shl
            v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
            v128.and
            i64x2.add
            local.get 4
            i32.const 30
            i64x2.shl
            v128.const i32x4 0x00000000 0x30000000 0x00000000 0x30000000
            v128.and
            i64x2.add
            local.get 4
            i32.const 20
            i64x2.shl
            v128.const i32x4 0x00000000 0x0003ff00 0x00000000 0x0003ff00
            v128.and
            i64x2.add
            local.get 5
            i32.const 10
            i64x2.shl
            v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
            v128.and
            i64x2.add
            local.get 5
            i32.const 30
            i64x2.shl
            v128.const i32x4 0x00000000 0x30000000 0x00000000 0x30000000
            v128.and
            i64x2.add
            local.get 5
            i32.const 20
            i64x2.shl
            v128.const i32x4 0x00000000 0x0003ff00 0x00000000 0x0003ff00
            v128.and
            i64x2.add
            local.get 6
            v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
            i8x16.shuffle 4 5 6 7 12 13 14 15 0 1 2 3 0 1 2 3
            i64x2.extend_low_i32x4_u
            local.tee 4
            i32.const 10
            i64x2.shl
            v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
            v128.and
            local.get 4
            v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
            v128.and
            v128.or
            local.get 4
            i32.const 20
            i64x2.shl
            v128.const i32x4 0x00000000 0x0003ff00 0x00000000 0x0003ff00
            v128.and
            v128.or
            local.get 4
            i32.const 30
            i64x2.shl
            v128.const i32x4 0x00000000 0x30000000 0x00000000 0x30000000
            v128.and
            v128.or
            i64x2.add
            local.tee 4
            i32.const 12
            i64x2.shr_u
            v128.const i32x4 0x000ffc00 0x00000000 0x000ffc00 0x00000000
            v128.and
            local.get 4
            i32.const 2
            i64x2.shr_u
            v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
            v128.and
            v128.or
            local.get 4
            i32.const 22
            i64x2.shr_u
            v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
            v128.and
            v128.or
            local.get 4
            i32.const 32
            i64x2.shr_u
            v128.const i32x4 0xc0000000 0x00000000 0xc0000000 0x00000000
            v128.and
            v128.or
            i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
            v128.store align=4
            local.get 14
            i32.const 4
            i32.add
            local.tee 14
            local.get 12
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 3
          local.get 12
          i32.eq
          br_if 2 (;@1;)
          br 1 (;@2;)
        end
        local.get 1
        local.set 2
        local.get 13
        local.set 11
      end
      loop  ;; label = @2
        local.get 0
        local.get 12
        i32.const 2
        i32.shl
        i32.add
        local.get 11
        i64.load32_u
        local.tee 8
        i64.const 1023
        i64.and
        local.get 2
        i64.load32_u offset=4
        local.tee 9
        i64.const 1023
        i64.and
        local.get 2
        i64.load32_u
        local.tee 10
        i64.const 1023
        i64.and
        i64.add
        local.get 10
        i64.const 30
        i64.shl
        i64.const 3458764513820540928
        i64.and
        i64.or
        local.get 10
        i64.const 20
        i64.shl
        i64.const 1124800395214848
        i64.and
        i64.or
        local.get 10
        i64.const 10
        i64.shl
        i64.const 1072693248
        i64.and
        i64.or
        i64.add
        local.get 9
        i64.const 10
        i64.shl
        i64.const 1072693248
        i64.and
        i64.add
        local.get 9
        i64.const 30
        i64.shl
        i64.const 3458764513820540928
        i64.and
        i64.add
        local.get 9
        i64.const 20
        i64.shl
        i64.const 1124800395214848
        i64.and
        i64.add
        local.get 8
        i64.const 10
        i64.shl
        i64.const 1072693248
        i64.and
        i64.add
        local.get 8
        i64.const 30
        i64.shl
        i64.const 3458764513820540928
        i64.and
        i64.add
        local.get 8
        i64.const 20
        i64.shl
        i64.const 1124800395214848
        i64.and
        i64.add
        local.get 11
        i64.load32_u offset=4
        local.tee 8
        i64.const 10
        i64.shl
        i64.const 1072693248
        i64.and
        local.get 8
        i64.const 1023
        i64.and
        i64.or
        local.get 8
        i64.const 20
        i64.shl
        i64.const 1124800395214848
        i64.and
        i64.or
        local.get 8
        i64.const 30
        i64.shl
        i64.const 3458764513820540928
        i64.and
        i64.or
        i64.add
        local.tee 8
        i64.const 12
        i64.shr_u
        i64.const 1047552
        i64.and
        local.get 8
        i64.const 2
        i64.shr_u
        i64.const 1023
        i64.and
        i64.or
        local.get 8
        i64.const 22
        i64.shr_u
        i64.const 1072693248
        i64.and
        i64.or
        local.get 8
        i64.const 32
        i64.shr_u
        i64.const 3221225472
        i64.and
        i64.or
        i64.store32
        local.get 11
        i32.const 8
        i32.add
        local.set 11
        local.get 2
        i32.const 8
        i32.add
        local.set 2
        local.get 12
        i32.const 1
        i32.add
        local.tee 12
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8857
  ;; Public source: non-virtual thunk to icu::UnicodeSet::toPattern(icu::UnicodeString&, signed char) const | third_party/externals/icu/source/common/uniset.cpp | match: exact
  ;; Initial table slot: 3947
  (func $fn_8857 (type 5) (param i32 i32 i32) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 1
      i32.load16_u offset=4
      local.tee 3
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 1
        i32.load8_u offset=4
        i32.const 1
        i32.and
        if  ;; label = @3
          local.get 1
          i32.const 2
          i32.store16 offset=4
        end
        br 1 (;@1;)
      end
      local.get 1
      i32.load offset=8
      local.get 3
      i32.extend16_s
      local.tee 3
      i32.const 5
      i32.shr_s
      local.get 3
      i32.const 0
      i32.lt_s
      select
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      local.get 3
      i32.const 30
      i32.and
      i32.store16 offset=4
    end
    local.get 0
    i32.const 4
    i32.sub
    local.get 1
    local.get 2
    call $fn_2425)
  ;; Function 8858
  ;; Public source: icu::UnicodeSet::toPattern(icu::UnicodeString&, signed char) const | third_party/externals/icu/source/common/uniset.cpp | match: exact
  ;; Initial table slot: 3941
  (func $fn_8858 (type 5) (param i32 i32 i32) (result i32)
    (local i32)
    local.get 1
    i32.load16_u offset=4
    local.tee 3
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 1
      i32.load8_u offset=4
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 1
        i32.const 2
        i32.store16 offset=4
      end
      local.get 0
      local.get 1
      local.get 2
      call $fn_2425
      return
    end
    local.get 1
    i32.load offset=8
    local.get 3
    i32.extend16_s
    local.tee 3
    i32.const 5
    i32.shr_s
    local.get 3
    i32.const 0
    i32.lt_s
    select
    if  ;; label = @1
      local.get 1
      local.get 3
      i32.const 30
      i32.and
      i32.store16 offset=4
    end
    local.get 0
    local.get 1
    local.get 2
    call $fn_2425)
  ;; Function 8859
  ;; Public source: void (anonymous namespace)::downsample_2_3<(anonymous namespace)::ColorTypeFilter_1010102>(void*, void const*, unsigned long, int) | src/core/SkMipmapHQDownSampler.cpp | match: exact
  ;; Initial table slot: 147
  (func $fn_8859 (type 6) (param i32 i32 i32 i32)
    (local v128 v128 v128 i64 i64 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      local.get 2
      i32.add
      local.tee 12
      local.get 2
      i32.add
      local.set 13
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.const 4
          i32.lt_u
          br_if 0 (;@3;)
          local.get 0
          local.get 1
          local.get 3
          i32.const 3
          i32.shl
          i32.add
          local.tee 9
          local.get 2
          i32.const 1
          i32.shl
          i32.add
          i32.lt_u
          local.get 13
          local.get 0
          local.get 3
          i32.const 2
          i32.shl
          i32.add
          local.tee 10
          i32.lt_u
          i32.and
          br_if 0 (;@3;)
          local.get 0
          local.get 2
          local.get 9
          i32.add
          i32.lt_u
          local.get 10
          local.get 12
          i32.gt_u
          i32.and
          br_if 0 (;@3;)
          local.get 0
          local.get 9
          i32.lt_u
          local.get 1
          local.get 10
          i32.lt_u
          i32.and
          br_if 0 (;@3;)
          local.get 12
          local.get 3
          i32.const 2147483644
          i32.and
          local.tee 11
          i32.const 3
          i32.shl
          local.tee 2
          i32.add
          local.set 9
          local.get 2
          local.get 13
          i32.add
          local.set 10
          local.get 1
          local.get 2
          i32.add
          local.set 2
          loop  ;; label = @4
            local.get 0
            local.get 14
            i32.const 2
            i32.shl
            i32.add
            local.get 1
            local.get 14
            i32.const 3
            i32.shl
            local.tee 15
            i32.add
            local.tee 16
            v128.load align=4
            local.tee 4
            local.get 6
            i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
            i64x2.extend_low_i32x4_u
            local.tee 5
            i32.const 20
            i64x2.shl
            v128.const i32x4 0x00000000 0x0003ff00 0x00000000 0x0003ff00
            v128.and
            local.get 5
            v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
            local.tee 6
            v128.and
            v128.or
            local.get 5
            i32.const 30
            i64x2.shl
            v128.const i32x4 0x00000000 0x30000000 0x00000000 0x30000000
            v128.and
            v128.or
            local.get 5
            i32.const 10
            i64x2.shl
            v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
            v128.and
            v128.or
            local.get 4
            v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
            i8x16.shuffle 4 5 6 7 12 13 14 15 0 1 2 3 0 1 2 3
            i64x2.extend_low_i32x4_u
            local.tee 4
            v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
            v128.and
            i64x2.add
            local.get 4
            i32.const 20
            i64x2.shl
            v128.const i32x4 0x00000000 0x0003ff00 0x00000000 0x0003ff00
            v128.and
            i64x2.add
            local.get 4
            i32.const 30
            i64x2.shl
            v128.const i32x4 0x00000000 0x30000000 0x00000000 0x30000000
            v128.and
            i64x2.add
            local.get 4
            i32.const 10
            i64x2.shl
            v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
            v128.and
            i64x2.add
            local.get 13
            local.get 15
            i32.add
            local.tee 17
            v128.load align=4
            local.tee 4
            v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
            i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
            i64x2.extend_low_i32x4_u
            local.tee 5
            v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
            v128.and
            i64x2.add
            local.get 4
            v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
            i8x16.shuffle 4 5 6 7 12 13 14 15 0 1 2 3 0 1 2 3
            i64x2.extend_low_i32x4_u
            local.tee 4
            v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
            v128.and
            i64x2.add
            local.get 5
            i32.const 30
            i64x2.shl
            v128.const i32x4 0x00000000 0x30000000 0x00000000 0x30000000
            v128.and
            i64x2.add
            local.get 5
            i32.const 20
            i64x2.shl
            v128.const i32x4 0x00000000 0x0003ff00 0x00000000 0x0003ff00
            v128.and
            i64x2.add
            local.get 5
            i32.const 10
            i64x2.shl
            v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
            v128.and
            i64x2.add
            local.get 4
            i32.const 10
            i64x2.shl
            v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
            v128.and
            i64x2.add
            local.get 4
            i32.const 30
            i64x2.shl
            v128.const i32x4 0x00000000 0x30000000 0x00000000 0x30000000
            v128.and
            i64x2.add
            local.get 4
            i32.const 20
            i64x2.shl
            v128.const i32x4 0x00000000 0x0003ff00 0x00000000 0x0003ff00
            v128.and
            i64x2.add
            local.get 12
            local.get 15
            i32.add
            local.tee 15
            v128.load align=4
            local.tee 4
            v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
            i8x16.shuffle 4 5 6 7 12 13 14 15 0 1 2 3 0 1 2 3
            i64x2.extend_low_i32x4_u
            local.tee 5
            v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
            v128.and
            local.get 4
            v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
            i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
            i64x2.extend_low_i32x4_u
            local.tee 4
            v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
            v128.and
            i64x2.add
            local.get 4
            i32.const 20
            i64x2.shl
            v128.const i32x4 0x00000000 0x0003ff00 0x00000000 0x0003ff00
            v128.and
            v128.or
            local.get 4
            i32.const 30
            i64x2.shl
            v128.const i32x4 0x00000000 0x30000000 0x00000000 0x30000000
            v128.and
            v128.or
            local.get 4
            i32.const 10
            i64x2.shl
            v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
            v128.and
            v128.or
            local.get 5
            i32.const 10
            i64x2.shl
            v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
            v128.and
            i64x2.add
            local.get 5
            i32.const 20
            i64x2.shl
            v128.const i32x4 0x00000000 0x0003ff00 0x00000000 0x0003ff00
            v128.and
            i64x2.add
            local.get 5
            i32.const 30
            i64x2.shl
            v128.const i32x4 0x00000000 0x30000000 0x00000000 0x30000000
            v128.and
            i64x2.add
            i32.const 1
            i64x2.shl
            i64x2.add
            local.tee 4
            i32.const 13
            i64x2.shr_u
            v128.const i32x4 0x000ffc00 0x00000000 0x000ffc00 0x00000000
            v128.and
            local.get 4
            i32.const 3
            i64x2.shr_u
            v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
            v128.and
            v128.or
            local.get 4
            i32.const 23
            i64x2.shr_u
            v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
            v128.and
            v128.or
            local.get 4
            i32.const 33
            i64x2.shr_u
            v128.const i32x4 0x40000000 0x00000000 0x40000000 0x00000000
            v128.and
            v128.or
            local.get 16
            v128.load offset=16 align=4
            local.tee 4
            v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
            i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
            i64x2.extend_low_i32x4_u
            local.tee 5
            i32.const 20
            i64x2.shl
            v128.const i32x4 0x00000000 0x0003ff00 0x00000000 0x0003ff00
            v128.and
            local.get 5
            v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
            v128.and
            v128.or
            local.get 5
            i32.const 30
            i64x2.shl
            v128.const i32x4 0x00000000 0x30000000 0x00000000 0x30000000
            v128.and
            v128.or
            local.get 5
            i32.const 10
            i64x2.shl
            v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
            v128.and
            v128.or
            local.get 4
            v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
            i8x16.shuffle 4 5 6 7 12 13 14 15 0 1 2 3 0 1 2 3
            i64x2.extend_low_i32x4_u
            local.tee 4
            v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
            v128.and
            i64x2.add
            local.get 4
            i32.const 20
            i64x2.shl
            v128.const i32x4 0x00000000 0x0003ff00 0x00000000 0x0003ff00
            v128.and
            i64x2.add
            local.get 4
            i32.const 30
            i64x2.shl
            v128.const i32x4 0x00000000 0x30000000 0x00000000 0x30000000
            v128.and
            i64x2.add
            local.get 4
            i32.const 10
            i64x2.shl
            v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
            v128.and
            i64x2.add
            local.get 17
            v128.load offset=16 align=4
            local.tee 4
            v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
            i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
            i64x2.extend_low_i32x4_u
            local.tee 5
            v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
            v128.and
            i64x2.add
            local.get 4
            v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
            i8x16.shuffle 4 5 6 7 12 13 14 15 0 1 2 3 0 1 2 3
            i64x2.extend_low_i32x4_u
            local.tee 4
            v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
            v128.and
            i64x2.add
            local.get 5
            i32.const 30
            i64x2.shl
            v128.const i32x4 0x00000000 0x30000000 0x00000000 0x30000000
            v128.and
            i64x2.add
            local.get 5
            i32.const 20
            i64x2.shl
            v128.const i32x4 0x00000000 0x0003ff00 0x00000000 0x0003ff00
            v128.and
            i64x2.add
            local.get 5
            i32.const 10
            i64x2.shl
            v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
            v128.and
            i64x2.add
            local.get 4
            i32.const 10
            i64x2.shl
            v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
            v128.and
            i64x2.add
            local.get 4
            i32.const 30
            i64x2.shl
            v128.const i32x4 0x00000000 0x30000000 0x00000000 0x30000000
            v128.and
            i64x2.add
            local.get 4
            i32.const 20
            i64x2.shl
            v128.const i32x4 0x00000000 0x0003ff00 0x00000000 0x0003ff00
            v128.and
            i64x2.add
            local.get 15
            v128.load offset=16 align=4
            local.tee 4
            v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
            i8x16.shuffle 4 5 6 7 12 13 14 15 0 1 2 3 0 1 2 3
            i64x2.extend_low_i32x4_u
            local.tee 5
            v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
            v128.and
            local.get 4
            v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
            i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
            i64x2.extend_low_i32x4_u
            local.tee 4
            v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
            v128.and
            i64x2.add
            local.get 4
            i32.const 20
            i64x2.shl
            v128.const i32x4 0x00000000 0x0003ff00 0x00000000 0x0003ff00
            v128.and
            v128.or
            local.get 4
            i32.const 30
            i64x2.shl
            v128.const i32x4 0x00000000 0x30000000 0x00000000 0x30000000
            v128.and
            v128.or
            local.get 4
            i32.const 10
            i64x2.shl
            v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
            v128.and
            v128.or
            local.get 5
            i32.const 10
            i64x2.shl
            v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
            v128.and
            i64x2.add
            local.get 5
            i32.const 20
            i64x2.shl
            v128.const i32x4 0x00000000 0x0003ff00 0x00000000 0x0003ff00
            v128.and
            i64x2.add
            local.get 5
            i32.const 30
            i64x2.shl
            v128.const i32x4 0x00000000 0x30000000 0x00000000 0x30000000
            v128.and
            i64x2.add
            i32.const 1
            i64x2.shl
            i64x2.add
            local.tee 4
            i32.const 13
            i64x2.shr_u
            v128.const i32x4 0x000ffc00 0x00000000 0x000ffc00 0x00000000
            v128.and
            local.get 4
            i32.const 3
            i64x2.shr_u
            v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
            v128.and
            v128.or
            local.get 4
            i32.const 23
            i64x2.shr_u
            v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
            v128.and
            v128.or
            local.get 4
            i32.const 33
            i64x2.shr_u
            v128.const i32x4 0x40000000 0x00000000 0x40000000 0x00000000
            v128.and
            v128.or
            i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
            v128.store align=4
            local.get 14
            i32.const 4
            i32.add
            local.tee 14
            local.get 11
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 3
          local.get 11
          i32.eq
          br_if 2 (;@1;)
          br 1 (;@2;)
        end
        local.get 1
        local.set 2
        local.get 13
        local.set 10
        local.get 12
        local.set 9
      end
      loop  ;; label = @2
        local.get 0
        local.get 11
        i32.const 2
        i32.shl
        i32.add
        local.get 2
        i64.load32_u offset=4
        local.tee 8
        i64.const 1023
        i64.and
        local.get 2
        i64.load32_u
        local.tee 7
        i64.const 20
        i64.shl
        local.get 7
        i64.or
        i64.const 1124800395215871
        i64.and
        local.get 7
        i64.const 30
        i64.shl
        i64.const 3458764513820540928
        i64.and
        i64.or
        local.get 7
        i64.const 10
        i64.shl
        i64.const 1072693248
        i64.and
        i64.or
        i64.add
        local.get 8
        i64.const 20
        i64.shl
        i64.const 1124800395214848
        i64.and
        i64.add
        local.get 8
        i64.const 30
        i64.shl
        i64.const 3458764513820540928
        i64.and
        i64.add
        local.get 8
        i64.const 10
        i64.shl
        i64.const 1072693248
        i64.and
        i64.add
        local.get 10
        i64.load32_u
        local.tee 8
        i64.const 1023
        i64.and
        i64.add
        local.get 10
        i64.load32_u offset=4
        local.tee 7
        i64.const 1023
        i64.and
        i64.add
        local.get 8
        i64.const 30
        i64.shl
        i64.const 3458764513820540928
        i64.and
        i64.add
        local.get 8
        i64.const 20
        i64.shl
        i64.const 1124800395214848
        i64.and
        i64.add
        local.get 8
        i64.const 10
        i64.shl
        i64.const 1072693248
        i64.and
        i64.add
        local.get 7
        i64.const 10
        i64.shl
        i64.const 1072693248
        i64.and
        i64.add
        local.get 7
        i64.const 30
        i64.shl
        i64.const 3458764513820540928
        i64.and
        i64.add
        local.get 7
        i64.const 20
        i64.shl
        i64.const 1124800395214848
        i64.and
        i64.add
        local.get 9
        i64.load32_u offset=4
        local.tee 8
        i64.const 1023
        i64.and
        local.get 9
        i64.load32_u
        local.tee 7
        i64.const 1023
        i64.and
        i64.add
        local.get 7
        i64.const 20
        i64.shl
        i64.const 1124800395214848
        i64.and
        i64.or
        local.get 7
        i64.const 30
        i64.shl
        i64.const 3458764513820540928
        i64.and
        i64.or
        local.get 7
        i64.const 10
        i64.shl
        i64.const 1072693248
        i64.and
        i64.or
        local.get 8
        i64.const 10
        i64.shl
        i64.const 1072693248
        i64.and
        i64.add
        local.get 8
        i64.const 20
        i64.shl
        i64.const 1124800395214848
        i64.and
        i64.add
        local.get 8
        i64.const 30
        i64.shl
        i64.const 3458764513820540928
        i64.and
        i64.add
        i64.const 1
        i64.shl
        i64.add
        local.tee 7
        i64.const 13
        i64.shr_u
        i64.const 1047552
        i64.and
        local.get 7
        i64.const 3
        i64.shr_u
        i64.const 1023
        i64.and
        i64.or
        local.get 7
        i64.const 23
        i64.shr_u
        i64.const 1072693248
        i64.and
        i64.or
        local.get 7
        i64.const 33
        i64.shr_u
        i64.const 1073741824
        i64.and
        i64.or
        i64.store32
        local.get 10
        i32.const 8
        i32.add
        local.set 10
        local.get 9
        i32.const 8
        i32.add
        local.set 9
        local.get 2
        i32.const 8
        i32.add
        local.set 2
        local.get 11
        i32.const 1
        i32.add
        local.tee 11
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8860
  ;; Public source: non-virtual thunk to icu::UnicodeSet::addMatchSetTo(icu::UnicodeSet&) const | third_party/externals/icu/source/common/uniset.cpp | match: close
  ;; Initial table slot: 3949
  (func $fn_8860 (type 2) (param i32 i32)
    (local i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=12
      local.tee 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=4
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      local.get 2
      local.get 3
      call $fn_2431
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=40
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=4
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      i32.const 0
      local.set 3
      loop  ;; label = @2
        i32.const 0
        local.set 4
        block  ;; label = @3
          local.get 3
          i32.const 0
          i32.lt_s
          br_if 0 (;@3;)
          local.get 3
          local.get 2
          i32.load offset=4
          i32.ge_s
          br_if 0 (;@3;)
          local.get 2
          i32.load offset=12
          local.get 3
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.set 4
        end
        local.get 4
        local.set 2
        block  ;; label = @3
          local.get 1
          i32.load offset=44
          local.tee 4
          if  ;; label = @4
            local.get 4
            local.get 2
            call $fn_1331
            i32.const 0
            i32.ge_s
            br_if 1 (;@3;)
          end
          local.get 1
          local.get 2
          call $fn_2429
        end
        local.get 3
        i32.const 1
        i32.add
        local.tee 3
        local.get 0
        i32.load offset=40
        local.tee 2
        i32.load offset=4
        i32.lt_s
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8861
  ;; Public source: icu::UnicodeSet::addMatchSetTo(icu::UnicodeSet&) const | third_party/externals/icu/source/common/uniset.cpp | match: close
  ;; Initial table slot: 3942
  (func $fn_8861 (type 2) (param i32 i32)
    (local i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=16
      local.tee 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=8
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      local.get 2
      local.get 3
      call $fn_2431
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=44
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=4
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      i32.const 0
      local.set 3
      loop  ;; label = @2
        i32.const 0
        local.set 4
        block  ;; label = @3
          local.get 3
          i32.const 0
          i32.lt_s
          br_if 0 (;@3;)
          local.get 3
          local.get 2
          i32.load offset=4
          i32.ge_s
          br_if 0 (;@3;)
          local.get 2
          i32.load offset=12
          local.get 3
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.set 4
        end
        local.get 4
        local.set 2
        block  ;; label = @3
          local.get 1
          i32.load offset=44
          local.tee 4
          if  ;; label = @4
            local.get 4
            local.get 2
            call $fn_1331
            i32.const 0
            i32.ge_s
            br_if 1 (;@3;)
          end
          local.get 1
          local.get 2
          call $fn_2429
        end
        local.get 3
        i32.const 1
        i32.add
        local.tee 3
        local.get 0
        i32.load offset=44
        local.tee 2
        i32.load offset=4
        i32.lt_s
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8862
  ;; Public source: void (anonymous namespace)::downsample_3_1<(anonymous namespace)::ColorTypeFilter_1010102>(void*, void const*, unsigned long, int) | src/core/SkMipmapHQDownSampler.cpp | match: exact
  ;; Initial table slot: 146
  (func $fn_8862 (type 6) (param i32 i32 i32 i32)
    (local v128 v128 v128 v128 i64 i64 i32 i32 i32)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      i64.load32_u
      local.tee 8
      i64.const 10
      i64.shl
      i64.const 1072693248
      i64.and
      local.get 8
      i64.const 1023
      i64.and
      i64.or
      local.get 8
      i64.const 20
      i64.shl
      i64.const 1124800395214848
      i64.and
      i64.or
      local.get 8
      i64.const 30
      i64.shl
      i64.const 3458764513820540928
      i64.and
      i64.or
      local.set 8
      i32.const 0
      local.set 2
      block  ;; label = @2
        local.get 3
        i32.const 4
        i32.lt_u
        br_if 0 (;@2;)
        local.get 1
        i32.const 4
        i32.add
        local.tee 11
        local.tee 10
        local.get 3
        i32.const 3
        i32.shl
        i32.add
        local.get 0
        i32.gt_u
        local.get 10
        local.get 0
        local.get 3
        i32.const 2
        i32.shl
        i32.add
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 1
        local.get 3
        i32.const 2147483644
        i32.and
        local.tee 2
        i32.const 3
        i32.shl
        i32.add
        local.set 1
        local.get 8
        i64x2.splat
        local.set 4
        i32.const 0
        local.set 10
        loop  ;; label = @3
          local.get 0
          local.get 10
          i32.const 2
          i32.shl
          i32.add
          local.get 11
          local.get 10
          i32.const 3
          i32.shl
          i32.add
          local.tee 12
          v128.load align=4
          local.tee 6
          local.get 7
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i64x2.extend_low_i32x4_u
          local.tee 5
          i32.const 10
          i64x2.shl
          v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
          local.tee 7
          v128.and
          local.get 5
          v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
          v128.and
          v128.or
          local.get 5
          i32.const 20
          i64x2.shl
          v128.const i32x4 0x00000000 0x0003ff00 0x00000000 0x0003ff00
          v128.and
          v128.or
          local.get 5
          i32.const 30
          i64x2.shl
          v128.const i32x4 0x00000000 0x30000000 0x00000000 0x30000000
          v128.and
          v128.or
          i32.const 1
          i64x2.shl
          local.get 4
          local.get 6
          v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
          i8x16.shuffle 4 5 6 7 12 13 14 15 0 1 2 3 0 1 2 3
          i64x2.extend_low_i32x4_u
          local.tee 4
          i32.const 10
          i64x2.shl
          v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
          v128.and
          local.get 4
          v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
          v128.and
          v128.or
          local.get 4
          i32.const 20
          i64x2.shl
          v128.const i32x4 0x00000000 0x0003ff00 0x00000000 0x0003ff00
          v128.and
          v128.or
          local.get 4
          i32.const 30
          i64x2.shl
          v128.const i32x4 0x00000000 0x30000000 0x00000000 0x30000000
          v128.and
          v128.or
          local.tee 5
          i8x16.shuffle 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23
          i64x2.add
          local.get 5
          i64x2.add
          local.tee 4
          i32.const 12
          i64x2.shr_u
          v128.const i32x4 0x000ffc00 0x00000000 0x000ffc00 0x00000000
          v128.and
          local.get 4
          i32.const 2
          i64x2.shr_u
          v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
          v128.and
          v128.or
          local.get 4
          i32.const 22
          i64x2.shr_u
          v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
          v128.and
          v128.or
          local.get 4
          i32.const 32
          i64x2.shr_u
          v128.const i32x4 0xc0000000 0x00000000 0xc0000000 0x00000000
          v128.and
          v128.or
          local.get 12
          v128.load offset=16 align=4
          local.tee 6
          v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i64x2.extend_low_i32x4_u
          local.tee 4
          i32.const 10
          i64x2.shl
          v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
          v128.and
          local.get 4
          v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
          v128.and
          v128.or
          local.get 4
          i32.const 20
          i64x2.shl
          v128.const i32x4 0x00000000 0x0003ff00 0x00000000 0x0003ff00
          v128.and
          v128.or
          local.get 4
          i32.const 30
          i64x2.shl
          v128.const i32x4 0x00000000 0x30000000 0x00000000 0x30000000
          v128.and
          v128.or
          i32.const 1
          i64x2.shl
          local.get 5
          local.get 6
          v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
          i8x16.shuffle 4 5 6 7 12 13 14 15 0 1 2 3 0 1 2 3
          i64x2.extend_low_i32x4_u
          local.tee 4
          i32.const 10
          i64x2.shl
          v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
          v128.and
          local.get 4
          v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
          v128.and
          v128.or
          local.get 4
          i32.const 20
          i64x2.shl
          v128.const i32x4 0x00000000 0x0003ff00 0x00000000 0x0003ff00
          v128.and
          v128.or
          local.get 4
          i32.const 30
          i64x2.shl
          v128.const i32x4 0x00000000 0x30000000 0x00000000 0x30000000
          v128.and
          v128.or
          local.tee 4
          i8x16.shuffle 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23
          i64x2.add
          local.get 4
          i64x2.add
          local.tee 5
          i32.const 12
          i64x2.shr_u
          v128.const i32x4 0x000ffc00 0x00000000 0x000ffc00 0x00000000
          v128.and
          local.get 5
          i32.const 2
          i64x2.shr_u
          v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
          v128.and
          v128.or
          local.get 5
          i32.const 22
          i64x2.shr_u
          v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
          v128.and
          v128.or
          local.get 5
          i32.const 32
          i64x2.shr_u
          v128.const i32x4 0xc0000000 0x00000000 0xc0000000 0x00000000
          v128.and
          v128.or
          i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
          v128.store align=4
          local.get 10
          i32.const 4
          i32.add
          local.tee 10
          local.get 2
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 2
        local.get 3
        i32.eq
        br_if 1 (;@1;)
        local.get 4
        i64x2.extract_lane 1
        local.set 8
      end
      loop  ;; label = @2
        local.get 0
        local.get 2
        i32.const 2
        i32.shl
        i32.add
        local.get 1
        i64.load32_u offset=8
        local.tee 9
        i64.const 10
        i64.shl
        i64.const 1072693248
        i64.and
        local.get 9
        i64.const 1023
        i64.and
        i64.or
        local.get 9
        i64.const 20
        i64.shl
        i64.const 1124800395214848
        i64.and
        i64.or
        local.get 9
        i64.const 30
        i64.shl
        i64.const 3458764513820540928
        i64.and
        i64.or
        local.tee 9
        local.get 8
        local.get 1
        i64.load32_u offset=4
        local.tee 8
        i64.const 10
        i64.shl
        i64.const 1072693248
        i64.and
        local.get 8
        i64.const 1023
        i64.and
        i64.or
        local.get 8
        i64.const 20
        i64.shl
        i64.const 1124800395214848
        i64.and
        i64.or
        local.get 8
        i64.const 30
        i64.shl
        i64.const 3458764513820540928
        i64.and
        i64.or
        i64.const 1
        i64.shl
        i64.add
        i64.add
        local.tee 8
        i64.const 12
        i64.shr_u
        i64.const 1047552
        i64.and
        local.get 8
        i64.const 2
        i64.shr_u
        i64.const 1023
        i64.and
        i64.or
        local.get 8
        i64.const 22
        i64.shr_u
        i64.const 1072693248
        i64.and
        i64.or
        local.get 8
        i64.const 32
        i64.shr_u
        i64.const 3221225472
        i64.and
        i64.or
        i64.store32
        local.get 1
        i32.const 8
        i32.add
        local.set 1
        local.get 9
        local.set 8
        local.get 2
        i32.const 1
        i32.add
        local.tee 2
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8863
  ;; Public source: non-virtual thunk to icu::UnicodeSet::matches(icu::Replaceable const&, int&, int, signed char) | third_party/externals/icu/source/common/uniset.cpp | match: exact
  ;; Initial table slot: 3946
  (func $fn_8863 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    local.get 0
    i32.const 4
    i32.sub
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    call $fn_4966)
  ;; Function 8864
  ;; Public source: non-virtual thunk to icu::UnicodeSet::matchesIndexValue(unsigned char) const | third_party/externals/icu/source/common/uniset.cpp | match: exact
  ;; Initial table slot: 3948
  (func $fn_8864 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=12
    local.tee 3
    i32.const 2
    i32.div_s
    local.set 6
    block  ;; label = @1
      local.get 3
      i32.const 2
      i32.ge_s
      if  ;; label = @2
        local.get 0
        i32.load offset=4
        local.set 7
        i32.const 0
        local.set 3
        loop  ;; label = @3
          local.get 7
          local.get 3
          i32.const 3
          i32.shl
          i32.add
          local.tee 2
          i32.load
          local.tee 8
          i32.const 255
          i32.and
          local.set 4
          local.get 2
          i32.load offset=4
          i32.const 1
          i32.sub
          local.tee 2
          i32.const 255
          i32.and
          local.set 5
          block  ;; label = @4
            local.get 2
            local.get 8
            i32.xor
            i32.const 255
            i32.le_u
            if  ;; label = @5
              local.get 1
              local.get 4
              i32.lt_u
              br_if 1 (;@4;)
              local.get 1
              local.get 5
              i32.gt_u
              br_if 1 (;@4;)
              i32.const 1
              return
            end
            i32.const 1
            local.set 2
            local.get 1
            local.get 4
            i32.ge_u
            br_if 3 (;@1;)
            local.get 1
            local.get 5
            i32.le_u
            br_if 3 (;@1;)
          end
          local.get 3
          i32.const 1
          i32.add
          local.tee 3
          local.get 6
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 0
      i32.load offset=40
      local.tee 3
      if  ;; label = @2
        i32.const 0
        local.set 2
        local.get 3
        i32.load offset=4
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        loop  ;; label = @3
          i32.const 0
          local.set 4
          block  ;; label = @4
            local.get 2
            i32.const 0
            i32.lt_s
            br_if 0 (;@4;)
            local.get 2
            local.get 3
            i32.load offset=4
            i32.ge_s
            br_if 0 (;@4;)
            local.get 3
            i32.load offset=12
            local.get 2
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.set 4
          end
          block  ;; label = @4
            local.get 4
            i32.load16_u offset=4
            i32.const 32
            i32.lt_u
            br_if 0 (;@4;)
            local.get 1
            local.get 4
            i32.const 0
            call $fn_713
            i32.const 255
            i32.and
            i32.ne
            br_if 0 (;@4;)
            i32.const 1
            return
          end
          local.get 2
          i32.const 1
          i32.add
          local.tee 2
          local.get 0
          i32.load offset=40
          local.tee 3
          i32.load offset=4
          i32.lt_s
          br_if 0 (;@3;)
        end
      end
      i32.const 0
      local.set 2
    end
    local.get 2)
  ;; Function 8865
  ;; Public source: icu::UnicodeSet::matchesIndexValue(unsigned char) const | third_party/externals/icu/source/common/uniset.cpp | match: exact
  ;; Initial table slot: 3943
  (func $fn_8865 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=16
    local.tee 3
    i32.const 2
    i32.div_s
    local.set 6
    block  ;; label = @1
      local.get 3
      i32.const 2
      i32.ge_s
      if  ;; label = @2
        local.get 0
        i32.load offset=8
        local.set 7
        i32.const 0
        local.set 3
        loop  ;; label = @3
          local.get 7
          local.get 3
          i32.const 3
          i32.shl
          i32.add
          local.tee 2
          i32.load
          local.tee 8
          i32.const 255
          i32.and
          local.set 4
          local.get 2
          i32.load offset=4
          i32.const 1
          i32.sub
          local.tee 2
          i32.const 255
          i32.and
          local.set 5
          block  ;; label = @4
            local.get 2
            local.get 8
            i32.xor
            i32.const 255
            i32.le_u
            if  ;; label = @5
              local.get 1
              local.get 4
              i32.lt_u
              br_if 1 (;@4;)
              local.get 1
              local.get 5
              i32.gt_u
              br_if 1 (;@4;)
              i32.const 1
              return
            end
            i32.const 1
            local.set 2
            local.get 1
            local.get 4
            i32.ge_u
            br_if 3 (;@1;)
            local.get 1
            local.get 5
            i32.le_u
            br_if 3 (;@1;)
          end
          local.get 3
          i32.const 1
          i32.add
          local.tee 3
          local.get 6
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 0
      i32.load offset=44
      local.tee 3
      if  ;; label = @2
        i32.const 0
        local.set 2
        local.get 3
        i32.load offset=4
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        loop  ;; label = @3
          i32.const 0
          local.set 4
          block  ;; label = @4
            local.get 2
            i32.const 0
            i32.lt_s
            br_if 0 (;@4;)
            local.get 2
            local.get 3
            i32.load offset=4
            i32.ge_s
            br_if 0 (;@4;)
            local.get 3
            i32.load offset=12
            local.get 2
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.set 4
          end
          block  ;; label = @4
            local.get 4
            i32.load16_u offset=4
            i32.const 32
            i32.lt_u
            br_if 0 (;@4;)
            local.get 1
            local.get 4
            i32.const 0
            call $fn_713
            i32.const 255
            i32.and
            i32.ne
            br_if 0 (;@4;)
            i32.const 1
            return
          end
          local.get 2
          i32.const 1
          i32.add
          local.tee 2
          local.get 0
          i32.load offset=44
          local.tee 3
          i32.load offset=4
          i32.lt_s
          br_if 0 (;@3;)
        end
      end
      i32.const 0
      local.set 2
    end
    local.get 2)
  ;; Function 8866
  ;; Public source: non-virtual thunk to icu::UnicodeSet::~UnicodeSet() | match: exact
  ;; Initial table slot: 3945
  (func $fn_8866 (type 0) (param i32)
    local.get 0
    i32.const 4
    i32.sub
    call $fn_336
    call $fn_222)
  ;; Function 8867
  ;; Public source: icu::UnicodeSet::~UnicodeSet() | match: exact
  ;; Initial table slot: 3933
  (func $fn_8867 (type 0) (param i32)
    local.get 0
    call $fn_336
    call $fn_222)
  ;; Function 8868
  ;; Public source: void (anonymous namespace)::downsample_3_2<(anonymous namespace)::ColorTypeFilter_1010102>(void*, void const*, unsigned long, int) | src/core/SkMipmapHQDownSampler.cpp | match: exact
  ;; Initial table slot: 145
  (func $fn_8868 (type 6) (param i32 i32 i32 i32)
    (local v128 v128 v128 v128 v128 v128 i64 i64 i64 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      local.get 2
      i32.add
      local.tee 13
      i64.load32_u
      local.tee 10
      i64.const 1023
      i64.and
      local.get 1
      i64.load32_u
      local.tee 11
      i64.const 1023
      i64.and
      i64.add
      local.get 11
      i64.const 10
      i64.shl
      i64.const 1072693248
      i64.and
      i64.or
      local.get 11
      i64.const 30
      i64.shl
      i64.const 3458764513820540928
      i64.and
      i64.or
      local.get 11
      i64.const 20
      i64.shl
      i64.const 1124800395214848
      i64.and
      i64.or
      local.get 10
      i64.const 10
      i64.shl
      i64.const 1072693248
      i64.and
      i64.add
      local.get 10
      i64.const 30
      i64.shl
      i64.const 3458764513820540928
      i64.and
      i64.add
      local.get 10
      i64.const 20
      i64.shl
      i64.const 1124800395214848
      i64.and
      i64.add
      local.set 10
      block  ;; label = @2
        local.get 3
        i32.const 4
        i32.lt_u
        br_if 0 (;@2;)
        local.get 0
        local.get 2
        local.get 1
        i32.const 4
        i32.add
        local.tee 2
        i32.add
        local.tee 16
        local.get 3
        i32.const 3
        i32.shl
        local.tee 17
        i32.add
        i32.lt_u
        local.get 16
        local.get 0
        local.get 3
        i32.const 2
        i32.shl
        i32.add
        local.tee 15
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 2
        local.get 15
        i32.lt_u
        local.get 0
        local.get 2
        local.get 17
        i32.add
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 13
        i32.const 4
        i32.add
        local.set 16
        local.get 2
        local.set 17
        local.get 13
        local.get 3
        i32.const 2147483644
        i32.and
        local.tee 14
        i32.const 3
        i32.shl
        local.tee 2
        i32.add
        local.set 13
        local.get 1
        local.get 2
        i32.add
        local.set 1
        local.get 10
        i64x2.splat
        local.set 4
        i32.const 0
        local.set 2
        loop  ;; label = @3
          local.get 0
          local.get 2
          i32.const 2
          i32.shl
          i32.add
          local.get 16
          local.get 2
          i32.const 3
          i32.shl
          local.tee 15
          i32.add
          local.tee 18
          v128.load align=4
          local.tee 7
          local.get 9
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i64x2.extend_low_i32x4_u
          local.tee 5
          v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
          local.tee 9
          v128.and
          local.get 15
          local.get 17
          i32.add
          local.tee 15
          v128.load align=4
          local.tee 8
          v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i64x2.extend_low_i32x4_u
          local.tee 6
          v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
          v128.and
          i64x2.add
          local.get 6
          i32.const 10
          i64x2.shl
          v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
          v128.and
          v128.or
          local.get 6
          i32.const 30
          i64x2.shl
          v128.const i32x4 0x00000000 0x30000000 0x00000000 0x30000000
          v128.and
          v128.or
          local.get 6
          i32.const 20
          i64x2.shl
          v128.const i32x4 0x00000000 0x0003ff00 0x00000000 0x0003ff00
          v128.and
          v128.or
          local.get 5
          i32.const 10
          i64x2.shl
          v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
          v128.and
          i64x2.add
          local.get 5
          i32.const 30
          i64x2.shl
          v128.const i32x4 0x00000000 0x30000000 0x00000000 0x30000000
          v128.and
          i64x2.add
          local.get 5
          i32.const 20
          i64x2.shl
          v128.const i32x4 0x00000000 0x0003ff00 0x00000000 0x0003ff00
          v128.and
          i64x2.add
          i32.const 1
          i64x2.shl
          local.get 4
          local.get 7
          v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
          i8x16.shuffle 4 5 6 7 12 13 14 15 0 1 2 3 0 1 2 3
          i64x2.extend_low_i32x4_u
          local.tee 4
          i32.const 10
          i64x2.shl
          v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
          v128.and
          local.get 4
          v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
          v128.and
          v128.or
          local.get 4
          i32.const 20
          i64x2.shl
          v128.const i32x4 0x00000000 0x0003ff00 0x00000000 0x0003ff00
          v128.and
          v128.or
          local.get 4
          i32.const 30
          i64x2.shl
          v128.const i32x4 0x00000000 0x30000000 0x00000000 0x30000000
          v128.and
          v128.or
          local.get 8
          v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
          i8x16.shuffle 4 5 6 7 12 13 14 15 0 1 2 3 0 1 2 3
          i64x2.extend_low_i32x4_u
          local.tee 4
          i32.const 10
          i64x2.shl
          v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
          v128.and
          local.get 4
          v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
          v128.and
          v128.or
          local.get 4
          i32.const 20
          i64x2.shl
          v128.const i32x4 0x00000000 0x0003ff00 0x00000000 0x0003ff00
          v128.and
          v128.or
          local.get 4
          i32.const 30
          i64x2.shl
          v128.const i32x4 0x00000000 0x30000000 0x00000000 0x30000000
          v128.and
          v128.or
          i64x2.add
          local.tee 6
          i8x16.shuffle 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23
          i64x2.add
          local.get 6
          i64x2.add
          local.tee 4
          i32.const 13
          i64x2.shr_u
          v128.const i32x4 0x000ffc00 0x00000000 0x000ffc00 0x00000000
          v128.and
          local.get 4
          i32.const 3
          i64x2.shr_u
          v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
          v128.and
          v128.or
          local.get 4
          i32.const 23
          i64x2.shr_u
          v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
          v128.and
          v128.or
          local.get 4
          i32.const 33
          i64x2.shr_u
          v128.const i32x4 0x40000000 0x00000000 0x40000000 0x00000000
          v128.and
          v128.or
          local.get 18
          v128.load offset=16 align=4
          local.tee 7
          v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i64x2.extend_low_i32x4_u
          local.tee 4
          v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
          v128.and
          local.get 15
          v128.load offset=16 align=4
          local.tee 8
          v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i64x2.extend_low_i32x4_u
          local.tee 5
          v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
          v128.and
          i64x2.add
          local.get 5
          i32.const 10
          i64x2.shl
          v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
          v128.and
          v128.or
          local.get 5
          i32.const 30
          i64x2.shl
          v128.const i32x4 0x00000000 0x30000000 0x00000000 0x30000000
          v128.and
          v128.or
          local.get 5
          i32.const 20
          i64x2.shl
          v128.const i32x4 0x00000000 0x0003ff00 0x00000000 0x0003ff00
          v128.and
          v128.or
          local.get 4
          i32.const 10
          i64x2.shl
          v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
          v128.and
          i64x2.add
          local.get 4
          i32.const 30
          i64x2.shl
          v128.const i32x4 0x00000000 0x30000000 0x00000000 0x30000000
          v128.and
          i64x2.add
          local.get 4
          i32.const 20
          i64x2.shl
          v128.const i32x4 0x00000000 0x0003ff00 0x00000000 0x0003ff00
          v128.and
          i64x2.add
          i32.const 1
          i64x2.shl
          local.get 6
          local.get 7
          v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
          i8x16.shuffle 4 5 6 7 12 13 14 15 0 1 2 3 0 1 2 3
          i64x2.extend_low_i32x4_u
          local.tee 4
          i32.const 10
          i64x2.shl
          v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
          v128.and
          local.get 4
          v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
          v128.and
          v128.or
          local.get 4
          i32.const 20
          i64x2.shl
          v128.const i32x4 0x00000000 0x0003ff00 0x00000000 0x0003ff00
          v128.and
          v128.or
          local.get 4
          i32.const 30
          i64x2.shl
          v128.const i32x4 0x00000000 0x30000000 0x00000000 0x30000000
          v128.and
          v128.or
          local.get 8
          v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
          i8x16.shuffle 4 5 6 7 12 13 14 15 0 1 2 3 0 1 2 3
          i64x2.extend_low_i32x4_u
          local.tee 4
          i32.const 10
          i64x2.shl
          v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
          v128.and
          local.get 4
          v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
          v128.and
          v128.or
          local.get 4
          i32.const 20
          i64x2.shl
          v128.const i32x4 0x00000000 0x0003ff00 0x00000000 0x0003ff00
          v128.and
          v128.or
          local.get 4
          i32.const 30
          i64x2.shl
          v128.const i32x4 0x00000000 0x30000000 0x00000000 0x30000000
          v128.and
          v128.or
          i64x2.add
          local.tee 4
          i8x16.shuffle 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23
          i64x2.add
          local.get 4
          i64x2.add
          local.tee 5
          i32.const 13
          i64x2.shr_u
          v128.const i32x4 0x000ffc00 0x00000000 0x000ffc00 0x00000000
          v128.and
          local.get 5
          i32.const 3
          i64x2.shr_u
          v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
          v128.and
          v128.or
          local.get 5
          i32.const 23
          i64x2.shr_u
          v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
          v128.and
          v128.or
          local.get 5
          i32.const 33
          i64x2.shr_u
          v128.const i32x4 0x40000000 0x00000000 0x40000000 0x00000000
          v128.and
          v128.or
          i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
          v128.store align=4
          local.get 2
          i32.const 4
          i32.add
          local.tee 2
          local.get 14
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 3
        local.get 14
        i32.eq
        br_if 1 (;@1;)
        local.get 4
        i64x2.extract_lane 1
        local.set 10
      end
      loop  ;; label = @2
        local.get 0
        local.get 14
        i32.const 2
        i32.shl
        i32.add
        local.get 1
        i32.const 8
        i32.add
        local.tee 2
        local.get 13
        v128.load32_zero offset=8
        v128.load32_lane 1
        i64x2.extend_low_i32x4_u
        local.tee 4
        i32.const 10
        i64x2.shl
        v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
        v128.and
        local.get 4
        v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
        v128.and
        v128.or
        local.get 4
        i32.const 20
        i64x2.shl
        v128.const i32x4 0x00000000 0x0003ff00 0x00000000 0x0003ff00
        v128.and
        v128.or
        local.get 4
        i32.const 30
        i64x2.shl
        v128.const i32x4 0x00000000 0x30000000 0x00000000 0x30000000
        v128.and
        v128.or
        local.tee 4
        i64x2.extract_lane 0
        local.get 4
        i64x2.extract_lane 1
        i64.add
        local.tee 11
        local.get 10
        local.get 13
        i64.load32_u offset=4
        local.tee 10
        i64.const 1023
        i64.and
        local.get 1
        i64.load32_u offset=4
        local.tee 12
        i64.const 1023
        i64.and
        i64.add
        local.get 12
        i64.const 10
        i64.shl
        i64.const 1072693248
        i64.and
        i64.or
        local.get 12
        i64.const 30
        i64.shl
        i64.const 3458764513820540928
        i64.and
        i64.or
        local.get 12
        i64.const 20
        i64.shl
        i64.const 1124800395214848
        i64.and
        i64.or
        local.get 10
        i64.const 10
        i64.shl
        i64.const 1072693248
        i64.and
        i64.add
        local.get 10
        i64.const 30
        i64.shl
        i64.const 3458764513820540928
        i64.and
        i64.add
        local.get 10
        i64.const 20
        i64.shl
        i64.const 1124800395214848
        i64.and
        i64.add
        i64.const 1
        i64.shl
        i64.add
        i64.add
        local.tee 10
        i64.const 13
        i64.shr_u
        i64.const 1047552
        i64.and
        local.get 10
        i64.const 3
        i64.shr_u
        i64.const 1023
        i64.and
        i64.or
        local.get 10
        i64.const 23
        i64.shr_u
        i64.const 1072693248
        i64.and
        i64.or
        local.get 10
        i64.const 33
        i64.shr_u
        i64.const 1073741824
        i64.and
        i64.or
        i64.store32
        local.get 13
        i32.const 8
        i32.add
        local.set 13
        local.get 2
        local.set 1
        local.get 11
        local.set 10
        local.get 14
        i32.const 1
        i32.add
        local.tee 14
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8869
  ;; Public source: non-virtual thunk to icu::UnicodeSet::~UnicodeSet() | third_party/externals/icu/source/common/uniset.cpp | match: exact
  ;; Initial table slot: 3944
  (func $fn_8869 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 4
    i32.sub
    call $fn_336)
  ;; Function 8870
  ;; Public source: void (anonymous namespace)::downsample_3_3<(anonymous namespace)::ColorTypeFilter_1010102>(void*, void const*, unsigned long, int) | src/core/SkMipmapHQDownSampler.cpp | match: exact
  ;; Initial table slot: 144
  (func $fn_8870 (type 6) (param i32 i32 i32 i32)
    (local v128 v128 v128 v128 v128 v128 i64 i64 i64 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      local.get 2
      i32.add
      local.tee 14
      local.get 2
      i32.add
      local.tee 15
      i64.load32_u
      local.tee 10
      i64.const 1023
      i64.and
      local.get 1
      i64.load32_u
      local.tee 11
      i64.const 20
      i64.shl
      local.get 11
      i64.or
      i64.const 1124800395215871
      i64.and
      local.get 11
      i64.const 10
      i64.shl
      i64.const 1072693248
      i64.and
      i64.or
      i64.add
      local.get 10
      i64.const 10
      i64.shl
      i64.const 1072693248
      i64.and
      i64.add
      local.get 10
      i64.const 20
      i64.shl
      i64.const 1124800395214848
      i64.and
      i64.add
      local.get 14
      i64.load32_u
      local.tee 10
      i64.const 10
      i64.shl
      i64.const 1072693248
      i64.and
      local.get 10
      i64.const 1023
      i64.and
      i64.or
      local.get 10
      i64.const 20
      i64.shl
      i64.const 1124800395214848
      i64.and
      i64.or
      i64.const 1
      i64.shl
      i64.add
      local.set 10
      block  ;; label = @2
        local.get 3
        i32.const 4
        i32.lt_u
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        i32.const 4
        i32.add
        local.tee 13
        local.get 3
        i32.const 3
        i32.shl
        local.tee 18
        i32.add
        local.tee 19
        local.get 2
        i32.const 1
        i32.shl
        local.tee 20
        i32.add
        i32.lt_u
        local.get 0
        local.get 3
        i32.const 2
        i32.shl
        i32.add
        local.tee 17
        local.get 13
        local.get 20
        i32.add
        i32.gt_u
        i32.and
        br_if 0 (;@2;)
        local.get 0
        local.get 2
        local.get 13
        i32.add
        local.tee 2
        local.get 18
        i32.add
        i32.lt_u
        local.get 2
        local.get 17
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 0
        local.get 19
        i32.lt_u
        local.get 13
        local.get 17
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 15
        i32.const 4
        i32.add
        local.set 17
        local.get 14
        i32.const 4
        i32.add
        local.set 18
        local.get 13
        local.set 19
        local.get 15
        local.get 3
        i32.const 2147483644
        i32.and
        local.tee 16
        i32.const 3
        i32.shl
        local.tee 2
        i32.add
        local.set 15
        local.get 2
        local.get 14
        i32.add
        local.set 14
        local.get 1
        local.get 2
        i32.add
        local.set 1
        local.get 10
        i64x2.splat
        local.set 4
        i32.const 0
        local.set 2
        loop  ;; label = @3
          local.get 0
          local.get 2
          i32.const 2
          i32.shl
          i32.add
          local.get 18
          local.get 2
          i32.const 3
          i32.shl
          local.tee 13
          i32.add
          local.tee 20
          v128.load align=4
          local.tee 6
          local.get 9
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i64x2.extend_low_i32x4_u
          local.tee 5
          i32.const 10
          i64x2.shl
          v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
          local.tee 9
          v128.and
          local.get 5
          v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
          v128.and
          v128.or
          local.get 5
          i32.const 20
          i64x2.shl
          v128.const i32x4 0x00000000 0x0003ff00 0x00000000 0x0003ff00
          v128.and
          v128.or
          i32.const 2
          i64x2.shl
          local.get 13
          local.get 19
          i32.add
          local.tee 21
          v128.load align=4
          local.tee 7
          v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i64x2.extend_low_i32x4_u
          local.tee 5
          i32.const 20
          i64x2.shl
          v128.const i32x4 0x00000000 0x0003ff00 0x00000000 0x0003ff00
          v128.and
          local.get 5
          v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
          v128.and
          v128.or
          local.get 5
          i32.const 30
          i64x2.shl
          v128.const i32x4 0x00000000 0x30000000 0x00000000 0x30000000
          v128.and
          v128.or
          local.get 5
          i32.const 10
          i64x2.shl
          v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
          v128.and
          v128.or
          local.get 13
          local.get 17
          i32.add
          local.tee 13
          v128.load align=4
          local.tee 8
          v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i64x2.extend_low_i32x4_u
          local.tee 5
          v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
          v128.and
          i64x2.add
          local.get 5
          i32.const 10
          i64x2.shl
          v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
          v128.and
          i64x2.add
          local.get 5
          i32.const 30
          i64x2.shl
          v128.const i32x4 0x00000000 0x30000000 0x00000000 0x30000000
          v128.and
          i64x2.add
          local.get 5
          i32.const 20
          i64x2.shl
          v128.const i32x4 0x00000000 0x0003ff00 0x00000000 0x0003ff00
          v128.and
          i64x2.add
          i32.const 1
          i64x2.shl
          i64x2.add
          local.get 4
          local.get 7
          v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
          i8x16.shuffle 4 5 6 7 12 13 14 15 0 1 2 3 0 1 2 3
          i64x2.extend_low_i32x4_u
          local.tee 4
          i32.const 20
          i64x2.shl
          v128.const i32x4 0x00000000 0x0003ff00 0x00000000 0x0003ff00
          v128.and
          local.get 4
          v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
          v128.and
          v128.or
          local.get 4
          i32.const 10
          i64x2.shl
          v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
          v128.and
          v128.or
          local.get 6
          v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
          i8x16.shuffle 4 5 6 7 12 13 14 15 0 1 2 3 0 1 2 3
          i64x2.extend_low_i32x4_u
          local.tee 4
          i32.const 10
          i64x2.shl
          v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
          v128.and
          local.get 4
          v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
          v128.and
          v128.or
          local.get 4
          i32.const 20
          i64x2.shl
          v128.const i32x4 0x00000000 0x0003ff00 0x00000000 0x0003ff00
          v128.and
          v128.or
          i32.const 1
          i64x2.shl
          i64x2.add
          local.get 8
          v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
          i8x16.shuffle 4 5 6 7 12 13 14 15 0 1 2 3 0 1 2 3
          i64x2.extend_low_i32x4_u
          local.tee 4
          i32.const 10
          i64x2.shl
          v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
          v128.and
          local.get 4
          v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
          v128.and
          v128.or
          local.get 4
          i32.const 20
          i64x2.shl
          v128.const i32x4 0x00000000 0x0003ff00 0x00000000 0x0003ff00
          v128.and
          v128.or
          i64x2.add
          local.tee 5
          i8x16.shuffle 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23
          i64x2.add
          local.get 5
          i64x2.add
          local.tee 4
          i32.const 14
          i64x2.shr_u
          v128.const i32x4 0x000ffc00 0x00000000 0x000ffc00 0x00000000
          v128.and
          local.get 4
          i32.const 4
          i64x2.shr_u
          v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
          v128.and
          v128.or
          local.get 4
          i32.const 24
          i64x2.shr_u
          v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
          v128.and
          v128.or
          local.get 20
          v128.load offset=16 align=4
          local.tee 6
          v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i64x2.extend_low_i32x4_u
          local.tee 4
          i32.const 10
          i64x2.shl
          v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
          v128.and
          local.get 4
          v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
          v128.and
          v128.or
          local.get 4
          i32.const 20
          i64x2.shl
          v128.const i32x4 0x00000000 0x0003ff00 0x00000000 0x0003ff00
          v128.and
          v128.or
          i32.const 2
          i64x2.shl
          local.get 21
          v128.load offset=16 align=4
          local.tee 7
          v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i64x2.extend_low_i32x4_u
          local.tee 4
          i32.const 20
          i64x2.shl
          v128.const i32x4 0x00000000 0x0003ff00 0x00000000 0x0003ff00
          v128.and
          local.get 4
          v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
          v128.and
          v128.or
          local.get 4
          i32.const 30
          i64x2.shl
          v128.const i32x4 0x00000000 0x30000000 0x00000000 0x30000000
          v128.and
          v128.or
          local.get 4
          i32.const 10
          i64x2.shl
          v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
          v128.and
          v128.or
          local.get 13
          v128.load offset=16 align=4
          local.tee 8
          v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i64x2.extend_low_i32x4_u
          local.tee 4
          v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
          v128.and
          i64x2.add
          local.get 4
          i32.const 10
          i64x2.shl
          v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
          v128.and
          i64x2.add
          local.get 4
          i32.const 30
          i64x2.shl
          v128.const i32x4 0x00000000 0x30000000 0x00000000 0x30000000
          v128.and
          i64x2.add
          local.get 4
          i32.const 20
          i64x2.shl
          v128.const i32x4 0x00000000 0x0003ff00 0x00000000 0x0003ff00
          v128.and
          i64x2.add
          i32.const 1
          i64x2.shl
          i64x2.add
          local.get 5
          local.get 7
          v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
          i8x16.shuffle 4 5 6 7 12 13 14 15 0 1 2 3 0 1 2 3
          i64x2.extend_low_i32x4_u
          local.tee 4
          i32.const 20
          i64x2.shl
          v128.const i32x4 0x00000000 0x0003ff00 0x00000000 0x0003ff00
          v128.and
          local.get 4
          v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
          v128.and
          v128.or
          local.get 4
          i32.const 10
          i64x2.shl
          v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
          v128.and
          v128.or
          local.get 6
          v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
          i8x16.shuffle 4 5 6 7 12 13 14 15 0 1 2 3 0 1 2 3
          i64x2.extend_low_i32x4_u
          local.tee 4
          i32.const 10
          i64x2.shl
          v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
          v128.and
          local.get 4
          v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
          v128.and
          v128.or
          local.get 4
          i32.const 20
          i64x2.shl
          v128.const i32x4 0x00000000 0x0003ff00 0x00000000 0x0003ff00
          v128.and
          v128.or
          i32.const 1
          i64x2.shl
          i64x2.add
          local.get 8
          v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
          i8x16.shuffle 4 5 6 7 12 13 14 15 0 1 2 3 0 1 2 3
          i64x2.extend_low_i32x4_u
          local.tee 4
          i32.const 10
          i64x2.shl
          v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
          v128.and
          local.get 4
          v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
          v128.and
          v128.or
          local.get 4
          i32.const 20
          i64x2.shl
          v128.const i32x4 0x00000000 0x0003ff00 0x00000000 0x0003ff00
          v128.and
          v128.or
          i64x2.add
          local.tee 4
          i8x16.shuffle 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23
          i64x2.add
          local.get 4
          i64x2.add
          local.tee 5
          i32.const 14
          i64x2.shr_u
          v128.const i32x4 0x000ffc00 0x00000000 0x000ffc00 0x00000000
          v128.and
          local.get 5
          i32.const 4
          i64x2.shr_u
          v128.const i32x4 0x000003ff 0x00000000 0x000003ff 0x00000000
          v128.and
          v128.or
          local.get 5
          i32.const 24
          i64x2.shr_u
          v128.const i32x4 0x3ff00000 0x00000000 0x3ff00000 0x00000000
          v128.and
          v128.or
          i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
          v128.store align=4
          local.get 2
          i32.const 4
          i32.add
          local.tee 2
          local.get 16
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 3
        local.get 16
        i32.eq
        br_if 1 (;@1;)
        local.get 4
        i64x2.extract_lane 1
        local.set 10
      end
      loop  ;; label = @2
        local.get 0
        local.get 16
        i32.const 2
        i32.shl
        i32.add
        local.get 1
        i64.load32_u offset=8
        local.tee 11
        i64.const 20
        i64.shl
        local.get 11
        i64.or
        i64.const 1124800395215871
        i64.and
        local.get 11
        i64.const 10
        i64.shl
        i64.const 1072693248
        i64.and
        i64.or
        local.get 14
        i64.load32_u offset=8
        local.tee 11
        i64.const 10
        i64.shl
        i64.const 1072693248
        i64.and
        local.get 11
        i64.const 1023
        i64.and
        i64.or
        local.get 11
        i64.const 20
        i64.shl
        i64.const 1124800395214848
        i64.and
        i64.or
        i64.const 1
        i64.shl
        i64.add
        local.get 15
        i64.load32_u offset=8
        local.tee 11
        i64.const 10
        i64.shl
        i64.const 1072693248
        i64.and
        local.get 11
        i64.const 1023
        i64.and
        i64.or
        local.get 11
        i64.const 20
        i64.shl
        i64.const 1124800395214848
        i64.and
        i64.or
        i64.add
        local.tee 11
        local.get 10
        local.get 14
        i64.load32_u offset=4
        local.tee 10
        i64.const 10
        i64.shl
        i64.const 1072693248
        i64.and
        local.get 10
        i64.const 1023
        i64.and
        i64.or
        local.get 10
        i64.const 20
        i64.shl
        i64.const 1124800395214848
        i64.and
        i64.or
        i64.const 2
        i64.shl
        local.get 15
        i64.load32_u offset=4
        local.tee 10
        i64.const 1023
        i64.and
        local.get 1
        i64.load32_u offset=4
        local.tee 12
        i64.const 20
        i64.shl
        local.get 12
        i64.or
        i64.const 1124800395215871
        i64.and
        local.get 12
        i64.const 30
        i64.shl
        i64.const 3458764513820540928
        i64.and
        i64.or
        local.get 12
        i64.const 10
        i64.shl
        i64.const 1072693248
        i64.and
        i64.or
        i64.add
        local.get 10
        i64.const 10
        i64.shl
        i64.const 1072693248
        i64.and
        i64.add
        local.get 10
        i64.const 30
        i64.shl
        i64.const 3458764513820540928
        i64.and
        i64.add
        local.get 10
        i64.const 20
        i64.shl
        i64.const 1124800395214848
        i64.and
        i64.add
        i64.const 1
        i64.shl
        i64.add
        i64.add
        i64.add
        local.tee 10
        i64.const 14
        i64.shr_u
        i64.const 1047552
        i64.and
        local.get 10
        i64.const 4
        i64.shr_u
        i64.const 1023
        i64.and
        i64.or
        local.get 10
        i64.const 24
        i64.shr_u
        i64.const 1072693248
        i64.and
        i64.or
        i64.store32
        local.get 15
        i32.const 8
        i32.add
        local.set 15
        local.get 14
        i32.const 8
        i32.add
        local.set 14
        local.get 1
        i32.const 8
        i32.add
        local.set 1
        local.get 11
        local.set 10
        local.get 16
        i32.const 1
        i32.add
        local.tee 16
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8871
  ;; Public source: icu::UnicodeSet::getDynamicClassID() const | third_party/externals/icu/source/common/uniset.cpp | match: exact
  ;; Initial table slot: 3934
  (func $fn_8871 (type 1) (param i32) (result i32)
    i32.const 1856930)
  ;; Function 8872
  ;; Initial table slot: 3929
  (func $fn_8872 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32)
    local.get 1
    i32.const 255
    i32.le_u
    if  ;; label = @1
      local.get 0
      local.get 1
      i32.add
      i32.load8_u offset=4
      i32.extend8_s
      return
    end
    local.get 1
    i32.const 2047
    i32.le_u
    if  ;; label = @1
      local.get 0
      local.get 1
      i32.const 63
      i32.and
      i32.const 2
      i32.shl
      i32.add
      i32.load offset=264
      local.get 1
      i32.const 6
      i32.shr_u
      i32.shr_u
      i32.const 1
      i32.and
      i32.extend8_s
      return
    end
    block  ;; label = @1
      local.get 1
      i32.const -8192
      i32.and
      i32.const 57344
      i32.ne
      local.get 1
      i32.const 55296
      i32.ge_u
      i32.and
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.const 4
        i32.shr_u
        i32.const 252
        i32.and
        i32.add
        i32.load offset=520
        local.get 1
        i32.const 12
        i32.shr_u
        local.tee 2
        i32.shr_u
        i32.const 65537
        i32.and
        local.tee 3
        i32.const 1
        i32.le_u
        br_if 1 (;@1;)
        block  ;; label = @3
          local.get 0
          i32.load offset=848
          local.tee 4
          local.get 0
          local.get 2
          i32.const 2
          i32.shl
          i32.add
          local.tee 2
          i32.load offset=776
          local.tee 0
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.get 1
          i32.gt_s
          if  ;; label = @4
            local.get 0
            local.set 2
            br 1 (;@3;)
          end
          local.get 0
          local.get 2
          i32.load offset=780
          local.tee 2
          i32.ge_s
          br_if 0 (;@3;)
          local.get 1
          local.get 4
          local.get 2
          i32.const 2
          i32.shl
          i32.add
          i32.const 4
          i32.sub
          i32.load
          i32.ge_s
          br_if 0 (;@3;)
          local.get 0
          local.get 2
          i32.add
          i32.const 1
          i32.shr_s
          local.tee 3
          local.get 0
          i32.eq
          br_if 0 (;@3;)
          loop  ;; label = @4
            local.get 0
            local.get 3
            local.get 1
            local.get 4
            local.get 3
            i32.const 2
            i32.shl
            i32.add
            i32.load
            i32.lt_s
            local.tee 5
            select
            local.tee 0
            local.get 0
            local.get 3
            local.get 2
            local.get 5
            select
            local.tee 2
            i32.add
            i32.const 1
            i32.shr_s
            local.tee 3
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 2
        i32.const 1
        i32.and
        i32.extend8_s
        return
      end
      local.get 1
      i32.const 1114111
      i32.gt_u
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 0
        i32.load offset=848
        local.tee 4
        local.get 0
        i32.load offset=828
        local.tee 3
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.get 1
        i32.gt_s
        if  ;; label = @3
          local.get 3
          local.set 2
          br 1 (;@2;)
        end
        local.get 3
        local.get 0
        i32.load offset=844
        local.tee 2
        i32.ge_s
        br_if 0 (;@2;)
        local.get 1
        local.get 4
        local.get 2
        i32.const 2
        i32.shl
        i32.add
        i32.const 4
        i32.sub
        i32.load
        i32.ge_s
        br_if 0 (;@2;)
        local.get 2
        local.get 3
        i32.add
        i32.const 1
        i32.shr_s
        local.tee 0
        local.get 3
        i32.eq
        br_if 0 (;@2;)
        loop  ;; label = @3
          local.get 3
          local.get 0
          local.get 1
          local.get 4
          local.get 0
          i32.const 2
          i32.shl
          i32.add
          i32.load
          i32.lt_s
          local.tee 5
          select
          local.tee 3
          local.get 3
          local.get 0
          local.get 2
          local.get 5
          select
          local.tee 2
          i32.add
          i32.const 1
          i32.shr_s
          local.tee 0
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 2
      i32.const 1
      i32.and
      local.set 3
    end
    local.get 3
    i32.extend8_s)
  ;; Function 8873
  ;; Public source: void (anonymous namespace)::downsample_1_2<(anonymous namespace)::ColorTypeFilter_16>(void*, void const*, unsigned long, int) | src/core/SkMipmapHQDownSampler.cpp | match: exact
  ;; Initial table slot: 143
  (func $fn_8873 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 v128 v128)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      local.get 2
      i32.add
      local.set 4
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.const 16
          i32.le_u
          br_if 0 (;@3;)
          local.get 0
          local.get 2
          local.get 1
          local.get 3
          i32.const 2
          i32.shl
          i32.add
          i32.const 2
          i32.sub
          local.tee 2
          i32.add
          i32.lt_u
          local.get 4
          local.get 0
          local.get 3
          i32.const 1
          i32.shl
          i32.add
          local.tee 5
          i32.lt_u
          i32.and
          br_if 0 (;@3;)
          local.get 0
          local.get 2
          i32.lt_u
          local.get 1
          local.get 5
          i32.lt_u
          i32.and
          br_if 0 (;@3;)
          local.get 4
          local.get 3
          local.get 3
          i32.const 7
          i32.and
          local.tee 2
          i32.const 8
          local.get 2
          select
          i32.sub
          local.tee 5
          i32.const 2
          i32.shl
          local.tee 2
          i32.add
          local.get 1
          local.get 2
          i32.add
          i32.const 0
          local.set 2
          loop  ;; label = @4
            local.get 0
            local.get 2
            i32.const 1
            i32.shl
            i32.add
            local.get 4
            local.get 2
            i32.const 2
            i32.shl
            local.tee 9
            i32.add
            local.tee 10
            v128.load align=2
            local.get 10
            v128.load offset=16 align=2
            i8x16.shuffle 0 1 4 5 8 9 12 13 16 17 20 21 24 25 28 29
            local.tee 11
            local.get 1
            local.get 9
            i32.add
            local.tee 9
            v128.load align=2
            local.get 9
            v128.load offset=16 align=2
            i8x16.shuffle 0 1 4 5 8 9 12 13 16 17 20 21 24 25 28 29
            local.tee 12
            v128.and
            local.get 11
            local.get 12
            v128.xor
            i32.const 1
            i16x8.shr_u
            i16x8.add
            v128.store align=2
            local.get 2
            i32.const 8
            i32.add
            local.tee 2
            local.get 5
            i32.ne
            br_if 0 (;@4;)
          end
          local.set 1
          local.set 4
          br 1 (;@2;)
        end
        i32.const 0
        local.set 5
      end
      block  ;; label = @2
        local.get 3
        local.get 5
        i32.sub
        i32.const 3
        i32.and
        local.tee 6
        i32.eqz
        if  ;; label = @3
          local.get 5
          local.set 2
          br 1 (;@2;)
        end
        local.get 5
        local.set 2
        loop  ;; label = @3
          local.get 0
          local.get 2
          i32.const 1
          i32.shl
          i32.add
          local.get 4
          i32.load16_u
          local.get 1
          i32.load16_u
          i32.add
          i32.const 1
          i32.shr_u
          i32.store16
          local.get 2
          i32.const 1
          i32.add
          local.set 2
          local.get 4
          i32.const 4
          i32.add
          local.set 4
          local.get 1
          i32.const 4
          i32.add
          local.set 1
          local.get 7
          i32.const 1
          i32.add
          local.tee 7
          local.get 6
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 5
      local.get 3
      i32.sub
      i32.const -4
      i32.gt_u
      br_if 0 (;@1;)
      local.get 0
      i32.const 6
      i32.add
      local.set 6
      local.get 0
      i32.const 4
      i32.add
      local.set 8
      local.get 0
      i32.const 2
      i32.add
      local.set 7
      loop  ;; label = @2
        local.get 0
        local.get 2
        i32.const 1
        i32.shl
        local.tee 5
        i32.add
        local.get 4
        i32.load16_u
        local.get 1
        i32.load16_u
        i32.add
        i32.const 1
        i32.shr_u
        i32.store16
        local.get 5
        local.get 7
        i32.add
        local.get 4
        i32.load16_u offset=4
        local.get 1
        i32.load16_u offset=4
        i32.add
        i32.const 1
        i32.shr_u
        i32.store16
        local.get 5
        local.get 8
        i32.add
        local.get 4
        i32.load16_u offset=8
        local.get 1
        i32.load16_u offset=8
        i32.add
        i32.const 1
        i32.shr_u
        i32.store16
        local.get 5
        local.get 6
        i32.add
        local.get 4
        i32.load16_u offset=12
        local.get 1
        i32.load16_u offset=12
        i32.add
        i32.const 1
        i32.shr_u
        i32.store16
        local.get 4
        i32.const 16
        i32.add
        local.set 4
        local.get 1
        i32.const 16
        i32.add
        local.set 1
        local.get 2
        i32.const 4
        i32.add
        local.tee 2
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8874
  ;; Public source: icu::RuleBasedBreakIterator::BreakCache::~BreakCache() | match: exact
  ;; Initial table slot: 3926
  (func $fn_8874 (type 0) (param i32)
    local.get 0
    i32.const 1818308
    i32.store
    local.get 0
    i32.const 792
    i32.add
    call $fn_1018
    drop
    local.get 0
    call $fn_222)
  ;; Function 8875
  ;; Public source: void (anonymous namespace)::downsample_1_3<(anonymous namespace)::ColorTypeFilter_16>(void*, void const*, unsigned long, int) | src/core/SkMipmapHQDownSampler.cpp | match: exact
  ;; Initial table slot: 142
  (func $fn_8875 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      local.get 2
      i32.add
      local.tee 4
      local.get 2
      i32.add
      local.set 5
      block  ;; label = @2
        local.get 3
        i32.const 16
        i32.le_u
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        local.get 3
        i32.const 2
        i32.shl
        i32.add
        i32.const 2
        i32.sub
        local.tee 8
        local.get 2
        i32.const 1
        i32.shl
        i32.add
        i32.lt_u
        local.get 5
        local.get 0
        local.get 3
        i32.const 1
        i32.shl
        i32.add
        local.tee 7
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 4
        local.get 7
        i32.lt_u
        local.get 0
        local.get 2
        local.get 8
        i32.add
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 0
        local.get 8
        i32.lt_u
        local.get 1
        local.get 7
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 4
        local.get 3
        local.get 3
        i32.const 7
        i32.and
        local.tee 2
        i32.const 8
        local.get 2
        select
        i32.sub
        local.tee 6
        i32.const 2
        i32.shl
        local.tee 2
        i32.add
        local.get 2
        local.get 5
        i32.add
        local.get 1
        local.get 2
        i32.add
        i32.const 0
        local.set 2
        loop  ;; label = @3
          local.get 0
          local.get 2
          i32.const 1
          i32.shl
          i32.add
          local.get 4
          local.get 2
          i32.const 2
          i32.shl
          local.tee 9
          i32.add
          local.tee 11
          v128.load align=2
          local.get 13
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          i32.const 1
          i32x4.shl
          local.get 1
          local.get 9
          i32.add
          local.tee 12
          v128.load align=2
          local.get 13
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          i32x4.add
          local.get 5
          local.get 9
          i32.add
          local.tee 9
          v128.load align=2
          local.get 13
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          i32x4.add
          i32.const 2
          i32x4.shr_u
          v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
          local.tee 13
          v128.and
          local.get 11
          v128.load offset=16 align=2
          v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          i32.const 1
          i32x4.shl
          local.get 12
          v128.load offset=16 align=2
          v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          i32x4.add
          local.get 9
          v128.load offset=16 align=2
          v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          i32x4.add
          i32.const 2
          i32x4.shr_u
          v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
          v128.and
          i16x8.narrow_i32x4_u
          v128.store align=2
          local.get 2
          i32.const 8
          i32.add
          local.tee 2
          local.get 6
          i32.ne
          br_if 0 (;@3;)
        end
        local.set 1
        local.set 5
        local.set 4
      end
      local.get 6
      i32.const 1
      i32.add
      local.set 2
      local.get 3
      local.get 6
      i32.sub
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 0
        local.get 6
        i32.const 1
        i32.shl
        i32.add
        local.get 5
        i32.load16_u
        local.get 1
        i32.load16_u
        local.get 4
        i32.load16_u
        i32.const 1
        i32.shl
        i32.add
        i32.add
        i32.const 2
        i32.shr_u
        i32.store16
        local.get 5
        i32.const 4
        i32.add
        local.set 5
        local.get 4
        i32.const 4
        i32.add
        local.set 4
        local.get 2
        local.set 6
        local.get 1
        i32.const 4
        i32.add
        local.set 1
      end
      local.get 2
      local.get 3
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      i32.const 2
      i32.add
      local.set 7
      loop  ;; label = @2
        local.get 0
        local.get 6
        i32.const 1
        i32.shl
        local.tee 2
        i32.add
        local.get 5
        i32.load16_u
        local.get 1
        i32.load16_u
        local.get 4
        i32.load16_u
        i32.const 1
        i32.shl
        i32.add
        i32.add
        i32.const 2
        i32.shr_u
        i32.store16
        local.get 2
        local.get 7
        i32.add
        local.get 5
        i32.load16_u offset=4
        local.get 1
        i32.load16_u offset=4
        local.get 4
        i32.load16_u offset=4
        i32.const 1
        i32.shl
        i32.add
        i32.add
        i32.const 2
        i32.shr_u
        i32.store16
        local.get 5
        i32.const 8
        i32.add
        local.set 5
        local.get 4
        i32.const 8
        i32.add
        local.set 4
        local.get 1
        i32.const 8
        i32.add
        local.set 1
        local.get 6
        i32.const 2
        i32.add
        local.tee 6
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8876
  ;; Public source: icu::RuleBasedBreakIterator::BreakCache::~BreakCache() | third_party/externals/icu/source/common/rbbi_cache.cpp | match: exact
  ;; Initial table slot: 3925
  (func $fn_8876 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 1818308
    i32.store
    local.get 0
    i32.const 792
    i32.add
    call $fn_1018
    drop
    local.get 0)
  ;; Function 8877
  ;; Public source: End | third_party/externals/libwebp/src/utils/thread_utils.c | match: likely
  ;; Initial table slot: 5211
  (func $fn_8877 (type 0) (param i32)
    local.get 0
    i32.const 0
    i32.store offset=4)
  ;; Function 8878
  ;; Public source: icu::UVector32::~UVector32() | match: exact
  ;; Initial table slot: 3923
  (func $fn_8878 (type 0) (param i32)
    local.get 0
    i32.const 1818276
    i32.store
    local.get 0
    i32.load offset=16
    call $fn_214
    local.get 0
    i32.const 0
    i32.store offset=16
    local.get 0
    call $fn_222)
  ;; Function 8879
  ;; Public source: void (anonymous namespace)::downsample_2_1<(anonymous namespace)::ColorTypeFilter_16>(void*, void const*, unsigned long, int) | src/core/SkMipmapHQDownSampler.cpp | match: exact
  ;; Initial table slot: 141
  (func $fn_8879 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 v128 v128 v128)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.const 8
          i32.lt_u
          br_if 0 (;@3;)
          local.get 1
          local.get 0
          local.get 3
          i32.const 1
          i32.shl
          i32.add
          i32.lt_u
          local.get 1
          local.get 3
          i32.const 2
          i32.shl
          i32.add
          local.get 0
          i32.gt_u
          i32.and
          br_if 0 (;@3;)
          local.get 1
          local.get 3
          i32.const 2147483640
          i32.and
          local.tee 5
          i32.const 2
          i32.shl
          i32.add
          local.set 4
          i32.const 0
          local.set 2
          loop  ;; label = @4
            local.get 0
            local.get 2
            i32.const 1
            i32.shl
            i32.add
            local.get 1
            local.get 2
            i32.const 2
            i32.shl
            i32.add
            local.tee 7
            v128.load align=2
            local.tee 8
            local.get 7
            v128.load offset=16 align=2
            local.tee 9
            i8x16.shuffle 2 3 6 7 10 11 14 15 18 19 22 23 26 27 30 31
            local.tee 10
            local.get 8
            local.get 9
            i8x16.shuffle 0 1 4 5 8 9 12 13 16 17 20 21 24 25 28 29
            local.tee 8
            v128.and
            local.get 10
            local.get 8
            v128.xor
            i32.const 1
            i16x8.shr_u
            i16x8.add
            v128.store align=2
            local.get 2
            i32.const 8
            i32.add
            local.tee 2
            local.get 5
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 3
          local.get 5
          i32.eq
          br_if 2 (;@1;)
          br 1 (;@2;)
        end
        local.get 1
        local.set 4
      end
      block  ;; label = @2
        local.get 3
        i32.const 3
        i32.and
        local.tee 1
        i32.eqz
        if  ;; label = @3
          local.get 5
          local.set 2
          br 1 (;@2;)
        end
        local.get 5
        local.set 2
        loop  ;; label = @3
          local.get 0
          local.get 2
          i32.const 1
          i32.shl
          i32.add
          local.get 4
          i32.load16_u offset=2
          local.get 4
          i32.load16_u
          i32.add
          i32.const 1
          i32.shr_u
          i32.store16
          local.get 2
          i32.const 1
          i32.add
          local.set 2
          local.get 4
          i32.const 4
          i32.add
          local.set 4
          local.get 6
          i32.const 1
          i32.add
          local.tee 6
          local.get 1
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 5
      local.get 3
      i32.sub
      i32.const -4
      i32.gt_u
      br_if 0 (;@1;)
      local.get 0
      i32.const 6
      i32.add
      local.set 5
      local.get 0
      i32.const 4
      i32.add
      local.set 6
      local.get 0
      i32.const 2
      i32.add
      local.set 7
      loop  ;; label = @2
        local.get 0
        local.get 2
        i32.const 1
        i32.shl
        local.tee 1
        i32.add
        local.get 4
        i32.load16_u offset=2
        local.get 4
        i32.load16_u
        i32.add
        i32.const 1
        i32.shr_u
        i32.store16
        local.get 1
        local.get 7
        i32.add
        local.get 4
        i32.load16_u offset=6
        local.get 4
        i32.load16_u offset=4
        i32.add
        i32.const 1
        i32.shr_u
        i32.store16
        local.get 1
        local.get 6
        i32.add
        local.get 4
        i32.load16_u offset=10
        local.get 4
        i32.load16_u offset=8
        i32.add
        i32.const 1
        i32.shr_u
        i32.store16
        local.get 1
        local.get 5
        i32.add
        local.get 4
        i32.load16_u offset=14
        local.get 4
        i32.load16_u offset=12
        i32.add
        i32.const 1
        i32.shr_u
        i32.store16
        local.get 4
        i32.const 16
        i32.add
        local.set 4
        local.get 2
        i32.const 4
        i32.add
        local.tee 2
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8880
  ;; Public source: icu::UVector32::getDynamicClassID() const | third_party/externals/icu/source/common/uvectr32.cpp | match: exact
  ;; Initial table slot: 3924
  (func $fn_8880 (type 1) (param i32) (result i32)
    i32.const 1856929)
  ;; Function 8881
  ;; Public source: icu::UCharCharacterIterator::getText(icu::UnicodeString&) | third_party/externals/icu/source/common/uchriter.cpp | match: likely
  ;; Initial table slot: 3921
  (func $fn_8881 (type 2) (param i32 i32)
    (local i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 2
    global.set 0
    local.get 1
    local.get 2
    local.get 0
    i32.load offset=20
    local.get 0
    i32.load offset=4
    call $fn_3263
    local.tee 0
    call $fn_2452
    local.get 0
    call $fn_268
    drop
    local.get 2
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 8882
  ;; Public source: icu::UCharCharacterIterator::move32(int, icu::CharacterIterator::EOrigin) | third_party/externals/icu/source/common/uchriter.cpp | match: likely
  ;; Initial table slot: 3920
  (func $fn_8882 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 2
            br_table 0 (;@4;) 1 (;@3;) 2 (;@2;) 3 (;@1;)
          end
          local.get 0
          local.get 0
          i32.load offset=12
          local.tee 2
          i32.store offset=8
          local.get 1
          i32.const 0
          i32.le_s
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=20
          local.set 4
          local.get 0
          i32.load offset=16
          local.tee 6
          i32.const 0
          i32.lt_s
          if  ;; label = @4
            loop  ;; label = @5
              local.get 4
              local.get 2
              local.tee 5
              i32.const 1
              i32.shl
              i32.add
              i32.load16_u
              local.tee 7
              i32.eqz
              local.get 2
              local.get 6
              i32.ge_s
              i32.and
              br_if 4 (;@1;)
              local.get 1
              local.set 3
              local.get 0
              local.get 2
              i32.const 1
              i32.add
              local.tee 2
              i32.store offset=8
              block  ;; label = @6
                local.get 7
                i32.const 64512
                i32.and
                i32.const 55296
                i32.ne
                br_if 0 (;@6;)
                local.get 2
                local.get 6
                i32.eq
                br_if 0 (;@6;)
                local.get 4
                local.get 2
                i32.const 1
                i32.shl
                i32.add
                i32.load16_u
                i32.const 64512
                i32.and
                i32.const 56320
                i32.ne
                br_if 0 (;@6;)
                local.get 0
                local.get 5
                i32.const 2
                i32.add
                local.tee 2
                i32.store offset=8
              end
              local.get 3
              i32.const 1
              i32.sub
              local.set 1
              local.get 3
              i32.const 1
              i32.gt_s
              br_if 0 (;@5;)
              br 4 (;@1;)
            end
            unreachable
          end
          loop  ;; label = @4
            local.get 2
            local.tee 5
            local.get 6
            i32.ge_s
            br_if 3 (;@1;)
            local.get 1
            local.set 3
            local.get 0
            local.get 2
            i32.const 1
            i32.add
            local.tee 2
            i32.store offset=8
            block  ;; label = @5
              local.get 4
              local.get 5
              i32.const 1
              i32.shl
              i32.add
              i32.load16_u
              i32.const 64512
              i32.and
              i32.const 55296
              i32.ne
              br_if 0 (;@5;)
              local.get 2
              local.get 6
              i32.eq
              br_if 0 (;@5;)
              local.get 4
              local.get 2
              i32.const 1
              i32.shl
              i32.add
              i32.load16_u
              i32.const 64512
              i32.and
              i32.const 56320
              i32.ne
              br_if 0 (;@5;)
              local.get 0
              local.get 5
              i32.const 2
              i32.add
              local.tee 2
              i32.store offset=8
            end
            local.get 3
            i32.const 1
            i32.sub
            local.set 1
            local.get 3
            i32.const 1
            i32.gt_s
            br_if 0 (;@4;)
          end
          br 2 (;@1;)
        end
        local.get 1
        i32.const 0
        i32.gt_s
        if  ;; label = @3
          local.get 0
          i32.load offset=8
          local.set 2
          local.get 0
          i32.load offset=20
          local.set 4
          local.get 0
          i32.load offset=16
          local.tee 6
          i32.const 0
          i32.lt_s
          if  ;; label = @4
            loop  ;; label = @5
              local.get 4
              local.get 2
              local.tee 5
              i32.const 1
              i32.shl
              i32.add
              i32.load16_u
              local.tee 7
              i32.eqz
              local.get 2
              local.get 6
              i32.ge_s
              i32.and
              br_if 4 (;@1;)
              local.get 1
              local.set 3
              local.get 0
              local.get 2
              i32.const 1
              i32.add
              local.tee 2
              i32.store offset=8
              block  ;; label = @6
                local.get 7
                i32.const 64512
                i32.and
                i32.const 55296
                i32.ne
                br_if 0 (;@6;)
                local.get 2
                local.get 6
                i32.eq
                br_if 0 (;@6;)
                local.get 4
                local.get 2
                i32.const 1
                i32.shl
                i32.add
                i32.load16_u
                i32.const 64512
                i32.and
                i32.const 56320
                i32.ne
                br_if 0 (;@6;)
                local.get 0
                local.get 5
                i32.const 2
                i32.add
                local.tee 2
                i32.store offset=8
              end
              local.get 3
              i32.const 1
              i32.sub
              local.set 1
              local.get 3
              i32.const 1
              i32.gt_s
              br_if 0 (;@5;)
              br 4 (;@1;)
            end
            unreachable
          end
          loop  ;; label = @4
            local.get 2
            local.tee 5
            local.get 6
            i32.ge_s
            br_if 3 (;@1;)
            local.get 1
            local.set 3
            local.get 0
            local.get 2
            i32.const 1
            i32.add
            local.tee 2
            i32.store offset=8
            block  ;; label = @5
              local.get 4
              local.get 5
              i32.const 1
              i32.shl
              i32.add
              i32.load16_u
              i32.const 64512
              i32.and
              i32.const 55296
              i32.ne
              br_if 0 (;@5;)
              local.get 2
              local.get 6
              i32.eq
              br_if 0 (;@5;)
              local.get 4
              local.get 2
              i32.const 1
              i32.shl
              i32.add
              i32.load16_u
              i32.const 64512
              i32.and
              i32.const 56320
              i32.ne
              br_if 0 (;@5;)
              local.get 0
              local.get 5
              i32.const 2
              i32.add
              local.tee 2
              i32.store offset=8
            end
            local.get 3
            i32.const 1
            i32.sub
            local.set 1
            local.get 3
            i32.const 1
            i32.gt_s
            br_if 0 (;@4;)
          end
          br 2 (;@1;)
        end
        local.get 1
        i32.const 0
        i32.ge_s
        br_if 1 (;@1;)
        i32.const 0
        local.get 1
        i32.sub
        local.set 5
        local.get 0
        i32.load offset=20
        local.tee 6
        i32.const 4
        i32.sub
        local.set 7
        local.get 0
        i32.load offset=12
        local.set 4
        local.get 0
        i32.load offset=8
        local.set 1
        loop  ;; label = @3
          local.get 1
          local.tee 2
          local.get 4
          i32.le_s
          br_if 2 (;@1;)
          local.get 5
          local.set 3
          local.get 0
          local.get 2
          i32.const 1
          i32.sub
          local.tee 1
          i32.store offset=8
          block  ;; label = @4
            local.get 1
            local.get 4
            i32.le_s
            br_if 0 (;@4;)
            local.get 6
            local.get 1
            i32.const 1
            i32.shl
            i32.add
            i32.load16_u
            i32.const -1024
            i32.and
            i32.const 56320
            i32.ne
            br_if 0 (;@4;)
            local.get 7
            local.get 2
            i32.const 1
            i32.shl
            i32.add
            i32.load16_u
            i32.const 64512
            i32.and
            i32.const 55296
            i32.ne
            br_if 0 (;@4;)
            local.get 0
            local.get 2
            i32.const 2
            i32.sub
            local.tee 1
            i32.store offset=8
          end
          local.get 3
          i32.const 1
          i32.sub
          local.set 5
          local.get 3
          i32.const 1
          i32.gt_s
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 0
      local.get 0
      i32.load offset=16
      local.tee 2
      i32.store offset=8
      local.get 1
      i32.const 0
      i32.ge_s
      br_if 0 (;@1;)
      i32.const 0
      local.get 1
      i32.sub
      local.set 5
      local.get 0
      i32.load offset=20
      local.tee 6
      i32.const 4
      i32.sub
      local.set 7
      local.get 0
      i32.load offset=12
      local.set 4
      loop  ;; label = @2
        local.get 2
        local.tee 1
        local.get 4
        i32.le_s
        br_if 1 (;@1;)
        local.get 5
        local.set 3
        local.get 0
        local.get 2
        i32.const 1
        i32.sub
        local.tee 2
        i32.store offset=8
        block  ;; label = @3
          local.get 2
          local.get 4
          i32.le_s
          br_if 0 (;@3;)
          local.get 6
          local.get 2
          i32.const 1
          i32.shl
          i32.add
          i32.load16_u
          i32.const -1024
          i32.and
          i32.const 56320
          i32.ne
          br_if 0 (;@3;)
          local.get 7
          local.get 1
          i32.const 1
          i32.shl
          i32.add
          i32.load16_u
          i32.const 64512
          i32.and
          i32.const 55296
          i32.ne
          br_if 0 (;@3;)
          local.get 0
          local.get 1
          i32.const 2
          i32.sub
          local.tee 2
          i32.store offset=8
        end
        local.get 3
        i32.const 1
        i32.sub
        local.set 5
        local.get 3
        i32.const 1
        i32.gt_s
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load offset=8)
  ;; Function 8883
  ;; Public source: icu::UCharCharacterIterator::move(int, icu::CharacterIterator::EOrigin) | third_party/externals/icu/source/common/uchriter.cpp | match: exact
  ;; Initial table slot: 3919
  (func $fn_8883 (type 5) (param i32 i32 i32) (result i32)
    block  ;; label = @1
      local.get 0
      block (result i32)  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 2
                br_table 1 (;@5;) 2 (;@4;) 3 (;@3;) 0 (;@6;)
              end
              local.get 0
              i32.load offset=8
              local.set 2
              br 4 (;@1;)
            end
            local.get 0
            i32.load offset=12
            local.get 1
            i32.add
            br 2 (;@2;)
          end
          local.get 0
          i32.load offset=8
          local.get 1
          i32.add
          br 1 (;@2;)
        end
        local.get 0
        i32.load offset=16
        local.get 1
        i32.add
      end
      local.tee 2
      i32.store offset=8
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=12
      local.tee 1
      local.get 2
      i32.le_s
      if  ;; label = @2
        local.get 2
        local.get 0
        i32.load offset=16
        local.tee 1
        i32.le_s
        br_if 1 (;@1;)
      end
      local.get 0
      local.get 1
      i32.store offset=8
      local.get 1
      local.set 2
    end
    local.get 2)
  ;; Function 8884
  ;; Public source: icu::UCharCharacterIterator::previous32() | third_party/externals/icu/source/common/uchriter.cpp | match: likely
  ;; Initial table slot: 3917
  (func $fn_8884 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32)
    i32.const 65535
    local.set 1
    block  ;; label = @1
      local.get 0
      i32.load offset=8
      local.tee 3
      local.get 0
      i32.load offset=12
      local.tee 4
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      local.get 3
      i32.const 1
      i32.sub
      local.tee 2
      i32.store offset=8
      local.get 0
      i32.load offset=20
      local.tee 5
      local.get 2
      i32.const 1
      i32.shl
      i32.add
      i32.load16_u
      local.set 1
      local.get 2
      local.get 4
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      i32.const 64512
      i32.and
      i32.const 56320
      i32.ne
      br_if 0 (;@1;)
      local.get 5
      local.get 3
      i32.const 1
      i32.shl
      i32.add
      i32.const 4
      i32.sub
      i32.load16_u
      local.tee 2
      i32.const 64512
      i32.and
      i32.const 55296
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      local.get 3
      i32.const 2
      i32.sub
      i32.store offset=8
      local.get 1
      local.get 2
      i32.const 10
      i32.shl
      i32.add
      i32.const 56613888
      i32.sub
      local.set 1
    end
    local.get 1)
  ;; Function 8885
  ;; Public source: icu::UCharCharacterIterator::next32PostInc() | third_party/externals/icu/source/common/uchriter.cpp | match: likely
  ;; Initial table slot: 3901
  (func $fn_8885 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32)
    i32.const 65535
    local.set 1
    block  ;; label = @1
      local.get 0
      i32.load offset=8
      local.tee 3
      local.get 0
      i32.load offset=16
      local.tee 4
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      local.get 3
      i32.const 1
      i32.add
      local.tee 2
      i32.store offset=8
      local.get 0
      i32.load offset=20
      local.tee 5
      local.get 3
      i32.const 1
      i32.shl
      i32.add
      i32.load16_u
      local.tee 1
      i32.const 64512
      i32.and
      i32.const 55296
      i32.ne
      br_if 0 (;@1;)
      local.get 2
      local.get 4
      i32.eq
      br_if 0 (;@1;)
      local.get 5
      local.get 2
      i32.const 1
      i32.shl
      i32.add
      i32.load16_u
      local.tee 2
      i32.const 64512
      i32.and
      i32.const 56320
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      local.get 3
      i32.const 2
      i32.add
      i32.store offset=8
      local.get 1
      i32.const 10
      i32.shl
      local.get 2
      i32.add
      i32.const 56613888
      i32.sub
      local.set 1
    end
    local.get 1)
  ;; Function 8886
  ;; Public source: icu::UCharCharacterIterator::next32() | third_party/externals/icu/source/common/uchriter.cpp | match: likely
  ;; Initial table slot: 3915
  (func $fn_8886 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=8
        local.tee 3
        local.get 0
        i32.load offset=16
        local.tee 2
        i32.ge_s
        br_if 0 (;@2;)
        local.get 0
        local.get 3
        i32.const 1
        i32.add
        local.tee 1
        i32.store offset=8
        block  ;; label = @3
          local.get 0
          i32.load offset=20
          local.tee 4
          local.get 3
          i32.const 1
          i32.shl
          i32.add
          i32.load16_u
          i32.const 64512
          i32.and
          i32.const 55296
          i32.ne
          br_if 0 (;@3;)
          local.get 1
          local.get 2
          i32.eq
          br_if 0 (;@3;)
          local.get 4
          local.get 1
          i32.const 1
          i32.shl
          i32.add
          i32.load16_u
          i32.const 64512
          i32.and
          i32.const 56320
          i32.ne
          br_if 0 (;@3;)
          local.get 0
          local.get 3
          i32.const 2
          i32.add
          local.tee 1
          i32.store offset=8
        end
        local.get 1
        local.get 2
        i32.ge_s
        br_if 0 (;@2;)
        local.get 4
        local.get 1
        i32.const 1
        i32.shl
        i32.add
        i32.load16_u
        local.tee 0
        i32.const 64512
        i32.and
        i32.const 55296
        i32.ne
        br_if 1 (;@1;)
        local.get 1
        i32.const 1
        i32.add
        local.tee 1
        local.get 2
        i32.eq
        br_if 1 (;@1;)
        local.get 4
        local.get 1
        i32.const 1
        i32.shl
        i32.add
        i32.load16_u
        local.tee 1
        i32.const 64512
        i32.and
        i32.const 56320
        i32.ne
        br_if 1 (;@1;)
        local.get 0
        i32.const 10
        i32.shl
        local.get 1
        i32.add
        i32.const 56613888
        i32.sub
        return
      end
      local.get 0
      local.get 2
      i32.store offset=8
      i32.const 65535
      local.set 0
    end
    local.get 0)
  ;; Function 8887
  ;; Public source: icu::UCharCharacterIterator::current32() const | third_party/externals/icu/source/common/uchriter.cpp | match: likely
  ;; Initial table slot: 3913
  (func $fn_8887 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32)
    i32.const 65535
    local.set 1
    block  ;; label = @1
      local.get 0
      i32.load offset=8
      local.tee 2
      local.get 0
      i32.load offset=12
      local.tee 3
      i32.lt_s
      br_if 0 (;@1;)
      local.get 2
      local.get 0
      i32.load offset=16
      local.tee 4
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=20
      local.tee 0
      local.get 2
      i32.const 1
      i32.shl
      i32.add
      local.tee 5
      i32.load16_u
      local.tee 1
      i32.const 63488
      i32.and
      i32.const 55296
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      i32.const 1024
      i32.and
      i32.eqz
      if  ;; label = @2
        local.get 2
        i32.const 1
        i32.add
        local.tee 2
        local.get 4
        i32.eq
        br_if 1 (;@1;)
        local.get 0
        local.get 2
        i32.const 1
        i32.shl
        i32.add
        i32.load16_u
        local.tee 0
        i32.const 64512
        i32.and
        i32.const 56320
        i32.ne
        br_if 1 (;@1;)
        local.get 1
        i32.const 10
        i32.shl
        local.get 0
        i32.add
        i32.const 56613888
        i32.sub
        return
      end
      local.get 2
      local.get 3
      i32.le_s
      br_if 0 (;@1;)
      local.get 5
      i32.const 2
      i32.sub
      i32.load16_u
      local.tee 0
      i32.const 64512
      i32.and
      i32.const 55296
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      i32.const 10
      i32.shl
      i32.add
      i32.const 56613888
      i32.sub
      local.set 1
    end
    local.get 1)
  ;; Function 8888
  ;; Public source: icu::UCharCharacterIterator::setIndex32(int) | third_party/externals/icu/source/common/uchriter.cpp | match: likely
  ;; Initial table slot: 3911
  (func $fn_8888 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=12
      local.tee 4
      local.get 1
      local.get 0
      i32.load offset=16
      local.tee 2
      local.get 1
      local.get 2
      i32.lt_s
      select
      local.get 1
      local.get 4
      i32.lt_s
      select
      local.tee 1
      local.get 2
      i32.lt_s
      if  ;; label = @2
        local.get 0
        i32.load offset=20
        local.tee 5
        local.get 1
        i32.const 1
        i32.shl
        i32.add
        local.tee 6
        i32.load16_u
        local.set 3
        block  ;; label = @3
          local.get 1
          local.get 4
          i32.le_s
          br_if 0 (;@3;)
          local.get 3
          i32.const -1024
          i32.and
          i32.const 56320
          i32.ne
          br_if 0 (;@3;)
          local.get 5
          local.get 1
          local.get 6
          i32.const 2
          i32.sub
          i32.load16_u
          i32.const 64512
          i32.and
          i32.const 55296
          i32.eq
          i32.sub
          local.tee 1
          i32.const 1
          i32.shl
          i32.add
          i32.load16_u
          local.set 3
        end
        local.get 0
        local.get 1
        i32.store offset=8
        local.get 3
        local.tee 0
        i32.const 64512
        i32.and
        i32.const 55296
        i32.ne
        br_if 1 (;@1;)
        local.get 1
        i32.const 1
        i32.add
        local.tee 1
        local.get 2
        i32.eq
        br_if 1 (;@1;)
        local.get 5
        local.get 1
        i32.const 1
        i32.shl
        i32.add
        i32.load16_u
        local.tee 1
        i32.const 64512
        i32.and
        i32.const 56320
        i32.ne
        br_if 1 (;@1;)
        local.get 0
        i32.const 10
        i32.shl
        local.get 1
        i32.add
        i32.const 56613888
        i32.sub
        return
      end
      local.get 0
      local.get 1
      i32.store offset=8
      i32.const 65535
      local.set 0
    end
    local.get 0)
  ;; Function 8889
  ;; Public source: void (anonymous namespace)::downsample_2_2<(anonymous namespace)::ColorTypeFilter_16>(void*, void const*, unsigned long, int) | src/core/SkMipmapHQDownSampler.cpp | match: exact
  ;; Initial table slot: 140
  (func $fn_8889 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 v128)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      local.get 2
      i32.add
      local.set 6
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.const 16
          i32.lt_u
          br_if 0 (;@3;)
          local.get 0
          local.get 1
          local.get 3
          i32.const 2
          i32.shl
          i32.add
          local.tee 4
          local.get 2
          i32.add
          i32.lt_u
          local.get 6
          local.get 0
          local.get 3
          i32.const 1
          i32.shl
          i32.add
          local.tee 2
          i32.lt_u
          i32.and
          br_if 0 (;@3;)
          local.get 0
          local.get 4
          i32.lt_u
          local.get 1
          local.get 2
          i32.lt_u
          i32.and
          br_if 0 (;@3;)
          local.get 6
          local.get 3
          i32.const 2147483640
          i32.and
          local.tee 5
          i32.const 2
          i32.shl
          local.tee 2
          i32.add
          local.set 4
          local.get 1
          local.get 2
          i32.add
          local.set 2
          loop  ;; label = @4
            local.get 0
            local.get 7
            i32.const 1
            i32.shl
            i32.add
            local.get 1
            local.get 7
            i32.const 2
            i32.shl
            local.tee 8
            i32.add
            local.tee 9
            v128.load align=2
            local.tee 10
            local.get 10
            i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_u
            local.get 10
            local.get 10
            i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_u
            i32x4.add
            local.get 6
            local.get 8
            i32.add
            local.tee 8
            v128.load align=2
            local.tee 10
            local.get 10
            i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_u
            i32x4.add
            local.get 10
            local.get 10
            i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_u
            i32x4.add
            i32.const 2
            i32x4.shr_u
            v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
            v128.and
            local.get 9
            v128.load offset=16 align=2
            local.tee 10
            v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
            i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_u
            local.get 10
            v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
            i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_u
            i32x4.add
            local.get 8
            v128.load offset=16 align=2
            local.tee 10
            v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
            i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_u
            i32x4.add
            local.get 10
            v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
            i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_u
            i32x4.add
            i32.const 2
            i32x4.shr_u
            v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
            v128.and
            i16x8.narrow_i32x4_u
            v128.store align=2
            local.get 7
            i32.const 8
            i32.add
            local.tee 7
            local.get 5
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 3
          local.get 5
          i32.eq
          br_if 2 (;@1;)
          br 1 (;@2;)
        end
        local.get 1
        local.set 2
        local.get 6
        local.set 4
      end
      local.get 5
      i32.const 1
      i32.or
      local.set 1
      local.get 3
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 0
        local.get 5
        i32.const 1
        i32.shl
        i32.add
        local.get 4
        i32.load16_u offset=2
        local.get 4
        i32.load16_u
        local.get 2
        i32.load16_u offset=2
        local.get 2
        i32.load16_u
        i32.add
        i32.add
        i32.add
        i32.const 2
        i32.shr_u
        i32.store16
        local.get 4
        i32.const 4
        i32.add
        local.set 4
        local.get 1
        local.set 5
        local.get 2
        i32.const 4
        i32.add
        local.set 2
      end
      local.get 1
      local.get 3
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      i32.const 2
      i32.add
      local.set 6
      loop  ;; label = @2
        local.get 0
        local.get 5
        i32.const 1
        i32.shl
        local.tee 1
        i32.add
        local.get 4
        i32.load16_u offset=2
        local.get 4
        i32.load16_u
        local.get 2
        i32.load16_u offset=2
        local.get 2
        i32.load16_u
        i32.add
        i32.add
        i32.add
        i32.const 2
        i32.shr_u
        i32.store16
        local.get 1
        local.get 6
        i32.add
        local.get 4
        i32.load16_u offset=6
        local.get 4
        i32.load16_u offset=4
        local.get 2
        i32.load16_u offset=6
        local.get 2
        i32.load16_u offset=4
        i32.add
        i32.add
        i32.add
        i32.const 2
        i32.shr_u
        i32.store16
        local.get 4
        i32.const 8
        i32.add
        local.set 4
        local.get 2
        i32.const 8
        i32.add
        local.set 2
        local.get 5
        i32.const 2
        i32.add
        local.tee 5
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8890
  ;; Public source: icu::UCharCharacterIterator::last32() | third_party/externals/icu/source/common/uchriter.cpp | match: likely
  ;; Initial table slot: 3909
  (func $fn_8890 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32)
    local.get 0
    local.get 0
    i32.load offset=16
    local.tee 2
    i32.store offset=8
    i32.const 65535
    local.set 1
    block  ;; label = @1
      local.get 2
      local.get 0
      i32.load offset=12
      local.tee 4
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      local.get 2
      i32.const 1
      i32.sub
      local.tee 3
      i32.store offset=8
      local.get 0
      i32.load offset=20
      local.tee 5
      local.get 3
      i32.const 1
      i32.shl
      i32.add
      i32.load16_u
      local.set 1
      local.get 3
      local.get 4
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      i32.const 64512
      i32.and
      i32.const 56320
      i32.ne
      br_if 0 (;@1;)
      local.get 5
      local.get 2
      i32.const 1
      i32.shl
      i32.add
      i32.const 4
      i32.sub
      i32.load16_u
      local.tee 3
      i32.const 64512
      i32.and
      i32.const 55296
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      local.get 2
      i32.const 2
      i32.sub
      i32.store offset=8
      local.get 1
      local.get 3
      i32.const 10
      i32.shl
      i32.add
      i32.const 56613888
      i32.sub
      local.set 1
    end
    local.get 1)
  ;; Function 8891
  ;; Public source: icu::UCharCharacterIterator::first32PostInc() | third_party/externals/icu/source/common/uchriter.cpp | match: likely
  ;; Initial table slot: 3907
  (func $fn_8891 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32)
    local.get 0
    local.get 0
    i32.load offset=12
    local.tee 1
    i32.store offset=8
    i32.const 65535
    local.set 2
    block  ;; label = @1
      local.get 1
      local.get 0
      i32.load offset=16
      local.tee 4
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.const 1
      i32.add
      local.tee 3
      i32.store offset=8
      local.get 0
      i32.load offset=20
      local.tee 5
      local.get 1
      i32.const 1
      i32.shl
      i32.add
      i32.load16_u
      local.tee 2
      i32.const 64512
      i32.and
      i32.const 55296
      i32.ne
      br_if 0 (;@1;)
      local.get 3
      local.get 4
      i32.eq
      br_if 0 (;@1;)
      local.get 5
      local.get 3
      i32.const 1
      i32.shl
      i32.add
      i32.load16_u
      local.tee 3
      i32.const 64512
      i32.and
      i32.const 56320
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.const 2
      i32.add
      i32.store offset=8
      local.get 2
      i32.const 10
      i32.shl
      local.get 3
      i32.add
      i32.const 56613888
      i32.sub
      local.set 2
    end
    local.get 2)
  ;; Function 8892
  ;; Public source: icu::UCharCharacterIterator::first32() | third_party/externals/icu/source/common/uchriter.cpp | match: likely
  ;; Initial table slot: 3906
  (func $fn_8892 (type 1) (param i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    local.get 0
    i32.load offset=12
    local.tee 1
    i32.store offset=8
    i32.const 65535
    local.set 2
    block  ;; label = @1
      local.get 1
      local.get 0
      i32.load offset=16
      local.tee 3
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=20
      local.tee 0
      local.get 1
      i32.const 1
      i32.shl
      i32.add
      i32.load16_u
      local.tee 2
      i32.const 64512
      i32.and
      i32.const 55296
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      i32.const 1
      i32.add
      local.tee 1
      local.get 3
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.const 1
      i32.shl
      i32.add
      i32.load16_u
      local.tee 0
      i32.const 64512
      i32.and
      i32.const 56320
      i32.ne
      br_if 0 (;@1;)
      local.get 2
      i32.const 10
      i32.shl
      local.get 0
      i32.add
      i32.const 56613888
      i32.sub
      local.set 2
    end
    local.get 2)
  ;; Function 8893
  ;; Public source: icu::UCharCharacterIterator::hasPrevious() | third_party/externals/icu/source/common/uchriter.cpp | match: exact
  ;; Initial table slot: 3918
  (func $fn_8893 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=8
    local.get 0
    i32.load offset=12
    i32.gt_s)
  ;; Function 8894
  ;; Public source: icu::UCharCharacterIterator::previous() | third_party/externals/icu/source/common/uchriter.cpp | match: exact
  ;; Initial table slot: 3916
  (func $fn_8894 (type 1) (param i32) (result i32)
    (local i32 i32)
    i32.const 65535
    local.set 1
    local.get 0
    i32.load offset=8
    local.tee 2
    local.get 0
    i32.load offset=12
    i32.gt_s
    if (result i32)  ;; label = @1
      local.get 0
      local.get 2
      i32.const 1
      i32.sub
      local.tee 1
      i32.store offset=8
      local.get 0
      i32.load offset=20
      local.get 1
      i32.const 1
      i32.shl
      i32.add
      i32.load16_u
    else
      i32.const 65535
    end)
  ;; Function 8895
  ;; Public source: icu::UCharCharacterIterator::hasNext() | third_party/externals/icu/source/common/uchriter.cpp | match: exact
  ;; Initial table slot: 3902
  (func $fn_8895 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=8
    local.get 0
    i32.load offset=16
    i32.lt_s)
  ;; Function 8896
  ;; Public source: icu::UCharCharacterIterator::nextPostInc() | third_party/externals/icu/source/common/uchriter.cpp | match: exact
  ;; Initial table slot: 3900
  (func $fn_8896 (type 1) (param i32) (result i32)
    (local i32 i32)
    i32.const 65535
    local.set 2
    local.get 0
    i32.load offset=8
    local.tee 1
    local.get 0
    i32.load offset=16
    i32.lt_s
    if (result i32)  ;; label = @1
      local.get 0
      local.get 1
      i32.const 1
      i32.add
      i32.store offset=8
      local.get 0
      i32.load offset=20
      local.get 1
      i32.const 1
      i32.shl
      i32.add
      i32.load16_u
    else
      i32.const 65535
    end)
  ;; Function 8897
  ;; Public source: icu::UCharCharacterIterator::next() | third_party/externals/icu/source/common/uchriter.cpp | match: exact
  ;; Initial table slot: 3914
  (func $fn_8897 (type 1) (param i32) (result i32)
    (local i32 i32 i32)
    i32.const 65535
    local.set 1
    local.get 0
    local.get 0
    i32.load offset=8
    i32.const 1
    i32.add
    local.tee 2
    local.get 0
    i32.load offset=16
    local.tee 3
    i32.lt_s
    if (result i32)  ;; label = @1
      local.get 0
      i32.load offset=20
      local.get 2
      i32.const 1
      i32.shl
      i32.add
      i32.load16_u
      local.set 1
      local.get 2
    else
      local.get 3
    end
    i32.store offset=8
    local.get 1)
  ;; Function 8898
  ;; Public source: icu::UCharCharacterIterator::current() const | third_party/externals/icu/source/common/uchriter.cpp | match: exact
  ;; Initial table slot: 3912
  (func $fn_8898 (type 1) (param i32) (result i32)
    (local i32)
    block (result i32)  ;; label = @1
      i32.const 65535
      local.get 0
      i32.load offset=8
      local.tee 1
      local.get 0
      i32.load offset=12
      i32.lt_s
      br_if 0 (;@1;)
      drop
      i32.const 65535
      local.get 1
      local.get 0
      i32.load offset=16
      i32.ge_s
      br_if 0 (;@1;)
      drop
      local.get 0
      i32.load offset=20
      local.get 1
      i32.const 1
      i32.shl
      i32.add
      i32.load16_u
    end)
  ;; Function 8899
  ;; Public source: icu::UCharCharacterIterator::setIndex(int) | third_party/externals/icu/source/common/uchriter.cpp | match: exact
  ;; Initial table slot: 3910
  (func $fn_8899 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=12
        local.tee 2
        local.get 1
        i32.gt_s
        if  ;; label = @3
          local.get 0
          local.get 2
          i32.store offset=8
          local.get 0
          i32.load offset=16
          local.set 3
          br 1 (;@2;)
        end
        local.get 0
        i32.load offset=16
        local.tee 3
        local.get 1
        i32.lt_s
        if  ;; label = @3
          local.get 0
          local.get 3
          i32.store offset=8
          i32.const 65535
          br 2 (;@1;)
        end
        local.get 0
        local.get 1
        i32.store offset=8
        local.get 1
        local.set 2
      end
      i32.const 65535
      local.get 2
      local.get 3
      i32.ge_s
      br_if 0 (;@1;)
      drop
      local.get 0
      i32.load offset=20
      local.get 2
      i32.const 1
      i32.shl
      i32.add
      i32.load16_u
    end
    i32.const 65535
    i32.and)
